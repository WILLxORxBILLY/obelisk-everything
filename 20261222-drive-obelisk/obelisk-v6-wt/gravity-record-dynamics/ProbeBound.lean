import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Sharp three-direction probe bound

Each query contributes an outer product of its bounded projected output
and its unit source direction. The Euclidean constraints use squared norms.
-/

namespace ProbeBound
noncomputable section

abbrev Vec := Fin 3 → ℝ

variable {ι : Type*} [Fintype ι]

/-- The total response matrix is s times the identity. -/
structure Realizes (w : ι → ℝ) (u v : ι → Vec) (s : ℝ) : Prop where
  nonneg : ∀ i, 0 ≤ w i
  output : ∀ i, (∑ a, u i a ^ 2) ≤ (2 * w i)^2
  source : ∀ i, (∑ a, v i a ^ 2) = 1
  response : ∀ a b, (∑ i, u i a * v i b) = if a = b then s else 0

variable {w : ι → ℝ} {u v : ι → Vec} {s : ℝ}

theorem trace_identity (h : Realizes w u v s) :
    (∑ i, ∑ a, u i a * v i a) = 3*s := by
  rw [Finset.sum_comm]
  simp [h.response]

theorem abs_bound (h : Realizes w u v s) : 3 * |s| ≤ 2 * ∑ i, w i := by
  have hp : 0 ≤ (3 : ℝ) := by norm_num
  calc
    3 * |s| = |3 * s| := by rw [abs_mul, abs_of_nonneg hp]
    _ = |∑ i, ∑ a, u i a * v i a| := by rw [trace_identity h]
    _ ≤ ∑ i, |∑ a, u i a * v i a| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ i, 2 * w i := by
      refine Finset.sum_le_sum fun i _ => ?_
      have hc := Finset.sum_mul_sq_le_sq_mul_sq Finset.univ (u i) (v i)
      rw [h.source i, mul_one] at hc
      exact abs_le_of_sq_le_sq (hc.trans (h.output i))
        (mul_nonneg (by norm_num) (h.nonneg i))
    _ = 2 * ∑ i, w i := (Finset.mul_sum ..).symm

theorem bound (h : Realizes w u v s) : 3*s ≤ 2 * ∑ i, w i :=
  (mul_le_mul_of_nonneg_left (le_abs_self s) (by norm_num : (0 : ℝ) ≤ 3)).trans
    (abs_bound h)

def axis (i : Fin 3) : Vec := fun a => if i = a then 1 else 0

/-- Three orthogonal queries with equal weights attain the bound. -/
theorem attain (r : ℝ) (hr : 0 ≤ r) :
    Realizes (fun _ : Fin 3 => r) (fun i a => (2*r) * axis i a) axis (2*r) ∧
    3 * (2*r) = 2 * ∑ _i : Fin 3, r := by
  constructor
  · refine ⟨fun _ => hr, ?_, ?_, ?_⟩
    · intro i
      simp [axis, mul_ite, ite_pow]
    · intro i
      simp [axis, ite_pow]
    · intro a b
      simp [axis, mul_ite]
      simp only [eq_comm]
  · simp
    ring

#print axioms trace_identity
#print axioms abs_bound
#print axioms bound
#print axioms attain

end
end ProbeBound
