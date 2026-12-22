---
title: Scale Covariance of the Apex Response (Similar Sector, Port Kernel, and the Two Lengths in α)
status: proved-theorem
layer: dynamics
sources:
  - canon/geometry.md
  - theory/dynamics/apex-reference-extension.md
  - theory/dynamics/native-cell-profiles.md
  - theory/dynamics/mediated-relations-and-reflection-memory.md
  - engine/coherent_bridge/apex_reference.py
  - engine/coherent_bridge/test_scale_covariance.py
breaks_ceilings: []
---

# Scale Covariance of the Apex Response

**Plain words.** Shrinking the cone toward the apex is a similarity. The Laplacian's frequencies speed up by the square of that shrinkage. The apex boundary parameter is a length, so it has to be divided by the same factor or the similar cone is a different system. The overlap matrix does not notice any of this. A port that couples to the apex mode does.

For the constant trial port, half-size cone, `α = −2` and damping `0.5`, the correctly scaled kernel reproduces the unit cone to `10⁻¹³`. The same port with `α` left at `−2` disagrees by `0.96`. At the later sample the reading has moved from `+0.603 − 0.406i` to `−0.260 + 0.019i`. No single change of clock repairs that, because the ratios of the frequencies have changed.

This is not a new memory mechanism, and it is not a cut-and-project construction. It is the transformation rule that a family of descriptions of one fixed apex condition has to obey.

## 1. The similar sector

For `ρ < 1` the canon cone is the spherical sector of half-angle `π/4` about the apex (`apex-reference-extension.md`, apex geometry). Write `C_R` for the sector of radius `R ≤ 1`, with Neumann conditions on the lateral surface and on `ρ = R`. The solid angle is `Ω = π(2 − √2)`.

The apex expansion is the one already classified: `ψ = q/(Ωρ) + p + o(1)`, and `H_α^{(R)}` is the realization `p = α q`. The value `α = ∞` means `q = 0`, the Friedrichs realization. Only the rotation-invariant channel feels `α`. Every higher cap eigenvalue sits above `3/4`, so its boundary condition at the apex is scale-free.

Let `(U_R u)(y) = R^{−3/2} u(y/R)`.

**Theorem (similarity).** `U_R : L²(C_1) → L²(C_R)` is unitary, and

`U_R H_α^{(1)} U_R^* = R^{−2} H_{α/R}^{(R)}`.

The two fixed points are `α = 0` and `α = ∞`. For every other real `α` and every `R ≠ 1`, `H_α^{(R)}` is not the similar copy of `H_α^{(1)}`.

*Proof.* Volume scales by `R³`, and the prefactor `R^{−3}` cancels, so `U_R` is unitary. Gradients scale by `R^{−1}`, so the Dirichlet integral scales by `R^{−2}`. Neumann data are preserved: a vanishing conormal derivative stays zero when the normal derivative is multiplied by `R^{−1}`, and the lateral surface is a cone, so it is invariant under the dilation.

The apex coefficient is where the parameter moves. If `u = q/(Ωρ) + p + o(1)` with `p = α q`, the reduced function `f = ρ u` satisfies `f(0) = q/Ω` and `f'(0) = p`, hence `f'(0) = α Ω f(0)`. The transplant `f_R(ρ) = R^{−1/2} f(ρ/R)` then has

`f_R'(0) = R^{−1} α Ω f_R(0)`.

That is the condition `p = (α/R) q` on `C_R`. If `−f'' = E f`, the same substitution gives `−f_R'' = (E/R²) f_R`. The outer Neumann condition `R f'(R) = f(R)` is exactly the unit condition written at `ρ = 1` after the substitution. Therefore the operators intertwine, including the sign of a negative eigenvalue.

`α = 0` forces `p = 0`, and `α = ∞` forces `q = 0`. Both conditions are unchanged by the factor `R^{−1}`. If `α` is finite and nonzero, `α/R ≠ α` whenever `R ≠ 1`. ∎

The same substitution applies to the full canon cone, flat base included. `T_c` is the similarity of ratio `c` about the apex (`geometry` 4.2–4.3): it sends the base to the base and the lateral surface to itself, and Neumann data are preserved for the same reason. The closed roots below exist only when the outer boundary is a sphere of constant `ρ`. That is the witness. The flat base changes the eigenvalues and does not change the intertwining.

The logarithmic height `s = −log D` is not this theorem. In `(r, θ, s)` the Euclidean metric is `dr² + r² dθ² + e^{−2s} ds²`. Translation in `s` is the coordinate expression of `T_c`. It scales `H_α` only together with the rule `α ↦ α/c`.

## 2. The port kernel

Let `φ` be a port on `C_1`, `ψ = U_R φ`, and let the damping be the scalar `γ ≥ 0`. The normalized response is the scalar

`G(t) = ⟨φ, exp(−t(γ + i H)) φ⟩ / ⟨φ, φ⟩`.

**Corollary (three kernels).** With `ψ` the transplanted port,

`G_{α/R,\, R}(t; γ/R²) = G_{α,\, 1}(t/R²; γ)`.

If `α ∉ {0, ∞}` and `R ≠ 1`, the frozen-parameter kernel `G_{α, R}(t; γ/R²)` is a different function of `t`. Its eigenvalues are `R^{−2}` times the unit eigenvalues of `H_{α R}`, not of `H_α`. The ratios of those eigenvalues differ, so there is no single time rescaling that carries one kernel onto the other.

*Proof.* The theorem gives `H_{α/R}^{(R)} = R^{−2} U_R H_α^{(1)} U_R^*`. Insert the damping `γ/R²` and substitute `τ = t/R²`. Unitarity preserves the port weights. The frozen identification would require `α R = α`. ∎

Evaluated on the exact s-wave roots at `α = −2`:

| Sector | `α` | Lowest four energies |
|---|---|---|
| radius `1` | `−2` | `−13.60606843`, `1.37850478`, `30.41913790`, `79.60018182` |
| radius `1/2`, matched | `−4` | four times those values |
| radius `1/2`, frozen | `−2` | `−16.55784651`, `14.07937657`, `134.82217096`, `332.42986811` |

The matched copy is the unit spectrum divided by `(1/2)²`. The frozen copy is not. The ratio of the first two energies is `−0.1013` on the unit sector and `−0.8503` on the frozen half-sector.

The constant trial port on the engine's degree-12 form, damping `γ = 0.5`, at scaled times `0, 0.05, 0.2, 0.5`:

| Scaled time | Matched kernel | Frozen `α` |
|---|---|---|
| `0` | `1` | `1` |
| `0.05` | `+0.9415 + 0.0092i` | `+0.9503 + 0.0159i` |
| `0.20` | `+0.6640 − 0.1662i` | `+0.6518 + 0.0612i` |
| `0.50` | `+0.6033 − 0.4063i` | `−0.2597 + 0.0191i` |

The matched pair agrees to `1.0×10⁻¹³` on the engine's renormalized Galerkin form, cutoff scaled with the sector (`r₁ = 0.35 R`, `r₀ = 0.70 R`). The frozen pair differs by `0.962`. The same agreement, to `10⁻⁸` or better, holds for `α = 0` and for the Friedrichs form with no singular direction. Both are fixed points, so leaving `α` unchanged is the correct transformation.

Uniform damping does not turn the spectral gap into a lifetime. The factor `e^{−γ t}` multiplies every mode. The A-mode is distinguished by its frequency and by its port weight, not by a slower decay. Leaving `γ` unscaled while the frequencies speed up by `c²` is a second, separate mismatch: the envelope and the oscillation no longer belong to the same system.

## 3. Noise, and what the overlap cannot see

For one damped mode, `dx = −γ x dt + σ dW`, the stationary variance is `σ²/(2γ)`. The intertwining matches the laws in the scaled time `τ = t/R²` when

`γ_R = γ/R²`, `σ_R = σ/R`.

The variance is then invariant. Scaling `γ` and freezing `σ` multiplies it by `R²`. This is the one-mode consequence of the same clock; it is not a simulation of the cone's process noise. A memory kernel built by eliminating modes, `M(t) = B e^{−Ht} Bᵀ`, inherits the scaling because it is this response. The static integral `∫₀^∞ M` still equals the Schur correction, at each scale, with that scale's own `H`. Successive elimination inside one scale is unchanged.

**Proposition (overlap blindness).** Let two profiles be transplanted by `U_R` and normalized in `L²`. Their overlap equals the overlap of the originals, and it does not depend on `α`.

*Proof.* `U_R` is unitary, and the Gram matrix is defined before any apex condition is chosen. Native cells already have a stronger form of the same fact: `G` is identical across cone angles, while the stiffness carries the angle (`native-cell-profiles.md`, N1). The bridge `e^{−iτ√G}` is therefore the same function for all three kernels in the corollary. ∎

On two radial bumps, the normalized overlap at radii `1`, `1/2` and `1/3` agrees to `10⁻¹⁰`.

## 4. What this does not say

The small sector is the similar copy of the whole sector. It is not what you get by cutting the outer shell out of one fixed solution and imposing whatever boundary value that solution happened to have. Those are different boundary-value problems. The identity here says how the description transforms when the geometry is scaled and the reference condition is the same physical condition.

It does not add a quasicrystal, a window, or an inflation rule. It does not make a spacing theorem into a lifetime. And it does not rename the projection-operator kernel. The new content is the joint transformation of the operator, the apex parameter, the clock, the damping and the port.

**Claim map.** The intertwining is a hand proof from the dilation and the apex expansion (X2). It is not Lean-checked. The s-wave roots are the exact transcendental problem already used for the unit sector, solved independently at each radius and compared to `10⁻⁸`; at radius `1` they reproduce the existing solver. The Galerkin numbers are the engine's renormalized form (`κ_g + α` on the singular diagonal), an upper bound that obeys the same identity to `10⁻⁶` when the cutoff is scaled with the sector. The flat-base cone is included in the substitution and is not separately discretized.
