import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic
namespace RoundEdge
open Finset
variable {ι : Type*} [Fintype ι]
/-- the act new = g (neighbour sum) - old, k directions, g k ≤ 1: no wave is faster than g √k -/
theorem no_wave_faster_g (a : ι → ℝ) (w g k : ℝ) (kd : k = (Fintype.card ι : ℝ)) (g0 : 0 ≤ g) (gk : g * k ≤ 1) (rule : Real.cos w = g * ∑ l, Real.cos (a l)) (s : Real.sin w ≠ 0) :
    ∑ l, (g * Real.sin (a l) / Real.sin w) ^ 2 ≤ g ^ 2 * k := by
  have k0 : 0 ≤ k := by rw [kd]; exact Nat.cast_nonneg _
  have ch : (∑ l, Real.cos (a l)) ^ 2 ≤ k * ∑ l, Real.cos (a l) ^ 2 := by rw [kd]; simpa using sq_sum_le_card_mul_sum_sq (s := (univ : Finset ι)) (f := fun l => Real.cos (a l))
  have e : ∑ l, Real.sin (a l) ^ 2 = k - ∑ l, Real.cos (a l) ^ 2 := by
    rw [eq_sub_iff_add_eq, ← sum_add_distrib, kd]; simp [Real.sin_sq_add_cos_sq]
  have q0 : 0 ≤ ∑ l, Real.cos (a l) ^ 2 := sum_nonneg fun _ _ => sq_nonneg _
  have s2 : 0 < Real.sin w ^ 2 := by positivity
  have sw : Real.sin w ^ 2 = 1 - (g * ∑ l, Real.cos (a l)) ^ 2 := by rw [Real.sin_sq w, rule]
  simp_rw [div_pow, mul_pow]; rw [← sum_div, ← mul_sum, div_le_iff₀ s2, e, sw]
  generalize ∑ l, Real.cos (a l) = C at ch
  generalize ∑ l, Real.cos (a l) ^ 2 = Q at ch q0
  have h1 : (g * k) ^ 2 * Q ≤ Q := by have : (g * k) ^ 2 ≤ 1 := pow_le_one₀ (mul_nonneg g0 k0) gk; nlinarith
  have h2 : k * (g * C) ^ 2 ≤ Q := by nlinarith [mul_le_mul_of_nonneg_left ch (mul_nonneg k0 (sq_nonneg g))]
  nlinarith [mul_le_mul_of_nonneg_left h2 (sq_nonneg g)]
end RoundEdge
#print axioms RoundEdge.no_wave_faster_g
