import Mathlib.Analysis.Complex.Norm
import Mathlib.Basic.Complex.BigOperators
import Mathlib.LinearAlgebra.Matrix.Trace

set_option autoImplicit false

open scoped BigOperators Matrix ComplexConjugate

noncomputable section

namespace MarginalNormalization

variable {A B K D : Type*}

/-- The joint coefficient operator, with rows indexed by the two systems. -/
def jointCoefficients (X : A → Matrix B K ℂ) : Matrix (A × B) K ℂ :=
  fun (a, b) k => X a b k

/-- Partial trace over the first system, in the given product basis. -/
def partialTraceA [Fintype A] (M : Matrix (A × B) (A × B) ℂ) : Matrix B B ℂ :=
  fun b c => ∑ a, M (a, b) (a, c)

/-- The coefficient Gram marginal on the second system. -/
def marginal [Fintype A] [Fintype K] (X : A → Matrix B K ℂ) : Matrix B B ℂ :=
  ∑ a, X a * (X a)ᴴ

/-- The slice Gram sum is exactly the partial trace of the joint Gram. -/
theorem partialTraceA_joint_gram [Fintype A] [Fintype K] (X : A → Matrix B K ℂ) :
    partialTraceA (jointCoefficients X * (jointCoefficients X)ᴴ) = marginal X := by
  apply Matrix.ext
  intro b c
  simp only [partialTraceA, marginal, Matrix.sum_apply, Matrix.mul_apply,
    Matrix.conjTranspose_apply, jointCoefficients]

/-- Squared Hilbert–Schmidt norm as a real sum of squared entry moduli. -/
def hsSq [Fintype B] [Fintype K] (M : Matrix B K ℂ) : ℝ :=
  ∑ b, ∑ k, ‖M b k‖ ^ 2

/-- Squared Hilbert–Schmidt norm is the real part of the left Gram trace. -/
theorem hsSq_eq_re_trace_gram [Fintype B] [Fintype K] (M : Matrix B K ℂ) :
    hsSq M = (Matrix.trace (M * Mᴴ)).re := by
  simp only [hsSq, Matrix.trace, Matrix.diag_apply, Matrix.mul_apply, Matrix.conjTranspose_apply,
    Complex.re_sum, Complex.sq_norm, Complex.star_def, Complex.mul_conj, Complex.ofReal_re]

/-- Flattening the two row indices preserves the sum of squared slice norms. -/
theorem hsSq_jointCoefficients [Fintype A] [Fintype B] [Fintype K] (X : A → Matrix B K ℂ) :
    hsSq (jointCoefficients X) = ∑ a, hsSq (X a) := by
  simp only [hsSq, Fintype.sum_prod_type, jointCoefficients]

/-- The Gram of all slices after a common left filter is the congruence of the marginal. -/
theorem marginal_filter [Fintype A] [Fintype B] [Fintype K]
    (X : A → Matrix B K ℂ) (F : Matrix D B ℂ) :
    marginal (fun a => F * X a) = F * marginal X * Fᴴ := by
  simp only [marginal, Matrix.mul_sum, Matrix.sum_mul, Matrix.conjTranspose_mul, Matrix.mul_assoc]

/-- An exact whitening certificate gives equality of the filtered marginal and the filter Gram. -/
theorem filtered_gram_of_whitening [Fintype A] [Fintype B] [Fintype K] [DecidableEq B]
    (X : A → Matrix B K ℂ) (W : Matrix B B ℂ) (L : Matrix D B ℂ)
    (hW : W * marginal X * Wᴴ = 1) :
    marginal (fun a => L * W * X a) = L * Lᴴ := by
  calc
    marginal (fun a => L * W * X a) = marginal (fun a => L * (W * X a)) := by
      simp only [Matrix.mul_assoc]
    _ = L * marginal (fun a => W * X a) * Lᴴ := marginal_filter _ _
    _ = L * Lᴴ := by rw [marginal_filter, hW, Matrix.mul_one]

/-- The complex trace of the Gram sum equals the trace of the density factor's right Gram. -/
theorem filtered_trace_of_whitening [Fintype A] [Fintype B] [Fintype K] [Fintype D]
    [DecidableEq B] (X : A → Matrix B K ℂ) (W : Matrix B B ℂ) (L : Matrix D B ℂ)
    (hW : W * marginal X * Wᴴ = 1) :
    (∑ a, Matrix.trace ((L * W * X a) * (L * W * X a)ᴴ)) = Matrix.trace (Lᴴ * L) := by
  rw [← Matrix.trace_sum]
  change Matrix.trace (marginal (fun a => L * W * X a)) = _
  rw [filtered_gram_of_whitening X W L hW, Matrix.trace_mul_comm]

/-- The squared joint norm after whitening and filtering is exactly the squared filter norm. -/
theorem hsSq_sum_of_whitening [Fintype A] [Fintype B] [Fintype K] [Fintype D]
    [DecidableEq B] (X : A → Matrix B K ℂ) (W : Matrix B B ℂ) (L : Matrix D B ℂ)
    (hW : W * marginal X * Wᴴ = 1) :
    (∑ a, hsSq (L * W * X a)) = hsSq L := by
  simp only [hsSq_eq_re_trace_gram]
  rw [← Complex.re_sum, filtered_trace_of_whitening X W L hW, Matrix.trace_mul_comm]

/-- If `S = Lᴴ * L`, the filtered joint coefficient operator has squared norm `Re Tr S`.
In particular, a trace-one density factor gives boundary squared norm one. -/
theorem hsSq_joint_of_density_factor [Fintype A] [Fintype B] [Fintype K] [Fintype D]
    [DecidableEq B] (X : A → Matrix B K ℂ) (W : Matrix B B ℂ) (L : Matrix D B ℂ)
    (S : Matrix B B ℂ) (hW : W * marginal X * Wᴴ = 1) (hS : Lᴴ * L = S) :
    hsSq (jointCoefficients (fun a => L * W * X a)) = (Matrix.trace S).re := by
  rw [hsSq_jointCoefficients, hsSq_sum_of_whitening X W L hW, hsSq_eq_re_trace_gram,
    Matrix.trace_mul_comm L Lᴴ, hS]

/-- Left-composing an exact whitening factor with a unitary phase preserves whitening.
Only the right-unitarity equation is needed. -/
theorem whitening_after_phase [Fintype A] [Fintype B] [Fintype K] [DecidableEq B]
    (X : A → Matrix B K ℂ) (V U : Matrix B B ℂ)
    (hV : V * marginal X * Vᴴ = 1) (hU : U * Uᴴ = 1) :
    (U * V) * marginal X * (U * V)ᴴ = 1 := by
  calc
    (U * V) * marginal X * (U * V)ᴴ = U * (V * marginal X * Vᴴ) * Uᴴ := by
      simp only [Matrix.conjTranspose_mul, Matrix.mul_assoc]
    _ = 1 := by rw [hV, Matrix.mul_one, hU]

/-- The trace-one specialization with separate whitening and unitary phase certificates. -/
theorem hsSq_joint_eq_one [Fintype A] [Fintype B] [Fintype K] [Fintype D]
    [DecidableEq B] (X : A → Matrix B K ℂ) (V U : Matrix B B ℂ) (L : Matrix D B ℂ)
    (hV : V * marginal X * Vᴴ = 1) (hU : U * Uᴴ = 1)
    (hL : Matrix.trace (Lᴴ * L) = 1) :
    hsSq (jointCoefficients (fun a => L * (U * V) * X a)) = 1 := by
  rw [hsSq_joint_of_density_factor X (U * V) L (Lᴴ * L)
    (whitening_after_phase X V U hV hU) rfl, hL, Complex.one_re]

/-- A nonempty finite instance: one coefficient slice, identity whitening and density. -/
example : hsSq (jointCoefficients (fun _ : Fin 1 => (1 : Matrix (Fin 1) (Fin 1) ℂ))) = 1 := by
  let I : Matrix (Fin 1) (Fin 1) ℂ := 1
  have hV : I * marginal (fun _ : Fin 1 => I) * Iᴴ = 1 := by simp [I, marginal]
  have hU : I * Iᴴ = 1 := by simp [I]
  have hL : Matrix.trace (Iᴴ * I) = 1 := by simp [I]
  simpa [I] using hsSq_joint_eq_one (fun _ : Fin 1 => I) I I I hV hU hL

#print axioms partialTraceA_joint_gram
#print axioms hsSq_eq_re_trace_gram
#print axioms hsSq_jointCoefficients
#print axioms marginal_filter
#print axioms filtered_gram_of_whitening
#print axioms filtered_trace_of_whitening
#print axioms hsSq_sum_of_whitening
#print axioms hsSq_joint_of_density_factor
#print axioms whitening_after_phase
#print axioms hsSq_joint_eq_one

end MarginalNormalization
