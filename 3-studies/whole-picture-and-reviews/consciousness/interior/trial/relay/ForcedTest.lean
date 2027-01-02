import Privilege
namespace Privilege
open LocalTest
variable {X : Type} (m : X → X → X)
local infixl:70 " ⋆ " => m
def test (a b c : X) := Can (a ⋆ b) (b ⋆ a) c

-- No group-size, symmetry, or label-permutation hypothesis.
theorem atLeastOne (a b c e : X)
    (assoc : ∀ x y z, x ⋆ y ⋆ z = x ⋆ (y ⋆ z))
    (unit : ∀ x, e ⋆ x = x)
    (cancel : ∀ x y z, x ⋆ z = y ⋆ z → x = y)
    (repeatA : a ⋆ a ≠ e) (repeatB : b ⋆ b ≠ e) (repeatC : c ⋆ c ≠ e)
    (rightA : b ⋆ (a ⋆ a) ≠ b)
    (order : a ⋆ b ≠ b ⋆ a)
    (abc : a ⋆ b ⋆ c ≠ e) (acb : a ⋆ c ⋆ b ≠ e) :
    test m a b c ∨ test m a c b ∨ test m b c a := by
  by_cases h : test m a b c
  · exact .inl h
  by_cases k : test m a c b
  · exact .inr (.inl k)
  have left (x y : X) (r : x ⋆ x ≠ e) : x ⋆ x ⋆ y ≠ y :=
    fun eq => r (cancel _ _ _ (eq.trans (unit y).symm))
  right; right
  unfold test Can
  rw [criterion]
  rcases path m a b c assoc (left a b repeatA) rightA order h k with
    ⟨ba,ac,_,_⟩|⟨ca,ab,_,_⟩
  · constructor
    · intro bc
      apply left b c repeatB
      rw [assoc,bc,ba]
    · intro cb
      apply abc
      apply cancel _ _ b
      rw [assoc (a ⋆ b) c b,cb,assoc,ba,ac,unit]
  · constructor
    · intro bc
      apply acb
      apply cancel _ _ c
      rw [assoc (a ⋆ c) b c,bc,assoc,ca,ab,unit]
    · intro cb
      apply left c b repeatC
      rw [assoc,cb,ca]

-- Decide only the success of the test from the bare comparison structure.
-- No condition on how the hidden histories themselves transform.
theorem allIfVisible (a b c : X)
    (one : test m a b c ∨ test m a c b ∨ test m b c a)
    (q : Query)
    (ab : test m a b c ↔ holds (triple 1 2 3) q)
    (ac : test m a c b ↔ holds (triple 1 3 2) q)
    (bc : test m b c a ↔ holds (triple 2 3 1) q) :
    test m a b c ∧ test m a c b ∧ test m b c a := by
  have h := samePairs q
  have u := ab.trans (h.1.trans ac.symm)
  have v := ab.trans (h.2.1.trans bc.symm)
  have t : test m a b c := one.elim id (fun p => p.elim u.mpr v.mpr)
  exact ⟨t,u.mp t,v.mp t⟩
#print axioms atLeastOne
#print axioms allIfVisible
end Privilege
