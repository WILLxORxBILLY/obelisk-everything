import Mathlib
/-! `w` the sure corner as time, `h` the sure thing, one of its three space words. In a state where both are sure, they are in step. -/
namespace InStep
variable {R M : Type*} [Ring R] [Algebra ℝ R] [AddCommGroup M] [Module R M] [Module ℝ M] [IsScalarTower ℝ R M]
/-- Two sure things that are made and silent are in step or against step: their product squares to one. -/
theorem settled (w h : R) (hw : w * w = -1) (hh : h * h = -1) (c : w * h = h * w) : (w * h) * (w * h) = 1 := by
  calc (w * h) * (w * h) = w * (h * w) * h := by noncomm_ring
    _ = (w * w) * (h * h) := by rw [← c]; noncomm_ring
    _ = 1 := by rw [hw, hh]; noncomm_ring
/-- **In step, time and the marked way of space are not told apart:** only `t + s x` is left. -/
theorem one_ray (w h : R) (v : M) (s t x : ℝ) (step : h • v = s • (w • v)) : (t • w + x • h) • v = (t + s * x) • (w • v) := by
  rw [add_smul, smul_assoc, smul_assoc, step, smul_smul, ← add_smul, mul_comm x s]
/-- A space word that is other to `h` and silent to `w` leads out of the step: it turns `s` into `-s`. -/
theorem leads_out (w h b : R) (v : M) (s : ℝ) (bw : b * w = w * b) (bh : b * h = -(h * b)) (step : h • v = s • (w • v)) (comm : ∀ m : M, b • (s • m) = s • (b • m)) :
    h • (b • v) = (-s) • (w • (b • v)) := by
  have e : h * b = -(b * h) := by rw [bh, neg_neg]
  rw [smul_smul, e, neg_smul, mul_smul, step, comm, smul_smul, bw, mul_smul, neg_smul]
end InStep
#print axioms InStep.settled
#print axioms InStep.one_ray
#print axioms InStep.leads_out
