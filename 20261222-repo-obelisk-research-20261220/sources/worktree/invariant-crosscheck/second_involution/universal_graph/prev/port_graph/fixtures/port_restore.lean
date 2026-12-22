import Obelisk
namespace PortRestore
def H (_ _ x : Bool) := x
theorem port : Obelisk.One.Axiom H := by
  apply (Obelisk.One.axiom_iff H).mpr
  unfold Obelisk.One.Law Obelisk.One.atPair Obelisk.One.s H Obelisk.One.pull Obelisk.One.push
  intro a b c ab ac f g hf hg p q hp hq x y z
  have bc : b = c := by cases a <;> cases b <;> cases c <;> simp_all
  simp only [show (fun x : Bool => x) = id from rfl, ite_self] at hf hg
  rcases hf with hf | hf <;> rcases hg with hg | hg <;> subst f <;> subst g <;> simp [bc, Obelisk.One.s, show (fun x : Bool => x) = id from rfl]
#print axioms port
end PortRestore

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

#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms Seed.both

theorem port_with_failed_restoration :
    (∃ H : Obelisk.One.Op Bool, Obelisk.One.Axiom H) ∧
    RestorationNecessity.B false true = true ∧ ¬ RestorationNecessity.Criterion :=
  ⟨⟨PortRestore.H, PortRestore.port⟩, rfl, RestorationNecessity.notCriterion⟩
#print axioms port_with_failed_restoration
