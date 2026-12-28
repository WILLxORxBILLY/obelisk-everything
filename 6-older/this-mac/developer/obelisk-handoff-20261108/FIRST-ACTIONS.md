# First actions for the next agent

Agent-written 2026-11-08, rewritten from about 22:35 CST after the verification reports in `handoffs/obelisk-handoff-20261108/verification/`. This is the one order of first actions; `handoffs/obelisk-handoff-20261108/PROMPT.md` and `handoffs/obelisk-handoff-20261108/START-HERE.md` give the same order. Paths are relative to `/Users/wrm/Developer/billy/` unless absolute; `zip:` paths are inside `/Users/wrm/Downloads/obelisk-theory-main.zip`. Item ids (D, BG, OW, RQ) are those of `handoffs/obelisk-handoff-20261108/OPEN-ITEMS.md`.

## Standing rules for every action

From `/Users/wrm/Developer/AGENTS.md` and `/Users/wrm/Developer/billy/AGENTS.md`: order mode; findings first, and what gets folded where is Billy's decision; never commit, push, send, post or publish; `/Users/wrm/Developer/billy/blob/` is read-only; one question at a time, plain English; record his words verbatim with the date and time the moment he says them; label what you write agent-written; do not message other sessions (Billy drives the sessions he opens).

**The ml-pipeline rule.** His words: "Run ml-pipeline process" (2026-11-07 18:56, a button he picked when asked how the fitting step should proceed). The package works to a wider rule, an agent's reading of those words kept until he says otherwise: fitting, scoring and any touch of a holdout go through the ml-pipeline gates, and each gate needs Billy's own words, recorded verbatim in the run record inside the run's ml_pipeline folder (as in `notes/cone-model/event-study/ml_pipeline/PIPELINE.md`). A guard hook blocks fitting work unless that file records the gates. Override lines are his to write; agents are refused both the override variable and edits to override lines. Do not route around it. The generalization test of 21:54 to 21:55 CST was scored with no gate line in his words. Whether that breached his rule, and whether the result stands, is his question (OPEN-ITEMS D-3); do not take it as precedent.

**Delegation.** Opus 5.5 at medium effort for delegated work (Billy, 2026-11-07: "use opus 5.5 medium subagents to the extent you can for most work").

## The order

1. Orient (below). No edits.
2. Bring Billy the open decisions, D-1 first, in the order of OPEN-ITEMS (a1), then (a2), one at a time. Record each answer verbatim and timed. Do no modelling or data work until the decisions that block it are answered. D-1 (rethink the law, or test it as it stands) blocks all of it.
3. While waiting, only the housekeeping listed below.
4. After his answers: the work that waits, as each answer opens it.

## 1. Orientation

- **Read.** `handoffs/obelisk-handoff-20261108/START-HERE.md` and every file in its reading order, in full: the package files, then `notes/cone-model/THE-SPACE.md` (version 8), `notes/cone-model/PROOF-HORIZONTAL-PLANE.md`, `notes/cone-model/PROOF-DYNAMICS.md` (§12, §13 and §14), and the generalization run record `notes/cone-model/generalization/ml_pipeline/PIPELINE.md` with `notes/cone-model/generalization/PREREGISTRATION.md` (Amendment 1).
- **Run.** `python3 -E -s -B /Users/wrm/Developer/billy/handoffs/obelisk-handoff-20261108/check_package.py`. Always use `-B` with any Python run in the model folders, so no bytecode is written into them.
- **Done.** The checker passes, or you can say for each problem it reports what moved and when; you can say for each open item where it came from and whose it is.
- **Must not.** Edit anything while orienting; treat `notes/cone-model/FORMAL-MODEL.md` as current (it is the history of versions 1 to 6); rerun anything in `notes/cone-model/generalization/ml_pipeline/` (run 1 as written would overwrite run 1's results).

## 2. The open decisions, one at a time

- **What.** OPEN-ITEMS (a1) in its table order: D-1 to D-21, then D-26 and D-27 (reopened after the fifth check); then (a2) D-22 to D-25. Each row gives the plain question, his words so far with their times, and what is on record besides his words. Ask the question as written, or as a view of the page where that is clearer; do not argue a side unless he asks a question, and then answer it.
- **Done.** Each answer recorded verbatim and timed, in the record he keeps for this work (`notes/reconciliation-20261107/DECISIONS.md` for model decisions, as before), and the item marked answered in OPEN-ITEMS with his words.
- **Must not.** Bring two questions at once; read a question, an "Idk", or a reply to a different question as a decision; let any later work rest on an open item.

## 3. Housekeeping allowed while waiting

Each is determinable and changes no part of the model. Both edits to the model folders wait for Billy's word on the freeze (BG-7); ask that go-ahead only when you are ready to place them.

| Id | What | Where | Done when |
|---|---|---|---|
| OW-28 | Fix the stale version labels: all three still call THE-SPACE version 7; it is version 8. | `notes/cone-model/README.md` line 3; `notes/cone-model/FORMAL-MODEL.md` line 1; `notes/cone-model/py/test_space.py` line 1 | After BG-7: the three lines name version 8, nothing else changed |
| OW-27 | Write tests for the two claims whose cited test checks something else (two of the five lines tagged PROVED-PARTIAL; the nine lines tagged PROVED-UNTESTED in `STATE-OF-THE-MODEL.md`, ten claims, have no test at all): `notes/cone-model/PROOF-HORIZONTAL-PLANE.md` Theorem 5 (the round bound of the horizontal half of Reach; the test now cited, `test_reach_shape_under_bounded_transfer`, checks the excluded square), and `notes/cone-model/THE-SPACE.md` Theorem 6.1 (content is the pairing; `test_content_is_the_pairing` passes the same input twice and never builds a following and a contradicting fact). | Draft in a scratch folder outside the model folders, importing the frozen code read-only from `notes/cone-model/py/`; place into that folder after BG-7 | Each new test fails on a deliberate break of the theorem's statement and passes on the code as frozen; the suite still runs 121 tests plus the new ones, OK |
| OW-29 | `notes/cone-model/py/test_dynamics.py` runs `unittest.main()` before its last two test classes are defined. | That file | After BG-7: running the file directly runs all 19 of its tests |

Nothing else is housekeeping. Fixing the record of Billy's words is the job of the files another agent is rewriting (`handoffs/obelisk-handoff-20261108/RULINGS-ALL.md`, `handoffs/obelisk-handoff-20261108/rulings.csv`).

## 4. Work that waits on Billy's answers

None of this starts until the decision named in its row is answered. The rows keep the inputs and limits so they are ready when it does.

| Work | Waits on | Inputs | Must not | Gate |
|---|---|---|---|---|
| Whatever D-1's answer asks for: rethinking the law, or pre-registering the next unseen cases on the law as it stands (OW-2) | D-1; then BG-2 for running and each download | `notes/ontology-handoff-20261107/IDEA-test-cases.md` (the Floyd week across countries; Sandy Hook against Parkland; El Nino, the agentless case), `notes/ontology-handoff-20261107/INTERVENTION-20261108.md` items 1 to 5, `notes/ontology-handoff-20261107/MEMORY-SYNTHESIS-20261108.md`, `notes/ontology-handoff-20261107/DYNAMICS-PRINCIPLES-SYNTHESIS-20261108.md`, PROOF-DYNAMICS §13 and §14 | Look at any series before the pre-registration is written and dated; reuse the BLM episodes; fit per-channel readout signs (fix them from theory, at most one shared gain); use the 2022 to 2025 BLM weeks as if untouched (OPEN-ITEMS BG-4). In the law as written the background term is tension (PROOF-DYNAMICS §13), so any pre-registration says plainly whether tension is in the law it tests. | Every gate, in his words; downloads approved at the first gate |
| One meaning per word, and the two clocks into the model text (OW-3, OW-4) | BG-7; D-6 and D-9 for the parts that rest on the one-cell limit and the moment formula; D-26 for whether two clocks is the result | `notes/ontology-handoff-20261107/research-reports/R-red-team-principles.md` §2; `notes/cone-model/survey-20261108/SYNTHESIS.md` wrong 9; `notes/ontology-handoff-20261107/RECONCILIATION-TWO-CLOCKS-20261108.md` §3 to §5 | Change the geometry, levels, standards or standing; claim Lorentz invariance for the law; replace a meaning Billy gave with a literature meaning | None; nothing is fitted |
| Crosswalk candidates A to F, one at a time (OW-13), with the corrections in `handoffs/obelisk-handoff-20261108/CROSSWALK-TO-OBELISK.md` | D-1; D-10 and D-11 for candidate C; D-25 for candidate A | `notes/ontology-handoff-20261107/obelisk-theory-reconciliation/`; `notes/ontology-handoff-20261107/obelisk-theory-reconciliation/dictionary_check.py` (run with `python3 -I -B` from an empty folder; it prints 20,000 of 20,000) | Adopt anything by checking it (folding is Billy's word); carry E5 (CL-180) either unchanged or "reversed" without its own check (OW-31) | None |
| Lean work (OW-14) | BG-6 (no toolchain on this Mac); D-5 | the zip, extracted read-only into a new empty folder; zip:theory/proofs/lean/Obelisk/Aperture.lean, zip:theory/proofs/lean/Obelisk/Interior.lean, zip:theory/proofs/lean/Obelisk/WeekFacts.lean | Read W-073's nine "proved, not adopted" results as adopted; state the 45 degree result in drawn units; read it as the meaning of 45 degrees (D-25) | None |
| The reconciliation's remaining steps (OW-23) | D-4 | `notes/ontology-handoff-20261107/RECONCILIATION-PROTOCOL.md`; `notes/reconciliation-20261107/` | Move or merge anything before Billy approves a merge plan; rank one dated ruling of his over another yourself (show both and ask) | None unless a run is refitted |
| The papers, as the horizon | D-1, D-3 | `notes/ontology-handoff-20261107/IDEA-novelty-and-papers.md` | Send, submit or post anything (Billy says when); cite the generalization result before D-3 is answered | None for writing; every empirical claim rests on gated runs |

## Not resolved here, and why

- The decisions themselves are Billy's; this file cannot order work past them.
- Whether the freeze declared at 21:35 is his to lift or the coordinating session's: the freeze was declared by an agent under his 21:25 words, whose scope is itself open (D-2). BG-7 asks him.
