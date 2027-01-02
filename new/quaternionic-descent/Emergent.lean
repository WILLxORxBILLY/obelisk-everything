import Std

namespace HiddenAnchor

-- Common integer scale n for the two largest eigenvalues a,b,
-- first eigenvalue deficit t and echo score g. The last hypothesis
-- is the weighted two-eigenvalue upper bound for m=15 and d=16.
theorem echoBound (a b t g n : Int) (top : 16*(a+t)=15*n)
    (second : 240*b ≤ n+480*t) (score : 256*g ≤ 15*(15*a+b)) :
    256*g + 195*t ≤ 211*n := by omega

theorem sharp (a b t g n : Int) (top : 16*(a+t)=15*n)
    (second : 240*b ≤ n+480*t) (score : 256*g ≤ 15*(15*a+b))
    (deficit : 0 ≤ t) (hit : 211*n ≤ 256*g) :
    t=0 ∧ 240*b=n ∧ 256*g=211*n := by omega

theorem smaller (m : Nat) (h : m ≤ 14) : m*m < 211 := by
  have p := Nat.mul_le_mul h h
  omega

theorem allPass :
    20*211^16 < 256^16 ∧ 256^15 < 20*211^15 := by decide

-- Strict growth up to full support. At depth m-2 the remaining
-- codimension is at most one, enough for a traceless obstruction.
theorem depth (r : Nat → Nat) (m : Nat) (start : 1 ≤ r 0)
    (grow : ∀ i, min m (r i + 1) ≤ r (i+1)) :
    m ≤ r (m-2) + 1 := by
  have aux : ∀ j, min m (j+1) ≤ r j := by
    intro j
    induction j with
    | zero => omega
    | succ j ih => have a := grow j; omega
  have h := aux (m-2)
  omega

#print axioms echoBound
#print axioms sharp
#print axioms smaller
#print axioms allPass
#print axioms depth
end HiddenAnchor
