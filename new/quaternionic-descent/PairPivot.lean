import Std
/- Each half is coordinatized by its first four nonzero singulars.
   Grades are bit masks and the fifth vertex is 15. -/
namespace PairPivot
def edge (x : Nat) : Bool := [3,5,6,7,9,10,11,12,13,14].contains x
def fiber (g : Nat) := (List.range 16).filter (fun x => edge x && edge (x ^^^ g))
def common (g k : Nat) := (fiber g).filter (fun x => edge (x ^^^ k))

set_option maxHeartbeats 2000000
set_option maxRecDepth 4096

theorem size : (List.range 16).all (fun g =>
    (fiber g).length == (if g == 0 then 10 else 6)) = true := by decide
theorem triple : (List.range 16).all (fun g =>
    (List.range 16).all (fun k => 3 ≤ (common g k).length)) = true := by decide
theorem sharp : (common 1 2).length = 3 := by decide

-- Cancellation in any associative operation with identity. Signs have
-- been incorporated into the chosen representatives of the six entries.
theorem pasch {G : Type} (m : G → G → G) (one : G)
    (assoc : ∀ x y z, m (m x y) z = m x (m y z))
    (unit : ∀ x, m one x = x)
    (x y z u v t : G) (sq : m t t = one)
    (h₁ : x = m u t) (h₂ : y = m t v) (h₃ : m u v = z) :
    m x y = z := by
  rw [h₁, h₂, assoc, ← assoc t t, sq, unit, h₃]

#print axioms size
#print axioms triple
#print axioms sharp
#print axioms pasch
end PairPivot
