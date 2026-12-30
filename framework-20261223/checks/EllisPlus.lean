import Mathlib
/-! Why a count of lines gives depth the sign of a direction, and not of a time. For step 160 of the Pusey session. Agent-written, Dec 30, 2026. e = the part a wave loses in each step of a line. -/
open Finset
namespace Plus
/-- the law of step 160 in one mode: the second difference is taken at the end L n of the three, not in the middle -/
theorem at_the_end (e L : ℝ) : (1 - e) ^ 2 * L - 2 * ((1 - e) * L) + L = e ^ 2 * L := by ring
/-- in the middle it is another number: e² / (1 - e). So to turn the line round changes the law, but for small e -/
theorem in_the_middle (e L : ℝ) (h : 1 - e ≠ 0) : (1 - e) * L - 2 * L + L / (1 - e) = e ^ 2 / (1 - e) * L := by field_simp; ring
/-- A count is never below nothing. So in each step a wave keeps at most the part that the even pattern keeps, -/
theorem at_most {D : Type*} (s : Finset D) (P x : D → ℝ) (pos : ∀ d ∈ s, 0 ≤ P d) : |∑ d ∈ s, P d * Real.cos (x d)| ≤ ∑ d ∈ s, P d := by
  refine (abs_sum_le_sum_abs _ _).trans (sum_le_sum fun d hd => ?_)
  rw [abs_mul, abs_of_nonneg (pos d hd)]; exact mul_le_of_le_one_right (pos d hd) (Real.abs_cos_le_one _)
/-- and strictly less, as soon as one step d that is counted has cos not 1 or -1. A wave in time would keep all. -/
theorem less {D : Type*} (s : Finset D) (P x : D → ℝ) (pos : ∀ d ∈ s, 0 ≤ P d) (d : D) (hd : d ∈ s) (c : 0 < P d) (n : |Real.cos (x d)| < 1) : |∑ d ∈ s, P d * Real.cos (x d)| < ∑ d ∈ s, P d := by
  refine (abs_sum_le_sum_abs _ _).trans_lt (sum_lt_sum (fun d hd => ?_) ⟨d, hd, ?_⟩)
  · rw [abs_mul, abs_of_nonneg (pos d hd)]; exact mul_le_of_le_one_right (pos d hd) (Real.abs_cos_le_one _)
  · rw [abs_mul, abs_of_pos c]; exact mul_lt_of_lt_one_right c n
end Plus
#print axioms Plus.in_the_middle
#print axioms Plus.less
