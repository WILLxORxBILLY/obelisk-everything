import Mathlib
namespace CostCap

theorem laplacian (F K f g : ℝ) :
    F*(f^2+g^2)/2 - K*f*g = F*(f-g)^2/2+(F-K)*f*g := by ring
theorem domination (Q M d H : ℝ) (h : 2*M^2-Q ≤ d) (k : H ≤ 2*Q+8*M^2) :
    H/12 - (52/75)*d ≤ 0.86*Q-0.72*M^2 := by linarith
theorem supremum (b x y : ℝ) (hb : 0 < b) (hy : 0 ≤ y) :
    2*x*y-b*y^2 ≤ (max x 0)^2/b := by
  rw [le_div_iff₀ hb]
  rcases le_total x 0 with h|h
  · rw [max_eq_right h]
    have hg : 2*x*y-b*y^2 ≤ 0 := by
      nlinarith [mul_nonpos_of_nonpos_of_nonneg h hy, mul_nonneg hb.le (sq_nonneg y)]
    simpa using mul_nonpos_of_nonpos_of_nonneg hg hb.le
  · rw [max_eq_left h]
    nlinarith [sq_nonneg (x-b*y)]
theorem cap (x : ℝ) : 1/5 + (x-1/5)^2/(4/5) = x^2+(1-x)^2/4 := by ring
theorem face (i : ℝ) :
    1/5-i+(1-i)*((1+4*i)/5)+(((1+4*i)/5)-1/5)^2/(4/5) = 2*(1-i)/5 := by ring
theorem simple (t : ℝ) (hl : -(1/4) ≤ t) (hr : t ≤ 1) :
    t^2 ≤ 3*t/4+1/4 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr hr) (show 0 ≤ t+1/4 by linarith)]
theorem interior (x : ℝ) (h : 0 < x) (hu : x < 1/5) :
    0 < 8*x^2*(1-5*x)*(5*x^2+4*x+1)/(5*(3*x+1)*(5*x+1)*(5*x^2+2*x+1)) := by
  have : 0 < 1-5*x := by linarith
  positivity
#print axioms laplacian
#print axioms domination
#print axioms supremum
#print axioms cap
#print axioms face
#print axioms simple
#print axioms interior
end CostCap
