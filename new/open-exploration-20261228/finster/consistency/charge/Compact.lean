import Mathlib
namespace Priced
theorem biased (k d a : ℝ) (hk : k ≠ 0) :
    (k*d+k*(k-1)*a)/k^2-a=(d-a)/k := by field_simp; ring
theorem gap (a b d s l r : ℝ) :
    (43/200*a-18/25-47/50*l^2+43/200*b-18/25-47/50*r^2)/2-
    (43/200*d-18/25-47/50*l*r+s) =
    43/200*((a+b)/2-d)-47/100*(l-r)^2-s := by ring
theorem tensor (x : ℝ) : 32-2*x^2 ≤ 8*(8-2*x) := by
  nlinarith [sq_nonneg (x-4)]
theorem variance (p a d b c : ℝ) :
   (p*a+(1-p)*b)-(p^2*a+2*p*(1-p)*d+(1-p)^2*b)-c =
    p*(1-p)*(a+b-2*d)-c := by ring
theorem allocation (m p k : ℝ) (hp : 0 ≤ p) (hm : 0 < m) (hk : 0 < k)
    (h : m*p ≤ k) : p^2/k ≤ p/m := by
  rw [div_le_div_iff₀ hk hm]
  nlinarith [mul_le_mul_of_nonneg_left h hp]
theorem transfer (l r a e : ℝ) (hr : 0 < r) (hu : r^2 ≤ 752/7) (he : 0 ≤ e)
    (ha : 0 ≤ a) (h : a-e ≤ (l-47/50)/r^2) : 47/50-752/7*e ≤ l := by
  rw [le_div_iff₀ (by positivity)] at h
  nlinarith [mul_nonneg ha (sq_nonneg r),mul_le_mul_of_nonneg_right hu he]
theorem necessary (l r : ℝ) (h : 7/800*r^2 ≤ l) (hu : l ≤ 47/50) :
    r^2 ≤ 752/7 := by linarith
#print axioms biased
#print axioms gap
#print axioms tensor
#print axioms variance
#print axioms allocation
#print axioms transfer
#print axioms necessary
end Priced
