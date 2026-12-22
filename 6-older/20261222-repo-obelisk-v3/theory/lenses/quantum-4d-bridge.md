---
title: Quantum 4D Hermitian Lift (Mapping A <-> Mapping B Bridge)
status: lens
layer: lens
sources:
  - lean/Lenses/QubitChart.lean
  - lean/Mathlib/StokesMatrix.lean
  - lean/Mathlib/Folds.lean
  - lean/Mathlib/FortyFive.lean
  - canon/rulings.jsonl#R-030
  - engine/quantum/
breaks_ceilings:
  - 1bit-projection-ceiling
  - 45deg-non-advantage-without-dynamics
---

# Quantum 4D Hermitian Lift (Mapping A ↔ Mapping B Bridge)

Per `[R-030]`, [`canon/geometry.md`](../../canon/geometry.md) remains strictly on the universal 3D canonical cone with zero quantum stipulations. This lens establishes the exact mathematical bridge between Obelisk's 3D cone coordinates and a 2-level quantum system (qubit) via the 4D real vector space of `2 × 2` Hermitian matrices `H_2(ℂ) ≅ ℝ^{1,3}`.

## 1. The 4D parent object: positive semidefinite cone in `H_2(ℂ)`

Every `2 × 2` Hermitian matrix `M ∈ H_2(ℂ)` is uniquely parameterized by four real numbers `(t, x, y, z) ∈ ℝ^{1,3}`:

`M = [[t + z, x - i y], [x + i y, t - z]] = t·I + x·σ_x + y·σ_y + z·σ_z`,

with Lorentz-signature determinant:

`det(M) = t² - (x² + y² + z²)`.

The cone of positive semidefinite matrices `{ M ≽ 0 }` is **exactly** the future causal light cone `t ≥ √(x² + y² + z²)`, which has a **45° half-angle** in the common Euclidean unit scale (`t` vs `‖v‖`). Normalized density matrices (`Tr(M) = 1`) sit on the `t = 1/2` slice (the Bloch ball `‖v‖ ≤ 1/2`, or with rescaled Pauli coordinates `ρ = (I + r·σ)/2`, `‖r‖ ≤ 1`). *(Scope warning: this Lorentz-cone correspondence is a representation of unnormalized 2-level states, not a reason to start Obelisk from a qubit.)*

### Exponential-Law KL Identity & Contraction No-Go
Let `D = 1 - h`, `q_E` be normalized cylindrical-volume measure on `0 < D < r < 1`, `q_I` be normalized cylindrical-volume measure on the interior `0 < r < D < 1`, and `ℓ = log(r/D)` (distinct from the canon scale coordinate `-log D`). Because the swap `Φ` has volume Jacobian `D/r = e^{-ℓ}` and `vol(E) = 2 vol(I)`:
`D(Φ_* μ ‖ q_I) = D(μ ‖ q_E) + E_μ[ℓ] - log 2 ≥ 0`,
with equality when `Φ_* μ = q_I`, and tilted family `D(μ ‖ q_E) + λ E_μ[ℓ] ≥ log(1 + λ)` (`λ > -1`, for `μ` with finite `E_μ[|ℓ|]`). Separately, no probability on the strict cell domain `(0, 1]` can be contraction-invariant: `R =_d c R` (`0 < c < 1`, `0 < R ≤ 1`) forces `E[R] = 0` (excluding unforced invariant laws, not driven or constitutive state `z`).

## 2. Exact unification of Mapping A and Mapping B

In `obelisk-v2`, two distinct 3D qubit charts appeared independently. Both are **exact 3D shadows** of the same 4D object `H_2(ℂ)`:

| Chart | Identification with `(r, θ, h)` (with `D = 1 - h`) | Physical meaning of `d = r - D` | What is fixed / projected out |
|---|---|---|---|
| **Mapping A** (`lean/Lenses/QubitChart.lean`, `StokesMatrix.lean`) | `D = 1 - h = |ρ_00 - ρ_11|` (or purity radius), `r = ‖r_Bloch‖`, `θ = arg(ρ_01)` | `r² - D² = 4|ρ_01|² = -det(M_slice)` (off-diagonal coherence magnitude!) | Global phase. The cone surface `Γ` (`r = D`) holds exactly the coherence-free (diagonal) states; the open cone interior `r < D` represents no state under this chart, since `x² + y² = r² − D²` would be negative; the exterior `r > D` carries nonzero off-diagonal coherence. |
| **Mapping B** (`Stokes` / `FortyFive.lean` rotated basis) | `45°` basis rotation `R(π/4)` swapping diagonal population difference `Z` and coherent amplitude `X` | `d = 0` is the `45°` balanced-superposition / unbiased-measurement locus; `P_r` and `P_v` read complementary `Z` and `X` components. | Choice of `Y`-phase slice (if truncated to 3D `Re(ρ)`). |

### Exact determinant / coherence identity (verified in `engine/quantum/`)

For a qubit state with Bloch vector `(x, y, z)`, let `r_⊥ = √(x² + y²) = 2|ρ_01|` and `R = √(x² + y² + z²)`. Mapping the radial coordinate to total Bloch radius `r = R` and apex-depth to population bias `D = |z|` yields:

`4|ρ_01|² = r² - D² = (r - D)(r + D) = d · (r + D)`.

Thus:
- `d = 0 ⇔ |ρ_01| = 0` (purely classical/diagonal density matrix on the cone surface `Γ`);
- `d > 0 ⇔ |ρ_01| > 0` (quantum coherence lives strictly in the exterior cell domain `E°`);
- Purity `Tr(ρ²) = (1 + r²)/2`, and the coherence-to-population split is invariant under `U(1)` phase rotation `θ ↦ θ + φ`.

## 3. Why 3D `Re(ρ)` truncation fails (`Folds.lean` wall)

Projecting `H_2(ℂ) → Sym_2(ℝ)` by discarding `Im(ρ_01)` (taking `ρ ↦ Re(ρ)`) is positive on a single qubit, **NOT completely positive** on composite systems (it acts like transpose on the imaginary coherence component and produces negative eigenvalues on entangled Bell states — machine-checked in [`lean/Mathlib/ObeliskMathlib/Folds.lean`](../../lean/Mathlib/ObeliskMathlib/Folds.lean)). This is the `1bit-projection-ceiling` in [`theory/DEAD_ENDS.md`](../DEAD_ENDS.md).

**Resolution:** Keep the full 4D coordinate `(t, x, y, z)` (preserving `θ = atan2(y, x)` as a genuine continuous phase rather than collapsing `y = 0`).

## 4. Exact 45° orthogonal-reflection theorem (`other_share1 = 0`)

Across `95,616` swept partner-pair Bell configurations in `obelisk-v2`, **9 of 10** winning configurations sat on an exact `45°` orthogonal-reflection locus where `other_share1 = 0`. Why?

Let `M_A(α)` and `M_B(β)` be projective Pauli measurements in the `XZ`-plane at angles `α, β`. On the singlet/triplet Bell state `|Φ⁺⟩`, the correlation is `E(α, β) = cos(2(α - β))`. The CHSH optimum places partner measurement pairs at relative angle `Δ = π/8` in Bloch space (a `45°` half-angle / `π/4` Bloch separation between the complementary axes of Alice and Bob), where the projection onto the orthogonal complement vanishes (`other_share1 = 0`) and the two arms `(P_r, P_v)` achieve equal variance `1/2` simultaneously. Verified numerically in [`engine/quantum/`](../../engine/quantum/).

## 5. Why the single-hop relay game punished entanglement, and what `boundary_babbling/` actually measured

- **Relay penalty:** In a local single-hop relay without joint correlation readout, an entangled qubit's reduced state is `ρ_A = I/2` (maximum local entropy, zero local bias), so any local greedy relay scores lower than a classical pure product state.
- **`boundary_babbling/` is not a spin-echo result.** *(Corrected 2026-12-05; an earlier version of this bullet described a mirror spin-echo in which fidelity rebounded from `3.5%` to `83.9%`. The archived suite contains no spin-echo or mirror test.)* The suite ran probing-and-forecast games on one exterior cell, its two setpoints and its interior partner, with a quantum model against a matched classical two-state model. The `83.9%` and `3.5%` figures are port-use frequencies: the share of follow-up probes that used the opposite port at gain 0.5 in the evolved quantum and classical populations. At that gain the quantum Brier score was slightly worse (`0.2199` vs `0.2192`; `obelisk-v2/lab/boundary_babbling/shared-results.md:23–24`). What the archive does support is a matched-control mechanism result: at gain 0.5, quantum learners improved by keeping port labels in 32/32 runs (`+0.0046` Brier) against 5/32 for classical, and complete dephasing reproduces the classical numbers to `1e-12` (`results.md`). The source states that this "does not establish a general forecasting advantage or show that this geometry is required". See [`lab/PRIOR_RUNS_LEDGER.md`](../../lab/PRIOR_RUNS_LEDGER.md) row 7.

## 6. The Four-Ingredient `"1 + 1 = 3"` Quantum Recipe & `d/2` Advantage Agreement

Across both Mapping A and Mapping B (`check_cell_quantum_structure.py`, `StokesMatrix.lean`, `FortyFive.lean`):
1. **`d/2` Helstrom / Stokes advantage agreement:** In Mapping B (`R(π/4)` rotated basis where `r ≤ 1, D = 1 - h`), the linear bias enhancement over the radial baseline is `(r - D)/2 = d/2`, matching Mapping A's transverse coherence factor `4|ρ_01|² = d(r + D)` and the Malus / spin-projection law `cos²(Δθ/2) = ½(1 + cos Δθ)` at `Δθ = π/4` (`45°`).
2. **Four ingredients required for genuine `"1 + 1 = 3"` quantum/non-classical advantage:**
   - **4D state retention** (`(t, x, y, z) ∈ H_2(ℂ)`, avoiding `Re(ρ)` truncation);
   - **Non-commuting / multi-angle operations** (e.g., `R(π/4)` branch readout or `e^{-iτ\sqrt{G}}` alternating with `R_z(φ)`);
   - **Joint / multi-site or multi-stage interference readout** (partner-pair CHSH, syndrome decoding, or polar coherence witness `P_+`, avoiding 1-site marginal collapse);
   - **Matched classical-wave / complex-SSM baseline** (distinguishing genuine multi-qubit entanglement/contextuality from single-particle classical wave interference).
