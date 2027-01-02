import Mathlib.Data.Matrix.Notation
import Mathlib.Data.Complex.Basic
import Mathlib.Tactic
/-! # What is left over when squares do not quite add. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 510)
A place has four points, and B1, B2, B3 are the three steps of `WhyThree.five`, with J and K that stay. Names may be changed on the way from place to place. Who goes round a square comes back with the names changed by some table M.
1. `only_an_angle`  if the steps look the same with the new names, M is a + b i, with i = J K the i of the place. `is_a_turn`: if M keeps sizes, a² + b² = 1. So all that can be left over is one angle.
2. `with_a_mass`   if the mass J shall look the same too, b = 0. So only a sign is left.
3. `round_a_square`  carry marks along two links in the one order and in the other. The difference is nothing just if the product round the square is 1.
4. `leftover`      steps in two directions, each a table B with a way N to carry marks: one after the other, and the other way round, they make B B' times what N and N' leave over. So squares add just if nothing is left over. -/
open Matrix
namespace RingAngle
def B1 : Matrix (Fin 4) (Fin 4) ℝ := !![0, 0, 1, 0; 0, 0, 0, 1; 1, 0, 0, 0; 0, 1, 0, 0]
def B2 : Matrix (Fin 4) (Fin 4) ℝ := !![0, 1, 0, 0; 1, 0, 0, 0; 0, 0, 0, -1; 0, 0, -1, 0]
def B3 : Matrix (Fin 4) (Fin 4) ℝ := !![1, 0, 0, 0; 0, -1, 0, 0; 0, 0, -1, 0; 0, 0, 0, 1]
def J : Matrix (Fin 4) (Fin 4) ℝ := !![0, 0, 1, 0; 0, 0, 0, 1; -1, 0, 0, 0; 0, -1, 0, 0]
def K : Matrix (Fin 4) (Fin 4) ℝ := !![0, 1, 0, 0; -1, 0, 0, 0; 0, 0, 0, -1; 0, 0, 1, 0]
def I : Matrix (Fin 4) (Fin 4) ℝ := !![0, 0, 0, -1; 0, 0, 1, 0; 0, -1, 0, 0; 1, 0, 0, 0]
theorem i_is : J * K = I ∧ I * I = -1 := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;> simp [J, K, I, mul_apply, Fin.sum_univ_four, one_apply]
theorem only_an_angle (M : Matrix (Fin 4) (Fin 4) ℝ) (h1 : M * B1 = B1 * M) (h2 : M * B2 = B2 * M) (h3 : M * B3 = B3 * M) : M = M 0 0 • (1 : Matrix (Fin 4) (Fin 4) ℝ) + M 3 0 • I := by
  have e1 : ∀ i j, (M * B1) i j = (B1 * M) i j := fun i j => by rw [h1]
  have e2 : ∀ i j, (M * B2) i j = (B2 * M) i j := fun i j => by rw [h2]
  have e3 : ∀ i j, (M * B3) i j = (B3 * M) i j := fun i j => by rw [h3]
  simp only [mul_apply, Fin.sum_univ_four, Fin.forall_fin_succ, B1, B2, B3] at e1 e2 e3
  have f : (Fin.succ 2 : Fin 4) = 3 := rfl
  simp [f] at e1 e2 e3
  ext i j
  fin_cases i <;> fin_cases j <;> simp [I, one_apply] <;> linarith
theorem is_a_turn (a b : ℝ) (h : (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • I)ᵀ * (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • I) = 1) : a ^ 2 + b ^ 2 = 1 := by
  have := congrFun (congrFun h 0) 0
  simp only [mul_apply, transpose_apply, Fin.sum_univ_four, add_apply, smul_apply, one_apply, I, smul_eq_mul] at this
  simp at this
  nlinarith
theorem with_a_mass (a b : ℝ) (h : (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • I) * J = J * (a • (1 : Matrix (Fin 4) (Fin 4) ℝ) + b • I)) : b = 0 := by
  have := congrFun (congrFun h 0) 1
  simp [mul_apply, Fin.sum_univ_four, I, J, one_apply] at this
  linarith
/-- carry marks one link on in the first direction, or in the second: u x y and v x y are what the link at (x, y) does to names -/
def right (u : ℤ → ℤ → ℂ) (f : ℤ → ℤ → ℂ) (x y : ℤ) : ℂ := u x y * f (x + 1) y
def up (v : ℤ → ℤ → ℂ) (f : ℤ → ℤ → ℂ) (x y : ℤ) : ℂ := v x y * f x (y + 1)
theorem round_a_square (u v : ℤ → ℤ → ℂ) (x y : ℤ) : (∀ f, right u (up v f) x y - up v (right u f) x y = 0) ↔ u x y * v (x + 1) y = v x y * u x (y + 1) := by
  constructor
  · intro h
    have := h fun _ _ => 1
    simp only [right, up, mul_one] at this
    linear_combination this
  · intro h f
    simp only [right, up]
    linear_combination (f (x + 1) (y + 1)) * h
theorem leftover {R : Type*} [Ring R] (B B' N N' : R) (o : B * B' + B' * B = 0) (a : N * B' = B' * N) (b : N' * B = B * N') : (B * N) * (B' * N') + (B' * N') * (B * N) = B * B' * (N * N' - N' * N) := by
  have c : B' * B = -(B * B') := eq_neg_of_add_eq_zero_right o
  calc (B * N) * (B' * N') + (B' * N') * (B * N) = B * (N * B') * N' + B' * (N' * B) * N := by noncomm_ring
    _ = B * B' * (N * N') + (B' * B) * (N' * N) := by rw [a, b]; noncomm_ring
    _ = B * B' * (N * N' - N' * N) := by rw [c]; noncomm_ring
end RingAngle
#print axioms RingAngle.i_is
#print axioms RingAngle.only_an_angle
#print axioms RingAngle.is_a_turn
#print axioms RingAngle.with_a_mass
#print axioms RingAngle.round_a_square
#print axioms RingAngle.leftover
