# Results: the cone with its stores in continuous time (tracker #180)

Agent-written 2026-11-12 by alpha-trion (subagent of the Claude Code session `e13cf057`). Owner alpha-trion, reviewer starscream. Nothing here is adopted; no law, no way of counting and no scale is chosen. The relaxation law, the store law, the answer law, the two counts and the scale are encoding choices, not laws of the theory. Nothing is read as, or measures, activation; no meaning is proposed for any held item, for the 45° angle or for A. No definition is motivated by Canonicle or any other application. Not yet independently reviewed.

## The picture first

Take the flat-slice cone with an even split, a store beneath every cell, every place relaxing at the same rate, gain above the fold. Before: the cone had three level resting states (silence, a middle level state, an upper level state that is the loudest resting state of the whole cone), and level runs in discrete steps; where a start that is not level goes was open (C-058), and round the axis there was nothing about time at all (C-061).

After (proved here): from every start in the box there is exactly one solution for all time, in the flat slice at any split and round the axis under both counts, with or without the cut-off near A. A level start stays level for ever and is, coordinate for coordinate, the memory example's run with the sending doubled: so it ends at silence, the middle level state or the upper level state, and the memory example's divide (open fates, a path from silent to lit meets the middle) holds among level starts. A start that is not level is squeezed: if it lies, at every place and every patch, at or above a level start that ends at the upper level state, it is caught between that level run and the run from the top of the box, which both go to the upper level state, so it ends there; at or below a level start that ends silent, it ends silent. In particular every start strictly above the middle level state everywhere ends lit and level, and every start strictly below it everywhere ends silent. Below the fold every start ends silent, whatever the place rates. The shape that survives changes: the box is now split, around the middle level state, into a region that ends at the upper level state, a region that ends silent, and the starts that are above in some places and below in others, which are still undecided (only: every state they keep returning near lies between silence and the upper level state).

Round the axis: below C-061's conditions (density count, total count, cut-off) every start ends silent. Above `lit_dens`'s condition the run from the top falls to a resting state that is not silence, and the column pattern (sending only from the places casting across onto the band nearest A) is a floor that no solution starting above it ever goes below, **provided its stores start at their resting level**; with empty stores it is not a floor (a correction to the brief). Away from an even split, a solution that stays level for all time sends nothing.

## How to check

```bash
cd theory/proofs/lean
lake build Obelisk.ConeFlow
lake env lean check/ConeFlowAxioms.lean
```

Module `theory/proofs/lean/Obelisk/ConeFlow.lean` (outside the core build, header "ADDED candidate encoding, adopts nothing", imports `Obelisk.MemoryDivide`, `Obelisk.ConeWithStores`, `Obelisk.StoresRoundTheAxis`, changes none). Axiom report `theory/proofs/lean/check/ConeFlowAxioms.lean`, in the form of `check/MemoryDivideAxioms.lean`. The step for `theory/proofs/reproduce.sh` is **not added** (the brief forbids editing existing files); the candidate lines, in the file's own form, are:

```bash
echo "project-build: compiling out-of-root module ConeFlow (tracker #180)"
lake build Obelisk.ConeFlow
echo "axiom-report: check/ConeFlowAxioms.lean"
lake env lean check/ConeFlowAxioms.lean
```

## Standing hypotheses, in plain words

- **The flat-slice cone** `coneSys n p sc (famPatch κ λ) (answer γ)` (C-058): `n` surface cells, C-057's lattice places, place `z` reaching cell `k` with weight `sc · area(z) · coneK p z k`, cell `k` returning to place `z` with weight `coneK p z k / (sc n)`; every patch C-045's family store (uptake `κ > 0`, loss `λ > 0`, share equal to the store clamped to `[0, 1]`); every place answers `γ b/(1 + b)`; no drive.
- **The cone round the axis** `axisSys n p sc ω χ (famPatch κ λ) (answer γ)` (C-061): places weighted by volume, bands by area; `ω` the count (`dens` = per unit area, `total` = all that arrives), `χ` the bands sent back (`keep` all, `cutχ δ` none within `δ` of A).
- **The box**: every sending between `0` and `γ`, every store between `0` and C-052's top store `k A(γ)/λ`. **Rates** `c` of the places (C-060's relaxation law); the stores have no rate of their own.
- **Above the fold**, flat slice, even split: `γ ≥ 2` and `4λ/κ' < (γ/2 − 1)²`, with `κ' = kEff = sc · n · κ`. **Below the fold**: `γ ≤ 2`, or `γ ≥ 2` and `(γ/2 − 1)² < 4λ/κ'`.
- "A start **ends at** `q`" (`EndsAt`, C-065's tool): some solution from it converges to `q`; in the box there is only one solution (C-063), so this is the start's fate.

## Statement by statement

**0. Tools in a general system (mathematics of C-060 and C-063 only). TRUE.**
- `endsAt_greatest_upper`: under C-052's `Hyp`, C-060's `FlowLip`, rates `> 0`, continuous answers, starts `a ≤ b` both in the box: if `a` ends at the loudest resting state (with stores at rest), so does `b`. `endsAt_least_lower`: the same downward for the quietest. `endsAt_of_unique`: if the quietest and loudest coincide, every start in the box ends there. `flow_from_silence`: if C-052's map sends no sending to no sending (and rates are non-zero), the solution from silence is silence at every time. `restState_ne_zero`.

**1. The cone meets the hypotheses. TRUE.**
- `coneFlowLip`: for **any** split and scale, `κ, λ > 0`, `γ ≥ 0`, place rates `≥ 0`: C-060's slope bounds hold with answer slope `γ` and share slope `1` (from `answer_lip`, `clamp01_lip'`).
- `cone_flow_existsUnique`: hypotheses `sc > 0`, `0 ≤ p ≤ 1`, `κ, λ, γ > 0`, place rates `≥ 0`, start in the box. Conclusion: a solution exists for all time and every solution from that start agrees with it at every `t ≥ 0`. (`n ≥ 1` is not needed.)
- `axisFlowLip`, `axis_flow_existsUnique`: the same round the axis, for every positive count `ω` (so `dens` and `total`) and every non-negative band weight `χ` (so `keep` and `cutχ δ`, `cutχ_nonneg`), with `0 ≤ p ≤ 1`, `sc > 0`, `κ, λ, γ > 0`.

**2. Level starts stay level and are the memory example's runs. TRUE.**
- The exact correspondence (all hypotheses: `n ≥ 1`, `sc, κ, λ, γ > 0`, even split, every place the same rate `c0 ≥ 0`). A level state of the cone (every place sending `u`, every store `σ`) is `lift (u/2, σ)` (C-058's `level_eq_lift`): **the cone's level sending is twice the family's sending**, the store is the same. The family has uptake `κ' = sc n κ`, the same loss `λ`, **half the gain** `γ/2`, and the same rate `c0`. The cone's box at a level state is exactly the family's box (sending at most `γ/2`; the same top store, `topStore_eq`): `inBox_lift` and C-058's `inBox_fam`.
- `field_lift`: the cone's rates at `lift w` are the lift of the family's rates at `w`. `isFlow_lift`: the lift of a family solution is a cone solution. `level_flow_eq`: every cone solution from a level start in the box is the lift of the family's solution from the corresponding start (uniqueness). `endsAt_lift_iff`: a level start ends at `lift q` in the cone exactly when the family start ends at `q` (tool: `unlift`, `unlift_lift`, `continuous_unlift`; `lift_zero`).
- `lift_restState`: the level state sending `2v` with stores at rest is the lift of the family's `(v, plainRest κ' v λ)`. `restState_greatest_eq`: above the fold the cone's loudest resting state (C-058's `cone_greatest_above`), with stores at rest, is `lift zUp`, sending `2 e_up` and store `plainRest κ' e_up λ`. `restState_least_eq`: the quietest is silence, at any split.
- `cone_level_fate` (C-065 item 1 carried over): above the fold, rate `c0 > 0`: every level start in the box ends at silence, at the middle level state `lift zMid` (sending `2 e_mid`, store `plainRest κ' e_mid λ`) or at the upper level state `lift zUp`.
- C-065 items 2 to 4 among level starts: item 2 is the special case of statement 3 below; item 3: `cone_level_lit_open`, `cone_level_silent_open` (around a level start that ends lit, or silent, there is `ε > 0` such that every level start whose family coordinates are within `ε` ends the same way); item 4: `cone_level_path_meets_mid` (a continuous path of level starts in the box, on `[0, 1]`, from one that ends silent to one that ends at the upper level state, has a level start strictly inside that ends at the middle level state).
- Arithmetic check against the brief's numbers: at scale `1/n`, uptake `1`, loss `1/4`, gain `6`, the family has `κ' = 1`, gain `3`, `e = 1 ± √3/2`; so the middle level state sends `2 e_mid = 0.268` and holds `e_mid/(e_mid + 1/4) = 0.349`, the upper sends `3.732` and holds `0.882`, as the brief's float check found.

**3. Starts that are not level. TRUE (as stated, with equal positive rates).**
- `cone_above_lit`: hypotheses `n ≥ 1`, `sc, κ, λ > 0`, even split, above the fold, every place the same rate `c0 > 0`, the start `Z0` in the cone's box, a family start `w0` in the family's box with `lift w0 ≤ Z0` at every place and every patch, and `w0` ending at the family's upper state (equivalently, by `endsAt_lift_iff`, the level start `lift w0` ends at the upper level state). Conclusion: `Z0` ends at the upper level state.
- `cone_below_silent`: hypotheses as above but only `γ > 0` (no fold condition), `Z0 ≤ lift w0` and `w0` ending silent. Conclusion: `Z0` ends silent.
- `cone_upper_quarter_flow`: above the fold, equal rates `c0 > 0`: every start in the box **strictly above the middle level state at every place and every patch** ends at the upper level state (proof: the level start made of the smallest sending, halved, and the smallest store lies below it and strictly above the family's middle state in both coordinates, so C-063's `fam_flow_upper_quarter'` applies). `cone_lower_quarter_flow`: every start strictly below the middle level state everywhere ends silent.

**4. Below the fold everything ends silent. TRUE, and equal rates are not needed.**
- `cone_below_fold_tendsto`: hypotheses `n ≥ 1`, `sc, κ, λ, γ > 0`, even split, **any positive place rates** (not necessarily equal), and the exact condition `γ ≤ 2` or (`γ ≥ 2` and `(γ/2 − 1)² < 4λ/(sc n κ)`). Conclusion: every solution from the box converges to silence (stores too). `cone_below_fold_endsAt`: every start in the box ends silent. (Silence is the only resting state, C-058's `cone_only_silence_below`, so C-063's `flow_tendsto_of_unique'` applies.)

**5. At the fold and the remaining starts. PARTLY: what is proved and what is not.**
- Proved, above the fold, any positive rates: `cone_top_endsAt` (the run from the top of the box ends at the upper level state); `cone_limit_between` (along any times going to infinity along which a solution from the box converges, the limit lies between silence and the upper level state, at every place and store).
- **Not proved**: that a start which is above the middle level state at some places or patches and below it at others converges at all, or where it goes. The brief's numerics found all such starts tried ending at the upper level state; that is not claimed. Not proved either: anything about starts above a level start that ends at the middle level state, or below one that ends lit.
- **Not done**: at the fold itself (`(γ/2 − 1)² = 4λ/κ'`, where C-058's `level_fixed_at` gives one extra level resting state); and statement 3 with unequal place rates (the lift needs every place at the same rate).

**6. Round the axis. TRUE, with one correction.**
- `axis_endsAt_silent_of_only`: for any positive count and non-negative band weight, `0 ≤ p ≤ 1`, `sc, κ, λ, γ > 0`, any positive place rates: if silence is the only resting sending pattern, every start in the box ends silent.
- `axis_no_lit_dens_endsAt`: every band kept, any count `ω > 0` with `ω · area ≤ 1` (the density count `dens` and the total count `total` both qualify, by C-061's `dens_area`, `total_area`), `n ≥ 1`, under `no_lit_dens`'s condition `γ (p + (1 − p)(n − 1/(2n))) < 1 + 2√(λ/(κ sc))`: every start ends silent. `axis_no_lit_total_endsAt`: total count, every band kept, `n ≥ 1`, under `γ² (1 + p) κ sc < 8λ`: every start ends silent. `axis_no_lit_cut_endsAt`: bands within `δ > 0` of A left out, any count with `ω · area ≤ 1`, under `γ (p + (1 − p)/(2δ)) < 1 + 2√(λ/(κ sc))`: every start ends silent. Rates: any positive, not necessarily equal.
- `axis_lit_dens_top`: density count, every band kept, `n ≥ 1`, `0 ≤ p < 1`, `sc, κ, λ, γ > 0`, any positive rates, under `lit_dens`'s condition `1 + 2√((1 − p)λ/(κ sc)) ≤ γ (1 − p)² (n − 1/(2n))`: the solution from the top of the box never rises, converges to the loudest resting state (with stores at rest), which is not silence and lies at or above the column pattern with its stores at rest.
- `axis_lit_dens_floor` (**corrected statement**): same hypotheses, rates `≥ 0`: every solution starting in the box at or above the state that sends `x = (γA − 1)/(2A)`, `A = (1 − p)² (n − 1/(2n))`, from every place casting across onto the band nearest A, nothing elsewhere, **with every store at its resting level for that sending** (`restState (colPat x)`), stays at or above that state for ever, and so does not converge to silence. Tool: `lit_dens_conds` (the two conditions of C-061's `colPat_le`, from `lit_dens`'s condition).
- **Correction** (`axis_colPat_empty_falls`): read as "at or above the column pattern in the sendings", the brief's statement is false. For any count, band weight, split and scale: a solution starting at the column pattern with every store empty, rate of the corner place `(0, 0)` positive, has the corner place sending less than `x` at some positive time (at the start nothing is sent back, so its rate is `−c x`). The column pattern is a floor only with its stores at rest.

**7. Uneven split, flat slice. TRUE.**
- Carries over: existence and uniqueness for all time at every split (`cone_flow_existsUnique`, statement 1); `cone_flow_from_top`: for `0 ≤ p ≤ 1`, any positive rates, the run from the top never rises and converges to the loudest resting state (stores at rest); `cone_flow_from_silence`: the run from silence is silence at every time; `restState_least_eq`: the quietest resting state is silence.
- Does not carry over: `uneven_level_flow_silent`: hypotheses `n ≥ 2`, `0 < p < 1`, `p ≠ 1/2`, `sc, κ, λ, γ > 0`, every place the same rate `c0 > 0`, start in the box, and the solution level at every time `t ≥ 0` (every place sending the same, every store the same). Conclusion: every place sends `0` at every time. (The stores may be non-zero and drain.) Proof: the corner places `(0, 0)` and `(1, 1)` receive `r(σ) u D₀` and `r(σ) u D₁`, the stores of cells `0` and `1` fill at `κ(1 − r(σ)) sc n u Dₖ − λσ`, and `D₁ − D₀ = (2p − 1)/n ≠ 0`; equal coordinates have equal rates, so `r(σ)u = 0` and `(1 − r(σ))u = 0`. Tool: `retState_level` (what returns to a place at a level state, any split). With C-058's `uneven_not_level`: away from an even split there is no level resting state but silence and no level run that sends anything.

**8. Anything false in the brief.** Statement 6's floor, as above: with empty stores the column pattern is not a floor (`axis_colPat_empty_falls`); the corrected statement needs the stores at rest. Nothing else found false. Two hypotheses the brief left implicit: statement 1 needs `γ > 0` (the box's bound on sendings is `γ`); statement 3 is for equal positive rates, while statement 4 holds for any positive rates.

## What this does not establish

- Where starts that are above the middle level state in some coordinates and below in others go (statement 5); convergence of every solution of the cone (C-065's convergence is for one place and one patch).
- Anything at the fold, or for statement 3 with unequal rates.
- C-065 item 5 (the divide one point thick) for the cone, even for constants whose family is C-049's worked example; C-065's `path_pieces` for level starts (it follows from statement 3, not written).
- Round the axis: the floor and the top-run statements for the total count (`lit_total`) are not written; whether the loudest resting state round the axis is reached from starts other than those above the column pattern; where it sits.
- Discrete steps: nothing new about C-056's runs.
- A candidate next step, **not proved**: a resting state of the flat cone (even split, above the fold) whose every sending exceeds the middle level sending is the upper level state, and one whose every sending is below it is silence (the level map raises a level sending strictly between the two non-silent levels and lowers one below the middle). That would extend statement 3's strict quarters to unequal rates and narrow C-058's open question about resting states that are not level to those that straddle the middle level sending.

## Build receipt

- Toolchain `leanprover/lean4:v4.34.0`, pinned Mathlib (`v4.34.0` in `lakefile.toml`); cache used as already present, nothing downloaded, `OBELISK_FETCH_CACHE` not set.
- Checkout `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD `f1259bdc` at receipt (brief commit `71dd2a17`; the one commit between them changes records and conjecture text only, no Lean). The module and the axiom report are **uncommitted**.
- Commands: `cd theory/proofs/lean && lake build Obelisk.ConeFlow` → `✔ [8965/8965] Built Obelisk.ConeFlow`, `Build completed successfully (8965 jobs)`; only this module compiled, all others replayed. 54 warnings in `build.log`, all replayed from existing modules (`BalancedOrDriven`, `Cells`, `CircleSegment`, `Interior`); **none from `ConeFlow.lean`**. Then `lake env lean check/ConeFlowAxioms.lean`, exit 0.
- Axiom report (`axioms.log`, 64 lines, one per declaration): 64 declarations by environment scan of the module (46 written by hand, 18 proof auxiliaries); 48 depend on `[propext, Classical.choice, Quot.sound]`, 14 on `[propext]`, 2 on `[propext, Quot.sound]`; none on anything else. No `sorry`, `admit`, `sorryAx` or `axiom` in the module.
- SHA-256: `build.log` `0b9712df05c9386862cb17061bf882e2920a04714e9de2c5a8420cb32c407fc7`; `axioms.log` `edd06e226d7b5b19a010203be6463a72d3d4a910ceec192babead2c18e9c7555`; `ConeFlow.lean` `ed49607ee0fe7d87b2229f059cf0711dafa8cc3e0479476f309673d64351b351`; `check/ConeFlowAxioms.lean` `8d186508f7b2004db762fe006ee34ef1aeb05b4a39cbb0ac2140f37a66831902`.
- No new numerics were run; the brief's `numerics/before_brief.py` is unchanged.

STATUS: done, not run: reproduce.sh step not added (brief forbids editing existing files; lines proposed above)
