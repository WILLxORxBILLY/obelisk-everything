# Measurement, Operativity, and Dynamism

Single canonical authority for the four separated objects of measurement, enclosing region `S`, geometric gap `G`, `L1` operativity, the adopted forms of `L2` and `L3`, the primary pair `(L2, L3)`, headline dynamism `D`, observation operations `M_φ`, and reading-validity categories. Rival and historical candidates (`L2_ext`, `L2_occ`, `L3_geom`, `D_G`, `R_G`, `V_product`) live in [`theory/measurement-candidates.md`](../theory/measurement-candidates.md) per `[R-030]`.

## 1. Four objects of measurement

**1.1 Four separated objects.** `Foundational Stipulation` `[R-013]` `[R-019]`
Four objects are distinguished and never collapsed into one another:
1. **Structural organization:** a property of a configuration, complete state, or declared probability distribution (does not require chronological time).
2. **Observation:** a specified method `M_φ` (operator, functional, or kernel, with optional orientation `φ`) of obtaining information about that organization.
3. **Temporal comparison:** a relationship between quantities evaluated at distinct ordered moments `t' < t`.
4. **Statistical reliability:** identifiability, finite-sample uncertainty, noise sensitivity, regime stability, and predictive usefulness.

## 2. Enclosing region `S` and instantaneous geometric gap `G`

**2.1 Enclosing region `S`.** `Definition`
For a configuration `Cfg(X)` (`fields_and_state 4.2`), `S(Cfg(X))` denotes an enclosing geometric region determined from `Cfg(X)` by a separately declared drawing rule. The direct argument is `Cfg(X)`, not historical trace (`fields_and_state 4.5`).

**2.2 Admissibility requirements on `S`.** `Foundational Stipulation` `[R-001]` `[R-013]`
Every enclosing region `S` satisfies:
1. `C ⊆ S`;
2. `S` lies within the height band `0 ≤ h ≤ 1`;
3. `S` is measurable under 3D Euclidean volume `vol` (`r dr dθ dh`);
4. `vol(S) < ∞`.

No outer bound `S ⊆ { r ≤ 1 }` and no universal upper bound on `vol(S)` are stipulated here.

**2.3 Cone volume.** `Corollary`
`vol(C) = π/3` (`geometry 5.1`).

**2.4 Instantaneous geometric gap `G`.** `Definition`
`G(X) = vol(S(Cfg(X))) - π/3`.

**2.5 Nonnegativity of `G`.** `Derived Theorem`
1. `G(X) = vol(S(Cfg(X)) \ C) ≥ 0`.
2. `G(X) = 0` iff `vol(S(Cfg(X)) \ C) = 0` (which does not force `S = C` as sets; a zero-volume point outside `C` leaves `G = 0`).

*Proof.* Since `C` is closed and bounded, `C ⊆ S`, and `vol(S) < ∞`, additivity gives `vol(S) = vol(C) + vol(S \ C)`, so `G(X) = vol(S \ C) ≥ 0`. ∎

## 3. `L1`, `L2`, `L3`, the primary pair, and headline dynamism `D`

**3.1 `L1` operativity.** `Foundational Stipulation` `[R-040]`
`L1 ∈ {0, 1}`. `L1` is `1` when `A` fixes the condition at the apex that defines the system's states, and `0` when it does not. When `L1 = 0` the system has no state, so `L2` and `L3` have no value. How a realization fixes that condition is not stipulated here (the engine's selected realization is `[R-038]`, `geometry` scope table).

**3.2 Closed-span operativity for two-endpoint comparisons.** `Foundational Stipulation` `[R-019]`
Whenever a two-endpoint temporal comparison at `t' < t` requires continuous operativity, `L1 = 1` must hold across the entire closed span `[t', t]`, including the earlier endpoint `t'` even if the window is conventionally written `(t', t]`. Instantaneous readings require no temporal window.

**3.3 Role of `L2`.** `Foundational Stipulation` `[R-013]` `[R-030]` `[R-035]` `[R-039]` `[R-040]` `[R-041]` `[R-046]`
For a system state `X`, `L2` is the system's total excitation above rest as a fraction of its fixed, finite, positive total excitation capacity:

`L2(X) = Q_used(X) / Q_capacity`,  `0 ≤ Q_used(X) ≤ Q_capacity`.

`Q_used(X) = η = Tr(R)` is the state's total excitation amount in the declared application units of the activation matrix `R` (`fields_and_state`). `Q_capacity = Q⋆ > 0` is a fixed, finite, positive rating declared with the same whole system; it is not Hilbert-space dimension, cell count, or an interior `window`. When `η > Q⋆`, read `Q_used = Q⋆` so `L2 = 1`. `L2` is `0` at rest and `1` at full capacity. A change of numerical representation does not change the system's capacity or the meaning of its excitation measure. `L2` is undefined when `L1 = 0`. Without a declared `Q⋆`, `L2` is Underspecified / Missing-input (5.2).

**3.4 Role of `L3`.** `Foundational Stipulation` `[R-013]` `[R-030]` `[R-035]` `[R-040]` `[R-042]` `[R-045]` `[R-046]` `[R-049]`
For a system state `X`, `L3` in `[0, 1]` measures the loss of active coherent organization—counting stasis (inability to change under the dynamics), disorder (noise), and spatial fragmentation into separate pieces. `L3` approaches `0` for an unbroken, coherent state actively evolving across the space, and `1` when the state is stationary, completely disordered, or broken into disconnected pieces. A change of numerical representation does not change its meaning or scale. Its functional form is

`1 − L3(X) = m_dyn(ρ) · p_pur(ρ) · κ_conn(p_X) ∈ [0, 1]`,

with `ρ = R / η` when `η > 0`, and the three factors kept separately readable beside `L3`:
1. **Motion** `m_dyn(ρ) = 1 − exp(−C_H(ρ))`, where `C_H(ρ) = S(𝒟_H(ρ)) − S(ρ)` is relative-entropy coherence across the eigenspaces of the **running** Hermitian generator `H` (the generator the system is evolving under). `m_dyn = 0` iff `[H, ρ] = 0`.
2. **Purity** `p_pur(ρ) = exp(−S(ρ))`, with `S` the von Neumann entropy.
3. **Connectivity** `κ_conn(p_X) = λ_max(Cov_{p_X}) · μ₁(p_X)`, where `p_X` is the normalized interior spatial density, `Cov_{p_X}` its spatial covariance, and `μ₁(p_X)` the infimum of `∫_I |∇f|² p_X dV / ∫_I |f|² p_X dV` over finite-energy mean-zero functions with positive denominator. It is zero when a nonconstant mean-zero componentwise constant function has zero energy. Angular–radial Galerkin with finite-energy trial functions approximates this continuum quantity.

`L3` is undefined when `L1 = 0` and has no value when `L2 = 0`.

**3.5 Primary pair `(L2, L3)` and headline dynamism `D`.** `Foundational Stipulation` `[R-013]` `[R-030]` `[R-042]` `[R-046]`
Excitation (`L2`) and structural loss (`L3`) remain distinct, so the ordered pair `(L2, L3)` stays primary because a single number cannot tell rest (`L2 = 0`) from full-power stasis, disorder, or fragmentation (`L3 = 1`). The single headline dynamism reading is `D(X) = L2(X) · (1 − L3(X))` in `[0, 1]`, undefined when `L1 = 0` and `0` when `L2 = 0`. With declared `Q⋆` and `η > 0`, `D` is a concrete number the system can read.

**3.6 One-bit setpoint ledger in the qubit realization.** `Derived Theorem` `[R-022]` `[R-049]`
For the setpoint qubit with radial bias `D_r = 1 − a` and Bloch radius `r = 1 − b`, put `f(u) = 1 − h₂((1 + u)/2)` with binary entropy in bits. Full radial dephasing partitions one bit into returned information `f(D_r)`, lost coherence `f(r) − f(D_r)`, and mixedness `1 − f(r)`. The terms are nonnegative and sum to one. This ledger applies to the declared qubit realization. [Definitions and derivation](../theory/lenses/setpoint-coherence-ledger.md)

## 4. Observation operations and temporal differences

**4.1 Observation operation `M_φ`.** `Definition`
A probability-native observation on a joint law `μ ∈ P(X_A)` is specified by a declared operator, functional, or kernel `M_φ` with optional orientation `φ`. The joint law, observation operation, population statistic, and finite-sample estimator are kept distinct.

**4.2 Forward difference `ΔQ`.** `Definition`
For any numerical instantaneous quantity `Q` and ordered moments `t' < t`, the forward difference is `ΔQ(t', t) = Q(t) - Q(t')`.

**4.3 Two-port full-pair overhead, onset, and damping wall.** `Foundational Stipulation` `[R-043]` `[R-044]` `[R-047]` `[R-048]`
At the stationary calibrated point, equal allocation, the local Fisher-information overhead of the two-port record that keeps both contrast and total, against the best single direction in the whole space, is strictly below `η² + 2` on every finite instance. If `R*(η)` is the supremum of that ratio over admissible finite-dimensional configurations of spectral diameter at most `η`, then `lim (R*(η) − η²) = 2`. Every bound `R ≤ η² + C` with `C < 2` eventually fails, already in three modes. The coefficient `−4√2/η` belongs to one exhibited branch and is not the next term of `R*`. Keeping the total changes the leading worst-case coefficient from `(3 + 2√2)/4` to `1` and does not remove the quadratic cost. This is the asymptotic reading count for efficient estimation near the calibrated value, not a finite-sample error bound. On at most two spectral levels the ratio is at most `1 + η²`. In every finite dimension, at $g = 0$, both the contrast-only ratio and the full-pair ratio are at most `1 + η²` for every complex port when `0 ≤ η ≤ 2√2`, and the opposite-endpoint pair attains both. That bound is a theorem ([`theory/acquisition/small-gap-ratio.md`](../theory/acquisition/small-gap-ratio.md)), not a further stipulation. The same interval carries the floor `λ_min(X) ≤ −1/√(1+η²)` ([`theory/acquisition/negative-eigenvalue-floor.md`](../theory/acquisition/negative-eigenvalue-floor.md)). Dimension three has a separate direct argument ([`theory/acquisition/three-mode-threshold.md`](../theory/acquisition/three-mode-threshold.md)). Above threshold (`δ = η² − 8 ↓ 0`), the unrestricted excess over `1 + η²` has sharp leading quadratic onset `δ²/384` for contrast-only and `δ²/784` for the full pair in every finite dimension, attained by three-mode rays ([`theory/acquisition/sharp-unrestricted-onset.md`](../theory/acquisition/sharp-unrestricted-onset.md), reviewed in [`reviews/20261124-sharp-acquisition-closeout.md`](../reviews/20261124-sharp-acquisition-closeout.md)). At spectral diameter `η = 3`, the four-mode and three-mode full-pair maxima coincide exactly: `F₄(3) = F₃(3) = Q*` (`10.001174053854020 < Q* < 10.001174053854021`), attained uniquely by the stationary three-mode generator with an unused fourth eigenline anywhere in `[−3/2, 3/2]` ([`theory/acquisition/eta3-four-mode-equality.md`](../theory/acquisition/eta3-four-mode-equality.md), independently audited in [`reviews/20261124-eta3-four-mode-equality-audit.md`](../reviews/20261124-eta3-four-mode-equality-audit.md)). At the damping wall (`g ↑ k₀`), every fixed finite-dimensional admissible Hamiltonian, every readout, and every detector noise ratio satisfies the dimension-free contrast-only bound `limsup_{g ↑ k₀} 𝓛(g) ≤ 5(1 + η²)` ([`theory/acquisition/coactivity-overhead-bound.md`](../theory/acquisition/coactivity-overhead-bound.md) Theorem 4l, audited in [`reports/20261124-damping-wall-audit.md`](../reports/20261124-damping-wall-audit.md)). The full-pair ceiling proof is [`theory/acquisition/full-pair-ceiling.md`](../theory/acquisition/full-pair-ceiling.md). Lean checks the scalar sandwich, the branch limit, the coefficient comparison, the damping-wall soft-mode algebraic identity, and finite-dimensional operator steps for the calibrated threshold and full-pair ceiling. The resolvent identification, the polynomial sign charts, and the rational interval certificates stay with the Python checkers.

## 5. Reading-validity categories

**5.1 Applicability by measurement type.** `Foundational Stipulation` `[R-019]`
Applicability is governed by measurement type; no numerical value may be fabricated for an unevaluable observation.

**5.2 Five validity categories.** `Definition`
1. **Absent:** the required reference `A` has not been supplied.
2. **Inoperative:** `A` is supplied, but `L1 = 0` at a required instance (or anywhere in `[t', t]` for a continuous-operativity two-endpoint comparison). There is no state to read (3.1). Distinct from numerical `0`.
3. **Underspecified / Missing-input:** a domain condition or required input is missing (e.g., `t' ≥ t`, undeclared drawing rule for `S`, missing `M_φ`, missing endpoint values).
4. **Unsigned:** a signed candidate cannot be assigned a sign because a required input is unavailable. Distinct from numerical `0`.
5. **Valid numerical zero:** an otherwise valid reading whose evaluated value is legitimately `0`.

## Scope table (what is NOT stipulated here)

| Topic | Status in `canon/measurement.md` | Where it lives |
|---|---|---|
| Named candidates `L2_ext`, `L3_geom = G`, `D_G`, `R_G = n(D_G)`, `V_product = L2 × R_G` | Moved out of canon (`[R-030]`) | [`theory/measurement-candidates.md`](../theory/measurement-candidates.md) |
| `L2` state activation `I_i = Tr(R E_i)` (it replaces the external gate `B diag(α)`, `[R-037]`), retired `L3` departure wording `[R-008]` (*"if that departure is zero there is no state"*, superseded as `L3`'s role by `[R-042]`; geometric cell departure `d = a - b` stays canonical in [`canon/geometry.md`](geometry.md) 3.6), and non-adopted `L3` candidates (`L3_geom`, occupancy, …) | Research candidates and historical departure notes (`[R-035]`, `[R-037]`, `[R-042]`); adopted `L2`/`L3` forms are 3.3–3.4 (`[R-046]`) | [`theory/measurement-candidates.md`](../theory/measurement-candidates.md), [`theory/lenses/l2-l3-activation-and-departure.md`](../theory/lenses/l2-l3-activation-and-departure.md), [`theory/lenses/l2-l3-realization-audit.md`](../theory/lenses/l2-l3-realization-audit.md) |
| Domain selection of the vertical setpoint and meridian–Shannon binding | Open to declared realizations (`[R-022]`); §3.6 records the conditional qubit identity | [Binding and interior obstruction](../theory/lenses/shannon-binding-and-interior-obstruction.md) |
| Per-domain ML mapping into `(r, θ, h)` | Engineering protocol (`[R-027]`) | `engine/learned_map/` |
| Statistical significance tests, circular tests, stopping rules | Experiment-level protocol | `lab/` |
| Calibrated overhead at $g = 0$ through `η = 2√2` in every finite dimension | Proved theorem at $g = 0$ ([`theory/acquisition/small-gap-ratio.md`](../theory/acquisition/small-gap-ratio.md), [`theory/acquisition/negative-eigenvalue-floor.md`](../theory/acquisition/negative-eigenvalue-floor.md)), not a further stipulation (`[R-044]` settled three modes). Both ratios are at most `1 + η²`, attained at the opposite endpoints. The floor is `λ_min(X) ≤ −1/√(1+η²)` | [`theory/acquisition/small-gap-ratio.md`](../theory/acquisition/small-gap-ratio.md), [`theory/acquisition/negative-eigenvalue-floor.md`](../theory/acquisition/negative-eigenvalue-floor.md) |
| Adopted operable forms (`Q_used = η`, declared `Q⋆`, `L3 = L3_mpc` vs running `H`, live `D`) | Adopted into 3.3–3.5 (`[R-046]`; prepared by `[R-045]`) | [`theory/dynamics/operable-dynamism-loop.md`](../theory/dynamics/operable-dynamism-loop.md), engine `ObeliskSystem(excitation_capacity=Q⋆)` |
