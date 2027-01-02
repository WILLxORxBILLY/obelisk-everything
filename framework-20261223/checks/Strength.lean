import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic
/-! # How strong gravity is, in a world that closes on itself. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 382)
Bends and angles are told in turns. A bend at a point of a surface is one turn less the angles that meet there.
1. `bends_add_up`    a closed surface of flat triangles, of any lengths: all bends together are points less links plus triangles. For a ball that is 2 turns, for a ring 0.
2. `strength_on_a_ball`  if each bend is the strength times the number of things there, the strength is 2 turns over the number of all things.
3. `ring_is_empty`   on a ring no thing can be at rest.
4. `size_over_count` in space: if at each point half of length times bend, over the links there, is the strength times the number of things there, then the strength times the number of all things is length times bend over all links.
5. `bigger_world`    the same things in a world s times as large: the strength is s times as large.
6. `cells_missing`, `a_ne`, `b_ne`  equal cells. On a surface 6 - n cells are missing at a point, 12 in all for a ball. In space (cos = 1/3) and in four directions (cos = 1/4) no number of cells closes flat: a n = 3^n cos(n t), b n = 2^n * 2 cos(n t), and a full turn would need a n = 3^n, b n = 2 * 2^n. -/
open Finset BigOperators
namespace Strength
variable {P C L : Type*} [Fintype P] [Fintype C] [Fintype L]
theorem bends_add_up (angle : C → P → ℝ) (half : ∀ c, ∑ p, angle c p = 1 / 2) (links : ℝ) (sides : 3 * (Fintype.card C : ℝ) = 2 * links) :
    ∑ p, (1 - ∑ c, angle c p) = Fintype.card P - links + Fintype.card C := by
  rw [sum_sub_distrib, sum_comm, sum_congr rfl fun c _ => half c]; simp only [sum_const, card_univ, nsmul_eq_mul, mul_one]; linarith
theorem strength_on_a_ball (κ : ℝ) (things bend : P → ℝ) (law : ∀ p, bend p = κ * things p) (ball : ∑ p, bend p = 2) : κ = 2 / ∑ p, things p := by
  rw [sum_congr rfl fun p _ => law p, ← mul_sum] at ball
  have h : ∑ p, things p ≠ 0 := by intro h; rw [h, mul_zero] at ball; norm_num at ball
  rw [eq_div_iff h, ball]
theorem ring_is_empty (κ : ℝ) (pos : 0 < κ) (things bend : P → ℝ) (law : ∀ p, bend p = κ * things p) (count : ∀ p, 0 ≤ things p) (ring : ∑ p, bend p = 0) : ∀ p, things p = 0 := by
  rw [sum_congr rfl fun p _ => law p, ← mul_sum] at ring
  have h := (mul_eq_zero.1 ring).resolve_left pos.ne'
  intro p; exact (sum_eq_zero_iff_of_nonneg fun p _ => count p).1 h p (mem_univ p)
theorem size_over_count (κ : ℝ) (things : P → ℝ) (share : L → P → ℝ) (ends : ∀ l, ∑ p, share l p = 1) (len bend : L → ℝ)
    (law : ∀ p, ∑ l, share l p * (len l * bend l) = κ * things p) : κ * ∑ p, things p = ∑ l, len l * bend l := by
  rw [mul_sum, ← sum_congr rfl fun p _ => law p, sum_comm]; exact sum_congr rfl fun l _ => by rw [← sum_mul, ends, one_mul]
theorem bigger_world (κ κ' s N : ℝ) (some : N ≠ 0) (len bend : L → ℝ) (h : κ * N = ∑ l, len l * bend l) (h' : κ' * N = ∑ l, s * len l * bend l) : κ' = s * κ := by
  have : κ' * N = s * κ * N := by rw [h', mul_assoc, h, mul_sum]; exact sum_congr rfl fun l _ => by ring
  exact mul_right_cancel₀ some this
theorem cells_missing (V E F deg : ℤ) (cells : 3 * F = 2 * E) (ends : deg = 2 * E) : 6 * V - deg = 6 * (V - E + F) := by omega
def a : ℕ → ℤ | 0 => 1 | 1 => 1 | n+2 => 2 * a (n+1) - 9 * a n
def b : ℕ → ℤ | 0 => 2 | 1 => 1 | n+2 => b (n+1) - 4 * b n
theorem a_mod : ∀ n, a (n+1) % 3 = 1 ∨ a (n+1) % 3 = 2
  | 0 => by simp [a]
  | n+1 => by have h := a_mod n; show (2 * a (n+1) - 9 * a n) % 3 = 1 ∨ (2 * a (n+1) - 9 * a n) % 3 = 2; omega
theorem b_mod : ∀ n, b (n+1) % 2 = 1
  | 0 => by simp [b]
  | n+1 => by have h := b_mod n; show (b (n+1) - 4 * b n) % 2 = 1; omega
theorem a_ne (n : ℕ) : a (n+1) ≠ 3 ^ (n+1) := by have h := a_mod n; rw [pow_succ]; omega
theorem b_ne (n : ℕ) : b (n+1) ≠ 2 * 2 ^ (n+1) := by have h := b_mod n; omega
end Strength
#print axioms Strength.bends_add_up
#print axioms Strength.strength_on_a_ball
#print axioms Strength.ring_is_empty
#print axioms Strength.size_over_count
#print axioms Strength.bigger_world
#print axioms Strength.cells_missing
#print axioms Strength.a_ne
#print axioms Strength.b_ne
