import Mathlib
namespace Jump

theorem spectral (x y e d r : ℝ) (hx : x^2 ≤ e^2 + d^2)
    (hy : y^2 ≤ 2*r^2) (hd : d^2 ≤ e^2) (he : e^2 ≤ 3*r^2) :
    (x-y)^2 + e^2 + d^2 ≤ 22*r^2 := by
  nlinarith [sq_nonneg (x+y)]

theorem gap (A b T : ℝ) (ha : A ≤ 1/2) (ht : 0 ≤ T)
    (hb : 1 ≤ b) (hc : b/2^26 ≤ 256 * A * (1/8-7/172) * T) :
    1/10^9 < T := by
  nlinarith [mul_le_mul_of_nonneg_right ha ht]

theorem supporting (s t u v k h b : ℝ) (h1 : s + k*t = u + k*v)
    (lo : t ≤ b) (hi : b ≤ v) :
    min (s+h*t) (u+h*v) - h*b ≤ s+k*t - k*b := by
  rcases le_total k h with a|a
  · linarith [min_le_left (s+h*t) (u+h*v), mul_nonneg (sub_nonneg.mpr a) (sub_nonneg.mpr lo)]
  · linarith [min_le_right (s+h*t) (u+h*v), mul_nonneg (sub_nonneg.mpr a) (sub_nonneg.mpr hi)]

#print axioms spectral
#print axioms gap
#print axioms supporting
end Jump
