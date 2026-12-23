#!/usr/bin/env bash
# Shared config + helpers for R2's monitoring checks (deploy drift, uptime,
# TLS expiry, every-page-200). Assumed alert interface, pending R4's actual
# implementation: a script /root/ops/scripts/send_alert.sh on the VPS,
# invoked as:
#   send_alert.sh <property_key> "<subject>" "<body>"
# R2 stubs this locally (STUB_SEND_ALERT below) only so these checks are
# testable end-to-end before R4 lands the real one. R4 should replace the
# stub with the real sender; R2's checks don't need to change to pick it up
# — they just SSH-invoke the same path/interface either way.

set -uo pipefail

# launchd LaunchAgents run with a bare PATH (/usr/bin:/bin:/usr/sbin:/sbin --
# confirmed via `launchctl print gui/$(id -u)/com.vongimbel.r2daily`), which
# does not include Homebrew's /opt/homebrew/bin. GNU `timeout` (used by
# tls_expiry_check.sh to bound the openssl s_client handshake) only exists
# there -- under the bare launchd PATH it's "command not found" (exit 127),
# the openssl pipeline never runs, enddate comes back empty, and the check
# alerts a false "could not read certificate" even though the cert is fine.
# Reproduced directly: `env -i PATH=/usr/bin:/bin:/usr/sbin:/sbin bash -c
# "timeout 5 echo hi"` -> "timeout: command not found". Prepending Homebrew's
# bin dirs here (sourced by every check) fixes this for all of them.
export PATH="/opt/homebrew/bin:/usr/local/bin:${PATH}"

# The production VPS address is NOT written here: canon is a public repo and
# used to publish it. scripts/lib/vps_host.sh resolves it at runtime from
# $VPS_ADDR or the unpublished ~/.claude/hooks/h04_wrong_ssh_host.sh, and
# fails loud rather than letting an empty host turn every check below into a
# silent no-op. `|| exit 1` is mandatory: this file is sourced without `-e`,
# so an unchecked failure here would leave VPS_HOST as a bare "root@".
source "$(cd "$(dirname "${BASH_SOURCE[0]}")/../lib" && pwd)/vps_host.sh"
VPS_ADDR="$(resolve_vps_addr)" || exit 1
VPS_HOST="root@${VPS_ADDR}"

STATE_DIR="${HOME}/.claude/hooks/monitoring-state"
mkdir -p "$STATE_DIR"

# property_key | live_homepage_url | local_repo_path | live_backend_dir
# (pipe-delimited deliberately -- the URL field itself contains colons, which
# broke an earlier colon-delimited version of this file: cut -d: on a field
# containing "https://..." silently split the URL apart too.)
#
# property_key is the FULL domain label (matching what stale_site_check.js /
# unhandled_lead_check.js already pass on the VPS), not a short code. VPS-side
# send_alert.js resolves the mail-sending property config via
# `property.includes(k)` against keys like "denvercoloradoinsulation" -- a
# short key like "dci" never matches any of them, so every alert from these
# checks was silently falling through to send_alert.js's DCI default
# (propDirs.denvercoloradoinsulation), meaning a GCI or LGM failure would
# alert using DCI's SendGrid `from` address/env. The full label makes the
# substring match succeed and routes to the right property.
#
# The list is built from canon's ops/properties.json (the one property list
# shared with the installer, the hooks and the canary), one line per element
# in file order: domain | https://<domain> | local_repo with a leading ~
# turned into $HOME | server_dir.
#
# One python3 call validates the WHOLE file and only then prints the lines;
# it exits non-zero on any failure, so part of a bad file is never used. The
# file is valid only if it parses as JSON, no JSON object anywhere in it
# carries the same key twice (plain json.load would silently keep the last
# value, so two readers could disagree about one entry), it is a non-empty
# array of objects, every domain is a string matching
# ^[a-z0-9]([a-z0-9-]*[a-z0-9])?(\.[a-z0-9]([a-z0-9-]*[a-z0-9])?)+$ as a
# whole (lower-case labels joined by dots, no label starting or ending with a
# dash), every builder is exactly legacy or site-engine, no domain repeats,
# and every local_repo and server_dir is a non-empty string with no "|" and
# no newline (either would break the pipe-delimited line). A domain is only
# ever copied into the line as text, never used as a pattern. -I keeps python
# from importing a module out of the current directory.
PROPERTIES_FILE="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/ops/properties.json"
PROPERTIES=()
PROPERTIES_FILE_OK=1
_properties_lines="$(python3 -I -c '
import json, re, sys
path, home = sys.argv[1], sys.argv[2]
def reject_repeated_key(pairs):
    # json calls this for every object with its key/value pairs in file
    # order; a key seen twice makes the whole file invalid.
    obj = {}
    for key, value in pairs:
        if key in obj:
            raise ValueError("repeated key")
        obj[key] = value
    return obj
try:
    with open(path, encoding="utf-8") as fh:
        data = json.load(fh, object_pairs_hook=reject_repeated_key)
    if not isinstance(data, list) or not data:
        sys.exit(1)
    seen = set()
    lines = []
    for item in data:
        if not isinstance(item, dict):
            sys.exit(1)
        domain = item.get("domain")
        if not isinstance(domain, str) or not re.fullmatch(r"[a-z0-9]([a-z0-9-]*[a-z0-9])?(\.[a-z0-9]([a-z0-9-]*[a-z0-9])?)+", domain):
            sys.exit(1)
        if item.get("builder") not in ("legacy", "site-engine"):
            sys.exit(1)
        if domain in seen:
            sys.exit(1)
        seen.add(domain)
        repo, server_dir = item.get("local_repo"), item.get("server_dir")
        for value in (repo, server_dir):
            if not isinstance(value, str) or not value or "|" in value or "\n" in value:
                sys.exit(1)
        if repo == "~" or repo.startswith("~/"):
            repo = home + repo[1:]
        lines.append("|".join((domain, "https://" + domain, repo, server_dir)))
except Exception:
    sys.exit(1)
print("\n".join(lines))
' "$PROPERTIES_FILE" "$HOME" 2>/dev/null)" || PROPERTIES_FILE_OK=0
if [ "$PROPERTIES_FILE_OK" -eq 1 ]; then
  while IFS= read -r _properties_line; do
    if [ -n "$_properties_line" ]; then
      PROPERTIES+=("$_properties_line")
    fi
  done <<< "$_properties_lines"
fi

# Missing or invalid file (the parser failed, or it produced no lines): the
# monitors must never run on zero sites, so they run on the four sites that
# were hard-coded here before the file existed, and say so on stderr on every
# run. The alert for it is sent at the bottom of this file, once the alert
# helpers exist.
if [ "${#PROPERTIES[@]}" -eq 0 ]; then
  PROPERTIES_FILE_OK=0
  PROPERTIES=(
    "denvercoloradoinsulation.com|https://denvercoloradoinsulation.com|/Users/vongimbel/code/denvercoloradoinsulation.com|/root/denvercoloradoinsulation.com"
    "longmontcoloradoinsulation.com|https://longmontcoloradoinsulation.com|/Users/vongimbel/code/longmontcoloradoinsulation.com|/root/longmontcoloradoinsulation.com"
    "greeleycoloradoinsulation.com|https://greeleycoloradoinsulation.com|/Users/vongimbel/code/greeleycoloradoinsulation.com|/root/greeleycoloradoinsulation.com"
    "fortcollinscoloradoinsulation.com|https://fortcollinscoloradoinsulation.com|/Users/vongimbel/code/fortcollinscoloradoinsulation.com|/root/fortcollinscoloradoinsulation.com"
  )
  echo "$(date -Iseconds) [_mon_lib] PROPERTIES FILE UNREADABLE -- $PROPERTIES_FILE is missing or failed validation; monitoring the built-in four sites" >&2
fi

# --- Hanger hosts. Every domain that has an entry in canon's ops/hanger.json
# also serves https://hanger.<domain>/ (the door-hanger funnel), and the uptime
# and TLS monitors check that host with the same rules as the main site.
# One element per domain, in file order:
#   hanger.<domain> | https://hanger.<domain>/
# Field 1 is the alert property key and the state key. It contains the full
# domain label, so the VPS-side sender's substring routing still picks the
# right property, and it differs from the main site's key, so the two never
# share a failure count or an alert-state file. Read both with prop_field.
#
# One python3 call validates the WHOLE file and only then prints the lines;
# it exits non-zero on any failure, so part of a bad file is never used. The
# file is valid only if it parses as JSON, no JSON object anywhere in it
# carries the same key twice, the top level is a non-empty object, every
# top-level key is a domain matching the same pattern the property list uses,
# and every value is an object. A domain is only ever copied into the line as
# text, never used as a pattern.
#
# A missing or invalid file leaves HANGER_HOSTS empty and HANGER_FILE_OK=0.
# That is never silent: every monitor that checks hanger hosts calls
# hanger_list_check (bottom of this file), which prints and alerts
# "HANGER LIST UNREADABLE". The main-site checks run either way.
HANGER_FILE="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)/ops/hanger.json"
HANGER_HOSTS=()
HANGER_FILE_OK=1
_hanger_lines="$(python3 -I -c '
import json, re, sys
path = sys.argv[1]
def reject_repeated_key(pairs):
    obj = {}
    for key, value in pairs:
        if key in obj:
            raise ValueError("repeated key")
        obj[key] = value
    return obj
try:
    with open(path, encoding="utf-8") as fh:
        data = json.load(fh, object_pairs_hook=reject_repeated_key)
    if not isinstance(data, dict) or not data:
        sys.exit(1)
    lines = []
    for domain, entry in data.items():
        if not isinstance(domain, str) or not re.fullmatch(r"[a-z0-9]([a-z0-9-]*[a-z0-9])?(\.[a-z0-9]([a-z0-9-]*[a-z0-9])?)+", domain):
            sys.exit(1)
        if not isinstance(entry, dict):
            sys.exit(1)
        lines.append("hanger." + domain + "|https://hanger." + domain + "/")
except Exception:
    sys.exit(1)
print("\n".join(lines))
' "$HANGER_FILE" 2>/dev/null)" || HANGER_FILE_OK=0
if [ "$HANGER_FILE_OK" -eq 1 ]; then
  while IFS= read -r _hanger_line; do
    if [ -n "$_hanger_line" ]; then
      HANGER_HOSTS+=("$_hanger_line")
    fi
  done <<< "$_hanger_lines"
fi
if [ "${#HANGER_HOSTS[@]}" -eq 0 ]; then
  HANGER_FILE_OK=0
fi

prop_field() {
  # prop_field "<propline>" <index 1-4>
  echo "$1" | cut -d'|' -f"$2"
}

# --- Local-connectivity gate. 2026-08-31: a single curl/ssh failure from
# this Mac used to be trusted as a real site-side signal, so a Wi-Fi drop,
# sleep/wake, or VPN toggle produced a real "down" email and a real
# "recovered" email for sites that were never actually down (all three
# properties fired the same day from one shared blip -- see
# TOOLING_RUNBOOK.md). Every check must call this ONCE per run, before
# touching any per-property failure state, and skip the whole run (no
# alerts, no state writes) if it fails -- a result gathered while this
# Mac itself can't reach the internet cannot be trusted either way.
# Two independent probes, both against a stable endpoint that is never
# one of the monitored properties: a raw-IP HTTPS reach (Cloudflare's
# 1.1.1.1, sidesteps DNS so a DNS-only outage doesn't get missed by using
# an IP that still resolves through some other path) and a normal
# domain fetch (exercises DNS resolution specifically, so a DNS-only
# outage -- routing fine, resolver dead -- still fails this gate even
# though the raw-IP probe alone would pass).
check_local_connectivity() {
  curl -s -o /dev/null --max-time 5 "https://1.1.1.1/cdn-cgi/trace" \
    && curl -s -o /dev/null --max-time 5 "https://cloudflare.com"
}

# --- Suppression: one alert per failure-key per day, then a recovery notice
# on the next healthy run after a failure was recorded. State file per
# check+property, holding the date of the last alert sent (empty = healthy).
check_state_path() {
  local check="$1" prop="$2"
  echo "${STATE_DIR}/${check}.${prop}.state"
}

# --- Consecutive-failure counter, separate from the alert-suppression
# state above. A failure only reaches should_alert_failure's gate once it
# has happened CONSECUTIVE_FAILURE_THRESHOLD times in a row, each time
# with check_local_connectivity passing -- a single bad run (real or a
# connectivity-gate skip) can never alone produce a "down" email.
CONSECUTIVE_FAILURE_THRESHOLD=2

failure_count_path() {
  local check="$1" prop="$2"
  echo "${STATE_DIR}/${check}.${prop}.count"
}

# Increments and returns this check+property's consecutive-failure count.
# Only call after check_local_connectivity has already passed for this run
# -- incrementing on a connectivity-gate skip would let two separate,
# unrelated Mac-offline blips add up to a false "down" alert once the
# network returns, which is the exact failure mode this counter exists to
# prevent.
record_check_failure() {
  local check="$1" prop="$2"
  local f; f=$(failure_count_path "$check" "$prop")
  local n=0
  if [ -f "$f" ]; then
    n=$(cat "$f" 2>/dev/null)
    [[ "$n" =~ ^[0-9]+$ ]] || n=0
  fi
  n=$((n + 1))
  echo "$n" > "$f"
  echo "$n"
}

record_check_success() {
  local check="$1" prop="$2"
  rm -f "$(failure_count_path "$check" "$prop")"
}

# Returns 0 (true) if we should send a NEW failure alert right now.
should_alert_failure() {
  local check="$1" prop="$2"
  local f; f=$(check_state_path "$check" "$prop")
  local today; today=$(date +%F)
  if [ -f "$f" ] && [ "$(cat "$f" 2>/dev/null)" = "$today" ]; then
    return 1 # already alerted today for this failure
  fi
  return 0
}

record_failure_alert() {
  local check="$1" prop="$2"
  date +%F > "$(check_state_path "$check" "$prop")"
}

# Returns 0 (true) if a recovery notice should fire: a state file exists
# AND it holds a value should_alert_failure actually wrote (a YYYY-MM-DD
# date), meaning a "down" alert was genuinely dispatched and not yet
# cleared. A stray/malformed/old-format state file is NOT treated as "was
# down" -- it's removed silently here (self-healing) so it can never
# produce a false recovery notice for a failure that was never actually
# communicated.
should_alert_recovery() {
  local check="$1" prop="$2"
  local f; f=$(check_state_path "$check" "$prop")
  [ -f "$f" ] || return 1
  local content; content=$(cat "$f" 2>/dev/null)
  if [[ "$content" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
    return 0
  fi
  rm -f "$f"
  return 1
}

clear_failure_state() {
  local check="$1" prop="$2"
  rm -f "$(check_state_path "$check" "$prop")"
}

send_alert() {
  # send_alert <property_key> <subject> <body>
  local prop="$1" subject="$2" body="$3"
  # printf %q shell-quotes each arg for safe re-parsing by the remote bash --
  # naive '$var' wrapping breaks (and silently drops the whole alert with a
  # remote "unexpected EOF" parse error) the moment any arg contains an
  # apostrophe, which several of these subject/body strings do (e.g.
  # "$prop's homepage check failed..."). Confirmed in
  # ~/.claude/hooks/monitoring-state/r2uptime.log: repeated
  # "bash: -c: line 1: unexpected EOF while looking for matching `''" entries
  # from exactly this.
  ssh "$VPS_HOST" "/root/ops/scripts/send_alert.sh $(printf '%q' "$prop") $(printf '%q' "$subject") $(printf '%q' "$body")" 2>&1
}

# --- Centralizes the failure/recovery decision every check in this
# directory makes: consecutive-failure counting, per-day suppression, and
# -- the other bug R1 found -- never writing/clearing failure state unless
# send_alert actually succeeded (previously state updated unconditionally
# right after send_alert was invoked, so a failed SSH send could silently
# desync state from what was actually communicated).
# handle_check_result <check> <prop> <is_failure 0|1> <fail_subject> <fail_body> <recover_subject> <recover_body>
# Caller must have already confirmed check_local_connectivity for this run
# before calling this for a failure case (is_failure=1).
handle_check_result() {
  local check="$1" prop="$2" is_failure="$3" fail_subject="$4" fail_body="$5" recover_subject="$6" recover_body="$7"
  if [ "$is_failure" -eq 1 ]; then
    local n; n=$(record_check_failure "$check" "$prop")
    if [ "$n" -ge "$CONSECUTIVE_FAILURE_THRESHOLD" ] && should_alert_failure "$check" "$prop"; then
      if send_alert "$prop" "$fail_subject" "$fail_body"; then
        record_failure_alert "$check" "$prop"
      fi
    fi
  else
    record_check_success "$check" "$prop"
    if should_alert_recovery "$check" "$prop"; then
      if send_alert "$prop" "$recover_subject" "$recover_body"; then
        clear_failure_state "$check" "$prop"
      fi
    fi
  fi
}

# --- Alert for an unreadable ops/properties.json (detected above, where the
# list is built). It runs here, at source time, so every monitor that sources
# this file raises it without being edited, and it goes through
# handle_check_result so the standing rules hold: nothing is counted unless
# this Mac's own connectivity is confirmed, two consecutive failures before
# an alert, one alert per day, state written only when the send succeeded,
# and a recovery notice only after a real alert.
# The property key is a routing key only (send_alert needs one to pick a
# sender on the VPS) -- same convention as ops_drift_check.sh.
# With a valid file nothing runs unless an earlier failure left a count or
# alert-state file behind; then the recovery side clears it.
PROPERTIES_ALERT_PROP="denvercoloradoinsulation.com"
if [ "$PROPERTIES_FILE_OK" -eq 0 ]; then
  if check_local_connectivity; then
    handle_check_result "properties_file" "$PROPERTIES_ALERT_PROP" 1 \
      "PROPERTIES FILE UNREADABLE" \
      "Could not read or validate $PROPERTIES_FILE (it is missing, is not valid JSON, or fails the property-list validation). The monitors are running on the built-in four sites until it is fixed." \
      "" ""
  fi
elif [ -f "$(check_state_path "properties_file" "$PROPERTIES_ALERT_PROP")" ] \
  || [ -f "$(failure_count_path "properties_file" "$PROPERTIES_ALERT_PROP")" ]; then
  if check_local_connectivity; then
    handle_check_result "properties_file" "$PROPERTIES_ALERT_PROP" 0 "" "" \
      "PROPERTIES FILE readable again" \
      "$PROPERTIES_FILE is readable and valid again. The monitors are running on the property list from that file."
  fi
fi

# --- Alert for an unreadable ops/hanger.json (detected above, where the list
# is built). Unlike the property-list alert this does not run at source time:
# only the monitors that check hanger hosts call it, ONCE per run, after their
# own check_local_connectivity gate has passed. It goes through
# handle_check_result, so the standing rules hold: two consecutive failures
# before an alert, one alert per day, state written only when the send
# succeeded, and a recovery notice only after a real alert. It never exits:
# the caller's main-site checks always run.
# hanger_list_check <caller>
hanger_list_check() {
  local caller="$1"
  if [ "$HANGER_FILE_OK" -eq 0 ]; then
    echo "$(date -Iseconds) [$caller] HANGER LIST UNREADABLE -- $HANGER_FILE is missing or failed validation; no hanger host is checked this run" >&2
    handle_check_result "hanger_list" "$PROPERTIES_ALERT_PROP" 1 \
      "HANGER LIST UNREADABLE" \
      "Could not read or validate $HANGER_FILE (it is missing, is not valid JSON, or fails the hanger-list validation). No hanger host (hanger.<domain>) is being checked until it is fixed. The main-site checks still run." \
      "" ""
  elif [ -f "$(check_state_path "hanger_list" "$PROPERTIES_ALERT_PROP")" ] \
    || [ -f "$(failure_count_path "hanger_list" "$PROPERTIES_ALERT_PROP")" ]; then
    handle_check_result "hanger_list" "$PROPERTIES_ALERT_PROP" 0 "" "" \
      "HANGER LIST readable again" \
      "$HANGER_FILE is readable and valid again. The hanger hosts are being checked from that file."
  fi
  return 0
}

# --- One result line per host, on request. Silent unless MON_VERBOSE is
# exactly 1, so the launchd logs do not grow on healthy runs.
# mon_result <check> <host> <text>
mon_result() {
  if [ "${MON_VERBOSE:-}" = "1" ]; then
    echo "$(date -Iseconds) [$1] $2: $3"
  fi
}
