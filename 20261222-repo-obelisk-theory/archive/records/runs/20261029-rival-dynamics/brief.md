# Brief: do the drawings in play differ observably under rival made-up dynamics? (tracker #98 protocol; tracker #99 build and run)

From the head ("Obelisk head 2"), 2026-10-29, on Will's word W-049 ("Ok. Go." to the OODA memo `records/runs/20261028-ooda/MEMO.md` §3 step 2). Owner of the protocol: quintus-prime (#98). Owner of the build and run: ratchet (#99, blocked until #98 is frozen and in force). Reviewer of both: starscream. Run folder: `records/runs/20261029-rival-dynamics/`. Base: head branch `claude/obelisk-head-2-a53011` at 45aea6b (= main 13afad7 plus the OODA memo); package blobs `flow.py` e95d533, `drawing.py` f1c4797, `worlds/flow_world.py` f2e499c, `regions.py` 6fff659.

## The question

**In Will's plain words:** *We have four ways of drawing the region around the cone and we have not chosen one. If we build small made-up worlds of several cells, let them move under several different made-up rules (ours and some rivals), and look at them only as precisely as a real instrument ever could, do the drawings ever disagree about anything we would see? If they never do, the choice is a convention and the tent will do. If they do, exactly what would a real test have to see, and how precisely?*

**Formally.** For each dynamic D in a declared set and each drawing X in {tent, sector, sweep}, worlds of n cells (n in a declared small set, 2 to about 8) start from a declared distribution identical across X, move under D with X where D uses the drawing (only ours does), and are recorded at declared windows. Readings under each X are taken from the recorded (and blurred) places. For each observable O in a declared list, the estimand is the disagreement rate across the three drawings as a function of blur σ ∈ {0, 0.01, 0.03, 0.1} of cone height, per dynamic and per n. Candidate observables (the protocol fixes the list and may add or drop with a reason): the sign of L3 per window; the order of L3 across windows and across groups; which cell moves first and farthest; where groups settle (landing heights and distances); whether the reading of one stretch differs from the next; the State Law outcome per window.

## The dynamics (all declared ours; none is a theory claim)

1. Ours: W-030's shrink-fastest law as implemented in `package/src/obelisk/flow.py` (`FlowSetting`, `run`), speed law `gradient`, activation off.
2. Bounded confidence (Hegselmann-Krause form; PROGRAM-DESIGN §5.12): each cell moves toward the mean of the cells within a threshold ε of it, in a declared coordinate system that you map into cone coordinates (height, direction, departure); the mapping is yours to declare and must keep every cell outside the cone and below height 1 (RULES).
3. Null drift: independent small random steps, no attraction.
4. Reversed: the negative of ours (cells move to grow the drawn region fastest).
5. Known-false control: shuffled time (the windows of a world in random order), applied to each dynamic above.

The fin is declared out of the first run by the head's judgement (it is listed but unbuilt, queue item 30); say so in the protocol and state what a later run with it would need. The three built drawings each hold every cell by construction; state it as a property of the drawings, not a ruling (Will's "Idk yet" on containment stands, W-029).

## Decision rule (write it before any run)

For each observable and blur: the drawings "agree" when the between-drawing disagreement rate is within a declared margin of what the same observable shows between two seeds of the same drawing (a chance floor you define and justify), and "differ" when it exceeds it by a declared amount. The verdict at blur 0.1 (a tenth, the precision a language reader gave: reader protocol §13, `records/runs/20261022-ratification-reader/PROTOCOL.md`) and at 0.01 (a hundredth, the identifiability result: `records/runs/20261027-ident-test-v5/`) are reported separately. The protocol states, before the run, what each outcome would mean in plain words for Will, and what it would not mean (no outcome selects a drawing).

## Boundaries

- No theory edits; no claim adopted; no drawing selected; the mapping of bounded confidence into the cone is a declared synthetic mapping, labelled ours.
- No money, no network, no language. Compute: at most two hours on this machine for the whole run; freeze execution order, budget ownership and stop rule.
- Predictions (`predictions98.md`) written and committed before anything runs beyond timing checks; the head commits.
- Inputs to read: `theory/CURRENT-POSITION.md`, `theory/APPROVALS.jsonl` (W-030, W-031, W-040), `theory/changes/TC-025-the-four-drawings-stay-in-play.md`, `design/PROGRAM-DESIGN.md` §5.1, §5.12, §9, the identifiability protocol `records/runs/20261024-ident-protocol/PROTOCOL.md` (reuse its blur model, start distribution and decision-rule style where they fit), its results `records/runs/20261027-ident-test-v5/RESULTS.md`, the attraction result `records/runs/20261027-lean-attraction/RESULTS.md` (two cells never push apart; a prediction of ours that the rivals need not make), `package/src/obelisk/flow.py`, `package/src/obelisk/worlds/flow_world.py`, `package/src/obelisk/worlds/reading.py`. The sector gradient grid is `records/runs/20261027-ident-test-v5/work/sector_cache.json` (untracked; present in this worktree).
- Web access: none.

## Deliverables

quintus-prime (#98): `PROTOCOL.md` (frozen; version 1; authority section quoting W-030, W-031, W-049; the question in Will's words; dynamics and their mappings; start distributions; windows; blur; observables; estimands; decision rule; budget and execution order; what each outcome means and does not mean; a handoff contract to ratchet naming every file, function and output), `predictions98.md` (your expected result per observable and dynamic, with the reasoning; where a result follows from the equations alone, say so and reword the estimand). Report with `STATUS:` and the run folder.

ratchet (#99, only after the head says the protocol is in force): the generators, readers and scoring in `package/` with tests, run scripts and logs in the run folder, `RESULTS.md`. Not now.
