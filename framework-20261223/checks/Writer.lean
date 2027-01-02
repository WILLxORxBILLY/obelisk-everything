import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.SymmDiff
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # Light between two charges is a writer. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 558)
Things made by links are pairs of points, and two even sets of points are other to each other if they share an odd number (step 486). A charge at a place is a pair: the two alike there (step 534).
1. `pairs_have_two_sides`  among pairs no thing is other to three that are silent to each other and share no point: so links alone write no record.
2. `both_charges`  two charges at two places, taken together, are four points. That is what the cost between two charges reads: `product`, (a q + b r)² holds the product q r.
3. `it_writes`     what reads both charges is other to three links that lead away from the two places, and these are silent to each other and told apart. So with it a record can be kept. -/
open Finset
namespace Writer
variable {P : Type*} [DecidableEq P]
def other (S T : Finset P) : Prop := (S ∩ T).card % 2 = 1
theorem pairs_have_two_sides (c a b d : Finset P) (hc : c.card = 2) (ca : other c a) (cb : other c b) (cd : other c d) (ab : Disjoint a b) (ad : Disjoint a d) (bd : Disjoint b d) : False := by
  have one : ∀ x, other c x → 1 ≤ (c ∩ x).card := fun x h => by unfold other at h; omega
  have u : ((c ∩ a) ∪ (c ∩ b) ∪ (c ∩ d)).card = (c ∩ a).card + (c ∩ b).card + (c ∩ d).card := by
    rw [card_union_of_disjoint, card_union_of_disjoint]
    · exact ab.mono inter_subset_right inter_subset_right
    · rw [disjoint_union_left]; exact ⟨ad.mono inter_subset_right inter_subset_right, bd.mono inter_subset_right inter_subset_right⟩
  have s : ((c ∩ a) ∪ (c ∩ b) ∪ (c ∩ d)).card ≤ 2 := hc ▸ card_le_card (union_subset (union_subset inter_subset_left inter_subset_left) inter_subset_left)
  have := one a ca; have := one b cb; have := one d cd
  omega
theorem both_charges {u v : Finset P} (hu : u.card = 2) (hv : v.card = 2) (apart : Disjoint u v) : ¬ other u v ∧ (u ∪ v).card = 4 := by
  refine ⟨?_, by rw [card_union_of_disjoint apart, hu, hv]⟩
  unfold other; rw [disjoint_iff_inter_eq_empty.1 apart]; simp
theorem product (a b q r : ℝ) : (a * q + b * r) ^ 2 = a ^ 2 * q ^ 2 + b ^ 2 * r ^ 2 + 2 * a * b * (q * r) := by ring
/-- points 0 1 are the one place, 2 3 the other, 4 5 6 are elsewhere -/
def both : Finset (Fin 7) := {0, 1} ∪ {2, 3}
def away (k : Fin 3) : Finset (Fin 7) := ![{0, 4}, {1, 5}, {2, 6}] k
def tell (k : Fin 3) : Finset (Fin 7) := ![{4, 3}, {5, 3}, {6, 3}] k
theorem it_writes : (∀ k, (both ∩ away k).card % 2 = 1) ∧ (∀ k l, k ≠ l → (away k ∩ away l).card = 0) ∧ ∀ k l, (tell k ∩ away l).card % 2 = 1 ↔ k = l := by decide
end Writer
#print axioms Writer.pairs_have_two_sides
#print axioms Writer.both_charges
#print axioms Writer.it_writes
