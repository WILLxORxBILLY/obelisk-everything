import Obelisk.Recovery
import Mathlib.Data.Fintype.BigOperators
namespace Directions
namespace Static
open Finset
abbrev Code := Fin 7 → Bool
def invert (x : Code) : Code := fun i => !(x i)
theorem anti : Function.Injective invert := by
  intro x y h
  funext i
  have e := congrFun h i
  simpa [invert] using e

theorem maxColumn (i : Fin 7) : (univ.filter (fun x : Code => x i = true)).card ≤ 64 := by
  let A := univ.filter (fun x : Code => x i = true)
  have d : Disjoint A (A.image invert) := by
    rw [disjoint_left]
    intro v h g
    obtain ⟨u,f,rfl⟩ := mem_image.mp g
    have a := (mem_filter.mp f).2
    have b := (mem_filter.mp h).2
    simp [invert,a] at b
  have l := card_le_univ (A ∪ A.image invert)
  rw [card_union_of_disjoint d,card_image_of_injective _ anti] at l
  have m : Fintype.card Code = 128 := by simp [Code]
  change A.card ≤ 64
  omega

variable {X : Type} [Fintype X]
def High (r : X → Code) := ∀ i, 64 ≤ (univ.filter (fun x => r x i = true)).card
theorem fixed_collision (size : Fintype.card X = 126) (r : X → Code) (h : High r) :
    ¬ ∀ x y, r x = r y → x = y := by
  intro k
  have inj : Function.Injective r := fun _ _ => k _ _
  let Z : Code := fun _ => false
  have cover : (univ : Finset Code) ⊆ insert Z (univ.image r) := by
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
    let A := univ.filter (fun x => r x i = true)
    let B := univ.filter (fun v : Code => v i = true)
    have sub : A.image r ⊆ B := by
      intro v hv
      obtain ⟨u,hu,rfl⟩ := mem_image.mp hv
      exact mem_filter.mpr ⟨mem_univ _,(mem_filter.mp hu).2⟩
    have eq : A.image r = B := eq_of_subset_of_card_le sub (by
      rw [card_image_of_injective _ inj]
      exact (maxColumn i).trans (h i))
    have z : w ∈ A.image r := eq.symm ▸ (show w ∈ B from mem_filter.mpr ⟨mem_univ _,t⟩)
    obtain ⟨x,_,hx⟩ := mem_image.mp z
    exact mem_insert.mpr (.inr (mem_image.mpr ⟨x,mem_univ _,hx⟩))
  have upper := card_le_card cover
  have b := card_insert_le Z (univ.image r)
  rw [card_image_of_injective _ inj,card_univ,size] at b
  have m : (univ : Finset Code).card = 128 := by simp [Code]
  omega

theorem fixed_no_decoder (size : Fintype.card X = 126) (r : X → Code) (h : High r) :
    ¬ ∃ d : {y // ∃ x, r x = y} → X, ∀ x, d ⟨r x,x,rfl⟩ = id x := by
  rw [Obelisk.recovery_iff_constant_on_fibres r id]
  exact fixed_collision size r h

theorem six_no_decoder (size : Fintype.card X = 126) (r : X → Fin 6 → Bool) :
    ¬ ∃ d : {y // ∃ x, r x = y} → X, ∀ x, d ⟨r x,x,rfl⟩ = id x := by
  rw [Obelisk.recovery_iff_constant_on_fibres r id]
  intro h
  have a := Fintype.card_le_of_injective r (fun _ _ => h _ _)
  simp [size] at a


/-- Refer each side to the same member of the ten. -/
def cut (x : Fin 10 → Bool) (i : Fin 10) := x 0 ^^ x i
def eight (x : Fin 10 → Bool) (i : Fin 8) := cut x ⟨i.val+1,by omega⟩
def last (u : Fin 8 → Bool) :=
  !(u 0 ^^ u 1 ^^ u 2 ^^ u 3 ^^ u 4 ^^ u 5 ^^ u 6 ^^ u 7)
abbrev Odd := {x : Fin 10 → Bool // cut x 9 = last (eight x)}

theorem eight_suffice :
    ∃ d : {y // ∃ x : Odd, eight x.val = y} → (Fin 10 → Bool),
      ∀ x : Odd, d ⟨eight x.val,x,rfl⟩ = cut x.val := by
  rw [Obelisk.recovery_iff_constant_on_fibres (fun x : Odd => eight x.val) (fun x => cut x.val)]
  intro a b h
  funext i
  by_cases u : i = 0
  · simp [u,cut]
  by_cases v : i = 9
  · rw [v,a.property,b.property,h]
  let j : Fin 8 := ⟨i.val-1,by omega⟩
  have e : i = (⟨j.val+1,by omega⟩ : Fin 10) := by
    apply Fin.ext
    simp only [j]
    omega
  rw [e]
  exact congrFun h j

theorem cut_independent (x : Fin 10 → Bool) :
    cut (fun i => !(x i)) = cut x := by
  funext i
  unfold cut
  exact (by decide : ∀ a b : Bool, ((!a) ^^ (!b)) = (a ^^ b)) (x 0) (x i)

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms anti
#print axioms maxColumn
#print axioms fixed_collision
#print axioms fixed_no_decoder
#print axioms six_no_decoder
#print axioms eight_suffice
#print axioms cut_independent
end Static
end Directions
