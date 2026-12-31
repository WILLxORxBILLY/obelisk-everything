import Mathlib

namespace MatchingPressure
theorem oddcut (a n : ℝ) (hl : 3 ≤ a) (hr : a ≤ n - 3) :
    1 < a * (n-a) / n := by
  rw [lt_div_iff₀ (by linarith)]
  nlinarith [mul_nonneg (show 0 ≤ a-3 by linarith) (show 0 ≤ n-a-3 by linarith)]

theorem cut_pressure (a s x d : ℝ) (hd : 0 < d)
    (hs : s ≤ d*(a*a - x)) : a*(1-a)+s/d ≤ a-x := by
  have ht : s/d ≤ a*a-x := by
    rw [div_le_iff₀ hd]
    nlinarith
  nlinarith

theorem joint_dual (s t u b h : ℝ) (hpay : 2*(b+s*u) ≤ 2*h-s*t) :
    s*(t+2*u) ≤ 2*h-2*b := by linarith

theorem reciprocal (s m v r : ℝ) (hs : 0 ≤ s) (hv : 0 ≤ v)
    (hr : 0 < r) (ht : s*m ≤ 1) (hc : r^2 ≤ v*m) : s ≤ v/r^2 := by
  rw [le_div_iff₀ (by positivity)]
  calc
    s*r^2 ≤ s*(v*m) := mul_le_mul_of_nonneg_left hc hs
    _ = v*(s*m) := by ring
    _ ≤ v*1 := mul_le_mul_of_nonneg_left ht hv
    _ = v := by ring

#print axioms oddcut
#print axioms cut_pressure
#print axioms joint_dual
#print axioms reciprocal
end MatchingPressure
