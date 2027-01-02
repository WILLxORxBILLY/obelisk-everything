import Mathlib
namespace CountCut

theorem merge_low (x y : ℝ) (a : 0 ≤ x) (b : 0 ≤ y) :
    x^2+y^2 ≤ (x+y)^2 := by nlinarith
theorem merge_high (x y : ℝ) (a : x ≤ 1) (b : y ≤ 1) :
    x^2+y^2 ≤ 1+(x+y-1)^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr a) (sub_nonneg.mpr b)]
theorem cut_shift (r s : ℝ) (b : r+s ≤ 1) (c : 0 ≤ s) :
    r*(1-r) - (r+s)*(1-r-s) ≤ s*(1-s) := by
  nlinarith [mul_nonneg c (sub_nonneg.mpr b)]
theorem cut_wrap (r s : ℝ) (a : 1 ≤ r+s) (b : s ≤ 1) :
    r*(1-r) - (r+s-1)*(2-r-s) ≤ s*(1-s) := by
  nlinarith [mul_nonneg (sub_nonneg.mpr b) (sub_nonneg.mpr a)]
theorem factor (x : ℝ) (a : 0 ≤ x) :
    1-2*x ≤ (1-x)^2*(1+3*x) := by
  nlinarith [mul_nonneg a (sq_nonneg (1-x))]
theorem weighted (x y u v : ℝ) :
    (x*u-y*v)^2 = x^2*u^2+y^2*v^2-2*x*y*u*v := by ring
end CountCut
#print axioms CountCut.factor
#print axioms CountCut.cut_shift
#print axioms CountCut.cut_wrap
#print axioms CountCut.merge_low
#print axioms CountCut.merge_high
#print axioms CountCut.weighted
