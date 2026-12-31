import Mathlib
namespace Depth
theorem price (r : ℝ) :
    7/50+8*((1-r)/2)/5=47/50-4/5*r := by ring
theorem rooted (r : ℝ) :
   (1-3*r)/100-((1-r)/10)^2 = -r*(1+r)/100 := by ring
theorem variance (n r : ℝ) :
   n*(3*n-2)-(6*n-8)*n*(n-1)*r+n*(n-1)*(n-2)*(n-3)*r^2
     -(n-n*(n-1)*r)^2 = 2*n*(n-1)*(1+r)*(1-(2*n-3)*r) := by ring
theorem lattice (x l u : ℝ) (h : x ≤ l ∨ u ≤ x) (hlu : l ≤ u) :
    0 ≤ x^2-(l+u)*x+l*u := by
  rcases h with h | h
  · nlinarith [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr (h.trans hlu))]
  · nlinarith [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr (hlu.trans h))]
theorem attain (x l u : ℝ) (h : l < u) :
    (u-x)/(u-l)*l^2+(x-l)/(u-l)*u^2-x^2=(x-l)*(u-x) := by
  have z := sub_ne_zero.mpr h.ne'
  field_simp
  ring
#print axioms price
#print axioms rooted
#print axioms variance
#print axioms lattice
#print axioms attain
end Depth
