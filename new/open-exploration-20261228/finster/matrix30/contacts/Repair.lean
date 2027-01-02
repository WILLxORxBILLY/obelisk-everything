import Mathlib

namespace Repair

theorem hessian (a b w : ℝ) (ha : 0 < a) (hb : 0 < b)
    (hw : 4*a < w) (hv : 4*b < w) :
    (8*a)*(8*b) - (2*w)^2 < 0 := by
  nlinarith [mul_lt_mul hw hv.le (by linarith : 0 < 4*b) (by linarith : 0 ≤ w)]

theorem minority (x y c w : ℝ) (hx : 0 ≤ x) (hy : 1/2 ≤ y)
    (hc : 0 < c) (h : 4*c < w) :
    2*w*y - 4*c*(1-2*x) > 0 := by nlinarith

theorem balance (p r u : ℝ) :
    8*(p+r)^2+12*u*(p^2+r^2) = (8+6*u)*(p+r)^2+6*u*(p-r)^2 := by ring

theorem critical (x : ℝ) (hx : 0 < x) :
    0 < (7/50*(1-6*x+x^2)-47/50) +
    1 / (4/(8+12*x)+6/(8+6*x)) := by
  have hh : (7/50*(1-6*x+x^2)-47/50) + 1 / (4/(8+12*x)+6/(8+6*x)) =
      x^2*(4+21*x)/(25*(5+6*x)) := by field_simp; ring
  rw [hh]
  positivity

end Repair
#print axioms Repair.hessian
#print axioms Repair.minority
#print axioms Repair.balance
#print axioms Repair.critical
