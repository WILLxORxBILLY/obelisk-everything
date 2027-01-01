import Mathlib

namespace Frontier
theorem interpolate (s t a b d : ℝ)
    (h : d ≤ s + (23/200)*t - a) (g : d ≤ s + (1/8)*t - b) :
    d ≤ s + (3/25)*t - (a+b)/2 := by linarith

theorem bill (k d t n : ℝ) (hn : n ≠ 0) :
    (t^2*n^2)^2 / 256 * ((1+9*k)/5*(2/n)^4+d) =
    (1+9*k)/80*t^4 + (t^2*n^2)^2*d/256 := by
  field_simp
  ring

theorem distinct (k c : ℝ) :
    16*k+(32+128*k)*c-(16+144*k)/5 =
    (32+128*k)*(c-1/10) := by ring

theorem secant (s t k : ℝ) (h : s + k*t ≤ (1+9*k)/80)
    (g : (1+9*(3/25:ℝ))/80 < s + (3/25)*t) (hk : k ≤ 3/25) :
    9/80 < t := by
  by_contra! n
  nlinarith [mul_nonneg (sub_nonneg.mpr hk) (sub_nonneg.mpr n)]

theorem strict_gain :
    (59:ℝ)/1000 < ((1/8 - 2^(-26:ℤ)) - 3/25) / ((1/8 - 2^(-26:ℤ)) - 7/172)
    ∧ (118:ℝ)/1000 < ((1/8 - 2^(-26:ℤ)) - 23/200) / ((1/8 - 2^(-26:ℤ)) - 7/172) := by
  norm_num
#print axioms interpolate
#print axioms bill
#print axioms distinct
#print axioms secant
#print axioms strict_gain
end Frontier
