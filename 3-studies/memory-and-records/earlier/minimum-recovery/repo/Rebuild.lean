import ObeliskV6.Bridges.FormBoundary

namespace Rebuild
open Obelisk ObeliskV6.Bridges.FormBoundary
open ObeliskV6.Forms.BinaryForm ObeliskV6.Forms.BinaryForm.Form
variable {Θ : Type}

/-- Recover the exact statement of FormBoundary.interface_iff. -/
theorem interface (p : Pt Rat Θ) (x z : Rat) (hv : Reads p x z) :
    OnLateralInterface p ↔
      0 ≤ p.h ∧ p.h ≤ 1 ∧ (remainderAt p x z).det = 0 ∧ ¬ (remainderAt p x z).IsZero := by
  have a := pointA_iff p x z hv
  have c := inCone_iff p x z hv
  have e := exterior_iff p x z hv
  rw [psd_iff] at c
  have t : (remainderAt p x z).t = (1 - p.h) / 2 := rfl
  simp only [InCone] at c
  simp only [OnLateralInterface, IsExteriorSite] at *
  grind

/-- Recover the exact statement of FormBoundary.interior_iff. -/
theorem interior (p : Pt Rat Θ) (x z : Rat) (hv : Reads p x z) :
    InInterior p ↔ 0 ≤ p.h ∧ (remainderAt p x z).PosDef := by
  have e := exterior_iff p x z hv
  have hr := hv.1
  have t : (remainderAt p x z).t = (1 - p.h) / 2 := rfl
  rw [posDef_iff]
  simp only [InInterior, IsExteriorSite] at *
  grind
end Rebuild

#print axioms Rebuild.interior
#print axioms Rebuild.interface
