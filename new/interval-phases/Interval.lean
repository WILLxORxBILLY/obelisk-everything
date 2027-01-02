import Std
namespace Interval

-- A hit at i and a return at j spend j-i slots in the second memory state.
theorem no_alias (n i j : Nat) (hi : i < j) (hj : j < n) :
    0 < j-i ∧ j-i < n ∧ (j-i)%n = j-i := by
  have h : j-i < n := by omega
  rw [Nat.mod_eq_of_lt h]
  omega

theorem isolate (a b : Int) (sum : a + b = 0) (z : b = 0) : a = 0 := by omega

-- Gap two for four reports. Count sector ones in the half-open interval.
def one (r i : Nat) : Nat := if r.testBit (3-i) then 1 else 0
def sig (r i : Nat) := (one r i,one r (i+2),one r i + one r (i+1))
theorem example_collision : sig 0 0 = sig 0 1 ∧ sig 3 0 ≠ sig 3 1 := by decide +kernel

-- Integer cross products of the two Haar bounds.
theorem constants : 7200 * 2^(3*12-4) = 30923764531200 ∧
    14400 * 2^(3*13-4) = 494780232499200 := by decide +kernel

-- A sum of paired losses on a strict majority exceeds the allowed success mass.
theorem gap (a k t scale : Nat)
    (majority : a < 2*k) (upper : 2*t ≤ a*scale) :
    2*t + scale ≤ 2*(k*scale) := by
  have h := Nat.mul_le_mul_right scale (show a + 1 ≤ 2*k by omega)
  rw [Nat.add_mul, Nat.one_mul, Nat.mul_assoc] at h
  omega

#print axioms no_alias
#print axioms isolate
#print axioms example_collision
#print axioms constants
#print axioms gap
end Interval
