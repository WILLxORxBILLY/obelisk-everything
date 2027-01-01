import Std
namespace Free

/-- Opening the interface lets a helper absorb a changed common factor. -/
theorem repair (p w h : Bool) :
    (((w ^^ h) && p) ^^ (h && p)) = (w && p) := by
  cases p <;> cases w <;> cases h <;> rfl

/-- A new product of wires agreeing outside U also agrees outside U
    with the representative selected by the finite quotient check. -/
theorem multiply {X : Type} (U : X → Prop) (f g a b c : X → Bool)
    (ha : ∀ x, ¬ U x → f x = a x)
    (hb : ∀ x, ¬ U x → g x = b x)
    (hc : ∀ x, ¬ U x → (a x && b x) = c x) :
    ∀ x, ¬ U x → (f x && g x) = c x := by
  intro x hx
  rw [ha x hx, hb x hx, hc x hx]

/-- Two keys can share a delta code exactly when all response differences
    equal the difference between their identity words. -/
theorem aliasKey (y z i j : Bool) :
    (y ^^ i = z ^^ j) ↔ (y ^^ z = i ^^ j) := by
  cases y <;> cases z <;> cases i <;> cases j <;> decide
end Free
#print axioms Free.repair
#print axioms Free.multiply
#print axioms Free.aliasKey
