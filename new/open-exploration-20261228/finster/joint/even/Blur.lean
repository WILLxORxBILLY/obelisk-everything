import Mathlib

namespace Blur

theorem reconstruct (u v : ℝ) :
    19/20*((19*u-v)/18)+1/20*((19*v-u)/18) = u := by ring

theorem mixture (f g : ℝ) :
    (19/20)^2*f+(1/20)^2*f+2*(19/20)*(1/20)*g =
    181/200*f+19/200*g := by ring

theorem compact (x : ℝ) :
    (1-2*x-x^2)^2 + (1+2*x-x^2)^2 = 2*(1+x^2)^2 := by ring

theorem outward : Real.sqrt 2 - 1 < 207107/500000 := by
  nlinarith [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]

theorem radial (a b : ℝ) (ha : 0 < a) (hb : 0 < b) :
    a^2*b^2*((Real.sqrt 2 / a-1)^2 + (Real.sqrt 2 / b-1)^2)/10000 =
    (b^2*(a-Real.sqrt 2)^2 + a^2*(b-Real.sqrt 2)^2)/10000 := by
  field_simp
  ring

#print axioms reconstruct
#print axioms mixture
#print axioms compact
#print axioms outward
#print axioms radial
end Blur
