import Mathlib
namespace Tilt
theorem wrong (e k : ℝ) :
    k*(15*(1/16-e)^2+(1/16+15*e)^2-1/16) = k*240*e^2 := by ring
theorem threshold :
    255*(1/16+15/(2:ℝ)^18)^2 < 1 ∧ 256*(1/16+15/(2:ℝ)^18)^2 > 1 := by
  norm_num
theorem cancellation (r x b W l : ℝ)
    (hl : l ≤ W^2-(x+b)^2) (hr : 0 ≤ r) :
    r*l+r*x*(x+b) ≤ r*(W^2-b*(x+b)) := by
  linarith [mul_le_mul_of_nonneg_left hl hr]
theorem last (t d l : ℝ) (ht : 1 < t)
    (hp : 0 ≤ -d+(l+d)/(t-1)^2) : t*(t-2)*d ≤ l := by
  have h := (le_div_iff₀ (show 0 < (t-1)^2 by positivity)).mp
      (show d ≤ (l+d)/(t-1)^2 by linarith)
  linarith
#print axioms wrong
#print axioms threshold
#print axioms cancellation
#print axioms last
end Tilt
