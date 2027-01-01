import Mathlib
namespace LocalCurve

theorem ratio (x d : ℝ) (hx : 0 ≤ x) (hu : x ≤ 1/50)
    (hd : 3*d^2 ≤ 1) (h : d^2*(1-2*d^2) ≤ x^2) :
    |d| ≤ (1+1/1024)*x := by
  have a : d^2 ≤ 3*x^2 := by nlinarith [mul_nonneg (sq_nonneg d) (show 0 ≤ 1 - 3*d^2 by linarith)]
  have b : d^2 ≤ 3/2500 := by nlinarith
  have c : d^2 * (1-6/2500) ≤ x^2 := by nlinarith [mul_le_mul_of_nonneg_left b (sq_nonneg d)]
  have e : d^2 ≤ 1/2400 := by nlinarith
  have f : d^2 * (1-2/2400) ≤ x^2 := by nlinarith [mul_le_mul_of_nonneg_left e (sq_nonneg d)]
  have g : |d|^2 ≤ ((1+1/1024)*x)^2 := by rw [sq_abs];nlinarith [sq_nonneg x]
  exact le_of_sq_le_sq g (by positivity)

theorem radial (r s Z P g : ℝ) (hr : r ≠ 0) :
    P*(2*s - 6*r - 2*Z/r^3) + g*(2*r*s-6*r^2-2*Z/r^2)
    = 2*(P+g*r)*(s-3*r-Z/r^3) := by
  field_simp
  ring

theorem stationary (r s Z : ℝ) (hr : 0 < r) (h : 3*r+Z/r^3 ≤ s) :
    4*Z/r^2 ≤ (s-2*r)^2 := by
  have a := mul_le_mul_of_nonneg_right h (show 0 ≤ 4*r by positivity)
  have b : (3*r+Z/r^3)*(4*r)=12*r^2+4*Z/r^2 := by field_simp;ring
  nlinarith [sq_nonneg (s-4*r)]

theorem upperShape (w : ℝ) (hw : w^2=1/2) (hp : 0<w) :
    1+(w+1002/50000)^2 < 153/100 ∧ 135/100 < 1+(w-1002/50000)^2 := by
  constructor <;> nlinarith

#print axioms ratio
#print axioms radial
#print axioms stationary
#print axioms upperShape
end LocalCurve
