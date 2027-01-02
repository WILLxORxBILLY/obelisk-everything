import Mathlib
/-! Attack on step 202, written by the framework session.
A clock that adds what each one-sided step shows, r (i, j), cannot give 186's
2 sqrt (I J) between part and whole, whatever r is: no premise on r at all. -/
namespace Attack202

/-- On lines of two steps (all left, then all right), an adding clock is
r I 0 + r 0 J; such a sum always meets the square rule. -/
theorem square_rule (r : ℕ → ℕ → ℝ) (I I' J J' : ℕ) :
    (r I 0 + r 0 J) + (r I' 0 + r 0 J') = (r I 0 + r 0 J') + (r I' 0 + r 0 J) := by ring

/-- 186's time breaks the square rule at I, I' = 1, 4 and J, J' = 1, 4. -/
theorem no_adding_clock :
    ¬ ∃ r : ℕ → ℕ → ℝ, ∀ I J : ℕ, 1 ≤ I → 1 ≤ J →
        r I 0 + r 0 J = 2 * Real.sqrt ((I : ℝ) * J) := by
  rintro ⟨r, h⟩
  have h11 := h 1 1 le_rfl le_rfl
  have h44 := h 4 4 (by norm_num) (by norm_num)
  have h41 := h 4 1 (by norm_num) le_rfl
  have h14 := h 1 4 le_rfl (by norm_num)
  have s1 : Real.sqrt ((1:ℕ) * (1:ℕ) : ℝ) = 1 := by norm_num
  have s4 : Real.sqrt ((4:ℕ) * (1:ℕ) : ℝ) = 2 := by
    rw [show ((4:ℕ) * (1:ℕ) : ℝ) = 2 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
  have s4' : Real.sqrt ((1:ℕ) * (4:ℕ) : ℝ) = 2 := by
    rw [show ((1:ℕ) * (4:ℕ) : ℝ) = 2 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
  have s16 : Real.sqrt ((4:ℕ) * (4:ℕ) : ℝ) = 4 := by
    rw [show ((4:ℕ) * (4:ℕ) : ℝ) = 4 ^ 2 by norm_num]; exact Real.sqrt_sq (by norm_num)
  rw [s1] at h11; rw [s16] at h44; rw [s4] at h41; rw [s4'] at h14
  linarith

/-- The count of unit steps from part to whole is I + J at most, and 186's time
is never more: 2 sqrt (I J) ≤ I + J. -/
theorem count_bounds_time (I J : ℝ) (hI : 0 ≤ I) (hJ : 0 ≤ J) :
    2 * Real.sqrt (I * J) ≤ I + J := by
  have := Real.sqrt_nonneg (I * J)
  have hs : Real.sqrt (I * J) ^ 2 = I * J := Real.sq_sqrt (mul_nonneg hI hJ)
  nlinarith [sq_nonneg (I - J), sq_nonneg (Real.sqrt (I*J) - (I+J)/2)]

end Attack202
#print axioms Attack202.no_adding_clock
#print axioms Attack202.count_bounds_time
