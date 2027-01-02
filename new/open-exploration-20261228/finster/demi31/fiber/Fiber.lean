import Mathlib

namespace Fiber31

theorem linear (x y b : ℝ) :
  (x-b)^2 = (y-b)^2 + (x-y)^2 + 2*(x-y)*(y-b) := by ring

theorem compression (k n x t : ℝ) (hk : 0 < k) (hn : k < n)
    (hs : x ≤ (n-k)*t) (ht : n*t ≤ 1) :
    (1/k - 1/n)*(1-n*t)^2 ≤ (1-x)^2/k + x^2/(n-k) - 1/n := by
  have hp : 0 < n := by linarith
  have hx : (n-k)*(1-n*t) ≤ n-k-n*x := by nlinarith
  have hz : 0 ≤ (n-k)*(1-n*t) := mul_nonneg (by linarith) (by linarith)
  have h := mul_self_le_mul_self hz hx
  have he : 0 < n-k := by linarith
  field_simp
  linarith

theorem deficit (a : ℝ) (h : a < 1) :
    0 < (1-a)*(10*(4*(0.0937:ℝ)^2+12*0.0521^2-1/16)) := by
  exact mul_pos (by linarith) (by norm_num)

end Fiber31
#print axioms Fiber31.linear
#print axioms Fiber31.compression
#print axioms Fiber31.deficit
