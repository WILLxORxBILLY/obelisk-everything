import Mathlib

namespace Tail31

theorem mix (f x : ℝ) :
  (1-f)^2*(0.94+x^2) + 2*f*(1-f)*(0.94+3/10^15-2300*x) - 0.94 =
  ((1-f)*x-2300*f)^2+6/10^15*f*(1-f)-(2300^2+0.94)*f^2 := by ring

theorem strict (f x : ℝ) (hf : 0 < f) (h : f ≤ 1/10^21) :
  0.94 < (1-f)^2*(0.94+x^2) + 2*f*(1-f)*(0.94+3/10^15-2300*x) := by
  have hg : 0 < 6/10^15*(1-f)-(2300^2+0.94)*f := by linarith
  linarith only [mix f x, mul_pos hf hg, sq_nonneg ((1-f)*x-2300*f)]

theorem large (f : ℝ) (hf : 0 < f) (h : f ≤ 1/10^21) :
    0.94 < (1-f)^2*(0.94+3*f) := by
  have h2 : 0 < f*(1.12-5.06*f) := mul_pos hf (by linarith)
  nlinarith [mul_nonneg hf.le (sq_nonneg f)]

theorem control (a e t : ℝ) (ha : 0 ≤ a) (ht : 0 ≤ t)
    (hh : t^2 = 0.003*a^2 + 9*e^2) :
    117.2*a+15.04*e ≤ 2300*t ∧ 59*a + 11*e ≤ 1200*t := by
  have h1 : a ≤ 19*t := by nlinarith [sq_nonneg e]
  have h2 : 3*e ≤ t := by nlinarith [sq_nonneg a]
  constructor <;> linarith

end Tail31
#print axioms Tail31.mix
#print axioms Tail31.strict
#print axioms Tail31.large
#print axioms Tail31.control
