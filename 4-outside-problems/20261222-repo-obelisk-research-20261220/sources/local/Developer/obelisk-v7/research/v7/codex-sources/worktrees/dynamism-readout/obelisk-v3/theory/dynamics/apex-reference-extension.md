---
title: A as the Apex Boundary Condition — the Engine's Adopted Realization of A
status: conditional-result
layer: dynamics
sources:
  - canon/rulings.jsonl#R-001
  - canon/rulings.jsonl#R-007
  - canon/rulings.jsonl#R-019
  - canon/rulings.jsonl#R-034
  - canon/rulings.jsonl#R-037
  - canon/rulings.jsonl#R-038
  - canon/geometry.md
  - canon/fields_and_state.md
  - canon/measurement.md
  - engine/coherent_bridge/apex_engine.py
  - engine/coherent_bridge/test_apex_engine.py
  - engine/coherent_bridge/obelisk_system.py
  - engine/coherent_bridge/constitutive_memory.py
  - engine/coherent_bridge/state_io.py
  - engine/coherent_bridge/apex_reference.py
  - engine/coherent_bridge/test_apex_reference.py
  - engine/coherent_bridge/apex_native.py
  - engine/coherent_bridge/test_apex_native.py
  - engine/coherent_bridge/example_apex_native.py
  - engine/coherent_bridge/apex_resolved.py
  - engine/coherent_bridge/test_apex_resolved.py
  - engine/coherent_bridge/example_apex_resolved.py
  - lean/Mathlib/ObeliskMathlib/ApexEmbedding.lean
breaks_ceilings:
  - h1-apex-blindness
---

# A as the Apex Boundary Condition

**Plain words.** The engine's interior dynamics comes from the gradient energy of the cell profiles, with the free (Neumann) condition on the cone surface. That is a complete specification, and it quietly makes one choice at the apex: the apex has no effect on anything. The Laplacian restricted to fields that are smooth away from the apex admits a one-parameter family of other choices. Each is fixed by one real number `α`, which describes how the field behaves right at the apex. Reaching a finite `α` means enlarging the admissible fields by one singular profile, `g ∝ 1/ρ`. `α` is fixed from outside. It sits exactly at the apex. No bounded internal term can change it, and no uniformly bounded family of ordinary operators can imitate a change of it under refinement.

**Adopted (`[R-038]`).** Will authorized this as the supported realization of `A` in the engine (2026-11-23). It runs through the actual engine (§7): `ObeliskSystem(..., reference=ApexReference(apex_alpha, provenance, ...))` installs the declared `α` in the principal operator `H_A`, the interior beyond the cell span is carried as state, and constitutive memory, mixtures, the trainers, transfers and saved states all use that state. `reference=None` is the explicit **legacy cell-span** configuration: the historical engine, whose generator is the compression of the `H¹` form, i.e. the Friedrichs (`α = ∞`) condition. Its `axiom` string is identity metadata and does not qualify a run as using these A dynamics (`construction_audit(require_apex=True)`). What this adoption does not settle: which `α` a domain's `A` is (an external semantic assignment, never fitted), and the mechanism of `L1` (canon `measurement 3.1` keeps it open; no `L1` formula is introduced here).

For finite `α`, the bare generator has exactly one negative-energy mode, the **A-mode** (for example `≈ −13.56` at `α = −2`). That is a Hamiltonian property, separate from damping stability and from operativity.

**Proof status** (claim-to-proof-to-code map in §8).
1. **Formally checked (Lean, axiom-audited, zero `sorry`), under each lemma's explicit hypotheses** (finite index types; `Jᴴ J = 1`; `R ⪰ 0`; a block-diagonal damping with the stated cell-block bound; `w ≥ 0`, `C_k ⪰ 0`; an isometric transfer `Tᴴ T = 1` with carried ports equal to the new ports). Nothing about the continuum extension is formalized. The finite algebra the engine relies on, in [`ApexEmbedding.lean`](../../lean/Mathlib/ObeliskMathlib/ApexEmbedding.lean): lifted effects and the intensity ledger, lifted activity, silence, the full-support damping floor, mixture aggregate positivity and linearity, isometric relationship-preserving transfer, and covariance positivity under a step. Older finite results reused: `CoherentMixture.lean` (Joseph positivity, port silence, taps).
2. **Analytic proofs under stated assumptions:** X1–X6 below, assembling standard results: deficiency theory at conical points (Cheeger 1983; Brüning–Seeley 1987; Kirsten–Loya–Park 2008); Krein / boundary triples (Albeverio–Gesztesy–Høegh-Krohn–Holden, *Solvable Models*; Posilicano 2001; Behrndt–Langer 2007); the scale anomaly (Jackiw 1991; Gupta–Rajeev 1993). Not formalized.
3. **Numerical convergence and implementation checks:** [`test_apex_reference.py`](../../engine/coherent_bridge/test_apex_reference.py) (13), [`test_apex_native.py`](../../engine/coherent_bridge/test_apex_native.py) (7), [`test_apex_resolved.py`](../../engine/coherent_bridge/test_apex_resolved.py) (5), [`test_apex_engine.py`](../../engine/coherent_bridge/test_apex_engine.py) (15, the adopted path end to end), and the examples. A passing numerical test is not a continuum theorem.

**Review history.** An adversarial Claude referee pass corrected the operativity criterion and the canon table and flagged four vacuous tests. A GPT review then corrected the claim about the existing model, the invariance rule ("freeze the apex row" was wrong), the reduction of `B_A` in X7, Gram validation, and the stated resolution of the numbers. Both are folded in.

## 1. Setup

- **Domain.** `I` is the interior of canon `fields_and_state 2.2`. It contains the base disk `h = 0`; the apex lies on `Γ`.
- **Existing realization.** The closed form `q_F[u] = ∫_I |∇u|²` with `D(q_F) = H¹(I)` defines the Neumann operator `H_F` (the Friedrichs extension). This is what `smooth_operators` / `native_operators` discretize.
- **Apex geometry.** Write `ρ = |x − apex|`. For `ρ < 1` the cone is exactly the spherical sector of polar half-angle `π/4`, with solid angle `Ω = π(2 − √2) ≈ 1.8403`.
- **Scope.** This uses the generator the engine already runs. Canon `fields_and_state 2.1` does not reduce the interior to a PDE, and nothing here asserts that it does.

## 2. Results

**X1 (one free parameter at the apex).** Take `H_min`: the closure of `−Δ` on functions that are smooth up to the regular boundary, satisfy Neumann there, and vanish near the singular set. Its deficiency at the apex is exactly `(1, 1)`.

*Proof.* A cap eigenvalue `μ` gives radial solutions `ρ^{−1/2 ± ν}` with `ν = √(μ + 1/4)`. Both are `L²` near the apex iff `μ < 3/4`. The Neumann cap spectrum at `π/4` is `0, 6, 16.83, 23.81, …`. The value `6` is exact: `P₂¹(cos t) ∝ sin 2t` has derivative `2 cos 2t = 0` at `π/4`. ∎ The minimum of `μ₁` over half-angles is `≈ 1.58`, so this holds for every circular apex.

*Rim.* The base rim (Neumann edge of angle π/4) has infinite deficiency. We impose the finite-energy condition there (Grisvard: the convex Neumann problem is `H²`-regular). Leaving the apex free while fixing the rim is a modelling choice, motivated by canon designating the apex.

**X2 (classification).** Near the apex, `u = q_u/(Ωρ) + p_u + o(1)`, and `⟨Hu, v⟩ − ⟨u, Hv⟩ = p_u q̄_v − q_u p̄_v`. The self-adjoint realizations that agree with `H_F` away from the apex are exactly `H_α : p = αq` (`α ∈ ℝ`) and `H_∞ = H_F : q = 0`.

**X3 (closed form, no point evaluation).** Let `g = χ(ρ)/(Ωρ)`, with `χ = 1` near the apex and `0` for `ρ ≥ r₀ ≤ 1`, so `∂_n g = 0` on the cone. Let `f_g = −Δg` and `κ_g = lim_ε(∫_{ρ>ε}|∇g|² − 1/(Ωε))`. For every finite `α`,

`D(Q_α) = H¹ ∔ span{g}`,  `Q_α[φ + qg] = ‖∇φ‖² + 2 Re q̄⟨φ, f_g⟩ + (κ_g + α)|q|²`.

*Proof.* Integrate by parts on `ρ > ε`. This gives `∫∇φ·∇ḡ = ⟨φ, f_g⟩ + φ(apex)`. The two `φ(apex)` terms cancel into `+α|q|²`. The result is bounded on the enlarged domain. ∎

- **Naive form fails.** A naive renormalized form keeps an unbounded `φ(apex)` term and gives spurious eigenvalues near `−3·10⁴` (checked).
- **Exact check.** The correct form reproduces the exact s-wave roots on the 45° sector to `10⁻⁶`.
- **Choosing `g`.** *Continuum (analytic):* two admissible cutoffs give `g' = g + h` with `h ∈ H¹` and no constant term at the apex, so `q` and `p` (hence `p = αq`, `D(H_α)` and `H_α`) are unchanged; only matrix entries change. *Finite resolution (measured):* across the two tested cutoffs `(0.45, 0.9)` and `(0.2, 0.6)` the computed spectra and readings agree to the differences reported where each check appears (`< 10⁻³` for the full-cone `E_A`; §5 tables for the native readings). That is agreement at the tested resolutions, not a resolution-independent bound.

**X4 (the bare A-mode).** For finite `α`, `H_α` has exactly one negative eigenvalue `E_A(α)`. It is strictly increasing in `α` and maps `ℝ` onto `(−∞, 0)`. `H_F` has none.

*Proof.*
- **Existence.** On `span{1, g}` the form has matrix `[[0, −1], [−1, κ_g + α]]`, since `∫ f_g = −1` (the flux of `g` through the apex). Its determinant is `−1`, so there is always a negative direction.
- **At most one.** `H¹` has codimension one in `D(Q_α)`, and `q_F ≥ 0` on it.
- **Monotone.** `∂_α Q_α = |q|²`, and `q ≠ 0` on the A-mode.
- **Onto.** `Q_α[g] → −∞` as `α → −∞`, and `H_α → H_F` in norm-resolvent sense as `α → +∞`.

∎

Full-cone Ritz estimates (upper bounds; axisymmetric polynomials of degree `N` in `(r², h)` plus `g`, no cells):

| `N` | `α = −2` | `α = 0` | `α = 5` |
|---|---|---|---|
| 10 | −13.4893 | −1.00938 | −0.16363 |
| 14 | −13.5425 | −1.01301 | −0.16373 |
| 18 | −13.5586 | −1.01411 | −0.16377 |
| 22 | −13.5617 | −1.01432 | −0.16377 |

Convergence is slow but monotone. Two asymptotic regimes hold: `E_A ≈ −(αΩ)²` as `α → −∞` (within `0.5%` at `α = −5`), and `E_A ≈ −3/(πα)` as `α → +∞`.

On the actual 32 cells the negative Ritz value appears only once the constant field is in the span. Even then it is coarse: `−3.61` at `α = −2`.

**X5 (what internal terms can and cannot do).**
- **Domain, not spectrum.** For bounded `V`, `D(H_α + V) = D(H_α)`: the condition `p = αq` is preserved, and no bounded `V` turns `H_α` into `H_β`. Spectra are not preserved: bounded terms move `E_A`, and can remove its negativity.
- **Admissible class.** The protected objects are `α` and the reference form. Learned operators must be:
  1. **lifted whole.** A bounded native operator generally has nonzero apex entries in the enriched basis. The projector onto the constant field is the tested example. Freezing that row would forbid legitimate operators, and it would depend on the cutoff.
  2. **recomputed with the geometry.** Overlaps with `g` are recomputed whenever placement changes. `ApexChannel` carries a layout and quadrature fingerprint; stale channels are rejected.
  3. **norm-bounded uniformly under refinement.**
- **Why uniform bounds suffice (Schur complement).** On the enriched span, the Riesz representer `v_m` of the singular coefficient `q` has `‖v_m‖² = (G_ext⁻¹)_gg = 1/s_m`, with `s_m = ‖g − P_reg g‖²`. Imitating a shift `δα|q|²` by an ordinary operator therefore needs norm `|δα|/s_m`. On the full-cone basis `s_m` falls from `3.9·10⁻²` (`N = 2`) to `1.1·10⁻³` (`N = 22`), and `s_m → 0` once the regular span is dense in `L²`. A uniformly bounded internal family cannot masquerade as a fixed boundary change in the limit. It can in any one finite basis, so `α` is not identifiable from an arbitrary finite spectrum.
- **Not every existing formula qualifies.** A fixed finite matrix is bounded, but that gives no continuum bound and no uniformity. Polynomial `f(L)` is not covered by the bounded class. The supported class built from the principal operator is narrower than "any function of `H_α`": real polynomials `f(H_α)` of the degree the engine uses (`c₀ + c₁ H_α + c₂ H_α²` in the trainers; `build_hamiltonian`'s polynomial coefficients) and bounded lifted terms. A real polynomial of degree `k` is self-adjoint on `D(H_α^k) ⊂ D(H_α)`, which is a *smaller* domain, not the same one; what is preserved is the apex condition: its unitary group commutes with `H_α`, maps `D(H_α)` into itself, and so keeps `p = αq`. No claim is made for arbitrary (unbounded, non-polynomial) functions or for sums with other unbounded operators.
- **Mixing in the Friedrichs form kills the extension.** For any `c > 0`, `D(Q_α + c q_F) = H¹`, and on it the sum is `(1 + c) q_F`. Integration must declare `H_α` as the principal operator.
- **Dissipation.** A negative eigenvalue of `H_α` is compatible with unitary evolution `e^{−iτH_α}`. If `H_α` enters a damping term, positivity must be argued separately. The memory model's damping condition `K(z) ⪰ 0` must be checked on the whole augmented space, including the singular direction. A complex `α` (an absorbing apex) would be a different realization class.

**X6.**
- **(a) No angle.** `g` is rotation-invariant. On a rotation-symmetric layout, every sector that is not rotation-invariant is unchanged for all `α`. On the 4-ring × 8 layout these energies (`21.5904, 34.101, 49.92…`) are unchanged to `10⁻⁸`. Consistent with `[R-007]`.
- **(b) A length scale.** On the infinite cone, `x ↦ cx` sends `α ↦ α/c`. So a finite non-zero `α` sets a length. For `α < 0` the A-mode is apex-bound at length `≈ 1/(|α|Ω)`. The consequence for a port reading is [scale covariance of the apex response](scale-covariance-of-the-apex-response.md): the similar sector of radius `c` reproduces the unit sector only after `α ↦ α/c`, with time scaled by `c²` and damping by `1/c²`. Holding a finite `α` fixed is a different boundary condition.

**X7 (scope relative to the earlier `B_A` construction).**
- **Why earlier constructions miss it.** A point has zero `H¹` capacity. So every `H¹` construction (apex pinning, cell spans) stays at `α = ∞`; the chatgpt bundle's vanishing apex sequence proves this.
- **This does not reduce a general `B_A` to one functional.** Three objects must be kept apart:
  - `α`: the external boundary parameter;
  - `q`: the singular coefficient of a field;
  - `⟨e_A, u⟩`: overlap with the bare bound state.

  The constant field has `q = 0` but a nonzero A-overlap.
- **The resolvent correction is not one fixed projector.** It is `|G_ζ⟩⟨G_ζ̄|/(α − M(ζ))`: rank one, with a Green vector that depends on the spectral parameter `ζ`.
- **Honest scope.** This is one reference-dependent dynamical channel. Whether a domain's `A` has content beyond this channel is open.

## 3. Canon correspondence

Four statements stay separate:
1. `A` is supplied.
2. This apex realization is selected.
3. It is installed in the running dynamics.
4. The state's readings of the installed channel.

In the legacy configuration the engine has an `A` string (identity metadata) and its `H¹` form selects `α = ∞`; none of 1–4 holds for these dynamics. In the adopted configuration (`[R-038]`) a declared `ApexReference` supplies (1) and selects (2), `ObeliskSystem` installs it in `H_A` (3), and `a_status()["engaged"]` reports the state's readings of the installed channel (4: `E|q|²` and the non-cell intensity), as readings, not a verdict.

| Canon | This realization |
|---|---|
| `A` externally established | `α` is not fixed by the restricted field equation (X1–X2) |
| Changing `A` defines a different space | Distinct `α` give distinct operator domains. All finite `α` share the form domain `H¹ ∔ span{g}`. |
| Nothing inside selects or alters `A` | Bounded terms preserve `D(H_α)`. A uniformly bounded family cannot imitate a change of `α` under refinement (X5). |
| Nothing inside **evaluates** `A` | `A`'s consequences are observable (the bare `E_A` determines `α`, and readings depend on it). Per `[R-038]`, observing them does not authorize the optimizer to select `A`: nothing inside assigns `A` a value, fits it or changes it, and comparisons between declared values are sensitivity checks. |
| The apex designates `A`; not an operation | The only finite-dimensional free datum is at the apex, and it enters as a natural condition of the form |
| `L1` | Canon 3.1 (`[R-040]`): `L1 = 1` when `A` fixes the condition at the apex that defines the system's states, else `0`, and `L1 = 0` means no state. In this realization that condition is the declared self-adjoint boundary parameter, so any declared `apex_alpha`, including the declared Friedrichs value `α = ∞`, gives `L1 = 1`: `α = ∞` is one valid condition, not the absence of one. The legacy cell span (`reference=None`) also runs `α = ∞`. The model requires a fixed `A`. Every run has a fixed `A` and every run reads `L1 = 1`. `L1 = 0` is the conceptual case of no reference at all and never occurs in a run. `readout()["L1"]` reports `1` with the condition in force; `a_status()` reports the stages. |

## 4. Candidates (not claimed)

- **Bound-state share** (state-derived, `[R-037]`): `Tr(R Π_A)/Tr R`. Note that this is not the singular coefficient `q`.
- **Exterior apex channel.** The band of polar angles π/4 to π/2 has Neumann spectrum `0, 1.243, …`, and `1.243 > 3/4`, so its apex channel is also `(1, 1)` if the exterior is ever a field on `E`. The joint realizations form `U(2)`. Open.
- **Cylinder twin.** The apex maps to a face, so the twin has no isolated singular point. Structural only.

## 5. Native path (the engine consistency check)

[`apex_native.py`](../../engine/coherent_bridge/apex_native.py) carries an ordinary native preparation through `H_α` to an ordinary native readout. The example compares two systems that differ only in the external `α` (`−2` vs `+2`).

**Shared by both systems:**
- the preparation: a coherent amplitude along the native port of cell `(0.92, 0.80, 0)`;
- the readout: the native port of cell `(0.80, 0.55, π/8)`, in both quadratures;
- the damping: `γ = 0.5` on the whole enriched support;
- the noise: distributed native innovation `q = 0.05`;
- the bounded internal term: `V = 0.3 Σ_j |φ_j⟩⟨φ_j|` over the 32 base cells, lifted whole, with its norm checked in the physical metric.

`H_α` is the principal operator, in canon units (`L_scale = 1`). Its negative mode is not clipped, and the Friedrichs form is not added back.

**State and bridge convention.** The interior basis is: cells, then axisymmetric regular interior modes of degree `≤ N` (the constant among them), then `ĝ`.
- **Coordinates.** The cell block uses exactly the engine's Löwdin coordinates. The added directions are orthonormalized in the physical `L²` metric (Schur complement against the cell span). Only verified numerical null directions are dropped, and `ĝ` must stay at a positive distance from the regular span.
- **Bridge.** The added directions are interior-only. No exterior cell is attached to them, and the exterior-to-interior map is unchanged.
- **Ports and noise.** Native ports and native noise lift exactly into the cell block, since the profiles are orthogonal to the added directions. So `α` reaches a native reading only through the dynamics.
- **Intensity.** Cell intensities use the engine's Parseval effects. The intensity in the added directions is reported separately as `non_cell_intensity` (`≈ 0.30–0.36` here) and is never renormalized into cell probabilities. The ledger closes to `10⁻¹⁵`.
- **Full state.** The full enriched mean and covariance are propagated with the engine's own Van Loan step, checked positive semidefinite on the whole support.

**Result.** The `α`-difference of the native mean reading is nonzero and stable under refinement:

| layout | `N` | cutoff `(r₁, r₀)` | `E_A(−2)` | `Δy_Re(0.1)` | `Δy_Im(0.1)` | `Δy_Re(0.4)` | `Δy_Im(0.4)` |
|---|---|---|---|---|---|---|---|
| 32 cells | 10 | (0.45, 0.9) | −13.489 | −0.2898 | 0.6425 | 0.1738 | −0.5804 |
| 32 cells | 12 | (0.45, 0.9) | −13.535 | −0.2917 | 0.6432 | 0.1809 | −0.5797 |
| 32 cells | 12 | (0.2, 0.6) | −13.523 | −0.2913 | 0.6433 | 0.1795 | −0.5800 |
| 56 cells | 10 | (0.45, 0.9) | −13.500 | −0.2899 | 0.6423 | 0.1769 | −0.5828 |
| 56 cells | 12 | (0.45, 0.9) | −13.541 | −0.2922 | 0.6430 | 0.1811 | −0.5801 |
| 56 cells | 12 | (0.2, 0.6) | −13.534 | −0.2919 | 0.6431 | 0.1803 | −0.5803 |

The full table, including the N = 10 rows for the second cutoff, comes from `example_apex_native.py`. The `α`-induced covariance contribution at the port also agrees across layouts (`−0.0097` in both).

**Cells alone are not enough.** With only cells, the constant and `ĝ`, the same check fails the cutoff test: `E_A(−2) = −3.6` vs `−9.1` for the two cutoffs, against `≈ −13.56` in the continuum. The cell span cannot represent the smooth remainder near the apex. The interior resolution modes are what make the apex channel converge.

**Checks that pass:**
- **The cell-only path is the engine.** With no added direction, the path reproduces `ObeliskSystem.evolve` and `predict_port_reading` to `10⁻¹⁰`.
- **Native lifting is exact.** Ports and noise lift into the cell block exactly.
- **Native preparation.** It carries no apex-only component.
- **Damping is checked on the whole support.** Anti-damping placed only in the apex direction is rejected. A negative eigenvalue of `H_α` is not treated as a damping failure.
- **Bounds are enforced** in the physical metric.

**Absolute readings needed full angular resolution (resolved).** With axisymmetric interior modes only, absolute readings were not layout-converged:
- `y_Re` at `α = −2` was `0.034` on 32 cells and `0.145` on 56 cells;
- the port-intensity contrast flipped sign (`−0.074` vs `+0.026`).

Since `ΔI = 2 Re(β̄₋ Δβ) + |Δβ|² + Δv`, a converged `Δβ` and `Δv` does not make intensities or constitutive coactivities converge. The cause was that every non-axisymmetric part of the interior field was resolved by cells only.

[`apex_resolved.py`](../../engine/coherent_bridge/apex_resolved.py) adds every angular sector as interior-only regular modes, `r^n {cos, sin}(nθ) P_k(2r² − 1) P_l(2h − 1)` (`n ≤ M`, `k + l ≤ N`), which are smooth on the axis.
- **One quadrature for the whole Gram.** Every Gram entry (cells, modes, apex mode) is computed on a single product rule: Gauss in `D` and in `u = r/D`, trapezoid in `θ`, with cell–harmonic overlaps as FFT coefficients on the same grid. The Gram is therefore an exact quadrature Gram (PSD by construction), and its small eigenvalues are tested rather than presumed spurious.
- **Apex row.** The stiffness of the apex row uses the spherical-sector rule aligned with the cutoff's shells, which gives flux `−1` to `10⁻¹⁴`. The axis-aligned grid gave `−1.002`.
- **Unchanged.** Preparation, ports, noise sources, the bounded term and `α` are exactly those of §5.
- **Propagation** is in closed form in the eigenbasis of the normal generator `γI + i(H_α + V)`. It matches Van Loan to `10⁻¹⁰` (tested). **This closed form is valid only because the damping here is a multiple of the identity.** With constitutive damping `K(z)`, the generator `K(z) + iH_α` does not commute and is not normal. State-dependent feedback makes it time-dependent as well. Propagation must then go back through Van Loan (`ObeliskSystem.van_loan_step` / `step_with_transition`). `K(z) ⪰ 0` must also be checked on the whole enriched support, separately from the negative mode of `H_α`, which is a Hamiltonian property and not a damping failure. `ResolvedNativeSystem.propagate` accepts no `K`, so it cannot silently take that case.

**Retained representation.** `(M, N) = (8, 12)`, the smallest meeting the demonstrated accuracy. Rank about 1330; smallest kept Gram eigenvalue `3·10⁻¹¹`. Max absolute errors over `t = 0.1…0.4` ([`example_apex_resolved.py`](../../engine/coherent_bridge/example_apex_resolved.py)):

| check | `β` | `v` | `I` | coactivities | contrast `β` | contrast `I` | contrast coact. |
|---|---|---|---|---|---|---|---|
| layout (32 vs 56 cells) | 6.9e-4 | 4.1e-6 | 3.7e-4 | 1.0e-3 | 6.1e-4 | 3.8e-4 | 1.3e-3 |
| cutoff (0.2, 0.6) vs (0.45, 0.9) | 2.8e-4 | 1.6e-6 | 7.9e-5 | 7.2e-5 | 3.0e-4 | 8.1e-5 | 7.1e-5 |
| rank tol: keep every positive eigenvalue vs 1e-12 | 6.4e-4 | 1.3e-6 | 3.4e-4 | 1.0e-3 | 5.8e-4 | 4.3e-4 | 9.6e-4 |
| rank tol: 1e-14 vs 1e-12 | 3.4e-4 | 9.1e-7 | 2.0e-4 | 8.3e-4 | 2.1e-4 | 2.8e-4 | 7.6e-4 |
| resolution: (8, 12) vs (12, 14) | 1.2e-3 | 3.0e-6 | 6.6e-4 | 2.6e-3 | 1.2e-3 | 7.5e-4 | 2.7e-3 |

Reference magnitudes:
- **absolute:** `|β|` up to 0.37, `v` up to 0.032, `I` up to 0.16, coactivities up to 0.34;
- **contrasts:** `Δβ` up to 0.45, `ΔI` from 0.016 to 0.10.

**Error sources.**
- **Radial-height truncation dominates:** `N = 10` is `≈ 6·10⁻³` off in coactivities.
- **Angular order is not limiting:** `M = 10` vs `12` differs by `≤ 1.2·10⁻⁴`.
- **Rank tolerance:** `10⁻⁹` costs up to `6·10⁻³`, while `10⁻¹²`, `10⁻¹⁴` and keeping every positive eigenvalue agree to `≤ 10⁻³` on these observables. This is **observable robustness scoped to the reported checks** (this protocol, these layouts, resolutions and times): the readings do not depend on where the small eigenvalues are cut, and truncating early loses accuracy. It is not a proof that every computed eigenvalue near `10⁻¹⁷` is a physically resolved direction, and it is not established for other trajectories, observables or learned operators.

**The intensity contrast is now layout-stable**: `(−0.1037, −0.0177, +0.0221, +0.0159)` on 32 cells vs `(−0.1038, −0.0178, +0.0217, +0.0161)` on 56. So are the constitutive coactivities that would drive `z`.

**Covariance** stays positive on the whole support (min eigenvalue `≥ −7·10⁻¹⁹`), and `ĝ` is fully retained in every kept basis.

**Finding for the engine.** Under the resolved interior generator a large share of the intensity leaves the cell span. Reported as the fraction non-cell / total (process noise raises the total to `1.198` by `t = 0.4`, so it is not the initial unit intensity): at `α = −2` it is `0.58, 0.65, 0.42, 0.52` over `t = 0.1…0.4` on 32 cells and `0.49, 0.54, 0.35, 0.44` on 56 (at `α = +2`: `0.42–0.52` and `0.23–0.41`). The fraction is relative to each layout's cell span, so it differs between layouts. A cell-span compression cannot carry that part; it is what the earlier absolute readings were missing.

**What the two results establish, kept separate:**
1. **Native access.** A fixed external `α` changes an ordinary native reading through the dynamics. This is established both with axisymmetric resolution (§5 table) and with full resolution (contrast errors `≤ 2.7·10⁻³`).
2. **Absolute native predictions and quadratic readings.** These are established only with the full angular interior resolution, to the errors in the table above. That representation is now the engine's supported path (§7); the constitutive damping `K(z)` runs on it through the general Van Loan step.

## 6. Not established

- **The value of `α`.** Which `α` a domain's `A` corresponds to; this is an external semantic assignment. **`α` must be fixed by the domain's reference specification before any data are seen. It must never be fitted as a free parameter.** Fitting `α` to predictive loss would make `A` something the system selects, which `[R-001]` excludes. The `±2` values used throughout are sensitivity checks between two declared values, not a sweep to optimize over.
- **Predictive advantage.** None shown; no benchmark was run.
- **An `L3` realization.** None is introduced. `L1` and `L2` are now defined in canon 3.1 and 3.3 (`[R-040]`); this note supplies only the condition that `L1` refers to (the declared apex boundary parameter). The apex stages (supplied / selected / installed / engaged) are still reported as stages, and no `L1` value is computed by the code.
- **Error bounds.** Two errors are kept separate and neither is a universal bound. (i) *Resolved-space error:* the finite `(M, N)` representation against the continuum, measured in §5 (`≲ 3·10⁻³` on the reported observables). (ii) *Window-reduction error:* the engine's `window` subspace against that resolved space, measured in §7. Both are measurements on the documented protocols; neither bounds arbitrary trajectories, longer times, other observables or learned operators.
- **Prior art.** Extension parameters as data the dynamics cannot determine: Wald 1980; Ishibashi–Wald 2003; Horowitz–Marolf 1995; Allen–Kay–Ottewill 1996. Cone tips: Kay–Studer 1991. No prior use as a fixed axiom was found.

## 7. The adopted realization in the engine

**Configuration** ([`apex_engine.py`](../../engine/coherent_bridge/apex_engine.py), [`README_apex.md`](../../engine/coherent_bridge/README_apex.md)).
- `ApexReference(apex_alpha, provenance, resolution=(8, 12), cutoff=(0.45, 0.9), window=200, rank_tol=1e-12, quadrature=(64, 48, 128))`, frozen. `apex_alpha = inf` is the declared Friedrichs condition. `provenance` is required. It is never part of any learned parameter vector, and transfers between different declarations are refused.
- `ObeliskSystem(..., roughness_scale="none" or a number, reference=...)`. The reference needs fixed units: a scale read off `H_A`'s own spectrum would divide out the declared reference.
- The constitutive coupling is `memory_coupling` (historical name `alpha`, kept as an alias). It is not `apex_alpha`.

**State and lifting.** `z = (c, y)`: `c` the engine's Löwdin cell coordinates (exactly the legacy construction, recomputed on the resolved quadrature), `y` interior-only directions. Embedding `J = [I; 0]`. Native ports `J S e_j`, effects `J E_j Jᵀ` (summing to `P_c`), pair templates built from lifted vectors, native noise `J G Jᵀ`. Cell-coordinate inputs (ports, drives, `B_in`, `R_bg`, `D`) are accepted and lifted by `J`. Bridge: `W` carries the cell block balanced between interior and exterior rows, and the interior-only directions entirely in the interior rows (`Wᴴ W = Π`); `joint_generator` is `W H Wᴴ`.

**Intensity and instruments.** `activation()` reports cell intensities `Tr(R E_i)` and, separately, `non_cell_intensity = Tr(R (Π − P_c))` and `non_cell_fraction = non-cell / total`. `fire_cell` has an explicit interior outcome; `observe` and `predict_categorical` require the declared response to non-cell intensity. Nothing is redistributed among cells, and no exterior cell is invented.

**Memory basis.** An explicit `port_basis` always wins. Undeclared, the apex configuration uses the unnormalized effect vectors (`"effect"`, R-037 silence: activity `= Tr(R E_e)`); the legacy configuration keeps `"native"`. The same vectors drive endpoint activity, coactivity, templates, transport, the stability bound and, in the trainer, geometry, gradients, replay and equilibria. Zero endpoint activity forces zero field-induced write (one way only). Autonomous and field-induced forces stay separated (`force_decomposition`).

**Damping.** `K(z) = k₀ P_c + k_⊥ (Π − P_c) − Σ g(z_p) T_p`, block-diagonal, so `K ⪰ min(κ, k_⊥)` on the whole support (`kappa_full`; Lean `damping_floor`). Default `k_⊥ = k₀` (the legacy formula with `Π` the full support). The noisy-memory certificates assume `K = k₀ Π − gT` and refuse `k_⊥ ≠ k₀`; each records the model it was computed on. The negative eigenvalue of `H_A` is a Hamiltonian property, not a damping failure.

**Propagation.** The engine's general Van Loan step on `K(z) + iH` (non-commuting, complex Hermitian, Heun for evolving `z`), the same code as the legacy path. The closed-form propagation of `apex_resolved.py` (normal generators only) stays a verification reference. Stationary-noise references and equilibrium checks are recomputed on the enriched support; retention certificates keep their original assumptions.

**Principal operator and learned terms.** `H_A` (`self.L`, raw canon units). `build_hamiltonian` polynomials are real polynomials of `H_A` (the supported class of X5: their unitary groups keep the apex condition; arbitrary functions are not claimed); residuals are lifted whole and need a declared physical norm bound. The trainers learn `c₀ Π + c₁ H_A + c₂ H_A² + iωJ_θ` (`J_θ` computed on the resolved basis: rotations commute with `H_A` and annihilate the axisymmetric apex mode), with `A` outside `θ`. Learned bulk placement rebuilds the interior for the new cells under the same declaration.

**Transfers and saved state.** `adapt`/`refine_cells` transfer the whole enriched state through `T = ⟨f_new, f_old⟩` from one joint resolved Gram (physical metric), with erasure accounting; memory pairs keep their relationship or need a declared re-attachment (the existing guard; Lean `transfer_coactivity` gives the exact isometric case, not a general equivalence). `state_dict` / `from_state_dict` save and continue the complete state (field moments with cross-covariances, `z` and ledgers, mixture components) and refuse a mismatched reference, dimension or realization.

**Declared reduction, measured.** Native protocol of §5 through the engine's Van Loan path, against the full resolved space (dim 1327) on the 32 base cells, max absolute error over `t = 0.1…0.4` ([`example_apex_engine.py`](../../engine/coherent_bridge/example_apex_engine.py)):

| window | state dim | `β` | `I` | non-cell fraction |
|---|---|---|---|---|
| 120 | 152 | 3.9e-3 | 1.4e-3 | 1.4e-2 |
| 200 (default) | 232 | 1.9e-3 | 1.1e-3 | 1.2e-2 |
| 400 | 432 | 2.1e-4 | 6.6e-5 | 1.3e-3 |

On the small test fixture (two 4-cell rings, resolution `(3, 6)`, full space 205) the error falls from `5.3·10⁻²` (window 40) to `1.2·10⁻³` (80) and `3.4·10⁻⁴` (110). The window is part of the declared reference; claims at a stated accuracy must use a window whose measured error meets it. These numbers are the window-reduction error only (engine subspace vs the resolved space); the resolved space's own error against the continuum is the separate §5 budget, and the two add. Both are measured on these protocols, not bounds for arbitrary trajectories or learned operators.

**Central check.** Native preparation → `A`-dependent evolution with active constitutive memory → native readout; two declared `apex_alpha` values, everything else identical: the readings differ (`0.1798` vs `0.1932` in the example; tested in `test_apex_engine.py`), `z` moves and differs, the interior directions carry `≈ 35%` of the intensity, runtime and trainer replay agree to `10⁻¹⁰` (nll) and exactly in `z`, and the trainer's reverse-mode gradient matches finite differences to `5·10⁻⁶`.

## 8. Claim-to-proof-to-code map

| Guarantee used by the implementation | Status | Proof | Code / check |
|---|---|---|---|
| Apex extension: one free parameter, classification `p = αq` (Neumann cone, rim fixed to finite energy) | analytic, stated assumptions | X1–X2; Cheeger; Kirsten–Loya–Park | `apex_reference.py`; cap spectrum, sector tests |
| Closed form on `H¹ ∔ span{g}` | analytic | X3 | `resolved_matrices`; exact s-wave roots to `10⁻⁶` |
| Exactly one negative mode of bare `H_α` | analytic | X4 | full-cone Ritz tests |
| Reference preserved under admissible internal terms; imitation norm diverges | analytic (domain theorem; Schur identity) | X5 | residual bound in `build_hamiltonian`; Schur test |
| Lifted effects sum to `P_c`; intensity ledger closes | formal | `lift_parseval`, `lift_idempotent`, `ledger` | `activation()`; ledger test |
| Lifted port reads the compressed state | formal | `lifted_activity` | `native_port`, `port_vector` |
| Activation/write: zero activity ⇒ zero coactivity (one way) | formal | `silence_right`, `silence_left` | `force_decomposition`; silence test |
| Full-support damping floor `min(κ, k_⊥)` | formal | `damping_floor` | `generator`, `kappa_full`; damping test |
| Covariance positivity under a Gaussian step | formal | `step_posSemidef`; `CoherentMixture.joseph_posSemidef` | `van_loan_step` checks |
| Mixture aggregate moment `⪰ 0`, coactivity linear | formal | `aggregate_posSemidef`, `aggregate_coactivity` | `ConstitutiveCoherentMixture.step`; K = 1, K = 2 tests |
| Relationship-preserving transfer (isometric, carried = new ports) | formal | `transfer_coactivity` | `_check_relationship_transfer`; refinement test |
| Engine recovers the resolved reference; reduction error | numerical | — | `test_engine_recovers_the_resolved_reference`, `example_apex_engine.py` |
| Runtime = trainer replay; exact adjoint gradients | numerical | — | `test_trainer_gradient_replay_and_A_outside_theta` |
| Complete-state continuation | numerical (exact) | — | `test_complete_state_continuation` |

