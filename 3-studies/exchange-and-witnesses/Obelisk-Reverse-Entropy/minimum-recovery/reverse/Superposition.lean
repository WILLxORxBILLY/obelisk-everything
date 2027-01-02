import Inverse

namespace Reverse
open RelationalEntropy
open scoped InnerProductSpace
noncomputable section
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]

/-- Fraction of total squared norm in the minus output of a balanced mixer. -/
def fraction (x y : E) (z : ℂ) :=
  ‖x - z • y‖ ^ 2 / (‖x - z • y‖ ^ 2 + ‖x + z • y‖ ^ 2)

theorem balance (x y : E) (z : ℂ) (h : x ≠ 0 ∨ y ≠ 0) (hz : z ≠ 0) :
    bits (fraction x y z) = 1 ↔ (z * ⟪x,y⟫_ℂ).re = 0 := by
  have pos : 0 < ‖x‖ ^ 2 + ‖z • y‖ ^ 2 := by
    rcases h with hx|hy
    · exact add_pos_of_pos_of_nonneg (pow_pos (norm_pos_iff.mpr hx) _) (sq_nonneg _)
    · exact add_pos_of_nonneg_of_pos (sq_nonneg _)
        (pow_pos (norm_pos_iff.mpr (smul_ne_zero hz hy)) _)
  rw [max_bit,fraction,norm_sub_sq (𝕜 := ℂ),norm_add_sq (𝕜 := ℂ),inner_smul_right]
  rw [div_eq_iff (by linarith : _ ≠ (0:ℝ))]
  change _ ↔ RCLike.re (z * ⟪x,y⟫_ℂ) = 0
  constructor <;> intro a <;> linarith

theorem two_phases (x y : E) (h : x ≠ 0 ∨ y ≠ 0) :
    bits (fraction x y 1) = 1 ∧ bits (fraction x y Complex.I) = 1 ↔
    ⟪x,y⟫_ℂ = 0 := by
  rw [balance x y 1 h one_ne_zero,balance x y _ h Complex.I_ne_zero]
  simp [Complex.ext_iff]

end
end Reverse
#print axioms Reverse.balance
#print axioms Reverse.two_phases
