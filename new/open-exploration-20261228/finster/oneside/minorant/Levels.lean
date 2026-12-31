import Mathlib
namespace OneSide

theorem geometric_mask (x : ℝ) (hx : 0 ≤ x) (hu : x ≤ 1) (n : ℕ) :
    1-(1-x)^n ≤ (n:ℝ)*x := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, Nat.cast_succ]
    have hp : (1-x)^n ≤ 1 := pow_le_one₀ (by linarith) (by linarith)
    nlinarith [mul_nonneg hx (sub_nonneg.mpr hp)]

theorem positive_gap (r d n err : ℝ) (hr : 0 ≤ r) (hd : 0 ≤ d) (hn : 1 ≤ n)
    (he : err ≤ d/(4*n^2)) : 3*d/(4*n) ≤ r+d/n-err := by
  have hp : 0 < n := by linarith
  suffices h : 3*d/(4*n) ≤ d/n-d/(4*n^2) by linarith
  field_simp
  nlinarith [mul_nonneg hd (show 0 ≤ n-1 by linarith)]

theorem monotone_gap (d n : ℝ) (hd : 0 ≤ d) (hn : 1 ≤ n) :
    d/(4*n^2) ≤ d/n - d/(n+1) - d/(4*n^2) := by
  have hp : 0 < n := by linarith
  field_simp
  nlinarith [mul_nonneg hd (show 0 ≤ n-1 by linarith)]

theorem replacement (b h t : ℝ) (hb : b < 0) (ht : 0 < t) (hh : b^2*t ≤ h) :
    b^2/(h-2*b) ≤ 1/(t+2/(-b)) := by
  have hi : 0 < h - 2*b := by nlinarith [mul_pos (sq_pos_of_neg hb) ht]
  have he : 0 < -b := by linarith
  rw [div_le_div_iff₀ hi (by positivity)]
  have e : b^2*(t+2/(-b)) = b^2*t-2*b := by
    have h0 : b ≠ 0 := hb.ne
    field_simp
    ring
  linarith

theorem exchange (a d z : ℝ) (hd : 0 ≤ d) (hz : 0 ≤ z)
    (h : a^2/(1+d) + d*z ≤ 1+d) : a ≤ 1+d := by
  have h1 : a^2/(1+d) ≤ 1+d := by nlinarith
  rw [div_le_iff₀ (by linarith)] at h1
  nlinarith

#print axioms geometric_mask
#print axioms positive_gap
#print axioms monotone_gap
#print axioms replacement
#print axioms exchange
end OneSide
