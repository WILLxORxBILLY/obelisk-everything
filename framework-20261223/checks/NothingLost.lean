import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
import Mathlib.Algebra.Group.Basic
import Mathlib.Data.Matrix.Mul
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # Nothing is lost, and light has no mass. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 670)
One table A for all there is, things and light, with a minus across, and the round of all its ways: R (1 - A) = 1 + A (step 490).
1. `same_table`  the round and the table can be done in either order.
2. `size_kept`   the round keeps sizes.
3. `all_kept`    and it keeps each sum vᵀ S v for which S goes past A. With S = - A A that is what there is in all: E² for each wave. So nothing is lost, and that is no law of its own.
Names are free at each place. A link carries the name of the one end as seen from the other, u, an element of some group. New names g and h at the ends make it g u h⁻¹.
4. `no_cost`     what does not change with names gives each link the same value. So a link by itself costs nothing: light has no mass (the Lincoln session).
5. `ring`        round a ring the new names fall out but for those at the start. So what goes round is a fact, up to the name of the place where one starts. -/
open Matrix
namespace NothingLost
section round
variable {n : Type*} [Fintype n] [DecidableEq n]
theorem same_table (A R : Matrix n n ℝ) (round : R * (1 - A) = 1 + A) (can : IsUnit (1 - A).det) : R * A = A * R := by
  have i : (1 - A) * (1 - A)⁻¹ = 1 := mul_nonsing_inv _ can
  have r : R = (1 + A) * (1 - A)⁻¹ := by rw [← round, Matrix.mul_assoc, i, Matrix.mul_one]
  have c : (1 - A)⁻¹ * A = A * (1 - A)⁻¹ := by
    have j : (1 - A)⁻¹ * (1 - A) = 1 := nonsing_inv_mul _ can
    have e : (1 - A) * A = A * (1 - A) := by noncomm_ring
    calc (1 - A)⁻¹ * A = (1 - A)⁻¹ * (A * ((1 - A) * (1 - A)⁻¹)) := by rw [i, Matrix.mul_one]
      _ = (1 - A)⁻¹ * ((1 - A) * A) * (1 - A)⁻¹ := by rw [e]; simp only [Matrix.mul_assoc]
      _ = A * (1 - A)⁻¹ := by rw [← Matrix.mul_assoc, j, Matrix.one_mul]
  rw [r, Matrix.mul_assoc, c, ← Matrix.mul_assoc, ← Matrix.mul_assoc]
  congr 1; noncomm_ring
theorem size_kept (A R : Matrix n n ℝ) (anti : Aᵀ = -A) (round : R * (1 - A) = 1 + A) (can : IsUnit (1 - A).det) : Rᵀ * R = 1 := by
  have t : (1 + A) * Rᵀ = 1 - A := by
    have := congrArg transpose round
    rw [transpose_mul, transpose_sub, transpose_add, transpose_one, anti, sub_neg_eq_add, ← sub_eq_add_neg] at this
    exact this
  have c := same_table A R round can
  have rr : R * Rᵀ = 1 := by
    have h : (1 - A) * (R * Rᵀ) = (1 - A) * 1 := by
      calc (1 - A) * (R * Rᵀ) = (R * (1 - A)) * Rᵀ := by rw [← Matrix.mul_assoc]; congr 1; rw [Matrix.sub_mul, Matrix.mul_sub, c, Matrix.one_mul, Matrix.mul_one]
        _ = (1 - A) * 1 := by rw [round, t, Matrix.mul_one]
    have := congrArg ((1 - A)⁻¹ * ·) h
    simpa only [← Matrix.mul_assoc, nonsing_inv_mul _ can, Matrix.one_mul] using this
  exact mul_eq_one_comm.1 rr
theorem past (A R S : Matrix n n ℝ) (round : R * (1 - A) = 1 + A) (can : IsUnit (1 - A).det) (goes : S * A = A * S) : S * R = R * S := by
  have h : (S * R - R * S) * (1 - A) = 0 := by
    have a : S * (1 - A) = (1 - A) * S := by rw [Matrix.mul_sub, Matrix.sub_mul, goes, Matrix.mul_one, Matrix.one_mul]
    have b : S * (1 + A) = (1 + A) * S := by rw [Matrix.mul_add, Matrix.add_mul, goes, Matrix.mul_one, Matrix.one_mul]
    rw [Matrix.sub_mul, Matrix.mul_assoc, Matrix.mul_assoc, a, ← Matrix.mul_assoc R, round, b, sub_self]
  have := congrArg (· * (1 - A)⁻¹) h
  simp only [Matrix.mul_assoc, mul_nonsing_inv _ can, Matrix.mul_one, Matrix.zero_mul] at this
  exact sub_eq_zero.1 this
theorem all_kept (A R S : Matrix n n ℝ) (anti : Aᵀ = -A) (round : R * (1 - A) = 1 + A) (can : IsUnit (1 - A).det) (goes : S * A = A * S) : Rᵀ * S * R = S ∧ Rᵀ * (-(A * A)) * R = -(A * A) := by
  have k : ∀ T : Matrix n n ℝ, T * A = A * T → Rᵀ * T * R = T := fun T g => by
    rw [Matrix.mul_assoc, past A R T round can g, ← Matrix.mul_assoc, size_kept A R anti round can, Matrix.one_mul]
  exact ⟨k S goes, k _ (by rw [Matrix.neg_mul, Matrix.mul_neg, Matrix.mul_assoc])⟩
end round
section names
variable {N : Type*} [Group N]
theorem no_cost {V : Type*} (cost : N → V) (free : ∀ g u : N, cost (g * u) = cost u) (u : N) : cost u = cost 1 := by
  have := free u 1; rwa [mul_one] at this
/-- the links of a way, each from its place to the next: u 0, u 1, ..., and names g 0, g 1, ... at the places -/
theorem way (u g : ℕ → N) (n : ℕ) : ((List.range n).map fun i => g i * u i * (g (i + 1))⁻¹).prod = g 0 * ((List.range n).map u).prod * (g n)⁻¹ := by
  induction n with
  | zero => simp
  | succ n ih => rw [List.range_succ, List.map_append, List.prod_append, ih, List.map_append, List.prod_append]; simp [mul_assoc]
theorem ring (u g : ℕ → N) (n : ℕ) (closes : g n = g 0) : ((List.range n).map fun i => g i * u i * (g (i + 1))⁻¹).prod = g 0 * ((List.range n).map u).prod * (g 0)⁻¹ := by rw [way, closes]
end names
end NothingLost
#print axioms NothingLost.same_table
#print axioms NothingLost.size_kept
#print axioms NothingLost.all_kept
#print axioms NothingLost.no_cost
#print axioms NothingLost.ring
