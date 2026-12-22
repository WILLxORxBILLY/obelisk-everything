# T1 (Lean core) and T5: notes on `Obelisk/HiddenInformation.lean` (tracker #203)

Agent-written 2026-11-12 (local date; the run folder is dated 2026-11-13 UTC) by the alpha-trion subagent of the worker session on branch `claude/cone-state-space-af3d66`. **tracker #203**, Gate 0, targets T5 and the Lean core of T1. ADDED candidate encodings; nothing is adopted. Nothing here gives a meaning to any item Will is holding (the third reading, its product with activation, the residual space, the density line, the approached-never-reached hypothesis), no law of motion is chosen, and nothing is read as activation. Will has approved none of this; no carrier (`CURRENT-POSITION.md`, `CLAIMS.jsonl`, `APPROVALS.jsonl`, the conjecture records) was changed. What follows separates what Lean verifies from what is a reading of it.

## Findings first

1. **T1 fails for the records' own step, under C-072 item 5's own conditions. Proved exactly in Lean.** Unfold a cone pattern to the square, start from an unfolding that is a product, take one step of the records' half-cell law (`TheWall.halfRate`, the fold's conditions): the unfolding's shared information goes from zero to a positive number (`cone_step_creates`; exact two-cell instance `two_cell_instance`). The step table is a genuine stochastic matrix at the step size used, so "the step matrix is stochastic" is not enough. This meets the brief's gate condition ("If T1 fails on the records' exact encoding under the fold's conditions, stop and report"). The falsifier's own run in this folder (`falsifier/f2_t1_fold.out`, which I read and did not write) finds the same thing in exact and float arithmetic: no rise in continuous time beyond float noise, and, under the discrete step, a rise from every exact folded product it tried except the one at rest (its "stationary folded product", which `records_step_creates` also excludes).
2. **What does hold, in Lean.** Shared information never rises under any pair of stochastic maps acting separately on the two arms (`sharedInfo_push_le`, `sharedInfo_antitone`). The records' step taken one direction after the other (the sequential sweep, which RectangleSplit already showed is such a pair, `sweeps_eq_tick`) therefore never raises it (`sharedInfo_sweeps_le`). Under item 5's conditions the sweep carries unfoldings to unfoldings, so it is a step on the cone's region that never raises the unfolding's shared information (`cone_sweep_le`). It is not the records' half-cell step.
3. **T5 holds, with one correction to the brief.** Out and back is the relative-entropy projection onto products: the Pythagorean identity is exact (`pythagoras`). The brief's corollary "relEnt p q* ≤ relEnt p r for every positive product r" is **false as written**: doubling the product always looks nearer in the plain measure (`plain_not_min`). It is true at a fixed total (`proj_le_same_total`), and true for every positive product once the measure carries the totals' correction (`projG_le`). The dual reading also holds: among all positive patterns with the same two readings, out and back is the one nearest to any fixed product, and so the one with the largest entropy (`iproj_le`, `maxent_outBack`).
4. **What is classical and what is the bridge.** (a), (c), the Pythagorean identity and data processing for mutual information are classical mathematics (Gibbs's inequality; the log-sum and data-processing inequalities; Csiszár's information geometry of log-linear families). Prior-art citation is skyfire's job; nothing here is put forward as new mathematics. The value is the bridge: the identity holds for C-074's own map on C-057's staircase (whose two readings are the right sufficient statistics), and the failure of T1 is located exactly in the records' step, through RectangleSplit's second-order defect.

## A picture first

**T1, before and after.** Two cells; every rate one; step size one tenth. Unfold a cone pattern to the 2-by-2 square so that the square holds 1, 2 in the first row and 2, 4 in the second: a row profile (1, 2) times a column profile (1, 2). The two arms are independent; the shared information is zero. On the cone this is the staircase with 1 and 4 on the two surface places and 4 on the place below the surface (the two off-diagonal 2's folded together).

Take one step of the records' law. The square now holds 6/5 and 21/10 in the first row, 21/10 and 18/5 in the second. Its rows add to 33/10 and 57/10, and so do its columns. The independent pattern with those totals would be 121/100, 209/100 / 209/100, 361/100. So the step moved one hundredth off each diagonal cell onto each off-diagonal cell: the two walkers are now a little more often apart than independence allows, and the 2-by-2 determinant is −9/100 instead of zero. The shared information is now about 1.03 × 10⁻⁴ (in nats, times the total 9).

Why: in one step of the records' law every link moves at once, which on the square means "one walker moves, or the other", never both in the same step. RectangleSplit already has this exactly (`flowStep_rect_prod`): the step of a product is the product of the two one-line steps minus τ² times the product of the two rates of change. That missing "both moved" term is the correlation. Move one direction and then the other (the sweep) and the term is gone: a product stays a product, and shared information never rises.

The surviving shape changes: after the step the square's pattern is no longer a product, so its log has a little square in it. It is not a change in any total or reading (both arms' readings follow their own one-line laws exactly, C-072 item 6).

**T5, before and after.** Take any positive pattern e on the staircase, its out and back q*, and any positive product r. The relative entropy from e to r splits exactly into "e to q*" plus "q* to r", like the two legs of a right-angled triangle with q* at the foot of the perpendicular. The surviving shape is not changed by anything in T5; T5 says which product is nearest and that the two readings are what decides it.

## Theorems, by brief item

File: `theory/proofs/lean/Obelisk/HiddenInformation.lean` (892 lines, namespace `Obelisk.HiddenInformation`). Imports `Mathlib`, `Obelisk.OutAndBack`, `Obelisk.TheWall` only.

### (a) Relative entropy and Gibbs

- `relEnt p q := Σ_i p i · log (p i / q i)` on a `Fintype` (Lean's `log 0 = 0`, so a place with `p i = 0` contributes nothing).
- `relEnt_ge_sub`: for nonnegative `p`, `q` with `q` positive wherever `p` is, `relEnt p q ≥ Σ p − Σ q`.
- `relEnt_nonneg`: the same hypotheses and equal totals give `relEnt p q ≥ 0`. `relEnt_nonneg_of_pos`: the brief's form (positive `p`, `q`, equal totals).
- `relEnt_eq_zero_iff`: for positive `p`, `q` with equal totals, `relEnt p q = 0 ↔ p = q`.
- Establishes: Gibbs's inequality and its equality case, with the weakest positivity hypotheses that make Lean's conventions agree with the usual ones. Does not establish anything new; classical.

### (c) Data processing for finite stochastic maps

- `Stochastic M`: entries nonnegative, each row adds to one. `push M p k := Σ_i p i · M i k`.
- `relEnt_push_le`: for stochastic `M` and nonnegative `p`, `q` with `q` positive wherever `p` is, `relEnt (push M p) (push M q) ≤ relEnt p q`.
- Hypotheses: those only. No positivity of the pushes is assumed (the brief allowed assuming it; it was not needed). No equal totals are needed (a stochastic map keeps both totals, and the inequality holds for the plain measure).
- Route: the term-by-term bound `log x ≥ 1 − 1/x` (via `Real.log_le_sub_one_of_pos`), summed, with the `push` totals; not the convexity route.
- Classical (the data-processing inequality for relative entropy). Not new.

### (b) T5 on C-057's staircase (`ConeSwitch.Place n`), with C-074's map

Uses C-074's own definitions: `OutAndBack.prodPat`, `dnR`, `acR`, `outBack`, `fitA`, `fitB`, and its theorems `dnR_outBack`, `acR_outBack`, `outBack_pos`, `log_outBack`, `outBack_prodPat`, `outBack_congr`, `good_of_pos`, `total_eq_sum_dnR`; and LandingKernel's `sum_weight_dn`, `sum_weight_ac`.

- `pythagoras`: for `e` positive at every place and every product `r = prodPat α β` positive at every place, `relEnt e r = relEnt e (outBack e) + relEnt (outBack e) r`. The hypothesis on `r` is only positivity at every place (signs of `α`, `β` free). Proof: the logarithm of a product is a down profile plus an across profile (`log_prodPat`, C-074 item 4's `log_outBack`), and a difference with zero readings is orthogonal to every such sum (`sum_sub_mul_split`).
- `proj_le_same_total`: `relEnt e (outBack e) ≤ relEnt e r` for every positive product `r` with the same total as `e`.
- `plain_not_min`: for `n ≥ 1` there is a positive product (twice out and back) strictly nearer to `e` in the plain measure: `relEnt e (2 q*) = relEnt e q* − (Σ e) log 2`. **This is the correction to the brief's corollary.**
- `relEntG p q := relEnt p q − Σ p + Σ q` (the measure with the totals' correction, nonnegative for every positive pair). `pythagorasG`, `projG_le`: the identity holds for it too, and out and back is nearest among **all** positive products, whatever their total. `relEntG_outBack`: at out and back the two measures agree.
- `iproj_le`: for every positive `e′` with the readings of `e`, `relEnt (outBack e) r ≤ relEnt e′ r` for every positive product `r`. `maxent_outBack`: the case with every factor one, `Σ q* log q* ≤ Σ e′ log e′`: out and back has the largest entropy among positive patterns with its readings.
- `relEnt_outBack_eq_zero_iff`: for positive `e`, `relEnt e (outBack e) = 0` exactly when `e` is a product with positive factors.
- Establishes: out and back is both the maximum-likelihood projection onto products and the maximum-entropy pattern with the given readings, on the staircase, with exact identities. Assumes C-074's setting: the two arms told apart. **Whether arrivals add is Will's open item; nothing here chooses it, and nothing here applies to the case in which they add.**
- Does not establish: anything about which pattern the cone holds or how it replies (C-074 says its map is "not put forward as how the cone replies"); the size of the lost count (that is C-069's kernel count, `LandingKernel.ker_readings`, not reproved here); any meaning for the distance.

### (d) T1 core: shared information under independent maps

Setting: a full rectangle `I × J` of finite index sets (the brief's `Fin n × Fin n` is the case `I = J = Fin n`).

- `sharedInfo P := relEnt P (productPart P)`, with `RectangleSplit.productPart P (i, j) = rowTot P i · colTot P j / grand P`. **Normalisation, stated:** this is the total `grand P` times the classical mutual information (in nats) of `P / grand P`; for total one it is that mutual information (`sharedInfo_of_grand_one`).
- `kron M₁ M₂ (a, b) (i, j) := M₁ a i · M₂ b j`; `push2 M₁ M₂ P (i, j) := Σ_a Σ_b P (a, b) · M₁ a i · M₂ b j` (the brief's form); `push2_eq` identifies it with `push (kron M₁ M₂)`; `stochastic_kron`.
- Bridge lemmas: `rowTot_push_kron`, `colTot_push_kron`, `grand_push_kron` (the pushed readings are the pushed readings) and `productPart_push_kron` (the product part of the push is the push of the product part).
- `sharedInfo_nonneg`: for every nonnegative pattern.
- `sharedInfo_push_le`: for stochastic `M₁`, `M₂` and every nonnegative `P`, `sharedInfo (push2 M₁ M₂ P) ≤ sharedInfo P`.
- `sharedInfo_antitone`: along any sequence `P (t + 1) = push2 M₁ M₂ (P t)` from a nonnegative start, `t ↦ sharedInfo (P t)` is non-increasing. No positivity along the run is needed.
- `sharedInfo_eq_zero_iff`: for a pattern positive at every place, shared information is zero exactly when it is a product. `sharedInfo_prod`: a product with nonzero total has shared information zero.
- Classical (data processing for mutual information under separate channels on each side). The bridge is to the records' readings and `productPart`.

### (e) The fold (C-072 items 5 and 6)

What the pieces are. TheWall's `fold_flowStep` says: unfolding commutes with the step, where the cone side is the half-cell law `halfRate p q` and the square side is `flowStep τ (sqRate p q)`, the records' step on the square with every link moved at once. As a table that square step is one plus τ times (the one-line rates along rows plus the one-line rates along columns): it moves one walker or the other in a step, and it is **not** a pair of separate maps. So (d) does not apply to it. The pieces do not match, and the mismatch is real:

- `records_step_creates`: on any finite square with the same rates `k` along both directions, start from `u ⊗ u` with `u` positive and not at rest (`netFlow k u ≠ 0` somewhere). For every step size `τ ≠ 0` at which the next pattern is positive, its shared information is strictly positive; the start's is zero. Proof: the next pattern is `a ⊗ a − τ² c ⊗ c` (RectangleSplit's `flowStep_rect_prod`) with `a` the one-line step and `c` the rate of change; `a` and `c` are not proportional because `c` adds to zero and `a` does not; a 2-by-2 minor is then `−τ² (a_i c_i′ − a_i′ c_i)² ≠ 0`, so the pattern is not a product, and (d)'s equality case gives a positive value.
- `cone_step_creates`: the same, under item 5's own conditions, for a cone pattern `v` whose unfolding is `u ⊗ u` and one step of `halfRate p q` (with `fold_flowStep`).
- `two_cell_instance`: exact. Two cells, every rate one, `τ = 1/10`: there is a cone pattern positive at every place whose unfolding has shared information zero and, after one half-cell step, positive shared information; and at this `τ` both the one-line step table and the square's step table have every entry nonnegative (so the square's step is a genuine Markov step).
- What carries over: `sharedInfo_tick_le` (RectangleSplit's `tick` with conserving nonnegative tables), `sharedInfo_sweeps_le` (the sequential sweep `sweepJ ∘ sweepI`, with nonnegative step tables; `stepMat_nonneg` gives a sufficient condition), and `cone_sweep_le` (under item 5's conditions the sweep sends every unfolding to an unfolding, `fold_symm`, `tick_symm`, `TheWall.fold_surj_symm`, and never raises its shared information).

**Exactly what is missing for "under item 5's conditions, the shared information of the unfolded cone pattern never increases along steps whose step matrix is stochastic":** the square's step must be a pair of separate stochastic maps, one per arm. The records' all-at-once step is not; a stochastic step matrix on the square is not enough. Two routes would close it, neither in Lean here: (i) continuous time, where the square's flow is the product of the two one-line flows (matrix exponential of a sum of commuting parts), so (d) applies at every time; (ii) replacing the records' step by the sweep on the square, which is `cone_sweep_le` but is a different step on the cone from the records' half-cell step. Either is a choice of law, which is not this module's to make.

Size of the effect (floats, my own check in the scratchpad, not a Lean result): from the two-cell product start, the rise after one step is about τ⁴ (shared information divided by τ⁴ is 1.03, 1.07, 1.10, 1.11 at τ = 1/10, 1/20, 1/40, 1/80). Along a run at τ = 1/10 it is 0, 1.03e-4, 1.50e-4, 1.26e-4, 8.4e-5, ... : it rises for two steps and then decays. A float check with a tolerance above about 1e-6, or a small step, would not see it; that may be why an earlier toy check reported no rise (I did not see that check).

T1's other parts. "Zero exactly on folded products": `sharedInfo_eq_zero_iff` on the square, for positive patterns. "Late decay at four times the one-walker gap": not addressed in Lean.

## What this does not establish

- No meaning for shared information, for the unfolding, for the 45° fold, for A, or for any held item. It is a number computed from a pattern on the square.
- Nothing about the cone's own staircase pattern apart from its unfolding (shared information is defined on the square), and nothing about the case in which arrivals add.
- Nothing in continuous time; no matrix exponential is used.
- Nothing about rates of decay (T1's "four times the gap"), about T2 (where hidden information is created when the fold's conditions are broken), or about T3, T4, T6.
- No law of motion is chosen. The sweep is used only as the records' existing `RectangleSplit.sweepJ ∘ sweepI`.
- No application (Canonicle or other) motivated any definition.

## How to check it

Compile standalone against the main checkout's existing build (writes nothing; no `lake build`, no `lake exe cache get`):

    B=/Users/will/Developer/obelisk/theory/proofs/lean/.lake; LP="$B/build/lib/lean"; for p in Cli LeanSearchClient Qq aesop batteries importGraph mathlib plausible proofwidgets; do LP="$LP:$B/packages/$p/.lake/build/lib/lean"; done; LEAN_PATH="$LP" /Users/will/.elan/toolchains/leanprover--lean4---v4.34.0/bin/lean /Users/will/Developer/obelisk/.claude/worktrees/cone-state-space-af3d66/theory/proofs/lean/Obelisk/HiddenInformation.lean

Expected output: exactly 25 lines, each `'Obelisk.HiddenInformation.<name>' depends on axioms: [propext, Classical.choice, Quot.sound]`, and nothing else.

## Build record

- Host: macOS arm64 (Darwin 25.6.0). Toolchain: `/Users/will/.elan/toolchains/leanprover--lean4---v4.34.0/bin/lean`, `lean --version`: Lean 4.34.0, arm64-apple-darwin24.6.0, commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`. Mathlib at the main checkout's manifest revision `5ed2965256430c3649e86755f9576b54eca72435`; the imported Obelisk modules are the main checkout's built `.olean` files (`OutAndBack`, `TheWall`, `RectangleSplit`, `LandingKernel`, `ConeSwitch`, `DriftDiffusion`, `ConeFolds`); their sources in this worktree are byte-identical to the main checkout's (`cmp`, five checked).
- Worktree commit: `0ae1dbcbc589520bd3d5a9f230727079737021a0` (branch `claude/cone-state-space-af3d66`); the new file is untracked, nothing committed.
- Command: the standalone `lean` command above. Job counts: not applicable (one file, no `lake`). Exit status 0. Wall time about 7 s with the imports cached.
- Warnings: none. Errors: none.
- Axiom report: 25 `#print axioms` lines at the end of the module, one for every main theorem (`relEnt_ge_sub`, `relEnt_nonneg`, `relEnt_nonneg_of_pos`, `relEnt_eq_zero_iff`, `relEnt_push_le`, `pythagoras`, `proj_le_same_total`, `iproj_le`, `maxent_outBack`, `plain_not_min`, `pythagorasG`, `projG_le`, `relEnt_outBack_eq_zero_iff`, `sharedInfo_of_grand_one`, `sharedInfo_nonneg`, `sharedInfo_push_le`, `sharedInfo_antitone`, `sharedInfo_eq_zero_iff`, `sharedInfo_prod`, `sharedInfo_tick_le`, `sharedInfo_sweeps_le`, `records_step_creates`, `cone_step_creates`, `cone_sweep_le`, `two_cell_instance`). All 25 name exactly `propext`, `Classical.choice`, `Quot.sound`. None names `sorryAx`.
- Source scan: no `sorry`, `admit`, `native_decide`, `sorryAx` or `axiom` declaration in the file (`grep -w`).
- SHA-256 of the source: `639d3ce42a1181f9757e98bdede6afe4b32eebbb2aab908db6e6d00eea0baede`. SHA-256 of the compile log (the 25 axiom lines): `9e0abeed24b5c78aa83442cc22f77f2ee829a87b948a067327c364460456662f`.
- Not done, per the brief's file list: `theory/proofs/lean/check/HiddenInformationAxioms.lean` and a step in `theory/proofs/reproduce.sh` were not written (the brief named only this module and this note). Proposed when the lead files them: a check file importing `Obelisk.HiddenInformation` with the same 25 `#print axioms` lines, and in `reproduce.sh` the two lines `lake build Obelisk.HiddenInformation` and `lake env lean check/HiddenInformationAxioms.lean`, in the pattern of the OutAndBack and TheWall steps. `lake build` of the module has not been run.
