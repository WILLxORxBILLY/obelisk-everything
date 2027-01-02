import Mathlib.Analysis.InnerProductSpace.LinearMap
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Analysis.Normed.Operator.LinearIsometry
import Mathlib.Tactic
/-! # Forward is away from where nothing is written. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 574)
What is round a thing (light, charges, all of it) is a vector of size 1. Two ways of the thing turn it by A and by B, which keep sizes. What is left of being at both is the size of the inner product of the two.
1. `only_less`    if nothing is written at first, that is, if it is the same p in both ways, then what is left is 1 at first and at most 1 after, whatever p is. So p need not be empty.
2. `rise_needs_written`  if more is left after than before, then the two were not the same at first: something was written already.
3. `stays`        once the thing is at one place in both ways, both are turned alike, and what is left stays, whatever they are.
4. `mixed`        the same for a p that is not known but drawn by lot, as with warm light.
5. `no_direction` the acts run back keep sizes as well. So 1 holds for the law run back too, and the law has no direction. -/
open Finset
namespace Unwritten
variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V]
local notation "⟪" x ", " y "⟫" => inner (𝕜 := ℂ) x y
theorem only_less (A B : V →ₗᵢ[ℂ] V) (p : V) (one : ‖p‖ = 1) : ‖⟪p, p⟫‖ = 1 ∧ ‖⟪A p, B p⟫‖ ≤ 1 := by
  refine ⟨by rw [inner_self_eq_norm_sq_to_K, one]; simp, ?_⟩
  have h := norm_inner_le_norm (𝕜 := ℂ) (A p) (B p)
  rwa [A.norm_map, B.norm_map, one, one_mul] at h
theorem rise_needs_written (A B : V →ₗᵢ[ℂ] V) (p q : V) (one : ‖p‖ = 1) (more : ‖⟪p, q⟫‖ < ‖⟪A p, B q⟫‖) : p ≠ q := by
  rintro rfl
  have h := only_less A B p one
  linarith [h.1, h.2]
theorem stays (U : V →ₗᵢ[ℂ] V) (p q : V) (n : ℕ) : ⟪(U^[n]) p, (U^[n]) q⟫ = ⟪p, q⟫ := by
  induction n with
  | zero => rfl
  | succ n ih => rw [Function.iterate_succ_apply', Function.iterate_succ_apply', U.inner_map_map, ih]
theorem mixed {ι : Type*} (s : Finset ι) (w : ι → ℝ) (pos : ∀ i ∈ s, 0 ≤ w i) (all : ∑ i ∈ s, w i = 1) (A B : V →ₗᵢ[ℂ] V) (p : ι → V) (one : ∀ i, ‖p i‖ = 1) : ‖∑ i ∈ s, (w i : ℂ) * ⟪A (p i), B (p i)⟫‖ ≤ 1 := by
  refine (norm_sum_le _ _).trans ((sum_le_sum fun i hi => ?_).trans all.le)
  rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg (pos i hi)]
  exact mul_le_of_le_one_right (pos i hi) (only_less A B (p i) (one i)).2
theorem no_direction (A B : V ≃ₗᵢ[ℂ] V) (p : V) (one : ‖p‖ = 1) : ‖⟪A.symm p, B.symm p⟫‖ ≤ 1 := (only_less A.symm.toLinearIsometry B.symm.toLinearIsometry p one).2
end Unwritten
#print axioms Unwritten.only_less
#print axioms Unwritten.rise_needs_written
#print axioms Unwritten.stays
#print axioms Unwritten.mixed
#print axioms Unwritten.no_direction
