import Mathlib
/-- **Round is forced for second powers.** A reading of second power, sum of a i j x_i x_j, that no flip of a direction and no swap of two directions changes, is c times the sum of the squares. -/
theorem round_forced {k : Type*} [Fintype k] [DecidableEq k] (a : Matrix k k ℝ) (flip : ∀ l i j, (if i = l then (-1 : ℝ) else 1) * (if j = l then -1 else 1) * a i j = a i j)
    (swap : ∀ l m i j, a (Equiv.swap l m i) (Equiv.swap l m j) = a i j) : ∃ c : ℝ, ∀ x : k → ℝ, ∑ i, ∑ j, a i j * x i * x j = c * ∑ i, x i ^ 2 := by
  have off : ∀ i j, i ≠ j → a i j = 0 := by
    intro i j h; have := flip i i j; rw [if_pos rfl, if_neg h.symm] at this; linarith
  rcases isEmpty_or_nonempty k with e | ⟨⟨o⟩⟩
  · exact ⟨0, fun x => by simp⟩
  · refine ⟨a o o, fun x => ?_⟩
    rw [Finset.mul_sum]; refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.sum_eq_single i (fun j _ h => by rw [off i j h.symm]; ring) (fun h => absurd (Finset.mem_univ i) h)]
    have := swap o i o o; rw [Equiv.swap_apply_left] at this; rw [this]; ring
#print axioms round_forced
