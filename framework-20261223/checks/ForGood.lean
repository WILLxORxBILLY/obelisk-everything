import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Normed.Operator.LinearIsometry
import Mathlib.Tactic
/-! # What light takes along stays told. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 570)
Light is one number for each of its waves, x in V. A round turns it (U keeps sizes) and adds what the charges give (s). Two ways of one thing give two lights, x and y, and how well they are told apart hangs on the size of x - y only.
1. `told_stays`  once the charges are at the same places in both ways, they give the same, and then the size of x - y is the same after each later round. So what light was told does not come undone.
2. `by_parts`, `gentle`  a charge that goes over and comes back gives the wave z the sum of j t z^t. Times the size of 1 - z that is at most the sum of all changes of j. So who goes slowly and smoothly gives nearly nothing. -/
open Finset
namespace ForGood
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V]
def light (U : V →ₗᵢ[ℂ] V) (s : ℕ → V) (x : V) : ℕ → V
  | 0 => x
  | n + 1 => U (light U s x n) + s n
theorem told_stays (U : V →ₗᵢ[ℂ] V) (s : ℕ → V) (x y : V) (n : ℕ) : ‖light U s x n - light U s y n‖ = ‖x - y‖ := by
  induction n with
  | zero => rfl
  | succ n ih => rw [light, light, add_sub_add_right_eq_sub, ← map_sub, U.norm_map, ih]
theorem by_parts (j : ℕ → ℂ) (z : ℂ) (n : ℕ) (start : j 0 = 0) (stop : j n = 0) : (1 - z) * ∑ t ∈ range n, j t * z ^ t = ∑ t ∈ range n, (j (t + 1) - j t) * z ^ (t + 1) := by
  have e : ∀ m, (1 - z) * ∑ t ∈ range m, j t * z ^ t = ∑ t ∈ range m, (j (t + 1) - j t) * z ^ (t + 1) + j 0 - j m * z ^ m := fun m => by
    induction m with
    | zero => simp
    | succ m ih => rw [sum_range_succ, sum_range_succ, mul_add, ih]; ring
  rw [e, start, stop]; ring
theorem gentle (j : ℕ → ℂ) (z : ℂ) (wave : ‖z‖ = 1) (n : ℕ) (start : j 0 = 0) (stop : j n = 0) : ‖1 - z‖ * ‖∑ t ∈ range n, j t * z ^ t‖ ≤ ∑ t ∈ range n, ‖j (t + 1) - j t‖ := by
  rw [← norm_mul, by_parts j z n start stop]
  refine (norm_sum_le _ _).trans (sum_le_sum fun t _ => ?_)
  rw [norm_mul, norm_pow, wave, one_pow, mul_one]
end ForGood
#print axioms ForGood.told_stays
#print axioms ForGood.by_parts
#print axioms ForGood.gentle
