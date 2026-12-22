# What must be done to put Obelisk in order (tracker #147)

Agent-written 2026-11-11 by the Claude Code session `e13cf057` (a worker session; no lead is named). A consolidation of the five records beside it: `OTHER-SESSIONS.md` (the other sessions' theory work), `ADOPTION-PATH.md` (how a claim becomes authoritative, and where that leaks), `RECONCILIATION.md` (49 things that disagree, after correction), `TRACKER.md`, `VALIDATION.md`; independent check in `review.md` (pass with changes, 40 corrections; all applied by each record's author, and the corrected files were not rechecked by the reviewer). Nothing here is adopted and no rule is changed by it. Row numbers are `RECONCILIATION.md`'s.

## The state, in one paragraph

The proofs are sound: the whole Lean reproduces from scratch with no gaps. The records of what is approved are not: the index of approved claims no longer matches the approved text (it has no row for the four newest rulings, and 10 of its approved rows state sentences that are gone), the repository's own gate fails and was not run at the seal, some changes to the approved text this month rest on a session's reading of a short reply (he was shown the lines each time; what is at issue is how the reply was read and what the session settled itself), the instruction files do not say in one place what a short reply may authorise, and no session is in charge. Meanwhile the most substantive theory work in progress, in another session, sits outside the repository on premises that are statements and not rulings, with no written route by which it, or any candidate result, becomes part of the theory.

## A. What needs Will's word, in the order that unblocks the most

Each is a question in `ADOPTION-PATH.md` Part 5, to be put one at a time. None is asked here.

1. **Who is in charge.** Unblocks merging, the issue list, and every bookkeeping fix that touches shared records (rows 15, 36 to 43, 45).
2. **What it takes for the approved text to change**: whether a short reply to lines he has been shown is enough, or whether there is one explicit word for it. Unblocks every future change and the standing of the items sessions settled themselves (the "Decided for you" lists).
3. **Whether it is clear enough that his directions do not cover the theory text.** One instruction file says act on his directions without asking again and also requires a separate authorised decision to adopt theory; another says nothing in the theory text changes without his word. Also which files are the theory (two different lists are written). Rows 18 to 23.
4. **What it means for a proof to be in the core build**, given that most of the 27 there rest on things since ruled out. Rows 7, 8, 13, 14.
5. **Keep or undo, one at a time**, each item a session settled itself or took from a reading of his words.
6. **The one question of meaning**: the approved line that now carries both his November words on "expression" and his October words dropping it. No recommendation is offered. Row 26.
7. **Housekeeping only he can do**: two old branches; a backup archive outside the project; the 17 old hypothesis entries, which also block rebuilding the index of approved claims (rows 5, 6, 35, 41; tracker #48).

Also his, when the work reaches them, not before: whether his request for the measurement session sets aside his earlier instruction that the activation-measurement work is Optimus's alone (tracker #108); the open questions the seal left (the right-angle statement, the height axis, "fixed" as a change of coordinates).

## B. What a session can do once someone is in charge (bookkeeping; no theory text)

- Tracker: close #8; re-own #132, #133, #143; normalise the free-text statuses; write the plain question into each decision issue; file the three open questions and the unfiled register rows (rows 36 to 40, 45).
- Records: dated "overtaken" notes on the stale claim-map, formalization and status pages; counts (rows 9 to 12, 29, 34, 47, 48); the commits-without-issue list (row 42); the operating-state rows for today's two directions (row 33).
- Checks: make the gate pass or name each failure as known (rows 1 to 4), which needs the register decision in A7 for the register part; a check-configuration fix for the 10 link errors.
- Process: one worktree per session; reinstall the guard on the shared branch (rows 16, 17) on his word, since it is a rule.

## C. What the other sessions' theory work needs before any of it can become theory

This is the gap that matters most for the work Will called "a serious advancement of obelisk theory if proven and validated". As the rules stand there is no written route from "validated in a session" to "part of the theory". The proposals in `ADOPTION-PATH.md` Part 4 (1, 2, 4, 6 and 8) would supply one; they are proposals. Under the rules that do exist, the minimum is:

1. **His words are on record as what they are.** Done today for 28 of his messages (ledger, as statements). His turns to Gemini relayed by paste are not yet separately recorded.
2. **Each premise the work rests on is his ruling, or the work says it is conditional on it.** Today these are statements: the surface sentence ("whatever energy the cone doesn't reflect, it absorbs"), the two fields meeting at the surface, the right-angle statement under all the cast geometry, and height read as material to constitutive.
3. **Held items stay untouched, or he lifts the hold.** The work currently touches the density line, the "approached but never reached" hypothesis, activation's opposite, and measures from A.
4. **The work is in the repository**: a tracker issue, a run folder, its own branch and worktree. Today it is in a transcript and a temporary folder; a copy of the validation run is in `snapshots/`.
5. **Validation is of named kinds.** A scratch proof checked by another agent is not "proved"; "proved" here means Lean with no gaps and only the three standard axioms, outside the core build, with a dependency audit. A literature check is a literature check. A simulation is a consistency check unless its expected outcome was written first.
6. **An independent review pinned to an exact version.**
7. **A change record showing the exact lines before and after, and his "apply".**

## D. Done today by this session (all uncommitted)

- The other sessions tracked (`OTHER-SESSIONS.md`); 28 of Will's messages there put in the ledger as statements; the validation run's files copied into the records, labelled unreviewed.
- The full Lean reproduction run and logged; every check run and reported as found.
- The live tracker exported into the repository (it had no copy since 2026-10-29) and reconciled.
- The adoption path mapped; 12 leaks and 49 disagreements listed with evidence, each checked independently and corrected where the check found it wrong or overstated.
- The thought Will said "Not yet" to recording was quoted in the first edition of the watch record; it was removed, and it is in no record and not in the ledger.
- Dated corrections on three records that stated things now known to be false (the seal's handoff and must-do list on the research check; the ledger's row count).
- Earlier today: five Lean modules with reports and review (tracker #144 to #146), which remain candidates.

## E. Not done

- Nothing committed. No theory text, approval, rules file or other session's issue changed.
- None of the fixes in B; most wait on A1.
- No assessment of whether the other sessions' theory work is right. That is not this record's job.

## Update, 2026-11-11 22:22Z (agent-written, session `e13cf057`)

The sections above are left as written at 19:35Z. What changed since:

- **A1 was answered in part.** By a reply button, "Yes, this one" (a click), this session is lead for the bookkeeping fixes only. No session is lead for theory work. A second click, "Bookkeeping session", routed one piece of theory drafting here (below).
- **Section B is done, reviewed, and uncommitted**, except what waits on him: `../20261111-bookkeeping-fixes/RESULTS.md` (tracker #148; first review a hold, corrections applied, recheck pass with changes) and `../20261111-check-configuration/RESULTS.md` (tracker #149; pass on recheck). The gate now fails only on the claims list, which waits on A7 (tracker #48).
- **Not done from B:** the guard on the shared branch and a working copy per session (his word); the claims list; two schema changes to the proof checker.
- **Section C has its first test case.** The physics session handed over its candidate, and this session drafted the first change from it for his review: his statement of a rule for the cone's surface, as one line of his own words, with its collisions with the approved text stated and the accounting behind it proved in Lean as a candidate (`../20261111-surface-rule-change/`, tracker #158). It follows the minimum in section C: his words recorded, premises named as statements, held items untouched, in the repository under an issue, kinds of support kept apart, an independent review pinned to hashes, and the exact lines for his word. Nothing is applied.
- **New on his list**, each on file and none asked: #151 (the missing folder for Hermes's comments), #152 (his words that calling cells "fixed" is a coordinate transformation), #156 (his question about the 3D drawing's vertical axis), #157 (six items the retiring 10 November head listed as his that nothing else held); and one thing owed to him, a researched answer under #141.
- **The largest standing risk is unchanged:** all of today's work in this folder is uncommitted, in a folder several sessions share.

