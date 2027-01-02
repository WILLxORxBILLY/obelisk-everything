import Mathlib.Data.Real.Basic
import Mathlib.Algebra.Ring.Parity
import Mathlib.Tactic
/-! # One cube: a step, a mass, a charge and a hand. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 546)
The net of step 490 in three directions, marks f x y z on its points, and the signs that win. t n is 1 for even n and -1 for odd n.
`S0`, `S1`, `S2`  the three steps, along an edge. `P` the mass of step 542, along an edge as well: points that pair off in the third direction.
`Q`  across the face of a cube that is square to that direction. `H`  across the cube, from corner to corner.
1. `charge_passes`  Q passes all three steps and the mass, for all marks, long waves or short. So what it counts is kept by each round.
2. `hand_passes`, `mass_turns_hand`  H passes all three steps, and the mass turns it over. So without a mass it is kept, and with one it is not.
3. `charge_hand`    Q passes H. `charge_long`, `hand_long`: on what is the same everywhere Q done twice is -16, for it goes four ways, and H done twice is -64, for it goes eight ways. So each is an i. -/
namespace OneCube
abbrev Marks := ℤ → ℤ → ℤ → ℝ
def t (n : ℤ) : ℝ := if Even n then 1 else -1
theorem up (n : ℤ) : t (n + 1) = -t n := by unfold t; by_cases h : Even n <;> simp [h, Int.even_add_one]
theorem dn (n : ℤ) : t (n - 1) = -t n := by have := up (n - 1); rw [sub_add_cancel] at this; linarith
theorem tt (n : ℤ) : t n * t n = 1 := by unfold t; split_ifs <;> norm_num
def S0 (f : Marks) : Marks := fun x y z => f (x + 1) y z - f (x - 1) y z
def S1 (f : Marks) : Marks := fun x y z => t x * (f x (y + 1) z - f x (y - 1) z)
def S2 (f : Marks) : Marks := fun x y z => t x * t y * (f x y (z + 1) - f x y (z - 1))
def P (f : Marks) : Marks := fun x y z => t x * t y * t z * (f x y (z + 1) + f x y (z - 1))
def Q (f : Marks) : Marks := fun x y z => t y * (f (x + 1) (y + 1) z + f (x + 1) (y - 1) z + f (x - 1) (y + 1) z + f (x - 1) (y - 1) z)
def H (f : Marks) : Marks := fun x y z => t y * (f (x + 1) (y + 1) (z + 1) + f (x + 1) (y - 1) (z + 1) + f (x - 1) (y + 1) (z + 1) + f (x - 1) (y - 1) (z + 1)
  + f (x + 1) (y + 1) (z - 1) + f (x + 1) (y - 1) (z - 1) + f (x - 1) (y + 1) (z - 1) + f (x - 1) (y - 1) (z - 1))
theorem charge_passes (f : Marks) : S0 (Q f) = Q (S0 f) ∧ S1 (Q f) = Q (S1 f) ∧ S2 (Q f) = Q (S2 f) ∧ P (Q f) = Q (P f) := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> funext x y z <;> simp only [S0, S1, S2, P, Q, up, dn, add_sub_cancel_right, sub_add_cancel] <;> ring_nf
theorem hand_passes (f : Marks) : S0 (H f) = H (S0 f) ∧ S1 (H f) = H (S1 f) ∧ S2 (H f) = H (S2 f) := by
  refine ⟨?_, ?_, ?_⟩ <;> funext x y z <;> simp only [S0, S1, S2, H, up, dn, add_sub_cancel_right, sub_add_cancel] <;> ring_nf
theorem mass_turns_hand (f : Marks) : P (H f) = fun x y z => -H (P f) x y z := by
  funext x y z; simp only [P, H, up, dn, add_sub_cancel_right, sub_add_cancel]; ring_nf
theorem charge_hand (f : Marks) : Q (H f) = H (Q f) := by
  funext x y z; simp only [Q, H, up, dn, add_sub_cancel_right, sub_add_cancel]; ring_nf
theorem charge_long (c : ℝ) : Q (Q fun _ _ _ => c) = fun _ _ _ => -16 * c := by
  funext x y z; simp only [Q, up, dn]; linear_combination (-16 * c) * tt y
theorem hand_long (c : ℝ) : H (H fun _ _ _ => c) = fun _ _ _ => -64 * c := by
  funext x y z; simp only [H, up, dn]; linear_combination (-64 * c) * tt y
end OneCube
#print axioms OneCube.charge_passes
#print axioms OneCube.hand_passes
#print axioms OneCube.mass_turns_hand
#print axioms OneCube.charge_hand
#print axioms OneCube.charge_long
#print axioms OneCube.hand_long
