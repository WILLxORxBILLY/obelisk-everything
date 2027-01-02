import FrameBase
open Matrix
namespace Frame
/-! ## A. Inside one place -/
/-- the four meanings of one witness, as words: neither, and its three acts -/
def meaning : Fin 4 → M := ![1, L0, L1, L2]
/-- **1. The four directions are the four meanings of one witness, done to what is held.** Neither gives u itself. -/
theorem directions_are_meanings (k : Fin 4) : meaning k *ᵥ u = Pi.single k 1 := by
  fin_cases k <;> ext i <;> fin_cases i <;>
    simp [meaning, u, L0, L1, L2, Matrix.mulVec, dotProduct, Fin.sum_univ_four, Pi.single, Function.update, Matrix.one_apply]
theorem turns_are_joint : (2 : ℝ) • T0 = (1 + L0) * (1 - R0) ∧ (2 : ℝ) • T1 = (1 + L1) * (1 - R1) ∧ (2 : ℝ) • T2 = (1 + L2) * (1 - R2) := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [T0, T1, T2, L0, L1, L2, R0, R1, R2, Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply] <;> norm_num
theorem words_used : P0 = L0 * R0 ∧ P1 = L1 * R1 := by
  refine ⟨?_, ?_⟩ <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [P0, P1, L0, L1, R0, R1, Matrix.mul_apply, Fin.sum_univ_four]
end Frame
