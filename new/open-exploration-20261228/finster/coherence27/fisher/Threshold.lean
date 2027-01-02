import Mathlib
namespace Fisher27

theorem pole (t x y : ℝ) :
  x*(1-y)*(t-y)-y*(1-x)*(t-x)=(x-y)*(t-x*y) := by ring

theorem pay (t z : ℝ) :
    t*z*(t+1-2*z)-(1+t)*z*(1-z)*(t-z) =
      z^2*(1+t^2-(1+t)*z) := by ring

theorem surplus (t z : ℝ) (h : 0 ≤ t) (hz : z ≤ t) :
    (1-t)*(1+t-z) ≤ 1+t^2-(1+t)*z := by
  nlinarith [mul_nonneg h (sub_nonneg.mpr hz)]

theorem cover (P s t u : ℝ) (ht : t ≤ 1)
    (hs : s ≤ P) (hp : P ≤ 1) (hu : 1-t ≤ u) :
    (1-t)*(P^2-s^2) ≤ 2*u*(P-s) := by
  have h := mul_nonneg (sub_nonneg.mpr ht) (show 0 ≤ 2-(P+s) by linarith)
  nlinarith [mul_nonneg (show 0 ≤ 2*u-(1-t)*(P+s) by linarith) (sub_nonneg.mpr hs)]

theorem strict (t : ℝ) (h : 3/7 ≤ t) (h' : t ≤ 1) :
    4*(1-t)^4 + 2*t*(1-t)^2 < t*(1+t)^2 := by
  have h1 : (1-t)^4 ≤ (4/7:ℝ)^4 := pow_le_pow_left₀ (by linarith) (by linarith) 4
  have h2 : (1-t)^2 ≤ (4/7:ℝ)^2 := pow_le_pow_left₀ (by linarith) (by linarith) 2
  have h3 : (10/7:ℝ)^2 ≤ (1+t)^2 := pow_le_pow_left₀ (by norm_num) (by linarith) 2
  nlinarith [mul_nonneg (show 0 ≤ t by linarith) (sub_nonneg.mpr h2),
    mul_nonneg (show 0 ≤ t by linarith) (sub_nonneg.mpr h3)]

theorem determinant (x y : ℝ) :
    x^2*y^2*(1+(x+y)^2)-x*y*(2*x+y)*(x+2*y) =
      (x+y)^2*x*y*(x*y-2) := by ring

theorem hinge (x y : ℝ) : x*y=((x+y)^2-(x-y)^2)/4 := by ring
theorem margin (x y : ℝ) (b : (x+y)^2 ≤ 8) : x*y ≤ 2 := by
  nlinarith [sq_nonneg (x-y)]
theorem defect (t : ℝ) :
    t^2-t^4 + t^3-t = -(1-t)^2*(t+t^2) := by ring
#print axioms cover
#print axioms strict
#print axioms determinant
#print axioms margin
#print axioms defect
end Fisher27
