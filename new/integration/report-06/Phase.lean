import Std
namespace Phase
-- Rational coefficient margins after multiplying by 1280.
theorem margin (p : Nat) : 9*p*10+128*p ≤ 240*p := by omega
theorem powerStep (q r e m : Nat) (hq : 4*e ≤ q)
    (step : m*q+2*q ≤ m*r+4*e) : (m+1)*q ≤ m*r := by
  rw [Nat.add_mul, Nat.one_mul]
  omega
theorem rankStep (d w z : Nat) (a : 2*d ≤ z+w) (b : 2*w ≤ z) :
    4*d ≤ 3*z := by omega
theorem guard (s i j : Bool) (h : s = i) (g : s = j) : i = j := h.symm.trans g
def route (hit pos : Bool) := (hit && pos, !hit && pos)
theorem recover : ∀ g i : Bool, ((route g i).1 || (route g i).2) = i := by decide
def signs (s t : Bool) := (s != t)
theorem cross : ∀ x y : Bool, signs (signs x y) y = x := by decide
theorem exponent (k : Nat) : 2*(k+1)-k = k+2 := by omega
theorem orthogonal (k : Nat) (pos : 0 < k) :
    (4*k-2)^2 < (4*k)^2 := by
  have h : 4*k-2 < 4*k := by omega
  exact Nat.pow_lt_pow_left h (by decide)
theorem gram : 2*7^6 < (8^6 : Nat) ∧ (8^4 : Nat) < 2*7^4 := by decide
theorem sumLeak (a b c : Nat) (eq : a+b = c) (ha : 2*a < c) : c ≤ 2*b := by omega
#print axioms margin
#print axioms powerStep
#print axioms rankStep
#print axioms guard
#print axioms recover
#print axioms cross
#print axioms exponent
#print axioms orthogonal
#print axioms gram
#print axioms sumLeak
end Phase
