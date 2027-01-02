import Mathlib

namespace Response

theorem schur (g f z w c : ℝ) (h : g*w = -f) :
    c+2*f*z+g*z^2 = c-g*w^2+g*(z-w)^2 := by
  rw [show f = -g*w by linarith]
  ring

theorem tangent (p c a h : ℝ) (hp : 0 < p)
    (hd : 0 ≤ 2*p*(c-a)+p^2*h) : a-p*h/2 ≤ c := by
  apply le_of_mul_le_mul_left _ hp
  nlinarith

theorem certify (b v e : ℝ) (he : v-b ≤ e) (hv : e < v) : 0 < b := by
  linarith

theorem onset (a b e : ℝ) (ha : 0 ≤ a) (he : a-b ≤ e) :
    -b ≤ e := by linarith

end Response
#print axioms Response.schur
#print axioms Response.tangent
#print axioms Response.certify
#print axioms Response.onset
