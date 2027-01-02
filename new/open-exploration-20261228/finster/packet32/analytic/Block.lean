import Mathlib

namespace Pair32

theorem mixed (x y : ℝ) :
  0.6975*x^2 + 0.9*x*y ≤ (x+y)^2 := by
  nlinarith [sq_nonneg (y+0.55*x)]

theorem definite (x y z : ℝ) (hx : 0 ≤ x) (hl : -x ≤ y) (hr : y ≤ x)
    (hz : z ≤ (x-|y|)^2) :
    0.14*x^2 + 0.9*x*y ≤ (x+y)^2 - 0.86*z := by
  rcases le_total 0 y with h | h
  · rw [abs_of_nonneg h] at hz
    nlinarith [mul_nonneg hx h]
  · rw [abs_of_nonpos h] at hz
    nlinarith [mul_nonpos_of_nonneg_of_nonpos hx h]

theorem large (d r : ℝ) (hd : 0 ≤ d) (hr : 36*d ≤ r) :
    3.5*d^2 + 0.01*r^2 ≤ 0.07*r^2 := by
  nlinarith [mul_self_le_mul_self (show 0 ≤ 36*d by linarith) hr]

theorem small (d r : ℝ) (hd : 0 ≤ d) (hr : 4*d ≤ r) :
    3.5*d^2 + 0.01*r^2 ≤ 0.07*r^2 + 0.18*(4*d)^2 := by
  nlinarith [mul_self_le_mul_self (show 0 ≤ 4*d by linarith) hr]

theorem imbalance (x y : ℝ) :
    0 ≤ 7.8*x^2 + 5.58*x*y + 1.75*y^2 := by
  nlinarith [sq_nonneg (2*x+1.395*y)]

theorem assemble (a d t z : ℝ) (ha : 0 ≤ a) (hd : 0 ≤ d) :
   1.3*(a+d)^2 ≤
      1.3*a^2*(1+6*t^2+t^4) +
      2.79*a*d*(1+t^2+2*t*z) +
      1.75*d^2*(1+z^2) := by
  nlinarith only [imbalance (a*t) (d*z),mul_nonneg ha hd,
       sq_nonneg d,sq_nonneg (a*t^2),mul_nonneg (mul_nonneg ha hd) (sq_nonneg t)]

theorem coercive (x y : ℝ) :
    0.00075*(x+y)^2 ≤ 0.002*x^2 + 0.00125*y^2 := by
  nlinarith [sq_nonneg (x-(3/5)*y)]

end Pair32
#print axioms Pair32.mixed
#print axioms Pair32.definite
#print axioms Pair32.large
#print axioms Pair32.small
#print axioms Pair32.imbalance
#print axioms Pair32.assemble
#print axioms Pair32.coercive
