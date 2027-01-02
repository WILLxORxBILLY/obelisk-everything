# Results: sums on the surface, products in the bulk: the rectangle (tracker #186)

Agent-written 2026-11-12 by alpha-trion (subagent of the Claude Code session `e13cf057`). Owner: alpha-trion. Reviewer: starscream. Brief: `brief.md` in this folder. Module: `theory/proofs/lean/Obelisk/RectangleSplit.lean` (outside the core build, header "ADDED candidate encoding, adopts nothing"); axiom report: `theory/proofs/lean/check/RectangleSplitAxioms.lean`. Nothing here is adopted; no law of motion is chosen; nothing is read as, or measures, activation; no meaning is proposed for any held item. No definition is motivated by Canonicle or any other application. Nothing was committed and no existing file was edited.

## The picture first

Lay the places out as a full rectangle, rows and columns, and give each place an amount. The surface sees only the row totals and the column totals.

**Before (one step that moves amount along the columns and then along the rows, each rule the same in every column or row, nothing lost).** The row totals move by the row rule alone; the column totals by the column rule alone; neither ever hears how amount is arranged inside. Take any pattern and split it into two layers: the product layer, (row total) × (column total) ÷ (grand total), which is exactly what the surface can see, and the remainder, which has every row and column total zero and is exactly what the surface cannot see. The two layers then move without ever touching: the product layer stays a product, its two factors each moving by its own rule, and the remainder stays invisible. Under the records' convergence conditions along each direction the remainder dies and every pattern ends as a product.

**After (the records' own step, C-046's `flowStep`, which moves every link at the same moment).** The surface still hears nothing from inside: the row totals still move by the row rule alone, and an invisible pattern stays invisible. But the product layer is no longer carried to the product of its two stepped factors: each step it sheds τ² × (rate of change of the row factor) × (rate of change of the column factor) ÷ total into the invisible layer. So under the records' simultaneous step there is a one-way valve, exactly that size and only that: the visible layer feeds the invisible one at second order in the step, and the invisible one never reaches the surface. Moving along one direction and then the other has no valve at all.

**On the cone's region (a triangle, not a rectangle) the picture breaks at once.** With three cells and six places, a pattern the surface cannot see (the one little square) becomes visible after a single step of the same kind, and the down readings do not follow any law of their own.

What the surviving shape is: on the rectangle, the visible part of any pattern is a product shape (no squares in its logarithm), and the shape that survives in the long run is a product. A product written as amounts does have squares (the product of the two factors' steps), which is why a product kept in a ledger of sums looked like something leaking into the unreadable part. That reading is corrected below: under the step of item 1's kind nothing leaks; under the records' simultaneous step a leak of order τ² exists and is given exactly.

## Status per statement

Notation in the Lean: `rowTot u i` (row totals m), `colTot u j` (column totals n), `grand u` (total T), `prod a b` (a ⊗ b), `act A a` (A applied to a), `Conserving A` (each column of A adds to one), `tick A B u` (the tick of item 1), `tickRun`, `actRun` (their runs), `ZeroTotals u` (every row and column total zero), `productPart u = m ⊗ n / T`, `remainder u = u − productPart u`. I and J are any finite index sets.

### 1. A tick that is a step along each direction: TRUE (sharpened)
- `rowTot_tick`: the row totals of M u are A applied to the row totals of u. Hypothesis: B is conserving. No condition on A.
- `colTot_tick`: the column totals of M u are B applied to the column totals. Hypothesis: A is conserving. No condition on B.
- `rowTot_tickRun`, `colTot_tickRun`: the same for t ticks (same hypotheses).
- Sharpening: each reading needs only the other direction's table to be conserving.

### 2. A product stays a product: TRUE
- `tick_prod`: M (a ⊗ b) = (A a) ⊗ (B b). No hypothesis at all (any tables, conserving or not).
- `tickRun_prod`: for t ticks.

### 3. The remainder stays a remainder: TRUE
- `tick_zeroTotals`, `tickRun_zeroTotals`. Hypotheses: A and B both conserving; u has every row and column total zero.

### 4. The split and its uniqueness: TRUE, with the condition T ≠ 0 shown necessary for uniqueness
- `split_eq`: u = productPart u + remainder u (an identity).
- `remainder_zeroTotals`: for T ≠ 0 the remainder has every row and column total zero. Hypothesis: T ≠ 0.
- `grand_remainder`: the remainder always has total zero (for T = 0 the product part is zero by Lean's division convention and the remainder is u itself).
- `tickRun_split`: u_t = (Aᵗ m) ⊗ (Bᵗ n) / T + Mᵗ r. **No hypothesis** (any tables; for T = 0 it reads u_t = 0 + Mᵗ u). That Aᵗ m and Bᵗ n are the readings of u_t, and that Mᵗ r keeps zero readings, need the conservation of items 1 and 3.
- `split_unique`: if u = a ⊗ b + s with s having every row and column total zero, and T ≠ 0, then a ⊗ b = m ⊗ n / T and s = r. Hypotheses: T ≠ 0; s has zero row and column totals.
- `productPart_prod`: a product with nonzero total is its own product part (its remainder is zero). Hypothesis: total nonzero.
- `split_not_unique_total_zero` (the condition is needed): on a two-by-two rectangle (1, −1) ⊗ (1, −1) is not zero but has every row and column total zero, so the zero pattern is "a product plus a zero-totals pattern" in two different ways.

### 5. A product's unit-square difference: TRUE
- `sqDiff_prod`: for any four corners (i, j), (i′, j), (i, j′), (i′, j′), (a ⊗ b)(i′, j′) − (a ⊗ b)(i′, j) − (a ⊗ b)(i, j′) + (a ⊗ b)(i, j) = (a(i′) − a(i))·(b(j′) − b(j)). No hypothesis. Stated for any pair of indices, so it covers the unit squares of a line of cells (neighbouring indices) as a special case.
- `sqDiff_log_prod`: a product of positive factors has no squares in its logarithm. Hypotheses: every a(i) > 0, every b(j) > 0. (The converse on the staircase is C-055 item 24, `slice_minors_iff_log_split`; not re-proved here.)
- `sqDiff_prod_eq_zero_iff`: a product has all its squares zero exactly when one factor is level (constant). No hypothesis. Read with "any four corners"; on a line of cells "all neighbouring squares zero" gives the same, since a profile with all neighbouring steps zero is level, but that step is not formalised.
- `sqDiff_productPart`: the product part's squares are (step in the row totals) × (step in the column totals) ÷ T. This is the identity behind part G's "raw squares equal step × step ÷ total".

### 6. The records' own stepping law: TRUE as stated, the identity exact
Encoding (`rectRate kI kJ`): between two places in the same column the rate is kI of the two row indices; between two places in the same row it is kJ of the two column indices; otherwise zero. The step is exactly `DriftDiffusion.flowStep τ (rectRate kI kJ)`, all links at once.
- `netFlow_rect`: the gain at a place is the gain along its column plus the gain along its row. No hypothesis.
- (a) `rowTot_flowStep_rect`, `colTot_flowStep_rect`: the row totals take `flowStep τ kI`, the column totals `flowStep τ kJ`. **No hypothesis** on the rates (sign, symmetry, balance) or on τ: the conservation is built into `netFlow`.
- (b) `flowStep_rect_zeroTotals`: a pattern with zero readings keeps zero readings. No hypothesis.
- (c) `flowStep_rect_prod`: flowStep(a ⊗ b) = (flowStep_I a) ⊗ (flowStep_J b) − τ² · (netFlow_I a) ⊗ (netFlow_J b). Exact; no hypothesis. So the step of a product equals the product of the stepped factors only when τ = 0 or one of the two rates of change is zero everywhere. (Whether the result can still be some other product in special cases is not examined; in general it is a sum of two products.)
- `flowStep_rect_eq_sweeps`: for **every** pattern, the simultaneous step equals the sweep along I followed by the sweep along J minus τ² times the mixed rate (`mixed`: the rate along J of the rate along I). No hypothesis.
- `sweeps_eq_tick`: the sweep along I followed by the sweep along J is exactly the tick of item 1 with the two tables of the records' step (`stepMat τ k`), and `stepMat_conserving`: those tables are conserving for any rates and any τ. `sweeps_comm`: the two sweeps commute. No hypotheses.
- `remainder_flowStep_rect` (the one-way valve, exactly): writing r′ for the remainder after one simultaneous step, r′ = flowStep(r) − (τ²/T) · (netFlow_I m) ⊗ (netFlow_J n). No hypothesis beyond what Lean's division gives (for T = 0 the product terms are zero). With (a) and (b): the readings never hear the remainder, and the product part feeds the remainder at second order in the step, with exactly this term.

### 7. The remainder dies: TRUE, and stronger
Under the tick of item 1's kind made from the records' step tables (the sweep along I then along J).
- `tickRun_stepMat`: t ticks are t sweeps along I followed by t sweeps along J.
- `tickRun_tendsto`: hypotheses (the hypotheses of `BalancedOrDriven.flowRun_tendsto_any`, for each direction separately): τ > 0; every rate non-negative; every place of the line reachable from every other along links of positive rate (`Connected`); a step small enough that τ × (total rate out of a place) < 1 at every place; both index sets non-empty. Conclusion: there are profiles cI, cJ, each settled for its own rates, each of total one and positive everywhere, such that every run tends, place by place, to T · cI(i) · cJ(j). Every run ends as a product.
- `tickRun_remainder_tendsto`: under the same hypotheses the remainder's run tends to zero at every place. Only the remainder's total being zero is used, so every pattern of total zero dies.
- No pairwise balance is needed. Under the balanced hypotheses of `flowRun_tendsto` the limits are cI = π_I / Σπ_I and cJ = π_J / Σπ_J (limits are unique); this identification is not restated in Lean.
- Not done: the same statement for the records' simultaneous step on the rectangle (the product part does not stay a product there, item 6(c)).

### 8. What fails on the cone's region: TRUE (a pattern with zero readings that does not keep them)
Encoding: `coneRate kD kA` is the rectangle's rate restricted to C-057's places (`ConeSwitch.Place n`: pairs (down cell, across cell) with across ≤ down), with LandingKernel's readings `dnL`, `acL` and unit square `sq`. The small case `triStep τ`: three cells, six places; links only between places with the same across cell and neighbouring down cells, rate one each way (`nb3`); no links that change the across cell. It is the records' `flowStep`, so it keeps the total (`triStep_total`). Since only one direction has links, the simultaneous step and the sweeps coincide: the case is a failure of both.
- `tri_sq_readings`: the one unit square of the triangle (corners (1,1) +1, (2,1) −1, (2,0) +1, (1,0) −1 as (down, across)) has every down and across reading zero.
- `tri_step_dn0`: after one step its down reading at the first cell is −τ. Any τ.
- `tri_no_dn_law`: for any τ ≠ 0 there is no function F with Dn(step e) = F(Dn e) for every pattern e: the down readings obey no law of their own. (The zero pattern and the unit square have the same readings but different readings after one step.)
- Not done: a product that stops being a product (the brief asked for one case or the other; this is the second). Where on the region the failure starts (the hand-off's "at the surface row first") is not examined here.

### 9. Anything false above
Nothing in the brief is false. Two precisions, both stated above: uniqueness of the split needs T ≠ 0 (counterexample `split_not_unique_total_zero`); and item 6's identity holds for every pattern, not only products (`flowStep_rect_eq_sweeps`).

## Corrections and notes for the records

1. **Which step part G checked.** `log_check.py` part G's `tick` is "across-links, then down-links": the sequential sweep, which is a tick of item 1's kind (`sweeps_eq_tick`). Its "a product stays a product" (4.4e-16) is therefore the sequential statement. For C-046's own step (`flowStep`, all links at once) it is false at order τ² (`flowStep_rect_prod`). Any note that reads part G as about C-046's step as written should say this.
2. **The valve, exactly.** The first reading ("the readable part feeds the unreadable part, never the reverse") is exact for the records' simultaneous step, with the leak given by `remainder_flowStep_rect`; it is absent for the sequential tick. The later correction ("a product seen in a ledger of sums") is the separate fact `sqDiff_productPart`: squares in amounts are not a leak. Remark, not proved: over a fixed span of time cut into steps of size τ the leak per step is of order τ², so the total leak goes to zero with τ; whether the continuous-time law has a valve is not settled here.
3. **Item 7 is stronger than asked.** Every pattern of total zero dies, not only the remainder, and every run tends to a product. No balance is needed.
4. **The rates are a choice of encoding.** "Rates along rows depend only on the two row indices" is encoded as `rectRate`; nothing says the theory's law has this form. Sign and balance conditions are needed only in item 7.

## What this does not establish
- Nothing about the continuous-time law, about any law with rates that depend on both coordinates, or about any other region than the full rectangle (items 1 to 7) and the three-cell triangle (item 8).
- No statement on the triangle for larger n, for links that change the across cell, or for products.
- No identification of anything here with activation, with Will's readings of the field, or with any held item.

## Build receipt
- Toolchain: Lean 4.34.0 (commit 293d5d0c), Lake 5.0.0-src+293d5d0, Mathlib pinned at `v4.34.0` (lake-manifest rev 5ed2965256430c3649e86755f9576b54eca72435). Machine: arm64-apple-darwin.
- Checkout: `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD `1ac23738` at build time; the module and the axiom report are uncommitted.
- Command: `cd theory/proofs/lean && lake build Obelisk.RectangleSplit` (2026-11-12 18:24 UTC): `Build completed successfully (8987 jobs)`, exit 0; only `Obelisk.RectangleSplit` was compiled (4.2 s), every other job replayed. No warning from `Obelisk/RectangleSplit.lean`; the log carries replayed warnings of existing modules only. No cache download was run; `OBELISK_FETCH_CACHE` was not set. Log: `build.log`.
- Axiom report: `lake env lean check/RectangleSplitAxioms.lean`, exit 0: 169 declarations named (every constant the module adds, from an environment scan of the built module, proof auxiliaries and equation lemmas included; 3 private match auxiliaries of `tickRun` cannot be named and are listed in the file's header, as `check/DriftDiffusionAxioms.lean` does); 129 depend on `[propext, Classical.choice, Quot.sound]`, 6 on `[propext, Quot.sound]`, 33 on `[propext]`, 1 on none; none on `sorryAx` or any other axiom. Log: `axioms.log`.
- The module contains no `sorry`, `admit`, `native_decide` or `axiom` declaration, declares no instance, and no comment or docstring line begins with the word `import`.
- Declaration count: 91 source declarations (28 definitions, 63 theorems); 172 constants in the environment (169 named plus 3 private).
- Hashes (SHA-256): `build.log` 426dc2b9bc15715e57d8d6fe46df08d6abfb1ce3bf9adc7cf38d4323ae5f8d43; `axioms.log` efe8107b92708a3d9debf95f00fa6087ebcd015c9b444bb0e28fa6ce25b7a0aa; `Obelisk/RectangleSplit.lean` b88b0756f37047fc256470aba9515aadb76ca10777c3d19820b67531c8e60575; `check/RectangleSplitAxioms.lean` 6bef6e9610e2eafefd13f5853e474e4f2a38b04451e96f7b04e592925e15ff26.

## How to check
1. `cd theory/proofs/lean && lake build Obelisk.RectangleSplit` (expect success, no warning from the module).
2. `lake env lean check/RectangleSplitAxioms.lean` (expect only `propext`, `Classical.choice`, `Quot.sound` or none, on every line).
3. `grep -nE "sorry|admit|native_decide|^axiom" Obelisk/RectangleSplit.lean` (expect nothing).

## Integration left to the lead (existing files, not edited here)
The proof-structure check (`python3 .github/scripts/check_proofs.py`, run read-only) reports 6 errors, all for these two new files and all of the expected integration kind: the files are not in the preserved manifest or the inventory, `Obelisk.lean` does not import the module (as for the other out-of-root modules), and `Obelisk/RectangleSplit.lean` is not in `AXIOM_REPORT_MODULES`. Proposed step for `theory/proofs/reproduce.sh`, in the form of the LandingKernel step:

```
echo "project-build: compiling out-of-root module RectangleSplit (tracker #186)"
lake build Obelisk.RectangleSplit
echo "axiom-report: check/RectangleSplitAxioms.lean"
lake env lean check/RectangleSplitAxioms.lean
```

At the time of this run `git status` also showed `.github/scripts/check_proofs.py`, `theory/proofs/claim-map.json` and `theory/proofs/reproduce.sh` modified in the working tree; those changes are not this run's.

STATUS: done, not run: the proof-structure integration (manifest, inventory, AXIOM_REPORT_MODULES, reproduce.sh step), which needs edits to existing files
