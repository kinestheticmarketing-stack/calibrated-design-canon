#!/usr/bin/env bash
# 2b. Uptime: homepage returns 200. A timeout/connection failure counts as
# a failure too, not a silent pass — curl itself is time-bounded.
#
# Also checked, the same way (HANGER-MODULE-2): https://hanger.<domain>/ for
# every domain with an entry in canon ops/hanger.json. _mon_lib.sh builds that
# list (HANGER_HOSTS, one "hanger.<domain>|https://hanger.<domain>/" per
# entry) and owns the "HANGER LIST UNREADABLE" alert (hanger_list_check); an
# unreadable list leaves HANGER_HOSTS empty and the main sites are still
# checked. A hanger host keeps its own failure count and alert state under
# the key hanger.<domain>.
#
# MON_VERBOSE=1 prints one result line per host (mon_result in _mon_lib.sh);
# without it a healthy run prints nothing, as before.
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$DIR/_mon_lib.sh"

if ! check_local_connectivity; then
  echo "$(date -Iseconds) [uptime_check] SKIPPED -- local connectivity check failed, cannot trust results this run" >&2
  exit 0
fi

hanger_list_check uptime_check

# check_uptime <property key> <url> <page word>
# One host: 200 within the curl timeouts is healthy; anything else goes
# through handle_check_result (two consecutive failures before an alert, one
# alert per day, recovery only after a real alert). <page word> is what the
# alert calls the page: "homepage" for a main site, "hanger page" for a
# hanger host.
check_uptime() {
  local prop="$1" url="$2" page="$3"
  local code status detail

  code=$(curl -s -o /dev/null -w '%{http_code}' --max-time 15 --connect-timeout 10 "$url" 2>/dev/null)
  status=$?

  if [ "$status" -ne 0 ] || [ "$code" != "200" ]; then
    if [ "$status" -ne 0 ]; then
      detail="the site did not respond within the timeout (connection failed or timed out)"
      mon_result uptime "$prop" "no response (curl exit $status)"
    else
      detail="the $page returned HTTP $code instead of 200"
      mon_result uptime "$prop" "HTTP $code"
    fi
    handle_check_result "uptime" "$prop" 1 \
      "Uptime check failed: $prop is not responding normally" \
      "$prop's $page check failed: $detail. The site may be down or unreachable." \
      "" ""
  else
    mon_result uptime "$prop" "HTTP $code"
    handle_check_result "uptime" "$prop" 0 "" "" \
      "Uptime recovered: $prop is back up" \
      "$prop's $page is responding with 200 again."
  fi
}

for propline in "${PROPERTIES[@]}"; do
  check_uptime "$(prop_field "$propline" 1)" "$(prop_field "$propline" 2)" "homepage"
done

# "${arr[@]+...}" so an empty list is not an unbound-variable error under
# `set -u` on the bash 3.2 that /bin/bash is on this Mac.
for hangerline in ${HANGER_HOSTS[@]+"${HANGER_HOSTS[@]}"}; do
  check_uptime "$(prop_field "$hangerline" 1)" "$(prop_field "$hangerline" 2)" "hanger page"
done
