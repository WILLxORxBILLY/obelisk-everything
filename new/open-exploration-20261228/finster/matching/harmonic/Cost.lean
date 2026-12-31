import Mathlib
namespace HarmonicCost
theorem node (h : ℝ) (a : 0 ≤ h) (b : h ≤ 1) :
  (4*max (h+h^2) 0 +4*max (-h+(-h)^2) 0)/2 = 2*h+2*h^2 := by
  rw [max_eq_left (by nlinarith : (0:ℝ) ≤ h+h^2),
      max_eq_right (by nlinarith : -h+(-h)^2 ≤ 0)]
  ring
theorem polarization (p q r e : ℝ)
    (h1 : |p| ≤ e) (h2 : |q| ≤ e) (h3 : |(p+2*r+q)/4| ≤ e) :
    |r| ≤ 3*e := by
  rw [abs_le] at *
  constructor <;> linarith
theorem floor_budget (x B : ℝ) (pos : 0 < x)
    (h : 2*(4*x^2)+2*(4*x^2)^2-2*x^2 ≤ 64*(2*x)^3*(8+2*x^2+2*B)) :
    3/(512*x) - 4 - x^2 ≤ B := by
  have z : 6*x^2 ≤ 64*(2*x)^3*(8+2*x^2+2*B) := by
    nlinarith [sq_nonneg (4*x^2)]
  rw [sub_le_iff_le_add,sub_le_iff_le_add,div_le_iff₀ (by positivity)]
  apply le_of_mul_le_mul_left _ (by positivity : 0 < 2*x^2)
  linarith
theorem jet (d : ℝ) (h : |d| ≤ (1+1/200)/3 + |d|/600) :
    |d| < 1/2 := by linarith
#print axioms node
#print axioms polarization
#print axioms floor_budget
#print axioms jet
end HarmonicCost
