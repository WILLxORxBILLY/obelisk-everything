import Obelisk
open ObeliskSearch
namespace Window
abbrev Slot := Fin 32
def active (k : Slot) (i : Slot) : Prop := (i.val + 32 - k.val) % 32 < 17

theorem distinguish (i j : Slot) (same : ∀ t, active i t ↔ active j t) : i = j := by
  have hi := (same i).mp
  have hj := (same j).mpr
  unfold active at hi hj
  apply Fin.ext
  by_cases h : i.val = j.val
  · exact h
  have a : (i.val+32-j.val)%32 < 17 := hi (by omega)
  have b : (j.val+32-i.val)%32 < 17 := hj (by omega)
  have v := same ⟨(i.val+1)%32, by omega⟩
  unfold active at v
  simp only at v
  omega

theorem response (i j : Slot) :
    SameFuture pairs (select (active i)) (select (active j)) ↔ i = j := by
  have irr : Irredundant (pairs (I := Slot)) := by
    intro k l ne
    exact ⟨(l,true), rfl, fun e => ne (Eq.symm e)⟩
  have test (k l : Slot) : Hit (pairs l) (select (active k)) ↔ active k l := by
    constructor
    · rintro ⟨⟨t,_⟩, e, h, _⟩
      change t = l at e
      exact e ▸ h
    · exact fun h => ⟨(l,true),rfl,h,rfl⟩
  rw [memory_iff irr]
  constructor
  · intro a
    exact distinguish i j (fun t => (test i t).symm.trans ((a t).trans (test j t)))
  · rintro rfl t
    exact Iff.rfl

theorem exactRepair {R : Type} (r : Slot → R) :
    (∃ d : {y // ∃ k, r k = y} → (Slot → Prop), ∀ k, d ⟨r k, k, rfl⟩ = active k) ↔
    Function.Injective r := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  exact ⟨fun h i j e => distinguish i j (fun t => Iff.of_eq (congrFun (h i j e) t)),
    fun h i j e => congrArg active (h e)⟩

theorem attain : ∃ d : {y // ∃ k : Slot, k = y} → (Slot → Prop),
    ∀ k : Slot, d ⟨k, k, rfl⟩ = active k :=
  (exactRepair id).mpr (fun _ _ h => h)
end Window
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms Window.distinguish
#print axioms Window.response
#print axioms Window.exactRepair
#print axioms Window.attain
