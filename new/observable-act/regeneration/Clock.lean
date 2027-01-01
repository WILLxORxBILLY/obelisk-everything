import Std
namespace Snapshot
-- At an even distance let x be half the current height, y the next even sample.
-- A change upward by one is a certificate of zero updates at both positions.
theorem anchor (j x y : Nat)
 (above : j ≤ x) (admit : y = j+1 ∨ y ≤ x) (rise : y = x+1) :
 x = j ∧ y = j+1 := by omega
theorem resolve (x m y : Nat)
 (a : m=2*x+1 ∨ 2*x=m+1) (b : m=2*y+1 ∨ 2*y=m+1) :
 (x%2=y%2 ↔ x=y) ∧
 (x%2≠y%2 ∧ m/2%2=x%2 ↔ y=x+1) ∧
 (x%2≠y%2 ∧ m/2%2≠x%2 ↔ x=y+1) := by omega
-- The potential x-j is the exact number of probes before the last pair.
theorem budget (j x y : Nat) (above : j+1 ≤ y) (step : x=y ∨ x=y+1) :
 x-j = (if x=y then 1 else 2) + (y-(j+1)) := by split <;> omega
theorem radius (k j drops : Nat) (ledger : k=j+drops) :
 2*j+2 ≤ 2*k+2 ∧ 1+j+drops+2=k+3 := by omega
#print axioms anchor
#print axioms resolve
#print axioms budget
#print axioms radius
end Snapshot
