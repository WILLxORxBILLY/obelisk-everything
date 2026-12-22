import Record
namespace Record
open Imprint
set_option autoImplicit false
structure Event where
  p : Pair
  left : p.1 ∈ slots
  right : p.2 ∈ slots
  ok : live seed p = true
def current (x : Event) := act seed x.p
theorem eraser (x : Event) :
    uniform (current x) = false ∧ slots.filter (outlier (current x)) = [x.p.2] ∧
    inverseList (current x) = [x.p] ∧ act (current x) x.p = seed := by
  have z := List.all_eq_true.mp (List.all_eq_true.mp cert x.p.1 x.left) x.p.2 x.right
  change test x.p = true at z
  simp [test,x.ok] at z
  exact ⟨z.1.1.1,z.1.1.2,z.1.2,z.2⟩

theorem recover : Rec current Event.p := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro x y h
  have e := (eraser x).2.2.1
  rw [h,(eraser y).2.2.1] at e
  exact (List.cons.inj e).1.symm

-- The middle state has two possible immediate predecessors on the
-- very same unoriented path. They differ even on degree regularity.
def source (b : Bool) := if b then far else seed
def incoming (b : Bool) := if b then nextMove else first
theorem both (b : Bool) :
    live (source b) (incoming b) = true ∧ act (source b) (incoming b) = middle := by
  cases b <;> decide +kernel
theorem direction :
    ¬ Rec (fun b => act (source b) (incoming b)) (fun b => uniform (source b)) := by
  intro h
  have e := (Obelisk.recovery_iff_constant_on_fibres _ _).mp h false true
    ((both false).2.trans (both true).2.symm)
  exact (by decide +kernel : uniform (source false) ≠ uniform (source true)) e
#print axioms eraser
#print axioms recover
#print axioms path
#print axioms bridge
#print axioms both
#print axioms direction
end Record
