import Std
set_option autoImplicit false
namespace Stock
-- A scalar word has coefficient N i^m / sqrt(2)^m, with N integral.
-- The involution forces N² = 2^m. Here a = |N|.
theorem even_sq (a : Nat) (h : a*a % 2 = 0) : a % 2 = 0 := by
  rw [Nat.mul_mod] at h
  have p : a % 2 = 0 ∨ a % 2 = 1 := by omega
  rcases p with t | t
  · exact t
  · rw [t] at h
    contradiction

theorem odd_impossible (k a : Nat) : a*a ≠ 2^(2*k+1) := by
  induction k generalizing a with
  | zero =>
    intro h
    change a*a = 2 at h
    have b : 2 ≤ a := by
      apply Classical.byContradiction
      intro h1
      have u : a = 0 ∨ a = 1 := by omega
      rcases u with rfl | rfl <;> contradiction
    have c := Nat.mul_le_mul b b
    omega
  | succ k ih =>
    intro h
    rw [show 2*k.succ+1 = 2+(2*k+1) by omega,Nat.pow_add] at h
    have u := even_sq a (by rw [h, Nat.mul_mod]; simp)
    let b := a/2
    have ha : a = 2*b := by dsimp [b]; omega
    rw [ha, Nat.mul_mul_mul_comm] at h
    exact ih b (Nat.eq_of_mul_eq_mul_left (by decide : 0<4) h)
#print axioms odd_impossible
end Stock
