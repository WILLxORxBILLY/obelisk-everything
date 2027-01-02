import Mathlib

namespace Orbit

theorem flat (p : ℝ) : 0.94 ≤ 0.21 + 2.5*p ↔ 73/250 ≤ p := by
  constructor <;> intro h <;> linarith

theorem facet (energy g : ℝ) (hg : 0 < g)
    (hc : (1/16:ℝ)^2 ≤ energy*g) : 1/(256*g) ≤ energy := by
  rw [div_le_iff₀ (by positivity : 0 < 256*g)]
  linarith

theorem variance_gap (s t : ℝ) (h : 0 ≤ t) (he : s = 0.315 + 10*(1/16+t)) :
    0.94 ≤ s ∧ (s=0.94 ↔ t=0) := by
  constructor
  · linarith
  · constructor <;> intro hu <;> linarith

end Orbit
#print axioms Orbit.flat
#print axioms Orbit.facet
#print axioms Orbit.variance_gap
