import Mathlib
namespace Slice
theorem envelope (a t : ℝ) :
  a*(1-a)+(a-t)^2 = a*(1-t)^2+(1-a)*t^2 := by ring
theorem loss (u a b : ℝ) :
  u*a^2+(1-u)*b^2-(u*a+(1-u)*b)^2=u*(1-u)*(a-b)^2 := by ring
theorem branch (a t : ℝ) (ha : 0 ≤ a) (ht : t ≤ 1/2) :
  t^2 ≤ a*(1-a)+(a-t)^2 := by nlinarith
theorem gap : (47:ℚ)/50-554/607=829/30350 := by norm_num
theorem signed (x y : ℝ) (h : x^2=y^2) : x=y ∨ x= -y := by
  have hz : (x-y)*(x+y)=0 := by nlinarith
  rcases mul_eq_zero.mp hz with e|e
  · left; linarith
  · right; linarith
#print axioms envelope
#print axioms loss
#print axioms branch
#print axioms gap
#print axioms signed
end Slice
