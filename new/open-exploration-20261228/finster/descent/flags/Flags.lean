import Mathlib

namespace OrderedFlag
theorem relative (s e : ℝ) (hs : 0 < s) (hs' : s ≤ 2) (he : 0 ≤ e)
    (h : e ≤ s / 40) : 8*e + 16*e^2 < s/4 := by
  nlinarith [mul_nonneg he (show 0 ≤ 1/20 - e by linarith)]

theorem mid (x y : ℝ) : (1-x)*(1-y) ≤ (1-(x+y)/2)^2 := by
  nlinarith [sq_nonneg (x-y)]

theorem signMargin (r : ℝ) (b : r ≤ 1) :
    (1-r)/2 * (1+r) ≤ 1-r := by nlinarith

theorem packing : 3 * Real.sqrt 2 / 192 < (1:ℝ)/40 := by
  have h : Real.sqrt 2 < 3/2 := by nlinarith [Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
  linarith

theorem resonance (a b s : ℝ) :
    ((a^2+b^2)*(1-s)-2*a*b*s) - 2*a*b = (a-b)^2-(a+b)^2*s := by ring

#print axioms relative
#print axioms mid
#print axioms signMargin
#print axioms packing
#print axioms resonance
end OrderedFlag
