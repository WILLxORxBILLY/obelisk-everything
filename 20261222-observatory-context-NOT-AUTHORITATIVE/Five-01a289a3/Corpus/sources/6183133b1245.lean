import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Sharp lower bound on the mean tick of a discrete response.
For a CDF starting at zero the increments are probability masses. The
algebraic bound only uses the upper envelope and final normalization. -/

set_option autoImplicit false
namespace Lag

/-- Tick k+1 carries the increment between samples k and k+1. -/
def meanTick (m : ℕ) (F : ℕ → ℝ) : ℝ :=
  ∑ k ∈ Finset.range m, ((k : ℝ) + 1) * (F (k+1) - F k)

/-- The maximal cumulative response on the observation interval 0,…,m. -/
noncomputable def ramp (m k : ℕ) : ℝ := (k : ℝ)^2 / (m : ℝ)^2

theorem by_parts (m : ℕ) (F : ℕ → ℝ) :
    meanTick m F = (m : ℝ) * F m - ∑ k ∈ Finset.range m, F k := by
  unfold meanTick
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Finset.sum_range_succ, Finset.sum_range_succ, ih, Nat.cast_succ]
    ring

private theorem squares (m : ℕ) :
    ∑ k ∈ Finset.range m, (k : ℝ)^2 =
      (m : ℝ) * (m - 1 : ℝ) * (2 * m - 1) / 6 := by
  induction m with
  | zero => simp
  | succ m ih =>
    rw [Finset.sum_range_succ, ih, Nat.cast_succ]
    ring

theorem ramp_end {m : ℕ} (hm : 0 < m) : ramp m m = 1 := by
  exact div_self (by positivity)

theorem ramp_mean {m : ℕ} (hm : 0 < m) :
    meanTick m (ramp m) = ((m : ℝ) + 1) * (4*m - 1) / (6*m) := by
  rw [by_parts, ramp_end hm]
  unfold ramp
  rw [← Finset.sum_div, squares]
  have hn : (m : ℝ) ≠ 0 := by positivity
  field_simp
  ring

theorem sharp_bound {m : ℕ} (hm : 0 < m) (F : ℕ → ℝ)
    (hend : F m = 1) (hcap : ∀ k < m, F k ≤ ramp m k) :
    ((m : ℝ) + 1) * (4*m - 1) / (6*m) ≤ meanTick m F := by
  rw [← ramp_mean hm, by_parts, by_parts, ramp_end hm, hend]
  exact sub_le_sub_left (Finset.sum_le_sum fun k hk => hcap k (Finset.mem_range.mp hk)) _

/-- No strict shortfall on any tick can attain the minimum mean. -/
theorem sharp_eq_iff {m : ℕ} (hm : 0 < m) (F : ℕ → ℝ)
    (hend : F m = 1) (hcap : ∀ k < m, F k ≤ ramp m k) :
    meanTick m F = ((m : ℝ) + 1) * (4*m - 1) / (6*m) ↔
      ∀ k < m, F k = ramp m k := by
  rw [← ramp_mean hm, by_parts, by_parts, ramp_end hm, hend, sub_right_inj]
  have h : ∀ k ∈ Finset.range m, F k ≤ ramp m k :=
    fun k hk => hcap k (Finset.mem_range.mp hk)
  simp only [Finset.sum_eq_sum_iff_of_le h, Finset.mem_range]

#print axioms ramp_mean
#print axioms sharp_bound
#print axioms sharp_eq_iff
end Lag
