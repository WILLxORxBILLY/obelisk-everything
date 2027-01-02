/-! Scratch, step 382: strength, when all links are alike. Core Lean.
n cells stand round a link. In a plane of equal triangles six are flat; what is missing is 6 - n.
1. `twelve` : three sides to a cell, two cells to a link, so what is missing in all is six times the Euler number.
2. `a_ne`, `b_ne` : for equal cells in space (cos = 1/3) and in four directions (cos = 1/4) no number of cells closes flat. a n = 3^n cos(n t), b n = 2^n * 2 cos(n t); a full turn would need a n = 3^n, b n = 2 * 2^n. -/
namespace Strength
theorem twelve (V E F deg : Int) (cells : 3 * F = 2 * E) (ends : deg = 2 * E) : 6 * V - deg = 6 * (V - E + F) := by omega
def a : Nat → Int | 0 => 1 | 1 => 1 | n+2 => 2 * a (n+1) - 9 * a n
def b : Nat → Int | 0 => 2 | 1 => 1 | n+2 => b (n+1) - 4 * b n
theorem a_mod : ∀ n, a (n+1) % 3 = 1 ∨ a (n+1) % 3 = 2
  | 0 => by simp [a]
  | n+1 => by have h := a_mod n; show (2 * a (n+1) - 9 * a n) % 3 = 1 ∨ (2 * a (n+1) - 9 * a n) % 3 = 2; omega
theorem b_mod : ∀ n, b (n+1) % 2 = 1
  | 0 => by simp [b]
  | n+1 => by have h := b_mod n; show (b (n+1) - 4 * b n) % 2 = 1; omega
theorem a_ne (n : Nat) : a (n+1) ≠ 3 ^ (n+1) := by have h := a_mod n; rw [Int.pow_succ]; omega
theorem b_ne (n : Nat) : b (n+1) ≠ 2 * 2 ^ (n+1) := by have h := b_mod n; omega
end Strength
#print axioms Strength.twelve
#print axioms Strength.a_ne
#print axioms Strength.b_ne
