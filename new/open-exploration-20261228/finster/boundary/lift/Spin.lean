import Mathlib

namespace SpinLift

theorem charge (a h f : ℝ) (hf : 1 ≤ f) :
 (a-h)^2/(9*f) ≤ a^2/(9*f-50/9) + 9*h^2/50 := by
  have h₁ : 0 < 9*f-50/9 := by linarith
  have h₂ : 0 < 9*f := by linarith
  apply (div_le_iff₀ h₂).mpr
  rw [add_mul, div_mul_eq_mul_div]
  rw [← sub_le_iff_le_add, le_div_iff₀ h₁]
  nlinarith [sq_nonneg (50*a+(81*f-50)*h)]

theorem monotonicity (x y d : ℝ) (hx : 1/2 ≤ x) (hy : y ≤ 3/2) (hd : 0 ≤ d) :
  (x^2+y^2)/2+(9/50)*(x-y)^2 ≤
  ((x+d)^2+y^2)/2+(9/50)*(x+d-y)^2 := by
 have hp : 0 ≤ 34*x-9*y := by linarith
 nlinarith [mul_nonneg hp hd]

theorem clipped (q v : ℝ) :
  ((q+v)^2+q^2)/2 - q^2+(9/50)*v^2 = q*v+(17/25)*v^2 := by ring

noncomputable def n (u : ℝ) : ℝ := (1-u)^3*(3+u)/16
noncomputable def n₂ (u : ℝ) : ℝ := (1-u)^4*(4+u)/40

theorem spinor_moments (u : ℝ) :
 n u = 3/16-u/2+3*u^2/8-u^4/16 ∧
 n₂ u = 1/10-3*u/8+u^2/2-u^3/4+u^5/40 ∧
 n₂ u + 2*u*n u = (1-u)^3*(1+3*u+u^2)/10 := by
 unfold n₂ n
 constructor
 · ring
 constructor <;> ring

theorem variance (u : ℝ) :
 u^2+1/5-n₂ u-(u+n u)^2 = 1/5-n₂ u-2*u*n u-(n u)^2 := by ring

theorem upper_dividend (u d q : ℝ) :
 q*d*(1+u)+(17/25)*d^2*(1+u)^2-
 (2*q*d*(u+n u)+d^2*(u^2+1/5-n₂ u)) =
 q*d*(1-u-2*n u)+d^2*(12/25+34*u/25-8*u^2/25+n₂ u) := by ring

theorem lower_dividend (v q : ℝ) :
 q*v+(17/25)*v^2-(2*q*(3/16)*v+v^2/10) = (5/8)*q*v+(29/50)*v^2 := by ring

theorem hinge (K A t b l E F x : ℝ) :
 (x-l)*(t*(x+b)-K-A*(2-b-x)) + 2*(E*x+(F-E)*l)*(l-x)
 = (x-l)*(t*(l+b)-K-A*(2-b-l)-2*F*l+(t+A-2*E)*(x-l)) := by ring

theorem lower_triangle (r c Z f v b : ℝ) :
 -(c-Z*r)*(r+v)^2 + f*v + b*v^2 =
 -(c-Z*r)*r^2 + v*(f-(2*r+v)*(c-Z*r)+b*v) := by ring

theorem lower_edge (r c Z f : ℝ) :
 2*Z*(f-2*r*(c-Z*r)) = 2*Z*f-c^2+(c-2*Z*r)^2 := by ring

theorem signed_contact (w z : ℝ) :
 let P := fun x : ℝ => -w/5-(w-1/10-4*z/7)*x-w*(x^2-1/5)-z*(x^3-3*x/7)
 P 0 = 0 ∧ P 1 + 2*w - 1/10 = 0 ∧ P (-1) + 1/10 = 0 := by
 dsimp
 constructor
 · ring
 constructor <;> ring

-- Columns of the degree-six Bernstein transform, with the same scaling as check.py.
def bern (x a b c d e f g : ℝ) : ℝ :=
 (1-x)^6*a+6*x*(1-x)^5*b+15*x^2*(1-x)^4*c+20*x^3*(1-x)^3*d+
 15*x^4*(1-x)^2*e+6*x^5*(1-x)*f+x^6*g

theorem bern_check (x : ℝ) :
 bern x 60 50 36 21 8 0 0 = 60*(1+x)*(1-x)^2 ∧
 bern x 60 70 76 75 64 40 0 = 60*(1+x)*(1-x^2) ∧
 bern x 720 1180 1744 2388 3088 3820 4560 = 15*(1+x)*(48+136*x-32*x^2) ∧
 bern x 30 35 50 75 100 110 120 = 300*(1+x)*(1/5-n₂ x-2*x*n x) := by
 unfold bern n₂ n
 constructor
 · ring
 constructor
 · ring
 constructor <;> ring

#print axioms charge
#print axioms monotonicity
#print axioms clipped
#print axioms spinor_moments
#print axioms variance
#print axioms upper_dividend
#print axioms lower_dividend
#print axioms hinge
#print axioms lower_triangle
#print axioms lower_edge
#print axioms signed_contact
#print axioms bern_check
end SpinLift
