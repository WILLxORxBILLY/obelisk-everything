import Obelisk
import Mathlib.Tactic
#print axioms Obelisk.recovery_iff_constant_on_fibres
/-- A normalized finite list has a coefficient at least the reciprocal of its size. -/
theorem mass_bound {n : ℕ} (p : Fin n → ℝ) (h : ∑ i, p i = 1) :
    ∃ i, (n : ℝ) * p i ≥ 1 := by
  by_contra a
  push Not at a
  have t : (∑ i, (n : ℝ) * p i) < ∑ _i : Fin n, (1 : ℝ) :=
    Finset.sum_lt_sum_of_nonempty (by
      have : n ≠ 0 := by
        intro e
        subst n
        simp at h
      exact ⟨⟨0, Nat.pos_of_ne_zero this⟩, Finset.mem_univ _⟩) (by simpa using a)
  simp [← Finset.mul_sum, h] at t
#print axioms mass_bound
