#!/usr/bin/env bash
# 2c. TLS expiry safety net. certbot.timer already renews automatically
# (confirmed active on the VPS) — this should almost never fire. It exists
# for the day renewal itself silently fails.
#
# Checks every main site (ops/properties.json) and, for every domain with an
# entry in ops/hanger.json, https://hanger.<domain>/ as well -- same
# threshold, same retry, same alert path. A hanger host's property key is
# hanger.<domain>, so it keeps its own failure count and alert state.
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$DIR/_mon_lib.sh"

if ! check_local_connectivity; then
  echo "$(date -Iseconds) [tls_expiry_check] SKIPPED -- local connectivity check failed, cannot trust results this run" >&2
  exit 0
fi

# Unreadable ops/hanger.json: printed and alerted here; the main sites below
# are checked either way.
hanger_list_check tls_expiry_check

# NOTE: openssl s_client has no "-timeout" flag for a TLS (non-DTLS)
# connection -- passing one made the handshake fail silently every time,
# every property, in real testing. `timeout` (the shell command) wrapping
# the whole invocation is the correct, portable way to bound this.
read_cert_enddate() {
  local host="$1"
  echo | timeout 15 openssl s_client -servername "$host" -connect "$host:443" 2>/dev/null \
    | openssl x509 -noout -enddate 2>/dev/null | sed 's/notAfter=//'
}

# check_tls_host <property_key> <url>
check_tls_host() {
  local prop="$1" url="$2"
  local host enddate exp_epoch now_epoch days_left
  host="${url#https://}"; host="${host#http://}"; host="${host%%/*}"

  enddate=$(read_cert_enddate "$host")

  # One unread certificate can be a transient handshake/network blip, not a
  # real site-side problem. Wait 20s and try exactly once more; only a
  # second consecutive failure counts as "could not read certificate".
  if [ -z "$enddate" ]; then
    sleep 20
    enddate=$(read_cert_enddate "$host")
  fi

  if [ -z "$enddate" ]; then
    mon_result "tls_expiry_check" "$host" "could not read certificate"
    handle_check_result "tls_expiry" "$prop" 1 \
      "TLS check failed on $prop: could not read certificate" \
      "Could not retrieve or parse the TLS certificate for $prop. This may mean the site is unreachable or the cert is malformed." \
      "" ""
    return
  fi

  exp_epoch=$(date -j -f "%b %d %T %Y %Z" "$enddate" +%s 2>/dev/null || date -d "$enddate" +%s 2>/dev/null)
  now_epoch=$(date +%s)
  days_left=$(( (exp_epoch - now_epoch) / 86400 ))

  if [ "$days_left" -le 14 ]; then
    mon_result "tls_expiry_check" "$host" "expires in $days_left day(s)"
    handle_check_result "tls_expiry" "$prop" 1 \
      "TLS certificate for $prop expires in $days_left day(s)" \
      "$prop's TLS certificate expires in $days_left day(s) ($enddate). certbot should renew automatically — this alert means it hasn't yet, and manual attention may be needed before the site starts showing security warnings." \
      "" ""
  else
    mon_result "tls_expiry_check" "$host" "certificate valid, $days_left days left"
    handle_check_result "tls_expiry" "$prop" 0 "" "" \
      "TLS expiry resolved on $prop" \
      "$prop's certificate now has $days_left days remaining — back to a healthy margin."
  fi
}

for propline in "${PROPERTIES[@]}"; do
  check_tls_host "$(prop_field "$propline" 1)" "$(prop_field "$propline" 2)"
done

# "${arr[@]+...}" keeps an empty list from tripping `set -u` on bash 3.2.
for hangerline in ${HANGER_HOSTS[@]+"${HANGER_HOSTS[@]}"}; do
  check_tls_host "$(prop_field "$hangerline" 1)" "$(prop_field "$hangerline" 2)"
done
