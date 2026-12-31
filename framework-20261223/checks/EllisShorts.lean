import Mathlib
/-! # What do the shortest waves do at cut after cut? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026.
A wave at a cut: some acts stay with it, some new waves are born. After the cut each wave is three times as many links long. -/
open Finset
namespace Shorts
/-- **1. Acts never get fewer at a cut.** What runs on less what runs back stays one. So all acts together are one and twice what runs back. -/
theorem never_fewer (ahead back : ℝ) (kept : ahead - back = 1) (h : 0 ≤ back) : ahead + back = 1 + 2 * back ∧ 1 ≤ ahead + back := ⟨by linarith, by linarith⟩
/-- **2. If each class of new waves makes at least r times itself again, they grow as r^n.** `next v i` is what is born in class i from amounts v in all classes. m is a mix that each cut multiplies by r at least. -/
theorem grows (k : ℕ) (T : Fin k → Fin k → ℝ) (hT : ∀ i j, 0 ≤ T i j) (r : ℝ) (hr : 0 ≤ r) (m : Fin k → ℝ) (hm : ∀ i, r * m i ≤ ∑ j, T i j * m j) (v : ℕ → Fin k → ℝ) (start : ∀ i, m i ≤ v 0 i) (cut : ∀ n i, ∑ j, T i j * v n j ≤ v (n + 1) i) : ∀ n i, r ^ n * m i ≤ v n i := by
  intro n; induction n with
  | zero => intro i; simpa using start i
  | succ n ih =>
    intro i
    calc r ^ (n + 1) * m i = r ^ n * (r * m i) := by ring
      _ ≤ r ^ n * ∑ j, T i j * m j := mul_le_mul_of_nonneg_left (hm i) (pow_nonneg hr n)
      _ = ∑ j, T i j * (r ^ n * m j) := by rw [mul_sum]; exact sum_congr rfl fun j _ => by ring
      _ ≤ ∑ j, T i j * v n j := sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (ih j) (hT i j)
      _ ≤ v (n + 1) i := cut n i
/-- **3. If it makes less than itself, they stay few.** With r < 1, and s new ones from the long waves at each cut, there are never more than s / (1 - r) beyond the first. -/
theorem stays (r s : ℝ) (h0 : 0 ≤ r) (h1 : r < 1) (v : ℕ → ℝ) (hv : v 0 ≤ s / (1 - r)) (cut : ∀ n, v (n + 1) ≤ r * v n + s) : ∀ n, v n ≤ s / (1 - r) := by
  have h : 0 < 1 - r := by linarith
  intro n; induction n with
  | zero => exact hv
  | succ n ih =>
    calc v (n + 1) ≤ r * v n + s := cut n
      _ ≤ r * (s / (1 - r)) + s := by nlinarith
      _ = s / (1 - r) := by field_simp; ring
/-- **4. Still space stays still.** The rule for a cut is even: nothing in, nothing out. -/
theorem still {E F : Type*} [AddCommGroup E] [AddCommGroup F] [Module ℝ E] [Module ℝ F] (cut : E →ₗ[ℝ] F) : cut 0 = 0 := map_zero cut
/-- 5. A wave is short only once. If its longest step for a link is at most π now, then after n cuts it is at most π / 3^n. -/
theorem short_once (θ : ℕ → ℝ) (h : θ 0 ≤ Real.pi) (cut : ∀ n, θ (n + 1) = θ n / 3) : ∀ n, θ n ≤ Real.pi / 3 ^ n := by
  intro n; induction n with
  | zero => simpa using h
  | succ n ih => rw [cut n, pow_succ, ← div_div]; linarith
end Shorts
#print axioms Shorts.never_fewer
#print axioms Shorts.grows
#print axioms Shorts.stays
#print axioms Shorts.still
#print axioms Shorts.short_once
