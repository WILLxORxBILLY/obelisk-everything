import Obelisk
import Signing
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Cube.freq
#print axioms Cube.separate
#print axioms Cube.sharpSigned
theorem missedOrientation : ¬ (∃ decode : {y : Unit // ∃ _x : Bool, () = y} → Bool,
    ∀ x : Bool, decode ⟨(),x,rfl⟩ = x) := by
  intro hd
  have h := (Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ()) id).mp hd
  exact Bool.false_ne_true (h false true rfl)
#print axioms missedOrientation
