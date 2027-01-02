import Std
namespace TrackT.Composite

-- The residual width after the unit high pivots and the slow comparisons.
theorem residual (fast slow eta : Nat) (h : eta ≤ fast) (s : 1 ≤ slow) :
    (fast + slow - 1) - ((fast-eta)+(slow-1)) = eta ∧
    (fast + slow) - ((fast-eta)+(slow-1)) = eta+1 := by omega

-- A higher term cannot cancel the leading valuation of Z_d.
theorem leading (m j d : Nat) (h : d < j) (hj : j < m) :
    m-1-d < 2*j-2*d+(m-1-j) := by omega

-- Sign summation in one variable. Even powers carry at least two extra
-- units in the exponent of the local parameter. The odd ones gain one.
theorem signCost (b d v : Nat) (h : 2 ≤ v) :
    2*b + 2*b*d ≤ b*(2*d+v) := by
  have e := Nat.mul_le_mul_left b h
  rw [Nat.mul_add, Nat.mul_left_comm b 2, ← Nat.mul_assoc 2 b d]
  omega

-- Clearing a digit by a pivot that was found at an earlier digit.
theorem pivot (j e x y : Nat) (le : e ≤ j) :
    2^j*x + 2^(j-e)*(2^e*y) = 2^j*(x+y) := by
  rw [← Nat.mul_assoc, ← Nat.pow_add, Nat.sub_add_cancel le, Nat.mul_add]

theorem dyadicGains (m k : Nat) (hm : 2 ≤ m) (hk : k+1 = 2*m) :
    k*k + (m-1) + (m-1) + 1 = (2*m)*k := by
  rw [← hk, Nat.add_mul, Nat.one_mul]
  omega

#print axioms residual
#print axioms leading
#print axioms signCost
#print axioms pivot
#print axioms dyadicGains
end TrackT.Composite
