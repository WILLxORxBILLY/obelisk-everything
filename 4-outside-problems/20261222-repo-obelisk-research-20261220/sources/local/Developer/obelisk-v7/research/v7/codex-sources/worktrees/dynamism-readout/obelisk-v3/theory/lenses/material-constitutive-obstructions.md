---
title: Material-to-Constitutive Continuum: Geometric Obstructions and Conditional Realizations
status: conditional-result
layer: lens
sources:
  - canon/geometry.md
  - canon/fields_and_state.md
  - theory/DEAD_ENDS.md
  - theory/lenses/symmetry-and-geometry.md
  - theory/dynamics/apex-reference-extension.md
  - turn-master-1/history/CODEX_SHARES/cone/record/files/research/material-constitutive-2026-11-15/REPORT.md (read-only archive)
breaks_ceilings: []
---

# Material-to-constitutive continuum: geometric obstructions and conditional realizations

**Plain words.** The canonical cone supplies a genuine geometric continuum of shrinking horizontal disks (`D = 1 − h`) and complementary area fractions, but it does **not** by itself imply a unique continuum of constitutive laws, information compression, or physical relaxation. Shrinking area preserves arbitrary noiseless information at every `h < 1`, the exterior does not collapse to the apex, the full `45°` cone does not inherit 2D disk-diffusion relaxation, and finite dissipation forbids any nonzero steady current into the point apex.

This note records Theorems 1–7 and Proposition 3 from the archived `material-constitutive-2026-11-15/REPORT.md`. All statements are conditional mathematical results above `canon/`; none amends canon or establishes a cone-specific physical law.

## 1. Geometric filtration, similarity, and distinguished heights (Theorem 1)

On horizontal sections identified with the unit disk `B` by vertical projection (`D = 1 − h`, `h ∈ [0, 1)`):

```
K_h = { |x| ≤ D } = D B,        E_h = { D ≤ |x| ≤ 1 },
p(h) = S_i / π = (1 − h)²,      q(h) = S_e / π = h(2 − h),      p(h) + q(h) = 1.
```

Tip-cap measures above height `h` are `V_i^{tip} = (π/3) D³`, `S_Γ^{tip} = π√2 D²`, and `V_e^{tip} = π(D − D³/3)`. Total cone : exterior : envelope volume ratio is `1 : 2 : 3`.

**Theorem 1 (hand proof).** Under vertical identification: (1) `h_2 > h_1 ⇒ K_{h_2} ⊂ K_{h_1}` and `E_{h_1} ⊂ E_{h_2}`; (2) homothetic `k`-measures scale as `D^k`; (3) `p(h)` and `q(h)` are strictly monotone bijections of `[0, 1]` onto `[0, 1]`; (4) for any single fixed finite measure `μ` on `B`, `μ(K_h)` is nonincreasing and `μ(E_h)` nondecreasing (with circle-boundary conventions avoiding double counting).

Apex contractions `C_a(x, h) = (a x, 1 − a(1 − h))` compose in height-shift labels as `u ⊕ v = u + v − uv`, making `s = −log(1 − h)` the unique continuous additive scale coordinate (up to a constant factor). The area-fraction swap `T(h) = 1 − √(1 − (1 − h)²)` fixes `h_* = 1 − 1/√2 ≈ 0.2929`, whereas equal radial width sits at `h = 1/2` and half tip-volume sits at `h = 1 − 2^{−1/3} ≈ 0.2063`. No single height is universally distinguished across criteria.

## 2. Apex collapse, exterior non-collapse, and zero `H¹` capacity (Theorem 2)

**Theorem 2 (collapse of regular observables; hand proof).** For any continuous `f : K → M` into a metric space, `sup_{x ∈ K_h} d_M(f(x, h), f(A)) → 0` as `h → 1` (at rate `≤ B√2 D` if `f` is `B`-Lipschitz), and any probability measures `ν_h` supported on `K_h` satisfy `ν_h ⇒ δ_A`.

Two sharp limitations follow immediately:
1. **The exterior does not collapse to `A`.** At any fixed `r_0 > 0`, exterior sequences `(r_0, θ, h)` approach `(r_0, θ, 1)` on the top disk, not `A`.
2. **A point label imposes no `H¹` PDE constraint.** In 3D finite-energy `H¹`, a cutoff supported in a `2ε`-ball around `A` has `L²` norm² `O(ε³)` and Dirichlet energy `O(ε) → 0`. Prescribing a value at `A` alone has zero capacity and does not constrain weak `H¹` solutions (compare [`DEAD_ENDS.md`](../DEAD_ENDS.md) `h1-apex-blindness` and [`apex-reference-extension.md`](../dynamics/apex-reference-extension.md) X3).

## 3. Shrinkage is not compression; conditional noisy converse (Proposition 3)

**Proposition 3 (noiseless obstruction; hand proof).** For every `h < 1`, `u ↦ D u` is a bijection `B → K_h`. Encoding a uniform message `J ∈ {1, …, M}` as `D u_J` for distinct `u_1, …, u_M ∈ B` gives `I(J ; D u_J) = log_2 M` for arbitrarily large `M` at every `h < 1`, dropping discontinuously to `0` only at `h = 1`. Less interior area does not imply less stored information without an explicit resolution, noise, or resource assumption.

**Conditional converse (bounded gain and fixed noise; hand proof).** Let `Z_h` be a random position in `K_h`, `f : K_h → ℝ^m` be `B`-Lipschitz, and `Y_h = f(Z_h) + η` with independent `η ~ N(0, σ² I_m)` (`σ > 0`). Bounding signal covariance trace by `B² D²` around `f(0, h)` and applying Gaussian maximum entropy + AM–GM on the covariance determinant yields

```
I(Z_h ; Y_h) ≤ (m / 2) log_2 (1 + B² D² / (m σ²)),
```

which vanishes as `O(D²)` toward the apex. Evading this decay requires singular gain, vanishing noise, or a non-positional state fiber attached to the apex.

## 4. Homothetic disk diffusion vs. the full `45°` cone (Theorem 4)

**Theorem 4 (geometric relaxation on isolated homothetic disks; hand proof).** For Neumann heat flow `∂_t u_h = κ Δ u_h + f(t)` on a disk `K_h` of radius `R_h = L(1 − h)` with first nonzero unit-disk Neumann eigenvalue `λ_1 > 0`, the zero-mean part `v_h = u_h − ū_h` decays as

```
‖v_h(t)‖_2 ≤ exp(−κ λ_1 t / (L² D²)) ‖v_h(0)‖_2,        τ_mix(h) = (L² / (κ λ_1)) (1 − h)².
```

The mean `ū_h` is already closed at every height; persistent bounded zero-mean forcing `F` leaves an `O(D²)` residual. Measuring `N` independent Gaussian initial modes `U_n ~ N(0, v_n)` after time `t > 0` with additive noise `σ_n²` gives `I(U ; Y) = ½ ∑ log_2[1 + (v_n / σ_n²) exp(−2 κ λ_n t / (L² D²))] → 0` as `h → 1`.

**Why the full `45°` cone does not inherit Theorem 4.** In 3D full-cone diffusion with insulating sloped sides, a cross-sectionally uniform field `u(z)` has nonzero normal derivative on `Γ` unless `u'(z) = 0`, so cross-sectionally uniform fields are not an invariant subsystem. Moreover, near the tip both transverse radius and axial variation length are `O(D)`, so a `45°` slope does not separate transverse and axial relaxation timescales.

## 5. Minimal constitutive sufficiency and nuisance-area models (Theorems 5–6)

Declare a response equivalence relation `x ~ x'` (identical response kernels across all admissible protocols `u`) and let `S_A(x) = [x]` be the quotient class.

- **Theorem 5 (minimal constitutive sufficiency; hand proof):** A deterministic description `T(X)` preserves every declared response iff `S_A` is a function of `T`; then `H(S_A) ≤ H(T)` and `I(T; Y_u) = I(X; Y_u)`. A nested tower `T_{h_2} = g_{h_2, h_1}(T_{h_1})` factoring `S_A` gives nonincreasing `H(T_h)` at constant `I(T_h; Y_u)`. Note that `S_A` is a response state conditional on `A` and the model—it is **not** axiom `A` itself.
- **Theorem 6 (explicit area–memory possibility; hand proof):** If `T_h` retains a finite-entropy `S_A` plus independent unbiased nuisance bits placed on a homogeneous Poisson point process `P` of intensity `ρ` on the unit disk restricted to `K_h`, then
  ```
  H(T_h | P) = H(S_A) + ρ π (1 − h)²,        I(T_h ; Y_u | P) = I(X ; Y_u | P).
  ```
  This is a proof of possibility exposing its extra assumptions (independent nuisance bits, known locations `P`, `S_A` stored off the shrinking support). Conversely, uniform region-label entropy `H_b(p(h))` is non-monotone (0 at `h = 0, 1` and 1 bit at `h_*`) and measures a label, not storage capacity.

## 6. Apex transport obstruction (Theorem 7)

**Theorem 7 (finite dissipation forbids nonzero point-tip current; hand proof).** Let a scale-`L` solid cone carry a stationary current density `j` with no distributed sources, no lateral wall flux, and bounded conductivity `0 < k(x) ≤ k_max < ∞`. If total dissipation `𝒫 = ∫_K (|j|² / k(x)) dV < ∞`, then the net cross-sectional flux `J` toward the point apex is `0`.

*Proof.* Conservation makes axial flux `J` constant across sections `K_h`. Cauchy–Schwarz gives `∫_{K_h} |j|² dS ≥ J² / (π L² D²)`, whence `𝒫 ≥ [J² / (k_max π L)] ∫_{h_0}^1 dh / (1 − h)² = ∞` whenever `J ≠ 0`. ∎

A constitutive reference at the apex therefore cannot be read as a finite-dissipation physical current source or sink without a finite tip contact, lateral leakage, or singular conductivity.

## 7. Proof versus numerical evidence and limitations

- **Proof status:** Theorems 1–7 and Proposition 3 are proved analytically by hand in the archived `REPORT.md`. No separate numerical checker script was shipped in `obelisk-v3/engine/checks_2031/` for this report (the archived `continuum.png` figure is illustrative only).
- **Limitations:** Each positive construction (homothetic disk diffusion, Poisson nuisance bits, response-equivalence towers) imports explicit physical or statistical structure outside `canon/`. Standard ingredients (similarity, sufficient statistics, Neumann eigenvalues, Cauchy–Schwarz) are prior art, not claimed as new mathematics unique to Obelisk.
