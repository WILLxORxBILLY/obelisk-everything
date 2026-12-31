import Mathlib

namespace CollisionBridge

theorem residual (d b p q xy : ℝ) (h : d ≠ 0) :
    ((d * xy + b * (p * q)) - b * (p * q)) / d = xy := by
  rw [add_sub_cancel_right]
  exact mul_div_cancel_left₀ xy h

theorem reflection (a b m g : ℝ) (hm : m ≠ 0) :
    g - (a/m)*b - (b/m)*a + (a/m)*(b/m)*(2*m) = g := by
  field_simp
  ring

theorem fraction (n h t x : ℝ) (hn : 0 < n) (hh : 0 < h) (ht : 0 ≤ t) :
    0 ≤ (1-x)/n-x*(t/h) ↔ x ≤ h/(h+n*t) := by
  have : 0 < h+n*t := by positivity
  rw [le_div_iff₀ this, sub_nonneg]
  field_simp
  constructor <;> intro e <;> linarith

theorem absolute_bound (h t s q : ℝ) (hh : 0 < h) (th : t ≤ h)
    (hs : s ≤ 5*t) (hq : 1 ≤ q)
    (mass : h^2 ≤ (h-q)*(h+s)+t*s)
    (s0 : 0 ≤ s) : q ≤ 10*t := by
  apply le_of_mul_le_mul_right _ hh
  nlinarith [mul_le_mul_of_nonneg_right hs hh.le,
    mul_le_mul_of_nonneg_right th s0, mul_nonneg (by linarith : 0 ≤ q) s0]

theorem resolution (h t q : ℝ) (hq : 1 ≤ q) (qu : q ≤ 10*t)
    (hp : 2*h*q-q^2 ≤ (q+4*t)^2+4*t^2) :
    h ≤ 10*t^2+14*t := by
  apply le_of_mul_le_mul_right _ (by linarith : 0 < q)
  nlinarith [mul_le_mul_of_nonneg_right qu (by linarith : 0 ≤ q),
    mul_le_mul_of_nonneg_right hq (sq_nonneg t)]

#print axioms residual
#print axioms reflection
#print axioms fraction
#print axioms absolute_bound
#print axioms resolution

end CollisionBridge
