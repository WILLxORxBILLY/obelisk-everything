import Mathlib.Analysis.Complex.Basic
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# Determinant-normalized dual lift in dimension two

On invertible matrices, C is a multiplicative involution reversing the
determinant. A unit-modulus determinant suffices for invariance of the
action on Hermitian matrices. The antisymmetric two-copy amplitude instead
transforms by the determinant itself.
-/

namespace DualLift
open scoped Matrix
noncomputable section

abbrev Mat := Matrix (Fin 2) (Fin 2) ℂ

/-- Division by the determinant. Lean's total inverse gives zero on singular
matrices. Only the invertible locus is used for the involution. -/
def C (U : Mat) : Mat := U.det⁻¹ • U

theorem det_C (U : Mat) : (C U).det = U.det⁻¹ := by
  rw [C, Matrix.det_smul, Fintype.card_fin, sq, mul_assoc]
  by_cases h : U.det = 0
  · simp [h]
  · rw [inv_mul_cancel₀ h, mul_one]

theorem involution (U : Mat) (h : U.det ≠ 0) : C (C U) = U := by
  rw [C, det_C, inv_inv, C, smul_smul, mul_inv_cancel₀ h, one_smul]

theorem multiplicative (U V : Mat) : C (U * V) = C U * C V := by
  rw [C, Matrix.det_mul, mul_inv, C, C, Matrix.smul_mul, Matrix.mul_smul, smul_smul]

theorem fixed_of_det_one (U : Mat) (h : U.det = 1) : C U = U := by
  simp [C, h]

/-- The two sandwich actions agree for every H, in particular for Hermitian H. -/
theorem same_action (U H : Mat) (h : ‖U.det‖ = 1) :
    C U * H * (C U)ᴴ = U * H * Uᴴ := by
  have hphase : U.det⁻¹ * star (U.det⁻¹) = 1 := by
    rw [Complex.star_def, Complex.mul_conj', norm_inv, h]
    simp
  rw [C, Matrix.conjTranspose_smul, Matrix.smul_mul, Matrix.smul_mul,
    Matrix.mul_smul, smul_smul, hphase, one_smul]

/-- Antisymmetric two-copy amplitude, represented by its coefficient matrix. -/
def pair : Mat := !![0, 1; -1, 0]

/-- Applying U to each copy acts by transpose on the second coefficient index. -/
theorem pair_action (U : Mat) : U * pair * Uᵀ = U.det • pair := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [pair, Matrix.mul_apply, Fin.sum_univ_two, Matrix.det_fin_two] <;> ring

theorem dual_pair_action (U : Mat) : C U * pair * (C U)ᵀ = U.det⁻¹ • pair := by
  rw [pair_action, det_C]

#print axioms det_C
#print axioms involution
#print axioms multiplicative
#print axioms fixed_of_det_one
#print axioms same_action
#print axioms pair_action
#print axioms dual_pair_action

end
end DualLift
