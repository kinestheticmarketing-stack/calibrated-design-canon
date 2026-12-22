#!/usr/bin/env bash
# ops_drift_check.sh — does the VPS's /root/ops/scripts/ match canon's ops/?
# Same defect class deploy_drift_check.sh already guards against for each
# property's index.js/public/ (the five-day-undeployed-notifier shape: a
# commit lands in canon but nothing ever pushes it live, and the gap goes
# unnoticed) -- this is that same check, one directory over, for the shared
# alerting layer instead of a site.
#
# Not per-property: this is a single shared directory, not one per site, so
# there is one "prop" here, not three. Reuses _mon_lib.sh's send_alert /
# should_alert_failure / should_alert_recovery machinery via a fixed
# property key so it routes through the same suppression/recovery state and
# the same VPS-side sender as every other check in this directory.
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$DIR/_mon_lib.sh"

if ! check_local_connectivity; then
  echo "$(date -Iseconds) [ops_drift_check] SKIPPED -- local connectivity check failed, cannot trust results this run" >&2
  exit 0
fi

CANON_OPS_DIR="$(cd "$DIR/../../ops" && pwd)"
VPS_OPS_DIR="/root/ops/scripts"
ALERT_PROP="denvercoloradoinsulation.com" # routing key only -- this check is
  # about the shared ops layer, not any one property, but send_alert()
  # requires a property key to resolve a from-address/SendGrid config on the
  # VPS side. Picked arbitrarily (first in PROPERTIES); the alert body names
  # the file(s), not a property.

FILES=(
  send_alert.js
  send_alert.sh
  test_send_alert.js
  stale_site_check.js
  unhandled_lead_check.js
  backup_heartbeat_check.sh
  db_backup.sh
)

diffs=()
for f in "${FILES[@]}"; do
  local_path="$CANON_OPS_DIR/$f"
  if [ ! -f "$local_path" ]; then
    diffs+=("$f (missing from canon ops/)")
    continue
  fi
  remote_md5="$(ssh "$VPS_HOST" "md5sum ${VPS_OPS_DIR}/${f} 2>/dev/null" | awk '{print $1}')"
  if [ -z "$remote_md5" ]; then
    diffs+=("$f (could not read live copy)")
    continue
  fi
  local_md5="$(md5 -q "$local_path" 2>/dev/null || md5sum "$local_path" | awk '{print $1}')"
  if [ "$local_md5" != "$remote_md5" ]; then
    diffs+=("$f")
  fi
done

if [ "${#diffs[@]}" -gt 0 ]; then
  handle_check_result "ops_drift" "$ALERT_PROP" 1 \
    "Ops layer drift: VPS does not match canon" \
    "The following file(s) in /root/ops/scripts/ on the VPS differ from canon's ops/: ${diffs[*]}. This usually means a live edit was made directly on the VPS and never brought back into canon, or a canon change was never deployed with scripts/deploy_ops_to_vps.sh. Run that script from canon to reconcile, after checking which side is correct." \
    "" ""
else
  handle_check_result "ops_drift" "$ALERT_PROP" 0 "" "" \
    "Ops layer drift: resolved" \
    "The VPS's /root/ops/scripts/ now matches canon's ops/ again."
fi

# --- Property list copies. ops/properties.json is the one list of live
# properties; hooks on this Mac read an installed copy and the server reads
# its own copy, so all three must be the same bytes or the readers disagree
# about which sites exist. It is checked here, apart from FILES above,
# because the server copy lives at a different path than /root/ops/scripts/,
# and it reports under its own check name so its failure count, daily
# suppression and recovery notice are independent of the ops_drift ones.
CANON_PROPS="$CANON_OPS_DIR/properties.json"
INSTALLED_PROPS="$HOME/.claude/realm-install/properties.json"
VPS_PROPS="/root/site-properties.json"

prop_diffs=()
if [ ! -f "$CANON_PROPS" ]; then
  # With no canon file there is nothing to compare the copies against.
  prop_diffs+=("canon ops/properties.json missing")
else
  canon_props_md5="$(md5 -q "$CANON_PROPS" 2>/dev/null || md5sum "$CANON_PROPS" | awk '{print $1}')"

  installed_props_md5=""
  if [ -f "$INSTALLED_PROPS" ]; then
    installed_props_md5="$(md5 -q "$INSTALLED_PROPS" 2>/dev/null || md5sum "$INSTALLED_PROPS" | awk '{print $1}')"
  fi
  if [ -z "$installed_props_md5" ]; then
    prop_diffs+=("installed copy (~/.claude/realm-install/properties.json) could not be read")
  elif [ "$installed_props_md5" != "$canon_props_md5" ]; then
    prop_diffs+=("installed copy (~/.claude/realm-install/properties.json) differs")
  fi

  server_props_md5="$(ssh "$VPS_HOST" "md5sum ${VPS_PROPS} 2>/dev/null" | awk '{print $1}')"
  if [ -z "$server_props_md5" ]; then
    prop_diffs+=("server copy (${VPS_PROPS}) could not be read")
  elif [ "$server_props_md5" != "$canon_props_md5" ]; then
    prop_diffs+=("server copy (${VPS_PROPS}) differs")
  fi
fi

if [ "${#prop_diffs[@]}" -gt 0 ]; then
  # Join the findings with "; " so each named copy reads as its own clause.
  prop_diff_text="${prop_diffs[0]}"
  for d in "${prop_diffs[@]:1}"; do
    prop_diff_text="${prop_diff_text}; ${d}"
  done
  handle_check_result "properties_drift" "$ALERT_PROP" 1 \
    "Property list drift: copies do not match canon" \
    "The property list has copies that do not match canon's ops/properties.json: ${prop_diff_text}. Every reader of the list must see the same bytes. To fix the installed copy, run ~/.claude/tools/install_hook.sh --properties ${CANON_PROPS} on the Mac. To fix the server copy, copy ${CANON_PROPS} to ${VPS_PROPS} on the VPS. If canon's file is the one that is missing or wrong, restore it in canon first." \
    "" ""
else
  handle_check_result "properties_drift" "$ALERT_PROP" 0 "" "" \
    "Property list drift: resolved" \
    "The installed copy and the server copy of the property list now match canon's ops/properties.json again."
fi
