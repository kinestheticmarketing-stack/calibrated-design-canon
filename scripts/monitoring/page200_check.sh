#!/usr/bin/env bash
# 2d. Every-page-200. Wraps each property's EXISTING ops/live_token_check.sh
# rather than duplicating its sitemap-walk logic — that script already
# curl -sf's every sitemap URL (failing on non-2xx) as a side effect of
# checking for unsubstituted template tokens. It was a launch-time gate only,
# never scheduled recurringly; this adds that scheduling + alerting.
#
# 2026-12-22 (FCI-CLOSEOUT-2): the checker is chosen per site. A site with
# ops/live_token_check.sh is checked exactly as before. A site without it,
# but with ops/live_verify.sh and dist/<domain>.MD5SUMS, is checked by
# live_verify.sh instead (every packaged public file fetched from the live
# domain and md5-compared against the manifest). A site with neither still
# fails: the live_token_check.sh call is attempted and exits 127. No skip.
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$DIR/_mon_lib.sh"

if ! check_local_connectivity; then
  echo "$(date -Iseconds) [page200_check] SKIPPED -- local connectivity check failed, cannot trust results this run" >&2
  exit 0
fi

for propline in "${PROPERTIES[@]}"; do
  prop=$(prop_field "$propline" 1)
  url=$(prop_field "$propline" 2)
  repo=$(prop_field "$propline" 3)

  checker="live_token_check"
  if [ -f "$repo/ops/live_token_check.sh" ]; then
    out=$("$repo/ops/live_token_check.sh" "$url" 2>&1)
    rc=$?
  elif [ -f "$repo/ops/live_verify.sh" ] && [ -f "$repo/dist/$prop.MD5SUMS" ]; then
    checker="live_verify"
    out=$(cd "$repo" && bash ops/live_verify.sh "$prop" "dist/$prop.MD5SUMS" 2>&1)
    rc=$?
  else
    # Neither checker present: attempt the same call as the first branch so
    # the site fails (exit 127) with the same message as before. Not a skip.
    out=$("$repo/ops/live_token_check.sh" "$url" 2>&1)
    rc=$?
  fi

  if [ "$rc" -ne 0 ]; then
    failing=$(echo "$out" | grep '^FAIL fetch:' | sed 's/^FAIL fetch: //' | tr '\n' ',' | sed 's/,$//')
    if [ "$checker" = "live_verify" ]; then
      verify_lines=$(echo "$out" | grep -E '^(FETCH_FAILED|MISMATCH|LIVE_VERIFY)' | tr '\n' ';' | sed 's/;$//')
      detail="ops/live_verify.sh failed on $prop: the live site does not match the packaged manifest -- $verify_lines"
    elif [ -z "$failing" ]; then
      # live_token_check.sh failed for a reason other than a non-200 page
      # (e.g. an unsubstituted template token) -- not this check's concern,
      # but still worth a distinct alert so it doesn't look like a page-200
      # failure when it's actually a content defect.
      detail="live_token_check.sh failed on $prop for a reason other than a broken page (likely an unsubstituted template token survived to production) -- see: $out"
    else
      detail="the following URL(s) did not return 200 on $prop: $failing"
    fi
    handle_check_result "page200" "$prop" 1 \
      "Page check failed on $prop" "$detail" "" ""
  else
    handle_check_result "page200" "$prop" 0 "" "" \
      "Page check recovered on $prop" \
      "All sitemap pages on $prop are returning 200 again."
  fi
done
