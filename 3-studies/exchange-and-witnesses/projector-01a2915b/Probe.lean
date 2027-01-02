import Obelisk
open Obelisk.Readings.PortRecovery
open Obelisk.Readings.ClosureMemory
namespace FusionCut

-- Encode the two present replies as antipodal pair name and position in that pair.
def enc (v : Rec) : Rec := (v.1 ^^ v.2, v.1)
def rot (v : Rec) : Rec := (v.2, !v.1)
theorem step (v : Rec) : enc (rot v) = plusR (shear true (enc v)) markBit := by
  rcases v with ⟨x,y⟩
  cases x <;> cases y <;> decide
theorem seam (v w : Rec) :
    net [false,true,false,true] (enc v) w ↔ w = enc (rot (rot v)) := by
  rw [central_sign]
  have h : plusR (enc v) signBit = enc (rot (rot v)) := by
    rcases v with ⟨x,y⟩
    cases x <;> cases y <;> decide
  simp [h]
def feasible (u : Bool → Bool) :=
  ∃ f : {y // ∃ x, u x = y} → Bool, ∀ x, f ⟨u x,x,rfl⟩ = x
theorem exact_cut (u : Bool → Bool) : feasible u ↔ u false ≠ u true := by
  unfold feasible
  rw [Obelisk.recovery_iff_constant_on_fibres u (fun x => x)]
  constructor
  · intro h eq
    exact Bool.false_ne_true (h false true eq)
  · intro h x y q
    cases x <;> cases y <;> simp_all
-- j = orbit pair. s = succeeds on first sort. t = succeeds if tried again.
def route (j s t : Bool) : Rec := (s || t, j ^^ ((!s) && t))
theorem retain (j s t : Bool) :
    route j s t = if s then (true,j) else if t then (true,!j) else (false,j) := by
  cases j <;> cases s <;> cases t <;> decide
theorem nonaffine :
    ¬∃ a b c : Bool, ∀ s t : Bool, (route false s t).2 =
      (a ^^ (b && s) ^^ (c && t)) := by decide
#print axioms FusionCut.step
#print axioms FusionCut.seam
#print axioms FusionCut.exact_cut
#print axioms FusionCut.retain
#print axioms FusionCut.nonaffine
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.Readings.ClosureMemory.central_sign
end FusionCut
