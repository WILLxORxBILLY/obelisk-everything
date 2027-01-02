import Mathlib
/-! `J` the kept thing, `w` what one act leaves sure. Both are sure, so in step: `w v = s (J v)`. Is the time of the act the lasting time? -/
namespace Lasts
variable {R M : Type*} [Ring R] [Algebra ℝ R] [AddCommGroup M] [Module R M] [Module ℝ M] [IsScalarTower ℝ R M] [SMulCommClass ℝ R M]

/-- **They stay in step under everything that is silent to both**, so under the three space words of the act: before, act, after. -/
theorem stay_in_step (J w a : R) (v : M) (s : ℝ) (wa : w * a = a * w) (Ja : J * a = a * J) (step : w • v = s • (J • v)) :
    w • (a • v) = s • (J • (a • v)) := by
  rw [smul_smul, wa, mul_smul, step, smul_comm a s, smul_smul a J, ← Ja, mul_smul]

/-- So in the cell of the act, `t w + X` is `(s t) J + X`: the time of the act is the kept one, forward or backward. -/
theorem same_time (J w a X : R) (v : M) (s t : ℝ) (wa : w * a = a * w) (Ja : J * a = a * J) (step : w • v = s • (J • v)) :
    (t • w + X) • (a • v) = ((s * t) • J + X) • (a • v) := by
  rw [add_smul, add_smul, smul_assoc, stay_in_step J w a v s wa Ja step, smul_smul, smul_assoc, mul_comm]
end Lasts
#print axioms Lasts.stay_in_step
#print axioms Lasts.same_time
