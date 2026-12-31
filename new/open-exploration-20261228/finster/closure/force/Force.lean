import Mathlib

namespace Force

theorem transfer (d D : ℝ) :
    d^2 ≤ 11/10*D^2 + 11*(d-D)^2 := by
  nlinarith [sq_nonneg (10*d-11*D)]

theorem slope (d D b : ℝ) :
    b*d ≤ b*D+1000000*(d-D)^2+b^2/4000000 := by
  nlinarith [sq_nonneg (2000000*(d-D)-b)]

theorem copositive (a b c : ℝ) (ha : 0 < a)
    (h : ∀ t : ℝ, 0 ≤ t → 0 ≤ c+2*t*b+t^2*a) (hb : b < 0) :
    b^2 ≤ c*a := by
  have ht := h (-b/a) (div_nonneg (by linarith) ha.le)
  field_simp at ht
  nlinarith

theorem trap (v w : ℝ) (hw : 0 < w)
    (h : 1000*(v-w)^2 ≤ 661/1000*v*w) :
    v < 103/100*w := by
  by_contra! hn
  nlinarith [mul_nonneg (show 0 ≤ v-103/100*w by linarith) hw.le,
    sq_nonneg (v-103/100*w), sq_pos_of_pos hw]

theorem fourCorner (s v : ℝ) (hs : s ≤ 8/10000000) (hv : v ≤ 21/10^14) :
    (2501/1000)*((2*s/(6/100)+661/1000*v/(6/100)^2+3*31/10^8)/(11/10)
      +2*s/(6/100)/(26/10)+10*(1/20000)^2) < 1/10000 := by
  norm_num at *
  linarith

theorem cloud (r d D : ℝ) (hr : |r| ≤ 1/10000) (hd : 0 ≤ D)
    (_hh : D ≤ d) (h : d ≤ 1/10000) :
    10*(r^2+d^2) ≤ 14/10000*(|r|+D)+2*(59/1000)^2*1000000*(d-D)^2 := by
  have e := transfer d D
  have a := mul_le_mul_of_nonneg_left hr (abs_nonneg r)
  rw [← sq, sq_abs] at a
  nlinarith [abs_nonneg r, sq_nonneg (d-D)]

theorem exclusion (v f : ℝ) (hv : 0 ≤ v)
    (h : 47/50+15/1000*(15/16)*(17/100/(11/10)^2)*v ≤ f)
    (g : f ≤ 47/50+(2501/1000)^2*(2/10000)*v/(25/9)) : v = 0 := by
  linarith

#print axioms transfer
#print axioms slope
#print axioms copositive
#print axioms trap
#print axioms fourCorner
#print axioms cloud
#print axioms exclusion

end Force
