import Mathlib
namespace AngularTransfer
theorem wedge (a b x y : ℝ) (ha : 196/100 ≤ a) (hb : 196/100 ≤ b)
    (hx : x ≤ 51/10000) (hy : y ≤ 51/10000) :
    (99/100)*a*b ≤ a*b-(a*y+b*x)/2 := by
  have ea : 0 ≤ a := by linarith
  have eb : 0 ≤ b := by linarith
  nlinarith [mul_le_mul_of_nonneg_left hx eb, mul_le_mul_of_nonneg_left hy ea,
    mul_le_mul_of_nonneg_left ha eb, mul_le_mul_of_nonneg_left hb ea]

theorem clip (C F x y v : ℝ) (hv : 0 ≤ v) (hu : v ≤ 102/10000) (hy : 0 ≤ y)
    (floor : F ≤ C) (active : F+(1+v/4)*x+99/100*y+v/1000 ≤ C) :
    F + max 0 (x+98/100*y) ≤ C := by
  rcases le_total (x+98/100*y) 0 with h|h
  · rwa [max_eq_left h, add_zero]
  · rw [max_eq_right h]
    nlinarith [mul_nonneg hv h, mul_le_mul_of_nonneg_right hu hy]

theorem mixed (u v r t : ℝ) (hr : 0 < r) (ht : 0 < t) :
    2*u*v ≤ t/r*u^2 + r/t*v^2 := by
  field_simp
  nlinarith [sq_nonneg (t*u-r*v)]
end AngularTransfer
