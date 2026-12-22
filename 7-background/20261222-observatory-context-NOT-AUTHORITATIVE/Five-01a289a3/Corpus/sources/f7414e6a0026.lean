import Octet
import Mathlib.Data.Fintype.BigOperators
namespace Directions
namespace Positive
open Finset
set_option maxHeartbeats 5000000
set_option maxRecDepth 4096
abbrev Word := Fin 3 → Bool
def ask (q : Fin 3 → Fin 28) (x : Fin 6) (i : Fin 3) := !(small (q i) x)
def replies (q : Fin 3 → Fin 28) (x : Fin 6) (i : Fin 3) := meets (q i) (candidate x)

theorem heavy : ∀ e : Fin 28, 4 ≤ (univ.filter (fun i : Fin 6 => (!small e i) = true)).card := by
  decide +kernel

theorem column_cap : ∀ i : Fin 3, (univ.filter (fun x : Word => x i = true)).card ≤ 4 := by
  decide +kernel

theorem no_three (q : Fin 3 → Fin 28) :
    ¬ ∃ d : {y // ∃ i, replies q i = y} → Fin 6, ∀ i, d ⟨replies q i,i,rfl⟩ = id i := by
  rw [Obelisk.recovery_iff_constant_on_fibres (replies q) id]
  intro h
  have inj : Function.Injective (ask q) := by
    intro x y e
    apply h
    funext i
    have d := congrFun e i
    simpa [ask,small,replies] using d
  let Z : Word := fun _ => false
  have cover : (univ : Finset Word) ⊆ insert Z (univ.image (ask q)) := by
    intro w _
    by_cases e : w = Z
    · exact mem_insert.mpr (.inl e)
    obtain ⟨i,t⟩ : ∃ i, w i = true := by
      apply Classical.byContradiction
      intro none
      apply e
      funext i
      cases a : w i
      · rfl
      · exact (none ⟨i,a⟩).elim
    let A := univ.filter (fun x => ask q x i = true)
    let B := univ.filter (fun v : Word => v i = true)
    have sub : A.image (ask q) ⊆ B := by
      intro v hv
      obtain ⟨u,hu,rfl⟩ := mem_image.mp hv
      exact mem_filter.mpr ⟨mem_univ _,(mem_filter.mp hu).2⟩
    have eq : A.image (ask q) = B := eq_of_subset_of_card_le sub (by
      rw [card_image_of_injective _ inj]
      exact (column_cap i).trans (heavy (q i)))
    have z : w ∈ A.image (ask q) := eq.symm ▸ (show w ∈ B from mem_filter.mpr ⟨mem_univ _,t⟩)
    obtain ⟨x,_,hx⟩ := mem_image.mp z
    exact mem_insert.mpr (.inr (mem_image.mpr ⟨x,mem_univ _,hx⟩))
  have upper := card_le_card cover
  have b := card_insert_le Z (univ.image (ask q))
  rw [card_image_of_injective _ inj,card_univ,Fintype.card_fin] at b
  have m : (univ : Finset Word).card = 8 := by simp [Word]
  omega

/-- A proper seven-colouring on the old sites uses every colour once at each vertex.
The array below stores the partner of a vertex for each of the four added colours. -/
theorem impossible_four {C : Type} (color : Fin 8 → Fin 8 → C) (extra : Fin 4 → C)
    (sym : ∀ i j, color i j = color j i) (k : Function.Injective extra)
    (partners : ∀ a, ∃ p : Fin 8 → Fin 8, Function.Injective p ∧
      (∀ i, i ≠ p i) ∧ (∀ i, color i (p i) = extra a) ∧
      (∀ i, cross (p i) a = cross i a)) : False := by
  let inner := fun j : Fin 3 => if j = 0 then color 0 1 else if j = 1 then color 0 2 else color 1 2
  apply four_block inner extra k
  intro a
  obtain ⟨p,inj,n,c,r⟩ := partners a
  obtain ⟨i,u,v⟩ := internal_slot a p inj r
  have cases3 : ∀ i j : Fin 8, i.val < 3 → j.val < 3 → i ≠ j →
      (i=0 ∧ j=1) ∨ (i=0 ∧ j=2) ∨ (i=1 ∧ j=2) ∨
      (j=0 ∧ i=1) ∨ (j=0 ∧ i=2) ∨ (j=1 ∧ i=2) := by decide
  have e := c i
  rcases cases3 i (p i) u v (n i) with h|h|h|h|h|h
  · exact ⟨0,by rw [← e,h.2,h.1];rfl⟩
  · exact ⟨1,by rw [← e,h.2,h.1];rfl⟩
  · exact ⟨2,by rw [← e,h.2,h.1];rfl⟩
  · exact ⟨0,by rw [← e,sym i (p i),h.1,h.2];rfl⟩
  · exact ⟨1,by rw [← e,sym i (p i),h.1,h.2];rfl⟩
  · exact ⟨2,by rw [← e,sym i (p i),h.1,h.2];rfl⟩

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms heavy
#print axioms column_cap
#print axioms no_three
#print axioms impossible_four
end Positive
end Directions
