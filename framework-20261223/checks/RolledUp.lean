import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic
/-! # An open direction has fewer ways than a rolled-up one. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 634)
Steps in different directions are other, so squares add: each wave has 1 + E² = c + e, with e what one direction gives and c all the rest. The logarithm of the ways is half the sum of log (c + e) over all waves. An open direction has two links at a place, forth and back, and e goes from 0 to 4 with the wave, 2 on the mean. Rolled up, the two links go to two partners, and e is 2 for each wave.
1. `rolled_up`  for any waves, with any e and any c for each: the mean of log (c + e) is at most log (c + mean of e), wave by wave in c. So to roll up never costs ways.
2. `strictly`   and if e is not the same for all waves, it gains. So each open direction more has fewer ways, whatever the others are.
3. `heavy`      a rolled-up direction with a link that counts g adds g² to E²: it is a mass. -/
open Finset
namespace RolledUp
variable {W : Type*}
theorem rolled_up (s : Finset W) (e : W → ℝ) {c m : ℝ} (pos : 0 < c + m) (each : ∀ w ∈ s, 0 < c + e w) (mean : ∑ w ∈ s, e w = s.card * m) : ∑ w ∈ s, Real.log (c + e w) ≤ s.card * Real.log (c + m) := by
  have h : ∑ w ∈ s, (Real.log (c + e w) - Real.log (c + m)) ≤ ∑ w ∈ s, ((c + e w) / (c + m) - 1) := sum_le_sum fun w hw => by
    rw [← Real.log_div (each w hw).ne' pos.ne']
    exact Real.log_le_sub_one_of_pos (div_pos (each w hw) pos)
  have z : ∑ w ∈ s, ((c + e w) / (c + m) - 1) = 0 := by
    rw [sum_sub_distrib, ← sum_div, sum_add_distrib, mean]
    simp only [sum_const, nsmul_eq_mul, mul_one]
    field_simp; ring
  rw [z, sum_sub_distrib, sum_const, nsmul_eq_mul] at h
  linarith
theorem strictly (s : Finset W) (e : W → ℝ) {c m : ℝ} (pos : 0 < c + m) (each : ∀ w ∈ s, 0 < c + e w) (mean : ∑ w ∈ s, e w = s.card * m) {v : W} (hv : v ∈ s) (differs : e v ≠ m) : ∑ w ∈ s, Real.log (c + e w) < s.card * Real.log (c + m) := by
  have h : ∑ w ∈ s, (Real.log (c + e w) - Real.log (c + m)) < ∑ w ∈ s, ((c + e w) / (c + m) - 1) := by
    refine sum_lt_sum (fun w hw => ?_) ⟨v, hv, ?_⟩
    · rw [← Real.log_div (each w hw).ne' pos.ne']
      exact Real.log_le_sub_one_of_pos (div_pos (each w hw) pos)
    · rw [← Real.log_div (each v hv).ne' pos.ne']
      refine Real.log_lt_sub_one_of_pos (div_pos (each v hv) pos) fun one => differs ?_
      have := (div_eq_one_iff_eq pos.ne').1 one
      linarith
  have z : ∑ w ∈ s, ((c + e w) / (c + m) - 1) = 0 := by
    rw [sum_sub_distrib, ← sum_div, sum_add_distrib, mean]
    simp only [sum_const, nsmul_eq_mul, mul_one]
    field_simp; ring
  rw [z, sum_sub_distrib, sum_const, nsmul_eq_mul] at h
  linarith
/-- A is a table for the open directions and J a partner, other to A, with J J = -1 and a count g -/
theorem heavy {R : Type*} [Ring R] (A J : R) (g : ℤ) (other : A * J = -(J * A)) (pair : J * J = -1) : (A + g • J) * (A + g • J) = A * A - g ^ 2 • (1 : R) := by
  have h : (A + g • J) * (A + g • J) = A * A + g • (A * J + J * A) + (g * g) • (J * J) := by
    simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, smul_smul, smul_add]; abel
  rw [h, other, neg_add_cancel, smul_zero, add_zero, pair, smul_neg, ← sq g, sub_eq_add_neg]
end RolledUp
#print axioms RolledUp.rolled_up
#print axioms RolledUp.strictly
#print axioms RolledUp.heavy
