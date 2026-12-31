import Mathlib
namespace Scalar

theorem spectrum (r p q : ℝ) (h : 1/4 ≤ r^2) :
   (p^2+q^2)/2 ≤ (p^2-q^2)^2/4+2*r^2*(p^2+q^2) := by
  nlinarith [mul_nonneg (sub_nonneg.mpr h) (add_nonneg (sq_nonneg p) (sq_nonneg q)),sq_nonneg (p^2-q^2)]

theorem linear (x : ℝ) : 7*(1-3*x)-3*(2-7*x) = 1 := by ring

theorem nearby (u v : ℝ) (h : 1 ≤ 7*|u|+3*|v|) :
    min |u| |v| ≤ 10*|u*v| := by
  rw [abs_mul]
  rcases le_total |u| |v| with a|a
  · rw [min_eq_left a]
    nlinarith [mul_le_mul_of_nonneg_left h (abs_nonneg u), mul_le_mul_of_nonneg_left a (abs_nonneg u)]
  · rw [min_eq_right a]
    nlinarith [mul_le_mul_of_nonneg_left h (abs_nonneg v), mul_le_mul_of_nonneg_left a (abs_nonneg v)]

theorem budget (e s d : ℝ) (hd : 0 ≤ d) (hs : 0 ≤ s) (hb : s ≤ 1)
    (h : d ≤ 2*(10*|e| + s)) : d^2+s ≤ 800*(e^2+s) := by
  nlinarith [sq_abs e,sq_nonneg (10*|e|-s),mul_le_mul_of_nonneg_right hb hs]

theorem saving (x y : ℝ) (hy : 0 < y) (h : x*y ≤ 1/10) :
    4*x < 1/y := by
  rw [lt_div_iff₀ hy]
  linarith

#print axioms spectrum
#print axioms linear
#print axioms nearby
#print axioms budget
#print axioms saving
end Scalar
