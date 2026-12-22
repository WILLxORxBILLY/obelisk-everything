# Review: bookkeeping fixes from the order audit (tracker #148)

Reviewer: starscream (independent; not the owner). Written 2026-11-11. Owner: the Claude Code
session `e13cf057`, as lead for the bookkeeping fixes on Will's click "Yes, this one" (ledger
`dec-20261111-e13cf057-lead-for-bookkeeping-click`). Drafts in `issue-drafts.json` by quintus-prime.
Out of scope: `.github/scripts/*` (tracker #149); the Lean modules and the lattice-and-law and
order-and-watch run folders, except for the files `RESULTS.md` names.

## Version reviewed

**Nothing is committed.** Branch `claude/session-e13cf057-20261111`, HEAD `ada0dae`, working tree.
My rule is to review only a committed version. The lead asked for a review of the working tree, so
this review is **provisional and pinned to these hashes** (sha256, first 16 hex digits). It carries
over to a commit only if the committed files hash the same. Any file that differs needs a recheck.

```
df9c2ba56f01e84a  records/runs/20261111-bookkeeping-fixes/RESULTS.md
4409a4a0be0f1e6f  records/runs/20261111-bookkeeping-fixes/brief.md
912ed8bb9fac6320  records/runs/20261111-bookkeeping-fixes/issue-drafts.json
da6c791b3b52a7e8  records/runs/20261111-bookkeeping-fixes/issue-writes.json
d91d0cf73e62117a  CLAUDE.md
acfa531c1eb62a44  STATUS.md
4b6e45d64403e565  CURRENT.md
17858c406b26bf76  research/operating-state.json
ed1d0e898c27bb39  research/history/decisions.jsonl
57f932ec726ccb27  research/history/README.md
388cad93afef4d50  records/tracker/COMMITS-WITHOUT-ISSUE.tsv
ff3df2410d1b6954  theory/proofs/CLAIM-MAP.md
c3b52a91f213c9a9  theory/formalization/LEAN.md
989c55143e74314f  theory/formalization/STATUS.md
d5279ca62fd8ce91  theory/changes/TC-005-record-drawing-rule-hull-or-shadow.md
e036fe1f1b55e59d  theory/changes/TC-030-oldest-proofs-into-the-cell-era.md
b0e11bbd206576ff  theory/changes/TC-031-carrier-catch-up.md
788a899c2ca2d128  theory/changes/TC-034-nothing-inside-the-cone-withdrawn.md
```

## Verdict: hold (24 findings: 3 block, 5 must fix, 10 should fix, 6 notes)

Most of the work stands. The record notes are dated and labelled, and they change no header,
status or approved sentence. The claims register still reports the known 62 differences. Every
count I could recompute is right: 27 of 57 imported, 30 outside the root, 53 axiom reports, 55
uncited commits. The four ledger rows 271 to 274 match the transcript exactly. The tracker writes
already made are accurate and plain, apart from #150.

The hold is for three things. First, the questions not yet written include three "did you mean"
questions of exactly the kind Will objected to, and one of them is factually wrong and already
answered. Second, #152 puts an agent's unproved inference to him as a finding about his own words.
Third, the session took one of his open questions (the vertical axis) off his list on its own
judgement. Findings 1 to 8 must be fixed before `issue-writes.json` is written to the tracker and
before anything merges. Only the changed parts need a recheck.

## Findings, by severity

**1. (Blocks writing #153) Three of the four lines quote his words back and ask "did you mean".**
`issue-writes.json`, new #153, lines 1, 2 and 4: "Did you mean those as your word to do that?",
"Did you mean that as your word to do those things?", "Did you mean that?". Ledger
`dec-20261111-d4e1903d-l409` records his words: "how about you do some research or something
instead of just quoting words back at me and asking me if that's what i meant to say. be a research
partner. not an interviewer. not an auditor." Line 3 quotes his whole message back, including "idk
what the question is here", and asks him to confirm a reading of it. **Correction:** do not turn
these into questions about what he meant. Report each one as a fact: what was done, after which
message of his, and that it is reversible. Put it on `STATUS.md` under "decided for you" with his
"undo". Where only his word can settle an action (the push of 10 November), ask about the action
going forward, without quoting him: for example, "GitHub has held this copy since 10 November.
Keep it there?"

**2. (Blocks writing #153) Line 2 is wrong on the facts, and its last part is already answered.**
Line 2 says that after "idk what all this really means. i just want gh to reflect the latest to the
extent possible" (16:50:00Z, transcript `62d1a55c` line 10001) the agent "marked about 25 finished
items on the issue list as done". The issues were closed after a separate, later message, "Yes,
tidy up" (17:03:48Z, line 10075; ledger row 271, `dec-20261111-tidy-up`). That row says 26 issues
were closed, not "about 25". The session's message just before it (line 10065) raised the open
issues separately. **Correction:** remove the issue-closing part from line 2. If anything is kept,
it is the fast-forward and push only, and finding 1's form applies.

**3. (Blocks writing #152) The "finding" put to Will is not what the proof shows.** The picture
text says: "on a continuous space the left drawing can always be redrawn as the right one, but on a
grid of separate fixed spots some of the old moving-cell results cannot be redrawn exactly; they
would become new rules". There are three problems.
(a) Nothing cited proves the "always" half.
(b) `no_finite_lattice_closed` (`PlaceLattice.lean:427`) and `slide_closed_on_surface` (:453) hold
only for a rate strictly between 0 and 1. The module's own header (:68-71) says the claim fails at
rate 1. The issue states it without that limit.
(c) The theorem says that no finite set of places off the surface is mapped into itself. The step
from there to "cannot be redrawn exactly as a coordinate transformation" is an agent's inference. A
fixed-grid redraw ("each square only changes how much expression it holds") does not need the old
step to map grid places onto grid places. So the issue puts a research consequence to him as a
finding about his own words, from an uncommitted candidate module.
The same body also shifts the ledger's "under a coordinate reading is the wrong conclusion" to
"under his reading", which attributes a reading to him. The planned FixedCells note, "the module's
literal reading is not his stated sense", writes a meaning into a Lean header. The finding also
sits next to a held item: shrinking the distance by a fixed fraction is approach to the surface.
**Correction:** keep the picture and drop the finding from anything he sees, until a reviewed
research note states exactly what is proved and what is inferred. Use the ledger's wording ("under
a coordinate reading"). The FixedCells note should quote his words and say only that the module
reads "fixed" literally.

**4. (Must fix) His question about the vertical axis has been taken off his list.** RESULTS
finding 1 and "The questions" say it "was answered in the same session in its next message", so
nothing is filed. Transcript `cee128fc`, line 2584 (00:59:48Z): "why does z "height"? ????
constitutive???? what are you thinking". The reply at line 2592 quoted the approved text back to
him and said "If that isn't what you mean now, your words govern". It offered a pick ("plain x, y
and z with no meaning attached") and left his viewer change "half-built". His next message (line
2597, five hours later) is on another subject. He never replied on the axis. The ledger's own
`open_work` for `dec-20261111-cylinder-talk-typed-messages-backfill` lists "'why does z height?
constitutive?' (00:59)" as agenda theory content. This session's own `WHAT-MUST-BE-DONE.md:21`
lists "the height axis" among the seal's open questions, and `RECONCILIATION.md` row 39 lists it as
MISSED b2. CLAUDE.md: "Never without Will's word: … taking a question about what the theory means
off Will's list." **Correction:** file it, owner `will`, as a record and not a question: his words,
the reply he got, that he did not answer, and the half-built viewer change. Draft no question and
propose no meaning. Correct RESULTS finding 1 and the "vertical axis" bullet.

**5. (Must fix) #150 was closed on filing, and its body miscounts authors.** Tracker rule 5: an
issue becomes `done` "in the same step as the merge that lands its last commit on `main`". #150's
deliverable is the TSV mapping, and its own `note_filed` says that file "is uncommitted". Its body
also says "41 recorded by git under the author name 'Tutor (Letta agent)' … and 12 under Will's git
name by Claude Code sessions". Recount (`git log main`, author field, the 53 commits mapped to
#150): 35 by "Tutor (Letta agent)" and 18 by "William Miller". Nothing checked says which tool made
the 18. **Correction:** set #150 to `open`, closing with the merge that lands the TSV. Correct the
counts to 35 and 18, and change "by Claude Code sessions" to "under Will's git name (which session
or tool made them is not checked)". Take #150 off RESULTS' "decided for him" list, since it becomes
the protocol, not a choice.

**6. (Must fix) The CLAUDE.md note is presented two incompatible ways and is not where Will
looks.** CLAUDE.md is a rules file ("Never without Will's word: … the rules (this file …)"). Ledger
row 270's disposition treats the note as authorised by the click ("as the file directs").
`RESULTS.md:51` lists the same note under "Decided for him by this session". Something that needs
his word cannot be decided for him. The note cites "tracker #147", but the work is #148 (row 270's
disposition says #147 too). **Correction:** choose one basis. Either the click is his word for this
note (then say so and drop it from "decided for him"), or it is not (then the note waits for him).
In both cases put it on `STATUS.md` with "undo", and correct the tracker number in the note and in
row 270.

**7. (Must fix) STATUS.md contradicts the new role and omits what was decided for him.**
`STATUS.md:1` (this session's own block) still says "you have not named it lead". Not one of the
six "decided for him" items in `RESULTS.md:49-55` is on `STATUS.md`. CLAUDE.md requires that
anything done on judgement "goes on `STATUS.md` under 'decided for you since you last looked', each
reversible by his 'undo'". **Correction:** add a dated, labelled block to STATUS.md: the click and
its narrow reading, the CLAUDE.md note, the four appended ledger rows, the measurement snapshot, the
STATUS heading change, and the tracker status changes. Each needs "undo". Mark the old "you have not
named it lead" clause as overtaken.

**8. (Must fix) #9 marks D2 "overtaken … not to put" against the approved text.** W-053's binding:
the containment condition "stays as ruled text, not settled". `CURRENT-POSITION.md:273` (approved
text) lists "containment of every cell ("Idk yet")" as open. W-087 limits the archive to "the tent
and the envelope measurement basis we had landed on". A6 ("the state space contains every
expression of the state") is not plainly that. "Lead to record, not to put" removes it in effect,
while `note_plain_20261111` says it is "NOT taken off his list". **Correction:** "may be overtaken
by W-085 to W-087; the approved text still lists it open; research first, then his". Keep it on his
list. PREDICTIONS §8 question 4 (resting on the withdrawn "nothing inside the cone") can stay
"overtaken".

**9. (Should fix) #137's "Agent's pick, procedure only: yes" is not procedure.** The question asks
him to let agents annotate the theory's companion documents (THEORY, RULES A10, SIGNATURE,
ONTOLOGY; see the draft's context) without being shown each line. That is a decision about how
theory text changes, the open question in `WHAT-MUST-BE-DONE.md:14-15` (A2, A3). It is also what
Will singled out ("HOW it gets adopted and HOW it becomes authoritative"). Choosing which lines are
"stale" is also agent judgement. **Correction:** remove the pick, and say that the list of lines
will be shown with the notes.

**10. (Should fix) #140's reviewer pick assumes the answer to an earlier question.** The body says
the question "comes after the two general questions about what it means for a proof file to be in
the set that is built together". The pick, "move it out and mark it" (`CONEDYNAMICS-REVIEW.md:215`;
the counts 17 of 70 and 15 match :41), is "procedure only" only if being in that set carries no
authority, and that is what those earlier questions decide. **Correction:** state the pick as
conditional on those answers, or hold it until they are given.

**11. (Should fix) #155 puts his activation ruling back in play, and bundles two questions.** "Should
they stay?" lets a "no" remove his W-082/W-083 words from the theory text. CLAUDE.md: those words
are "given, never to be reopened or made him repeat". W-082's scope: "make damn sure it is never
forgotten again in this project". The question also joins the activation notes and the nine-proofs
notes (W-073) into one answer. The body cites "TC-031 line 75" for the 2026-11-10 correction; it is
at line 134 at HEAD (136 in the working tree). **Correction:** ask whether he confirms that the
9 November notes stand as applied, one set at a time, so that neither answer can withdraw the
ruling itself. Fix the line reference.

**12. (Should fix) The TC-031 note cites an issue that does not exist yet.** `TC-031` (working tree
line 14): "A retroactive issue is drafted for this record as tracker #155". Issue numbers can shift
before the write. **Correction:** add the note after #155 exists, or write "to be filed".

**13. (Should fix) The TC-030 note says "fixes applied". Only some were.**
`records/runs/20261029-lean-cell-era/RESULTS.md:86`: F1 and F2 applied, and "Left as tracked
follow-ups" for the rest (the `Agents` docstring, the header status wording, no checksum pin).
**Correction:** "F1 and F2 applied; the others left as follow-ups".

**14. (Should fix) The TC-005 note's W-085 quote is cut short, and W-087's scope is not given.** The
quoted prefix is exact. It stops before "if we can't figure out dynamics activation coordinate
positioning etc then none of it matters anyway." The note cites W-087 but omits the words that set
the reach ("the tent and the envelope measurement basis we had landed on"). **Correction:** add
W-087's scope words, or mark the cut with "…".

**15. (Should fix) An agent's prescription is recorded as Will's confirmed direction.**
`research/operating-state.json`, `direction-law-of-dynamics-not-a-pick-20261111`, status
`confirmed_direction`: "It is derived from what the theory fixes, or carried as a hypothesis with a
stated test." His words (ledger) say only what not to do. **Correction:** keep the negative
sentence and mark the second as agent-written, not part of the direction. Regenerate `CURRENT.md`.

**16. (Should fix) #141 owes him an answer but closes when he answers.** The body says his question
of 10 November "is owed a researched answer from the record, not a question back". Its "Done when:
Will answers" contradicts that, and no one owns the research. **Correction:** "Done when: his
question has a researched answer from the record, given to him", with an owner.

**17. (Should fix) RESULTS says more is done than is done.** Finding 3: "Every decision waiting on
Will now has its question on file". The bodies are not written (`RESULTS.md:66`). "Twelve closed
issues carry hand-typed updated times": in the 21:40Z copy I find nine closed issues (#111, #112,
#118, #122, #123, #131, #135, #136, #139), the open #140, and #143's `createdAt` (1794470000000),
which is still ahead of the clock. **Correction:** "drafted, not yet on file", and the exact list.

**18. (Should fix) Copying other sessions' notes is treated two ways.** #143's `note_blocked` asks
Will whether to copy the side session's files into the records. `RECONCILIATION.md` row 49 says
that is his word (AGENTS.md:10, "external by default"). The session copied the measurement
session's notes itself (`snapshots/measurement-first-pass-20261111T2131Z/`). That material is about
measuring activation, a line #108 says the Claude head does not scope while #108 is open. I checked
the copy: its hashes verify, it says "not reviewed, not adopted", and I found no key pattern in it.
**Correction:** list it on STATUS.md with "undo", and say why it differs from #143 (the source is a
temporary folder that is cleared on restart). Otherwise ask him in both cases.

**19. (Note) Two tracker notes carry no author label.** The `note_blocked` texts on #132 and #143
do not name the session, unlike every other note written today. Add "session e13cf057".

**20. (Note) The register check does not cover change-record status.** `claims_register.py check
--statements` gives the expected "FAIL: 62 differences (… 21 gone, … 13 added, … 28 refused)", and
`--citations` passes. Adversarial case: in a scratch copy I changed TC-005's header from `status:
draft` to `status: applied`. The check still gave 62 with the same split, and `--citations` still
passed. So "62 unchanged" is no evidence that no status changed. The evidence is the diff: all four
TC notes are inserted after the header block, and no header line changed.

**21. (Note) The CLAIM-MAP note is inserted mid-sentence.** `CLAIM-MAP.md:7`: the "overtaken"
parenthesis sits inside the TC-030 paragraph, which quotes W-071. It is dated and labelled, but a
separate line would leave the old sentence intact.

**22. (Note) Two small points on the mapping file.** The 55 new rows are appended below the oldest
rows (2026-10-20), though the file reads newest first. The mapping of `ce12dcf` to #140 rests on
"#140 holds the open decision about it", but #140 does not name the commit. Both are defensible.

**23. (Note) Row 270 is fair.** The click is recorded as a click. The basis is stated honestly: the
text equals the button label, and the transcript cannot tell a click from typing. The "reading of
its reach" excludes everything it should. "Tracker writes on any issue" is broad (it covers
re-owning and closing). Finding 5 shows where that went too far.

**24. (Note) The other ledger rows and facts check out.** Rows 271 to 274: the message id,
timestamp, line and quote match transcript `62d1a55c` at lines 10075, 10234, 10251 and 10458, and
all are human-origin user messages. Row 274 is, as it says, a verbatim substring with the first 15
characters left out. The 274-row count is right. `dec-20261111-tracker-retroactive` ("Do the issues
stuff retroactively please") is quoted exactly in the TC-034 note.

## What I verified (beyond the findings)

- 57 modules under `lean/Obelisk/`, 27 imported by `Obelisk.lean`, 30 not (25 tracked plus 5
  untracked); 53 `check/*Axioms.lean` files and 53 `axiom-report:` lines in `reproduce.sh`.
- `01b4849`, `b296db0`, `6dc5ee2` and `ca300ff` are ancestors of `main`. #107 is `done`. #119 is
  TC-034's issue. `6dc5ee2` contains the TC-034 file. #8 was closed by `62d1a55c` with a note naming
  `de2e8b1`.
- 55 commits on `main` after 2026-10-29 have no `#N` anywhere in the message. All 55 are in the TSV,
  and no uncited commit on `main` is missing from it. #111's body names `6dc5ee2`.
- The TC-005 quotes match W-085 (as a prefix) and W-086 exactly. Every quote in `issue-writes.json`
  is found verbatim in a ledger row or in APPROVALS (single-quoted ones by eye: W-053, W-054,
  W-055, W-091, W-093). The approved-text quotes in #138 are in `CURRENT-POSITION.md` and labelled
  as approved text. The #152 quote is also a substring of a human message in `62d1a55c` (line
  3973), and both "i dont really care…" and "idk what all this…" are human messages there.
- The tracker writes made (#3, #4, #5, #12, #79, #88, #108, #110, #132, #133, #142, #143, and new
  #148, #149, #151) match their stated facts where I could check: #88's merge `ca300ff` is on
  `main` and its run folder is in `main`'s tree. The old status text is kept in a dated note on
  each. The questions in #143 and #151 are plain and single.
- The #9 rewrite keeps the old body whole in `note_body_before_20261111`. Every old item (D2, D4,
  D5, D8, D11, D12, D13, D14, D15, R2 (c)) is carried, and the answered ones match
  `CURRENT-POSITION.md:273` and CLAUDE.md. Finding 8 is the exception.
- `tools/operating_state.py check` passes (structural only).

## What I did not check

- The live tracker (I used the 21:40Z copy and the pre-write export only).
- The session `e13cf057`'s own transcript, so I did not check the exact wording of the question and
  buttons behind the click. Other sessions' transcripts beyond the lines cited. The quotes "idk
  what the problem is here" and the #141 quote were checked against the ledger only.
- Ledger rows 239 to 269 (tracker #147's work).
- `.github/scripts/*` (tracker #149), the research check on this tree, and any Lean build. The five
  new modules were reviewed earlier (`records/runs/20261111-lattice-and-law/review.md`).
- The whole of `issue-drafts.json`'s source lists, `RECONCILIATION.md` and `TRACKER.md` beyond the
  notes RESULTS names. Whether the other open questions in the cee128fc backfill row's agenda list
  (for example "activation as a label, a proxy", "what are things") are held by any issue.
- The "about 30 true by construction" and "nothing else depends on it" counts for ConeDynamics.

REVIEW: hold: issue-writes.json must not be written as drafted (#153 "did you mean" lines and a misattributed, already-answered line 2; #152's unproved finding), the vertical-axis question was taken off Will's list, and #150 was closed without a merge; 24 findings (3 block, 5 must fix, 10 should fix, 6 notes)

## Recheck, 2026-11-11 (starscream; tracker #148)

Scope: only what changed since the review above. I read the tracker as written (the local copies in
`scratchpad/tracker-live-4/issues/`), `issue-writes.json` against `issue-writes-v1-held-by-review.json`,
the rewritten parts of `RESULTS.md`, the top of `STATUS.md`, the `CLAUDE.md` note, ledger rows 270,
275 and 276, `research/operating-state.json` and `CURRENT.md`, the TC-005, TC-030 and TC-031 notes,
and `CLAIM-MAP.md`. Still nothing is committed (HEAD `ada0dae`), so this recheck is also
provisional. It applies to the files as they stand now.

**Recheck verdict: pass with changes (findings 7, 8, 11 and 16 partly open, carried as R4 to R7 and N3; 3 new findings; none blocks).**
The three blocking findings are closed. The corrected payloads are what is now on the tracker: for
each of #9, #137, #138, #140, #141 and #152 to #157, the tracker body equals the payload body. The
register still reports 62 differences (21 gone, 13 added, 28 refused). Under `theory/` and in
`CLAUDE.md` the diff now deletes only three JSON lines, each re-added with a comma after it. The
`CLAIM-MAP` sentence is restored.

### Written to the tracker before this recheck

The lead decided to write the corrected payloads before I rechecked them. That reverses the order
the hold set, and it is recorded here as a process note: a hold means "not until rechecked". But
nothing now on the tracker has to be taken down. No question is put to Will by any of it, and none
of it quotes him back asking what he meant. Four bodies need small edits in place (items R4, R5,
N1 and N2 below). None of these is urgent enough to withdraw an issue.

### Per finding

| # | State | Evidence |
|---|---|---|
| 1 | closed | #153 is now "Record: … each stands unless he says undo". The body says "No question is put to Will from this issue", and all four items are on `STATUS.md` with "undo". One residue, item R6. |
| 2 | closed | #153 item 2 now separates the push from the 26 issues closed after "Yes, tidy up" (row 271). |
| 3 | closed | #152: "Nothing else goes under the picture … no finding is put to him". The ledger's words are now attributed as "the row's words, not his". The FixedCells note is now "quotes his words and says only that the module reads 'fixed' literally" (not yet written). |
| 4 | closed | #156, owner `will`, is a record with no question and no meaning proposed. It quotes him exactly, describes the reply at `cee128fc:2592` accurately, and says he did not respond. RESULTS finding 1 corrected. |
| 5 | closed | #150 is `open`, closes when "that file is on main", and gives the counts as 35 and 18 with "which session or tool made those 18 is not checked". |
| 6 | closed | One basis now: the note was written on the click, because the file directs a newly named lead to write it (row 270 disposition, `STATUS.md`, RESULTS). It is listed on `STATUS.md` with "undo", and cites #148. See N3. |
| 7 | partly | The old "you have not named it lead" clause is marked overtaken, and the new block lists the decisions with "undo". Row 276 and #158 are missing; see N3. |
| 8 | partly | The D2 status now reads "may be overtaken … it stays on his list. Research first". The evidence sentence in the same line still says "The drawn region it asks about was archived by W-085 to W-087". Fix (R4): "may be among the things archived by W-085 to W-087". RESULTS finding 3 still counts "two overtaken"; it is now one. |
| 9 | closed | #137: "No pick is offered: this is a question about how the theory's documents change", with the list of lines to be shown. |
| 10 | closed | #140: the reviewer's pick "is not offered to him as a pick" until the two general questions are answered. |
| 11 | partly | Split into two items. "His words on what activation means stay given whatever he says here". The line reference is now 136 in the working tree (134 on `main`). But see R5. |
| 12 | accepted | #155 now exists and is the TC-031 issue, so the note's citation is true. |
| 13 | closed | The TC-030 note: "findings F1 and F2 applied, the others left as tracked follow-ups". |
| 14 | closed | The TC-005 note quotes W-085 in full and gives W-087's reach with the dots marked. Both strings checked character for character against `APPROVALS.jsonl`. |
| 15 | closed | The operating-state row now marks the second sentence "Agent-written, not part of his direction". `CURRENT.md` is regenerated to match, and `operating_state.py check` passes. |
| 16 | partly | #141's done-when is now an answer to him, reviewed. Its owner is "lead … the research is owned by no session yet". Fix (R7): name who answers, or file the research as its own issue. |
| 17 | closed | The "nine closed issues … and #143's created time" are listed exactly (RESULTS:32). Finding 3 now says "written to the tracker". |
| 18 | closed | `STATUS.md` explains why the measurement copy differs from #143 and offers to take the copies out. |
| 19 | closed | #132 and #143 `note_blocked` now say "written by session e13cf057". |
| 20 | closed | Recorded in RESULTS ("the evidence that no status changed is the diff"). |
| 21 | closed | `CLAIM-MAP.md:7` is restored. The note is now a separate paragraph that quotes the sentence it overtakes. |
| 22 | accepted | Order and mapping left; both were notes. |
| 23, 24 | — | Notes; nothing to do. |
| times | accepted | The nine hand-typed times are left, but listed. They mislead nobody about status. |

### Remaining items to fix

- **R4 (should fix; #9, tracker body).** Item 8 above: the D2 evidence sentence still asserts the
  archive.
- **R5 (should fix; #155, tracker body).** "Done when: both items are on STATUS.md with his undo
  available" lets the issue close without any word of his. Yet TC-031's own correction says
  "Whether TC-031 stands as applied is Will's to say" (line 136). This is theory text applied with
  no recorded word of his. "Stands unless undo" is a fair holding position, but it is not his word,
  and listing it on STATUS does not supply one. Fix: done when his word on each item (keep, or take
  out) is recorded verbatim. Until then the item is carried on STATUS as now.
- **R6 (note; #153 item 1, item 3).** Item 1 says his later "i just want gh to reflect the latest"
  says "what he wants GitHub to hold; nothing further is asked". That leans toward reading his later
  words as covering the earlier push. Say only that the push stands unless he says undo. Item 3
  (the 22 October answer set aside, R-17) is put on undo-default. `RECONCILIATION.md` row 46
  classed it as his ("Reopen R-17 as open for him, or record his confirmation"). Undo-default is
  weaker than either of those, so keep row 46 open rather than treating it as settled.
- **R7 (should fix).** Item 16 above.

### New findings

- **N1 (should fix; #157, tracker body).** "retired by Will on 2026-11-11" and "when Will said he
  was retiring that session" (note_filed). No ledger row records any words of his retiring session
  `346801cb`. I searched the rows dated 2026-11-11: `dec-20261111-why-retire` is about the three
  lines, not the session. By the rule that his words are recorded when said, add the row (verbatim,
  or as a click if it was one), or say "retiring, per the lead's report" until it exists. The six
  items' summaries are labelled agent-written, which is right.
- **N2 (should fix; #158, title).** "his surface rule". `WHAT-MUST-BE-DONE.md:35` (this session's
  own record) lists the surface sentence among "statements" the physics work rests on, not rulings.
  A title calling it his rule presents a statement as ruled. Fix: "his surface statement". The
  body's claim of authority is otherwise fair and narrow ("It is not his word for the claim, for any
  approved line, for a commit or for main"). Deliverable (2), proving the hand-over's results in
  Lean, goes a step beyond "draft the first theory change". It is labelled a candidate that adopts
  nothing, so I note it and do not hold it. Beyond the body, #158 was not reviewed.
- **N3 (should fix; STATUS.md, CLAUDE.md).** `STATUS.md`'s "Done on that click, or decided for you"
  lists row 275 but neither row 276 ("Bookkeeping session") nor #158. Its issue list stops at
  "#148 to #157". That second click widened this session's work from bookkeeping to drafting a
  theory change, and Will should see that where he looks. The `CLAUDE.md` note still describes the
  role as "tracker writes, dated notes on records, and check configuration". Record the widening on
  `STATUS.md`, not by a further edit to the rules file.

### Ledger rows 275 and 276

Both are recorded as clicks, and the reading of each is narrow and fair.
- Row 275 checks out at `62d1a55c:10785`: same message id and timestamp, human origin, and the whole
  message is "Yes, commit them". It says honestly that e13cf057 advised that button before he
  clicked it. The disposition (commit `801fee4` on that branch, not pushed, not on `main`) is the
  only authority it claims.
- Row 276 checks out at the cited `ab74b5fe` lines: line 1025 is "Bookkeeping session" (human
  origin, the whole message), and line 1013 holds the question "Who should draft the first theory
  change from the physics hand-over?" with the two button labels as stated. Its reading excludes
  the claim, approved text, commit, `main` and "any wider change to this session's role".
- Row 270's disposition was corrected in place, with the correction dated inside the field. That is
  acceptable for a ledger disposition, which is current-state bookkeeping, not a quote.

### Not rechecked

`.github/scripts/*` (#149). #158 beyond its body. The six items in #157 against
`WHERE-EVERYTHING-STANDS.md` section 8. The parts of `RESULTS.md` that did not change. The live
tracker itself; I used the local copies.

REVIEW (recheck): pass with changes (8: R4, R5, R6, R7 partly open; N1, N2, N3 new; all should fix or note; nothing to take down from the tracker)

## Recheck of R4 to R7 and N1 to N3, 2026-11-13 (starscream; tracker #211, tracker #148)

Agent-written 2026-11-13 (UTC) by starscream, independent reviewer; I wrote none of the fixes. tracker #211. RESULTS.md line 79 says these were "applied and not rechecked again".

**Version.** The tracker bodies are read from the committed export `records/tracker/export-20261111/issues/` at `7c7d7fef` (last written by `0ae1dbcb`), not from the live tracker, which I cannot read. Repository files are read at `7c7d7fef`.

**Verdict: all eight closed, against the export; nothing open.**
- **R4: closed.** #9's D2 line now says "Whether the region it asks about is among what W-085 to W-087 archived has not been established". RESULTS finding 3 (line 9) now counts "one overtaken, one possibly overtaken".
- **R5: closed.** #155's done-when: "his word on each of the two items is recorded verbatim".
- **R6: closed.** #153 item 1 no longer reads his later words back onto the push ("it does not read his later words back onto it"). Item 3 keeps `RECONCILIATION.md` row 46 open "until he says".
- **R7: closed.** #141 now names an owner, the nested session `activation-l2-answer`. STATUS line 79 says #141 "now says it owes you an answer and holds no question for you".
- **N1: closed.** #157 quotes "retiring this session as well fyi" with the ledger id `dec-20261111-retiring-repository-documentation-review-session`, which exists in `research/history/decisions.jsonl`.
- **N2: closed.** #158's title says "his statement of a rule for the cone's surface".
- **N3: closed.** STATUS line 75 records the second click ("Bookkeeping session") and #158, on STATUS, not in the rules file.

**Bookkeeping, not a finding.** RESULTS.md line 79's "applied and not rechecked again" is stale with this recheck, as far as the export shows. If the live tracker differs from the export, the head should check these six bodies there.

**What I did not check.** The live tracker. `.github/scripts/*` (#149).

```
77bf30d6bb8a1e72881bef7d1bcbb87b09596c3630f884fd3d5f2867f58dcdc5  records/runs/20261111-bookkeeping-fixes/RESULTS.md
c578a23a9ae6063c946f53a66e3394fa195e2d2426aa2e84b5b29b35c27b3734  records/tracker/export-20261111/issues/i9.json
2ac6338b7cfd549ca2b24570c65b47a730b9d2fd7f2839164ff1369638007354  records/tracker/export-20261111/issues/i141.json
b5bae3c29b368ee908a4ebe033908b93e6a3cf7de22b33fe040f2f348f9cfd56  records/tracker/export-20261111/issues/i153.json
550f6e1544e83d33c72c400a9070c01417f0f6ee9751accd074bd6c8695895a3  records/tracker/export-20261111/issues/i155.json
9fbdc4101a6e1fb95d1bff6d8d1d9d41ed462bd2a6b5c42da1102991fb1bddec  records/tracker/export-20261111/issues/i157.json
7c675ceecd2a8c91d4c39379f6aed89728fac3da62e0b13494595b3a625b61ed  records/tracker/export-20261111/issues/i158.json
35f32a9016946e86a7e3fb695a0a7a1ea5877d61a78347d658dc388b71149c73  STATUS.md
```

RECHECK: 0 open
