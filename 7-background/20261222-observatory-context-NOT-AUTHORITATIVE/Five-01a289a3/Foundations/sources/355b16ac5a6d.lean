import Obelisk
open ObeliskSearch
namespace PeakRepair
-- Two instruments produce the same reports. The target is whether the tag register
-- was refreshed by the branch. A direct classical process probe resolves this.
def mark (b : Bool) : Unit → Prop := fun _ => b = true

theorem branch (b c : Bool) :
    SameFuture pairs (select (mark b)) (select (mark c)) ↔ b = c := by
  have irr : Irredundant (pairs (I := Unit)) := by
    intro i j ne
    exact (ne (Subsingleton.elim i j)).elim
  have hit (i : Unit) (t : Bool) : Hit (pairs i) (select (mark t)) ↔ t = true := by
    constructor
    · rintro ⟨⟨_,_⟩,_,h,_⟩
      exact h
    · exact fun h => ⟨(i,true),rfl,h,rfl⟩
  rw [memory_iff irr]
  constructor
  · intro h
    have z := (hit () b).symm.trans ((h ()).trans (hit () c))
    cases b <;> cases c <;> simp_all
  · rintro rfl i
    exact Iff.rfl

theorem exact {R : Type} (r : Bool → R) :
    (∃ d : {y // ∃ b, r b = y} → Bool, ∀ b, d ⟨r b, b, rfl⟩ = b) ↔ r false ≠ r true := by
  rw [Obelisk.recovery_iff_constant_on_fibres r (fun b => b)]
  constructor
  · intro h e
    have : false = true := h _ _ e
    contradiction
  · intro h x y e
    cases x <;> cases y <;> simp_all

theorem collision {R : Type} (r : Bool → R) (h : r false = r true) :
    ¬ ∃ d : {y // ∃ b, r b = y} → Bool, ∀ b, d ⟨r b, b, rfl⟩ = b :=
  fun dec => (exact r).mp dec h

theorem attain : ∃ d : {y // ∃ b : Bool, b = y} → Bool, ∀ b : Bool, d ⟨b,b,rfl⟩ = b :=
  (exact id).mpr (by simp)
end PeakRepair
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms ObeliskSearch.memory_iff
#print axioms PeakRepair.branch
#print axioms PeakRepair.exact
#print axioms PeakRepair.collision
#print axioms PeakRepair.attain
