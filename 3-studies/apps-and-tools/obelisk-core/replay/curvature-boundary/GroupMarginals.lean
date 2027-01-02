import Mathlib

namespace ObeliskGroupMarginals

open scoped BigOperators

/-- A transversal of an abelian group table forces the sum of the group to vanish. -/
theorem sum_obstruction {G : Type*} [Fintype G] [AddCommGroup G] (p q : G ≃ G)
    (h : ∀ a, a + p a = q a) : (∑ a : G, a) = 0 := by
  classical
  have hp : (∑ a : G, p a) = ∑ a : G, a := p.sum_comp id
  have hq : (∑ a : G, q a) = ∑ a : G, a := q.sum_comp id
  have balance : (∑ a : G, a) + (∑ a : G, a) = ∑ a : G, a := calc
    _ = (∑ a : G, a) + (∑ a : G, p a) := by rw [hp]
    _ = ∑ a : G, (a + p a) := Finset.sum_add_distrib.symm
    _ = ∑ a : G, q a := Finset.sum_congr rfl (fun a _ => h a)
    _ = _ := hq
  apply add_right_cancel (b := ∑ a : G, a)
  simpa only [zero_add] using balance

abbrev Label := Fin 4
abbrev Table := Label → Label → Label

def cyclic : Table := (· + ·)
def binary : Table := fun a b => ⟨(a.val ^^^ b.val) % 4, Nat.mod_lt _ (by decide)⟩

def distinct (a b c d : Label) : Prop :=
  a ≠ b ∧ a ≠ c ∧ a ≠ d ∧ b ≠ c ∧ b ≠ d ∧ c ≠ d

def transversal (t : Table) (a b c d : Label) : Prop :=
  distinct a b c d ∧ distinct (t 0 a) (t 1 b) (t 2 c) (t 3 d)

def pairComplete (t : Table) : Prop :=
  (∀ a z : Label, (Finset.univ.filter fun b => t a b = z).card = 1) ∧
  (∀ b z : Label, (Finset.univ.filter fun a => t a b = z).card = 1)

theorem same_pair_marginals : pairComplete cyclic ∧ pairComplete binary := by
  unfold pairComplete cyclic binary
  decide

theorem opposite_cover_answers :
    (¬ ∃ a b c d : Label, transversal cyclic a b c d) ∧
    transversal binary 0 2 3 1 := by
  unfold transversal distinct cyclic binary
  decide

abbrev Triple := Fin 3 → Label

def latticeRows : Fin 12 → Triple :=
  ![![0,0,2], ![0,1,1], ![0,0,0],
    ![1,2,3], ![1,1,1], ![1,3,0],
    ![2,3,1], ![2,0,3], ![2,2,2],
    ![3,3,2], ![3,2,0], ![3,1,3]]

def signedWeight : Fin 12 → ℤ :=
  ![1,1,-1,0,0,1,0,1,0,0,1,0]

theorem regular_lattice_rows :
    ∀ (axis : Fin 3) (label : Label),
    (Finset.univ.filter fun row => latticeRows row axis = label).card = 3 := by
  decide

theorem signed_exact_margins :
    ∀ (axis : Fin 3) (label : Label),
    (∑ row : Fin 12, if latticeRows row axis = label then signedWeight row else 0) = 1 := by
  decide

def pick (row : Label) (slot : Fin 3) : Triple :=
  latticeRows ⟨3 * row.val + slot.val, by omega⟩

theorem no_binary_cover :
    ¬ ∃ a b c d : Fin 3,
      distinct (pick 0 a 1) (pick 1 b 1) (pick 2 c 1) (pick 3 d 1) ∧
      distinct (pick 0 a 2) (pick 1 b 2) (pick 2 c 2) (pick 3 d 2) := by
  unfold distinct pick latticeRows
  decide

#print axioms sum_obstruction
#print axioms same_pair_marginals
#print axioms opposite_cover_answers
#print axioms regular_lattice_rows
#print axioms signed_exact_margins
#print axioms no_binary_cover

end ObeliskGroupMarginals
