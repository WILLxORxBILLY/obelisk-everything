import Mathlib
namespace PauliWidth

theorem budget (y : ℝ) (hy : 0 ≤ y) :
    (47/100)*(1/2+y/4)*(1-33*y^2/100) < 7/25 := by
  nlinarith [sq_nonneg (33*y-25), mul_nonneg hy (sq_nonneg y)]

theorem attenuation (v : ℝ) (hv : 0 ≤ v) :
    1 - 33*v/100 ≤ (1-9*v/100)^2 := by nlinarith [sq_nonneg v]

theorem spread (w : ℝ) (hw : 0 ≤ w) :
    (1+w)^2 ≤ (1/2+w)*2*(1+w^2) := by
  nlinarith [mul_nonneg hw (sq_nonneg w)]

#print axioms budget
#print axioms attenuation
#print axioms spread
end PauliWidth
