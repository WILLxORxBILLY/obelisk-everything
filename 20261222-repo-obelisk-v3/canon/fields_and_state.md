# Fields, Probabilistic Framing, and State

Single canonical authority for the measure-first framing, the two fields and their shared boundary `Γ`, native cell density peaks, boundary-height pairing `(a, b)`, ordered moments (without a physical clock), configuration, trace, complete state, transition sufficiency, and agents. Citations like `geometry 3.4` refer to [`canon/geometry.md`](geometry.md).

## 1. Measure-first framing

**1.1 Measure-first organization.** `Foundational Stipulation` `[R-011]`
The fixed canonical geometry indexes a probabilistic organization `μ ∈ P(X_A)`, where `X_A` is a declared measurable space of possible configurations and relationships for the reference space indexed by `A`. The geometry is not defined as a container of moving particles.

**1.2 Joint structure first.** `Foundational Stipulation` `[R-011]` `[R-036]`
`μ` is a joint object carrying relationships across locations, not merely one-point marginals or pointwise densities. Spatial marginals and smoothed densities are derived by first declaring, for each configuration `X`, a spatial measure `ξ_X` on the reference geometry, then averaging it under `μ`: `ξ̄(U) = ∫ ξ_X(U) μ(dX)`. A spatial density `dξ̄/dλ` exists when `ξ̄` is absolutely continuous with respect to a spatial reference measure `λ`. (`μ` lives on `X_A`, not on space, so `dμ/dλ` itself is not defined.) Such projections generally discard higher-order joint structure.

**1.3 One-distinction bootstrap.** `Foundational Stipulation` `[R-016]`
A probabilistic description may begin from one distinction.

**1.4 Asymmetries as signals.** `Foundational Stipulation` `[R-012]`
Symmetry is the substrate; asymmetries relative to the fixed geometric reference carry signal.

## 2. Two fields and one shared boundary

**2.1 Two distinct fields.** `Foundational Stipulation` `[R-003]` `[R-009]`
Each reference space has two distinct fields: the **interior field** (historically *factspace*) and the **exterior field** (historically *expressionspace*). Each has its own dynamics; neither is assumed passive, static, or reducible to a scalar point-value or PDE.

**2.2 Interior domain `I`.** `Definition`
`I = { (r, θ, h) : 0 ≤ h < 1, 0 ≤ r < 1 - h }`: the points of `C` strictly inside the conical surface and below the apex. Points of `I` are not exterior sites and not cells.

**2.3 Domain association.** `Foundational Stipulation` `[R-009]`
The interior field is associated with `I`, and the exterior field is associated with the cell domain `E` (`geometry 3.4`). Neither field is associated with non-cell exterior sites (`r > 1`).

**2.4 Fixed cells, no content.** `Foundational Stipulation` `[R-004]` `[R-009]`
Cells are fixed admissible locations (`geometry 3.4`). What is expressed at a cell may change; cells do not move and do not hold "content".

**2.5 Unactivated cells do not write.** `Foundational Stipulation` `[R-026]` `[R-030]`
In exterior-to-interior coupling realizations, unactivated exterior cells do not perform work on or write to the interior field.

**2.6 Shared conical boundary `Γ`.** `Definition`
`Γ = { (r, θ, h) : r = 1 - h, 0 ≤ h ≤ 1 }` (the conical surface of `geometry 2.2`, including the apex).

**2.7 Where the two domains meet.** `Derived Theorem`
1. `C = I ⊔ Γ` (disjoint union).
2. `I ∩ E = ∅`, and `E ∩ C = Γ₀ = { p ∈ E : d(p) = 0 }`.
3. Every point of `Γ₀` is a limit of `I`; the apex belongs to neither `I` nor `E` and is a limit of both.
4. No cell with `d > 0` is a limit of `I`, and no point of `I` is a limit of `E`.

*Proof.* Strict inequalities `r < 1 - h` (on `I`) and `r > 1 - h` (on `E \ Γ₀`) are open conditions; `r = 1 - h` with `h < 1` is the sole shared locus. As `h → 1⁻`, `(0, θ, h) ∈ I` and `(1 - h, θ, h) ∈ E` both converge to the apex. ∎

**2.8 One shared boundary.** `Foundational Stipulation` `[R-009]`
`I` and `E` are geometrically adjacent along the single shared surface `Γ`. Geometric adjacency does not stipulate boundary regularity, traces, or a specific dynamical coupling law across `Γ`.

**2.9 `T_c` is not a two-sided symmetry of admissibility.** `Corollary`
For `0 < c < 1`, `T_c` (`geometry 4.2`) maps `Γ → Γ`, `I → I`, and `E → E`, but an exterior site `(r, θ, h)` has `T_c(r, θ, h) ∈ E` iff `r ≤ 1/c`. Hence non-cell exterior sites with `1 < r ≤ 1/c` map into `E`, and `T_c` is not a bijective self-symmetry of `E`.

**2.10 Cell density peaks at the axle's projected ends.** `Foundational Stipulation` `[R-033]` `[R-034]`
Each cell `P` has a **native density profile** `p_P` on the interior, with amplitude `φ_P = √p_P`. It obeys:
1. **Peaks.** Its two designated highest-density spots are the vertical projections of the axle's two ends (`geometry 5.2–5.4`): `P_v = π_v(P)` and `P_r = π_v(Φ(P))`, at the cell's own `θ`.
2. **Partner role.** The interior partner `Φ(P)` enters the volumetric construction through the inward direction `Φ(P) - M` and its length `d/√2` (`geometry 5.4`), which set the profile's inward extent and shape. `Φ(P)` is not itself a designated peak.
3. **Regularity.** `φ_P` is continuous on the closed interior and has finite gradient energy (for example `φ_P ∈ H¹(I) ∩ C(cl I)`). The peaks on `Γ` are values of that continuous extension, so boundary conditions must permit nonzero values at `P_r` and `P_v`. Overlaps and stiffness are computed from the bulk profile with the volume measure `r dr dθ dh`.
4. **Scope of the rule.** The peak rule applies to native profiles. It does not apply to Gram-orthonormalized modes or to the combined evolving field, whose maxima can move by mixing and interference. The heights `a, b` do not fix the two peaks' relative strengths.

## 3. Boundary-height pairing `(a, b)`

**3.1 Height pair `(a, b)`.** `Definition`
For a cell `P = (r, θ, h) ∈ E` with setpoints `P_r = (1 - h, θ, h)` and `P_v = (r, θ, 1 - r)` (`geometry 3.1`), define `a = h` (radial setpoint height) and `b = 1 - r` (vertical setpoint height).

**3.2 Pairing theorem.** `Derived Theorem`
1. `(r, h) ↦ (a, b) = (h, 1 - r)` is a bijection from `{ (r, h) : 0 ≤ h < 1, 1 - h ≤ r ≤ 1 }` onto `{ (a, b) : 0 ≤ b ≤ a < 1 }`, with inverse `(r, h) = (1 - b, a)`.
2. Every cell uniquely determines `(a, b, θ)` with `P_r = (1 - a, θ, a) ∈ Γ₀` and `P_v = (1 - b, θ, b) ∈ Γ₀`, and vice versa.
3. Both arm lengths equal `d = a - b`, with `a = b ⇔ d = 0 ⇔ P ∈ Γ₀`.

*Proof.* `0 ≤ h < 1 ⇔ 0 ≤ a < 1`; `1 - h ≤ r ≤ 1 ⇔ 1 - a ≤ 1 - b ≤ 1 ⇔ 0 ≤ b ≤ a`; `d = r + h - 1 = (1 - b) + a - 1 = a - b`. ∎

**3.3 Pairing boundary cases.** `Boundary / Edge Case`
`b = 0 ⇔ r = 1` (`P_v` on base rim); `a = 0 ⇒ b = 0` (`P = P_r = P_v` on base rim); `a < 1` always (neither setpoint reaches the apex).

## 4. Ordered moments, configuration, trace, complete state, and agents

**4.1 Ordered moments and indexing to classical time.** `Foundational Stipulation` `[R-019]` `[R-031]` `[R-032]` `[R-036]`
Moments carry a foundational ordering `t' < t` ("earlier than") without imposing a single fixed law of motion on the geometry. With the coherent polar bridge (`e^{-iτK} W = W e^{-iτ√G}`), moments `t` may be indexed directly to classical time, carrying the paired interior–exterior state across successive classical timestamps and elapsed intervals `Δt = t - t'`. The bridge's evolution parameter is written `τ`; `s` is reserved for the geometric scale coordinate (`geometry 4.1`). (Chronological moments `t` remain distinct from statistical moments `E[Zⁿ]`.)

**4.2 Configuration.** `Definition`
The **configuration** `Cfg(X)` at a moment specifies what is expressed where relative to the fixed canonical geometry. It may encode multi-location relationships across both fields and need not be fully observable or dynamically sufficient alone.

**4.3 Historical trace.** `Definition`
The **trace** at a moment is whatever earlier moments leave behind that may affect subsequent transitions.

**4.4 Complete state and transition sufficiency.** `Foundational Stipulation` `[R-019]` `[R-021]`
The **complete state** `X` at a moment is whatever subsequent transitions depend on. Configuration and trace are parts of `X` (not necessarily its only parts), and two states may share `Cfg(X)` while differing in trace. Given `X`, earlier history contributes nothing further to subsequent transitions (deterministic or stochastic).

**4.5 Trace and geometric gap.** `Foundational Stipulation` `[R-019]`
Trace may influence transitions and subsequent configurations, but the instantaneous geometric gap `G` (`measurement 2.4`) takes `Cfg(X)` directly and does not take historical trace as a separate direct argument.

**4.6 Agent.** `Definition`
An **agent** is whatever drives expression toward a target pattern and restores it when disturbed. An agent is not a cell or a set of cells, and its target pattern is conceptually distinct from `A`.

**4.7 Stochastic indivisibility of the two-cell reading.** `Derived Theorem` `[R-031]` `[R-032]` `[R-049]`
In the declared coherent polar bridge on two footprints with overlap Gram matrix `[[1, 1/2], [1/2, 1]]`, put `τ_* = π/[2(√(3/2) − √(1/2))]`. The conditional exterior transition matrix has identical columns `(1/2, 1/2)` at `τ_*` and swapped unit columns at `2τ_*`. Rank rises from one to two, so no stochastic transition on that midpoint reading alone can produce the return reading for both preparations. The complete state retains the relative phase. [Construction and proof](../theory/dynamics/coherent-polar-bridge.md#5-barandes-stochastic-indivisibility--canons-stateconfiguration-split)

## Scope table (what is NOT stipulated here)

| Topic | Status in `canon/fields_and_state.md` | Where it lives |
|---|---|---|
| Reciprocal cast-footprint coupling & constraint-field equations (`B = -1/7`, `H_int`, `H_ext`) | Candidate dynamical law (`[R-006]`, `[R-025]`, `[R-030]`) | [`theory/dynamics/constraint-field.md`](../theory/dynamics/constraint-field.md) |
| Coherent polar bridge (`B = Q√G`, non-invertible Ising symmetry `N² = I + η`, observation commutant rule, application-level time calibration `Δt ↦ τ`) | Candidate dynamical law (`[R-031]`) | [`theory/dynamics/coherent-polar-bridge.md`](../theory/dynamics/coherent-polar-bridge.md) |
| Polarity readout/determination loop & 3-site frustration/holonomy | Candidate dynamical structure (`[R-020]`) | [`theory/dynamics/order3-contextuality-holonomy.md`](../theory/dynamics/order3-contextuality-holonomy.md) |
| Epistemology/ontology interpretation of exterior/interior | Candidate lens (`[R-018]`, `[R-023]`) | `theory/lenses/` |
| Regularity (continuity, PDEs, boundary traces, probability interpretation: stochasticity vs epistemic vs ensemble), except the native cell profile's continuity and finite energy (2.10) | Open to domain realizations | `theory/` and `lab/` |
| Native profile family, widths, angular extent, relative peak strengths, taper, normalization, `d → 0` treatment | Model choices (`[R-034]`) | [`theory/dynamics/native-cell-profiles.md`](../theory/dynamics/native-cell-profiles.md), `engine/coherent_bridge/` |
| `S`, `G`, `L1`, `L2`, `L3`, reading-validity categories | Defined separately | [`canon/measurement.md`](measurement.md) |
