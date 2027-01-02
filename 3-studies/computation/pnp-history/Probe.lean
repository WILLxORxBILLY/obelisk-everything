import Obelisk
namespace History
-- A table coefficient isolates itself once all strict subterms vanish.
theorem noSeparator {X : Type} (weight : X → Nat) (d : Nat)
    (cheap : X → Prop) (P c : X → Bool)
    (realize : ∀ x, weight x ≤ d → cheap x)
    (vanish : ∀ x, cheap x → P x = false)
    (tri : ∀ x, (∀ y, weight y < weight x → c y = false) → P x = c x)
    (limit : ∀ x, d < weight x → c x = false) : ∀ x, c x = false := by
  have key : ∀ n : Nat, ∀ x, weight x = n → c x = false := by
    intro n
    induction n using Nat.strongRecOn with
    | ind n ih =>
      intro x eq
      cases Nat.lt_or_ge d (weight x) with
      | inl h => exact limit x h
      | inr h =>
        have small : ∀ y, weight y < weight x → c y = false := by
          intro y hy
          exact ih (weight y) (eq ▸ hy) y rfl
        exact (tri x small).symm.trans (vanish x (realize x h))
  exact fun x => key (weight x) x rfl
theorem collision {X R : Type} (r : X → R) (goal : X → Bool)
    (x y : X) (same : r x = r y) (diff : goal x ≠ goal y) :
    ¬ ∃ d : {a // ∃ z, r z = a} → Bool, ∀ z, d ⟨r z,z,rfl⟩ = goal z := by
  intro h
  exact diff ((Obelisk.recovery_iff_constant_on_fibres r goal).mp h x y same)
#print axioms noSeparator
#print axioms collision
end History
