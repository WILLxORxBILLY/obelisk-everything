import Readout
/-! Two permitted reductions of one implementation. The public interface
here is the visible Klein label with all persistence inequalities retained.
No particular hidden-state readout is fixed. -/
namespace Spare
open Shared ObeliskV6.Bridges.ReturnRecovery
abbrev Big := Extra 3
abbrev Half := Cell × Fin 2
def plain (x : Big) := x.1
def twist (x : Big) : Half :=
  ((x.1.1, x.1.2 ^^^ (if x.2.val < 2 then 0 else 1)),⟨x.2.val%2,by omega⟩)
def embedHalf (x : Half) : Big := (x.1,⟨x.2.val,by omega⟩)
def smaller (x : Half) (a : L) : Half := twist (write 3 (embedHalf x) a)
set_option maxHeartbeats 30000000
set_option synthInstance.maxSize 4096
theorem hom (x : Big) (a : L) : twist (write 3 x a) = smaller (twist x) a := by
  have h : ∀ i j : V, ∀ b : Fin 4, ∀ l, twist (write 3 ((i,j),b) l) =
      smaller (twist ((i,j),b)) l := by decide +kernel
  exact h x.1.1 x.1.2 x.2 a
theorem onto (x : Half) : twist (embedHalf x) = x := by
  have h : ∀ i j : V, ∀ b : Fin 2, twist (embedHalf ((i,j),b)) = ((i,j),b) := by decide
  exact h x.1.1 x.1.2 x.2
theorem commuteAll (x : Big) (w : W) :
    twist (run (write 3) x w) = run smaller (twist x) w := by
  induction w generalizing x with
  | nil => rfl
  | cons a w ih => exact (ih _).trans (congrArg (fun y => run smaller y w) (hom x a))
theorem smallFour : Four smaller := by
  intro x a
  have h := commuteAll (embedHalf x) [a,a,a,a]
  rw [fourExtra,onto] at h
  exact h.symm
def second : Device Half :=
  ⟨twist (extraStart 3 0),fun x => x.1.1,smaller,rfl,fun _ _ => rfl,revFour smallFour⟩
local instance allHalf (P : Half → Prop) [DecidablePred P] : Decidable (∀ x, P x) :=
  decidable_of_iff (∀ i j : V, ∀ b : Fin 2, P ((i,j),b))
    ⟨fun h x => h x.1.1 x.1.2 x.2, fun h i j b => h ((i,j),b)⟩
theorem secondStrong : Strong second := by
  refine ⟨smallFour,?_,?_⟩
  · change Basic smaller; unfold Basic; decide +kernel
  · change Apart smaller; unfold Apart; decide +kernel

theorem reductions :
    Strong Q ∧ Strong second ∧
    Decode (read (enlarged 3)) (read Q) ∧ Decode (read (enlarged 3)) (read second) := by
  refine ⟨qs,secondStrong,?_,?_⟩
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro u v e
    exact (forget 3 (extraStart 3 0) u).symm.trans
      ((congrArg (fun x : Big => x.1) e).trans (forget 3 (extraStart 3 0) v))
  · apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
    intro u v e
    exact (commuteAll (extraStart 3 0) u).symm.trans
      ((congrArg twist e).trans (commuteAll (extraStart 3 0) v))

theorem conflict {Y : Type} (f : W → Y) (h : Decode (read Q) f) (j : Decode (read second) f) :
    f [] = f [0,0] := by
  let w := history 3 2
  have e : read (enlarged 3) w = ((0,0),2) := produce 3 2
  have q : read Q [] = read Q w := by
    exact (congrArg (fun x : Big => x.1) e.symm).trans (forget 3 (extraStart 3 0) w)
  have t : read second w = read second [0,0] := by
    exact (commuteAll (extraStart 3 0) w).symm.trans ((congrArg twist e).trans (by decide))
  exact ((Obelisk.recovery_iff_constant_on_fibres _ _).mp h _ _ q).trans
    ((Obelisk.recovery_iff_constant_on_fibres _ _).mp j _ _ t)

theorem noCommon {Y : Type} (m : Device Y) (s : Strong m)
    (h : Decode (read Q) (read m)) : ¬ Decode (read second) (read m) := by
  intro j
  exact (s.2.1 m.start 0 1 2 (by decide) (by decide) (by decide)).1 (conflict _ h j).symm
end Spare
