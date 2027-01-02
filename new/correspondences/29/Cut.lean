import Std
namespace Shared
open Lean.Grind

-- The signed minors work over any commutative ring, including polynomial rings.
theorem syzygy {R : Type} [CommRing R] (a b c d e f : R) :
    a*(b*f-c*e)+b*(c*d-a*f)+c*(a*e-b*d)=0 ∧
    d*(b*f-c*e)+e*(c*d-a*f)+f*(a*e-b*d)=0 := by
  constructor <;> grind

def width : Nat → Nat
  | 0 => 1
  | 1 => 3
  | 2 => 9
  | 3 => 26
  | k + 4 => 64 * 2^k

theorem strict (n : Nat) : width (n+3) < 3^(n+3) := by
  cases n with
  | zero => decide
  | succ k =>
    change 64 * 2^k < 3^(k+4)
    induction k with
    | zero => decide
    | succ j ih =>
      rw [Nat.pow_succ, ← Nat.mul_assoc, Nat.succ_add, Nat.pow_succ 3]
      omega

theorem exact (n : Nat) : width n = 3^n ↔ n ≤ 2 := by
  match n with
  | 0 | 1 | 2 => decide
  | k+3 =>
    have := strict k
    omega

-- A bit swap on three wires is a product of two conjugate transpositions.
theorem orientation {R : Type} [CommRing R] (d : R) (involution : d*d=1)
    (h : (1:R) ≠ -1) : d*d ≠ -1 := by
  rw [involution]
  exact h
#print axioms syzygy
#print axioms strict
#print axioms exact
#print axioms orientation
end Shared
