import Obelisk
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
namespace RestorationNecessity
def B (x y : Bool) := x != y
def Match (x y : Bool) (S : Bool → Prop) :=
  (∀ a, S a → B a ≠ B y) ∧
  ∀ t, B x t = false → ((∀ a, S a → B a t = true) ↔ B y t = true)
def Criterion := ∀ x y, B x y = true →
  (∃ S, Match x y S ∧ ∃ z, S z) ∧
  ∀ S, Match x y S → (∃ z, S z) → ∀ t, B x t = true →
    ¬ ((∀ a, S a → B a t = true) ↔ B y t = true)
theorem bare : (∀ x, B x x = false) ∧ (∀ x y, B x y = B y x) ∧ B false true = true := by decide
theorem noRival : ¬ ∃ S, Match false true S ∧ ∃ z, S z := by
  rintro ⟨S, h, z, hz⟩
  have ne := h.1 z hz
  cases z with
  | false =>
    have q := (h.2 false rfl).mpr rfl
    have bad := q false hz
    cases bad
  | true => exact ne rfl

theorem notCriterion : ¬ Criterion := by
  intro h
  exact noRival ((h false true rfl).1)
#print axioms bare
#print axioms noRival
#print axioms notCriterion
end RestorationNecessity
