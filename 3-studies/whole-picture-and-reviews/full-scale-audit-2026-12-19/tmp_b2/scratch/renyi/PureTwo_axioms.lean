import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.NormNum

/-! Exact expectation bound for two arbitrary complex square-root filters on a
Schmidt vector proportional to (2,1). The normalized weights in the contraction
are the products of the Schmidt amplitudes. This file proves the bilinear bound
and its maximizer, not the general operator interpolation theorem. -/
set_option autoImplicit false
noncomputable section
open scoped BigOperators
namespace TwoFilterWitness

abbrev IJ := Bool × Bool
abbrev Entries := IJ → ℂ

def coeff (i : Bool) : ℂ := if i then 1 else 2
def weight (ij : IJ) : ℂ := coeff ij.1 * coeff ij.2 / 5
def score (x y : Entries) : ℂ := ∑ i, weight i * (x i * y i)
def hsSq (x : Entries) : ℝ := ∑ i, ‖x i‖ ^ 2

private lemma weight_bound (i : IJ) : ‖weight i‖ ≤ (4/5 : ℝ) := by
  obtain ⟨i,j⟩ := i
  cases i <;> cases j <;> norm_num [weight, coeff]

/-- The pure-state product expectation is at most 4/5 even for general complex
Hilbert–Schmidt unit factors, without diagonal or positivity hypotheses. -/
theorem competitor_bound (x y : Entries) (hx : hsSq x = 1) (hy : hsSq y = 1) :
    ‖score x y‖ ≤ 4/5 := by
  have h : ∑ i, ‖x i‖ * ‖y i‖ ≤ 1 := by
    have hcs := Real.sum_mul_le_sqrt_mul_sqrt Finset.univ (fun i => ‖x i‖) (fun i => ‖y i‖)
    change (∑ i, ‖x i‖ * ‖y i‖) ≤ Real.sqrt (hsSq x) * Real.sqrt (hsSq y) at hcs
    simpa [hx, hy] using hcs
  calc
    ‖score x y‖ ≤ ∑ i, ‖weight i * (x i * y i)‖ := norm_sum_le _ _
    _ ≤ ∑ i, (4/5 : ℝ) * (‖x i‖ * ‖y i‖) := by
      apply Finset.sum_le_sum
      intro i hi
      rw [norm_mul, norm_mul]
      exact mul_le_mul_of_nonneg_right (weight_bound i) (mul_nonneg (norm_nonneg _) (norm_nonneg _))
    _ = (4/5 : ℝ) * (∑ i, ‖x i‖ * ‖y i‖) := (Finset.mul_sum ..).symm
    _ ≤ 4/5 := by linarith

def projector (i : IJ) : ℂ := if i = (false,false) then 1 else 0

def diagFactor (i : IJ) : ℂ := if i.1 = i.2 then coeff i.1 else 0

/-- A valid, attaining pair of normalized density factors. -/
theorem attained : hsSq projector = 1 ∧ score projector projector = 4/5 := by
  norm_num [score, weight, coeff, hsSq, Fintype.sum_prod_type, Fintype.sum_bool, projector]

/-- The marginal filters have product scale 1/5 relative to two diag(2,1) factors. -/
theorem marginal_expectation : score diagFactor diagFactor / 5 = 17/25 := by
  norm_num [score, weight, coeff, Fintype.sum_prod_type, Fintype.sum_bool, diagFactor]

theorem strict_certificate : ((4/5 : ℚ)^3 - (17/25 : ℚ)^2) = 31/625 ∧
    (4/5 : ℚ)^2 < 17/25 := by norm_num

#print axioms competitor_bound
#print axioms attained
#print axioms marginal_expectation
#print axioms strict_certificate
end TwoFilterWitness


#print axioms TwoFilterWitness.competitor_bound
#print axioms TwoFilterWitness.attained
#print axioms TwoFilterWitness.marginal_expectation
#print axioms TwoFilterWitness.strict_certificate
