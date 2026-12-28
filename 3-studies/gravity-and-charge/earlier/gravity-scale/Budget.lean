import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! Each transported contribution has bounded norm. This is the entire input
about probe cost. Orthogonal summands may be incorporated in a larger space. -/
namespace QueryBudget
set_option autoImplicit false

variable {E : Type} [NormedAddCommGroup E]

theorem cap (x : ℕ → E) (m : ℕ) (d : ℝ)
    (h : ∀ k < m, ‖x k‖ ≤ d) :
    ‖∑ k ∈ Finset.range m, x k‖^2 ≤ (m : ℝ)^2 * d^2 := by
  have hsum : ‖∑ k ∈ Finset.range m, x k‖ ≤ (m : ℝ) * d := by
    apply (norm_sum_le _ _).trans
    calc
      _ ≤ ∑ _k ∈ Finset.range m, d :=
        Finset.sum_le_sum (fun k hk => h k (Finset.mem_range.mp hk))
      _ = _ := by simp
  rw [← mul_pow]
  exact pow_le_pow_left₀ (norm_nonneg _) hsum 2

/-- For positive one-tick intensity d², a blank record cannot beat
the normalized quadratic release envelope. -/
theorem fraction_bound (x : ℕ → E) (k m : ℕ) (d : ℝ) (hd : 0 < d)
    (h : ∀ j < k, ‖x j‖ ≤ d) :
    ‖∑ j ∈ Finset.range k, x j‖^2 / ((m : ℝ)^2 * d^2) ≤ (k : ℝ)^2 / (m : ℝ)^2 := by
  calc
    _ ≤ ((k : ℝ)^2 * d^2) / ((m : ℝ)^2 * d^2) :=
      div_le_div_of_nonneg_right (cap x k d h) (by positivity)
    _ = _ := mul_div_mul_right _ _ (by positivity : d^2 ≠ 0)

theorem calibration (G H a T : ℝ) (hh : 0 < H) (ha : 0 < a) (ht : 0 ≤ T)
    (norm : G = T^2 / (2*H)) (bound : (2*H)*G ≤ a^2) :
    T ≤ a := by
  have hz : (2*H)*G = T^2 := by
    rw [norm]
    exact mul_div_cancel₀ _ (by positivity)
  rw [hz] at bound
  nlinarith

#print axioms cap
#print axioms fraction_bound
#print axioms calibration
end QueryBudget
