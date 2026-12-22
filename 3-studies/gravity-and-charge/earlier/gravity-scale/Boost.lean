import Mathlib.MeasureTheory.VectorMeasure.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Ring
import Mathlib.Topology.Instances.Real.Lemmas

/-! A signed component with reciprocal boost factors on disjoint shell
orbits vanishes. The shell geometry and transformation law are hypotheses. -/

set_option autoImplicit false
open Filter MeasureTheory
open scoped Topology Function
namespace Boost

/-- The product of corresponding terms is constant, yet tends to zero. -/
theorem reciprocal_zero {a r : ℝ} (hr : 0 < r)
    (forward : Summable fun n : ℕ => a * r ^ n)
    (backward : Summable fun n : ℕ => a * (r⁻¹) ^ n) : a = 0 := by
  have hp (n : ℕ) : a * r ^ n * (a * (r⁻¹) ^ n) = a * a := by
    rw [mul_mul_mul_comm, ← mul_pow, mul_inv_cancel₀ hr.ne', one_pow, mul_one]
  have ht : Tendsto (fun _ : ℕ => a * a) atTop (𝓝 0) := by
    simpa only [hp, zero_mul] using forward.tendsto_atTop_zero.mul backward.tendsto_atTop_zero
  exact mul_self_eq_zero.mp (tendsto_nhds_unique tendsto_const_nhds ht)

/-- Only disjointness within each orbit is required. The two initial
shells may coincide. Countable additivity supplies both summability facts. -/
theorem disjoint_shells {α : Type*} [MeasurableSpace α] (μ : VectorMeasure α ℝ)
    {a r : ℝ} (hr : 0 < r) (F B : ℕ → Set α)
    (mf : ∀ n, MeasurableSet (F n)) (mb : ∀ n, MeasurableSet (B n))
    (df : Pairwise (Disjoint on F)) (db : Pairwise (Disjoint on B))
    (forward : ∀ n, μ (F n) = a * r ^ n)
    (backward : ∀ n, μ (B n) = a * (r⁻¹) ^ n) : a = 0 := by
  apply reciprocal_zero (r := r) hr
  · simpa only [forward] using (μ.m_iUnion mf df).summable
  · simpa only [backward] using (μ.m_iUnion mb db).summable

#print axioms reciprocal_zero
#print axioms disjoint_shells
end Boost
