# Results: the inward slide as a law on Cells (work item 2)

work item 2, session 62d1a55c, 2026-11-10, no tracker issue. Agent-written by the prover subagent of session `62d1a55c`. Nothing here is Will's except the words quoted as his; nothing is adopted; nothing is committed.

Files: `theory/proofs/lean/Obelisk/SlideLaw.lean` (48 theorems, 11 definitions including one inductive; recounted after review), `theory/proofs/lean/check/SlideLawAxioms.lean` (78 `#print axioms` lines, every declaration the module adds). Outside the build root: `Obelisk.lean` does not import it.

## A picture first

A cell sits at height 0.2, facing east, 1.3 from the axis. The cone's radius at that height is 0.8, so the cell is 0.5 out from the surface. Under the law at rate 0.4, one moment later it is at the same height and facing the same way, 0.8 + 0.6 × 0.5 = 1.1 from the axis: 0.3 out. At rate 0.4 every moment it is 0.5, 0.3, 0.18, 0.108, ... out: never on the surface, and closer every time. At rate 1 it lands on the surface in one moment; at rate 0 it stays put.

What happens to the shape, not just to a number: under each of the three built drawings (tent, sector, sweep) the cell's new point lies inside its old region, so the whole drawn shape after the step (the cone plus every cell's region) lies inside the drawn shape before it. The surviving shape only loses ground; it never gains any anywhere. That holds with company, for any set of other cells, finite or not. The volume and the gap follow from that inclusion.

## What is Will's, what is the agent's

- His (quoted in the brief): "its all gradients all the time" and "there could be a case made for some latent gradient driving cells inward" (an idea, not a ruling); "A." to the head's three pictures, picking the straight-in slide at the same height and direction (the option wording is the head's); H1 in the approved text, "the surface is an asymptotic limit" (S50); S27's "the law that drives that change"; W-050, "The second" (the theory does not say how cells move).
- The agent's: the law, the rate as a free per-cell, per-moment parameter in [0, 1], the clock (moments are the natural numbers, one step each), presence held fixed under the law, the out-of-range fallback of `slideBy`, the index `Drawing` of the three built drawings, and every theorem. Each definition's docstring says "ADDED candidate encoding, adopts nothing".
- Lean verifies the theorems below about this encoding. Whether this law is put forward for "the law that drives that change" is Will's to say; it is not.

## The law

`slideStep r hr P = mvSlide P (1 - r) _` (`MoveKinds.mvSlide`, departure times `1 − r`, height and direction kept). `slideBy r P` is the same step, with a rate outside [0, 1] read as no move; that fallback only lets the law take a plain real rate function, and every theorem that reads a departure assumes the rate is in [0, 1]. `slideLaw rate : Dynamics ℕ (Set Label × (Label → Place))`: a history follows it iff at every `n` presence is unchanged and each present label's place at `n + 1` is `slideBy (rate l n)` of its place at `n`. `Cells.history C n = (C.present n, fun l => C.place l n)`; `FollowsSlide C rate = slideLaw rate (Cells.history C)`. Being "an instance of `Core.Dynamics`" is nominal: `Dynamics M St` is any predicate on state histories, so type-checking as one is no evidence that this law fits S27; it is one candidate, not selected.

## Results

| # | Plain statement | Lean name | Hypotheses beyond following the law |
|---|---|---|---|
| i | From any start whose present places are cells, a cell placement following the law exists, with that start | `exists_run` (built by `runCells`, `runCells_follows`) | none on the rate |
| i | Presence and present places are fixed by the start | `FollowsSlide.unique`; on bare histories `slideLaw.unique` | none |
| i | The law keeps cells cells, on any history; every place of a run is a cell | `slideLaw.isCell`, `slideBy_isCell`, `place_isCell` | start places are cells |
| ii | Departure at `n` = (∏ over `i < n` of (1 − rate)) × departure at 0 | `FollowsSlide.departure_eq` (`slideLaw.departure_eq`) | that cell's rates in [0, 1] |
| ii | Never reached: departure positive at every moment | `FollowsSlide.departure_pos` | rates in [0, 1), start departure > 0 |
| ii | Approached: departure tends to 0 | `FollowsSlide.departure_tendsto_zero` | rates in [0, 1] and at least some ε > 0 |
| ii | Both at once, for one cell | `FollowsSlide.departure_never_reached_but_approached` | rates in [ε, 1), ε > 0, start departure > 0 |
| iii | Height and direction never change | `FollowsSlide.height_eq`, `FollowsSlide.direction_eq` | none |
| iv | One step: the drawn shape after lies inside the drawn shape before, for tent, sector and sweep | `FollowsSlide.unionRule_succ_subset` (via `unionRule_subset_of_covered`, `Drawing.slideBy_mem`) | none (any present set, any rate) |
| iv | Along the run: drawn shape antitone, drawn volume never rises (`m ≤ n`) | `FollowsSlide.unionRule_antitone`, `FollowsSlide.volume_le` | none |
| iv | Gap never rises (`m ≤ n`) | `FollowsSlide.unionGap_le` | present set finite |
| iv | L3 never negative, every normalization, every drawing, `m ≤ n` | `FollowsSlide.L3_nonneg`; in the State Law's own `WindowData.L3`: `FollowsSlide.windowL3_nonneg` | present set finite |
| v | H1 for the run: gap positive at every moment, under each of the three drawings | `FollowsSlide.H1` (via `Drawing.unionGap_single_pos`, `Drawing.unionGap_pos_of_mem`) | present set finite; one present cell with that cell's rates in [0, 1) and start departure > 0 (other cells' rates unconstrained) |

The drawing is a parameter throughout: `Drawing` indexes tent `shadowOf`, sector `Sec` and sweep `sweep`, and every drawn-shape theorem is stated for all three at once. Item (v) was asked "for the drawings with a gap-zero-iff result" (only the tent has one in `Cells.lean`); it is proved for all three instead, by comparing a cell off the surface with the surface point at its height and direction (the library's lone-cell strict inequalities, `shadowOf_lone_lt`, `Sec_lone_lt`, `sweep_lone_lt`).

"Never reached, but approached" is H1's words "asymptotic limit" read for one cell under this law: `departure_never_reached_but_approached` for the cell, `FollowsSlide.H1` for the gap. It is a property proved of this candidate law's runs, not H1 adopted. Note: Core's `H1_SurfaceAsymptoticLimit` says only "the gap is never zero", so `FollowsSlide.H1` shows the "never reached" half for the gap; approach is a separate, per-cell result (`departure_tendsto_zero`), and that the gap itself tends to zero is not shown.

## Statements in the briefs that needed qualification

1. "No distance from the surface ever reaches zero for a finite number of steps" (NEXT-SESSION-BRIEF item 2) is false as stated when a rate may be 1, which the stated range [0, 1] allows: rate 1 lands on the surface in one step. It holds with every rate below 1 (`departure_pos`).
2. "The drawn volume never rises, so L3 is never negative": the volume half holds for any present set; the gap and L3 half is proved for a finite present set. The library's gap is the real part of the drawn volume less the cone's, and an infinite volume reads as 0 there, so with infinitely many cells the gap form is not covered (no counterexample was built in Lean).
3. Rates below 1 alone do not give approach. The agent's remark, not proved in Lean: if the rates shrink fast enough that their sum is finite, the product of (1 − rate) stays above a positive number and the departure stops short of zero. Approach is proved under a positive lower bound on the rate.

## What is not shown

- Strict decrease of the drawn volume with company (the lone-cell strict case is in `MoveKinds.lean`; nothing here says a step with other cells present strictly lowers the volume).
- That the gap tends to zero (only each cell's departure does).
- Anything about which clock a moment is (calendar time or moments of uptake); moments are only in order.
- Anything about the hull drawing.
- Any coupling between cells: rates are given, and no cell's place enters another's rate.
- Anything about cells appearing or ceasing: presence is fixed by the law.
- The fixed place `restCell` given to labels that are not present in the constructed run is bookkeeping for `Cells` (which asks every label for a cell place); no theorem reads it.

## How to check

```bash
cd theory/proofs/lean
export PATH=$HOME/.elan/bin:$PATH
lake build Obelisk.SlideLaw
lake env lean check/SlideLawAxioms.lean
grep -n "sorry\|admit\|native_decide\|^axiom" Obelisk/SlideLaw.lean   # expect nothing
```

Never `lake exe cache get` or `lake update` (they download).

## Build receipt

- Toolchain: Lean 4.34.0 (arm64-apple-darwin24.6.0, commit 293d5d0c0c3f3dded4688b3ccd6a33939ac5102b), Mathlib pinned at `v4.34.0` in `lakefile.toml`, already built in `.lake`; nothing downloaded.
- Repository: `main` at `ce12dcf22607995785521c5a3f7d67e3da3df00d`; the two new files are untracked and uncommitted. `reproduce.sh` was not edited (the brief allowed writing only the module, its check file and this file); a step for this module there is still to be added by whoever may edit it.
- Review changes applied (starscream, `review.md` here, findings 1 to 4): docstrings and header only; no theorem statement changed; the declaration list is unchanged.
- Commands: `lake build Obelisk.SlideLaw`; `lake env lean check/SlideLawAxioms.lean`. Another prover was building other new modules at the same time; no lock was hit.
- Jobs: 8943. Final compile after the review edits: "Built Obelisk.SlideLaw (28s)".
- Warnings: none from `SlideLaw.lean`. The log carries 43 replayed deprecation warnings from imported modules of record (`Interior.lean` 29, `Cells.lean` 9, `CircleSegment.lean` 5), unchanged by this work.
- Axiom report: 78 declarations (from an environment scan of the module, including Lean-generated ones); 60 depend on `[propext, Classical.choice, Quot.sound]`, 18 on none. No `sorry`, no `axiom`, no `native_decide`.
- Hashes (sha256): `SlideLaw.lean` 352ba54ad3379e9b3924a5b49cd8bd26eed57b78f36069cf1dff4d1dbcf21d51; `check/SlideLawAxioms.lean` b5db205e3fb17eb77c0b74102796dc82832efeed090de867a5b8388df3a38c63; final build log cd8141fa20060828463e810ac65a4356c67a315556fcc141b550b7ebd2410710; axiom log 7c412cb5f3b82082003195ee77b5e408f0bb5b478746e8bdc98511d0b43f31e7 (logs kept in the session scratchpad, not in the repository).

Build tail:

```
warning: Obelisk/Cells.lean:610:70: `Set.diff_subset` has been deprecated: Use `Set.sdiff_subset` instead
Build completed successfully (8943 jobs).
```

Axiom report, selected lines (all 78 are the standard three or none):

```
'Obelisk.SlideLaw.Drawing' does not depend on any axioms
'Obelisk.SlideLaw.FollowsSlide.H1' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.SlideLaw.FollowsSlide.L3_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.SlideLaw.FollowsSlide.unionRule_succ_subset' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.SlideLaw.FollowsSlide.windowL3_nonneg' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.SlideLaw.exists_run' depends on axioms: [propext, Classical.choice, Quot.sound]
'Obelisk.SlideLaw.slideBy_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
```

Review: `review.md` in this folder (pass with changes, none blocking); findings 1 to 4 applied as above, finding 5 (receipts not reproduced by the reviewer) stands.
