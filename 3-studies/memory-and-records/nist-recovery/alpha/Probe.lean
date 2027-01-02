import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
open ObeliskSearch

theorem futureCuts {P : Type} (a b : P → Prop) :
    SameFuture (fun i p : P => p = i) a b ↔ ∀ i, a i ↔ b i := by
  have h : Irredundant (fun i p : P => p = i) := by
    intro i j ne
    exact ⟨j,rfl,Ne.symm ne⟩
  simpa [Hit] using memory_iff h a b

def liftSplit (p : Rat) : Obelisk.Pt Rat Unit :=
  ⟨1-p*p, (), 1-(1-p)*(1-p)⟩

theorem departure (p : Rat) :
    (liftSplit p).r - (1 - (liftSplit p).h) = 2*p*(1-p) := by
  simp only [liftSplit]
  grind

theorem balance (p : Rat) :
    2*((liftSplit p).r - (1 - (liftSplit p).h)) + (2*p-1)*(2*p-1) = 1 := by
  rw [departure]
  grind

theorem halfCell : Obelisk.IsCell (liftSplit (1/2)) := by
  simp only [liftSplit,Obelisk.IsCell,Obelisk.IsExteriorSite,
    Obelisk.TwoSetpointAdmissible,Obelisk.InCone,Obelisk.radialSetpoint,Obelisk.verticalSetpoint]
  decide +kernel
#print axioms futureCuts
#print axioms departure
#print axioms balance
#print axioms halfCell
