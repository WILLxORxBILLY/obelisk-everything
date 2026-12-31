import Mathlib
namespace OneSide
theorem edge (v u w a : ℝ) (hv : 0 ≤ v) (hu : 0 ≤ u)
    (hw : w ≤ 3*v) (ha : 0.4 ≤ a) (hb : a ≤ 0.45) :
    0.2*(v+u) ≤ (0.86-a/2)*v+(0.14-a/2)*w+a*u := by
  nlinarith [mul_nonneg (show 0 ≤ a/2-0.14 by linarith) (sub_nonneg.mpr hw),
    mul_nonneg (sub_nonneg.mpr hb) hv, mul_nonneg (sub_nonneg.mpr ha) hu]

theorem cap (s t : ℝ) (hs : 0 ≤ s) (ht : t ≤ 25600*s^2) :
    10^26*t*(1-10^60*t) ≤ s := by
  by_cases hn : t ≤ 0
  · nlinarith [sq_nonneg t]
  by_cases hm : 1-10^60*t ≤ 0
  · exact le_trans (mul_nonpos_of_nonneg_of_nonpos (by nlinarith) hm) hs
  have hh : (10:ℝ)^26*t ≤ s := by
    by_contra! hg
    have hx := mul_nonneg (show 0 ≤ t by linarith) (show 0 ≤ 1-10^60*t by linarith)
    nlinarith [mul_self_lt_mul_self hs hg]
  nlinarith [sq_nonneg t]

theorem curvature (d a : ℝ) :
    10^9*d*a ≤ 0.0001*d^2 + 9*10^22*a^2 := by
  nlinarith [sq_nonneg (d-(5*10^12)*a), sq_nonneg a]

#print axioms edge
#print axioms cap
#print axioms curvature
end OneSide
