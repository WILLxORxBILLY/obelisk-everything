# Results: the cone's lit state, not only its leading pattern (tracker #174)

Agent-written 2026-11-12 by alpha-trion (Claude Code subagent for the session `e13cf057`). Owner: alpha-trion. Reviewer: starscream. Brief: `brief.md` in this folder. Nothing here is adopted: every definition is an ADDED candidate encoding, no way of counting is chosen for the theory (each result is stated for the flat slice and for round the axis separately), nothing is read as or measures activation, and no meaning is proposed for A, for the 45° angle or for any held item. Nothing is committed.

Deliverables: `theory/proofs/lean/Obelisk/ConeLitState.lean` (outside the core build; header "ADDED candidate encoding, adopts nothing"), `theory/proofs/lean/check/ConeLitStateAxioms.lean`, `build.log`, `axioms.log`, and `numerics/after_proof.py` with its log `numerics/after_proof.log`.

## A picture first

The cone's round trip is a loop: each place sends, what it sends lands on the surface at its two cast points, the surface sends back a share, and each place answers what comes back to it. C-057 and C-059 found the loop's leading pattern, the shape the round trip returns most strongly. The lit state is the steady pattern the places actually keep sending once each place's answer bends toward its ceiling. Before this run the records said where the leading pattern sits; they did not say where the lit state sits.

Now, in the flat slice: above the switch there is exactly one lit state and every place in it is sending. At an even split it is level, the same at every place, at every gain, and what arrives on the surface is level too. When more goes down than across, what arrives rises from A to the rim at every gain, not only near the switch; when more goes across, it rises toward A. So in the flat slice the lean of the lit state is the lean of the leading pattern, at every gain, and the lit state does not change direction as the gain grows. What changes with gain is how strong the lean is (the numerics: rim over A 5.0 just past the switch, 2.4 at five times the switch, for seven parts in ten going down).

Round the axis the shape does change with gain. Close to the switch, what the lit state sends to the surface is gathered on the band at A, as the leading pattern is. Far above the switch, every place sends close to its ceiling, so what arrives looks like what a level sending would deliver, and that is spread off A (between 64% and 74% of its area-weighted square off the band at A at an even split on 10 to 80 bands). The shape that survives round the axis therefore depends on how far past the switch the cone is: gathered at A near the switch, spread far above it.

## Verdicts, statement by statement

Throughout: `n ≥ 1` cells; `p` is the share cast down (`1 − p` across); `σ` is the share every patch sends back; the response `g` is in C-044's class with slope `γ` at zero (`SurfaceLoop.Response`: non-decreasing, zero at zero, bounded above, `g(y)/y` strictly decreasing for `y > 0` and tending to `γ` as `y → 0⁺`). "State" means a fixed point of the undriven loop `e = g(T e)` (`SurfaceLoop.loopMap T 0 g`). The flat-slice round trip is `ConeSwitch.placeT (coneK p) coneA (1/n) σ`; round the axis it is `RoundTheAxis.axisT n p σ`.

### 1. The round trip is connected: **true**, with the end points corrected

- `cone_irreducible`, `axis_irreducible`. Hypotheses: at least one cell; `0 < p < 1`; `σ > 0`. Conclusion: `SurfaceLoop.Irreducible` for the round trip in both counts. Proof: two places that share a down cell or an across cell read each other (`link_pos`), and every place reaches every other through the places `(i, 0)`, `(0, 0)`, `(j, 0)` (`irreducible_of_links`, using `hub`).
- What fails at the ends (`not_irreducible_one`, `not_irreducible_zero`, and the four instances `cone_not_irreducible_one`, `cone_not_irreducible_zero`, `axis_not_irreducible_one`, `axis_not_irreducible_zero`). Hypotheses: at least two cells; any patch weight, any place weight, any `σ`. At `p = 1` (all down) the places whose down cell is the one nearest A read only each other; at `p = 0` (all across) the places whose across cell is the one nearest A read only each other; either way the round trip is not connected. With one cell there is one place and connectedness holds trivially. At `σ = 0` the round trip is zero (not encoded as a theorem; with two or more places it is then not connected).
- Also used below: every place reads itself (`self_link_pos`), so every row is lit without needing two places.

### 2. One lit state, lit everywhere: **true**, both counts; round the axis the iff is now exact

- `lit_unique_of` (generic). Hypotheses: a non-negative round trip, connected, every row lit, a response in the class, and an equivalence between "some non-zero non-negative state exists" and a condition `P`. Conclusion: "exactly one exists" is equivalent to `P`, and every such state is positive at every place.
- `cone_lit_unique` (flat slice). Hypotheses: `n ≥ 1`, `0 < p < 1`, `σ > 0`, `g` in the class with slope `γ`. Conclusion: with `μ` the largest value of `latA n p` (every characteristic value is at most `μ`; `μ` has the positive pattern `1/(μ − m(ρ_k))`), there is exactly one non-zero non-negative state when `γσμ > 1`, none when `γσμ ≤ 1`, and it is positive at every place. `cone_lit_unique_half`: the same at an even split with the condition `γσ > 2`.
- `axis_top_pos` (round the axis, new). Hypotheses: `n ≥ 1`, `0 < p < 1`. Conclusion: the largest value `μ` of `latA3 n p` is positive and has a pattern `ψ` positive at every cell; every characteristic value is at most `μ`; `μ` is an area bound. The positivity is a Perron–Frobenius step proved by hand (`pf_pos`: for a symmetric form with every entry positive and positive weights, a characteristic vector attaining an area bound has a positive absolute value that is itself a characteristic vector), using that every entry of `gram3` is positive for `0 < p < 1` (`gram3_pos`).
- `axis_lit_unique`. Hypotheses: `n ≥ 1`, `0 < p < 1`, `σ > 0`, `g` in the class with slope `γ`. Conclusion: with `μ, ψ` as above, exactly one non-zero non-negative state when `γσμ > 1`, none when `γσμ ≤ 1`, positive at every place. This is an exact iff; C-059 had existence above a lower bound and non-existence below an upper bound. The proof generalises C-057's `weighted_switch_iff` to a patch weight that varies (`weighted_switch_iff_w`, with `T_apply`, `T_left`, `push_eig_w`, `place_eig`, `axis_heig`).

### 3. Even split, flat slice: the lit state is level at every gain: **true** as stated

- `half_lit_level`. Hypotheses: `n ≥ 1`, `σ > 0`, `g` in the class with slope `γ`, `γσ > 2`. Conclusion: there is exactly one positive `c` with `g(σc/2) = c`, and every non-zero non-negative state sends exactly `c` from every place, on the diagonal (the half-weight places) and off it. Proof: the round trip returns a level pattern `σ/2`-fold (`half_row`), a one-place state supplies `c`, and uniqueness (statement 2) does the rest.
- "Level" for what arrives (`half_lit_arrivals`, with `arr_const`): with `arr n p e k = (1/n)·Σ_x a(x)·K(x, k)·e(x)` (arrivals per unit length, place area in units of `1/n²`, as in `ConeSwitch.latA`), the lit state's arrivals are `c/2` at every surface cell. In general a level sending `c` delivers `c` times C-054's arrival line at the cell midpoint, `p ρ + (1 − p)(1 − ρ)`.
- `half_lit_rat`. Hypotheses: `n ≥ 1`, `γ > 2`, response `γy/(1 + y)` (C-055's `ratResp`), `σ = 1`. Conclusion: the lit state is `γ − 2` at every place.

### 4. Close to the switch: held by the leading pattern: **true** (C-055 item 1 now checked for the cone), with what "close" means made explicit

- `cone_lit_order_one`, `cone_lit_order_two` (flat slice) and `axis_lit_order_one`, `axis_lit_order_two` (round the axis). Common hypotheses: `n ≥ 1`, `0 < p < 1`, `σ > 0`, `g` in the class with slope `γ`. The place pattern is `v(x) = Σ_s K(x, s) ψ(s) = p ψ(down cell) + (1 − p) ψ(across cell)`, with `ψ` the positive leading surface pattern (`ψ_k = 1/(μ − m(ρ_k))` in the flat slice; `axis_top_pos`'s `ψ` round the axis). Each theorem proves `T v = σμ v` and then C-055 item 1 with `λ = σμ` and `ε = γλ − 1`:
  - first order (`..._order_one`): if `γ − c₂ y ≤ g(y)/y ≤ γ − c₁ y` for `0 < y < δ` with `0 < c₁ ≤ c₂`, and `vmin ≤ v ≤ vmax` with `vmin > 0`, then for any `s > 0`, `S` with `c₂ λ² vmax s ≤ ε ≤ c₁ λ² vmin S` and `λ S vmax < δ`, every positive state lies between `s·v` and `S·v` at every place (and, in the flat-slice theorem, one exists);
  - second order (`..._order_two`): if `γ − c₂ y² ≤ g(y)/y ≤ γ − c₁ y²` on `(0, δ)`, `c₁ > 0`, then for `0 < s ≤ S` with `c₂ λ³ vmax² s² ≤ ε ≤ c₁ λ³ vmin² S²` and `λ S vmax < δ`, the same sandwich (order `√ε`).
- Explicit bounds for the flat slice (`cone_v_bounds`): `1/μ ≤ v ≤ n/(p(1 − p))`. Round the axis `v` is positive at every place, so bounds exist on each lattice, but no closed-form bound is proved.
- Explicit constants for `γy/(1 + y)` (`rat_bend`, `cone_lit_rat`). `rat_bend`: for `0 < y < δ`, `γ − γy ≤ g(y)/y ≤ γ − (γ/(1 + δ)) y`. `cone_lit_rat` (flat slice, `δ = 1`): if `ε > 0` and `2 ε vmax < γ λ vmin`, every positive state lies between `ε/(γ λ² vmax)·v` and `2ε/(γ λ² vmin)·v`. So "close" means exactly: `ε` small enough that `λ S vmax < δ` for the chosen `S`; for this response, `2 ε vmax < γ λ vmin`.
- What this does not establish. The sandwich is by multiples of `v`; the two multiples differ by the factor `c₂ vmax/(c₁ vmin)`, which does not shrink as the gain approaches the switch. So it proves "of the size and order of the leading pattern", not "of the leading pattern's shape". That the lit state's shape tends to the leading pattern's shape as the gain falls to the switch (the numerics: the ratio of lit state to leading place pattern varies by 1.08 at 1.02 times the switch) is **not proved**; it would need a spectral-gap argument not encoded here.

### 6. Round the axis, near the switch the arrivals sit on the band at A: **true in a weaker form than the numerics**; the failure far above **proved**

Arrivals round the axis: `arrA n p e k = wA_k Σ_x vol(x) K(x, k) e(x)`, per unit area; "share off A" is the area-weighted square `Σ_{k ≠ 0} area_k arrA_k² / Σ_k area_k arrA_k²`, the measure of the pre-brief numerics.

- `axis_arrivals_quot`. Hypotheses: `0 ≤ p ≤ 1`, `σ > 0`, `g` in the class with slope `γ`, `e` any non-negative state. Conclusion: `Σ area·arrA² ≤ γσ · quad(gram3)(arrA)`: the lit state's arrivals have round-trip quotient at least `1/(γσ)`. Only `g(y) ≤ γ y` is used.
- `concentrate_q` (generalises C-059's `concentrate` to any quotient `q`), hence `axis_arrivals_concentrate`. Hypotheses: as above plus `n ≥ 1`, `γ > 0`. Conclusion: `gapN · (off A) ≤ (p(1 − p)·hsum n + Dg₀ − 1/(γσ)) · (all)`.
- `axis_offShare_le`. Hypotheses: as above, and `μ` any area bound of `gram3` (in particular the largest value). Conclusion: `gapN · (off A) ≤ (p(1 − p)·hsum n + μ·(1 − 1/(γσμ))) · (all)`. With `γσμ = 1 + ε` the second term is `μ ε/(1 + ε)`. Where `gapN > 0` this is the share bound `(p(1 − p)·hsum n + μ ε/(1 + ε))/gapN`.
- How strong it is (`numerics/after_proof.log`, `p = 1/2`): the bound is 0.79, 0.43, 0.25, 0.15 at 1.02 times the switch on 10, 20, 40, 80 bands, against actual shares 0.017, 0.003, 0.001, 0.000. It tends to zero only when both the bands get finer and the gain approaches the switch; at a fixed `ε` it tends to about `(3/2)·ε/(1 + ε)` as the bands get finer (since `μ/gapN → 3/2`), and it exceeds one, so says nothing, once `ε` is about 2. The strongest true form is **not** reached: the numerics say the lit state's share is close to the leading pattern's share near the switch, which would follow from the shape convergence that item 4 does not prove.
- The failure far above (`axis_offShare_ge_far`, `level_offA_pos`, with `arrA_le`, `arrA_const`, `arrA_one_pos`). Hypotheses: `n ≥ 1`, `0 ≤ p ≤ 1`, `γ > 0`, `η ≤ H`, and the lit state between `γ(H − η)` and `γH` at every place (which `axis_far_above` supplies for large `γ`). Conclusion: `(H − η)²·R(A)·N(e) ≤ H²·R(e)·N(A)`, where `A = arrA` of a level sending, `R` the off-A part and `N` the whole: the lit state's off-A share is at least `((H − η)/H)²` times the level sending's. With at least two cells, `R(A) > 0` (`level_offA_pos`). So on every fixed lattice of two or more bands, as the gain grows the lit state's off-A share is eventually at least any fraction below one of a fixed positive number. Numerics: that number is 0.636, 0.678, 0.710, 0.737 at 10, 20, 40, 80 bands, `p = 1/2`.

### 5. Uneven split, flat slice, which way the lit state leans: **true at every gain above the switch** (stronger than "near it")

- `lit_arrivals_mono`. Hypotheses: `n ≥ 1`, `1/2 < p < 1`, `σ > 0`, `g` in the class, `e` a non-zero non-negative state. Conclusion: `arr n p e` (arrivals per unit length) is strictly increasing from the cell nearest A to the rim.
- `lit_arrivals_anti`. Hypotheses: as above with `0 < p < 1/2`. Conclusion: strictly increasing toward A.
- How. The loop read on the surface is `surfMap` (`liftF`, `cone_arg`, `fixed_lift`, `arr_lift`, `surfMap_fix`, `lift_fixed`): lit states and fixed points of the surface map correspond. The surface map keeps a non-negative rising pattern rising when `p ≥ 1/2`, with a strict gap `(2p − 1)/(2n)·g(...)` between any two cells (`surf_gap_mono`; mirror `surf_gap_anti`), from the per-cell weight facts `tri_le_of_le`, `tri_gap_cases`, `tri_gap_self` and the expansion `surf_expand`. A Knaster–Tarski step inside the rising patterns (`exists_fixed_good`, `monotone_sSup`, `antitone_sSup`), started from a small multiple of the leading pattern (`latA_apply_cast` and `exists_small` make it a sub-solution) and capped by the ceiling times the arrival line (`surfMap_le`), gives a rising fixed point, which is the lit state by uniqueness (`lit_arrivals_good`).
- Numerics confirm it at 1.02 to 20 times the switch for `p` = 0.7, 0.3, 0.55, 0.45 on 12 cells (`numerics/after_proof.log`, part (a)).
- This is about what arrives on the surface. Whether the lit state itself, place by place, is ordered in each of its two coordinates follows (each place answers `g(σ(p φ(down) + (1 − p) φ(across)))` of the rising arrivals `φ`) but is not stated as a theorem.

### 7. Far above the switch: **true**, both counts, for the family `γ·h`

- `lit_near_ceiling` (generic). Hypotheses: `h` in the class with ceiling `H = sup h`, `η > 0`. Conclusion: there is `R > 0` such that for every non-negative round trip whose row sums are all at least `R`, every positive state lies between `H − η` and `H` at every place.
- `response_smul`: `γ·h` is in the class with slope `γκ` for `γ > 0`.
- `far_above` (generic), `cone_far_above`, `axis_far_above`. Hypotheses: a connected non-negative round trip with every row lit (for the cone: `n ≥ 1`, `0 < p < 1`, `σ > 0`, both counts), `h` in the class, `η > 0`. Conclusion: there is `Γ > 0` such that for every `γ ≥ Γ` the non-zero non-negative state of the loop with response `γ·h` lies between `γ(H − η)` and `γH` at every place. The ceiling of `γ·h` is `γH`, so the lit state divided by its ceiling tends to one, uniformly over places. The class itself gives no single meaning to "gain grows" for a fixed `g`; `lit_near_ceiling` covers the other reading (a fixed response and a round trip whose rows grow).

### 8. Anything false in the brief

No statement in the brief is false as posed. Corrections and sharpenings: statement 1 needs `σ > 0` and fails at `p = 0` and `p = 1` once there are two cells; statement 2 round the axis is now an exact iff; statement 4 holds as a sandwich between multiples, not as agreement in shape (the brief's picture sentence "close to the switch the two should agree in shape" is not proved); statement 5 holds at every gain, not only near the switch; statement 6 is proved only in the weaker form above, and the failure far above is proved.

## Stale carriers (flagged, not edited)

C-057 says C-055 item 1 "has not been checked for this round trip" and that the lit state's shape is not proved; C-059 says "where the lit state itself sits is not proved" and gives the round-the-axis switch only between two bounds. Relative to this module those sentences are stale. Nothing here changes any carrier; updating them is the lead's call, and nothing is adopted.

## Not done

- Shape convergence near the switch (lit state over its size tends to the leading pattern as `ε → 0`), in either count. Not proved.
- A share bound near the switch that tends to zero at fixed `n` as `ε → 0` faster than `μ ε/(1 + ε)`, or that matches the leading pattern's share. Not proved.
- A closed-form bound `vmin ≤ v ≤ vmax` round the axis. Not proved.
- Place-by-place monotonicity of the lit state (as opposed to its arrivals) in the flat slice: follows in two lines, not stated.
- `theory/proofs/reproduce.sh` is not updated: the brief forbids editing existing files. Candidate step for the lead:
  ```
  echo "project-build: compiling out-of-root module ConeLitState (tracker #174)"
  lake build Obelisk.ConeLitState
  echo "axiom-report: check/ConeLitStateAxioms.lean"
  lake env lean check/ConeLitStateAxioms.lean
  ```

## How to check

```
cd /Users/will/Developer/obelisk/theory/proofs/lean
lake build Obelisk.ConeLitState
lake env lean check/ConeLitStateAxioms.lean
cd /Users/will/Developer/obelisk/records/runs/20261112-cone-lit-state/numerics
python3 -I after_proof.py
```

## Build receipt

- Toolchain: Lean 4.34.0 (commit `293d5d0c0c3f3dded4688b3ccd6a33939ac5102b`, arm64-apple-darwin), Mathlib at the lakefile's pinned `v4.34.0`; no cache download, `OBELISK_FETCH_CACHE` not set.
- Checkout: `/Users/will/Developer/obelisk`, branch `claude/session-e13cf057-20261111`, HEAD `942a28859fc8256398dc687287f2c188a521804f` at build time; the three new files are uncommitted.
- `lake build Obelisk.ConeLitState`: exit 0, "Build completed successfully (8954 jobs)"; only `Obelisk.ConeLitState` was compiled (14 s); 0 warnings from it; 43 warnings replayed from cached dependencies (`Interior` 29, `Cells` 9, `CircleSegment` 5), none from this module. Log: `build.log`, SHA-256 `26f22ae8081be07a7b86c982f649a5c21b773f49c0b6f4eda1c21ecac6388847`.
- Axiom report: `lake env lean check/ConeLitStateAxioms.lean`, exit 0, 168 declarations (every declaration the module adds, from an environment scan; 88 theorems and 5 definitions in the source, the rest proof auxiliaries and equation lemmas; no `_redArg`/`_boxed`). Results: 107 `[propext, Classical.choice, Quot.sound]`, 16 `[propext, Quot.sound]`, 41 `[propext]`, 4 none. No `sorryAx`, no other axiom. Log: `axioms.log`, SHA-256 `5b516bd2dc34b01605b914c886fb244e27a64c57959fc3bddbe37737cd1e18fb`.
- No `sorry`, `admit` or `axiom` in the module; no comment or docstring line begins with the word `import`.
- Files: `Obelisk/ConeLitState.lean` (1716 lines) SHA-256 `f169205c01a080a26b58b35b24eef2163e74042af567bb04049b9b53b67ebd8e`; `check/ConeLitStateAxioms.lean` SHA-256 `7e60528379a404809927cbb9d04825002f6fcf6d779d7668ec6dbbcd2cbaf021`; `numerics/after_proof.py` SHA-256 `b0b3890a51fc373a4eb1ff6ec5a587e9ea7fb2b4ac4eb0f07e97286ba2c0c0fe`, `numerics/after_proof.log` SHA-256 `895211c2b6b65e43e153b0a363886363bb3b80b1f6a4bd217b709921e2e23003`.

STATUS: done, not run: shape convergence near the switch and a sharp near-switch share bound round the axis (not proved; stated as open), and the `reproduce.sh` step (not added, brief forbids editing existing files)
