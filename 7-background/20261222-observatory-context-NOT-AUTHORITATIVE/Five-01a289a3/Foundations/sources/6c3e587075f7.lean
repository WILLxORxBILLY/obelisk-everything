import Obelisk.Recovery
import Reconstruction
import Cross
namespace Contact
open Reconstruction
open Cross (Rec)
abbrev N := Fin 5
abbrev Table := Rel N
def K : Graph N where
  edge i j := decide (i ≠ j)
  symm := by decide +kernel
  loop := by decide +kernel
def e : Move K := ⟨0,1,rfl⟩
def Q : Graph N where
  edge := turn K.edge e
  symm := by decide +kernel
  loop := by decide +kernel
def f : Move Q := ⟨1,0,rfl⟩
theorem links : ∀ i : N, (K.edge 0 i = true ↔ i ≠ 0) ∧
    (Q.edge 1 i = true ↔ i = 0) := by decide +kernel
theorem stable : turn Q.edge f = Q.edge := by
  funext i j
  revert i j
  decide +kernel
def old (w : Bool) := if w then K.edge else Q.edge
def obs (w : Bool) := if w then turn K.edge e else turn Q.edge f
theorem equalObs : ∀ w, obs w = Q.edge := by
  intro w
  cases w
  · exact stable
  · rfl
theorem change (w : Bool) : (old w ≠ obs w) ↔ w = true := by
  rw [equalObs]
  cases w
  · simp [old]
  · exact ⟨fun _ => rfl,fun _ h => by
      have d : true = false := congrFun (congrFun h 1) 2
      contradiction⟩
theorem exactRepair {Y Z : Type} (probe : Table → Y) (z : Bool → Z) :
    Rec (fun w => (probe (obs w),z w)) old ↔ z false ≠ z true := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h same
    have e := h false true (Prod.ext (congrArg probe ((equalObs false).trans
      (equalObs true).symm)) same)
    have d : false = true := congrFun (congrFun e 1) 2
    contradiction
  · intro h i j e
    have d := (Prod.mk.inj e).2
    cases i <;> cases j
    · rfl
    · exact False.elim (h d)
    · exact False.elim (h d.symm)
    · rfl
#print axioms links
#print axioms stable
#print axioms equalObs
#print axioms change
#print axioms exactRepair
end Contact

namespace Strong
open Reconstruction Contact
open Cross (Rec)
def endGraph : Graph N where
  edge i j := decide (i ≠ j ∧ ¬(i = 1 ∧ j = 2) ∧ ¬(i = 2 ∧ j = 1))
  symm := by decide +kernel
  loop := by decide +kernel
def dest (w : Bool) : N := if w then 3 else 1
def undo (w : Bool) : Move endGraph := ⟨0,dest w,by revert w; decide +kernel⟩
def start (w : Bool) : Graph N where
  edge := turn endGraph.edge (undo w)
  symm := by revert w; decide +kernel
  loop := by revert w; decide +kernel
def act (w : Bool) : Move (start w) := ⟨0,dest w,by revert w; decide +kernel⟩
def finish (w : Bool) := turn (start w).edge (act w)
theorem universalActor : ∀ w i, (start w).edge 0 i = true ↔ i ≠ 0 := by decide +kernel
theorem same : ∀ w, finish w = endGraph.edge := by
  intro w
  funext i j
  revert w i j
  decide +kernel
def num (b : Bool) : Nat := if b then 1 else 0
def edges (r : Table) := num (r 0 1) + num (r 0 2) + num (r 0 3) + num (r 0 4) +
  num (r 1 2) + num (r 1 3) + num (r 1 4) + num (r 2 3) + num (r 2 4) + num (r 3 4)
def priorSize (w : Bool) := edges (start w).edge
theorem sizes : priorSize false = 8 ∧ priorSize true = 6 ∧ edges endGraph.edge = 9 := by
  decide +kernel
theorem repair {Y Z : Type} (probe : Table → Y) (z : Bool → Z) :
    Rec (fun w => (probe (finish w),z w)) priorSize ↔ z false ≠ z true := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h e
    have bad : (8 : Nat) = 6 := h false true (Prod.ext (congrArg probe
      ((same false).trans (same true).symm)) e)
    contradiction
  · intro h i j e
    have d := (Prod.mk.inj e).2
    cases i <;> cases j
    · rfl
    · exact False.elim (h d)
    · exact False.elim (h d.symm)
    · rfl
#print axioms universalActor
#print axioms same
#print axioms sizes
#print axioms repair
end Strong

namespace Strong
open Reconstruction Contact
def other (w : Bool) : Move (start w) :=
  ⟨0,dest (!w),by revert w; decide +kernel⟩
def seed : Graph N where
  edge := turn (start false).edge (other false)
  symm := by decide +kernel
  loop := by decide +kernel
def first (w : Bool) : Move seed :=
  ⟨0,dest (!w),by revert w; decide +kernel⟩
theorem common : ∀ w, turn seed.edge (first w) = (start w).edge := by
  intro w
  funext i j
  revert w i j
  decide +kernel
theorem initial : edges seed.edge = 7 ∧
    ∀ i, seed.edge 0 i = true ↔ i ≠ 0 := by decide +kernel
#print axioms common
#print axioms initial
end Strong
