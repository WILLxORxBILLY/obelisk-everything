import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic
/-! # The act of run 43 for long waves, on any net whose ways are alike all round. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 246)
The act: new = 2 x (the mean of the neighbours) - (the value before). A wave that turns by a i for the link i swings by w for each beat, with cos w = the mean of the cos (a i) (step 218).
Let there be N ways, and let the squares of the a i add up to N q² / n: that is so for ways of length 1 that are alike all round in the second power, in n directions, for a wave that turns by q for each link's length (step 234, `speed_is_forced`).
`long_waves`: then cos w is 1 - q²/(2 n), but for q⁴/16 at most. So for long waves w = q / root n: one speed, 1 / root n, in every direction, on every such net. The crowd of steps 230 and 234 has the same speed. -/
open Finset
namespace LongWaves
theorem cos_near {x : ℝ} (h : |x| ≤ 1) : 0 ≤ Real.cos x - (1 - x ^ 2 / 2) ∧ Real.cos x - (1 - x ^ 2 / 2) ≤ x ^ 4 / 16 := by
  constructor
  · linarith [Real.one_sub_sq_div_two_le_cos (x := x)]
  · rw [← Real.cos_abs, show x ^ 2 = |x| ^ 2 by rw [sq_abs], show x ^ 4 = |x| ^ 4 by rw [show 4 = 2 * 2 from rfl, pow_mul, pow_mul, sq_abs]]
    generalize |x| = y at h ⊢
    rcases le_or_lt y 0 with z | z
    · rcases eq_or_lt_of_le z with e | e
      · subst e; simp
      · have b := Real.cos_le_one y
        by_cases k : y ≤ -1
        · nlinarith [sq_nonneg (y ^ 2 - 4), b, sq_nonneg y]
        · push_neg at k
          have p : 0 < -y / 2 := by linarith
          have s := Real.sin_gt_sub_cube p (by linarith)
          have c : Real.cos y = 1 - 2 * Real.sin (-y / 2) ^ 2 := by
            rw [← Real.cos_neg, show -y = 2 * (-y / 2) by ring, Real.cos_two_mul, Real.cos_sq']; ring_nf
          have q : (0:ℝ) ≤ -y / 2 - (-y / 2) ^ 3 / 4 := by nlinarith [sq_nonneg (y / 2)]
          have m := mul_self_le_mul_self q s.le
          rw [c]; nlinarith [m, sq_nonneg y, sq_nonneg (y ^ 2), sq_nonneg (y ^ 3)]
    · have p : 0 < y / 2 := by linarith
      have s := Real.sin_gt_sub_cube p (by linarith)
      have c : Real.cos y = 1 - 2 * Real.sin (y / 2) ^ 2 := by
        rw [show y = 2 * (y / 2) by ring, Real.cos_two_mul, Real.cos_sq']; ring_nf
      have q : (0:ℝ) ≤ y / 2 - (y / 2) ^ 3 / 4 := by nlinarith [sq_nonneg (y / 2)]
      have m := mul_self_le_mul_self q s.le
      rw [c]; nlinarith [m, sq_nonneg y, sq_nonneg (y ^ 2), sq_nonneg (y ^ 3)]
theorem long_waves {N : ℕ} (N0 : 0 < N) (n q : ℝ) (n0 : n ≠ 0) (a : Fin N → ℝ) (w : ℝ) (rule : Real.cos w = (∑ i, Real.cos (a i)) / N) (alike : ∑ i, a i ^ 2 = N * q ^ 2 / n) (short : ∀ i, |a i| ≤ q) (long : q ≤ 1) :
    0 ≤ Real.cos w - (1 - q ^ 2 / (2 * n)) ∧ Real.cos w - (1 - q ^ 2 / (2 * n)) ≤ q ^ 4 / 16 := by
  have N1 : (0 : ℝ) < N := by exact_mod_cast N0
  have e : Real.cos w - (1 - q ^ 2 / (2 * n)) = (∑ i, (Real.cos (a i) - (1 - a i ^ 2 / 2))) / N := by
    have h : ∑ i, (Real.cos (a i) - (1 - a i ^ 2 / 2)) = ∑ i, Real.cos (a i) - (N - (N * q ^ 2 / n) / 2) := by
      rw [sum_sub_distrib, sum_sub_distrib, ← sum_div, alike]; simp
    rw [h, rule]; field_simp; ring
  rw [e]
  have b := fun i => cos_near ((short i).trans long)
  constructor
  · exact div_nonneg (sum_nonneg fun i _ => (b i).1) N1.le
  · rw [div_le_iff₀ N1]
    calc ∑ i, (Real.cos (a i) - (1 - a i ^ 2 / 2)) ≤ ∑ _i : Fin N, q ^ 4 / 16 := sum_le_sum fun i _ => (b i).2.trans (by
          have : a i ^ 4 ≤ q ^ 4 := by rw [show a i ^ 4 = |a i| ^ 4 by rw [show 4 = 2 * 2 from rfl, pow_mul, pow_mul, sq_abs]]; exact pow_le_pow_left₀ (abs_nonneg _) (short i) 4
          linarith)
      _ = q ^ 4 / 16 * N := by simp [mul_comm]
end LongWaves
#print axioms LongWaves.cos_near
#print axioms LongWaves.long_waves
