import Std
namespace Access
-- For sqrt 2 = a/b in lowest terms the squares disagree modulo four.
theorem modFour (a b : Nat) (ha : a < 4) (hb : b < 4)
    (odd : a%2 = 1 ∨ b%2 = 1) : (a*a)%4 ≠ (2*b*b)%4 := by
  have ax : a=0 ∨ a=1 ∨ a=2 ∨ a=3 := by omega
  have bx : b=0 ∨ b=1 ∨ b=2 ∨ b=3 := by omega
  rcases ax with h|h|h|h <;> rcases bx with j|j|j|j <;> subst a <;> subst b <;> revert odd <;> decide
theorem obstruction (a b : Nat) (odd : a%2 = 1 ∨ b%2 = 1) : a*a ≠ 2*b*b := by
  intro eq
  have h := modFour (a%4) (b%4) (by omega) (by omega) (by omega)
  apply h
  have e := congrArg (fun m : Nat => m%4) eq
  simp only [Nat.mul_mod, Nat.mod_mod] at e ⊢
  exact e
theorem serial (jobs shots : Nat) (h : shots ≤ 100) (done : 2048 ≤ jobs*shots) :
    21 ≤ jobs := by
  have t := Nat.mul_le_mul_left jobs h
  omega
theorem blocks (jobs : Nat) (h : 2048 ≤ jobs*128) : 16 ≤ jobs := by omega
theorem lower (n : Nat) (h : n ≤ 15) : n*128 < 2048 := by omega
end Access
#print axioms Access.obstruction
#print axioms Access.serial
#print axioms Access.blocks
#print axioms Access.lower
