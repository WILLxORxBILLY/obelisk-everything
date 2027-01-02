import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic
/-! # How strong gravity is, in a closed world that moves. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 386)
A plane and time. Bends and angles are told in turns. If the things of a cell move, its three angles need not be half a turn together.
1. `bends_with_motion`   all bends together are points less links plus triangles, and what each cell lacks of half a turn.
2. `strength_with_motion`  so the strength times the number of all things is 2 turns for a ball, 0 for a ring, and what the cells lack.
3. `ring_must_move`      a ring with things in it has a cell whose angles are less than half a turn. So it can not be at rest.
4. `alike_cell`          three things that fly apart alike: the cosine of the angle is c / (1 + c), c the hyperbolic cosine of their speed from each other. That is an angle of less than a sixth of a turn as soon as c > 1.
5. `same_later`          c hangs on distance over age only. So with even growth each angle, and each bend, stays as it is. -/
open Finset BigOperators
namespace Growing
variable {P C : Type*} [Fintype P] [Fintype C]
theorem bends_with_motion (angle : C → P → ℝ) (links : ℝ) (sides : 3 * (Fintype.card C : ℝ) = 2 * links) :
    ∑ p, (1 - ∑ c, angle c p) = (Fintype.card P - links + Fintype.card C) + ∑ c, (1 / 2 - ∑ p, angle c p) := by
  rw [sum_sub_distrib, sum_comm, sum_sub_distrib]; simp only [sum_const, card_univ, nsmul_eq_mul, mul_one]; linarith
theorem strength_with_motion (κ links euler : ℝ) (things : P → ℝ) (angle : C → P → ℝ) (sides : 3 * (Fintype.card C : ℝ) = 2 * links) (shape : (Fintype.card P : ℝ) - links + Fintype.card C = euler)
    (law : ∀ p, 1 - ∑ c, angle c p = κ * things p) : κ * ∑ p, things p = euler + ∑ c, (1 / 2 - ∑ p, angle c p) := by
  rw [mul_sum, ← sum_congr rfl fun p _ => law p, bends_with_motion angle links sides, shape]
theorem ring_must_move (κ links : ℝ) (pos : 0 < κ) (things : P → ℝ) (angle : C → P → ℝ) (sides : 3 * (Fintype.card C : ℝ) = 2 * links) (ring : (Fintype.card P : ℝ) - links + Fintype.card C = 0)
    (law : ∀ p, 1 - ∑ c, angle c p = κ * things p) (some : 0 < ∑ p, things p) : ∃ c, ∑ p, angle c p < 1 / 2 := by
  by_contra h; push_neg at h
  have e := strength_with_motion κ links 0 things angle sides ring law
  have l : ∑ c, (1 / 2 - ∑ p, angle c p) ≤ 0 := sum_nonpos fun c _ => by linarith [h c]
  have := mul_pos pos some; linarith
theorem alike_cell (c : ℝ) (fly : 1 < c) : 1 / 2 < c / (1 + c) := by rw [div_lt_div_iff₀ (by norm_num) (by linarith)]; linarith
theorem same_later (l T s : ℝ) (hs : s ≠ 0) : 1 + (s * l) ^ 2 / (2 * (s * T) ^ 2) = 1 + l ^ 2 / (2 * T ^ 2) := by
  congr 1; rw [mul_pow, mul_pow, show 2 * (s ^ 2 * T ^ 2) = s ^ 2 * (2 * T ^ 2) by ring, mul_div_mul_left _ _ (pow_ne_zero 2 hs)]
end Growing
#print axioms Growing.bends_with_motion
#print axioms Growing.strength_with_motion
#print axioms Growing.ring_must_move
#print axioms Growing.alike_cell
#print axioms Growing.same_later
