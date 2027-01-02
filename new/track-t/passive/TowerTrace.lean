import Std

namespace TrackT.TowerTrace

-- The cube implication works without any diagonalization hypothesis.
theorem noFixed {α : Type} (T : α → α) (zero : α)
    (square : ∀ x, T (T x) = zero) {w : α} (fixed : T w = w) : w = zero := by
  simpa only [fixed] using square w

-- Conditional degree cutoff from the full smaller divisor.
theorem enough (p Q : Nat) (gap : 3*Q < p) (odd : Q % 2 = 1) :
    3*(Q/2) < p/2 := by omega

-- The two mixed corrections close once the baseline is zero.
theorem returnKills {α β : Type} (zeroA : α) (zeroB : β)
    (P : β → α) (Q : α → β) (pres : P zeroB = zeroA)
    {x : α} {y : β} (admit : Q (P y) = zeroB)
    (first : x = P y) (second : y = Q x) : x = zeroA ∧ y = zeroB := by
  have h : y = zeroB := by rw [second,first,admit]
  exact ⟨first.trans ((congrArg P h).trans pres),h⟩

theorem precision (a : Nat) : (a+1)+(a+4) < 2*a+6 ∧
    (2*a+6)+a = 3*a+6 := by omega

def ordinary : Array Nat := #[337,241,379,322,29,206,371,90,92]
def weighted : Array Nat := #[258,166,332,403,477,232,73,306,150]
def dual (A : Array Nat) (w : Nat) : Nat :=
  (List.range 9).foldl (fun acc i =>
    acc ^^^ ((((List.range 9).filter (fun j => (A[i]! &&& w).testBit j)).length % 2) * 2^i)) w

set_option maxHeartbeats 2000000 in
theorem collision : dual ordinary 46 = 0 ∧ dual weighted 46 = 101 := by
  decide +kernel

#print axioms noFixed
#print axioms enough
#print axioms returnKills
#print axioms precision
#print axioms collision
end TrackT.TowerTrace
