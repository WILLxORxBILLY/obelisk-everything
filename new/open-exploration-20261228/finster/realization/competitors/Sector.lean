import Mathlib
namespace Sector
theorem contact (s t m h : ℝ) :
    (s*t+m)^2 - (1-s^2)*(1-t^2) + h^2 =
    s^2+t^2-1+m^2+2*s*t*m+h^2 := by ring
theorem pay (f h k z a l : ℝ) (hz : 0 ≤ z) (hl : 0 ≤ l) (hu : l ≤ 1)
    (hp : 0 ≤ f + l*h) (hq : k+a ≤ l) :
    (k+a)*z ≤ f + max 0 (h+z) := by
  have r := mul_le_mul_of_nonneg_right hq hz
  rcases le_total 0 (h+z) with p|p
  · rw [max_eq_right p]; nlinarith [mul_le_mul_of_nonneg_right hu p]
  · rw [max_eq_left p]; nlinarith [mul_nonpos_of_nonneg_of_nonpos hl p]
theorem wedge (a b d : ℝ) :
    8*(a+b)*d ≤ d^2/2000+64000*(a^2+b^2) := by
  nlinarith [sq_nonneg (d-8000*(a+b)), sq_nonneg (a-b)]
theorem harmonic (m d k t : ℝ) :
    k/4*(5*(m^2+d^2/3)-1)+t/4*(7*(m^3+m*d^2)-3*m)
    = k/4*(5*m^2-1)+ t/4*(7*m^3-3*m)+(5*k+21*m*t)/12*d^2 := by ring
theorem radial (s t : ℝ) : 0 ≤ (s-t)^2+(s-2/5)^2*(s-1/2)^2+(t-2/5)^2*(t-1/2)^2 := by positivity
#print axioms contact
#print axioms pay
#print axioms wedge
#print axioms harmonic
#print axioms radial
end Sector
