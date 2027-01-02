import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic
/-! # When light things get heavy by themselves. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 658)
Waves w with numbers E w. Give all things a small mass m. What they then have of the mark of a mass, the one hand turned into the other, is the mean of m / (E² + m²) over all waves.
1. `no_mass`  without a mass there is none of it, and with the other sign of the mass it is the other sign. So nothing in the law asks for it.
2. `stays`    let at least the share r m of all waves have E at most m: waves that hardly turn, as many in measure as m. Then the mark is at least r / 2. So it stays as m goes to nothing.
3. `goes`     if no wave has E below some g, it is at most m / g², and goes to nothing with m. -/
open Finset
namespace GetsHeavy
variable {W : Type*} [Fintype W]
noncomputable def mark (E : W → ℝ) (m : ℝ) : ℝ := (∑ w, m / (E w ^ 2 + m ^ 2)) / Fintype.card W
theorem no_mass (E : W → ℝ) (m : ℝ) : mark E 0 = 0 ∧ mark E (-m) = -mark E m := by
  unfold mark
  constructor
  · simp
  · rw [← neg_div, ← sum_neg_distrib]
    congr 1
    exact sum_congr rfl fun w _ => by rw [neg_sq, neg_div]
theorem stays [Nonempty W] (E : W → ℝ) {m r : ℝ} (hm : 0 < m) (many : r * m * Fintype.card W ≤ ((univ.filter fun w => |E w| ≤ m).card : ℝ)) : r / 2 ≤ mark E m := by
  have n : (0 : ℝ) < Fintype.card W := by exact_mod_cast Fintype.card_pos
  unfold mark
  rw [le_div_iff₀ n]
  have each : ∀ w, 0 ≤ m / (E w ^ 2 + m ^ 2) := fun w => by positivity
  have low : ∀ w ∈ univ.filter (fun w => |E w| ≤ m), 1 / (2 * m) ≤ m / (E w ^ 2 + m ^ 2) := fun w hw => by
    have h : E w ^ 2 ≤ m ^ 2 := sq_le_sq' (by linarith [(abs_le.1 (mem_filter.1 hw).2).1]) (abs_le.1 (mem_filter.1 hw).2).2
    rw [div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  calc r / 2 * Fintype.card W = (r * m * Fintype.card W) * (1 / (2 * m)) := by field_simp; ring
    _ ≤ ((univ.filter fun w => |E w| ≤ m).card : ℝ) * (1 / (2 * m)) := mul_le_mul_of_nonneg_right many (by positivity)
    _ = ∑ w ∈ univ.filter (fun w => |E w| ≤ m), 1 / (2 * m) := by rw [sum_const, nsmul_eq_mul]
    _ ≤ ∑ w ∈ univ.filter (fun w => |E w| ≤ m), m / (E w ^ 2 + m ^ 2) := sum_le_sum low
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg (filter_subset _ _) fun w _ _ => each w
theorem goes [Nonempty W] (E : W → ℝ) {m g : ℝ} (hm : 0 ≤ m) (hg : 0 < g) (none : ∀ w, g ≤ |E w|) : mark E m ≤ m / g ^ 2 := by
  have n : (0 : ℝ) < Fintype.card W := by exact_mod_cast Fintype.card_pos
  unfold mark
  rw [div_le_iff₀ n]
  calc ∑ w, m / (E w ^ 2 + m ^ 2) ≤ ∑ _w : W, m / g ^ 2 := sum_le_sum fun w _ => by
        have h : g ^ 2 ≤ E w ^ 2 := by rw [← sq_abs (E w)]; exact pow_le_pow_left₀ hg.le (none w) 2
        exact div_le_div_of_nonneg_left hm (by positivity) (by nlinarith [sq_nonneg m])
    _ = m / g ^ 2 * Fintype.card W := by rw [sum_const, nsmul_eq_mul, mul_comm]; rfl
end GetsHeavy
#print axioms GetsHeavy.no_mass
#print axioms GetsHeavy.stays
#print axioms GetsHeavy.goes
