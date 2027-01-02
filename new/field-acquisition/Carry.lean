import Std
namespace Carry

theorem omission {X : Type} (g h U : X → X) (invol : ∀ x, g (g x) = x)
    (transport : ∀ x, U (g x) = h (U x)) (x s : X) (ideal : U (g x) = s) :
    U x = h s ∧ h (U x) = s := by
  constructor
  · rw [← ideal, ← transport, invol]
  · rw [← transport, ideal]

theorem pairClean (active orth : Bool) (h : orth = false) :
    (active ^^ (active ^^ (orth && active))) = false := by
  subst orth
  cases active <;> decide

theorem separate (saved original error₁ error₂ : Bool)
    (ok : saved = original) (diff : (error₁ ^^ error₂) = true) :
    (saved ^^ (original ^^ error₁)) = error₁ ∧
    (saved ^^ (original ^^ error₂)) ≠ error₁ := by
  subst saved
  revert diff
  cases original <;> cases error₁ <;> cases error₂ <;> decide

theorem patch (answer residual : Bool) :
    ((answer ^^ residual) ^^ residual) = answer := by
  cases answer <;> cases residual <;> decide

#print axioms omission
#print axioms pairClean
#print axioms separate
#print axioms patch
end Carry
