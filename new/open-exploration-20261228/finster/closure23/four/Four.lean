import Mathlib

namespace Four

theorem middle (a b : ℝ) :
    (a^2 - 2*b^2 + 2*(2*b-a)^2) - (a^2-b^2)/2
      = ((13*b-8*a)^2+a^2)/26 := by ring

theorem inner (a b : ℝ) (h : b ≤ a) (j : 2*a ≤ 3*b) :
    (a^2-b^2)/2 ≤ (a-b)*(3*b-a) := by
  nlinarith [mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ 5*b-3*a by linarith)]

theorem outer (a b : ℝ) (h : 2*b ≤ a) (j : 0 ≤ b) :
    (a^2-b^2)/2 ≤ a^2-2*b^2 := by nlinarith

theorem radial (r s : ℝ) (hr : 0 ≤ r) (hr1 : r ≤ 1)
    (hs : -1 ≤ s) (hs1 : s ≤ 1) :
    |6*(1+r)-32*s^2| ≤ 26 := by
  rw [abs_le]
  constructor <;> nlinarith

theorem harmonic (r m s : ℝ) :
    (-32*m^3+6*m)-(-32*s^3*r+6*s*r^2)
       = (m-s)*(6-32*(m^2+m*s+s^2)) + (1-r)*s*(6*(1+r)-32*s^2) := by ring

theorem dispersion (a e : ℝ) (ha : 0 < a) (he : e ≤ 1/1250) :
    0 < a^2*(1/500-(49/20)*e) := by
  exact mul_pos (sq_pos_of_pos ha) (by linarith)

#print axioms middle
#print axioms inner
#print axioms outer
#print axioms radial
#print axioms harmonic
#print axioms dispersion

end Four
