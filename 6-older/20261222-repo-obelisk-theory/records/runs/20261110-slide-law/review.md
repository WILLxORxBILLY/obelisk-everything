# Review: the inward slide as a law on Cells (work item 2)

Reviewer: Starscream (independent), session 62d1a55c, 2026-11-10. No tracker issue (per instruction). Reviewed the uncommitted working tree on `main` at `ce12dcf`; the two files are untracked, so no commit is named. Read-only review; nothing was edited except this file.

## Verdict: pass with changes (no blocking findings)

What I reran: `lake build Obelisk.SlideLaw Obelisk.GatedSlide` (Build completed, 8945 jobs, no warning from the new files); `lake env lean check/SlideLawAxioms.lean` (80 output lines: 60 name exactly `propext, Classical.choice, Quot.sound` (one wrapped over three lines), 18 "does not depend on any axioms"); `grep` for `sorry|admit|native_decide|^axiom` in `SlideLaw.lean`: nothing. The 18 axiom-free declarations are all Lean-generated parts of the inductive `Drawing` (`Drawing`, `.tent/.sector/.sweep`, `casesOn`, `rec`, `recOn`, `noConfusion*`, `ctorIdx`, `ctorElim*`, `.elim`, `.sizeOf_spec`): genuine, as expected for an enum with no proofs. No existing theorem was edited (new file only; `Obelisk.lean` does not import it).

## What checks out

- `slideLaw rate : Dynamics ℕ (Set Label × (Label → Place))` (SlideLaw.lean:97) is a predicate on state histories, which is exactly what `Core.Dynamics` is (Core.lean:107). `FollowsSlide C rate := slideLaw rate (Cells.history C)` (:111) is a real instance on `Cells` histories as claimed. Caveat in finding 3.
- H1: `FollowsSlide.H1` (:536) proves `H1_SurfaceAsymptoticLimit (gap history)`, which in Core.lean:122 is only `∀ s, 0 < gap s`. Hypotheses in Lean are exactly those RESULTS lists: finite present set (`hfin`), one present cell `l` with all its rates in `[0,1)` and positive start departure. Docstring (:531-534), header (:20, :58) and RESULTS all say "proved of this law's runs, not H1 adopted". Good.
- L3: `L3_nonneg` (:510) needs `(C.present 0).Finite`; presence constancy is the law itself and RESULTS lists "cells appearing or ceasing: presence is fixed by the law" under not shown, and the finite-set hypothesis in the table row iv and in the qualification list. `windowL3_nonneg` (:519) is conditional on the window's recorded gaps equalling the run's gaps (hypotheses `hs`, `ht`), as stated.
- "Never reaches the surface": every place it is claimed carries rate < 1 (`departure_pos` :359 uses `Ico`; RESULTS qualification 1 says rate 1 lands in one step). The approach theorem needs `ε ≤ rate`. RESULTS note 3 (summable rates stall) is labelled not proved in Lean.
- No coupling: `rate : Label → ℕ → ℝ` is a free input and no place enters it. RESULTS says so.
- Every `def` carries "ADDED candidate encoding, adopts nothing" (slideStep, slideBy, St, slideLaw, Cells.history, FollowsSlide, runPlace, restCell, runCells, Drawing, Drawing.region). The helper theorems and `Drawing.*` lemmas are un-labelled but are theorems, not definitions.
- Will's words: "its all gradients all the time" and "there could be a case made for some latent gradient driving cells inward" are verbatim substrings of the ledger quote (`dec-20261110-gradients-cone-is-project`), which is marked `owner_idea_unruled`; "A." is recorded as an answer to the head's three pictures with the option wording marked the head's; S27 and S50 strings exist in `CURRENT-POSITION.md`. Nothing agent-written is attributed to him.
- Adversarial cases tried on the statement: a rate outside [0,1] (the `slideBy` fallback is "no move", and the departure theorems demand `Icc`/`Ico`, so a bad rate cannot be used to fake approach); an infinite present set (`volume_le` uses only `measure_mono`; the gap/L3 theorems demand finiteness, and the report says so).

## Findings

1. (non-blocking) SlideLaw.lean:52-53 and :531-532. Header and docstring say "some present cell starts off the surface with every rate below 1". The theorem (:536-540) needs only that one cell's rates in `[0,1)`; other cells' rates are unconstrained (and need not even be in `[0,1]`). The Lean statement is stronger than the prose reads. Suggest "that cell's rates".
2. (non-blocking) SlideLaw.lean:20, :58; RESULTS "H1 for the run". `H1_SurfaceAsymptoticLimit` as defined in Core is only positivity of the gap at every moment, not an asymptotic limit. The pairing in RESULTS ("'asymptotic limit' read for one cell", "approached") is honest, and "that the gap tends to zero" is listed under not shown, but a one-line note that the Core predicate expresses only the "never zero" half would stop a reader taking `FollowsSlide.H1` as showing approach of the gap.
3. (non-blocking) "Instance of `Dynamics`" is nominal: `Dynamics M St := (M → St) → Prop` is any predicate on histories. The module's claim is true but carries no evidence of fit to S27 beyond type-checking; RESULTS already says "this is one candidate, not selected". No change required beyond not leaning on the word.
4. (non-blocking, not verified to the digit) RESULTS counts "46 theorems, 11 definitions". A line-start grep gives 48 `theorem`/`lemma` and 12 `def/abbrev/inductive` in the file. The grep is crude (could count differently), but the report's counts should be rechecked against the file.
5. (non-blocking) Not reproduced: the build and axiom receipts' sha256 hashes and logs (kept in the session scratchpad, not in the repository). I did not compare them; I reran the build instead.

## What I did not check

The sha256 receipts; the claim that no counterexample exists for the infinite-present-set gap (none was claimed); the correctness of imported modules (`MoveKinds`, `Interior`, `Cells`, `Wedges`) beyond that the statements used are the ones stated; the numeric picture in RESULTS (0.8, 1.3, 1.1) beyond that `slideBy_departure` gives departure × (1 − r); `reproduce.sh` (not edited, by design).


## RECHECK, 2026-11-13 (starscream; tracker #211, workstream C2)

Agent-written 2026-11-13 by starscream, independent reviewer. I wrote none of the fixes. Read-only recheck against HEAD `b7a8733e` (branch `claude/head-b7231f99-20261113`). Files under `theory/`, and the formal statement and panel brief, were read with `git show b7a8733e:<path>`, because another agent (alpha-trion, workstream P2) is editing them now; the verdicts below hold for b7a8733e, not for that agent's later edits. No Lean was built or compiled: no Lean line was in question, and every fix rechecked here is prose or comment. Adopts nothing, approves nothing.

**What was reviewed.** The untracked `SlideLaw.lean` over `ce12dcf`. The fixes are in the `SlideLaw.lean` header and docstrings ("findings 1 to 4 applied"), first committed in `6dc5ee22`.

| Finding | State | Evidence at b7a8733e |
|---|---|---|
| 1. "every rate below 1" | closed | Lean lines 85 and 570: "that cell's rates in `[0, 1)` (other cells' rates are unconstrained)". |
| 2. Core's H1 is only "never zero" | closed | Lean lines 86 and 573: "Core's `H1_SurfaceAsymptoticLimit` says only 'the gap is never zero'; approach is a separate, per-cell result". |
| 3. "Instance of `Dynamics`" nominal | no change asked | — |
| 4. Counts | closed | I recounted at b7a8733e: 48 theorems (46 lines that start with `theorem` or `lemma`, plus 2 that start with `@[simp] theorem`) and 11 definitions (10 `def`/`abbrev` and 1 `inductive`). The axiom report has 78 `#print axioms` lines. This matches RESULTS ("48 theorems, 11 definitions including one inductive"). |
| 5. Receipts not reproduced | my own limit | — |

RECHECK: 0 open
