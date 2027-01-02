import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Tactic
/-! # Around a ring one sign is left. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 478)
1. `orders_out`   a set of things acts, and l of its pairs are other to each other. For each such pair either one acts first, and that turns the sign. Let each pair count both, whatever the other pairs do. If there is such a pair, all goes out. So in every start just the ways are left in which silent things act.
2. `ring_is_silent`   things that are links between points, in a net of any kind: two links are other if they have one point in common. Take all links of a closed way, and any link l. Then l is silent to all of them together. So nothing in such a world can turn the sign of a ring: it is no name that an act can change. -/
open Finset
namespace EvenRing
theorem orders_out {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι] : ∑ first : ι → Bool, ∏ i, (if first i then (1 : ℤ) else -1) = 0 := by
  have h := (Finset.prod_univ_sum (fun _ : ι => (Finset.univ : Finset Bool)) (fun _ b => if b then (1 : ℤ) else -1)).symm
  rw [Fintype.piFinset_univ] at h
  rw [h]; simp
/-- is p an end of the link l: 1 or 0, by twos -/
def at_end {P : Type*} [DecidableEq P] (l : Finset P) (p : P) : ZMod 2 := if p ∈ l then 1 else 0
/-- the links of a closed way p 0, p 1, ... of n steps; l and the link from p i to p (i + 1) have at_end l (p i) + at_end l (p (i + 1)) points in common, by twos -/
theorem ring_is_silent {P : Type*} [DecidableEq P] {n : ℕ} [NeZero n] (p : ZMod n → P) (l : Finset P) : ∑ i, (at_end l (p i) + at_end l (p (i + 1))) = 0 := by
  rw [sum_add_distrib]
  have all : ∑ i, at_end l (p (i + 1)) = ∑ i, at_end l (p i) := Equiv.sum_comp (Equiv.addRight (1 : ZMod n)) fun i => at_end l (p i)
  rw [all, ← two_mul, show (2 : ZMod 2) = 0 from rfl, zero_mul]
theorem in_common {P : Type*} [DecidableEq P] (l : Finset P) {a b : P} (ab : a ≠ b) : (((l ∩ {a, b}).card : ℕ) : ZMod 2) = at_end l a + at_end l b := by
  unfold at_end
  by_cases ha : a ∈ l <;> by_cases hb : b ∈ l
  · rw [inter_insert_of_mem ha, inter_singleton_of_mem hb, card_pair ab, if_pos ha, if_pos hb]; rfl
  · rw [inter_insert_of_mem ha, inter_singleton_of_not_mem hb, insert_emptyc_eq, card_singleton, if_pos ha, if_neg hb]; rfl
  · rw [inter_insert_of_not_mem ha, inter_singleton_of_mem hb, card_singleton, if_neg ha, if_pos hb]; rfl
  · rw [inter_insert_of_not_mem ha, inter_singleton_of_not_mem hb, card_empty, if_neg ha, if_neg hb]; rfl
end EvenRing
#print axioms EvenRing.orders_out
#print axioms EvenRing.ring_is_silent
#print axioms EvenRing.in_common
