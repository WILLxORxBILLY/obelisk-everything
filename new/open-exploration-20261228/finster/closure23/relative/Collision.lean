import Mathlib

namespace Collision

theorem pay (m C x y : ℝ) (hm : 0 < m) (hc : 0 < C)
    (h : 0 ≤ m*x+C*y) : 0 ≤ (m*x+C*y)/(m+C) :=
  div_nonneg h (by positivity)

theorem interpolation (m c p x y : ℝ)
    (hc : 0 ≤ c) (hp : p ≤ 1) (hp' : 0 ≤ p)
    (hx : -c*p^2 ≤ m*x)
    (hy : 2*p-p^2 ≤ (2:ℝ)^22*y) :
    0 ≤ m*x+(2:ℝ)^22*c*y := by
  nlinarith [mul_le_mul_of_nonneg_left hy hc, mul_nonneg (mul_nonneg hc hp') (sub_nonneg.mpr hp)]

theorem correction (m J V : ℝ) (hm : 1 < m) :
    J + V/m - (V - V/m)/(m-1) = J := by
  have h : m ≠ 0 := by linarith
  have h' : m - 1 ≠ 0 := by linarith
  field_simp
  ring

theorem unique (m J V r : ℝ) (hm : 1 < m) (hv : V ≠ 0)
    (h : J + V/m - r*(V - V/m) = J) : r*(m-1)=1 := by
  have hz : m ≠ 0 := by linarith
  field_simp at h
  apply mul_right_cancel₀ hv
  linarith

#print axioms pay
#print axioms interpolation
#print axioms correction
#print axioms unique
end Collision
