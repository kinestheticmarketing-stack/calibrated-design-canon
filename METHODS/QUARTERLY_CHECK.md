# QUARTERLY CHECK
Purpose: find what changed OUTSIDE the sites since the last check.
A finished site checked between quarters must return zero
findings. A finding that is not an outside change means the
standing gate is wrong: fix the gate once, as its own job.
Cadence: the 10th of January, April, July and October. The first
run is due now (2026-10-10); none has run before.
Per site, one kickoff, run in that site's repo:
1. Rebate programs. Confirm each program the site names against
   that program's own published page: still open, same structure,
   same eligibility. Correct to source. Then set the site's
   verified-date and next-review constants. No dollar figure is
   ever added. Never energy.gov.
2. Code editions. Re-check each town against its own ordinance.
   Standing re-checks: Northglenn after 2026-10-11; Longmont's
   electrical code after 2026-11-03; Greeley; and Milliken,
   Johnstown, LaSalle and Ault, which are recorded unconfirmed.
3. Read every page once by rules NR1, NR2, NR4 and NR7 only.
4. Word count per page against the last sealed tree. A page more
   than 5% shorter is a finding.
5. Every outbound link returns 200 and still shows the cited title.
6. Certificate days remaining for each domain.
7. Search Console: the page list behind each "not indexed" reason.
   Where the site has a read-only service account, the check reads
   it. The Director exports only where none exists. The check
   rules each page.
The Final Report states the finding count and the previous
check's count.

# Hard-stop retroactive check
During each property's quarterly check, run the realm's
state-checkable hard-stop checks against that property's repo,
read only: the server address written literally in a tracked
file; course source material committed; secret patterns in
tracked files. Report raw counts and file names only, never a
value. A hit is fixed in the same pass, one defect type, every
instance.

# RULES ADDED 2026-10-11
1. When the check finds a topic false on one page, the correction pass covers every sentence on every page of every property that mentions that topic, listed by a term sweep with a positive control, not only the sentences the check quoted.
2. Sweeps read rendered text including text a page's own script generates (run the page in a browser, or extract the script's own string constants), and also list sentences that state a topic's status without naming the program (launch, coming, open, closed, waitlist, and number words for counts).
3. When a unit changes a count (three to four), the list it counts changes in the same unit.
4. The correction pass sets REBATE_VERIFIED_DATE in the same pass once every CHANGED entry for that property is corrected to source.

# Standing monitors (2026-11-30)
These are monitors, not items of the quarterly check. They run between quarters and watch only for outside changes: a site going down or a domain approaching expiry is an outside event, not a finding on site content. They never inspect page content.
1. Last successful run. Every scheduled job records the time of its last complete run and alerts when that time is older than its schedule allows. A job that never ran looks exactly like a clean result.
2. Confirm before alerting. A failed check waits one minute and checks again before it alerts, so a brief restart or update is not reported as an outage.
3. Uptime. Each property's homepage and one internal page are fetched on schedule.
4. Domain registration expiry. Each property's domain registration end date is checked; alert 30 days before expiry. This complements check item 6 (certificate days), which covers TLS certificates, not registration.
5. Could not reach. A target a monitor cannot reach is reported as "could not reach" and counted, never as a pass or a failure.
