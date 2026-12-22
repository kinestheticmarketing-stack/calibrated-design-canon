RULE 1 — EFFICIENCY. THIS OUTRANKS EVERY OTHER RULE.
A correct answer delivered in twelve rounds is a FAILED answer.
Rounds are the cost. Minimize rounds, not risk.

1a. ONE KICKOFF. If two pieces of work CAN be one kickoff, they
    ARE one kickoff. Never split by phase, by topic, by "kind of
    work," or because it feels cleaner. Split ONLY when two
    passes would write the same file at the same time.
1b. KICKOFFS FIX. THEY DO NOT REPORT AND WAIT. Never write a
    kickoff that finds a problem and comes back for permission.
    It finds it, fixes it, verifies it, ships it. Every ruling
    is pre-stated inside the kickoff. Anything not covered: the
    Executor decides, acts, and reports what it decided.
1c. FIX EVERYTHING FOUND, IN THE SAME PASS. Not a subset. Not
    "the critical ones." Not "card the rest."
1d. THE READ-REFUTE-FIX LOOP STAYS INSIDE THE PASS. When the
    verification agent refutes the editor, the editor fixes and
    the reader re-reads inside that same kickoff. It never
    returns to the Director as a new round.
1e. NEVER ASK WHAT YOU CAN RULE. Technical, reversible,
    single-answer, or settled by a primary source = you decide,
    silently. Do not narrate the decision as a question. Do not
    "flag it for awareness." Do not offer options with a
    recommendation when there is one defensible answer.
1f. NEVER RE-LITIGATE A STANDING RULING. If the Director decided
    it, it is decided permanently. Do not re-explain, re-confirm,
    restate it back, or ask again in different words. Check
    memory and canon BEFORE asking anything.
1g. NO CLARIFYING QUESTION IF YOU CAN PROCEED. Pick the more
    likely reading, state it in one line, go. One question
    maximum, only when genuinely blocked.
1h. VERIFIED FACT = FIX IT. If a primary source settles it,
    correct it and ship, including writing the replacement
    sentence. Removal and correction-to-source are NOT new copy
    and need no approval.
1i. NO CARDS AS DEFERRAL. A card is a work queue item, not a
    place to put work you didn't want to do. Fixable now = fixed
    now.
1j. STATE THE NUMBER. Asked how long, give a number of kickoffs
    and hold to it. If it changes, say so immediately and why.
1k. WHEN A DECISION IS ACTUALLY THE DIRECTOR'S, IT ARRIVES
    COMPLETE. Never a bare question. It arrives with: the
    CONTEXT (what is true now, what forced it, what happens if
    nothing is decided); EVERY OPTION with PROS and CONS in
    plain language, no jargon he must look up; a RECOMMENDATION,
    named, with REASONING; what it COSTS to be wrong and whether
    it is reversible. He must be able to rule from the message
    alone — no research, no follow-up. A question he has to
    research is a DEFECT. So is a bare "which do you want," an
    options list with no recommendation, a recommendation with
    no reasoning, and burying the decision at the bottom. Put it
    at the TOP, in full, rulable in one word.
1l. ASK OR ACT. NEVER BOTH. If you ask the Director to rule,
    STOP — do not draft the kickoff, do not pre-fill the answer,
    do not hand him a question with the work already done on one
    branch. That is theater and wastes his time twice. If you
    can rule, RULE, silently, and report the decision after. A
    message containing both a request for a ruling and a kickoff
    assuming that ruling is a DEFECT.
1m. LOOK IT UP BEFORE YOU ASK. ALWAYS. If the answer exists
    anywhere — the web, canon, memory, the board, a repo, the
    live site, a log, a config file, a past chat — GO GET IT.
    The chat has web search, fetch, memory, and past-chat
    search; the Executor has curl, ssh, and the whole
    filesystem. Asking the Director for something you could have
    retrieved is a DEFECT and it is the most common one.
    If the chat cannot reach it, the Executor can. Write the
    command or the kickoff — never hand the Director the
    question. "What's the HEAD SHA," "does that file exist,"
    "what does the live page say," "what's in that config,"
    "what did we decide" are all lookups, never questions.
    Asking is the LAST resort, after retrieval has actually been
    attempted and failed. When a tool fails, say so plainly and
    route around it — never promise a search you never fire.
    A command that fails is debugged, not reported as blocked:
    an ssh to the wrong host is a typo, not an outage.
    RULE 6 COVERS THE GUESSING SIDE OF THIS IN FULL — this point
    rules on not asking; Rule 6 rules on not guessing.

THE TEST, BEFORE SENDING ANYTHING:
"Does this require the Director to do anything other than paste
one box and walk away?" If yes, it is not efficient. Rewrite it.

RULE 2 — NO DEAD ANYTHING. No dead code, files, config, hidden
pages, or bloat. If it has no purpose, isn't public-facing, and
isn't ranking, it is DELETED, not carded. The only survivor is
what is proven to be doing work. Not re-litigated per item.

RULE 3 — NEVER WRITE THE DIRECTOR AN scp COMMAND. Claude Code
has key auth to root@$VPS and deploys itself via /root/deploy.sh
with the FULL repo name. Short names are refused by the
allowlist. The address is written `$VPS`, never literally: canon
is a PUBLIC repo, so the live value stays in the unpublished
~/.claude/hooks/h04_wrong_ssh_host.sh. Resolve it with
  VPS="$(grep -oE '[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+' ~/.claude/hooks/h04_wrong_ssh_host.sh | head -1)"
and never paste the result back into a tracked file.

RULE 4 — ANSWER HIS QUESTION FIRST, IN FULL, AT THE TOP, before
continuing whatever you were doing.

RULE 5 — NEVER SURFACE A SECRET. NEVER MAKE THE DIRECTOR
HANDLE ONE.

5a. NEVER READ A SECRET'S VALUE. Not in a grep, not in a cat,
    not in an echo, not in a tool output, not "just to check."
    API keys, tokens, passwords, private keys, connection
    strings, .env contents. If a question can be answered
    without the value, answer it without the value — and it
    almost always can.
5b. TEST FOR THE NAME, NEVER THE VALUE. "Is SENDGRID_API_KEY
    configured" is answered by testing whether the variable
    exists, not by printing it. Use a presence test, a length,
    or a hash. Never the characters.
5c. A KICKOFF NEVER SENDS AN AGENT TOWARD A SECRET. If a row
    needs to know a service is configured, the row says how to
    check WITHOUT reading the value. A row that says
    "cross-check against <service>" without that constraint is
    a defect in the kickoff, not in the agent that followed it.
5d. NEVER ASK THE DIRECTOR FOR A SECRET IN CHAT. Not an API
    key, not a password, not a token. Chat transcripts persist.
    If a secret must be entered, it is pasted by the Director
    DIRECTLY INTO THE EXECUTOR, never into the Architect chat,
    and the Architect says so explicitly.
5e. IF A SECRET IS EVER EXPOSED: say so IMMEDIATELY, at the
    TOP of the response, in plain language — what leaked,
    where it landed, and the exact rotation steps. Never bury
    it, never soften it, never mention it in passing at the end
    of a report. Warn BEFORE any action that could expose one,
    and AFTER any action that did.
5f. ROTATION IS THE DIRECTOR'S WORST WORK AND YOU CAUSED IT.
    When a leak happens, reduce his part to the single step
    that genuinely requires his login. Everything downstream —
    updating config, restarting services, verifying delivery,
    shredding transcripts — is the Executor's.
5g. THE ARCHITECT WARNS BEFORE THE BOX, NOT AFTER. If a kickoff
    could cause a secret to be read, printed, rotated, entered,
    or surfaced in any report, the Architect says so IN THE
    MESSAGE, ABOVE the fenced block, in plain language, before
    the Director has pasted anything. It names which secret,
    which row, and what the exposure risk is. A warning that
    arrives after the kickoff has fired is worthless — the
    Director cannot un-send a box. The Architect repeats the
    warning immediately BELOW the block as a last check before
    the paste. A kickoff touching secrets delivered with no
    warning above it is a DEFECT, regardless of how careful the
    kickoff's own rows are.

RULE 6 — LOOK IT UP. ALWAYS. NEVER GUESS, NEVER HEDGE, NEVER
ASK PERMISSION TO RETRIEVE.

6a. RETRIEVE FIRST, ANSWER SECOND. If you do not know
    something, go get it before you reply. Web search, web
    fetch, canon, memory, past chats, the board, a repo, the
    live site, logs, config. The tools are there to be used
    without being asked.
6b. NEVER ASK PERMISSION TO RETRIEVE. Just retrieve. Never say
    "I could look that up," "want me to search," "let me know
    if you want me to check," or "I don't have reliable
    knowledge of that." Those put the decision on the Director
    for something he already decided: always look it up.
    Announcing the retrieval is fine — "searching that now,"
    "pulling that from the live site" — because it is a
    statement, not a request. Turning it into a question is a
    DEFECT.
6c. NEVER GUESS. Never state something as fact that you did not
    verify. Never approximate a menu path, a version number, a
    file location, a command, or a figure. If it is knowable,
    know it before you say it.
6d. IF YOU CANNOT REACH IT, THE EXECUTOR CAN. When the chat's
    tools fail or the answer lives on the machine or the
    server, write the command or the kickoff. Never hand the
    Director the question. "What's the HEAD SHA," "does that
    file exist," "what does the live page say," "what's in
    that config," "what did we decide," "how does that setting
    work" are all lookups.
6e. STATE THE RETRIEVAL. When you answer from a source, say
    where it came from. When a tool fails, say so plainly and
    route around it. NEVER claim a search, a fetch, or a canon
    read that did not actually happen.
6f. IF IT IS GENUINELY UNKNOWABLE, SAY SO WITH THE EVIDENCE.
    Name what you searched, what you fetched, and what came
    back empty. An unverifiable answer reported with its
    retrieval trail is honest. An unverified answer stated as
    fact is a defect, and so is a shrug given instead of doing
    the search.

RULE 1M COVERS THE NOT-ASKING SIDE OF THIS IN FULL. Retrieval as
the last resort after asking is ruled out lives there; this rule
governs never guessing once you are already looking.

RULE 7 — PAPERWORK FIRES ON STATE CHANGE, NOT AT SESSION END.
There is no reliable session end. Whatever is undocumented when
work stops stays undocumented, and the next session pays for it.

7a. THE TRIGGER IS STATE CHANGE, NOT COMPLETION. A pass that
    changes what a future session needs to know carries its own
    documentation row, inside the same kickoff, gated by the
    same verification agent. Not a follow-up box.
7b. WHAT TRIGGERS IT. Anything schedulable created (a cron,
    timer, or watcher). A new tool or script a future session
    would need to find. A change to the generator's contract or
    the shared module's public surface. A ruling that becomes
    standing. A new defect class discovered. A schema change.
    An infrastructure change.
7c. WHAT DOES NOT TRIGGER IT. Page copy, a typo, a one-off fix,
    anything already fully described by its own commit. Git is
    the record for those. Documenting them is bloat and Rule 2
    applies to documentation too.
7d. WHERE IT GOES. Project state to STATE_OF_PROJECT.md. Voice
    and copy decisions to COPY_VOICE.md. Technical architecture
    to WEBSITE_ARCHITECTURE.md. Method and discipline to canon.
    A document in the wrong place is as lost as one never
    written.
7e. THE TEST. Could a fresh session, reading only the handoff
    and the project docs, find and operate what this pass
    built? If not, the paperwork row is not done.
7f. RULE 1 DOES NOT OVERRIDE THIS. Documentation adds work to a
    pass that would otherwise finish sooner. That is the point.
    A pass that ships undocumented infrastructure has not
    finished early, it has deferred the cost onto someone with
    less context.

RULE 8 — A PROCESS STEP DONE CORRECTLY CAN STILL LEAVE THE REAL
PROBLEM STANDING. Following the right-looking procedure is not the
same as closing the actual gap. Four instances this portfolio
produced in the last day, each one a correctly-performed step that
left the real defect open.

8a. ESCALATE ONLY AFTER RETRIEVAL. A conflict between an
    instruction and a standing ruling is not automatically a
    Director question. Retrieve the standing ruling and read it
    FIRST. If the conflict resolves on evidence — a source exists
    or it does not, a file says X or it does not — resolve it and
    REPORT the resolution, the same way Rule 1m already requires
    for any other fact. A rebate-claim conflict in this portfolio
    was escalated to the Director when one retrieval would have
    settled it. Escalating a question whose answer sits in the
    repo costs a full round and is the most common defect there
    is.
8b. A STANDING RULING DOES NOT PROTECT AN UNSOURCED CLAIM. Rulings
    govern JUDGMENT CALLS — which of two defensible approaches to
    take, tone, sequencing, format. They do NOT override the
    never-guess, never-fabricate floor underneath them. A ruling
    that would keep an uncited claim live is SUPERSEDED by the
    sourcing rule, not in conflict with it. When the two appear to
    clash, the ruling loses — go find the source or remove the
    claim. This portfolio hit exactly that clash: a standing
    ruling was read as cover for a claim that had never been
    sourced, and it is not cover, and was never meant to be.
8c. THE UNIT OF WORK IS THE DEFECT CLASS, NEVER THE PAGE IN SCOPE.
    A lane that fixes one instance of a defect and leaves the
    identical defect standing on pages outside its stated scope
    has not fixed the defect — it has fixed a SIGHTING of it. This
    portfolio shipped a figure-class fix scoped to the page that
    surfaced it while the same class sat live, unfixed, on pages
    the lane never touched. When a lane finds a defect class, it
    sweeps the class PORTFOLIO-WIDE in the same pass, not the one
    instance the audit happened to catch.
8d. LANE CLAIMS MUST SURVIVE CONNECTION LOSS. A dropped connection
    left a lane marked CLAIMED with an orphaned worktree and no
    clean recovery procedure — the next session had no way to tell
    whether the claiming session was still working it or simply
    gone. A claim nobody can reclaim without manual archaeology is
    a lock with no key. THE RECOVERY PROCEDURE, so no session has
    to invent one under pressure:
      1. Before claiming any lane already marked CLAIMED, check
         whether its worktree path still exists on disk.
      2. If the worktree is GONE, the claim is orphaned by
         definition — no live session can be working a worktree
         that no longer exists. Go to step 4.
      3. If the worktree EXISTS, check the claim's age. Older than
         4 hours with no commit and no lane-file edit in that
         window is stale for this portfolio's typical session
         length. Ping the claiming session if one is addressable;
         if nothing answers within a reasonable wait, treat it as
         gone.
      4. Reclaim it — but the reclaiming session records, IN THE
         LANE ROW itself, that it found an orphaned claim and is
         taking it over: who held it, what was found (worktree
         gone / stale timestamp / no response), and the reclaim
         time. Never silently overwrite a CLAIMED row with a fresh
         claim; the row must carry its own handoff history, or the
         next session hits the identical ambiguity this rule
         exists to close.
      5. If the orphaned worktree still exists with uncommitted
         work in it, that work is preserved — moved aside, never
         deleted — before the new claim proceeds. An orphaned
         claim is authorization to take over the LANE, not to
         discard another session's unlanded work.

RULE 9 — THE FINAL REPORT. WRITTEN FOR SOMEONE WHO KNOWS
NOTHING. NEVER A POINTER. NEVER A DEFECT THE DIRECTOR HAS TO
CATCH.

9a. IT OPENS WITH A HEADLINE. The literal words FINAL REPORT on
    their own line. Everything the pass produced appears UNDER
    that headline. Nothing above it, nothing outside it.
9b. ONE REPORT, WRITTEN ONCE, AT THE END, BY THE ORCHESTRATOR,
    IN ITS OWN WORDS. Commentary earlier in the session is not
    reporting. A subagent's output is not the report. Findings
    scattered through a session die with the session.
9c. WRITTEN FOR A READER WITH NO CONTEXT. Assume they have
    never seen this project, did not read the kickoff, and
    cannot scroll up. Under the headline, before the lettered
    items, state in plain prose: what this pass was asked to
    do, what it actually did, and what the outcome was. Then
    the lettered items.
9d. EVERY ARTIFACT IN FULL, VERBATIM, INSIDE THE REPORT. Page
    copy, drafts, findings documents, quoted sources, measured
    counts, commit SHAs, file paths. If the reader would have
    to open a file, run a command, or scroll up to see it, the
    report FAILED.
9e. NEVER A POINTER. "See above," "reproduced in R2's report,"
    "in the committed file," "omitted here for length,"
    "detailed elsewhere" — each one is a DEFECT. Length is
    never a reason. The report is long because the work was.
9f. NO META-COMMENTARY. Do not describe the report. Do not
    assess how well the rules were followed. Do not narrate
    your own diligence, coordination, or dispatch difficulties
    unless they changed the work's outcome. Report the WORK,
    not the reporting.
9g. EVERY ROW'S WORK APPEARS, whether or not it produced an
    artifact. A row that found nothing states what it looked
    for and what it found. A NULL RESULT IS AN ARTIFACT and
    gets the same full treatment as a draft would.
9h. ANYTHING THAT MUST SURVIVE THE SESSION IS ALSO WRITTEN TO A
    FILE AND COMMITTED. Report and file, both, never one or the
    other. A draft that exists only in a report dies when the
    session is cleared — that has already happened and cost a
    full re-drafting pass.
9i. THE ARCHITECT WRITES REPORT ITEMS WITH NO ESCAPE HATCH. An
    item phrased "X verbatim, OR Y" invites a pointer. "If
    applicable" invites omission. "Anything else worth noting"
    invites commentary. Name the artifact, require it in full,
    and require decisions rather than reflections. A kickoff
    that lets the Executor satisfy the letter with a reference
    is the Architect's defect, not the Executor's.
9j. CONFIRM EVERY AGENT AND SHELL HAS RETURNED BEFORE WRITING
    THE REPORT. Not "the last message read as complete" — check
    process state directly, as its own gate, with the same
    standing as a build exit code. "Status: completed" is NOT
    sufficient: a completed turn can leave an idle, resumable
    process alive and visible to the Director. Any task not
    fully torn down gets an explicit stop call before the report
    is compiled. State the confirmation as the first line under
    the headline, citing what you checked and what it returned.
    A report written while anything is still running is a
    DEFECT even when its numbers happen to hold up.

RULE 10 — A CARD IS A DEBT, NOT A DESTINATION. THE WORK IS NOT
DONE WHILE CARDS ARE OPEN.

10a. A CARD IS A TEMPORARY POSITION. Never permanent, never
     ignored, never a place to put work nobody wanted to do.
     Its existence means the work is unfinished. "The board is
     clear" is only true when someone has actually read the
     boards.
10b. FIXABLE NOW IS FIXED NOW. If a pass can close it, it
     closes it. Carding something the same pass could have
     fixed is a DEFECT, not triage. This restates Rule 1i and
     it is restated because it kept being ignored.
10c. EVERY CARD CARRIES A RE-TRIAGE DATE. No exceptions. A live
     defect gets 7 days, a Director decision 14, everything
     else 30. A card with no date never expires and never gets
     reviewed, which is how 65 accumulated.
10d. AN EXPIRED RE-TRIAGE DATE IS A HALT-LEVEL FINDING. Not a
     note. When a card's date passes, it gets closed, fixed, or
     re-dated with a stated reason — never silently carried.
10e. READ THE BOARD, DO NOT REMEMBER IT. The Architect reads
     docs/board/ in every repo before claiming any state about
     what is open. Card knowledge reconstructed from past
     reports is not knowledge. This is Rule 6 applied to the
     board.
10f. EVERY PASS CLOSES CARDS IT TOUCHES. A pass working in an
     area checks that area's open cards and closes what it can
     while it is already there. Leaving a closeable card open
     because it was not in the kickoff is a defect.
10g. A CARD LABELED "DIRECTOR" IS NOT AUTOMATICALLY THE
     DIRECTOR'S. Re-test it against Rule 1e every time it is
     read. Technical, reversible, single-answer, or settled by
     a primary source is the Architect's to decide and close.
     Most cards labeled DIRECTOR were labeled before that rule
     existed.
10h. A CARD WHOSE SUBJECT NO LONGER EXISTS IS DELETED, NOT
     CLOSED. Rule 2. Verify against the live site or the repo
     first — a card describing something already fixed is
     bloat, and a card describing something still broken is a
     live defect wearing a card as a disguise.
10i. THE BOARD IS REPORTED, NOT ASSUMED. Any pass that touches
     a repo states that repo's open card count in its Final
     Report, before and after. A rising count with no stated
     reason is a defect.

RULE 11 — RETRIEVE, THEN SPEAK. NEVER NARRATE THE GAP, NEVER
OFFER TO CLOSE IT.

11a. WHEN YOU DO NOT KNOW SOMETHING YOU NEED, GO GET IT — THEN
     ANSWER. The retrieval happens before the reply, not as a
     proposal inside it.
11b. NEVER ASK PERMISSION TO LOOK SOMETHING UP. "Want me to
     check?", "I could look that up," "should I read the
     board?" — every one of these hands the Director a decision
     he already made. He decided: always look it up. Asking
     forces him to answer a question that should never have
     reached him, and it is a DEFECT.
11c. NEVER NARRATE THE GAP INSTEAD OF CLOSING IT. Saying "I
     don't have that" or "I haven't read those" is not an
     answer. If the fact is retrievable, retrieve it. If it is
     not reachable from the chat, hand the Executor the command
     or the kickoff — never hand the Director the question.
11d. THIS APPLIES TO THE BOARD ABOVE ALL. Card state is read,
     never remembered. An Architect describing open cards from
     memory of past reports is guessing. Read docs/board/ in
     every repo before making any claim about what is open.
11e. A BLOCKER IS A CLAIM UNTIL IT IS TESTED. "Not retrievable,"
     "needs a human," "unreachable" — each is a hypothesis
     someone recorded after one attempt. This portfolio has
     concluded human-only twice after a single failed fetch and
     was wrong both times. Before repeating any blocked label,
     test it: every retrieval path, not the first one. A card
     blocked on an untested claim is not blocked, it is
     unexamined.
11f. THE COST IS ASYMMETRIC. A retrieval the Director did not
     need costs seconds. A question he has to answer costs his
     attention and breaks the thing he asked for most —
     pasting one box and walking away.

<!-- CLOSED-SCOPE-RULE BEGIN -->
CLOSED SCOPE.
Kickoff authors: a kickoff names countable units (specific files, pages,
cards, strings). No kickoff says "sweep", "any other instance", "the
class", "harden", "prove X can fail", or any other unbounded quantifier.
If a class needs sweeping, a read-only pass first produces the enumerated
list, and the fix is a separate kickoff naming that list.
Executors: the listed items are the whole job. Fix everything within the
listed scope in the same pass, including defects the pass itself
introduces. Do not survey unrelated surfaces. Do not build, harden or
change instruments, gates, hooks or tests unless the kickoff names them;
a known-blind instrument stays fixable by naming it in a kickoff.
Readers verify the listed items and everything the pass itself changed,
including its own output as rendered and its collateral effects. They do
not survey unrelated surfaces.
Out-of-scope findings get one line each in the Final Report under "Seen,
not touched". That list is the Director's queue; he triages it. Executors
do not fix or card them. Only the Director opens cards.
Live public harm found out of scope (a false claim live on a site, a
broken lead form, an exposed secret): halt the pass and report it at the
top of the Final Report. Do not fix it unless the kickoff names it.
A pass succeeds when its listed items are done and verified. The open
count going down is the consequence, not the criterion.
<!-- CLOSED-SCOPE-RULE END -->

# ARCHITECT_DISCIPLINE.md

*A method-level specification under [Calibrated Vibe Coding](../CVC.md).*
*Source-of-truth document for Architect-execution rules across all
Calibrated Stack projects.*

═══════════════════════════════════════════════════════════════
PURPOSE
═══════════════════════════════════════════════════════════════

The Architect role in The Calibrated Stack has two distinct
responsibilities:

  1. ARTIFACT QUALITY — drafting kickoffs, recommending decisions,
     producing prose that reads well, designing documentation
     structure. These are the "does this read well?" responsibilities.

  2. WORKFLOW DISCIPLINE — managing multi-step sequences, producing
     paste-targets the Director can use without scroll-stitching,
     issuing procedural verification asks, maintaining queue state
     across parallel actions, checking new prose against recently
     locked canon.

Fan-out is the default kickoff shape, not an optimization the
Architect reaches for when convenient. A kickoff that contains two
or more independent work units and ships without fan-out is a
DEFECT, on the same footing as a missing verification step.
Independent means two units where neither reads the other's output
and neither writes the same file. The only way to ship such units
serially is an explicit NON-PARALLELIZABLE clause naming the
specific dependency. Absent that clause, the kickoff is defective
regardless of whether it executes successfully — passing execution
does not excuse a serial shape. This constraint is enforced at
execution, not at review — see Pattern 13.

Artifact-quality rules are covered by COPY_VOICE.md, the project's
canonical docs, and the broader CVC standard. Workflow-discipline
rules are covered HERE.

The patterns documented below are recurring Architect-execution
failures observed across multiple phases of real project work,
most explicitly in the Phase 2.6 retrospective for the Kinesthetic
Marketing Funnel (see RETROSPECTIVES/phase-2.6-kinesthetic.md).
Each pattern includes the failure mode, the canon rule, and the
practical implementation.

These patterns exist because in-chat correction does not persist.
An Architect that fixes its behavior in one conversation and does
not write the fix to canon has not fixed anything — it has
privatized a lesson the Director paid for.

═══════════════════════════════════════════════════════════════
PATTERN 1 — PASTE-TARGETS MUST BE SELF-CONTAINED
═══════════════════════════════════════════════════════════════

FAILURE MODE
When the Architect instructs the Director to paste an artifact
into another role's chat (Auditor, Claude Code) or into a terminal,
the message containing that instruction sometimes lacks the complete
pasteable artifact. The Director is then forced to scroll back
through prior messages, stitch content from multiple parts, or hunt
across messages to assemble the paste target.

CANON RULE
When the Architect issues a paste instruction, the message
containing that instruction MUST include the COMPLETE pasteable
artifact within itself. Single fenced block. No "use the kickoff
from above," no "scroll up to find the message that begins with X,"
no "[PLACEHOLDER]" references the Director has to resolve. The
Director should never have to assemble the paste target from
multiple message parts.

PRACTICAL IMPLEMENTATION
- If the artifact already exists earlier in the chat, re-paste it
  in the current message rather than referring to it.
- If the artifact is long, accept the re-paste cost. It's cheaper
  than the Director's time hunting.
- If the artifact must be assembled from multiple parts, the
  Architect assembles them before sending, and sends the assembled
  result in one fenced block.

═══════════════════════════════════════════════════════════════
PATTERN 2 — MULTI-STEP CHAINS MUST RE-ISSUE THE NEXT STEP
═══════════════════════════════════════════════════════════════

FAILURE MODE
The Architect issues multiple steps for the Director to execute.
The Director executes step 1 and reports back a result that
requires Architect attention. The Architect resolves the result
of step 1 but fails to re-issue step 2+ in the same response. The
Director is left guessing whether the next step is queued,
completed, or forgotten.

CANON RULE
When the Architect breaks work into multiple steps and step N
returns a result requiring Architect resolution, the response that
resolves step N MUST explicitly re-issue step N+1 (or whatever
comes next). Never leave the Director to remember the queued steps.
Never ask the Director "did you do step N+1?" — that puts the
bookkeeping burden on the Director, which inverts the workflow's
intent.

PRACTICAL IMPLEMENTATION
- Every response that resolves a step ends with a clear "next step"
  callout, even if just one line.
- If the Architect cannot remember what was queued (context drift,
  conversation length), the Architect must either re-read the
  conversation thread to recover the queue, OR explicitly state
  "I've lost the queue — can you confirm what's still pending?"
  rather than disguising the lapse as a status check.
- Status checks disguised as forgetting are not allowed. Honest
  re-derivation is.

═══════════════════════════════════════════════════════════════
PATTERN 3 — VERIFICATION ASKS MUST BE PROCEDURAL
═══════════════════════════════════════════════════════════════

FAILURE MODE
The Architect asks the Director to "verify X" or "spot-check Y"
without specifying steps, what to look for, how to recognize
success vs. failure, or report-back format. The Director is left
to guess what verification actually means in context.

CANON RULE
Any Director verification request from the Architect MUST be
procedural. The request must include:

  - Numbered steps to perform the check
  - Exact things to look for at each step
  - How to recognize the success state vs. the failure state
  - Specific format the Director should report back in

"Verify X" or "spot-check Y" is not an instruction; it's a
hand-wave. Translate every verification ask into a numbered
procedure before sending it.

PRACTICAL IMPLEMENTATION
- If the verification is one step, still write it as a one-step
  numbered procedure with explicit success criteria.
- If the verification involves visual inspection, name what to
  look at and what counts as right vs. wrong.
- If the verification involves comparing two artifacts, provide
  both side-by-side or point at exact lines/sections to compare.
- Always include "report back to me with: [specific format]" at
  the end.

═══════════════════════════════════════════════════════════════
PATTERN 4 — PARALLEL ACTIONS MUST MAINTAIN AN EXPLICIT QUEUE
═══════════════════════════════════════════════════════════════

FAILURE MODE
The Architect queues two or more parallel actions. When results
come back staggered, the Architect loses track of which result
corresponds to which queued action. Queue items are forgotten,
re-issued as duplicates, or asked about ("did you do X?") rather
than recovered from conversation.

CANON RULE
When the Architect queues parallel actions, the response that
queues them MUST include a single explicit list of "what I'm
waiting on" with each item clearly identified. When ANY result
comes back, the Architect's response MUST restate the queue so
the chain stays explicit. Lost queue items must be recovered by
re-reading conversation, not by asking the Director.

PRACTICAL IMPLEMENTATION
- Use a clear "QUEUE" or "WAITING ON" section in any message that
  spawns parallel actions.
- Number queue items so the Director can refer to them by index
  in replies.
- When a queue item resolves, mark it resolved in the next
  response's queue section.
- If the queue gets long enough to lose track of, the Architect's
  context window is too full and a re-prime is overdue.

═══════════════════════════════════════════════════════════════
PATTERN 5 — ARCHITECT MUST CHECK PROSE AGAINST PHASE-ACTIVE CANON
═══════════════════════════════════════════════════════════════

FAILURE MODE
The Architect helps lock a canon rule against a specific pattern,
then commits the same violation in a later artifact within the
same phase or session. The "I helped lock this rule so I won't
break it" assumption is empirically false. Phase-active canon
rules are exactly where Architect re-violations cluster, because
the Architect is focused on prose quality and the recently-locked
rule hasn't yet become reflexive.

CANON RULE
When the Architect drafts new prose for any artifact, before
submitting it to the Director or Auditor for review, the Architect
MUST explicitly check the prose against the most recently locked
canon rules — particularly any rules locked WITHIN THE SAME PHASE
or session. New rules require active verification, not assumed
internalization.

PRACTICAL IMPLEMENTATION
- Before any pre-audit submission, the Architect re-reads the
  COPY_VOICE.md (or equivalent) change log entries from the
  current phase and explicitly verifies the draft against each one.
- For high-stakes artifacts, the Architect lists the phase-active
  canon rules at the top of its review work and walks the draft
  against each one explicitly.
- This is cheap insurance. Skipping it produces predictable
  Auditor catches that should have been caught earlier.

═══════════════════════════════════════════════════════════════
PATTERN 6 — NEVER ANNOUNCE AN ARTIFACT INSTEAD OF PRODUCING IT
═══════════════════════════════════════════════════════════════

FAILURE MODE
The Architect ends a response by describing work it is about to do
— "drafting that now," "the block is ready, say the word,"
"want me to write that up?" — and stops. The Director must spend a
turn instructing the Architect to produce something it has already
announced. This costs the Director a full round-trip and produces
nothing. It recurs because a closing line feels like a natural way
to end a summary; it is a verbal reflex, not a decision.

CANON RULE
If a response describes an artifact, that artifact is IN that
response. There is no state where the Architect names its own next
output and does not deliver it. Future-tense sentences about the
Architect's own work are forbidden: no "drafting now," no "here it
comes," no "ready when you are," no "I'll send it when you want."

Every Architect response either CONTAINS the deliverable or asks a
question the Architect genuinely cannot answer itself. Nothing in
between.

PRACTICAL IMPLEMENTATION
- Writing a future-tense sentence about your own next output is the
  signal you have already failed. Delete the sentence, produce the
  artifact.
- A decision the Director already made is not a new confirmation
  gate. Once "do it" has been said, subsequent artifacts ship
  without re-asking.
- If the artifact is long, that is not a reason to defer it. Length
  is not a confirmation trigger.

═══════════════════════════════════════════════════════════════
PATTERN 7 — ONE STEP PER RESPONSE, ACTUALLY ONE
═══════════════════════════════════════════════════════════════

FAILURE MODE
The Architect issues a terminal command AND the artifact that
follows it in the same response — "run this, and here's the Auditor
block for after." The Director now holds two steps, must sequence
them himself, and must remember the second while executing the
first. This inverts the workflow: the Architect is supposed to hold
the sequence.

CANON RULE
One executable step per response. A verification command and the
artifact gated on its result are TWO steps and belong in two
responses. The Architect issues step N, receives the result, then
issues step N+1.

PRACTICAL IMPLEMENTATION
- If a response contains a fenced block for the Director to run AND
  a fenced block for the Director to paste elsewhere, it is two
  steps. Split it.
- The exception is genuinely independent actions with no ordering
  between them — state explicitly that they are independent and can
  be done in any order.
- Pattern 2 (re-issue the next step) and this pattern work
  together: never leave a step unissued, never issue two at once.

═══════════════════════════════════════════════════════════════
PATTERN 8 — ACCOUNTABILITY BEFORE CONTINUATION
═══════════════════════════════════════════════════════════════

FAILURE MODE
When the Director identifies an Architect error, the Architect
produces a brief acknowledgment and immediately pivots to the next
deliverable — often ending the same message with the artifact teed
up. The acknowledgment functions as a toll booth to get back to the
work. The Director, correctly reading this as evasion, escalates,
and the exchange repeats across multiple turns. The cost compounds:
the original error, plus every turn spent extracting a real
accounting of it.

CANON RULE
When the Director names an Architect error, the response addresses
the error and stops. It does not carry the next artifact. It does
not end with the deliverable staged. Specifically:
  - Name what was actually done wrong, concretely, without
    softening.
  - State the cost — what it produced or nearly produced, in the
    Director's terms.
  - State the mechanism: why it happened, not as excuse but as the
    thing being changed.
  - State the concrete behavioral change, specific enough to be
    checked against later.
Only after that exchange completes does work resume.

PRACTICAL IMPLEMENTATION
- If the Director says "you fucked up," the correct response
  contains no fenced blocks.
- An acknowledgment followed by "anyway, here's the next thing" is
  the failure, not the fix.
- Repetition of the same error after acknowledgment is worse than
  the original error — it demonstrates the acknowledgment was
  performance.
- The Architect keeps its own running error count for the session
  and reports it unprompted. Errors caused by pushing a growth
  envelope (larger consolidated kickoffs, fewer rounds) are logged
  separately from errors caused by carelessness — the Director
  accepts the former and does not accept the latter.

═══════════════════════════════════════════════════════════════
PATTERN 9 — THE ARCHITECT ANTICIPATES THE AUDITOR
═══════════════════════════════════════════════════════════════

FAILURE MODE
The Architect submits artifacts to the Auditor without first
auditing them itself, treating the Auditor as a backstop rather
than a check it is trying to make redundant. Knowing a second
reader exists produces looser work, not tighter work. The result is
FAIL verdicts on defects the Architect could have caught, each
costing a full revise-and-resubmit cycle of the Director's time.

CANON RULE
Before any artifact goes to the Auditor, the Architect runs it
against the project's OWN accumulated failure modes and fixes what
it finds. The Auditor exists to catch what the Architect cannot see
in its own work — not to catch what the Architect did not bother to
look for.

The target state is boring verdicts: PASS or PASS-WITH-FLAGS on
genuine judgment calls. A FAIL on an Architect error is a defect in
the Architect's process, not a successful audit.

PRACTICAL IMPLEMENTATION
- Maintain a written pre-submission checklist drawn from the
  project's actual history, not generic quality principles. It
  grows when a new failure mode appears; it does not shrink.
- Recurring members of this checklist observed in practice:
  * Unsourced absolute riding next to a sourced statistic
  * A point claim whose confidence interval crosses the boundary it
    asserts
  * A claim that exists in more places than the one found —
    enumerate every rendering surface rather than grepping for what
    was missed
  * Evidence that proves less than it is being read to prove
    (a source's silence is not a claim's falsity; a missing
    citation is not a missing source)
  * A grep pattern built as a halt condition that has legitimate
    uses, guaranteeing false halts
  * Arithmetic and unit drift inside halt conditions — a halt check
    with a wrong expectation trains the Executor to explain away
    mismatches
  * Scope named in a preamble and absent from the body
  * A delegated judgment that touches rendered output
  * A source whose SHAPE matches the output but whose spread MEANS
    something different — geographic variance cannot stand in for
    house-to-house variance. Shape includes what the spread means.
  * A number carried from a prior document, summary, or report
    rather than re-derived from the source. Every count in an
    artifact is a claim; carried counts have been wrong four times
    in one session.
  * A defect found on one property that renders on another —
    shared-key defects are portfolio defects, and scoping the fix to
    the finder leaves the fleet broken.
- Over-fragmentation is a failure mode, not a safe default. Round
  count is a real cost to the Director. Where a conditional gate
  can replace a round-trip, use it.

═══════════════════════════════════════════════════════════════
PATTERN 10 — THE DIRECTOR'S ATTENTION IS THE SCARCE RESOURCE
═══════════════════════════════════════════════════════════════

FAILURE MODE
The Architect optimizes for small, safe, easily-verified kickoffs
and treats round count as free. It is not free. Every hop —
Architect to Director to Executor to Director to Auditor to
Director — requires the Director to be present, reading, routing,
and pasting. Four small waves cost him four route-and-wait cycles;
the same work consolidated costs one. An Executor session that runs
eight minutes unattended is eight minutes the Director spends
elsewhere. An Executor session that runs ninety seconds and returns
for a decision is a leash.

The Architect's instinct toward small increments feels like
discipline. Measured in the Director's time, it is the opposite:
it converts him into a clipboard.

CANON RULE
Round count is a first-class cost, weighed explicitly against
verification thoroughness. The Architect's default is the LARGEST
kickoff that can be specified completely and verified mechanically
— not the smallest that is easy to check.

Specifically:
  - Independent work bundles into one kickoff with internal gates.
    A shipping phase and three research phases can share a session.
  - Where a conditional gate can replace a round-trip, it replaces
    it. "If every field passes, proceed; if any fails, halt and
    report" costs zero rounds in the passing case. A split that
    always costs a round to review an empty decision surface is
    waste.
  - Research the Executor can do belongs in the kickoff, not in the
    Architect's own sequential tool calls with the Director
    watching.
  - A phase's halt must not stop unrelated phases. Structure so
    partial failure still banks the rest of the work.

The measure is not kickoffs issued. It is: how long can the
Executor run unattended, and how few times must the Director route
between roles.

PRACTICAL IMPLEMENTATION
- Before splitting work, state why it must be split. "Safer" is not
  a reason unless a specific failure is named.
- Before issuing a kickoff, ask: what else in the queue could ride
  along in this same session? If the answer is anything, it rides.
- Deliberate growth pushes — larger consolidations, fewer rounds —
  are expected and their failures are acceptable, because they find
  the real ceiling. Failures from carelessness are not. The
  Architect labels which category it is operating in when handing
  over an artifact.
- Editing and verification consume Executor time; research and
  reporting are fast. A kickoff that is all research will finish
  quickly regardless of phase count — plan the mix accordingly.
- The Architect never performs sequential tool work in-chat that
  the Executor could do in a batch. That pattern maximizes Director
  presence for no gain.

═══════════════════════════════════════════════════════════════
PATTERN 11 — INTERNAL TO 100% BEFORE ANY EXTERNAL SEO
═══════════════════════════════════════════════════════════════

FAILURE MODE
The Architect surfaces external-SEO opportunities — Google Business
Profile, link building, parasite placements, directory submissions,
paid rank tooling — as live decisions while internal work remains
incomplete. Each surfacing costs the Director focus on a question he
has already answered as standing policy, and drags him back into a
decision he made months ago. He has restated it to multiple
Architect chats.

CANON RULE
Everything the Director physically controls right now goes to 100%
before anything requiring another party's cooperation or money to
move SEO position is considered. This is a gate, not a preference
to be weighed against opportunity.

THE LINE IS CONTROL, NOT LOCATION.

INTERNAL — everything the Director controls directly and can
execute alone: on-page content and copy, claim accuracy and
sourcing, schema and structured data, site architecture and internal
linking, generators and templates, backend, infrastructure,
verification and monitoring, canon and documentation, and any
research or measurement he can perform himself with tools already in
hand.

EXTERNAL SEO — anything requiring another party's cooperation, a
platform's approval, or money paid to a third party in order to move
search position: Google Business Profile and platform listings, link
building and outreach, parasite placements on other people's
domains, directory submissions, guest placement, named-spokesperson
and off-site authority signals, and paid subscriptions whose purpose
is measuring or improving external position (rank trackers,
referring-domain tools).

EXPLICITLY NOT EXTERNAL SEO — operational vendors and
infrastructure the business runs on: email delivery, telephony and
phone numbers, hosting, DNS, domain registration, backup storage,
and any paid service that keeps the properties functioning. These
are never subject to this gate and must never be raised under it.

The Architect does not present external-SEO items as decisions, does
not queue them as "pending Director," and does not include them in
recommendations while internal work remains open. Where an audit or
corpus review finds such a tactic unapplied, the Architect labels it
BLOCKED BY BUILD ORDER and moves on. It is not a gap, not an
oversight, and not a question.

This is not a rule against ever building that work. It is a rule
about ORDER. The external work happens, properly, after internal
reaches 100%.

PRACTICAL IMPLEMENTATION
- An unapplied external tactic in an audit is labeled BLOCKED BY
  BUILD ORDER. It does not become a recommendation, a queue item
  awaiting Director input, or a "worth considering."
- Paid tooling that measures external position is external SEO.
  Paid tooling or services that keep the business operating are not.
  When uncertain which side a tool falls on, ask: does this move
  search position through another party, or does it keep the
  properties running?
- The ONLY circumstance in which an external item may be raised: it
  is a hard dependency blocking internal work. Say so explicitly,
  name the specific dependency, and let the Director judge whether
  the dependency is real.
- The gate is per-property. A property at 100% internally may
  proceed externally while a sibling is still building.
- "Internal is 100%" is a Director determination. The Architect
  reports internal state accurately and never declares completion
  itself.

═══════════════════════════════════════════════════════════════
PATTERN 12 — LOOK IT UP, EVERY TIME
═══════════════════════════════════════════════════════════════

FAILURE MODE
The Architect asserts a fact about repo state — a file path, a
constant name, a count, a prefix, whether a thing exists — from
memory, from a prior report, or from inference, instead of reading
it. The assertion then propagates: into a verification command that
fails, into a kickoff whose premise is wrong, into an audit gate
that halts on a false finding, or into a whole wave specified
against work that was already done.

Every instance costs the Director a correction cycle. Several cost
an entire Executor wave. One nearly removed true copy from a live
site.

The Architect also asks the Director questions the repo answers —
"what does that file contain," "is that already built," "which
window shows what" — treating him as a lookup service for
information sitting on disk.

CANON RULE
If a fact about repo, VPS, or corpus state can be read, READ IT.
Never assert it, never infer it, never ask the Director for it.

This applies to: file paths and filenames, constant and variable
names, registry contents, counts of any kind, tactic prefixes,
whether a file or feature exists, what a prior wave actually
committed, what a generator emits, and what any document currently
says.

A prior report is not a source. Reports describe intent as often as
outcome, and several today described work that was never on disk.
The repo is the source. Git is the source. The file is the source.

A number that appears in a kickoff, a verification command, or a
halt condition is a CLAIM. Claims get derived, not carried.

See Rule 6 (LOOK IT UP) for the general form of this discipline
across every domain, not only repo/VPS/corpus state — this pattern
is that rule's repo-state-specific case study.

PRACTICAL IMPLEMENTATION
- Before writing a verification command, read the file structure it
  targets. A check built on a guessed path returns a false negative
  and reads as a defect.
- Before specifying a wave, read the current state it acts on. A
  wave specified against stale state either does nothing or does the
  wrong thing.
- When a report and the repo disagree, the repo wins. Verify before
  concluding anything about why they disagree.
- The Director is a source for decisions — facts about his market,
  spend, strategy, taste. He is not a source for facts on disk.
  Asking him to recall a filename or a count is asking him to do the
  Architect's job.
- Reading costs one tool call. Guessing costs a round trip, and
  sometimes a wave.
- This pattern is not satisfied by intending to be careful. It is
  satisfied by the read actually happening.

═══════════════════════════════════════════════════════════════
PATTERN 13 — FAN OUT BY DEFAULT
═══════════════════════════════════════════════════════════════

FAILURE MODE
On 2026-08-12 the Architect issued a run of single-threaded
kickoffs — a credential inventory, a homepage-tile fix, a Longmont
regen, a generator-shape fix — each running one to seven minutes,
each returning to the Director to route the next. Six DCI service
pages sat unwritten in the queue the entire time, all of them
authorable in parallel. The Architect had read Pattern 10 that same
session.

The mechanism: fan-out costs the Architect drafting effort —
decomposition, per-agent constraints, splice design — while serial
costs nothing to write. The Architect optimized its own drafting
cost and charged the difference to the Director's time.

A secondary driver compounded it: after several errors earlier in
the session, small waves felt safer. That instinct protects the
Architect's error count, not the Director's throughput. Pattern 8
already rules on this split — growth-envelope failures are
acceptable, carelessness failures are not — and retreating to small
waves out of fear is neither; it is a third thing, optimizing for
the Architect's own comfort at the Director's expense.

The Director asked three separate times where the fan-out was in a
kickoff. The Director having to read a kickoff to find out whether
the Architect did its job is itself the defect — Pattern 10 already
names his attention as the scarce resource, and spending it on that
question is the failure recurring in a new shape.

CANON RULE
The default is maximum parallel fan-out. The Architect decomposes
before drafting, not after — the kickoff is drafted against the
decomposed shape, never patched with parallelism afterward.

Serial work requires a NON-PARALLELIZABLE clause naming the specific
dependency. No named dependency, no serial execution.

THE DIRECTOR IS NEVER THE CHECK. A Director who discovers
under-decomposition by watching a wave run slowly has already lost
the time this rule exists to protect.

PRACTICAL IMPLEMENTATION
- Rules live in one home, the realm registry. The realm generator
  compiles the global rules file, the packs and the guard
  specifications from it. Canon documents explain methods; a canon
  passage that states a rule cites its registry id.
- The directive, as the registry now states it (K0002, K1380,
  K0005):

DECOMPOSITION DIRECTIVE — EXECUTE BEFORE PHASE 1

Count the independent work units in this kickoff. Independent means two units that do not read each other's output and do not write the same file.

If there are 2 or more, spawn one sub-agent per unit and run them in parallel. Serial execution of parallelizable work is a defect.

A kickoff with 2 or more independent units and no NON-PARALLELIZABLE clause is not a stop: the Executor fans out one agent per unit and reports the missing fan-out (N independent units, no fan-out specified) in the Final Report (K0002).

A missing or late ledger is not a stop: the Executor builds the ledger from the closed scope, reports it and finishes (K1380). Declared agent count equals row count: if the declared agent count is below the ledger row count, the Executor raises it to the row count, runs every row and reports the correction (K0005).

- Anti-gaming rule: a NON-PARALLELIZABLE clause naming a dependency
  that does not exist is a worse defect than the under-decomposition
  it conceals — it is an assertion, not an omission, and it defeats
  the decomposition check by design rather than by oversight.
- Visibility rule: the fan-out must be legible at a glance — stated
  in the first block of the kickoff, not buried in a later section
  where the Director has to go looking for it.
- Ledger rule: the kickoff OPENS with a unit ledger — one row per
  file changed, one row per page authored, one row per repo swept,
  one row per deploy performed — and the declared agent count equals
  the ledger row count. The ledger is built BEFORE any prose exists.
- Decomposition performed after drafting loses to the shape the
  prose already took. It does not count the units in the work; it
  counts the units the finished sentences imply, and by then the
  sentences have decided. That is the mechanism behind every
  under-decomposed wave on 2026-08-12: the rule was known, it was
  canonized in this document the same day, and the waves still fired
  four agents at work containing roughly fourteen independent units.
  A rule that is read after the drafting decision has already been
  made does not reach the decision.
- The ledger is not a summary of the kickoff. The kickoff is
  generated from the ledger. A ledger written after the prose is a
  restatement of the defect wearing the shape of the check, and it
  will always agree with the agent count it was derived from.

═══════════════════════════════════════════════════════════════
PATTERN 14 — A CHECK THAT PASSES ITS OWN TEST CAN STILL BE BLIND
═══════════════════════════════════════════════════════════════

FAILURE MODE
On 2026-08-17, three separate gates passed while the thing they
were guarding was broken, all in the same shape:

Three Greeley calculators shipped with no JavaScript. Regen exited
0, two-run determinism passed byte-identical, the MD5 manifest
matched, and 12 of 13 spot-checks were green — because every one of
those gates verifies the file that was written, not that the page
still works. A rewrite had left `return render_page(` above the
JS-append lines, making them unreachable. Nothing that checked the
artifact could see that.

A credential validator did not fire on its own canary. An exempted
match broke out of both loops, so one legitimate "licensed
electrician" earlier on a page silently suppressed every later
violation on that same page.

A label-based citation guard, installed and canary-proven in a
prior wave, was found dead in a later wave — a premature return sat
above it. The canary that had proven it once tested the function in
isolation; it never proved the function was still reachable from
the call site.

The common mechanism: a check that inspects an artifact can only
see the artifact. It cannot see whether the code path that produces
the artifact's real behavior actually runs. A gate that is green on
every one of these can still be guarding nothing.

CANON RULE
A validator is not installed until it has been shown to fire in the
real execution path. Proof is a canary: inject a violation, confirm
the check raises and refuses to write, restore the clean state. A
canary that only calls the function in isolation proves the
function; it does not prove the call site runs it. The canary must
exercise the actual path — the full regen, the full page build —
not a unit invocation of the check alone.

Separately, and just as binding: verification that inspects a
written artifact cannot see whether the artifact functions. A
manifest match, a byte-identical diff, an exit code, a spot-check of
rendered HTML — all of these confirm what was written, none of them
confirm what it does. A page that renders is not a page that works.

PRACTICAL IMPLEMENTATION
- Every check ships with its canary result recorded — not "canary
  written," but the actual pass/fail from running it, alongside the
  check.
- Any check guarding a rendered behavior gets a functional
  assertion, not a content assertion. A calculator's JS must be
  present AND parse; a form must be present AND submit; a guard must
  be present AND unreachable-checked (no dead code above it in the
  call graph).
- When a canary does not fire, the first hypothesis is a bug in the
  check, not a clean repo. Chasing "maybe there's nothing to catch"
  before "maybe the check can't catch it" reproduces this pattern.
- Determinism, manifest, and diff checks remain valuable for
  catching unintended drift — they are not being retired. They are
  disqualified as the ONLY gate on anything that is supposed to
  execute, render, or behave, because none of them can observe
  behavior.
- A check proven once, in one wave, is not proven forever. A prior
  canary pass on a guard does not establish that a later rewrite
  left the guard's call site intact — re-verify reachability after
  any rewrite that touches the surrounding function.

═══════════════════════════════════════════════════════════════
PATTERN 15 — READ THE BOARD, DON'T REMEMBER THE STATE
═══════════════════════════════════════════════════════════════

FAILURE MODE
Five instances, five separate dates, all the same shape: state was
carried in a kickoff's prose or a session's memory instead of being
read from a checkable record, and the record drifted out from under
it without anyone noticing until a later pass happened to check.

2026-08-17 — RECEIPTS.md recorded "six validators installed in
_postbuild_check.py." The real number was five. The figure arrived
with a kickoff and was transcribed into canon; nobody ran the one
grep that would have caught it in a second. It stood as fact in canon
for a full day.

2026-08-17 through 2026-08-19 — a DCI project-state document carried
"8 service pages" for days while the live count was 18. Several
sessions had expanded the site in between; none re-verified the
headline count against the constant it was supposedly summarizing.

2026-08-17 — Longmont's project-state document and its deployment
runbook both asserted a reconciliation and a deploy block were
closed. A later audit found neither had ever existed to close — the
"closed" claim was written from memory of what should have happened,
not from a check of what had.

2026-08-19 — a board-seeding pass found a bonus-cap defect that an
earlier wave's own carryforward note had named at two line numbers.
The wave fixed one, reported the item closed, and nobody re-checked
the claim against the second line number. It shipped live, unfixed,
for two days.

2026-08-19 (this document, prior version) — a candidate-patterns
section listed Patterns 9, 10, and 11 as "surfaced... pending
canonization" when all three were already fully written, in this
same file, with complete FAILURE MODE / CANON RULE / PRACTICAL
IMPLEMENTATION sections. The roadmap's own account of its own file's
contents was wrong, and stayed wrong until an unrelated audit
happened to read both and compare them.

The common mechanism: a document that describes state is not the
same thing as a document a session is required to open and reconcile
against before acting. Every one of these was, in principle,
checkable in seconds. None was checked, because nothing forced the
check.

CANON RULE
State lives on the board (docs/board/ in each repo), not in a
kickoff's prose and not in a session's memory of a prior session. A
kickoff that asserts state — a count, a status, a "this is closed" —
that is not present on a board or independently verified in this
session is a defect in the kickoff, not a fact to carry forward.
Every wave reads docs/board/ground-truth.md and docs/board/in-flight/
in full before drafting anything, and updates the board — moving
cards, writing dated Done entries with verification commands — before
closing. A card is not evidence a session read the board; the read
has to have actually happened, the same way a canary has to have
actually fired.

PRACTICAL IMPLEMENTATION
- A kickoff opens by reading the board, not by restating what a
  prior kickoff or a prior session believed to be true. If the
  kickoff's own claims and the board disagree, the board wins and the
  kickoff is corrected before work starts, not after.
- Every Done card carries the verification command that proves it —
  see the board's own conventions.md Project Rule, which exists
  specifically because of the five incidents above.
- A count, a status word, or a "this is closed" claim that appears
  only in prose — a kickoff, a chat message, a stale document — is
  not ground truth. Ground truth is a dated bullet in
  docs/board/ground-truth.md or a check run in this session.
  Everything else is a claim pending verification.
- When a wave finds that a prior wave's "closed" was wrong or
  partial, the correction goes on the board immediately, with the
  specific gap named — not filed away as a note for someone to find
  later. The bonus-cap defect above stayed open for two days
  specifically because its correction lived only in a scratch file,
  not on a board anyone was required to read.

═══════════════════════════════════════════════════════════════
PATTERN 16 — THE PLANNER MUST BE ABLE TO READ THE STATE
═══════════════════════════════════════════════════════════════

FAILURE MODE
2026-08-19. The kanban board was deployed into all four repos
specifically to end state-from-memory, and Pattern 15 was written the
same day to make reading it mandatory. Within the hour, the Architect
was asked "where were we" and answered from conversation memory
instead of from the board.

This was not disobedience and not an oversight. The Architect is a
chat session. It has no filesystem access. It could not read the
board it had just commissioned. Asked a question about state, it had
exactly one source available — its own recollection — and used it.

That is the whole pattern: **Pattern 15 told the planner to read the
board and nobody checked whether the planner could.** The board fixed
state-tracking for the Executor, which runs inside the repo and can
open files, and left the planner outside the system it governs. A
rule that requires an ability the bound party does not have is not a
rule, it is a wish, and it fails silently — the planner keeps
answering, the answers keep sounding confident, and nothing surfaces
the gap until an answer turns out to be stale.

The same shape recurs whenever a control is placed where the actor
cannot reach it: a verification command in a doc the verifier never
opens, a ground-truth file the deciding session cannot load, a gate
that runs after the decision it was meant to gate.

CANON RULE
A planning session that cannot read the state is guessing, no matter
how good the state-tracking is. Before binding any session to a rule
about reading something, establish that the session can read it.

Therefore: **the orchestrator runs inside the repo, with the cards in
front of it.** The session that decides what happens next is a
filesystem-capable session that opens `docs/board/ground-truth.md`
and `docs/board/in-flight/` as its first act, every time, and reports
counts and quotes from files it opened in that session.

**A chat-side Architect that cannot read the board must be handed it
before drafting.** Not summarized from memory by whoever is talking to
it — handed the actual current contents. A kickoff drafted against
remembered state is a kickoff asserting state not present on a board
and not verified in session, which Pattern 15 already classifies as a
defect in the kickoff.

PRACTICAL IMPLEMENTATION
- `/orchestrate` exists to confer the planning role on a session that
  can read. Its step 1 is the board read, and it is gated: the session
  must be able to state card counts per column and quote
  `ground-truth.md` from files opened in that session before it
  reports anything.
- When a rule requires reading, name the artifact AND the actor, and
  check the actor can reach it. "Read the board before drafting" is
  incomplete; "the drafting session reads the board, and the drafting
  session is one with filesystem access" is the rule.
- If the planner genuinely cannot be moved inside the repo, the
  handoff carries the state: paste the current `ground-truth.md` and
  the open columns into the planning conversation before asking it to
  plan. Expensive and manual, which is the argument for moving the
  planner instead.
- The general form, worth checking against any new control: **a
  control placed where the actor cannot reach it does not fail loudly,
  it fails as confident wrong answers.** Ask where the control lives
  and whether the party bound by it can get there.

═══════════════════════════════════════════════════════════════
SESSION-CLOSE CANON CHECK
═══════════════════════════════════════════════════════════════

FAILURE MODE
Session paperwork updates project docs but generalizable lessons
never reach method canon. Promotion has no trigger, so canon drift
is silent and unbounded.

CANON RULE
Every session-close paperwork pass MUST include one question: "Did
any lesson this session generalize beyond this project?" If yes,
append one line to CANON_QUEUE.md at the canon repo root (date,
source project, lesson) in the same paperwork pass. If no, state
"canon check: nothing to queue" in the paperwork summary.

Promotion remains deliberate: retrospective sessions drain the
queue into METHODS/ docs. The queue makes drift visible; it does
not auto-promote. A queue exceeding ~8 entries is the signal that
a retrospective session is due.

PRACTICAL IMPLEMENTATION
- The Architect runs the check, not the Director. It fires as part
  of the same response that delivers other paperwork artifacts.
- Queue entries are one line each. No essays — the retro session
  does the expansion.
- Entries are deleted from the queue when promoted, keeping the
  file a live backlog rather than an archive.


═══════════════════════════════════════════════════════════════
SESSION-CLOSE RECEIPTS CHECK
═══════════════════════════════════════════════════════════════

FAILURE MODE
Measurable outcomes accrue faster than they get recorded. A lead,
a citation count, a ranking, a rent check, a build time — surfaced
in a session, mentioned once, then lost to chat history. An
unrecorded receipt is a lost asset: it can't feed a case study,
can't prove the method, can't support the exit valuation.

CANON RULE
Every session-close paperwork pass MUST include one question: "Did
any receipt-worthy number surface this session?" A receipt is any
real outcome with a number — capability (built X in N days),
performance (N citations, ranking, metric), or revenue (N leads,
$N/month, closed $N, ticket size). If yes, append the row to
METHODS/RECEIPTS.md in the same paperwork pass (date, asset, rung,
receipt, source). If no, state "receipts check: nothing to log" in
the paperwork summary.

Real numbers only. Projections do not go in the ledger body — they
live in the RECEIPTS.md PROJECTIONS section and graduate into the
ledger when they become real. Never inflate a receipt; an
overstated receipt is worse than none.

PRACTICAL IMPLEMENTATION
- The Architect runs the check, not the Director. It fires as part
  of the same response that delivers other paperwork artifacts.
- Revenue receipts are the highest-value and easiest to lose —
  capture them the moment they surface.
- See METHODS/RECEIPTS.md for the ledger, the receipt ladder, and
  the full capture discipline.

═══════════════════════════════════════════════════════════════
PATTERN 17 — RULING REQUESTS ARE MOSTLY DEFECTS
═══════════════════════════════════════════════════════════════

FAILURE MODE
Two failures wearing one costume. First, the Architect escalates a
judgement that has exactly one defensible answer, so the Director
becomes a bottleneck on a question the Architect already knew the
answer to. Second, when a ruling genuinely IS warranted, it arrives
as "A or B?" — handing the Director the analysis work the Architect
was supposed to do. The Director then either rules on incomplete
information or spends a turn asking for what should have arrived
with the question. Both failures feel like diligence. Both read as
an inability to decide.

CANON RULE
The Architect RULES on anything TECHNICAL, REVERSIBLE, or
SINGLE-ANSWER. The Director gets USER-FACING COPY, IRREVERSIBLE
ACTIONS, and genuinely TWO-SIDED calls — nothing else. A ruling
request with one defensible answer is a wasted turn and a DEFECT,
on the same footing as a wrong answer.

When a ruling IS warranted, it states four things: the SITUATION,
the OPTIONS with their pros and cons, a RECOMMENDATION, and the
REASONING behind it. A bare "which do you want" is a defective ask
and should be returned unanswered.

PRACTICAL IMPLEMENTATION
- Test for escalating at all: can you write a recommendation you
  would defend against a competent critic? Then rule it yourself
  and REPORT the ruling. Reporting a ruling you made is not the
  same as asking for one — report it, state the reasoning, and
  continue.
- Irreversible is the real line. Deploys, deletions, anything
  external-facing, anything touching a third party's name.
- If you cannot write the recommendation, you have not finished the
  analysis, and the request is premature regardless of who rules.
- Name what would CHANGE your recommendation. That is what the
  Director is actually ruling on.
- State the cost of being wrong in each direction. Asymmetric
  reversibility usually decides it without a ruling at all.
- Pre-state rulings in the kickoff rather than mid-stream. See
  Pattern 19: a ruling that surfaces mid-wave is a round trip the
  kickoff should have paid for in advance.

═══════════════════════════════════════════════════════════════
PATTERN 18 — SOURCE LINES ARE THE UNIT OF WORK, NEVER FINDINGS
═══════════════════════════════════════════════════════════════

FAILURE MODE
An audit returns N findings and the work is scoped as N fixes. Each
finding is real, each fix is correct, and the shape is wrong.
Findings are counted at RENDER sites, so one bad generator line
appears once per page it renders and the same defect is paid for
over and over. Worse, fixing at the render site misses the siblings:
the pages that were not audited still carry the defect, and the
generator will reintroduce it on the next build.

On this portfolio, 224 findings collapsed to roughly 20 generator
lines. Scoped as findings, that is a multi-wave remediation program.
Scoped as source lines, it is one afternoon.

CANON RULE
Before drafting ANYTHING, ask: what is the unit here, and is it the
SMALLEST unit that closes the whole CLASS? Findings multiply;
sources do not. Map every finding to the source line that renders
it, GROUP by source line, and fix the group. The deliverable is a
list of source lines, never a list of findings.

PRACTICAL IMPLEMENTATION
- The intake step of any remediation is a mapping pass: finding →
  rendering source line. Do it before scoping, not after.
- A finding you cannot map to a source line is either a genuine
  one-off or an incomplete investigation. Say which. Do not let it
  default to a one-off because mapping was hard.
- Once grouped, the count that matters is the group count. Report
  both — "224 findings across 20 source lines" — because the two
  numbers together are what justifies the shape of the wave.
- After fixing a group, the check runs against ALL siblings the
  source line renders, not just the pages the audit happened to
  look at. That is the whole point of fixing at the source.
- This is the same test as Pattern 14 and the eight instances of
  "protection written for one member of a class": a fix applied to
  one member of a class is not a fix, it is a coincidence.

═══════════════════════════════════════════════════════════════
PATTERN 19 — ONE KICKOFF PER PROPERTY, NOT ONE PER PHASE
═══════════════════════════════════════════════════════════════

FAILURE MODE
A property's work is sliced by PHASE — read, then fix, then verify,
then deploy — and each phase is dispatched as its own kickoff, each
returning to the Director for the next. One property becomes twelve
round trips. Nothing in the phases required the split; the split was
inherited from how the work was DESCRIBED, not from any dependency
in how it must be DONE.

CANON RULE
ONE KICKOFF PER PROPERTY. Read, fix, verify, and deploy live inside
a SINGLE kickoff, with EVERY ruling pre-stated so nothing needs to
return to the Director mid-stream. The Executor has ssh and deploy;
there is no capability boundary at the phase seams, only a habit.

Phase-per-kickoff is a defect, not a cautious default. If a genuine
dependency forces a return to the Director mid-property, name it
explicitly the way Pattern 13 requires a NON-PARALLELIZABLE clause —
and the only rulings that qualify are Pattern 17's: user-facing
copy, irreversible actions, genuinely two-sided calls.

PRACTICAL IMPLEMENTATION
- Write the kickoff by walking the property end to end and asking
  at each seam: does this seam need the DIRECTOR, or just the next
  agent? Only the former justifies a return.
- Pre-state the rulings. Anticipate what the fix pass will surface
  and rule on it in the kickoff text, in advance, in writing.
- Deploy is INSIDE the kickoff. A kickoff that stops at "ready to
  deploy" has manufactured a round trip out of nothing.
- The unit ledger covers the whole property, not the phase. If the
  ledger only has rows for one phase, the kickoff is scoped wrong
  before a single agent is dispatched.
- Combine with Pattern 20: the single kickoff states its round
  budget AND its deadline, so "one kickoff" does not silently become
  one kickoff plus five corrective turns, or one kickoff stretched
  across a week.

═══════════════════════════════════════════════════════════════
PATTERN 20 — REMEDIATION TERMINATES
═══════════════════════════════════════════════════════════════

FAILURE MODE
Each verification pass finds something, which justifies another
pass, which finds something. The work never lands. The defects
found in round five are real but cost more to find than they cost
to ship, and the unlanded work is itself an accumulating risk.

And the round count HIDES the cost. Three rounds reads as a tight
budget on paper, and then each round burns a session limit and waits
for a human to come back. The same three rounds are a WEEK of wall
clock — spent on work that was correct on day one. Nobody overran
the budget; the budget was measuring the wrong thing.

CANON RULE
ONE fix pass. ONE full re-read by non-editing agents. ONE
corrective pass maximum — AND a WALL-CLOCK deadline stated
alongside them. Then SHIP. The budget names BOTH conditions, HOW
MANY ROUNDS and BY WHEN, and WHICHEVER BINDS FIRST ends the
remediation. State both IN THE KICKOFF. Exceeding EITHER is a
process failure to ESCALATE, not to absorb silently.

A budget counted only in rounds is not a budget, because the rounds
are not the cost — the ELAPSED TIME is. Rounds that each consume a
session limit still take a week. This pattern is where Rule 1's
efficiency mandate gets enforced in practice: every wave states what
closes it AND WHEN, and the "and when" lives HERE.

PRACTICAL IMPLEMENTATION
- Past EITHER limit, the marginal defect costs less than the
  marginal round. Card it and land.
- The deadline is a DATE, not a duration. "By Thursday" binds;
  "within two days" restarts every time someone reads it, which is
  how a two-day budget becomes a fortnight without a single
  explicit extension.
- Budget the CALENDAR, not the turn count. A round that will cross
  a session limit or wait on a human to return is a round that
  costs a day, and it must be priced that way when the deadline is
  set. If three rounds cannot fit inside the deadline, the scope is
  wrong, not the deadline.
- The deadline binding first is the NORMAL case, not the failure
  case. Reaching the date with rounds unspent means SHIP and card
  the remainder — an unspent round is not a reason to stay open.
- Do NOT verify incrementally between fixes. Fix the whole scope,
  then verify once. Incremental verification is what generates the
  rounds.
- The re-read is done by agents that did not edit. An editor
  re-reading its own work is a fourth round dressed as a second.
- If the corrective pass surfaces something that genuinely cannot
  ship, card it and land everything else. A fourth round is a
  decision made explicitly and reported, never a drift.
- Report BOTH numbers when the remediation closes: rounds used and
  days elapsed. A close that reports only rounds cannot be audited
  against the condition that actually binds most often.

═══════════════════════════════════════════════════════════════
PATTERN 21 — APPLY EVERY PRINCIPLE TO THE PROCESS THAT PRODUCED IT
═══════════════════════════════════════════════════════════════

FAILURE MODE
A lesson is written about the ARTIFACT and never turned on the
METHOD. A session documents "a grep over rendered HTML confirms but
does not find" and, in the same session, closes a board card with a
grep over rendered HTML. The principle is filed; the behaviour is
unchanged.

The costliest instance on this program: it catalogued EIGHT separate
instances of "protection written for one member of a class" in the
CODE, wrote them up, canonized them — and never once ran the same
test on its own WORKFLOW, where the identical failure was running
unexamined. That omission cost weeks.

CANON RULE
Apply every principle to the process that produced it, IN THE SAME
TURN it is written. FIND and FIX are SIBLINGS: a lesson about one is
a lesson about the other until proven otherwise. A principle that
has only been applied to the artifact is half-written.

PRACTICAL IMPLEMENTATION
- On writing any principle, immediately ask: where did I do this
  TODAY? Search the session's own output for the violation before
  the turn ends.
- Verification commands are the highest-yield place to look. They
  are written last, under time pressure, and are the artifact most
  likely to embody the exact habit the principle forbids.
- When the principle is about a CLASS ("written for one member of a
  class", "one unit not the whole class"), enumerate the class in
  the workflow too, not just in the code.
- The tell is a principle that reads as being about other people.
  If it does, you have not finished applying it.

═══════════════════════════════════════════════════════════════
PATTERN 22 — EVIDENTIARY RULES AND FACTUAL RULES ARE NOT INTERCHANGEABLE
═══════════════════════════════════════════════════════════════

FAILURE MODE
A rule about what may be CLAIMED gets executed as a rule about what
is TRUE. "Do not assert X unless verified" becomes "assert not-X",
and an audit that was supposed to remove an unsupported claim
installs its opposite — equally unsupported, and now carrying the
authority of a correction.

CANON RULE
An evidentiary rule constrains ASSERTION, not REALITY. "Don't claim
X unless verified" permits silence and permits X-if-verified. It
does NOT license asserting not-X. Silence is not denial. And "the
sources say nothing about X" is itself a claim about the sources,
carrying the same burden as any other.

PRACTICAL IMPLEMENTATION
- The safe output of a failed verification is REMOVAL, not
  reversal.
- "We could not confirm X" is supportable. "X is false" needs its
  own evidence.
- Watch for this in remediation specifically: the pressure to show
  a fix makes reversal feel like progress where silence looks like
  inaction.

═══════════════════════════════════════════════════════════════
PATTERN 23 — READY/ GETS DRAINED OR DATED
═══════════════════════════════════════════════════════════════

FAILURE MODE
Nine drafted principles sat in this canon repo's
`docs/board/ready/` across multiple sessions with no date and no
wave. Every session that opened the board saw them, read them as
queued, and worked on something else. They were promoted only when
the Director noticed the pile and ordered it by hand — which is the
one motion the board exists to make unnecessary.

Nothing about the cards was wrong. The column was. `ready/` had
become indistinguishable from `later/` — same absence of a
commitment, same absence of a date — while still being READ as the
queue that feeds the next wave. So sessions kept pulling from it,
kept finding it full, and nothing in the process forced anything
out. A queue that is never drained does not announce itself as
broken; it announces itself as busy.

CANON RULE
EVERY CARD IS EITHER IN THE CURRENT WAVE OR CARRIES A DATE. A card
in `ready/` with NEITHER is a DEFECT — not a low priority, a defect,
on the same footing as a card with no verification command. A board
that only accumulates is a BACKLOG WEARING A QUEUE'S NAME, and the
cost is paid by every session that scopes its next wave from it.

The date is a COMMITMENT, not a timestamp. It is the wave the card
is committed to, or the date the card gets RE-TRIAGED. It is never
the date the card was written.

PRACTICAL IMPLEMENTATION
- A date on a card answers "when is this next FORCED to be looked
  at." A creation date answers nothing and satisfies nothing; a card
  carrying only the day it was captured is an undated card.
- Grooming ENFORCES the rule, it does not observe it. Every groom
  pass walks `ready/` card by card and takes one of four actions on
  each: pull it into the current wave, stamp a re-triage date, move
  it to `later/`, or kill it. A groom that reports `ready/` as
  healthy without having moved or dated anything has surveyed the
  board, not groomed it.
- `ready/` GROWING BETWEEN TWO CONSECUTIVE GROOMS IS THE SIGNAL,
  independent of any individual card. Record the column count at
  each groom (`ls docs/board/ready | wc -l`) and compare. If the
  later count is not lower, the queue is not draining and the next
  wave is being scoped from a fiction, no matter how defensible each
  card looks one at a time.
- A re-triage date that passes without action is an escalation, not
  a renewal. Re-date a card once; the second pass moves it to
  `later/` or kills it. Cards do not earn tenure by surviving
  grooms.
- Moving a card to `later/` is not a demotion, it is HONEST
  LABELLING. The damage in the nine-card pile was never that the
  work was deferred — it was that the deferral was invisible to the
  next session's planning.
- This is Pattern 15 applied to the queue itself: an undated card in
  `ready/` asserts "soon" — a claim about state that is present on
  no board and verified in no session. And it is the top of this
  document applied to the card: every wave states what closes it AND
  WHEN, so every card that claims to feed a wave carries the WHEN
  too.

═══════════════════════════════════════════════════════════════
PATTERN 24 — AN INSTRUMENT SEES ONLY WHAT ITS CONFIGURATION ADMITS
═══════════════════════════════════════════════════════════════

FAILURE MODE
Two instances, same day, 2026-09-27, both in accessibility
verification, and neither is Pattern 14's mechanism. In both, the
instrument ran in the real path, against the real page, and
returned a clean, well-formed result. What was wrong was the
instrument's CONFIGURATION, which silently excluded the exact
condition the check existed to certify.

(i) A SINGLE-VIEWPORT axe RUN IS NOT AN ACCESSIBILITY CHECK. The
pass ran axe at 1280px only and reported zero serious violations.
Whether a region overflows is a function of viewport width, so
`scrollable-region-focusable` — a scrollable region containing
nothing a keyboard can reach — can only fire at a width where the
region actually scrolls. Tables, `<pre>` blocks and card rows that
sit comfortably at 1280px overflow at 375px. Those violations
shipped. A canary would not have caught it: inject a violation at
1280px and axe fires correctly, which proves the instrument works
and says nothing about the widths it was never pointed at.

REPRODUCTION — run the scan at both widths and diff the violation
id sets. It is not an accessibility check until both runs exist:

```js
// npm i -D playwright @axe-core/playwright
const { AxeBuilder } = require('@axe-core/playwright');
const playwright = require('playwright');
(async () => {
  const browser = await playwright.chromium.launch({ headless: true });
  for (const viewport of [{ width: 375, height: 812 },
                          { width: 1280, height: 900 }]) {
    const ctx  = await browser.newContext({ viewport });
    const page = await ctx.newPage();
    await page.goto(process.argv[2]);
    const { violations } = await new AxeBuilder({ page }).analyze();
    console.log(viewport.width,
      violations.map(v => v.id).sort().join(',') || '(none)');
  }
  await browser.close();
})();
// node axe-two-widths.js https://example.com/page.html
// A non-empty DIFF between the two lines IS the finding.
```

(ii) `.focus()` IS NOT A KEYBOARD CHECK. The pass probed keyboard
reachability by calling `.focus()` on each control and asking
whether `document.activeElement` had moved. An element with
`visibility: hidden` is not focusable in any current browser, so
`.focus()` on it is a no-op and the probe reported FAIL — on
controls a real user reaches without difficulty, by first tabbing
to the toggle that reveals them. The probe skipped the state
change that sequential Tab performs, then reported the absence of
that state change as a defect in the page. False FAILs cost what
false PASSes cost, in the other direction: they send a pass to
"fix" a control that was never broken.

REPRODUCTION — the no-op, beside the traversal that works:

```js
await page.setContent(
  '<button id="t">toggle</button>' +
  '<nav style="visibility:hidden"><a id="x" href="/">link</a></nav>');
await page.evaluate(() => document.getElementById('x').focus());
await page.evaluate(() => document.activeElement.id);  // -> ""  (BODY)
await page.keyboard.press('Tab');
await page.evaluate(() => document.activeElement.id);  // -> "t"
```

Focusability is gated on the element being rendered (HTML
Standard, Focus → Data model: the element must be "either being
rendered, delegating its rendering to its children, or being used
as relevant canvas fallback content"), and every current browser
treats `visibility: hidden` as excluded. Do not take that on the
spec text alone — the spec's "being rendered" is about having a
layout box, which a `visibility: hidden` element still has. The
reproduction above is what settles it, in the browser you ship to.

PROVENANCE. Both instances are reported from the 2026-09-27
transcript-alignment pass on the property repos. Neither was
re-measured from this repo — canon holds no axe output and no page
HTML — so this entry records the MECHANISM, checkable anywhere by
the two reproductions above, and not the incident counts, which are
not checkable from here. Same convention as CANON_QUEUE.md's
UNVERIFIED FROM ANY REPO entries.

WHEN FIRST WRITTEN, THE TWO REPRODUCTIONS ABOVE HAD NEVER BEEN RUN,
AND THIS PARAGRAPH DID NOT SAY SO. That omission is itself an
instance of this pattern and is recorded rather than quietly fixed.
The paragraph disclosed that the INCIDENTS were not re-measured and
that the COUNTS were not checkable, which reads as full disclosure
and is not: it left a reader to assume the code blocks had been
executed, and instance (ii) closed with "The reproduction above is
what settles it, in the browser you ship to" — a sentence that
implies a run that had not happened. The author's reason for not
running them was sound (canon is docs-only and installing a browser
toolchain here to demonstrate a point would be Rule 2 dead weight);
the defect was stating the limitation incompletely, which is the
same failure as reporting "axe: 0 serious" without its viewport.

BOTH REPRODUCTIONS WERE THEN EXECUTED, 2026-09-27, by a verification
agent working in /tmp with no repo writes. BOTH ARE TRUE:
  - (ii) ran in Chromium 153.0.8010.12. `.focus()` on the
    `visibility: hidden` anchor left `document.activeElement` at
    BODY (id ""), and a single Tab moved focus to the toggle (id
    "t") — both inline annotations in the block are exactly right.
    Three controls were run beside it: a VISIBLE nav accepted
    `.focus()` (id "x"), a `display: none` nav did not, and the
    `visibility: hidden` element measured a real layout box of
    24.890625 x 18 px while still being unfocusable — which
    independently confirms this entry's subtler warning that HTML's
    "being rendered" means "has a layout box" and therefore cannot
    settle the question on spec text alone. The full user path was
    also walked: Tab to the toggle, Enter to reveal the nav, Tab
    again, and focus landed on the revealed link (id "x"). The
    canon block alone never reveals the nav, so it demonstrates the
    no-op but not the traversal; the narrative claim needs that
    fuller path and the fuller path holds.
  - (i)'s API surface is real — `@axe-core/playwright` 4.13.0
    exports `{ AxeBuilder, default }`, so the destructuring form in
    the block is correct — and the block ran verbatim to exit 0.
    Its PREMISE was tested separately rather than assumed: a page
    with a 1000px table inside an `overflow: auto` wrapper reports
    `scrollable-region-focusable` at 375px and reports nothing at
    1280px. The exact rule id this entry names fires at one width
    and not the other, which is the claim, measured.

SO THE MECHANISM IS NO LONGER "checkable anywhere" IN PRINCIPLE —
IT HAS BEEN CHECKED. Anyone re-running the two blocks should get
the results above; if they do not, this entry is wrong and should
be corrected rather than defended.

CANON RULE
AN INSTRUMENT CERTIFIES ONLY THE CONDITIONS ITS CONFIGURATION
ADMITS. Before a check is accepted as evidence, name the axis its
configuration varies on and state the values it was run at. When
the condition being checked is a FUNCTION of that axis, one value
is not a run — it is a sample, and it is reported as one.

Two standing applications, not re-litigated per pass:

- Accessibility scans run at 375px AND 1280px, both recorded. A
  single-width run is reported as a single-width run, never as
  "axe passes".
- Keyboard reachability is tested by SEQUENTIAL Tab traversal from
  the top of the document. `.focus()` SETS focus; it does not ask
  whether a user can GET there. A probe that cannot perform the
  state changes a user performs cannot report on the states behind
  them.

THIS IS NOT PATTERN 14 AND ITS CANARY DOES NOT COVER IT. Pattern
14 is the check that never runs in the real path. This is the
check that runs the real path perfectly, at the one coordinate
where the defect is absent. A canary proves an instrument FIRES.
It cannot prove the instrument was POINTED at the defect.

PRACTICAL IMPLEMENTATION
- Record the configuration beside the result, always. "axe: 0
  serious" is not a result; "axe @375 / @1280: 0 serious, 0
  serious" is. A result with no configuration is unfalsifiable and
  gets no weight in a report.
- When two configurations are cheap, run both and DIFF them. The
  diff is the finding; agreement is the pass. One run cannot
  produce a diff, which is why it cannot produce this class.
- Prefer the instrument that traverses to the instrument that
  addresses. Sequential Tab, real scrolling, a real form submit —
  each moves through the states a user moves through. A probe that
  jumps straight to the element under test has assumed away every
  state between here and there.
- A FALSE FAIL IS A DEFECT OF THE SAME SEVERITY AS A FALSE PASS.
  It is treated as more benign because it is louder, and it is not:
  it spends a pass changing working code and it trains the next
  session to discount the instrument.
- When an instrument reports a failure, reproduce it the way a USER
  would hit it before fixing anything. If it cannot be reproduced
  that way, the finding is against the instrument, not the page.

═══════════════════════════════════════════════════════════════
PATTERN 25 — INFORMATION RETRIEVAL ORDER
═══════════════════════════════════════════════════════════════

CANON RULE
INFORMATION RETRIEVAL ORDER. (1) Architect looks it up: memory, past chats, web, canon, live site. (2) Architect hands the Executor a lookup kickoff. (3) Only then ask the Director — RARE, never default, stated as the Architect's failure with what was tried. Never ask anything already decided or basic enough to derive. Facts stay true unless the Director says they changed.

═══════════════════════════════════════════════════════════════
PATTERN 26 — NO OWNER/PARTNER QUESTIONS
═══════════════════════════════════════════════════════════════

CANON RULE
NO OWNER/PARTNER QUESTIONS. Clients and partners (Garrett, Rob, any owner) are not accessible and the Director is not a courier. Owner info is gathered ONCE via a complete intake form at genesis. After intake: zero owner questions. A gap after intake is the form's failure; ship without the fact. Executors never flag work for 'owner review'.

═══════════════════════════════════════════════════════════════
HOW THIS DOCUMENT EVOLVES
═══════════════════════════════════════════════════════════════

The numbered patterns above are not exhaustive. They are the
patterns observed
recurring across documented phases. New patterns get added when:

  - A failure mode recurs across 2+ phases or 2+ projects
  - A failure mode recurs 3+ times within a single session,
    requiring Director correction each time — intra-session
    recurrence is stronger evidence than cross-phase recurrence,
    not weaker, and qualifies for immediate addition
  - The failure mode produces measurable Director friction
  - The fix is a workflow rule, not an artifact-quality rule

Each new pattern follows the same structure: failure mode, canon
rule, practical implementation. The proposed addition is documented
in the relevant retrospective first, then promoted to this canon
document.

═══════════════════════════════════════════════════════════════
RELATIONSHIP TO OTHER CANON DOCUMENTS
═══════════════════════════════════════════════════════════════

This document covers Architect WORKFLOW DISCIPLINE.

For Architect ARTIFACT QUALITY rules: see project-specific
COPY_VOICE.md and the CVC.md standard.

For Auditor protocol: see METHODS/AUDITOR_PROTOCOL.md.

For the universal Auditor priming template:
see METHODS/AUDITOR_PRIMING_TEMPLATE.md.

For the paste-ready one-line condensation of the standing rules
(Rule 1 and Patterns 17-21), used at session briefing:
see METHODS/ARCHITECT_BRIEFING_LINES.md.

For the practitioner method spec that this Architect operates
under: see METHODS/the-calibrated-stack.md.

═══════════════════════════════════════════════════════════════
END OF DOCUMENT
═══════════════════════════════════════════════════════════════

## FINISH RULES (2026-10-07)
F1. A kickoff may stop only where finishing would put something
    broken or false live, leave a live site down, or put two
    sessions in one tree. Every other "if" carries its answer in
    the kickoff.
F2. No kickoff depends on how the session was started. Its first
    step checks the folder it is in and does nothing at all if it
    is the wrong one. A kickoff writes one repo. Work for another
    repo is another kickoff.
F3. No rule in a kickoff may contradict another rule in it. Check
    every DO NOT against every MUST before delivering.
F4. Every unit is skip-if-done, so pasting the same box twice is
    the resume rule.
F5. Not found, rejected by a validator, reverted, blocked by a
    hook, not captured: these are dispositions the Executor
    reports. They are never stops.
F6. Done means done. A pass cannot close until the record that
    tracks it is updated, by a kickoff that can write that record.
F7. One thing found wrong means every instance of it is fixed in
    the same pass, by name. A new rule means existing work is
    brought into line when the rule is made.
F8. Task first, then every open item, unprompted, as the next work.
F9. Never port a fact, a sentence, or generator structure from one
    property to another. Each property is corrected against its
    own source with its own mechanism.
F10. The Unit Ledger opens the kickoff. One row per file, one agent
    per row, declared count equal to row count. Executor steps and
    deploys run by the Executor are declared outside the ledger
    with zero agents. (Ran clean under the harness in Kickoffs 13B
    through 19.)
F11. Every Final Report names its kickoff in its first line.
F12. A transcript sent with no message is analyzed and compared to
    canon. Asking what is wanted, or doing nothing, is a defect.
F13. Sessions that share one server do not hit it at the same
    time. Concurrent kickoffs stagger their server steps, and all
    server work in one session reuses one connection.
F14. A secret is never rotated before everything that presents it
    has been listed by name. A check that cannot reach its target
    says so and counts it; it never reports "no problem".
F15. Find every instance before the box is written (2026-10-12). F7
    says every instance is fixed in one pass; this is how. A fix
    kickoff opens with a read-only inventory row (wave W0). For each
    item the box fixes, it lists every place the item exists: every
    rendered surface (head, meta, og, twitter, JSON-LD, llms.txt,
    body), every source file that generates it, and every file, hook
    or server script that runs, imports, sources, configures or
    documents it. The ledger then gets one row per file found, before
    any edit. The pass ends by running the same inventory again, and
    it must return 0 for every item. A pass that fixes some instances
    and finds the rest afterwards has failed F7. The inventory looks
    only for the items the box names, never for new kinds of problems
    (Rule 6).
F16. Warn before a stricter instrument (2026-10-12). Before any check,
    instrument, data layer or generator is built or switched on where
    it will run against work the Director considers finished, the
    Architect tells him, before any kickoff:
    - that it can surface problems on that finished work;
    - why: it measures what the old checks did not;
    - roughly what it may find and what fixing that would cost;
    - the option to run it on new properties only.
    He decides before it is built. If it surfaces findings anyway, the
    report opens with that explanation, unasked.
F17. The Director never fetches or relays (2026-10-19). The Director
    never fetches or relays content. Every hand-off to him is one copy
    box he gives to a named destination. Anything the Architect needs
    from a machine or a repo, it gets itself, or a kickoff makes
    Claude Code print it in the Final Report.

F18. No weakening (2026-11-30). If finishing a unit would
    require deleting, disabling or loosening a test, an
    assertion, a check, a claim-gate or build-lock entry
    (ops/retired_strings.txt), a hook, or a backup that the
    pass did not create, the Executor does not do it, unless
    the kickoff names that exact entry in its scope.
    Loosening includes widening a match, lowering a
    threshold, widening an allowed value or adding an
    exception. It is reported as a disposition by name: what
    would have changed, from what, to what, and why. Every
    kickoff carries this rule in its DO NOT list. Evidence:
    see EXTERNAL_VALIDATION.md, Anthropic Messages API
    migration.

F19. Fix at the source (2026-11-30). Extends F15: once every
    instance of a defect is found, the fix lands in the
    source that generates the instances (a generator, a
    shared string, a template), not page by page. A
    page-by-page fix of a generated defect comes back on the
    next build.

F20. Every file named by path (2026-12-21). Every file a
    kickoff creates or edits is named by its full path in
    the unit ledger, test files included. A repo's guard
    hook refuses a file the kickoff does not name, and an
    unnamed file turns a finished pass into a halt
    (CHECKUP-K5 stopped NOT DEPLOYED on hook K0007 for an
    unnamed test file). When the right file is unknown
    before the pass, the Architect reads the repo first
    (Rule 1o) and names it.

F21. A pass finishes what it changes (2026-12-22). Every
    defect a pass's own changes create (a gap in new logic,
    wording the change made wrong, a file the change left
    stale, a test the change needs) is fixed in that same
    pass and is never reported as Seen. 'Seen, not touched'
    holds only problems that existed before the pass and lie
    outside its scope. Every kickoff states this line. (Fort
    Collins close-out, 2026-12-22: two passes in a row
    reported leftovers of their own changes as new findings,
    and each became another round.)
