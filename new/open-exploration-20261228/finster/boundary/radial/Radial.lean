import Mathlib

namespace WeightedRoots

theorem compact (T p q r u v : ℝ) :
 T^2-2*q*r-p*(u*r+v*q-T)
 = (T+p/2)^2-2*(q+u*p/2)*(r+v*p/2)-(1-2*u*v)*p^2/4 := by ring

theorem young (a b : ℝ) :
 2*a*b ≤ (a+9*b/2)^2/9 := by nlinarith [sq_nonneg (a-9*b/2)]

theorem charge (a h f : ℝ) (h₁ : 1 ≤ f) :
 45*f*(9*f-5)*(a^2/(9*f-5)+h^2/5-(a-h)^2/(9*f))
 = (5*a+(9*f-5)*h)^2 := by
  have hf : f ≠ 0 := by linarith
  have hk : 9*f-5 ≠ 0 := by linarith
  have ha : (9*f-5)*(a^2/(9*f-5)) = a^2 := mul_div_cancel₀ _ hk
  have hz : (9*f)*((a-h)^2/(9*f)) = (a-h)^2 := mul_div_cancel₀ _ (by positivity)
  linear_combination 45*f*ha - 5*(9*f-5)*hz

theorem cubic (Z a b x : ℝ) :
 4*Z*(a+b*x+Z*x^2) = 4*Z*a-b^2+(2*Z*x+b)^2 := by ring

theorem cheap (x : ℝ) :
 0 < 552/1000 - (556/1000)*(3/7) -(833/1000)*x + (556/1000)*x^2 := by
 nlinarith [sq_nonneg (1112*x-833)]

theorem angle (x : ℝ) (hx : 2/5 ≤ x) (he : x^2+(1-x)^2/4 ≤ 1/5+40/833) : False := by
 nlinarith

theorem d_contact (u : ℝ) :
 let z := (8-6*u)*7/384
 let h := u/4+z
 let d := (16*h-8/5+z*(60/7-4/5))/10
 let P := fun m : ℝ => -d/10-(2/25)*m-h*(m^2-1/5)-z*(m^3-3*m/7)
 (∀ m : ℝ, P m -2*u*(m/8+11/200)*(1/5-m) = z*(1/5-m)*(m+3/5)^2) ∧
 P 1 + (4/5)*(2*d-u/5) = 0 := by
 dsimp
 constructor
 · intro m; ring
 · ring

#print axioms compact
#print axioms young
#print axioms charge
#print axioms cubic
#print axioms cheap
#print axioms angle
#print axioms d_contact
end WeightedRoots
