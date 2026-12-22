# Brief for a new session: implement the model, in Lean, on Obelisk's own objects

> **Overtaken 2026-11-11** (banner agent-written 2026-11-11 by the Claude Code session `62d1a55c` at the seal, tracker #132). This page describes the state of 2026-11-10 and is kept as written; it is no longer the current view. It was overtaken by Will's rulings W-089 to W-093 (`theory/APPROVALS.jsonl`: nothing-inside-the-cone withdrawn, a cell is a fixed place, the angle test from A out, no cylinder, a cell is one fixed spot like a pixel or voxel) and the change records TC-034 to TC-038 (`theory/changes/`), and by the Lean work since (25 modules now sit outside the build root). For where things stand now, read `records/runs/20261111-seal/HANDOFF.md`.

Agent-written 2026-11-10 by the Claude Code head session `346801cb`, on Will's words: "maybe it is itme to start a new session in this repo to try and have all of this implemented to the extent possible?" Whether the new session holds the lead is his to say when he starts it.

## Read first, in this order

1. `AGENTS.md`, then the top notice of `STATUS.md`.
2. `research/proposals/standing-2026-11-10/TOMORROW.md` and `FOLD-IN.md` (what was proved on 2026-11-10 and what failed).
3. `research/handoffs/gemini-thread-20261109/TRANSCRIPT.md`, all 88 turns. The previous head read turns 1 to 17, 54 to 55 and 76 to 88 in full and his own turns throughout; turns 18 to 53 and 56 to 75, mostly Claude output he pasted in, have not been read by any lead here. Read them.
4. `research/history/decisions.jsonl`, the rows dated 2026-11-10 and the row `dec-20261108-09-gemini-thread-his-statements`. These are his words.
5. `theory/CURRENT-POSITION.md` in full. It is the approved text and it is short.

## His rules

- Never commit, push, send or publish without his word. Change no theory text.
- Record what he says verbatim when he says it, in `research/history/decisions.jsonl`. Label agent wording as agent wording.
- Findings first. One question at a time, in plain words, with a picture, your pick first. No labels or jargon he did not coin.
- "Prove it" means Lean: no `sorry`, no `axiom`, standard axioms only, stated on Obelisk's own objects (`Place`, `Cells`, `Point`), with an independent review of whether each statement says what it claims. A Python test is not a proof. Citing an old Lean line is not a proof. This is the exact failure of 2026-11-09 (transcript turns 84 and 85).
- Subagents run on Opus 5.5 and Sonnet 5.5.
- No experiments on data. The drawing is a parameter; state results with no drawing or for all three built drawings; spend nothing on tent-only facts.

## The model, in his words (sources in the ledger rows above)

- The cone's inside and surface are "the project", the projection the outside orients about. Inside is factspace: fixed cells that hold new facts as "cell memory". Nothing is placed inside as a cell (W-016).
- Outside is expressionspace, the region where cells sit and "where activation is observable". Cells stay the one unit.
- The inside "can massively influence the dynamics in a first order way" but "the edges never really meet".
- Outside cells "cluster and move etc on the basis of stale factspace, and it is only through persuasion that they are activated to orient around an updated projection".
- "a cell can be highly excited and still not update its priors"; "a cell that is very persuasive of other cells must itself be persuadeABLE"; "the same signal every time" is noise.
- "its all gradients all the time"; "some latent gradient driving cells inward".
- Answered 2026-11-10: a cell that only comes to fit A better slides straight in, at the same height and direction ("A.").
- His ideas, not rulings: expressionspace is bounded by a straight cylinder rising from the cone's bottom edge; the cylinder matches a sphere's surface and Gauss's divergence theorem may apply.
- Left open by him as empirical: whether "relatively departed" is measured against the cone's width at that height or against the room the cylinder allows.
- Standing: L2 is how strongly actors recognize A as existential and consequential, opponents included; its opposite is apathy; the theory receives it from outside (W-082, W-077). Activation is not firing and not persuadability.

## What already exists in Lean (committed, outside the build root except `ConeDynamics`)

- `Obelisk/MoveKinds.lean`: five moves of a cell on `Place`; the slide (`mvSlide`, `mvSlideIter`) never raises the drawn volume under tent, sector or sweep, strictly lowers it alone, and never reaches zero departure.
- `Obelisk/WedgeLorentz.lean`: two cells are apart, crossing or nested.
- `Obelisk/CandidateLawFacts.lean`: the 2026-11-09 candidate law's gate, fatigue, rest counter and one-moment step, with invariants along a run. Its persuadability step and product gate are faithful to the Python.
- `Obelisk/LevelMotionFacts.lean`: the 2026-11-09 level motion leaves the space. Do not build on that motion.
- `Geometry.lean` has `cylinder` and `volume_room`; `Consequences.lean` has the room-equals-hemisphere slices.
- `Core.lean` has `Dynamics` (a predicate on state histories), unused; the formal signature lists it as the place for the governing dynamics (S27).

## The work, in order. Each item is a candidate encoding, labelled as such, adopting nothing.

1. **Expressionspace with the cylinder as its edge.** A cell domain of places on or outside the cone, below A, within axis distance 1. Prove what follows: distance from the surface is at most height; the slide and the move toward A stay inside; which of the "can raise" witnesses in `MoveKinds` fall outside the wall, and whether the cases they covered can still raise inside it.
2. **The inward pull as a law on `Cells`.** A step that slides each present cell in by a factor set by a rate, as an instance of `Core.Dynamics` on Obelisk's own `Cells`. Prove: every cell stays a cell; no distance from the surface ever reaches zero for a finite number of steps (his "asymptotic limit"); the drawn volume never rises under any of the three drawings, so the reading L3 is never negative under this law alone.
3. **The gate on the pull.** Let the rate be persuadability times uptake, using the faithful step from `CandidateLawFacts`. Prove: an unpersuadable cell does not move; persuadability stays in range along a run of the joined law.
4. **Stale factspace.** The one statement of his with no counterpart anywhere. Smallest honest encoding: factspace as a sequence of versions; each cell carries the version it is oriented to; a cell's version changes only at a moment when it is persuaded. Prove what the encoding forces: an unpersuadable cell never updates; two cells can be oriented to different versions at the same moment. What a version determines for a cell (its target, its direction, its pull) is not said by him: ask, one question, before going further.
5. **Both measures of "relatively departed"**, as definitions on a cell inside the cylinder, with the proof that they agree exactly at mid-height and order cells oppositely above and below it.
6. **Only if he asks:** a field on expressionspace and the divergence theorem; the machine-learning side he raised in the thread (turn 16); anything with data.

## What is his and must be asked, one at a time

- What a version of factspace determines for an outside cell (item 4).
- Whether the cylinder is to stand as the edge of expressionspace.
- Whether anything here is to be put forward as the candidate for "the law that drives that change".

## Done when

Each item has a Lean module that builds with a clean axiom report, an independent review with its findings applied, a run folder under `records/runs/`, and a plain summary for him that says what was proved, what was not, and what waits on him. Nothing committed without his word.
