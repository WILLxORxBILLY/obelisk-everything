import Mathlib
namespace Pauli

theorem young (a b l : ℝ) (hl : 0 < l) :
    (a+b)^2 ≤ (1+l)*a^2 + (1+1/l)*b^2 := by
  field_simp
  nlinarith [sq_nonneg (a*l-b)]

theorem panel (f h e d k : ℝ) (hf : 0 ≤ f) (hh : 0 ≤ h) (he : e ≤ d)
    (hd : 0 < d) (hdk : h*k < d)
    (hed : f < h → e ≤ f*k) : h*e ≤ f*d := by
  by_cases h0 : f < h
  · have hm := mul_le_mul_of_nonneg_left (hed h0) hh
    nlinarith [mul_le_mul_of_nonneg_left hdk.le hf]
  · have hx : h ≤ f := by linarith
    nlinarith [mul_le_mul_of_nonneg_left he hh, mul_le_mul_of_nonneg_right hx hd.le]

theorem edge (a b w : ℝ) (hw : 0 ≤ w) :
    0 ≤ w*a^2 + 2*w*a*b + w*b^2 := by
  nlinarith [mul_nonneg hw (sq_nonneg (a+b))]

theorem reserve (v : ℝ) (hv : 0 ≤ v) :
    1 - 4*v/5 ≤ (1-7*v/18)^2 := by nlinarith [sq_nonneg v]

theorem variance (a b p q : ℝ) :
    ((a+p)^2 + (a-p)^2 + (b+q)^2 + (b-q)^2)/4 - ((a+b)/2)^2 =
    (a-b)^2/4 + (p^2 + q^2)/2 := by ring

#print axioms young
#print axioms panel
#print axioms edge
#print axioms reserve
#print axioms variance
end Pauli
