import Std
namespace Window
def span (k n d b : Nat) := (k+n-b)-(k-d)
theorem envelope (k n d b : Nat) (h : b ≤ d) :
  span k n d b = min (k+n-b) (n+(d-b)) := by unfold span; omega
theorem attained (k n d b : Nat) (h : b ≤ d) (late : d ≤ k) :
  span k n d b = n+(d-b) := by unfold span; omega
theorem price (k n d b : Nat) (hd : 2*b ≤ d) :
  d ≤ 2*(d-b) ∧ span k n d b ≤ n+(d-b) := by unfold span; omega
-- Bounds from any simultaneous lower/upper event cuts.
theorem anyWindow (k n d b x y : Nat) (l : k ≤ x+d)
 (h : y ≤ k+n-b) : y-x ≤ span k n d b := by unfold span; omega
#print axioms envelope
#print axioms attained
#print axioms price
#print axioms anyWindow
end Window
