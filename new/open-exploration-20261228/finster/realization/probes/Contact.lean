import Mathlib
namespace Contact
theorem high (x : ℝ) (hx : (x-2/5)^2*(x-4/5)^2=0) :
    x=2/5 ∨ x=4/5 := by
  rcases mul_eq_zero.mp hx with h | h
  · left; nlinarith
  · right; nlinarith
theorem incidence (i j r : ℝ) :
    (i+j-2-2*r)/10 = ((i/5+j/5)-(2/5+2/5*r))/2 := by ring
theorem price (z u : ℝ) :
    7/50+4*z+(5-2*7/50)*u =
    7/50+ ((4+4*z)-4)+59/50*((24+4*u)-24) := by ring
theorem disjoint (x y : ℝ) :
    (2/5+2/5*x)*(2/5+2/5*y) = 4/25*(1+x+y+x*y) := by ring
theorem hidden (d a b : ℝ) (h : 2*a+3*b=d) (k : a+b=1) :
    2/5*a+8/25*b=2/5-2/25*(d-2) := by linarith
theorem perturb (x y t : ℝ) :
    x^2+2*t*x+t^2-(y^2+2*t*y+t^2) = x^2-y^2+2*t*(x-y) := by ring
theorem alternative (x y e : ℝ) (hy : |y| ≤ e) (h : |y/4+x/2| ≤ e) :
    2/5 * |x| ≤ e := by
  rw [abs_le] at hy h
  cases le_total 0 x with
  | inl hx => rw [abs_of_nonneg hx]; linarith
  | inr hx => rw [abs_of_nonpos hx]; linarith
theorem spline (s x t d : ℝ) :
    ((s+2*x+t*d)-2*(s+x)+s)=t*d := by ring
#print axioms high
#print axioms incidence
#print axioms price
#print axioms disjoint
#print axioms hidden
#print axioms perturb
#print axioms alternative
#print axioms spline
end Contact
