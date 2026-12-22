import Mathlib.Data.Matrix.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic

set_option autoImplicit false

namespace MomentumZero

/-- The momentum-zero sign matrix, with eigenvalues `±√2`. -/
noncomputable def D : Matrix (Fin 2) (Fin 2) ℝ :=
  !![(Real.sqrt 2), 0; 0, -(Real.sqrt 2)]

/-- The two KW sign idempotents in the two-dimensional momentum-zero model. -/
noncomputable def Pplus : Matrix (Fin 2) (Fin 2) ℝ :=
  (1 / 2 : ℝ) • (1 + (Real.sqrt 2)⁻¹ • D)

noncomputable def Pminus : Matrix (Fin 2) (Fin 2) ℝ :=
  (1 / 2 : ℝ) • (1 - (Real.sqrt 2)⁻¹ • D)

theorem idempotents :
    Pplus * Pplus = Pplus ∧
    Pminus * Pminus = Pminus ∧
    Pplus * Pminus = 0 ∧
    Pplus + Pminus = 1 := by
  have hs : (Real.sqrt 2) ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hs_ne : Real.sqrt 2 ≠ 0 := by positivity
  have hcalc : (Real.sqrt 2)⁻¹ * (Real.sqrt 2)⁻¹ * 2 = 1 / 2 := by
    field_simp [hs_ne]
    nlinarith [hs]
  constructor
  · ext i j <;> fin_cases i <;> fin_cases j <;>
      simp [Pplus, D, Matrix.mul_apply, Matrix.add_apply, Matrix.one_apply,
        Matrix.zero_apply] <;> ring_nf <;> nlinarith [hs]
  constructor
  · ext i j <;> fin_cases i <;> fin_cases j <;>
      simp [Pminus, D, Matrix.mul_apply, Matrix.add_apply, Matrix.one_apply,
        Matrix.zero_apply] <;> ring_nf <;> nlinarith [hs]
  constructor
  · ext i j <;> fin_cases i <;> fin_cases j <;>
      simp [Pplus, Pminus, D, Matrix.mul_apply, Matrix.add_apply, Matrix.one_apply,
        Matrix.zero_apply] <;> ring_nf <;> nlinarith [hs]
  · ext i j <;> fin_cases i <;> fin_cases j <;>
      simp [Pplus, Pminus, Matrix.add_apply, Matrix.one_apply, Matrix.zero_apply] <;> ring

end MomentumZero
