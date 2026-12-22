import Obelisk
namespace EightRows

def valid (a b c : Bool) : Prop := (a != b) = false ∧ (a != c) = false
instance (a b c : Bool) : Decidable (valid a b c) := inferInstanceAs (Decidable ((a != b) = false ∧ (a != c) = false))
theorem triangle_completions (a b c : Bool) (h : valid a b c) : (a = false ∧ b = false ∧ c = false) ∨ (a = true ∧ b = true ∧ c = true) := by
  cases a <;> cases b <;> cases c <;> simp_all [valid]
theorem repair : (¬ ∃ f : {y : Unit // ∃ _ : Bool, () = y} → Bool, ∀ b : Bool, f ⟨(), b, rfl⟩ = b) ∧ (∃ f : Bool → Bool, ∀ b, f b = b) := by
  refine ⟨fun h => ?_, id, fun _ => rfl⟩
  exact Bool.false_ne_true ((Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ()) id).mp h false true rfl)
#print axioms triangle_completions
#print axioms repair
#print axioms Obelisk.recovery_iff_constant_on_fibres
end EightRows
