import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Fintype.Prod
import Mathlib.Tactic
/-! # As many records as one likes. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 486)
A thing is a set of points. Two are other if the number of points they share, and the product of their sizes, make an odd sum: two links share one end, and a thing that touches the border of three points shares one point with a link that crosses it. A thing is charged if size times (size - 1) / 2 is odd. In a net with one thing that touches the border of three points all charged things are made (step 116; counted in ManyRecordsScan.py).
Put nine points aside for each record, block after block: three links a 0, a 1, a 2, and c, which has one end of each and the three points that are left.
1. `in_a_block`  c is other to all three, the three are silent to each other, for each there is a charged thing that is other to it alone, and all are charged.
2. `side_by_side`  things of two blocks are silent to each other. So any number of records stand side by side, and none knows of the others. -/
namespace ManyRecords
def other {P : Type*} [DecidableEq P] (S T : Finset P) : Prop := ((S ∩ T).card + S.card * T.card) % 2 = 1
def charged {P : Type*} (S : Finset P) : Prop := (S.card * (S.card - 1) / 2) % 2 = 1
/-- the three links, the thing c, and for each link a thing that tells it: points 0 to 8 -/
def link (k : Fin 3) : Finset (Fin 9) := ![{0, 1}, {2, 3}, {4, 5}] k
def c : Finset (Fin 9) := {0, 2, 4, 6, 7, 8}
def tell (k : Fin 3) : Finset (Fin 9) := ![{1, 6}, {3, 6}, {5, 6}] k
/-- the same in block number i -/
def put {ι : Type*} [DecidableEq ι] (i : ι) (S : Finset (Fin 9)) : Finset (ι × Fin 9) := {i} ×ˢ S
theorem size {ι : Type*} [DecidableEq ι] (i : ι) (S : Finset (Fin 9)) : (put i S).card = S.card := by simp [put, Finset.card_product]
theorem share {ι : Type*} [DecidableEq ι] (i : ι) (S T : Finset (Fin 9)) : (put i S ∩ put i T).card = (S ∩ T).card := by
  unfold put; rw [Finset.product_inter_product, Finset.inter_self, Finset.card_product, Finset.card_singleton, one_mul]
theorem apart {ι : Type*} [DecidableEq ι] {i j : ι} (ij : i ≠ j) (S T : Finset (Fin 9)) : (put i S ∩ put j T).card = 0 := by
  unfold put; rw [Finset.product_inter_product, Finset.singleton_inter_of_not_mem (by simpa using ij)]; simp
theorem in_a_block {ι : Type*} [DecidableEq ι] (i : ι) :
    (∀ k, other (put i c) (put i (link k))) ∧ (∀ k l, ¬ other (put i (link k)) (put i (link l))) ∧ (∀ k l, other (put i (tell k)) (put i (link l)) ↔ k = l) ∧
      charged (put i c) ∧ (∀ k, charged (put i (link k))) ∧ ∀ k, charged (put i (tell k)) := by
  unfold other charged; simp only [size, share]; decide
theorem side_by_side {ι : Type*} [DecidableEq ι] {i j : ι} (ij : i ≠ j) :
    ¬ other (put i c) (put j c) ∧ (∀ k, ¬ other (put i c) (put j (link k))) ∧ ∀ k l, ¬ other (put i (link k)) (put j (link l)) := by
  unfold other; simp only [size, apart ij]; decide
end ManyRecords
#print axioms ManyRecords.in_a_block
#print axioms ManyRecords.side_by_side
