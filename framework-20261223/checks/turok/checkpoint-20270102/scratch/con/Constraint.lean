import OneWay
/-! # Ghost parity against Newton's law, with gravity's constraints kept

`H` expansion rate, `f2 = f₂²` strength of the Weyl term, `E` total Einstein coefficient.
The mass formula `m² = 2H² + f₂²E/2` is derived in `modes.py` from the full action; here it is a definition. -/
open Matrix
namespace GhostParity

noncomputable def ghostMassSq (H f2 E : ℝ) : ℝ := 2 * H ^ 2 + f2 * E / 2
/-- Einstein coefficient that the curvature of de Sitter space makes, `8H²/f₀²`, with `f₀² = -12λ² = -12/k`. -/
noncomputable def curvatureEinstein (H k : ℝ) : ℝ := 8 * H ^ 2 / (-12 / k)

theorem light_iff {H f2 E : ℝ} (hf : 0 < f2) : ghostMassSq H f2 E < 2 * H ^ 2 ↔ E < 0 := by
  unfold ghostMassSq
  constructor
  · intro h; by_contra hE; push Not at hE; have := mul_nonneg hf.le hE; linarith
  · intro h; have := mul_neg_of_pos_of_neg hf h; linarith

/-- If the stretched swap is a ghost parity of the de Sitter world, the ghost has `m² < 2H²`. -/
theorem ghost_parity_forces_light_ghost {H f2 k : ℝ} (hH : H ≠ 0) (hf : 0 < f2)
    (h : IsGhostParity (nullG k) (swap (2 * H ^ 2))) :
    ghostMassSq H f2 (curvatureEinstein H k) < 2 * H ^ 2 := by
  have hρ : (0 : ℝ) < 2 * H ^ 2 := by positivity
  have hk : 0 < k := pos_of_mul_pos_left ((swap_is_ghost_parity_iff hρ.ne').1 h) hρ.le
  rw [light_iff hf, curvatureEinstein]
  exact div_neg_of_pos_of_neg (by positivity) (div_neg_of_neg_of_pos (by norm_num) hk)

/-- So a ghost at or above that mass, which Newton's law inside the horizon needs, excludes this ghost parity. -/
theorem heavy_ghost_excludes_ghost_parity {H f2 k : ℝ} (hH : H ≠ 0) (hf : 0 < f2)
    (hm : 2 * H ^ 2 ≤ ghostMassSq H f2 (curvatureEinstein H k)) :
    ¬ IsGhostParity (nullG k) (swap (2 * H ^ 2)) :=
  fun h => absurd (ghost_parity_forces_light_ghost hH hf h) (not_lt.2 hm)

/-- There is a window where ghost parity holds and `m² > 0`, so the graviton itself has the right sign. -/
theorem window {H f2 k : ℝ} (hH : H ≠ 0) :
    0 < ghostMassSq H f2 (curvatureEinstein H k) ↔ f2 * k < 6 := by
  have e : ghostMassSq H f2 (curvatureEinstein H k) = H ^ 2 * (6 - f2 * k) / 3 := by
    unfold ghostMassSq curvatureEinstein; field_simp; ring
  have h2 : 0 < H ^ 2 := by positivity
  rw [e]
  constructor
  · intro h; by_contra hc; push Not at hc
    have := mul_nonneg h2.le (sub_nonneg.2 hc); nlinarith
  · intro h; have := mul_pos h2 (sub_pos.2 h); linarith
end GhostParity
#print axioms GhostParity.heavy_ghost_excludes_ghost_parity
#print axioms GhostParity.window
