import Mathlib

namespace Majorize
theorem laplace (r s x y f : ℝ) (hr : r > 0) (hs : s > 0) (hf : 0 ≤ f) :
    2*f*x*y ≤ f*(x^2*s/r+y^2*r/s) := by
  have t : 2*x*y ≤ x^2*s/r+y^2*r/s := by
    field_simp
    nlinarith [sq_nonneg (s*x-r*y)]
  nlinarith [mul_le_mul_of_nonneg_left t hf]

theorem active (a t g : ℝ) (h : a = max 0 (1-t*g)) :
    a^2+t*g*a=a := by
  rw [h]
  rcases le_total 0 (1-t*g) with r|r
  · rw [max_eq_right r]; ring
  · rw [max_eq_left r]; ring

theorem diagonal (d x y : ℝ) (h : 0 < d) :
    2*x*y ≤ d*x^2+y^2/d := by
  field_simp
  nlinarith [sq_nonneg (d*x-y)]

theorem upper (q Q m M : ℝ) (hq : q ≤ Q) (hm : m ≤ M) (hz : 0 ≤ m) :
    86/100*q-72/100*M^2 ≤ 86/100*Q-72/100*m^2 := by
  nlinarith

theorem cross : 10/(8+14/100*10:ℚ) = 50/47 ∧
    16/(10+14/100*16*(3/2)^2:ℚ) = 50/47 := by norm_num
end Majorize
#print axioms Majorize.laplace
#print axioms Majorize.active
#print axioms Majorize.diagonal
#print axioms Majorize.upper
#print axioms Majorize.cross
