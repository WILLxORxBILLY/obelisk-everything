import Mathlib.Analysis.PSeries
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Tactic
/-! # What it costs to be alone. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 642)
Links e go from a e to b e and carry l e. What goes out of a place less what comes in is the charge there.
1. `outflow`   what goes out of a set S of places in all is the charge in S.
2. `one_shell` if n links lead out of S and a charge q is in it, these links alone have at least q² / n in the sum of squares.
3. `shells`    boxes one in the other, each with q in it, and links that lead out of one box only: the costs add, q² times the sum of 1 / n r.
4. `no_end`    in a flat net 4 (2 r + 1) links lead out of the box with r places to each side. The sum of 1 / (4 (2 r + 1)) has no end. So a charge alone costs without end, in any light whatever. -/
open Finset
namespace AloneCosts
variable {P L : Type*} [Fintype L] [DecidableEq P]
theorem outflow (a b : L → P) (l : L → ℝ) (S : Finset P) : ∑ p ∈ S, ∑ e, l e * ((if a e = p then 1 else 0) - if b e = p then 1 else 0) = ∑ e, l e * ((if a e ∈ S then 1 else 0) - if b e ∈ S then 1 else 0) := by
  rw [sum_comm]
  refine sum_congr rfl fun e _ => ?_
  rw [← mul_sum, sum_sub_distrib, sum_ite_eq, sum_ite_eq]
omit [Fintype L] in
theorem one_shell (C : Finset L) (l s : L → ℝ) (sign : ∀ e ∈ C, s e ^ 2 = 1) {q : ℝ} (flux : ∑ e ∈ C, l e * s e = q) : q ^ 2 ≤ C.card * ∑ e ∈ C, l e ^ 2 := by
  calc q ^ 2 = (∑ e ∈ C, l e * s e) ^ 2 := by rw [flux]
    _ ≤ C.card * ∑ e ∈ C, (l e * s e) ^ 2 := sq_sum_le_card_mul_sum_sq
    _ = C.card * ∑ e ∈ C, l e ^ 2 := by
      congr 1; exact sum_congr rfl fun e he => by rw [mul_pow, sign e he, mul_one]
theorem shells [DecidableEq L] (R : ℕ) (C : ℕ → Finset L) (apart : ∀ i j, i ≠ j → Disjoint (C i) (C j)) (n : ℕ → ℕ) (pos : ∀ r, 0 < n r) (size : ∀ r, (C r).card ≤ n r) (l s : L → ℝ) (sign : ∀ r, ∀ e ∈ C r, s e ^ 2 = 1) {q : ℝ} (flux : ∀ r < R, ∑ e ∈ C r, l e * s e = q) :
    q ^ 2 * ∑ r ∈ range R, 1 / (n r : ℝ) ≤ ∑ e, l e ^ 2 := by
  calc q ^ 2 * ∑ r ∈ range R, 1 / (n r : ℝ) = ∑ r ∈ range R, q ^ 2 / (n r : ℝ) := by rw [mul_sum]; exact sum_congr rfl fun _ _ => by ring
    _ ≤ ∑ r ∈ range R, ∑ e ∈ C r, l e ^ 2 := sum_le_sum fun r hr => by
        have p : (0 : ℝ) < n r := by exact_mod_cast pos r
        rw [div_le_iff₀ p]
        have h := one_shell (C r) l s (sign r) (flux r (mem_range.1 hr))
        have c : ((C r).card : ℝ) ≤ n r := by exact_mod_cast size r
        have z : 0 ≤ ∑ e ∈ C r, l e ^ 2 := sum_nonneg fun _ _ => sq_nonneg _
        nlinarith
    _ = ∑ e ∈ (range R).biUnion C, l e ^ 2 := (sum_biUnion fun i _ j _ h => apart i j h).symm
    _ ≤ _ := sum_le_sum_of_subset_of_nonneg (subset_univ _) fun _ _ _ => sq_nonneg _
theorem no_end (B : ℝ) : ∃ R : ℕ, B < ∑ r ∈ range R, 1 / ((4 * (2 * r + 1) : ℕ) : ℝ) := by
  have t := Real.tendsto_sum_range_one_div_nat_succ_atTop
  obtain ⟨R, h⟩ := (t.eventually (Filter.eventually_gt_atTop (8 * B))).exists
  refine ⟨R, ?_⟩
  have : ∑ r ∈ range R, 1 / ((r : ℝ) + 1) ≤ 8 * ∑ r ∈ range R, 1 / ((4 * (2 * r + 1) : ℕ) : ℝ) := by
    rw [mul_sum]
    refine sum_le_sum fun r _ => ?_
    push_cast
    have : (0 : ℝ) ≤ r := Nat.cast_nonneg r
    rw [mul_one_div, div_le_div_iff₀ (by positivity) (by positivity)]
    nlinarith
  linarith
end AloneCosts
#print axioms AloneCosts.outflow
#print axioms AloneCosts.one_shell
#print axioms AloneCosts.shells
#print axioms AloneCosts.no_end
