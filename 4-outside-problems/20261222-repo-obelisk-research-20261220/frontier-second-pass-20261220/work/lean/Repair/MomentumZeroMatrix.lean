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
  have h : Real.sqrt 2 ≠ 0 := by positivity
  have hp : Pplus = !![(1 : ℝ), 0; 0, 0] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Pplus, D, Matrix.one_apply, h] <;> norm_num
  have hm : Pminus = !![(0 : ℝ), 0; 0, 1] := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [Pminus, D, Matrix.one_apply, h] <;> norm_num
  rw [hp, hm]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    norm_num [Matrix.mul_apply, Matrix.one_apply, Fin.sum_univ_two]

end MomentumZero
