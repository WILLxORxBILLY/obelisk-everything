import Rigid
/-! # A hidden circle: size `R` and size `1/R`

A closed string on a circle has momentum `n` and winding `w`. Its two circle momenta are `(n/R + wR)/2` and `(n/R - wR)/2`. -/
namespace GhostParity

noncomputable def pLeft (R n w : ℝ) : ℝ := (n / R + w * R) / 2
noncomputable def pRight (R n w : ℝ) : ℝ := (n / R - w * R) / 2

/-- **The swap.** Size `1/R` with momentum and winding exchanged has the same circle momenta, up to one sign. -/
theorem swap_left {R : ℝ} (hR : R ≠ 0) (n w : ℝ) : pLeft R⁻¹ w n = pLeft R n w := by
  unfold pLeft; field_simp; ring
theorem swap_right {R : ℝ} (hR : R ≠ 0) (n w : ℝ) : pRight R⁻¹ w n = - pRight R n w := by
  unfold pRight; field_simp; ring

/-- Every product of two waves, on either side, is the same for `R` and `1/R`. So every answer built from such
products is the same: no record of this kind separates the two sizes. -/
theorem swap_products {R : ℝ} (hR : R ≠ 0) (n w n' w' : ℝ) :
    pLeft R⁻¹ w n * pLeft R⁻¹ w' n' = pLeft R n w * pLeft R n' w' ∧
      pRight R⁻¹ w n * pRight R⁻¹ w' n' = pRight R n w * pRight R n' w' := by
  rw [swap_left hR, swap_left hR, swap_right hR, swap_right hR]; exact ⟨rfl, by ring⟩

/-- The two sides differ by a whole number, whatever the size. So the size is never fixed by this condition. -/
theorem level_match {R : ℝ} (hR : R ≠ 0) (n w : ℝ) : pLeft R n w ^ 2 - pRight R n w ^ 2 = n * w := by
  unfold pLeft pRight; field_simp; ring

/-- **Only one size is left unchanged by the swap.** -/
theorem fixed_size {R : ℝ} (hR : 0 < R) : R⁻¹ = R ↔ R = 1 := by
  constructor
  · intro h
    have h1 : R * R = 1 := by nth_rewrite 1 [← h]; exact inv_mul_cancel₀ hR.ne'
    nlinarith
  · rintro rfl; exact inv_one

/-- `R + 1/R` is least exactly at that size. -/
theorem energy_least {R : ℝ} (hR : 0 < R) : 2 ≤ R + R⁻¹ ∧ (R + R⁻¹ = 2 ↔ R = 1) := by
  have h : R + R⁻¹ - 2 = (R - 1) ^ 2 / R := by field_simp; ring
  refine ⟨by have := div_nonneg (sq_nonneg (R - 1)) hR.le; linarith, ?_, ?_⟩
  · intro h2
    have : (R - 1) ^ 2 / R = 0 := by rw [← h, h2]; ring
    have := (div_eq_zero_iff.1 this).resolve_right hR.ne'
    have := pow_eq_zero_iff (two_ne_zero) |>.1 this
    linarith
  · rintro rfl; norm_num
end GhostParity
#print axioms GhostParity.swap_products
#print axioms GhostParity.fixed_size
#print axioms GhostParity.energy_least
