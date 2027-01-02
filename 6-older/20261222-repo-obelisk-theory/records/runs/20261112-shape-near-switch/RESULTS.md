# Results: the lit state takes the leading pattern's shape as the switch is approached (tracker #177)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`). Brief: `brief.md` in this folder. Reviewer named in the brief: starscream. Nothing here is adopted. Nothing is read as, or measures, activation. No meaning is proposed for A, for the 45° angle or for any held item. No way of counting is chosen for the theory: every result is stated for each count (flat slice by place area, round the axis by place volume and ring area). No carrier, approval, claim record or existing Lean file was edited; nothing was committed.

Deliverables: `theory/proofs/lean/Obelisk/ShapeNearSwitch.lean` (1403 lines, outside the core build, header "ADDED candidate encoding, adopts nothing"), `theory/proofs/lean/check/ShapeNearSwitchAxioms.lean`, and in this folder `build.log`, `axioms.log`, `numerics/gap_and_rate.py` with `numerics/gap_and_rate.log`.

## The picture first

Before this run, C-062 item 5 said: just past the switch the lit state lies between two multiples of the leading pattern, say between 1 and 5 times it at every place. That is a statement about size. It allows the lit state to be tilted inside that band, for instance twice as strong at the rim as the leading pattern's proportions say. So "the lit state has the leading pattern's shape" was not proved.

After this run: write the lit state as a part along the leading pattern plus a remainder that is orthogonal to it (weighted by the places' own areas or volumes). The remainder is small in proportion to the distance past the switch. At 1 per cent past the switch the remainder is at most a fixed multiple of 1 per cent of the whole; at 0.1 per cent it is at most a tenth of that. So as the switch is approached the surviving shape is the leading pattern's shape, and it is reached at a rate set by the distance past the switch. Two things set the multiple. One is how evenly the leading pattern spreads over the places. The other is how far the next pattern's return falls below the leading one's (the gap). Round the axis the same holds for what the lit state sends to the surface. The share of it lying off the band nearest A tends to the leading surface pattern's share, which C-059 showed is small on fine lattices.

Why it holds, in one paragraph. Very faint, the response answers almost in proportion: the state is almost one the round trip returns unchanged. The leading pattern is the only positive such state. Every other pattern comes back at most `λ₂` times as strongly, with `λ₂` strictly below the leading value `λ`. The response's bend is what stops the state growing. It also distorts the state's shape, and the distortion at each place is a fraction of the state there, the fraction being how far `g(y)/y` has fallen from its slope at zero. Near the switch the state sits where that fall is in proportion to the distance past the switch. This holds both for a response that bends at first order and for one flat to second order. The part of the distortion that is not along the leading pattern is then amplified by at most `1/(1 − γλ₂)`.

The numbers (float checks of the encoding only, `numerics/gap_and_rate.log`, answer `γb/(1 + b)`, share one). The weighted remainder over the whole, divided by the distance past the switch, settles near 1.38 in a flat slice at split 0.7 with 12 cells, and near 0.16 round the axis at an even split with 10 bands. The brief's place-by-place spread settles near 3.9 and 2.8. All of these are bounded as the switch is approached, as proved.

## Statement by statement

Notation: `T` the round trip, `a` the place weights (place area `coneA` in the flat slice, place volume `volP` round the axis), `⟨u, w⟩_a = Σ_x a_x u_x w_x` (`wip`), `T v = λ v` with `v` positive, `ε = γλ − 1` the distance past the switch, `coef = ⟨e, v⟩_a/⟨v, v⟩_a`, `perp = e − coef·v` (`perp_orth`: orthogonal to `v`; `pyth`: `‖e‖² = coef²‖v‖² + ‖perp‖²`).

### 1. A gap: **true** (one hypothesis made explicit: `λ > 0`)

`gap_exists`. Hypotheses: finitely many places; `T x y ≥ 0`; `T` connected (`SurfaceLoop.Irreducible`); weights `a_x > 0` with `T x y · a_x = T y x · a_y`; `v_x > 0` at every place with `T v = λ v`; `λ > 0`. Conclusion: there is `λ₂ < λ` with `⟨u, T u⟩_a ≤ λ₂ ⟨u, u⟩_a` for every `u` with `⟨u, v⟩_a = 0`. The proof deflates the leading pattern, takes the top of the deflated form (`RoundTheAxis.exists_top`), and shows that top cannot reach `λ`. If it did, its pattern would be orthogonal to `v` and characteristic for `λ`. Its absolute value would then also be characteristic (`eigen_of_attain`). Adding the two gives a non-negative pattern that is zero somewhere and positive somewhere (`sign_change`). Connectedness forbids that (`eig_nonneg_pos`). Supporting: `rayleigh` (the weighted bound `⟨u, Tu⟩_a ≤ λ‖u‖²_a`, Schur's test), `gap_le_of_eigen` (any `β ≥ 0` above every characteristic value whose pattern is orthogonal to `v` serves as `λ₂`; connectedness not needed).

What is proved about `λ₂`: existence on every lattice in both counts (`cone_gap`, `axis_gap`). Explicit values are under statement 6. The hypothesis `λ > 0` holds for the cone (`λ = σμ`). It fails only in degenerate cases such as a single place with nothing returned.

The symmetry asked for is proved for both counts: `cone_symm` (`placeT … x y · coneA x = placeT … y x · coneA y`) and `axis_symm` (the same with `axisT` and `volP`).

### 2. Shape, with a rate: **true**

Core (`shape_core`). Hypotheses: `a > 0`; `T v = λ v`; `⟨v, v⟩_a > 0`; the gap bound for some `λ₂`; `γ ≥ 0`; `1 − γλ₂ > 0`; and for every place `|γ (T e)_x − e_x| ≤ ρ |e_x|`. Conclusion: `perp` is orthogonal to `v`, Pythagoras holds, and `(1 − γλ₂)² ‖perp‖²_a ≤ ρ² ‖e‖²_a`. Neither connectedness nor symmetry is used here; both enter only through the gap.

For a response (`shape_of_bend`). Hypotheses as above with `Response g γ` (C-044's class), a lit state `e` (`e_x > 0` everywhere, `loopMap T 0 g e = e`), and `r̄ < γ` with `g(y)/y ≥ γ − r̄` at every value `y = (T e)_x` the state returns. Conclusion: the same with `ρ = r̄/(γ − r̄)`.

First-order bend, explicit (`shape_order_one`). Hypotheses: `T ≥ 0`, `a > 0`, `Response g γ`, `v > 0`, `T v = λ v`, `λ > 0`, the gap bound with `1 − γλ₂ > 0`, `0 < c₁ ≤ c₂`, and `γ − c₂y ≤ g(y)/y ≤ γ − c₁y` on `0 < y < δ`. Also `0 < vmin ≤ v ≤ vmax`, `ε > 0`, `ε·vmax/(c₁ λ vmin) < δ` and `c₂ ε vmax < c₁ vmin (1 + ε)` (that is, `< c₁ vmin γλ`). Conclusion, for every lit state:

`(1 − γλ₂)² ‖perp‖²_a ≤ (c₂ ε vmax / (c₁ vmin (1 + ε) − c₂ ε vmax))² ‖e‖²_a`.

With `Q = (c₂/c₁)(vmax/vmin)` and `γλ₂ = (1 + ε)λ₂/λ`, this reads `‖perp‖ ≤ C ε ‖e‖` with `C = Q / ((1 + ε − Qε)(1 − (1 + ε)λ₂/λ))`. `C` tends to `Q·λ/(λ − λ₂)` as `ε → 0`. "Small enough" means exactly the three inequalities above together with `(1 + ε)λ₂ < λ`. The proof feeds C-055 item 1's upper multiple (`CheckLoopSwitch.lit_order_one`) into `shape_of_bend`: the state's returns are at most `ε vmax/(c₁ λ vmin)`, so `g(y)/y` has fallen by at most `c₂` times that.

Norm or place by place: the bound is in the weighted square norm. Place by place follows on a fixed lattice with a lattice-dependent constant (`perp_pointwise`): `a_x v_x² (e_x/v_x − coef)² ≤ ‖perp‖²_a`, so `|e_x/v_x − coef| ≤ ‖perp‖_a / (√a_x · v_x)`. The numerics' "spread" is of this place-by-place kind.

### 3. Second-order bend: **the rate is ε, not √ε** (the brief's √ε alternative is false)

`shape_order_two`. Hypotheses as in `shape_order_one`, with these changes: the bend is `γ − c₂y² ≤ g(y)/y ≤ γ − c₁y²` on `(0, δ)` with `0 < c₁ ≤ c₂` and `δ > 0`; the closeness conditions are `ε vmax²/(c₁ λ vmin²) < δ²` and `c₂ ε vmax² < c₁ vmin² (1 + ε)`. Conclusion: `(1 − γλ₂)² ‖perp‖² ≤ (c₂ ε vmax² / (c₁ vmin² (1 + ε) − c₂ ε vmax²))² ‖e‖²`.

So the size of the lit state is of order `√ε` (C-055 item 1), but its distortion is of order `ε`. The reason is that what distorts the shape is the fall of `g(y)/y` from `γ` at the state's own level, and that fall is pinned near `ε/λ` whatever the order of the bend. Small case first (`numerics/gap_and_rate.log`, response `tanh(γb)`, which is flat to second order): the weighted remainder over the whole, divided by `ε`, is 1.50, 1.88, 2.24, 2.39, 2.48 at `ε` = 0.1, 0.05, 0.02, 0.01, 0.005 (flat slice, split 0.7, 12 cells). Round the axis it is 0.28, 0.33, 0.36, 0.38, 0.38 (even split, 10 bands). Both settle in proportion to `ε`; divided by `√ε` they would fall toward zero.

### 4. The cone: **true** for first order in both counts; second order by composition

Flat slice: `cone_gap` and `cone_shape`. Hypotheses: `n ≥ 1` cells; `0 < p < 1`; `σ > 0`; for `cone_shape` also `Response g γ` and the hypotheses of `shape_order_one` with `λ = σμ`. Here `μ` is C-057's largest value, `ψ_k = 1/(μ − m(ρ_k))` (`conePsi`) and `v = pat p ψ`, so `v(x) = p ψ(down cell) + (1 − p) ψ(across cell)`. The weights are place areas. `cone_gap` returns `μ`, its maximality, the characteristic equation, `m(ρ_k) + p(1 − p)/n ≤ μ`, `μ > 0`, `v > 0`, `T v = σμ v`, `λ₂ < σμ` and the gap bound. Bounds for `v` are available from `ConeLitState.cone_v_bounds` (`1/μ ≤ v ≤ n/(p(1 − p))`).

Round the axis: `axis_gap` and `axis_shape`, with `μ` the largest value of `latA3`, `ψ` its positive pattern (`ConeLitState.axis_top_pos`), and weights the place volumes. `axis_gap` also returns `IsAreaBound (gram3 n p) (area n) μ` and the surface characteristic equation, which are used in statement 5.

Second order for the cone: `cone_gap` and `axis_gap` deliver every hypothesis of `shape_order_two` except the response's bend and the bounds `vmin`, `vmax`. Those are the same inputs `cone_shape` and `axis_shape` take. The composition is immediate, but it is not written as a separately named theorem.

### 5. Round the axis, the off-A share: **true on each lattice**; the joint limit **not proved**

`axis_share_near`. Hypotheses: `n ≥ 1`; `0 < p < 1`; `σ > 0`; `μ > 0` and `ψ > 0` with `Σ_l gram3_kl ψ_l = μ·area_k·ψ_k`. Also a place pattern `e > 0` with `κ² ‖perp‖²_vol ≤ ρ² ‖e‖²_vol` for some `κ > 0` (as `axis_shape` gives, `κ = 1 − γλ₂`, `ρ = Qε/(1 + ε − Qε)`), and `0 < η < 1` with `ρ²(1 + η²) ≤ κ²η²`. Write `Off(φ) = Σ_{k ≠ band nearest A} area_k φ_k² / Σ_k area_k φ_k²`, the share defined as in C-059 and C-062. Conclusion, with `arrA` what the state sends to the surface:

`(1 − η)(Off(ψ) − η)/(1 + η)² ≤ Off(arrA e) ≤ (1 + η)(Off(ψ) + η)/(1 − η)²`, and `|Off(arrA e) − Off(ψ)| ≤ (4η + η²)/(1 − η)²`.

The smallest admissible `η` is `ρ/√(κ² − ρ²)`, which is `ρ/κ` to leading order and so in proportion to `ε` on each lattice. The proof uses these pieces. What the leading place pattern sends to the surface is `μψ` (`arrA_pat`). What any pattern sends has area-weighted square equal to `1/σ` times its round-trip pairing (`axis_wip_arr`), so the remainder sends at most `μ‖perp‖²` while the leading part sends exactly `coef²·μ‖v‖²`. Then a two-sided pinch for shares of nearby patterns, with no square roots (`share_close`, `share_diff`).

What follows with C-059 (`axis_lead_share`, `RoundTheAxis.share_bound_tendsto`). Where C-059's gap number `gapN n p` is positive, the leading pattern's own off-A share is at most `b_n = p(1 − p)·hsum n/gapN n p`, and `b_n → 0` as the bands are refined (`p < 1`). Hence `Off(arrA e) ≤ (1 + η)(b_n + η)/(1 − η)²`.

- **Switch first, then refine (proved as a chain).** On a fixed lattice, as `ε → 0` with the response fixed, `η → 0` and the share tends to the leading pattern's. Then as `n → ∞` that tends to zero. The two steps are proved as inequalities; neither is stated as a Lean `Tendsto`.
- **Both together (not proved).** The proved `η_n` carries `Q_n = (c₂/c₁)(vmax_n/vmin_n)` and `κ_n`. Numerically (not proved) `vmax/vmin` of the place pattern round the axis grows like `n²` (82, 361, 1520 at 10, 20, 40 bands, even split), while the relative surface gap `1 − ν₂/μ` stays near 2/3 (0.640, 0.661, 0.665, 0.666 at 10, 20, 40, 80 bands, even split; 0.475, 0.600, 0.656, 0.665 at split 0.7). So the proved bound gives the joint limit only if `ε_n · n² → 0`, and that rests on numerics for `vmax/vmin`; no bound on `vmax/vmin` round the axis is proved. The gap itself does not appear to shrink.
- **Whether the order matters.** In the computed range it does not. The computed difference between the lit state's off-A share and the leading pattern's, divided by `ε`, falls with refinement: about 0.012, 0.0011, 0.0001 at 10, 20, 40 bands. The dependence on `n` in the proved bound comes from the sup-norm route through `vmax/vmin`, not from the geometry. This is a numerical statement only.

Against C-062 item 6. At 10 bands, an even split and 1.02 times the switch, item 6's bound was 0.79 against a computed share of 0.017. The present bound is qualitatively better: it tends to the leading share. But it is not usable there. Its hypotheses need `Qε` well below one, and at 10 bands `Q ≈ 2 × 82` for `γb/(1 + b)` with `δ = 1`, so it applies only below about `ε ≈ 0.003`. At `ε = 0.001` the proved remainder ratio is 0.31 against a computed 1.6·10⁻⁴ (`numerics/gap_and_rate.log`, part e). In the flat slice (split 0.7, 12 cells) the proved remainder ratio is 0.68 at `ε = 0.01` and 0.059 at `ε = 0.001`, against computed 0.0135 and 0.0014.

### 6. What the gap is for the cone: **flat slice proved**; **round the axis not proved** (numerics)

- **Flat slice, even split: `λ₂ = σ/4` exactly, against `σ/2`.** `half_place_gap` (`n ≥ 1`, `σ ≥ 0`): every place pattern orthogonal (by place area) to the level pattern is returned at most `σ/4`-fold. `half_gap_attained` (`n ≥ 2`, `σ > 0`): a non-zero such pattern is returned exactly `σ/4`-fold, so no smaller `λ₂` works. With `σ = 1` the relative gap is exactly 1/2 on every lattice.
- **Lift from surface to places.** `lift_gap` applies to any round trip of C-044's form `T x y = Σ_s K(x,s) w_s σ K(y,s) a_y` with `w > 0`, `a ≥ 0`, `σ ≥ 0`. If the surface Gram form returns every surface pattern orthogonal to `ψ` (weights `1/w`) at most `ν`-fold, `ν ≥ 0`, then the place round trip returns every place pattern orthogonal to `v = Kψ` at most `σν`-fold. (The reverse direction, that a surface pattern orthogonal to `ψ` with value `ν` gives a place pattern with value `σν` via `ConeLitState.place_eig`, needs that place pattern to be non-zero; it is used in Lean only for the even split, in `half_gap_attained`.)
- **Flat slice, any split strictly between.** `flat_surface_second`: every characteristic value of `latA` whose pattern is orthogonal to `ψ` is at most any `β ≥ 0` with `m(ρ_k) ≤ β` at every cell midpoint, so the surface gap is at least `μ − max_k m(ρ_k)`. `cone_place_gap` lifts this: `λ₂ ≤ σβ`. This is the brief's "μₙ minus the largest m at a cell midpoint", and nothing needs adding. Taking `β = μ − p(1 − p)/n` (C-057) gives a relative gap of at least `p(1 − p)/(nμ)`, which tends to zero. Numerically the true relative gap does not (split 0.7: 0.245, 0.180, 0.151, 0.137 at 6, 12, 24, 48 cells, apparently toward about 0.125; the second value always sits below the largest `m(ρ_k)`, as proved). No lower bound uniform in `n` is proved.
- **Round the axis.** Not proved. The brief's suggestion (the second-largest diagonal entry against the first) does not hold for symmetric forms in general. A block form with two copies of `[[0,1],[1,0]]` has every diagonal entry 0 and a second value 1. Whether it holds for `latA3` is not checked. Numerics: `ν₂/μ` ≈ 0.360, 0.339, 0.335, 0.334 at 10, 20, 40, 80 bands (even split).

### 7. Corrections to the brief

1. Statement 3: the rate is `ε` for a second-order bend, not `√ε`. The `√ε` belongs to the size of the lit state, not to its shape. Proved (`shape_order_two`) and seen in the small case above.
2. Statement 1 needs `λ > 0`. This is harmless: it holds for the cone, and it fails only for degenerate round trips.
3. Statement 6, round the axis: "the second-largest diagonal entry against the first" is not a general bound on the second value (counterexample above). No bound is proved for `latA3`.
4. Statement 2's constant is far from sharp where the leading pattern is uneven over the places, because it passes through `vmax/vmin`. Round the axis this ratio grows like `n²` numerically, which makes the proved bound vacuous except very close to the switch on coarse lattices. The rate in `ε` is proved; the size of the constant is not good.
5. The brief's statement 5 asks whether the gap shrinks under refinement. Numerically it does not, in either count. What does degrade in the proved bound is `vmax/vmin` (see 4).

## Not done

- No separately named theorem composes `cone_gap` or `axis_gap` with `shape_order_two`; the composition is immediate.
- No Lean `Tendsto` for the limits in statement 5; they are proved as explicit inequalities.
- No bound on `vmax/vmin` round the axis (none exists in the record either). No uniform-in-`n` lower bound on the flat-slice gap at an uneven split. No proof about the second value round the axis.
- The matching step in `theory/proofs/reproduce.sh` was not added, because the brief forbids editing existing files. Proposed lines for the lead, after the `ConeLitState` step:
  `echo "project-build: compiling out-of-root module ShapeNearSwitch (tracker #177)"` / `lake build Obelisk.ShapeNearSwitch` / `echo "axiom-report: check/ShapeNearSwitchAxioms.lean"` / `lake env lean check/ShapeNearSwitchAxioms.lean`.
- Carrier note for the lead (not done, and not mine to do): C-062's "Proof status and limits" says the lead's shape near the switch is not proved. If this run is reviewed and accepted, that line becomes stale relative to this module. That is a carrier change for the lead to schedule; it is not a Will decision.

## Build receipt

- Toolchain: Lean 4.34.0 (arm64-apple-darwin24.6.0, commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`), Lake 5.0.0-src+293d5d0, pinned Mathlib from `lake-manifest.json`. Nothing installed or downloaded. No `lake exe cache get`; `OBELISK_FETCH_CACHE` not set.
- Checkout: `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD `5c1fc6ce0855aa36df44330a7a649a0b6c98082d` at build time. The module and its axiom report are uncommitted.
- Commands: `cd theory/proofs/lean && lake build Obelisk.ShapeNearSwitch` (after removing only this module's own build outputs, so it was really compiled); then `lake env lean check/ShapeNearSwitchAxioms.lean`.
- Build: `Build completed successfully (8955 jobs)`; `Built Obelisk.ShapeNearSwitch (10s)`. 43 warnings, all replayed from existing modules (`Obelisk/Interior.lean` 29, `Obelisk/Cells.lean` 9, `Obelisk/CircleSegment.lean` 5). None is in `ShapeNearSwitch.lean`.
- Declarations: 49 named (42 theorems, 7 definitions), 116 kernel declarations in the environment scan, which includes proof auxiliaries, equation lemmas and `Obelisk.ConeSwitch.coneK.eq_1` generated in this module. All 116 are listed in the axiom report.
- Axiom report: 116 lines. 63 depend on `[propext, Classical.choice, Quot.sound]`, 3 on `[propext, Quot.sound]`, 50 on `[propext]`. No `sorryAx`. The source contains no `sorry`, `admit` or `axiom` declaration, and no comment or docstring line begins with the word `import`.
- SHA-256: `build.log` `28e0f1657d8465fdbdf417c0675696f185eed0a6d0dd8df048b482cb3cd6a08d`; `axioms.log` `1677fbba191a5daf8eb64e9558d3434989f21f8860a5384edfe2596e0a363d7c`; `ShapeNearSwitch.lean` `b922167ed5bff1163cd7d6e96b85be74c61857ba045f741991e5051afc986fc7`; `ShapeNearSwitchAxioms.lean` `77a0bc42800a75f4563873af264206f25adb4511f5a77e08239f9393b2e7b734`.
- Numerics: `python3 numerics/gap_and_rate.py` (pure Python; numpy is not installed here), output `numerics/gap_and_rate.log`. These are float checks of the encoding, not data.

How to check: run the two commands above from `theory/proofs/lean`, and read `axioms.log` for any name other than the three kernel axioms.

A passing build shows that the stated Lean theorems follow from their encoded assumptions. It does not adopt them, and it does not show that any application meets those assumptions.

STATUS: done, not run: no named composition of the cone gap with the second-order shape theorem; no proof for round the axis's second value; no reproduce.sh step (existing file, left to the lead)
