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
#
# 2026-12-22 (HL-SENDER-AND-PAGECHECK-1): a site with ops/live_verify.sh and
# public/ but no dist manifest gets the manifest rebuilt by site-engine's
# launch.py package first; if that fails the site fails.
#
# 2026-12-22 (FINISH-OWN-LEFTOVERS-1): the recovery text follows the checker.
# "${!checker:-...}" reads the variable named by $checker: the live_verify
# branches set $live_verify to their own text; nothing sets $live_token_check,
# so those sites fall to the default, the original sitemap-200 sentence. No
# new command runs on a live_token_check site, so its trace is unchanged.
set -uo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "$DIR/_mon_lib.sh"
# The recovery text reads ${!checker}; an inherited $live_token_check must
# never stand in for the sitemap sentence (FINISH-OWN-LEFTOVERS-1).
unset live_token_check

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
    live_verify="Every packaged file on $prop matches the live site again."
    pkg_failed=0
    out=$(cd "$repo" && bash ops/live_verify.sh "$prop" "dist/$prop.MD5SUMS" 2>&1)
    rc=$?
  elif [ -f "$repo/ops/live_verify.sh" ] && [ -d "$repo/public" ]; then
    # live_verify.sh is present but the manifest is not (dist/ is gitignored
    # and may have been cleaned): rebuild it from the tracked public/ folder,
    # then check as the branch above does. If the rebuild fails, or exits 0
    # without leaving the manifest, the site fails. Not a skip.
    # (checker stays "live_verify" either way so that a site checked by
    # live_token_check.sh never evaluates anything new, even when it fails;
    # pkg_failed picks the failure text below.)
    checker="live_verify"
    live_verify="Every packaged file on $prop matches the live site again."
    pkg_failed=0
    pkg_out=$(python3 "$HOME/code/site-engine/engine/launch.py" package "$repo" 2>&1)
    pkg_rc=$?
    if [ "$pkg_rc" -eq 0 ] && [ -f "$repo/dist/$prop.MD5SUMS" ]; then
      out=$(cd "$repo" && bash ops/live_verify.sh "$prop" "dist/$prop.MD5SUMS" 2>&1)
      rc=$?
    else
      pkg_failed=1
      out="$pkg_out"
      rc="$pkg_rc"
      if [ "$rc" -eq 0 ]; then
        rc=1
      fi
    fi
  else
    # Neither checker present: attempt the same call as the first branch so
    # the site fails (exit 127) with the same message as before. Not a skip.
    out=$("$repo/ops/live_token_check.sh" "$url" 2>&1)
    rc=$?
  fi

  if [ "$rc" -ne 0 ]; then
    failing=$(echo "$out" | grep '^FAIL fetch:' | sed 's/^FAIL fetch: //' | tr '\n' ',' | sed 's/,$//')
    if [ "$checker" = "live_verify" ]; then
      if [ "$pkg_failed" -eq 1 ]; then
        detail="could not rebuild dist/$prop.MD5SUMS for $prop with site-engine launch.py package, so the live site was not checked -- ${out//$'\n'/; }"
      else
        verify_lines=$(echo "$out" | grep -E '^(FETCH_FAILED|MISMATCH|LIVE_VERIFY)' | tr '\n' ';' | sed 's/;$//')
        detail="ops/live_verify.sh failed on $prop: the live site does not match the packaged manifest -- $verify_lines"
      fi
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
      "${!checker:-All sitemap pages on $prop are returning 200 again.}"
  fi
done
