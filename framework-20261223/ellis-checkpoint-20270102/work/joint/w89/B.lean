import Mathlib
/-! # Why four directions. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 89. -/
open Finset Filter Topology
set_option linter.unusedSectionVars false
namespace Four
/-! ## Size. A past of size L in a start with room has c L^2 places (run 85), a region of that size in d directions has L^d. So the mean number of places in common is (c L^2)^2 / L^d. -/
def shared (c : ℝ) (d : ℕ) (L : ℝ) : ℝ := (c * L ^ 2) ^ 2 / L ^ d
/-- **5. Up to three directions: the larger, the more in common, without end.** -/
theorem more (c : ℝ) (hc : 0 < c) (d : ℕ) (h : d ≤ 3) : Tendsto (shared c d) atTop atTop := by
  have e : ∀ᶠ L : ℝ in atTop, c ^ 2 * L ^ (4 - d) = shared c d L := by
    filter_upwards [eventually_gt_atTop 0] with L hL
    have : L ^ 4 = L ^ (4 - d) * L ^ d := by rw [← pow_add]; congr 1; omega
    simp only [shared]; rw [mul_pow, ← pow_mul, show 2 * 2 = 4 from rfl, this]; field_simp; ring
  exact (Tendsto.const_mul_atTop (by positivity) (tendsto_pow_atTop (by omega))).congr' e
/-- **6. Four: never more, however large.** -/
theorem edge (c L : ℝ) (hL : 0 < L) : shared c 4 L = c ^ 2 := by simp only [shared]; field_simp; ring
/-- **7. From five on: the larger, the less, down to nothing.** -/
theorem less (c : ℝ) (d : ℕ) (h : 5 ≤ d) : Tendsto (shared c d) atTop (𝓝 0) := by
  have e : ∀ᶠ L : ℝ in atTop, c ^ 2 * (L ^ (d - 4))⁻¹ = shared c d L := by
    filter_upwards [eventually_gt_atTop 0] with L hL
    have : L ^ d = L ^ (d - 4) * L ^ 4 := by rw [← pow_add]; congr 1; omega
    simp only [shared]; rw [mul_pow, ← pow_mul, show 2 * 2 = 4 from rfl, this]; field_simp; ring
  have l : Tendsto (fun L : ℝ => c ^ 2 * (L ^ (d - 4))⁻¹) atTop (𝓝 (c ^ 2 * 0)) := (tendsto_inv_atTop_zero.comp (tendsto_pow_atTop (by omega))).const_mul _
  rw [mul_zero] at l; exact l.congr' e
/-! ## From below: what is left for lengths to tell -/
/-- **8. In three directions nothing.** There each link has one thing round it that can be told, its bend, and the law is a strength times the bend (run 87). So where the law reads nothing, all that can be told is nothing. -/
theorem nothing_left {L K : Type*} [Field K] (bend law : L → K) (strength : K) (s : strength ≠ 0) (one : ∀ l, law l = strength * bend l) (still : ∀ l, law l = 0) (told : L → K) (only : ∀ l, ∃ c, told l = c * bend l) : ∀ l, told l = 0 := fun l => by
  obtain ⟨c, hc⟩ := only l
  have := still l; rw [one] at this
  rw [hc, (mul_eq_zero.1 this).resolve_left s, mul_zero]
/-- the kinds of waves of lengths in D directions (run 88: none, none, 2, 5) -/
def waves (D : ℕ) : ℕ := D * (D - 3) / 2
/-- the laws of lengths for long waves, by hand: tables over threes of directions. 0, 1, 10, 50 -/
def laws (D : ℕ) : ℕ := D.choose 3 * (D + 1).choose 3 / 4
def metrics (D : ℕ) : ℕ := D * (D + 1) / 2
theorem some_waves (D : ℕ) : 0 < waves D ↔ 4 ≤ D := by
  constructor
  · intro h; by_contra g
    have : D = 0 ∨ D = 1 ∨ D = 2 ∨ D = 3 := by omega
    rcases this with r | r | r | r <;> subst r <;> simp [waves] at h
  · intro h; obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le h
    have : 2 ≤ (4 + n) * (4 + n - 3) := by have : 4 + n - 3 = 1 + n := by omega
                                           rw [this]; nlinarith
    exact Nat.div_pos this (by norm_num)
/-- **9. The vise.** D directions in all, one of them the order of making, so D - 1 of space. Lengths have news of their own, and two pasts have more in common the larger they are: that is so for D = 4, and for no other number. -/
theorem vise (c : ℝ) (hc : 0 < c) (D : ℕ) : (0 < waves D ∧ Tendsto (shared c (D - 1)) atTop atTop) ↔ D = 4 := by
  rw [some_waves]
  constructor
  · rintro ⟨a, b⟩
    by_contra g
    rcases (show D = 5 ∨ 6 ≤ D by omega) with r | r
    · subst r
      have : Tendsto (shared c 4) atTop (𝓝 (c ^ 2)) := tendsto_const_nhds.congr' (by filter_upwards [eventually_gt_atTop 0] with L hL using (edge c L hL).symm)
      exact not_tendsto_nhds_of_tendsto_atTop b _ this
    · exact not_tendsto_nhds_of_tendsto_atTop b _ (less c (D - 1) (by omega))
  · rintro rfl; exact ⟨le_rfl, more c hc 3 le_rfl⟩
/-- **10. What the law is made of.** The law of lengths takes three directions at a time. In four it leaves one, so it has as many tables as directions have: as many as metrics. With fewer directions there are fewer laws than metrics, with more there are more. -/
theorem three_of_four : laws 4 = metrics 4 ∧ (∀ D, D ≤ 3 → laws D ≤ metrics D) ∧ laws 5 = 50 ∧ metrics 5 = 15 ∧ laws 6 = 175 ∧ metrics 6 = 21 := by
  refine ⟨by norm_num [laws, metrics, Nat.choose], fun D h => ?_, by norm_num [laws, Nat.choose], by norm_num [metrics], by norm_num [laws, Nat.choose], by norm_num [metrics]⟩
  have : D = 0 ∨ D = 1 ∨ D = 2 ∨ D = 3 := by omega
  rcases this with r | r | r | r <;> subst r <;> norm_num [laws, metrics, Nat.choose]
end Four
