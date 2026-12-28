import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Finset.Powerset
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! An odd tetrahedron forces at least two others, one for each outside site. -/
namespace ParityCount
open Finset
set_option autoImplicit false

abbrev Sites := Finset (Fin 6)

/-- Addition modulo two is XOR. Each term omits one site. -/
def parity (b : Sites → Bool) (s : Sites) : ZMod 2 :=
  ∑ i ∈ s, ((b (s.erase i)).toNat : ZMod 2)

/-- Swapping the two omitted sites pairs equal contributions. -/
theorem twice (b : Sites → Bool) (s : Sites) :
    ∑ i ∈ s, parity b (s.erase i) = 0 := by
  unfold parity
  rw [sum_sigma']
  refine sum_involution (fun p _ => ⟨p.2,p.1⟩) ?_ ?_ ?_ ?_
  · rintro ⟨i,j⟩ _
    have e : (s.erase i).erase j = (s.erase j).erase i := by
      ext k
      simp only [mem_erase]
      exact and_left_comm
    simp only [e]
    exact (show ∀ x : ZMod 2, x + x = 0 by decide) _
  · rintro ⟨i,j⟩ h _ eq
    exact (mem_erase.mp (mem_sigma.mp h).2).1 (congrArg Sigma.fst eq)
  · rintro ⟨i,j⟩ h
    obtain ⟨hi,hj⟩ := mem_sigma.mp h
    obtain ⟨hne,hj⟩ := mem_erase.mp hj
    exact mem_sigma.mpr ⟨hj,mem_erase.mpr ⟨hne.symm,hi⟩⟩
  · intro p _
    rfl

theorem another (b : Sites → Bool) (t : Sites) (ht : t.card = 4)
    (ho : parity b t ≠ 0) (i : Fin 6) (hi : i ∉ t) :
    ∃ u : Sites, u ∈ univ.powersetCard 4 ∧ parity b u ≠ 0 ∧ i ∈ u ∧ u ⊆ insert i t := by
  have e := twice b (insert i t)
  rw [sum_insert hi,erase_insert hi] at e
  have nz : ∃ j ∈ t, parity b ((insert i t).erase j) ≠ 0 := by
    by_contra! h
    rw [sum_eq_zero h,add_zero] at e
    exact ho e
  obtain ⟨j,hj,odd⟩ := nz
  have mem : j ∈ insert i t := mem_insert_of_mem hj
  refine ⟨_,mem_powersetCard.mpr ⟨subset_univ _,?_⟩,odd,?_,erase_subset _ _⟩
  · rw [card_erase_of_mem mem,card_insert_of_notMem hi,ht]
  · exact mem_erase.mpr ⟨fun h => hi (h.symm ▸ hj),mem_insert_self _ _⟩

theorem three (b : Sites → Bool) (t : Sites) (ht : t ∈ univ.powersetCard 4)
    (ho : parity b t ≠ 0) :
    ∃ u v : Sites, u ∈ univ.powersetCard 4 ∧ v ∈ univ.powersetCard 4 ∧
      parity b u ≠ 0 ∧ parity b v ≠ 0 ∧ t ≠ u ∧ t ≠ v ∧ u ≠ v := by
  have size := (mem_powersetCard.mp ht).2
  have many : 1 < (univ \ t).card := by
    rw [card_sdiff_of_subset (subset_univ t),size]
    decide
  obtain ⟨i,hi,j,hj,ne⟩ := one_lt_card.mp many
  have oi := (mem_sdiff.mp hi).2
  have oj := (mem_sdiff.mp hj).2
  obtain ⟨u,hu,pu,iu,_⟩ := another b t size ho i oi
  obtain ⟨v,hv,pv,jv,sub⟩ := another b t size ho j oj
  refine ⟨u,v,hu,hv,pu,pv,fun e => oi (e.symm ▸ iu),fun e => oj (e.symm ▸ jv),?_⟩
  intro e
  exact oi ((mem_insert.mp (sub (e ▸ iu))).resolve_left ne)

#print axioms twice
#print axioms another
#print axioms three
end ParityCount
