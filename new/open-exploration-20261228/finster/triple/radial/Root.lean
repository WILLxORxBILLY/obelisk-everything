import Mathlib

namespace RootEnvelope

theorem envelope (a p f : ℝ) (hp : 0 < p) (hf : 0 ≤ f) :
    2*a*f-p*f^2 ≤ (max a 0)^2/p := by
  apply (le_div_iff₀ hp).mpr
  by_cases h : 0 ≤ a
  · rw [max_eq_left h]
    nlinarith [sq_nonneg (a-p*f)]
  · rw [max_eq_right (le_of_not_ge h)]
    have h₁ : a*f ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (le_of_not_ge h) hf
    have h₂ : 2*a*f-p*f^2 ≤ 0 := by nlinarith [mul_nonneg hp.le (sq_nonneg f)]
    nlinarith [mul_nonpos_of_nonpos_of_nonneg h₂ hp.le]

theorem row (u T M s d x y z p P n N : ℝ) :
   u*(x^2-2*y*z) - p*n =
   u*(-2*T*x - 2*M*(s*z+d*y) - T^2 + 2*s*d*M^2) -
   P*n - u*N*(p-P) + u*((x+T)^2-2*(y-s*M)*(z-d*M)) - (p-P)*(n-u*N) := by
  ring

theorem remainder (v a b c h r : ℝ) (hh : h ≠ 0) :
   v+r*(a+r*(b+r*c)) =
   v*(1-r/h)^2 + r*((a+2*v/h)+r*((b-v/h^2)+r*c)) := by
  field_simp
  ring

theorem bend (c z r q : ℝ) (hz : 0 < z) (hb : c^2 ≤ 2*z*q) :
    2*r*(c-r*z) ≤ q := by
  apply le_of_mul_le_mul_left _ hz
  nlinarith [sq_nonneg (c-2*r*z)]

#print axioms envelope
#print axioms row
#print axioms remainder
#print axioms bend
end RootEnvelope
