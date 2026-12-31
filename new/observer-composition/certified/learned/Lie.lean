import Std
set_option autoImplicit false

namespace Proposal

def distance (x y : Bool) : Nat := (x ^^ y).toNat

-- On a common prefix on which neither side has lied, two successive
-- questions can never force distinction. Their second questions may depend
-- arbitrarily on the first response.
theorem twoMore (u v : Bool) (a b : Bool → Bool) :
    ∃ x y, distance u x + distance (a x) y ≤ 1 ∧
           distance v x + distance (b x) y ≤ 1 := by
  refine ⟨v, a v, ?_, ?_⟩
  · cases u <;> cases v <;> simp [distance]
  · have h : ∀ x y, distance x y ≤ 1 := by decide
    simpa [show distance v v = 0 by cases v <;> decide] using h (b v) (a v)

-- Empty detected support. Under one lie a rival has one true bit and has
-- spent its lie. The sum row then answers one twice.
theorem zeroPrefix : ∀ (rival x y : Bool),
    rival.toNat + distance rival x + distance rival y ≤ 1 →
    ((!x || !y) = true ↔ rival = false) := by decide

-- Singleton observed support. The observed coordinate was one. Two
-- subsequent responses on it must both be zero to accept. Other coordinates
-- are all observed zero, and n counts their true ones.
theorem onePrefix (n : Nat) (r x y : Bool)
    (bound : n + distance r true + distance r x + distance r y ≤ 1) :
    (x = false ∧ y = false) ↔ n = 0 ∧ r = false := by
  cases r <;> cases x <;> cases y <;> simp [distance] at * <;> omega

#print axioms twoMore
#print axioms zeroPrefix
#print axioms onePrefix
end Proposal
