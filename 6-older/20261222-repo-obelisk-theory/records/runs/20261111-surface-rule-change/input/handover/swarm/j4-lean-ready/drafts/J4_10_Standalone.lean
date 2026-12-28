/-
NOT COMPILED. Draft Lean text written by package j4-lean-ready (agent-written, 2026-11-11).
No `lake` or `lean` was run. Nothing here is adopted.

Layer 0, standalone. Imports: Mathlib only. These are PROVED-and-confirmed statements of wave 1
that do NOT sit on the model's definitions: they are lemmas of the physics the packages carried
over (combustion, fronts, non-equilibrium, order parameters), each true as mathematics, each
connected to the model only through an agent's reading. They inherit no repository encoding.
They are listed so a later formalisation can cite them; whether any of them belongs in the
model's Lean is for the owner (inclusion bar W14: a hypothesis and a test).

  p12 P6 / p10 Thm 7   Semenov tangency: θ e^{-θ} ≤ 1/e, two roots of δ e^θ = θ iff δ < 1/e;
                       hence δ e^x - x + s has two zeros iff s < ln(1/δ) - 1
  p12 P5               Zeldovich quenching: x ln x ≥ -1/e, equality only at 1/e
  p12 P2               the Nagumo exact front and its speed sqrt(Dk/2)(1 - 2a)
  p12 P3 + verify C17  a burning state exists iff k ≤ (1-a)²/4; the stall integral U³(U-2p)/12
  p12 P4               Sal'nikov Jacobian: det = f/γ, trace = -f + G/γ
  p09 M1               the front relation in the parameter v: G = 1 + 2ℓ + 2/v + ℓ v ≥ (1+√(2ℓ))²
  p09 M3               the narrowing: (1/A)(A u')' = u'' - 2u'/(1-h) for A = π(1-h)²
  p09 M5               the Semenov levels of the smooth barrier: φ'(u) = 0 iff u² = B(u - u_a)
  p09 C1, C2           mean outflux = Q × mean build on a periodic orbit; Jacobian det = λ w
  p14 A2 / p08 T7-a(i) a gradient flow has no non-constant periodic orbit (p14/verify: bounded
                       runs rest; runs may diverge when F is unbounded below)
  p14 A4               diffusive transport: dissipation J ln(c₀/(c₀ - Jd/D)), finite reach D c₀/J
  p08 T7-c             detailed balance and the cycle affinity (one direction of the equivalence)
  p15 C1, P8           q_EA ≥ m²; a six-point head-tail-symmetric law with Q = 0
  p12 P1, p09, R7      the slice surface-to-volume ratio 2√2/(1-h) (lateral area by the frustum
                       formula, an algebraic reading; a Hausdorff-measure statement is not drafted)
  p16 R12-a            the Myrheim-Meyer related fraction r(3) = 8/35
  p13 PRB (verify)     the flux form J = ε v P with ε = (1-γ)/(1+γ)

NOT drafted (needs theory Mathlib does not have, as far as this package knows [MEMORY]): Sturm
comparison (p07 P07-5(b) minimum front speed); Poincaré-Bendixson (p09 C2 cycles); elliptic
unique continuation and corner theorems (p11 C1, C2a, C2b); Bessel J0, I0, I1 (p03 S4.3, p04
Prop. 3); Lambert W (p10 Thm 7 closed form; the two-zero statement below avoids it); sub/super-
solution monotonicity for the Gelfand problem (p12 P1b); the product-Poisson stationary law (p08
P6); non-equilibrium free energy (p14 A5, corrected).
-/
import Mathlib

namespace Obelisk.J4.Standalone

open Real

noncomputable section

/-! ## Combustion (p12, p09, p10) -/

/-- **Semenov tangency.** `θ e^{-θ} ≤ e^{-1}`, with equality only at `θ = 1`. -/
theorem semenov_tangent (θ : ℝ) : θ * exp (-θ) ≤ exp (-1) := by
  -- equivalent to θ ≤ exp(θ - 1) (add_one_le_exp (θ - 1))
  sorry

/-- Two distinct roots of `δ e^θ = θ` iff `0 < δ < 1/e`. -/
theorem semenov_two_roots (δ : ℝ) (hδ : 0 < δ) :
    (∃ θ₁ θ₂ : ℝ, θ₁ < θ₂ ∧ δ * exp θ₁ = θ₁ ∧ δ * exp θ₂ = θ₂) ↔ δ < exp (-1) := by
  -- roots are where θ e^{-θ} = δ; θ e^{-θ} increases on (-∞, 1] to e^{-1} and decreases after
  -- toward 0⁺; IVT on each side for δ < e^{-1}; at most the tangency point otherwise.
  sorry

/-- **p10 Theorem 7 (Lambert-free form).** `F x = δ e^x - x + s` has two zeros iff
`s < log (1/δ) - 1` (substitute `y = x - s`, `δ' = δ e^s`). -/
theorem two_zeros_iff (δ s : ℝ) (hδ : 0 < δ) :
    (∃ x₁ x₂ : ℝ, x₁ < x₂ ∧ δ * exp x₁ - x₁ + s = 0 ∧ δ * exp x₂ - x₂ + s = 0) ↔
      s < log (1 / δ) - 1 := by
  sorry

/-- **Zeldovich quenching.** `x log x ≥ -1/e` for `x > 0`, equality only at `x = 1/e`; so
`μ² log μ² = -2h` has solutions iff `2h ≤ 1/e`, merging at `μ = e^{-1/2}`. -/
theorem zeldovich (x : ℝ) (hx : 0 < x) : -exp (-1) ≤ x * log x := by
  -- log x ≥ 1 - 1/(e x)... or: x log x - (-(1/e)) has minimum 0 at 1/e (convexity of x log x)
  sorry

/-- **Nagumo exact front.** `u ξ = 1/(1 + e^{λξ})` with `λ = sqrt(k/(2D))` solves
`D u'' + c u' + k u (1-u)(u-a) = 0` for `c = sqrt(D k / 2) (1 - 2a)`; here in the algebraic form
after dividing by `u(1-u)`: with `u' = -λ u(1-u)`, `u'' = λ² u(1-u)(1-2u)`. -/
theorem nagumo_algebra (D k a u : ℝ) (hD : 0 < D) (hk : 0 < k) :
    let lam := Real.sqrt (k / (2 * D))
    let c := Real.sqrt (D * k / 2) * (1 - 2 * a)
    D * lam ^ 2 * (1 - 2 * u) - c * lam + k * (u - a) = 0 := by
  -- lam² = k/(2D); c lam = sqrt(Dk/2) sqrt(k/(2D)) (1-2a) = (k/2)(1-2a); expand.
  sorry

/-- **p12 P3.** A burning state of `(1-u)(u-a) = k` exists iff `k ≤ (1-a)²/4`. -/
theorem burning_state_iff (a k : ℝ) : (∃ u : ℝ, (1 - u) * (u - a) = k) ↔ k ≤ (1 - a) ^ 2 / 4 := by
  -- the left side is a downward parabola in u with maximum (1-a)²/4 at u = (1+a)/2
  sorry

/-- **p12/verify C17.** For the cubic with roots 0, p, U: `∫₀^U u(u-p)(U-u) du = U³(U-2p)/12`,
which vanishes (the stall) iff `U = 2p` (for U ≠ 0). -/
theorem stall_integral (p U : ℝ) :
    ∫ u in (0:ℝ)..U, u * (u - p) * (U - u) = U ^ 3 * (U - 2 * p) / 12 := by
  -- expand to -u³ + (U+p) u² - pU u; integral_pow
  sorry

/-- **p12 P4 (Sal'nikov).** At the steady state, with `bf' = μ/(1+εμ)²`, the Jacobian
`[[-f, -b f'], [f/γ, (b f' - 1)/γ]]` has determinant `f/γ` and trace `-f + G/γ`,
`G = μ/(1+εμ)² - 1`. -/
theorem salnikov_jac (f bf' γ : ℝ) (hγ : γ ≠ 0) :
    (-f) * ((bf' - 1) / γ) - (-bf') * (f / γ) = f / γ ∧
      (-f) + (bf' - 1) / γ = -f + (bf' - 1) / γ := by
  constructor <;> field_simp <;> ring

/-- **p09 M1 (the front relation).** In the parameter `v > 0`, `G = 1 + 2ℓ + 2/v + ℓ v` and
`G ≥ (1 + sqrt(2ℓ))²` with equality at `v = sqrt(2/ℓ)` (AM-GM): a front exists iff
`Λ ≥ (1 + sqrt(2ℓ))²`, i.e. `sqrt Λ ≥ 1 + sqrt(2 ℓ)`. The speed is `c = sqrt ℓ · v / sqrt(1+v)`. -/
theorem front_min (ℓ v : ℝ) (hℓ : 0 < ℓ) (hv : 0 < v) :
    (1 + Real.sqrt (2 * ℓ)) ^ 2 ≤ 1 + 2 * ℓ + 2 / v + ℓ * v := by
  -- 2/v + ℓ v ≥ 2 sqrt(2ℓ) (AM-GM: (sqrt(2/v) - sqrt(ℓ v))² ≥ 0); (1 + √(2ℓ))² = 1 + 2ℓ + 2√(2ℓ)
  sorry

/-- The relation `Λ = (s/c)(1 + c(c+s)/2)`, `s = sqrt(c² + 4ℓ)`, equals `1 + 2ℓ + 2/v + ℓ v` under
`c = 2 sqrt ℓ sinh t`, `v = e^{2t} - 1` (p09 P1; checked numerically in check_drafts.py). -/
theorem front_param (ℓ t : ℝ) (hℓ : 0 < ℓ) (ht : 0 < t) :
    let c := 2 * Real.sqrt ℓ * Real.sinh t
    let s := Real.sqrt (c ^ 2 + 4 * ℓ)
    let v := Real.exp (2 * t) - 1
    (s / c) * (1 + c * (c + s) / 2) = 1 + 2 * ℓ + 2 / v + ℓ * v := by
  -- s = 2 sqrt ℓ cosh t; s/c = coth t; c(c+s)/2 = 2ℓ sinh t e^t; coth t = 1 + 2/v
  sorry

/-- **p09 M3 (the narrowing).** For `A h = π (1-h)²` and `u` twice differentiable at `h < 1`:
`(1/A)(A u')' = u'' - 2u'/(1-h)`: released energy drifts toward A at speed `2D/(1-h)`
(geometric focusing of the same flux, p09/verify). -/
theorem narrowing (u' u'' h : ℝ) (hh : h < 1) :
    (1 / (π * (1 - h) ^ 2)) * (π * (1 - h) ^ 2 * u'' + (π * (2 * (1 - h) * (-1))) * u') =
      u'' - 2 * u' / (1 - h) := by
  -- product rule written out: (A u')' = A u'' + A' u' with A' = -2π(1-h); field_simp; ring
  sorry

/-- **p09 M5 (Semenov levels of the smooth barrier).** With
`φ u = λ (u - u_a)/(Q κ) · exp(-B(1/u_a - 1/u))`, `φ' u = 0` iff `u² = B (u - u_a)` (u ≠ 0). -/
theorem semenov_levels (lam Q κ B ua u : ℝ) (hu : u ≠ 0) (hc : lam / (Q * κ) ≠ 0) :
    (lam / (Q * κ)) * exp (-B * (1 / ua - 1 / u)) * (1 - (u - ua) * B / u ^ 2) = 0 ↔
      u ^ 2 = B * (u - ua) := by
  -- the exponential is positive; 1 - (u - ua) B / u² = 0 ⟺ u² = B(u - ua)
  sorry

/-- **p09 C1.** On a periodic orbit (`σ (t + T) = σ t`, `σ' = b - r`), the mean build equals the
mean release: `∫₀^T b = ∫₀^T r`; with `F = Q r` at steady release, mean outflux = Q × mean build. -/
theorem mean_build_eq (σ b r : ℝ → ℝ) (T : ℝ) (hσ : ∀ t, HasDerivAt σ (b t - r t) t)
    (hcb : Continuous b) (hcr : Continuous r) (hper : σ T = σ 0) :
    ∫ t in (0:ℝ)..T, b t = ∫ t in (0:ℝ)..T, r t := by
  -- intervalIntegral.integral_eq_sub_of_hasDerivAt: ∫ (b - r) = σ T - σ 0 = 0
  sorry

/-- **p09 C2.** The model-C Jacobian `[[-w, -σw'], [Qw, Qσw' - λ]]` has determinant `λ w`. -/
theorem modelC_det (w σw' Q lam : ℝ) : (-w) * (Q * σw' - lam) - (-σw') * (Q * w) = lam * w := by
  ring

/-! ## Non-equilibrium (p14, p08) -/

/-- **p14 A2.** A gradient flow has no non-constant periodic solution: `F` falls strictly along any
non-resting run (`d/dt F(u t) = -|∇F|²`). -/
theorem gradient_no_cycle {n : ℕ} (F : EuclideanSpace ℝ (Fin n) → ℝ) (hF : ContDiff ℝ 1 F)
    (u : ℝ → EuclideanSpace ℝ (Fin n)) (hu : ∀ t, HasDerivAt u (-(gradient F (u t))) t)
    (P : ℝ) (hP : 0 < P) (hper : u P = u 0) : ∀ t ∈ Set.Icc 0 P, u t = u 0 := by
  -- F ∘ u has derivative -‖∇F(u t)‖² ≤ 0; F(u P) = F(u 0) forces ∫₀^P ‖∇F(u t)‖² dt = 0, so
  -- ∇F(u t) = 0 on [0, P] (continuity of t ↦ ∇F(u t), which needs F C¹), so u' = 0 there and u
  -- is constant on [0, P] (is_const_of_deriv_eq_zero on the interval). Constancy for all t would
  -- need uniqueness of solutions (∇F Lipschitz), which is not assumed.
  sorry

/-- **p14 A4.** For `c x = c₀ - J x / D` with `J, D, c₀ > 0` and `d < D c₀ / J`:
`∫₀^d J²/(D c x) dx = J log(c₀ / (c₀ - J d / D))`, unbounded as `d → D c₀ / J`. -/
theorem fick_dissipation (J D c₀ d : ℝ) (hJ : 0 < J) (hD : 0 < D) (hc : 0 < c₀) (hd0 : 0 ≤ d)
    (hd : d < D * c₀ / J) :
    ∫ x in (0:ℝ)..d, J ^ 2 / (D * (c₀ - J * x / D)) = J * log (c₀ / (c₀ - J * d / D)) := by
  -- J²/(D c₀ - J x); antiderivative -J log(D c₀ - J x); intervalIntegral.integral_comp_...
  sorry

/-- **p08 T7-c, (3) ⇒ (2).** If `π_i k_ij = π_j k_ji` and `s_i = a λ_i π_i`, then `m = a π` is a
steady state with every link current zero and every source balanced by its sink. -/
theorem detailed_balance_steady {ι : Type*} [Fintype ι] (k : ι → ι → ℝ) (π lam s : ι → ℝ) (a : ℝ)
    (hdb : ∀ i j, π i * k i j = π j * k j i) (hs : ∀ i, s i = a * lam i * π i) (i : ι) :
    s i - lam i * (a * π i) + ∑ j, (k j i * (a * π j) - k i j * (a * π i)) = 0 := by
  -- source minus sink is 0 by hs; each link term is a(π_j k_ji - π_i k_ij) = 0 by hdb
  sorry

/-! ## Order parameters (p15) -/

/-- **p15 C1.** `(mean m)² ≤ mean m²`; with equality iff all equal; `mean m² = 0` iff all zero. -/
theorem qEA_ge_m2 {n : ℕ} (hn : 0 < n) (m : Fin n → ℝ) :
    ((∑ i, m i) / n) ^ 2 ≤ (∑ i, m i ^ 2) / n := by
  -- sq_sum_le_card_mul_sum_sq (Cauchy-Schwarz) and divide by n²
  sorry

/-- **p15 P8.** Mass 1/6 on each of ±e₁, ±e₂, ±e₃ has second moment I/3, so `Q = 0`, yet the law
is not uniform on the sphere. -/
theorem six_point_Q (i j : Fin 3) :
    (∑ k : Fin 3, (2 / 6 : ℝ) * (if i = k then 1 else 0) * (if j = k then 1 else 0)) =
      (if i = j then 1 / 3 else 0) := by
  -- fin_cases i <;> fin_cases j <;> simp; norm_num
  sorry

/-! ## Small geometric and counting facts -/

/-- **p12 P1 / R7.** With lateral area of the slice `2π(1-h)·√2 dh` (frustum reading) and volume
`π(1-h)² dh`, the ratio is `2√2/(1-h)`. -/
theorem slice_ratio (h : ℝ) (hh : h < 1) :
    (2 * π * (1 - h) * Real.sqrt 2) / (π * (1 - h) ^ 2) = 2 * Real.sqrt 2 / (1 - h) := by
  -- field_simp [pi_ne_zero, (sub_pos.2 hh).ne']; ring
  sorry

/-- **p16 R12-a.** `Γ(4) Γ(3/2) / (2 Γ(9/2)) = 8/35`, the related fraction of a 2+1 diamond. -/
theorem mm_r3 : Real.Gamma 4 * Real.Gamma (3 / 2) / (2 * Real.Gamma (9 / 2)) = 8 / 35 := by
  -- Γ(4) = 6; Γ(3/2) = √π/2; Γ(9/2) = (7/2)(5/2)(3/2)(√π/2) = 105√π/16 (Real.Gamma_add_one,
  -- Real.Gamma_one_half_eq); 6 (√π/2) / (2 · 105√π/16) = 8/35
  sorry

/-- **p13/verify (PRB flux form).** If `P_L = γ P_R` at the wall, then
`v (P_R - P_L) = ((1-γ)/(1+γ)) v (P_R + P_L)`. -/
theorem prb_flux (v γ PR : ℝ) (hγ : 1 + γ ≠ 0) :
    v * (PR - γ * PR) = ((1 - γ) / (1 + γ)) * v * (PR + γ * PR) := by
  field_simp; ring

end

end Obelisk.J4.Standalone
