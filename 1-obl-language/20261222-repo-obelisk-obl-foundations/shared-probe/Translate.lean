import Origin
/-! A conditional extension to completed profiles. B.law is part of the
input here. This extension cannot establish physical availability. -/
set_option autoImplicit false
namespace Response.Algebra
variable {W : Type} (B : Algebra W)
def trial (d p q x : W) := xor (B.test x p) (B.test (B.join x d) q)
def Balanced (f : W → Bool) :=
  ∃ flip : W → W, (∀ x, flip (flip x) = x) ∧ ∀ x, f (flip x) = !(f x)

theorem different_settings {d : W} (live : B.Active d) (x : W) : B.join x d ≠ x := by
  obtain ⟨t,h⟩ := live
  intro e
  have z := B.law x d t
  rw [e,h] at z
  revert z; cases B.test x t <;> decide

theorem constant_on_match (d p x : W) : B.trial d p p x = B.test d p := by
  rw [trial,B.law]
  cases B.test x p <;> cases B.test d p <;> rfl

/-- Unequal probes are characterized by a pairing of the settings
that reverses the answer. On a finite space this gives exact balance. -/
theorem balanced_iff (d p q : W) : Balanced (B.trial d p q) ↔ p ≠ q := by
  constructor
  · rintro ⟨f,_,h⟩ rfl
    have e := h p
    rw [B.constant_on_match,B.constant_on_match] at e
    revert e; cases B.test d p <;> decide
  · intro ne
    obtain ⟨z,diff⟩ : ∃ z, B.test z p ≠ B.test z q := by
      apply Classical.byContradiction
      intro h
      apply ne
      apply B.sep
      intro t
      rw [B.sym p,B.sym q]
      exact Classical.byContradiction (fun no => h ⟨t,no⟩)
    refine ⟨fun x => B.join x z,fun x => B.cancel x z,?_⟩
    intro x
    simp only [trial,B.law]
    revert diff
    cases B.test z p <;> cases B.test z q <;> cases B.test d q <;>
      cases B.test x p <;> cases B.test x q <;> decide
end Response.Algebra
#print axioms Response.Algebra.different_settings
#print axioms Response.Algebra.constant_on_match
#print axioms Response.Algebra.balanced_iff
