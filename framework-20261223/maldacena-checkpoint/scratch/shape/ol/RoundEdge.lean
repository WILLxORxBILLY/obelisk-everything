import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic
/-! For a net of straight steps in finitely many directions, and the rule "twice the mean of the neighbours less the old value". A wave with a l per link in direction l keeps its shape in time with w per tick, where
cos w = mean of the cos (a l). A packet of such waves travels at v l = sin (a l) / (k sin w), k the number of directions. -/
namespace RoundEdge
open Finset
variable {ι : Type*} [Fintype ι] [Nonempty ι]
/-- **No wave is faster than 1/√k, whatever its length or direction.** -/
theorem no_wave_faster (a : ι → ℝ) (w : ℝ) (rule : Real.cos w = (∑ l, Real.cos (a l)) / Fintype.card ι) (s : Real.sin w ≠ 0) :
    ∑ l, (Real.sin (a l) / (Fintype.card ι * Real.sin w)) ^ 2 ≤ 1 / Fintype.card ι := by
  have k0 : (0 : ℝ) < Fintype.card ι := Nat.cast_pos.2 Fintype.card_pos
  have ch : (∑ l, Real.cos (a l)) ^ 2 ≤ Fintype.card ι * ∑ l, Real.cos (a l) ^ 2 := by simpa using sq_sum_le_card_mul_sum_sq (s := (univ : Finset ι)) (f := fun l => Real.cos (a l))
  have e : ∑ l, Real.sin (a l) ^ 2 = Fintype.card ι - ∑ l, Real.cos (a l) ^ 2 := by
    rw [eq_sub_iff_add_eq, ← sum_add_distrib]; simp [Real.sin_sq_add_cos_sq]
  have r : (∑ l, Real.cos (a l)) = Fintype.card ι * Real.cos w := by rw [rule]; field_simp
  have s2 : 0 < Real.sin w ^ 2 := by positivity
  have sw : Real.sin w ^ 2 = 1 - Real.cos w ^ 2 := Real.sin_sq w
  simp_rw [div_pow]; rw [← sum_div, div_le_div_iff₀ (by positivity) k0, e, mul_pow, sw]
  rw [r] at ch
  nlinarith [mul_le_mul_of_nonneg_left ch k0.le]
end RoundEdge
#print axioms RoundEdge.no_wave_faster
