import Mathlib
namespace Variance
theorem payoff (s t q k a b c z : ℝ)
    (h : 256 * (s+k*t-(1+9*k)/80) ≥ a+b+c+z)
    (hc : s+q*t ≤ (1+9*q)/80) :
    256*(k-q)*(t-9/80) ≥ a+b+c+z := by
  linarith

theorem centered (u r w : ℝ) (hw : w^2 = 2) :
    1 - w*r + u/2 = (u-r^2)/2 + (1-r/w)^2 := by
  have hn : w ≠ 0 := by intro h; rw [h] at hw; norm_num at hw
  field_simp
  linear_combination (2*r*w-r^2)*(-hw)

theorem graph (a b x y : ℝ) (ha : b ≤ a) (hx : y ≤ x)
    (hb : 0 ≤ b) (hy : 0 ≤ y) :
    0 ≤ a*x-b*y := by
  nlinarith [mul_nonneg (sub_nonneg.mpr ha) (show 0 ≤ x by linarith),
             mul_nonneg hb (sub_nonneg.mpr hx)]
#print axioms payoff
#print axioms centered
#print axioms graph
end Variance
