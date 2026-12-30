import Mathlib

namespace Tube

theorem cosine (m l v : ℝ) (hm : -1 < m) (hl : m ≤ l) :
    (l+v)^2/(1+l)-l ≤ (m+v)^2/(1+m)-m := by
  have h₁ : 0 < 1+m := by linarith
  have h₂ : 0 < 1+l := by linarith
  field_simp
  linear_combination mul_nonneg (sub_nonneg.mpr hl) (sq_nonneg (1-v))

theorem linearLoss (x y d : ℝ) :
    10*(x+y)*d ≤ 7/1000*d^2+50000/7*(x^2+y^2) := by
  linear_combination 7/2000 * sq_nonneg (d-10000/7*x) + 7/2000 * sq_nonneg (d-10000/7*y)

theorem diagonal (v r d m : ℝ) (h : (v-m)^2=d^2) :
    1+r^2 + 2*r*v - (1+r^2+2*r*m) = 2*r*(v-m) ∧
    (2*v^2-1)-(2*(m^2+d^2)-1)=4*m*(v-m) := by
  constructor
  · ring
  · linear_combination 2*h

theorem monotone (a b t c : ℝ) (hc : -1 ≤ c) (ht : 0 ≤ t)
    (ha : t ≤ a) (hb : t ≤ b) :
    c^2+2*t^2*c+2*t^2-1 ≤ c^2+2*a*b*c+a^2+b^2-1 := by
  have hab : 0 ≤ a*b-t^2 := by
    nlinarith [mul_le_mul_of_nonneg_left ha (ht.trans hb),
      mul_le_mul_of_nonneg_right hb ht]
  linear_combination sq_nonneg (a-b) + 2*mul_nonneg hab (show 0 ≤ 1+c by linarith)

#print axioms cosine
#print axioms linearLoss
#print axioms diagonal
#print axioms monotone
end Tube
