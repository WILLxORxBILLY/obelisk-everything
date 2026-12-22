# Results: the persuadability gate on the slide (work item 3)

work item 3, session 62d1a55c, 2026-11-10, no tracker issue. Agent-written by the prover subagent of session `62d1a55c`. Nothing here is Will's except the words quoted as his; nothing is adopted; nothing is committed.

Files: `theory/proofs/lean/Obelisk/GatedSlide.lean` (34 theorems, 11 definitions and structures; recounted after review), `theory/proofs/lean/check/GatedSlideAxioms.lean` (74 `#print axioms` lines, every declaration the module adds). Outside the build root. It imports `Obelisk.SlideLaw` (work item 2, `records/runs/20261110-slide-law/RESULTS.md`) and `Obelisk.CandidateLawFacts`.

## A picture first

One cell, 1 out from the surface, with persuadability 0 at moment 0. Its resting gate is 1/2, relaxation is full (`lam = 1`), no fatigue, no excitation, uptake 1/2. The law first updates persuadability, then slides: the step pulls persuadability back up to the resting gate, 1/2, so the rate for that moment is 1/2 × 1/2 = 1/4 and the cell ends the moment 0.75 out, at the same height and direction. Being at persuadability 0 at a moment did not stop it moving during the next one (`unpersuadable_not_invariant`, an explicit run in Lean).

Change one thing: resting gate 0 instead of 1/2, still no excitation. Now persuadability stays 0 at every moment and the cell never moves (`pi_stays_zero`, `never_moves_of_closed`). And whatever its persuadability, a cell with no uptake at a moment stays put during it (`no_uptake_no_move`).

What happens to the shape: the joined law is the slide law of work item 2 with a particular rate, so under each of the three built drawings the drawn shape after a moment lies inside the drawn shape before it, and the gate only decides how far in each cell slides, never in which direction.

## What is Will's, what is the agent's

- His (quoted in the brief; Gemini thread turns 8 and 9): "it is only through persuasion that they are activated to orient around an updated projection of order or factspace"; "a cell can be highly excited and still not update its priors"; "a cell that is very persuasive of other cells must itself be persuadeABLE".
- Not his: the close-then-open order of the persuadability step (`CandidateLawFacts.piStep`) was written by the Gemini agent and forwarded by him (brief). It is used because the brief names it and it is faithful to the Python.
- The head's (not Will's): the words "persuadability times uptake", in `NEXT-SESSION-BRIEF.md` item 3.
- The agent's: the joined law; the rate as persuadability times uptake (`productGate`), following the head's wording; uptake, fatigue and excitation as given inputs per cell and moment; persuadability updated for every label, present or not; the order "persuadability first, then the slide, at the same moment"; and every theorem. Each definition's docstring says "ADDED candidate encoding, adopts nothing".

## The law

Inputs `GateInputs`: uptake `u l n`, fatigue `F l n`, excitation `E l n`, resting gate `π₀ l`, constants `γ`, `α`, `lam`; their ranges are `GateInputs.Admissible` (`u ∈ [0,1]`, `F, E ≥ 0`, `π₀ ∈ [0,1]`, `γ, α ≥ 0`, `lam ∈ [0,1]`). `gatedLaw G : Dynamics ℕ (Set Label × (Label → Place) × (Label → ℝ))`: at every `n`, presence unchanged; `π l (n+1) = piStep γ lam α (π₀ l) (F l n) (E l n) (π l n)` for every label; each present place slides at rate `gateRate G π l n = productGate (π l (n+1)) (u l n)`. `FollowsGated G C π` is that law on `(C.present n, C.place · n, π · n)`.

Order choice: persuadability is updated first, before any cell moves, and the slide at moment `n` uses the updated value `π l (n+1)`. (The phrase "before any cell decides" used for this in the first version is agent text from `research/handoffs/cone-dynamics-20261109/DYNAMICS-SPECIFICATION.md`, line 60, not Will's; the module now attributes it so.) `FollowsGated` being "an instance of `Dynamics`" is nominal, as in work item 2: any predicate on histories is one.

## Results

| Plain statement | Lean name | Hypotheses beyond following the law |
|---|---|---|
| Persuadability stays in [0, 1] along every run | `FollowsGated.pi_mem` | admissible inputs, start persuadability in [0, 1] |
| The rate is in [0, 1]; below 1 when uptake is below 1 | `FollowsGated.rate_mem`, `FollowsGated.rate_mem_Ico` | same |
| The joined law is an instance of the slide law (item 2) | `FollowsGated.toSlide` | none |
| Every place stays a cell; height and direction never change | `FollowsGated.place_isCell`, `height_eq`, `direction_eq` | none |
| Departure = (∏ (1 − rate)) × start departure | `FollowsGated.departure_eq` | admissible, start in range |
| Never reached while uptake stays below 1, or while the rate does | `FollowsGated.departure_pos`, `FollowsGated.departure_pos_of_rate_lt` | admissible, start in range, start departure > 0 |
| Approached when the rate is bounded below by ε > 0 | `FollowsGated.departure_tendsto_zero` | admissible, start in range |
| No drawn shape gain, no drawn volume rise, under tent, sector and sweep | `FollowsGated.unionRule_succ_subset`, `FollowsGated.volume_le` | none |
| Gap never rises; L3 never negative (every normalization; also in `WindowData.L3`) | `FollowsGated.unionGap_le`, `FollowsGated.L3_nonneg`, `FollowsGated.windowL3_nonneg` | present set finite |
| H1 for the run, under each of the three drawings | `FollowsGated.H1` | admissible, start in range, finite present set, one present cell off the surface with uptake below 1 |
| A cell whose updated persuadability is 0 does not move | `FollowsGated.unpersuadable_no_move` | none |
| A cell with no uptake does not move, whatever its persuadability | `FollowsGated.no_uptake_no_move` | none |
| Resting gate 0, start 0 and no excitation at any moment: persuadability 0 forever, and the cell never moves | `FollowsGated.pi_stays_zero`, `FollowsGated.never_moves_of_closed` (`piNext_closed`) | none (any fatigue, any constants) |
| A closed gate reopens in one step if the resting gate is positive and relaxation is on, or if there is excitation | `piNext_zero_pos_of_rest`, `piNext_zero_pos_of_excitation` | admissible |
| A cell at persuadability 0 at `n` moves between `n` and `n+1` once its gate reopens, given uptake and departure | `FollowsGated.moves_after_unpersuadable` | admissible |
| Explicit run: persuadability 0 at moment 0, positive at moment 1, and the cell moves | `unpersuadable_not_invariant` (inputs `witnessInputs`, start `witnessPlace`) | none |
| Joined runs exist from any start and are fixed by it | `exists_gated_run`, `FollowsGated.unique` | start places are cells |

## Statements in the briefs that needed qualification

1. "An unpersuadable cell does not move" (NEXT-SESSION-BRIEF item 3) holds when "unpersuadable" means the persuadability the slide actually reads, the updated value at `n + 1` (`unpersuadable_no_move`), or a gate that stays shut (resting gate 0, no excitation: `never_moves_of_closed`). It is false if "unpersuadable" means persuadability 0 at the moment `n` itself: under the order used, the step can reopen the gate before the cell slides (`unpersuadable_not_invariant`). The other order of the record exists in Lean as `CandidateLawFacts.piStepOpenThenClose`, with its range theorem `piStepOpenThenClose_mem_Icc`; it was not used here. The reviewer notes the same joined law could be built by swapping the step, and that the range results and `unpersuadable_no_move` (stated on the updated value) would transfer; that was not done.
2. Nothing in the briefs turned out false otherwise; the qualifications of work item 2 (rate 1 reaches the surface; the gap form needs a finite present set; approach needs a lower bound on the rate) carry over.

## What is not shown

- Cells are not coupled to each other in this law: excitation and uptake are given inputs, and no cell's persuadability or place enters another's. So "a cell that is very persuasive of other cells must itself be persuadeABLE" is not represented here, and nothing about persuading is.
- What uptake, fatigue or excitation are, or where they come from; none is tied to activation (W-082, W-083), and none is given a value.
- Which clock a moment is.
- That the gap tends to zero; strict decrease of the drawn volume with company.
- Anything under the open-then-close order.

## How to check

```bash
cd theory/proofs/lean
export PATH=$HOME/.elan/bin:$PATH
lake build Obelisk.GatedSlide
lake env lean check/GatedSlideAxioms.lean
grep -n "sorry\|admit\|native_decide\|^axiom" Obelisk/GatedSlide.lean   # expect nothing
```

Never `lake exe cache get` or `lake update` (they download).

## Build receipt

- Toolchain: Lean 4.34.0 (arm64-apple-darwin24.6.0, commit 293d5d0c0c3f3dded4688b3ccd6a33939ac5102b), Mathlib pinned at `v4.34.0`, already built in `.lake`; nothing downloaded.
- Repository: `main` at `ce12dcf22607995785521c5a3f7d67e3da3df00d`; the new files are untracked and uncommitted. `reproduce.sh` was not edited (the brief allowed writing only the module, its check file and this file).
- Review changes applied (starscream, `review.md` here, findings 1 and 4; finding 2 fixed by the coordinator in `brief.md`; finding 3 noted above, not built): docstrings and header only; no theorem statement changed; the declaration list is unchanged.
- Commands: `lake build Obelisk.GatedSlide`; `lake env lean check/GatedSlideAxioms.lean`. No lock was hit.
- Jobs: 8945; "Built Obelisk.GatedSlide (8.5s)" in the final run after the review edits.
- Warnings: none from `GatedSlide.lean` or `SlideLaw.lean`; 43 replayed deprecation warnings from imported modules of record (`Interior.lean` 29, `Cells.lean` 9, `CircleSegment.lean` 5), unchanged by this work.
- Axiom report: 74 declarations (environment scan of the module, including Lean-generated ones); all 74 depend on `[propext, Classical.choice, Quot.sound]`. No `sorry`, no `axiom`, no `native_decide`.
- Hashes (sha256): `GatedSlide.lean` 1c68890d0dc7f9cc247fc5dfb7ae01d80fc05bbcfbf621321a8b4ce40555dc5c; `check/GatedSlideAxioms.lean` 4e4558fe4b20b26e08abc585e2516cffdc79958b0bf23192a33470f8b42e421f; build log 2c81e861e5c0569baf8686daec933687e55f3f0206e74564209a56e818300937; axiom log 69c0b6e2af613beb06f06fecd94fc02978618dcb86002529d1b9d2646db3ea4f (logs kept in the session scratchpad).

Build tail:

```
✔ [8945/8945] Built Obelisk.GatedSlide (8.5s)
Build completed successfully (8945 jobs).
```

Axiom report, selected lines:

```
'Obelisk.GatedSlide.FollowsGated.H1' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.GatedSlide.FollowsGated.moves_after_unpersuadable' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.GatedSlide.FollowsGated.pi_mem' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.GatedSlide.FollowsGated.toSlide' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.GatedSlide.FollowsGated.unpersuadable_no_move' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.GatedSlide.exists_gated_run' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.GatedSlide.unpersuadable_not_invariant' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Review: `review.md` in this folder (pass with changes, none blocking); applied as above.
