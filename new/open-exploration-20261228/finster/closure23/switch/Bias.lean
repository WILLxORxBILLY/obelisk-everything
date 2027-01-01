import Mathlib
namespace Bias
theorem excess (p : ℝ) :
    94/100 * p^2 + 94/100 * (1-p)^2 + 2*146/100*p*(1-p) - 94/100
    = 26/25*p*(1-p) := by ring
theorem adjacent (v a b : ℝ) (h : v ≤ a ∨ b ≤ v) (hab : a ≤ b) :
    v*(1-v) ≤ v*(1-a-b)+a*b := by
  rcases h with h|h
  · nlinarith [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr (h.trans hab))]
  · nlinarith [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr (hab.trans h))]
theorem penalty (x y t : ℝ) (ht : t^2 ≤ 32*x^2*y^2) :
    8*x^2+10*y^2+5/2*t ≥ x^2+y^2 := by
  have ha : (7*x^2+9*y^2)^2 ≥ (5/2*t)^2 := by
    nlinarith [sq_nonneg (7*x^2-9*y^2), mul_nonneg (sq_nonneg x) (sq_nonneg y)]
  by_contra! h
  nlinarith [sq_nonneg x, sq_nonneg y, mul_pos (show 0 < -(5/2*t)-(7*x^2+9*y^2) by linarith)
    (show 0 < -(5/2*t)+(7*x^2+9*y^2) by nlinarith [sq_nonneg x,sq_nonneg y])]
#print axioms excess
#print axioms adjacent
#print axioms penalty
end Bias
