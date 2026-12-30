import Mathlib

namespace Charge

theorem signGain (r : ℝ) :
    (5/2:ℝ)^2 * (3/16) * (6/5*r) = 45*r/32 := by ring

theorem signPaid (r : ℝ) (hr : 0 < r) (hu : r ≤ 1/40) :
    0 < 7/50*r^2 + (3/8)*r - 2/5*r^2 := by
  nlinarith [mul_le_mul_of_nonneg_left hu hr.le]

theorem curvature (a b c w x : ℝ)
    (ha : x*|b|/250 ≤ a) (hb : |b| ≤ x/500)
    (hc : 1/8 ≤ c) : 0 ≤ a + b*w + c*w^2 := by
  have e := mul_le_mul_of_nonneg_left hb (abs_nonneg b)
  rw [← sq, sq_abs] at e
  nlinarith [mul_nonneg (sub_nonneg.mpr hc) (sq_nonneg w), sq_nonneg (w+4*b)]

theorem before (t : ℝ) (ht : 17/20 ≤ t) :
    1 ≤ (1-t)^2/2 + 13*t*(1-t)/10 + 5*t^2/4 := by
  nlinarith

theorem after (l m c : ℝ) (hl : l ≤ 6/25) (ha : l ≤ m)
    (hb : m ≤ l+1/40) (hc : 8/5 ≤ c) :
    m-l ≤ (m-l)*(1-m)*c := by
  have h : 1 ≤ (1-m)*c := by
    nlinarith [mul_nonneg (show 0 ≤ 1-m by linarith) (sub_nonneg.mpr hc)]
  nlinarith [mul_le_mul_of_nonneg_left h (sub_nonneg.mpr ha)]

theorem fraction (v b t : ℝ) (h : 7/50*v < 2/5*b) (h₂ : t ≤ 2*v) :
    7/40*t < b := by linarith

theorem tent (v : ℝ) (hv : 0 < v) :
    2*(2/5)^2*100*(58/1000)^2*v < 7/50*v := by linarith

end Charge
#print axioms Charge.signPaid
#print axioms Charge.curvature
#print axioms Charge.after
#print axioms Charge.fraction
