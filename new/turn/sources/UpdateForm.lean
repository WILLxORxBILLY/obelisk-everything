import Init
set_option autoImplicit false
/-!
Section 14g of NEW-RESULTS.md, for every space.  Same style as
`obl-a1-a2-derivation/Boundary.lean` (Boundary.rigidity).

An update of target x by actor a, built in the closed grammar from the two anchored leaves
x and a, takes each leaf with a coefficient that is a law about the pair.  Such laws depend on
x only through the comparison b x = B(a, x) (the leaves reduce to 0 and the comparison, D3,
F3, F2).  So the coefficient of x is alpha (b x) and the coefficient of a is beta (b x), for
some alpha beta : Bool -> Bool, and the update is
    F x = (alpha (b x) ? x : 0) + (beta (b x) ? a : 0).
`addA z` stands for z + a and `zero` for the zero profile.

Hypotheses, all from the frame:
  * the actor is not zero: addA zero ≠ zero, and adding it moves every profile: addA z ≠ z;
  * b is unchanged by adding the actor (self-silence): b (addA z) = b z;
  * b zero = false;
  * the actor is visible (some positive comparison): ∃ z, b z = true.
Requirements: erase nothing (F one-to-one, F15) and neither stays neither (F zero = zero, F6).
Conclusion: F is the identity or the turn.
-/
namespace UpdateForm
variable {V : Type}

def upd (addA : V → V) (zero : V) (b : V → Bool) (alpha beta : Bool → Bool) (x : V) : V :=
  if alpha (b x) then (if beta (b x) then addA x else x)
  else (if beta (b x) then addA zero else zero)

theorem identity_or_turn (addA : V → V) (zero : V) (b : V → Bool) (alpha beta : Bool → Bool)
    (moves : ∀ z, addA z ≠ z)
    (silent : ∀ z, b (addA z) = b z)
    (bzero : b zero = false)
    (visible : ∃ z, b z = true)
    (inj : ∀ x y, upd addA zero b alpha beta x = upd addA zero b alpha beta y → x = y)
    (keep0 : upd addA zero b alpha beta zero = zero) :
    (∀ x, upd addA zero b alpha beta x = x) ∨
    (∀ x, upd addA zero b alpha beta x = (if b x then addA x else x)) := by
  obtain ⟨z, hz⟩ := visible
  have sa : b (addA zero) = false := by rw [silent, bzero]
  have sz : b (addA z) = true := by rw [silent, hz]
  -- the coefficient of x must be 1 on silent targets: else zero and addA zero collide
  have a0 : alpha false = true := by
    cases h : alpha false
    · exfalso
      have e := inj zero (addA zero) (by simp [upd, bzero, sa, h])
      exact moves zero e.symm
    · rfl
  -- and on positive targets: else z and addA z collide
  have a1 : alpha true = true := by
    cases h : alpha true
    · exfalso
      have e := inj z (addA z) (by simp [upd, hz, sz, h])
      exact moves z e.symm
    · rfl
  -- neither stays neither: no actor added on silent targets
  have b0 : beta false = false := by
    cases h : beta false
    · rfl
    · exfalso
      have k := keep0
      simp [upd, bzero, a0, h] at k
      exact moves zero k
  cases h1 : beta true
  · left
    intro x
    cases hx : b x <;> simp [upd, hx, a0, a1, b0, h1]
  · right
    intro x
    cases hx : b x <;> simp [upd, hx, a0, a1, b0, h1]
end UpdateForm
#print axioms UpdateForm.identity_or_turn
