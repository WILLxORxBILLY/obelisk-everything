import Std
namespace Echo
-- On off-sheet Pauli grades: low bit for grade partner, high bit for sign.
-- R maps (0,0) to (1,0) and (1,0) to (0,1). The Pauli nuisance is a sign.
def pulse (t b : Bool) (x : Bool × Bool) : Bool × Bool :=
    (x.1 ^^ t, x.2 ^^ b ^^ (t && x.1))
theorem same (t b x s : Bool) :
    pulse t b (pulse t b (x,s)) = (x,s ^^ t) := by
  revert t b x s
  decide +kernel
theorem drift (t b z x s : Bool) :
    pulse t (b ^^ z) (pulse t b (x,s)) = (x,s ^^ t ^^ z) := by
  revert t b z x s
  decide +kernel
theorem twirl (t b x s : Bool) :
    (pulse t b (x,s)).1 = (pulse t (!b) (x,s)).1 ∧
    (pulse t b (x,s)).2 ≠ (pulse t (!b) (x,s)).2 := by
  revert t b x s
  decide +kernel
-- Two uniform flip bits, expressed as initial flip and relative drift.
theorem fresh (a d : Bool) : (a ^^ (a ^^ d)) = d := by
  revert a d
  decide +kernel
-- Multiply by 2 to avoid rationals. A weight 2 min is blind.
theorem price (p q : Nat) :
    2*min p q + 2*(p+q-2*min p q) = 2*max p q := by omega
#print axioms same
#print axioms drift
#print axioms twirl
#print axioms fresh
#print axioms price
end Echo
