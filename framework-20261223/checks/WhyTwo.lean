import Mathlib.Data.Matrix.Kronecker
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # Why there are two alike. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 538)
The net of step 490 comes again after two points in each direction: eight points in three directions. WhyTwoScan.py finds new names for them in which each of its steps is B ⊗ 1: a step B of the place of four points, done alike on two things.
1. `passes`       what only mixes up which is which, 1 ⊗ N, passes every such step.
2. `names_turn`   T is a turn of the net, cells and all, and S the turn of a thing that does the same to the steps (`TwoKinds.quarter_turn`). Then T is S and a change V that passes all steps: a change of which is which.
3. `both_signs`   if four turns T are 1 and four turns S are -1, four times V is -1. So the minus of the thing and the minus of the names go out against each other. -/
open Matrix
open scoped Kronecker
namespace WhyTwo
theorem passes {m n : Type*} [Fintype m] [Fintype n] [DecidableEq m] [DecidableEq n] (B : Matrix m m ℝ) (N : Matrix n n ℝ) : (B ⊗ₖ (1 : Matrix n n ℝ)) * ((1 : Matrix m m ℝ) ⊗ₖ N) = ((1 : Matrix m m ℝ) ⊗ₖ N) * (B ⊗ₖ (1 : Matrix n n ℝ)) := by
  rw [← mul_kronecker_mul, ← mul_kronecker_mul, mul_one, one_mul, one_mul, mul_one]
variable {R : Type*} [Ring R]
/-- `after b` is the step that b becomes by the turn -/
theorem names_turn (S S' T : R) (s : S * S' = 1) (s' : S' * S = 1) (b after : R) (hS : S * b = after * S) (hT : T * b = after * T) : (S' * T) * b = b * (S' * T) := by
  have h : S' * after = b * S' := by
    calc S' * after = S' * after * (S * S') := by rw [s, mul_one]
      _ = S' * (after * S) * S' := by noncomm_ring
      _ = S' * (S * b) * S' := by rw [hS]
      _ = (S' * S) * b * S' := by noncomm_ring
      _ = b * S' := by rw [s', one_mul]
  calc (S' * T) * b = S' * (T * b) := by rw [mul_assoc]
    _ = (S' * after) * T := by rw [hT, mul_assoc]
    _ = b * (S' * T) := by rw [h, mul_assoc]
theorem both_signs (S V T : R) (split : T = S * V) (c : S * V = V * S) (t : T ^ 4 = 1) (s : S ^ 4 = -1) : V ^ 4 = -1 := by
  have h : (S * V) ^ 4 = S ^ 4 * V ^ 4 := (show Commute S V from c).mul_pow 4
  rw [split, h, s, neg_one_mul] at t
  rw [← neg_neg (V ^ 4), t]
end WhyTwo
#print axioms WhyTwo.passes
#print axioms WhyTwo.names_turn
#print axioms WhyTwo.both_signs
