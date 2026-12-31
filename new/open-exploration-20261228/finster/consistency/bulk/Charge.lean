import Mathlib
namespace UpperSupplement

/-- A cap for a shifted cubic whose coefficient goes beyond the small
    multiplier condition. The square is exact even on the singular face. -/
theorem beyond (x p u S r : ℝ)
    (hp : 0 ≤ p) (hu : 0 ≤ u) (hle : u ≤ p)
    (hS : 0 < S) (hr : r^2*p ≤ (r-1)*S^2) :
    p+u-x^2 - (2*r/S)*((p+u)*S/2 - x*(p-u)) ≤ 0 := by
  have h : (p-u)^2 ≤ p*(p+u) := by
    nlinarith only [mul_nonneg hu (sub_nonneg.mpr hle),mul_nonneg hp hu]
  have h₁ := mul_le_mul_of_nonneg_left h (sq_nonneg r)
  have h₂ := mul_le_mul_of_nonneg_right hr (add_nonneg hp hu)
  apply le_of_mul_le_mul_right _ (sq_pos_of_pos hS)
  field_simp
  apply le_of_mul_le_mul_right _ hS
  nlinarith only [h₁,h₂,sq_nonneg (S*x-r*(p-u))]

/-- The unfavorable pole pays from its own unshifted reserve. -/
theorem reserve (S z d q p u e₃ cap : ℝ) (hs : 0 ≤ S) (hl : -1 ≤ z) (hh : z ≤ 1)
    (hμ : 0 ≤ u) (hbound : p ≤ q*S)
    (hc : e₃-cap ≤ p*S*(1-z))
    (t : ℝ) (ht : (1+z)*S^2*(u*q-d) ≤ t) :
    ((1+z)/2)*u*(e₃-cap) ≤ ((1-z)/2)*t + ((1-z^2)/2)*d*S^2 := by
  have h₁ := mul_le_mul_of_nonneg_left hc
    (show 0 ≤ (1+z)/2*u by exact mul_nonneg (by linarith) hμ)
  have h₂ := mul_le_mul_of_nonneg_right hbound
    (show 0 ≤ (1+z)/2*u*S*(1-z) by
      exact mul_nonneg (mul_nonneg (mul_nonneg (by linarith) hμ) hs) (by linarith))
  have h₃ := mul_le_mul_of_nonneg_left ht (show 0 ≤ (1-z)/2 by linarith)
  linarith only [h₁,h₂,h₃]

/-- For nonnegative odd coefficient the skew cost improves by the
    *same* weight as the exterior multiplier. -/
theorem skew (w μ g W e cap p S z q Y : ℝ)
    (hg : 0 ≤ g) (hw : 0 ≤ w*μ) (hY : 0 ≤ q*Y)
    (hW : W ≤ q*Y)
    (hc : e-cap ≤ p*S*(1-z)) (hk : e-cap+W ≤ p*S*(1-z)) :
    w*μ*(e-cap) + g*W ≤ w*μ*p*S*(1-z) + max 0 (g-w*μ)*(q*Y) := by
  have h₀ := mul_nonneg (le_max_left 0 (g-w*μ)) hY
  rcases le_total W 0 with h|h
  · linarith only [h₀,mul_nonpos_of_nonneg_of_nonpos hg h,mul_le_mul_of_nonneg_left hc hw]
  have h₁ := mul_le_mul_of_nonneg_right (le_max_right 0 (g-w*μ)) h
  have h₂ := mul_le_mul_of_nonneg_left hW (le_max_left 0 (g-w*μ))
  linarith only [h₁,h₂,mul_le_mul_of_nonneg_left hk hw]

#print axioms beyond
#print axioms reserve
#print axioms skew
end UpperSupplement
