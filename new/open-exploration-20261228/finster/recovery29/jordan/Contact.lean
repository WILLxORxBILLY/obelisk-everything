import Mathlib
namespace JordanContact

theorem rankTwo (C Q m t : ℝ)
  (h : C = 86/100*Q - 72/100*m^2) (v : m^2 ≤ Q/2) (u : t^2 ≤ m^2) :
  C ≥ t^2 := by nlinarith

theorem nullTime (r : ℝ) (h : 4*(r-1)^2=r^2) : r=2/3 ∨ r=2 := by
  have e : (r-2/3)*(r-2)=0 := by linarith
  exact (mul_eq_zero.mp e).imp sub_eq_zero.mp sub_eq_zero.mp

theorem ambient (c s d : ℝ) (h : c^2-s^2=1) :
  (c*d+s)^2-(s*d+c)^2=d^2-1 := by
  linear_combination (d^2-1)*h

theorem weighted (x y w : ℝ) :
  (w*x + (1-w)*y)^2 =
   w^2*x^2 + 2*w*(1-w)*x*y+(1-w)^2*y^2 := by ring

end JordanContact
#print axioms JordanContact.rankTwo
#print axioms JordanContact.nullTime
#print axioms JordanContact.ambient
#print axioms JordanContact.weighted
