import Obelisk.Recovery
set_option autoImplicit false

namespace Continuations
variable {X A Y R : Type}
-- The alphabet and observable are supplied. Words act in chronological order.
def profile (step : X → A → X) (observe : X → Y) (x : X) (w : List A) : Y :=
  observe (w.foldl step x)

def advance (p : List A → Y) (a : A) (w : List A) := p (a :: w)

theorem now (step : X → A → X) (observe : X → Y) (x : X) :
    profile step observe x [] = observe x := rfl

theorem next (step : X → A → X) (observe : X → Y) (x : X) (a : A) :
    profile step observe (step x a) = advance (profile step observe x) a := rfl

theorem minimum (step : X → A → X) (observe : X → Y) (read : X → R) :
    (∃ d : {r // ∃ x, read x = r} → List A → Y,
      ∀ x, d ⟨read x,x,rfl⟩ = profile step observe x) ↔
    (∀ x y, read x = read y → ∀ w, profile step observe x w = profile step observe y w) := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro h x y eq w
    exact congrFun (h x y eq) w
  · intro h x y eq
    exact funext (h x y eq)

theorem sufficient (step : X → A → X) (observe : X → Y) :
    ∃ d : {r // ∃ x, profile step observe x = r} → List A → Y,
      ∀ x, d ⟨profile step observe x,x,rfl⟩ = profile step observe x := by
  apply (minimum step observe (profile step observe)).mpr
  intro x y h w
  exact congrFun h w

theorem past_limit (step : X → A → X) (observe : X → Y) (past : X → R)
    (x y : X) (same : profile step observe x = profile step observe y)
    (diff : past x ≠ past y) :
    ¬ ∃ d : {r // ∃ z, profile step observe z = r} → R,
      ∀ z, d ⟨profile step observe z,z,rfl⟩ = past z := by
  intro h
  exact diff ((Obelisk.recovery_iff_constant_on_fibres (profile step observe) past).mp h x y same)

#print axioms now
#print axioms next
#print axioms minimum
#print axioms sufficient
#print axioms past_limit
end Continuations
