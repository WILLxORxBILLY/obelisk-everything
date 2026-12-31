import Mathlib

namespace CommonBridge

theorem collision (p : ℝ) :
    63/200+10*(8*(p/8)^2+8*((1-p)/8)^2)=47/50+5/8*(2*p-1)^2 := by ring

theorem cut (r x p : ℝ) (hr : 0 < r) (hs : 2*r*p=(r-1)+(r+1)*x) :
    2*p-1 = ((r+1)*x-1)/r := by
  rw [eq_div_iff hr.ne']
  linarith

theorem mismatch (r d x z : ℝ) (hr : 0 < r) (hd : 2*(1-x) ≤ d)
    (hz : r*z=(r+1)*x-1) : 1-(r+1)*d/(2*r) ≤ z := by
  rw [sub_le_comm, le_div_iff₀ (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_left hd (show 0 ≤ r+1 by linarith)]

theorem bound (b z : ℝ) (h : b ≤ z) : (max 0 b)^2 ≤ z^2 := by
  rcases le_total b 0 with hn | hp
  · rw [max_eq_left hn]
    nlinarith [sq_nonneg z]
  · rw [max_eq_right hp]
    nlinarith

theorem dual (t z : ℝ) :
    5/8*z^2 - (t*z-2/5*t^2) = 2/5*(t-5/4*z)^2 := by ring

#print axioms collision
#print axioms cut
#print axioms mismatch
#print axioms bound
#print axioms dual
end CommonBridge
