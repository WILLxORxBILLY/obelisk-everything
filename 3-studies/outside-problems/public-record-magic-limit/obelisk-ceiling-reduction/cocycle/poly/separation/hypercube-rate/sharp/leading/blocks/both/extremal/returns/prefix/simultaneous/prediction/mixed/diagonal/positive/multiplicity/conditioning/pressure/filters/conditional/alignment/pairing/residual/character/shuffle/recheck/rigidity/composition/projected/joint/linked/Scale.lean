import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
namespace Scale
-- Two Gram costs in one active block. X = sum squared vertex sums;
-- Y = sum squared edge coefficients. a is the cover sum, b its overcount.
theorem compression (a b X Y k t : ℝ) (hx : 0 ≤ X) (hy : 0 ≤ Y)
    (hk : 0 ≤ k) (ht : 0 ≤ t) (hs : t ≤ 1/4) (small : k*t ≤ 1/2)
    (cover : a^2 ≤ k*X) (inner : b^2 ≤ k^2*Y) :
    (t*(a-b))^2 ≤ t*X+(1-2*t)*Y := by
  have e1 : 2*t^2*k*X ≤ t*X := by nlinarith [mul_le_mul_of_nonneg_right small (mul_nonneg ht hx)]
  have e2 : 2*t^2*k^2*Y ≤ (1-2*t)*Y := by
    have s : (k*t)^2 ≤ (1/2:ℝ)^2 := by nlinarith [mul_nonneg hk ht]
    nlinarith [mul_le_mul_of_nonneg_right s hy, mul_le_mul_of_nonneg_right hs hy]
  nlinarith only [e1,e2, mul_le_mul_of_nonneg_left cover (sq_nonneg t),
    mul_le_mul_of_nonneg_left inner (sq_nonneg t),sq_nonneg (t*(a+b))]

theorem meanGap (L L' c J : ℝ) (h : L < J) (t : L'=L) (e : J ≤ c) :
    L+L'-2*c < 0 := by linarith

theorem splitError (p q x : ℝ) (h : 0 ≤ p) (hp : p ≤ 1)
    (hq : q ≤ 1) :
    p*q*x^2 ≤ x^2 := by
  have m : p*q ≤ 1 := by nlinarith
  exact mul_le_of_le_one_left (sq_nonneg x) m

theorem stationarityGap (d r : ℝ) (hd : 0 ≤ d) (hr : 0 < r) (a : 2*d ≤ r)
    (h : 1 < r) :
    (d*(d-1))/(r*(r-1)) ≤ (d/r)^2 := by
  have p : 0 < r-1 := by linarith
  rw [div_pow]
  apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
  nlinarith [mul_nonneg (mul_nonneg hd hr.le) (show 0 ≤ r-d by linarith)]

end Scale
#print axioms Scale.compression
#print axioms Scale.meanGap
#print axioms Scale.splitError
#print axioms Scale.stationarityGap
