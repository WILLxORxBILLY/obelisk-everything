import Mathlib
/-! # What does the news do at a seam? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026.
The rule of `WAVES.md`: sin² of half the step for a tick = tick² beside a link² × the sum of the three sin² of half the steps for a link. T = tick² beside a fine link². A coarse link is three fine ones, so there it is T / 9. -/
open Real
namespace Bounce
/-- **1. The shortest news is shut in.** In the coarse part no wave beats faster than this, in any direction. -/
theorem shut_in (T w : ℝ) (k : Fin 3 → ℝ) (hT : 0 ≤ T) (rule : sin (w / 2) ^ 2 = T / 9 * (sin (k 0 / 2) ^ 2 + sin (k 1 / 2) ^ 2 + sin (k 2 / 2) ^ 2)) : sin (w / 2) ^ 2 ≤ T / 3 := by
  have a := sin_sq_le_one (k 0 / 2); have b := sin_sq_le_one (k 1 / 2); have c := sin_sq_le_one (k 2 / 2)
  rw [rule]; nlinarith
/-- **2. In the fine part waves run that beat faster,** up to three times the tick² and not a third of it. -/
theorem runs_in_fine (T s : ℝ) (hT : 0 < T) (h0 : 0 ≤ s) (h : s ≤ 3 * T) : ∃ k : ℝ, s = T * (sin (k / 2) ^ 2 + sin (k / 2) ^ 2 + sin (k / 2) ^ 2) := by
  have hq0 : 0 ≤ s / (3 * T) := by positivity
  have hq1 : s / (3 * T) ≤ 1 := by rw [div_le_one (by positivity)]; exact h
  refine ⟨2 * arcsin (√(s / (3 * T))), ?_⟩
  have h1 : √(s / (3 * T)) ≤ 1 := le_of_le_of_eq (sqrt_le_sqrt hq1) sqrt_one
  rw [mul_div_cancel_left₀ _ (two_ne_zero), sin_arcsin (by linarith [sqrt_nonneg (s / (3 * T))]) h1, sq_sqrt hq0]; field_simp; ring
/-- **3. Straight up it is stricter:** with steps in one direction only, a wave that goes through beats at most like T / 9. -/
theorem straight_up (T w k : ℝ) (hT : 0 ≤ T) (rule : sin (w / 2) ^ 2 = T / 9 * sin (k / 2) ^ 2) : sin (w / 2) ^ 2 ≤ T / 9 := by
  have a := sin_sq_le_one (k / 2); rw [rule]; nlinarith
/-- **4. The tick must go by the fine links.** If the tick fits the coarse links as closely as it can (tick² = 1/3 of a coarse link², so 3 of a fine one), then in the fine part some wave has no step at all. -/
theorem tick_by_the_fine : ¬ ∃ w : ℝ, sin (w / 2) ^ 2 = 3 * (sin (π / 2) ^ 2 + sin (π / 2) ^ 2 + sin (π / 2) ^ 2) := by
  rintro ⟨w, h⟩; rw [sin_pi_div_two] at h; have := sin_sq_le_one (w / 2); linarith
end Bounce
#print axioms Bounce.shut_in
#print axioms Bounce.runs_in_fine
#print axioms Bounce.straight_up
#print axioms Bounce.tick_by_the_fine
