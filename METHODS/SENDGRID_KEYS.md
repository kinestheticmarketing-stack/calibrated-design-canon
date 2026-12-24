# SendGrid keys: which site uses which key

Read this before rotating, revoking or creating any SendGrid key, and update it in the same
pass as the change. It exists because Fort Collins was provisioned presenting Denver's key
(site-engine `build_env.sh` copied the key line from Denver's env file at provisioning), so a
rotation of Denver's key would have silently broken Fort Collins. As of 2026-12-22 (kickoff
PROPERTY-PIPELINE-1) a newly provisioned property takes its own key from the hold file the
Director places on the server at `/root/sendgrid-hold-<code>` and never from another site's
env file. Verify with:
`grep -n "sendgrid-hold" ~/code/site-engine/templates/server/build_env.sh`

This repo is public. This file holds key NAMES only: never a key value, a fingerprint, a hash
or a SendGrid key id. Do not add any of those here.

Last verified: 2026-12-24 UTC (kickoff LCI-5, nine-file run).

## The record

| Site or service | SendGrid key name | Sending domain | Where the key is read from on the server | Uses its own key |
|---|---|---|---|---|
| denvercoloradoinsulation.com | `denvercoloradoinsulation.com` | denvercoloradoinsulation.com | `/root/denvercoloradoinsulation.com/.env` | yes, confirmed |
| greeleycoloradoinsulation.com | `greeleycoloradoinsulation.com` | greeleycoloradoinsulation.com | `/root/greeleycoloradoinsulation.com/.env` | yes, confirmed |
| longmontcoloradoinsulation.com | `longmontcoloradoinsulation.com` | longmontcoloradoinsulation.com | `/root/longmontcoloradoinsulation.com/.env` | yes, confirmed |
| fortcollinscoloradoinsulation.com | `fortcollinscoloradoinsulation.com` | fortcollinscoloradoinsulation.com | `/root/fortcollinscoloradoinsulation.com/.env` | yes, confirmed (on its own key since 2026-12-22; before that it presented Denver's) |
| lovelandcoloradoinsulation.com | `lovelandcoloradoinsulation.com` | lovelandcoloradoinsulation.com (sending domain authenticated, verified 2026-12-22) | `/root/lovelandcoloradoinsulation.com/.env` | yes, confirmed |
| denverheadlightrestoration.com | `denverheadlightrestoration` | denverheadlightrestoration.com (its `FROM_EMAIL`, in `/etc/denverheadlightrestoration/env`, moved to its own domain on 2026-12-22, kickoff HL-SENDER-AND-PAGECHECK-1; before that it was an address at Denver insulation's domain. Checked by a script on the server that prints only the part after the @, and by a test send accepted with HTTP 202) | `/etc/denverheadlightrestoration/sendgrid.env` | yes, confirmed |
| kinestheticmarketing.com | `kinestheticmarketing-rotated-2026-12-21` | kinestheticmarketing.com | `/root/kinestheticmarketing.com/backend/.env` | yes, confirmed |
| ToteFinders | `ToteFinders` | not verified | `/root/hermes-agent/.env` (the pm2 app named ToteFinders runs from `/root/hermes-agent`; that the app reads this file is not verified) | the key in that file is confirmed different from every other key in this table |
| calibratedvibecoding | `cvc-site` (matched to this service by its abbreviation only; not verified) | not verified | `/root/calibratedvibecoding/.env` | the key in that file is confirmed different from every other key in this table |

## What "confirmed" means, and what is not verified

- **Confirmed** means: on 2026-12-22 a script run on the server read the `SENDGRID_API_KEY`
  line of all eight files then in the table and compared each against the other seven. All
  eight are different from each other. The script printed only yes/no. On 2026-12-24 UTC
  (kickoff LCI-5) the same script was run with all nine files now in the table. All nine are
  different from each other. The script printed only yes/no words.
- **The Loveland row is the ninth.** It was added on 2026-12-23 (kickoff LCI-4) as supplied,
  and was confirmed by the nine-file run on 2026-12-24 UTC (kickoff LCI-5).
- **The key names are not verified by that script.** They are the eight names shown in the
  SendGrid dashboard on 2026-12-22, as supplied in the kickoff, plus the Loveland name, as
  supplied in kickoff LCI-4. The session that wrote this file could not see the dashboard,
  and matching a name to a key would have meant handling a key id. Each name was matched to
  its row by name. Seven match a site name exactly; `cvc-site` was matched to
  calibratedvibecoding by abbreviation and is the weakest match in the table.
- **Sending domains** come from each backend's from-address setting, domain part only:
  Denver, Greeley and Longmont from `const FROM_EMAIL` in each repo's `index.js`; Fort
  Collins, kinestheticmarketing.com and denverheadlightrestoration.com from the from-address
  variable in the server env file. Loveland's is as supplied in kickoff LCI-4 (sending domain
  authenticated, verified 2026-12-22), not read from a from-address setting by the session
  that added the row. Where no such setting was found the cell says "not verified".
- **Not checked:** staging env files under `/root/deploy-staging/`, and backup copies of env
  files on the server. Backup copies hold earlier keys. A SendGrid key that lives only in a
  backup copy is not in this table.

## How to verify it again

Run on the server as a script file (never as an inline command on an env file). It prints one
line per file and no key material:

```bash
#!/usr/bin/env bash
set +x; set -u; exec 2>/dev/null
FILES=(
  /root/denvercoloradoinsulation.com/.env
  /root/greeleycoloradoinsulation.com/.env
  /root/longmontcoloradoinsulation.com/.env
  /root/fortcollinscoloradoinsulation.com/.env
  /root/lovelandcoloradoinsulation.com/.env
  /etc/denverheadlightrestoration/sendgrid.env
  /root/kinestheticmarketing.com/backend/.env
  /root/calibratedvibecoding/.env
  /root/hermes-agent/.env
)
val() { local line; while IFS= read -r line || [ -n "$line" ]; do
  case "$line" in SENDGRID_API_KEY=*) line=${line#*=}; line=${line#\"}; line=${line%\"}; printf '%s' "$line"; return 0 ;; esac
  done < "$1"; return 1; }
for a in "${FILES[@]}"; do
  va=$(val "$a") || { echo "$a: no SENDGRID_API_KEY line"; continue; }
  same=''
  for b in "${FILES[@]}"; do [ "$a" = "$b" ] && continue; vb=$(val "$b") || continue; [ "$va" = "$vb" ] && same="$same $b"; done
  echo "$a: equal_to:${same:- none} own_key:$([ -z "$same" ] && echo yes || echo no)"
done
```

Result on 2026-12-22 at 12:45 UTC, run with the eight files then listed (every file above except Loveland's): all eight lines read `equal_to: none own_key:yes`. The Loveland line was added to the list on 2026-12-23 (kickoff LCI-4).

Result on 2026-12-24 at 02:36 UTC (2026-12-23 19:36 Mountain; kickoff LCI-5), run with all nine files listed above: the script was extracted verbatim from this file, uploaded to the server, run by path and removed in the same step. All nine lines read `equal_to: none own_key:yes` (Denver, Greeley, Longmont, Fort Collins, Loveland, denverheadlightrestoration, kinestheticmarketing.com, calibratedvibecoding, hermes-agent), procedure exit 0. Loveland's key is different from the other eight, and all nine are different from each other.

`ops/server/compare_setting.sh` in this repo compares one named setting between two env files and prints only EQUAL, DIFFERENT or MISSING; like the script above it is uploaded, run by path and removed in the same step.

Sending domains for the three sealed insulation sites, from the Mac (prints the from-address
line; quote only the domain part anywhere public):

```bash
for s in denver longmont greeley; do grep -n '^const FROM_EMAIL' ~/code/${s}coloradoinsulation.com/index.js; done
```

## When a key changes

- Before 2026-12-22 a new property from site-engine started on Denver's key. Since then it
  takes its own key from the hold file (see the top of this file). Give it its own key, then
  add its row here. A property provisioned before that date is still on Denver's key until its
  row says "yes, confirmed", and a rotation of Denver's key must include it.
- When a key is rotated or renamed, change the name in this table in the same pass and re-run
  the script above.
- Before revoking a key, name every row that used it and move each of those rows to a new
  key first. A file that still holds a revoked key stops sending mail.
