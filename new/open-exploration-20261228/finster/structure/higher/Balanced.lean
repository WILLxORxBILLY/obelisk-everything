import Mathlib

/-! Scalar part of Report 08. All square-root parameters are represented by
real variables with their signs and algebraic constraints. -/
namespace BalancedFrame

theorem shifted_cross (u : ℝ) (hu : 0 ≤ u) (hv : u ≤ 1/3) :
    6*u - 2*u^2 < 2 ∧ 2*u + 2*u^2 < 2 := by
  constructor
  · nlinarith [sq_nonneg (u-1/3)]
  · nlinarith

/-- Both s and t−1 have this same improvement, after applying the cross-cost estimate. -/
theorem split_mix (k c : ℝ) (hk : 1 < k) (hc : c < 2) :
    (1-1/(2*k))^2*(4/k) + 2*(1-1/(2*k))*(1/(2*k))*(c/k) +
      (1/(2*k))^2*4 < 4/k-1/k^2 := by
  have h : 0 < k := by linarith
  field_simp
  nlinarith [mul_pos (show 0 < 2*k-1 by linarith) (show 0 < 2-c by linarith)]

theorem lower_chord (r u : ℝ) (hr : 1 ≤ r) (hu : 0 ≤ u) :
    (r+1)*(u^2-(r-1)^2) ≤
      r*(max (r^2) ((1+u)^2)+max (r^2) ((1-u)^2)-2*r^2) := by
  have hr0 : 0 ≤ r := by linarith
  rcases le_total u (r-1) with h|h
  · have h1 := mul_nonpos_of_nonneg_of_nonpos (show 0 ≤ r+1 by linarith)
      (show u^2 - (r-1)^2 ≤ 0 by nlinarith)
    have h2 : 0 ≤ max (r^2) ((1+u)^2)+max (r^2) ((1-u)^2)-2*r^2 := by
      linarith [le_max_left (r^2) ((1+u)^2),le_max_left (r^2) ((1-u)^2)]
    exact le_trans h1 (mul_nonneg hr0 h2)
  have hp := mul_le_mul_of_nonneg_left (le_max_right (r^2) ((1+u)^2)) hr0
  rcases le_total u (r+1) with g|g
  · have hm := mul_le_mul_of_nonneg_left (le_max_left (r^2) ((1-u)^2)) hr0
    nlinarith [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr g)]
  · have hm := mul_le_mul_of_nonneg_left (le_max_right (r^2) ((1-u)^2)) hr0
    nlinarith [mul_nonneg (sub_nonneg.mpr hr) (show 0 ≤ u^2-(r+1)^2 by nlinarith)]

/-- Factored form of the critical lower-end inequality, x² = k − 1. -/
theorem lower_factor (x r : ℝ) (hx : 2 ≤ x) (hr : 1 ≤ r) (hcap : r*(x-1) ≤ x+1) :
    0 ≤ (r+1)*x*(2*(1+r^2)-(x^2+1)*(r-1)^2) -
        8*x*r + 2*r*(r^2-1)*(x-1)^2 := by
  have h : 0 ≤ (r-1)*(x+1-r*(x-1))*(r*(x^2-x+2)+x^2-x) := by
    have hp : 0 ≤ x^2-x := by nlinarith
    have hb : 0 ≤ r*(x^2-x+2)+x^2-x := by
      linarith [mul_nonneg (show 0 ≤ r by linarith) (show 0 ≤ x^2-x+2 by linarith)]
    exact mul_nonneg (mul_nonneg (by linarith) (by linarith)) hb
  linarith only [h]

theorem clip_mean (b d m : ℝ) (h : |d-m| ≤ b) :
    1+2*b+m^2/2 ≤ (1+b)^2 + d^2 := by
  have h2 : (d-m)^2 ≤ b^2 := by nlinarith [sq_abs (d-m), abs_nonneg (d-m)]
  nlinarith [sq_nonneg (2*d-m)]

theorem high_bound (k z a : ℝ) (hk : 12 < k) (hz : z < 2)
    (ha : a ≤ z) (p h : ℝ) (hp : 4*p = k*(2-z)+12*z-4)
    (hh : 0 ≤ h) (ha0 : 0 ≤ a) :
    0 ≤ k*(2-a)+12*a-4*(1+p)+2*a*(p-5)*h := by
  have h1 : 0 < p-5 := by nlinarith
  have h2 := mul_nonneg (mul_nonneg ha0 (le_of_lt h1)) hh
  nlinarith [mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hk.le)]

theorem high_factor (k r t p : ℝ)
    (hk : 12 < k) (hr : t ≤ r) (hr1 : r ≤ 1)
    (hp : 4*p = k*(2-(1+t^2))+12*(1+t^2)-4)
    (htc : k*(1-t)^2 = 6*(1+t^2)) :
    0 ≤ (1-r^2)*(k-2*(1+p))-(p-5)*k*(1-r)^2/3 := by
  have h : 0 ≤ k*(k-12)*(1-t)*(1-r)*(r-t)/6 := by
    have h1 : 0 ≤ 1-t := by linarith
    have h2 : 0 ≤ 1-r := by linarith
    have h3 : 0 ≤ k-12 := by linarith
    have h4 : 0 ≤ k := by linarith
    have h5 : 0 ≤ r-t := by linarith
    positivity
  have e : (1-r^2)*(k-2*(1+p))-(p-5)*k*(1-r)^2/3 =
       k*(k-12)*(1-t)*(1-r)*(r-t)/6 := by
    linear_combination (-(1-r^2)/2 - k*(1-r)^2/12) * hp -
      ((k-12)*(1-r^2)/12) * htc
  exact e.symm ▸ h

end BalancedFrame
#print axioms BalancedFrame.shifted_cross
#print axioms BalancedFrame.split_mix
#print axioms BalancedFrame.lower_chord
#print axioms BalancedFrame.lower_factor
#print axioms BalancedFrame.clip_mean
#print axioms BalancedFrame.high_bound
#print axioms BalancedFrame.high_factor
