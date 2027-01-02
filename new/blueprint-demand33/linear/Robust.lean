import Std
namespace Robust33

theorem split (h n y b c : Nat) (hy : y ≤ n) :
    (h*y+(n-y)+b)+(h*(n-y)+y+c)=(h+1)*n+(b+c) := by
  have H : h*(n-y)=h*n-h*y := Nat.mul_sub _ _ _
  have L := Nat.mul_le_mul_left h hy
  rw [H,Nat.add_mul,Nat.one_mul]
  omega

theorem largeEnough (n : Nat) : 4*(24+n)+13 ≤ 2^(6+1+n) := by
  induction n with
  | zero => decide
  | succ k ih =>
    rw [Nat.add_succ (6+1) k, Nat.pow_succ]
    omega

theorem oneHotControl (p b lie : Bool) :
  ((p ^^ (b && lie)) ^^ (b && lie)) = p := by
  cases p <;> cases b <;> cases lie <;> rfl

theorem price : 231*12 > 2^11 ∧ 231*13 ≤ 2^12 ∧
    1848*15 > 2^14 ∧ 1848*16 ≤ 2^15 ∧
    512*13 > 2^12 ∧ 512*14 ≤ 2^13 ∧
    4096*17 > 2^16 ∧ 4096*18 ≤ 2^17 := by decide

#print axioms split
#print axioms largeEnough
#print axioms oneHotControl
#print axioms price
end Robust33
