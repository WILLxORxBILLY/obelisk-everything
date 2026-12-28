import Obelisk
import ObeliskV6.Analysis.Information.Pair
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Cube.codegree
#print axioms Cube.signedEstimate
theorem twoSigns : ¬ (∃ decode : {y : Unit // ∃ _x : Bool, () = y} → Bool,
    ∀ x : Bool, decode ⟨(),x,rfl⟩ = x) := by
  intro hd
  have h := (Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ()) id).mp hd
  exact Bool.false_ne_true (h false true rfl)
#print axioms twoSigns
