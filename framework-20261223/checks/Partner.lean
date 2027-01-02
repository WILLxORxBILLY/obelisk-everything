import Mathlib.Data.Real.Sqrt
import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.LinearAlgebra.Matrix.DotProduct
import Mathlib.Tactic
/-! # A partner on the other side of a mirror is a mass. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 502)
S is all steps in a net together (`Steps.step`, summed over the directions). By `Steps.pythagoras` S done twice is straight steps only. Take two sheets of the net, the second with all signs turned, as `Mirror.mirror` has it best, and link each point to its partner on the other sheet, with weight m.
1. `one_more_direction`  what is other to each step is other to all of them together, and its square just adds.
2. `sheets_twice`  on the two sheets: all steps done twice are S done twice, less m². Nothing goes across. `same_signs`: if the second sheet has the signs of the first, something does.
3. `never_as_fast`, `moving_clock`  with E² = p² + m² and v = p / E: v is below 1, and E - p v = m times the root of 1 - v². A wave turns by E in each unit of time and by p on each unit of way, so that is how fast it turns for one who goes along with it.
4. `held`  with a mass a hole holds its own in any number of directions: its size is at most 1 / m². -/
open Finset Matrix
namespace Partner
theorem one_more_direction {R : Type*} [Ring R] {ι : Type*} (s : Finset ι) (D : ι → R) (M : R) (other : ∀ i ∈ s, D i * M + M * D i = 0) : ((∑ i ∈ s, D i) + M) * ((∑ i ∈ s, D i) + M) = (∑ i ∈ s, D i) * (∑ i ∈ s, D i) + M * M := by
  have h : (∑ i ∈ s, D i) * M + M * (∑ i ∈ s, D i) = 0 := by rw [sum_mul, mul_sum, ← sum_add_distrib]; exact sum_eq_zero other
  have e : ∀ a : R, (a + M) * (a + M) = a * a + M * M + (a * M + M * a) := fun a => by noncomm_ring
  rw [e, h, add_zero]
variable {F : Type*} [AddCommGroup F] [Module ℝ F]
/-- marks on two sheets; the second sheet has the signs of the first times t; partners are linked with weight m -/
def both (S : F →ₗ[ℝ] F) (t m : ℝ) (g : F × F) : F × F := (S g.1 + m • g.2, t • S g.2 - m • g.1)
theorem sheets_twice (S : F →ₗ[ℝ] F) (m : ℝ) (g : F × F) : both S (-1) m (both S (-1) m g) = (S (S g.1) - (m ^ 2) • g.1, S (S g.2) - (m ^ 2) • g.2) := by
  ext <;> simp only [both, map_add, map_sub, _root_.map_smul, smul_sub, smul_add, smul_smul] <;> module
theorem same_signs (S : F →ₗ[ℝ] F) (m : ℝ) (g : F × F) : both S 1 m (both S 1 m g) = (S (S g.1) - (m ^ 2) • g.1 + (2 * m) • S g.2, S (S g.2) - (m ^ 2) • g.2 - (2 * m) • S g.1) := by
  ext <;> simp only [both, map_add, map_sub, _root_.map_smul, smul_sub, smul_add, smul_smul] <;> module
theorem never_as_fast {E p m : ℝ} (hE : 0 < E) (hm : m ≠ 0) (law : E ^ 2 = p ^ 2 + m ^ 2) : |p / E| < 1 := by
  rw [abs_div, abs_of_pos hE, div_lt_one hE]
  exact abs_lt_of_sq_lt_sq (by nlinarith [sq_pos_of_ne_zero hm]) hE.le
theorem moving_clock {E p m : ℝ} (hE : 0 < E) (hm : 0 < m) (law : E ^ 2 = p ^ 2 + m ^ 2) : E - p * (p / E) = m * √(1 - (p / E) ^ 2) := by
  have r : 1 - (p / E) ^ 2 = (m / E) ^ 2 := by field_simp; linarith
  rw [r, Real.sqrt_sq (by positivity)]; field_simp; nlinarith
theorem held {n : Type*} [Fintype n] [DecidableEq n] (P : Matrix n n ℝ) (w : n → ℝ) (o : n) {m : ℝ} (hm : 0 < m) (pos : 0 ≤ w ⬝ᵥ P *ᵥ w) (law : ∀ i, (P *ᵥ w) i + m ^ 2 * w i = if i = o then 1 else 0) : w o ≤ 1 / m ^ 2 := by
  have a : w ⬝ᵥ P *ᵥ w + m ^ 2 * ∑ i, w i ^ 2 = w o := by
    have : ∑ i, w i * ((P *ᵥ w) i + m ^ 2 * w i) = w o := by simp [law]
    rw [← this, dotProduct, mul_sum, ← sum_add_distrib]; exact sum_congr rfl fun i _ => by ring
  have b : w o ^ 2 ≤ ∑ i, w i ^ 2 := single_le_sum (f := fun i => w i ^ 2) (fun i _ => sq_nonneg _) (mem_univ o)
  have c : m ^ 2 * w o ^ 2 ≤ w o := by nlinarith [sq_nonneg m, mul_le_mul_of_nonneg_left b (sq_nonneg m)]
  have m2 : 0 < m ^ 2 := by positivity
  rw [le_div_iff₀ m2]
  by_contra h
  push_neg at h
  have pw : 0 < w o := by nlinarith
  nlinarith
end Partner
#print axioms Partner.one_more_direction
#print axioms Partner.sheets_twice
#print axioms Partner.same_signs
#print axioms Partner.never_as_fast
#print axioms Partner.moving_clock
#print axioms Partner.held
