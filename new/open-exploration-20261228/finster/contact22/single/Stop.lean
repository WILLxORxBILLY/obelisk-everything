import Mathlib
namespace ContactStop

theorem diagonal (x v : ℝ) (hx : 0 ≤ x) (h : x ≤ 1/2) (hv : x ≤ v) :
    7/50 ≤ 7/50 + 43/50*v - 47/50*x^2 := by nlinarith

theorem forcedPair (σ e d n : ℝ) (hd : 7/50 ≤ d) (he : 0 ≤ e)
    (hn : 2 ≤ n) (hh : (n-1)*e ≤ σ) (hs : d ≤ σ + e) : 7/100 ≤ σ := by
  nlinarith

theorem noTwo (a b r : ℝ) (ha : a < 1/4) (hb : b < 1/4)
    (h : r ≤ a+b) (hr : 1/2 ≤ r) : False := by linarith

theorem debit (v k e i c : ℝ) (hk : 0 < k) (hc : c ≤ 0)
    (h : k*(i-c) ≤ v) (he : c ≤ e) : i-v/k ≤ 0 ∧ i-v/k ≤ e := by
  have t : i-c ≤ v/k := (le_div_iff₀ hk).mpr (by nlinarith)
  constructor <;> linarith

theorem group (u a b : ℝ) (hu : 0 ≤ u) (ha : 0 ≤ a) :
    0 ≤ u * a * b^2 := by positivity

theorem gain (m σ e k : ℝ) (hm : k < m) (he : 0 ≤ e) (hs : 0 < σ)
    (h : m*e ≤ σ) : k*e < σ := by
  by_cases h0 : e = 0
  · simpa [h0]
  · exact lt_of_lt_of_le (mul_lt_mul_of_pos_right hm (lt_of_le_of_ne he (Ne.symm h0))) h

theorem joint (a b r x y z u v : ℝ) (hr : 0 < r) (hs : 1 < a+b)
    (h : a^2+b^2 < 1) (hz : 0 ≤ z) (hu : 0 ≤ u)
    (hx : x+a*z=r) (hy : y+b*z=r) (hv : v=z+a*x+b*y+u-r) : 0 < v := by
  nlinarith [mul_pos (sub_pos.mpr hs) hr, mul_nonneg (sub_nonneg.mpr h.le) hz,
    congrArg (a * ·) hx, congrArg (b * ·) hy]

#print axioms diagonal
#print axioms forcedPair
#print axioms noTwo
#print axioms debit
#print axioms group
#print axioms gain
#print axioms joint
end ContactStop
