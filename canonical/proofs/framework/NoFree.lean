import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # Where the strength has no end, no charge gets free. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 586)
Links e go from a e to b e and carry whole numbers l e. What goes out of a place less what comes in is the charge q there. far is a count of places away from the first charge, and each link changes it by at most one.
1. `through`   take all places in S. What is in them in all goes out over links that leave S. So if it is not 0, some link that crosses the edge of S carries something.
2. `each_link` a charge 1 at far 0 and a charge -1 at far d, and nothing else: then at least d links carry something.
3. `string`    each link costs g l² / 2: the two cost at least g d / 2. So where squares give nothing back, the cost grows by the same for each link more, and the two do not come free. -/
open Finset
namespace NoFree
variable {P L : Type*} [Fintype P] [Fintype L] [DecidableEq P]
def ends (a b : L → P) (l : L → ℤ) (p : P) : ℤ := ∑ e, l e * ((if a e = p then 1 else 0) - if b e = p then 1 else 0)
omit [Fintype P] in
theorem through (a b : L → P) (l : L → ℤ) (S : Finset P) (some : ∑ p ∈ S, ends a b l p ≠ 0) : ∃ e, l e ≠ 0 ∧ ¬ (a e ∈ S ↔ b e ∈ S) := by
  by_contra h; push_neg at h
  apply some
  unfold ends
  rw [sum_comm]
  refine sum_eq_zero fun e _ => ?_
  rw [← mul_sum, sum_sub_distrib, sum_ite_eq, sum_ite_eq]
  by_cases z : l e = 0
  · rw [z, zero_mul]
  · have := h e z
    by_cases s : a e ∈ S
    · rw [if_pos s, if_pos (this.1 s)]; ring
    · rw [if_neg s, if_neg fun t => s (this.2 t)]; ring
theorem each_link (a b : L → P) (l : L → ℤ) (far : P → ℕ) (near : ∀ e, far (a e) ≤ far (b e) + 1 ∧ far (b e) ≤ far (a e) + 1) (x y : P) (d : ℕ) (hx : far x = 0) (hy : far y = d)
    (two : ∀ p, ends a b l p = (if p = x then 1 else 0) - if p = y then 1 else 0) : d ≤ (univ.filter fun e => l e ≠ 0).card := by
  classical
  have cross : ∀ k : Fin d, ∃ e, l e ≠ 0 ∧ min (far (a e)) (far (b e)) = k := fun k => by
    obtain ⟨e, n, c⟩ := through a b l (univ.filter fun p => far p ≤ k) (by
      rw [sum_congr rfl fun p _ => two p, sum_sub_distrib, sum_ite_eq', sum_ite_eq', if_pos (by simp [hx]), if_neg (by simp [hy, k.2])]; norm_num)
    refine ⟨e, n, ?_⟩
    have := near e
    simp only [mem_filter, mem_univ, true_and] at c
    by_cases s : far (a e) ≤ k
    · have t : ¬ far (b e) ≤ k := fun t => c ⟨fun _ => t, fun _ => s⟩
      rw [min_def]; split <;> omega
    · have t : far (b e) ≤ k := by by_contra t; exact c ⟨fun u => absurd u s, fun u => absurd u t⟩
      rw [min_def]; split <;> omega
  choose f hf using cross
  have inj : Function.Injective f := fun i j h => by
    have u := (hf i).2
    rw [h] at u
    exact Fin.ext (u.symm.trans (hf j).2)
  calc d = (univ : Finset (Fin d)).card := by simp
    _ = (univ.image f).card := (card_image_of_injective _ inj).symm
    _ ≤ _ := card_le_card fun e he => by
      obtain ⟨k, _, rfl⟩ := mem_image.1 he
      exact mem_filter.2 ⟨mem_univ _, (hf k).1⟩
theorem string (a b : L → P) (l : L → ℤ) (far : P → ℕ) (near : ∀ e, far (a e) ≤ far (b e) + 1 ∧ far (b e) ≤ far (a e) + 1) (x y : P) (d : ℕ) (hx : far x = 0) (hy : far y = d)
    (two : ∀ p, ends a b l p = (if p = x then 1 else 0) - if p = y then 1 else 0) (g : ℝ) (hg : 0 ≤ g) : g * d / 2 ≤ ∑ e, g * (l e : ℝ) ^ 2 / 2 := by
  have h : (d : ℝ) ≤ ∑ e, (l e : ℝ) ^ 2 := by
    calc (d : ℝ) ≤ ((univ.filter fun e => l e ≠ 0).card : ℝ) := by exact_mod_cast each_link a b l far near x y d hx hy two
      _ = ∑ e ∈ univ.filter (fun e => l e ≠ 0), (1 : ℝ) := by simp
      _ ≤ ∑ e ∈ univ.filter (fun e => l e ≠ 0), (l e : ℝ) ^ 2 := sum_le_sum fun e he => by
          have n := (mem_filter.1 he).2
          have q : 0 < (l e) ^ 2 := by positivity
          have : 1 ≤ (l e) ^ 2 := by linarith
          exact_mod_cast this
      _ ≤ _ := sum_le_sum_of_subset_of_nonneg (filter_subset _ _) fun e _ _ => sq_nonneg _
  rw [← sum_div, ← mul_sum]
  have := mul_le_mul_of_nonneg_left h hg
  linarith
end NoFree
#print axioms NoFree.through
#print axioms NoFree.each_link
#print axioms NoFree.string
