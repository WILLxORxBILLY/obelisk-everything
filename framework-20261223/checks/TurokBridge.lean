import Obelisk.Distinctions
import Mathlib
/-! # Obelisk's two exchanges as the Boyle–Turok mirror and duality (framework session, Dec 26)
Built against the existing v6 core (Lean 4.36.0, Mathlib v4.36.0); see `build_v6root.sh`.
The size of a universe with radiation `r`, vacuum energy `L` and curvature `κ` obeys
ȧ² = P(a)/3 with P(a) = r − 3κa² + La⁴ (Boyle–Turok, arXiv:2109.06204, eq. 3). Read a port (u, v)
as the size a = a₀·u/v with a₀⁴ = r/L. Then `exchBoth` is the mirror a ↦ −a through the bang and
`exchIs` is the duality a ↦ a₀²/a that swaps the bang (`is`, a = 0) with the infinite future
(`isNot`, v = 0); `both` (a = a₀) is where radiation equals vacuum energy. Each maps solutions to
solutions with the same time. This covers only that background (no ordinary matter), as the
nested Turok report (`related/TUROK.md`, §2.1) says. -/
open Obelisk.ExteriorField Obelisk.Distinctions

noncomputable section
def P (r κ L a : ℝ) : ℝ := r - 3 * κ * a ^ 2 + L * a ^ 4
def size (a₀ : ℝ) (p : Port ℝ) : ℝ := a₀ * (p.u / p.v)

theorem exchBoth_is_mirror (a₀ : ℝ) (p : Port ℝ) : size a₀ (exchBoth p) = - size a₀ p := by
  simp only [size, exchBoth, div_neg, mul_neg]

theorem exchIs_is_duality (a₀ : ℝ) (p : Port ℝ) (hu : p.u ≠ 0) (hv : p.v ≠ 0) (ha : a₀ ≠ 0) :
    size a₀ (exchIs p) = a₀ ^ 2 / size a₀ p := by
  simp only [size, exchIs]; field_simp

theorem four_points (a₀ : ℝ) :
    size a₀ (is : Port ℝ) = 0 ∧ (isNot : Port ℝ).v = 0 ∧
    size a₀ (both : Port ℝ) = a₀ ∧ size a₀ (neither : Port ℝ) = -a₀ := by
  simp [size, is, isNot, both, neither]

/-- at a = a₀ radiation equals vacuum energy: r = L a₀⁴ -/
theorem both_is_equality (r L a₀ : ℝ) (h : a₀ ^ 4 = r / L) (hL : L ≠ 0) : L * a₀ ^ 4 = r := by
  rw [h]; field_simp

/-- the mirror maps solutions to solutions: b = −a, ḃ = −ȧ -/
theorem mirror_solution (r κ L a ad : ℝ) (h : ad ^ 2 = P r κ L a / 3) :
    (-ad) ^ 2 = P r κ L (-a) / 3 := by
  simp only [P] at *; linear_combination h

/-- the duality maps solutions to solutions with the same time: b = a₀²/a, ḃ = −a₀² ȧ / a² -/
theorem duality_solution (r κ L a₀ a ad : ℝ) (h4 : a₀ ^ 4 * L = r) (ha : a ≠ 0)
    (h : ad ^ 2 = P r κ L a / 3) :
    (-(a₀ ^ 2 * ad / a ^ 2)) ^ 2 = P r κ L (a₀ ^ 2 / a) / 3 := by
  simp only [P] at *
  field_simp
  rw [← h4]
  linear_combination (3 * a₀ ^ 4) * h - a₀ ^ 4 * h4

#check @exch_anticommute
#print axioms exchBoth_is_mirror
#print axioms exchIs_is_duality
#print axioms duality_solution
end
