import Mathlib
namespace Bias
theorem multiplier (u v : ℝ) (a : |u| ≤ 1/2) (b : |v| ≤ 1/2) :
    |u*v| ≤ 1/4 := by
  rw [abs_mul]
  nlinarith [mul_le_mul a b (abs_nonneg _) (by norm_num)]
theorem mix (f d r : ℝ) (h1 : 0 ≤ f - d/4) (h2 : 0 ≤ f+d/4)
    (h : |r| ≤ 1/4) : 0 ≤ f+r*d := by
  rcases le_total 0 d with p|p
  · nlinarith [mul_le_mul_of_nonneg_right (abs_le.mp h).1 p]
  · nlinarith [mul_le_mul_of_nonpos_right (abs_le.mp h).2 p]
theorem debit (f d r : ℝ) (h1 : 0 ≤ f - d/4) (h2 : 0 ≤ f+d/4) :
    0 ≤ f+r*d+max 0 (|r|-1/4)*|d| := by
  have h : |d|/4 ≤ f := by
    rcases le_total 0 d with p|p
    · rw [abs_of_nonneg p]; linarith
    · rw [abs_of_nonpos p]; linarith
  have g := neg_abs_le (r*d)
  rw [abs_mul] at g
  nlinarith [mul_le_mul_of_nonneg_right (le_max_right 0 (|r|-1/4)) (abs_nonneg d)]
theorem odd (z : ℝ) :
    (2 - 9/5*(1-z^2))*z = 34/35*z + 36/35*((7*z^3-3*z)/4) := by ring
#print axioms multiplier
#print axioms mix
#print axioms debit
#print axioms odd
end Bias
