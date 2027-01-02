import Mathlib

namespace Hinge229
theorem odd (d j u x : ℝ) (hj : 0 ≤ j) (hd : 2*j ≤ d)
    (hx : 1 ≤ x) (hu : 4*u^2 ≤ (d-2*j)*(x^2-1)*2*j) :
    -(x-1)*d/4 ≤ j+u := by
  have h : (j+(x-1)*d/4)^2 ≥ u^2 := by
    nlinarith [sq_nonneg (4*j*x-(x-1)*d)]
  have h2 := mul_nonneg (show 0 ≤ x-1 by linarith) (show 0 ≤ d by linarith)
  nlinarith

theorem simplex (p : ℝ) (h : p=19/600) : 14/25+12*p=47/50 ∧ 12*p<1 := by
  constructor <;> linarith

theorem aperture (B : ℝ) (hb : 0 ≤ B) (hu : B ≤ 2) :
    (47/50:ℝ) < 2.7415 - 0.0081*B - 0.383*B^2 := by
  nlinarith

theorem probe (C M : ℝ) (h : 0.9401 ≤ C) (g : M ≤ 100*C) :
    47/50 + M/1000000 ≤ C := by
  linarith
end Hinge229

#print axioms Hinge229.odd
#print axioms Hinge229.simplex
#print axioms Hinge229.aperture
#print axioms Hinge229.probe
