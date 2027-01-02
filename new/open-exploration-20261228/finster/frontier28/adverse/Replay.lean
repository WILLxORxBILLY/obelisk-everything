import Mathlib

namespace StarTransfer

theorem floor (s t u : ℝ) (a : 0 ≤ s) (b : 0 ≤ t) (h : u ≤ 9/4) :
    7/50*u*(1-101/100*(s+t)) - 47/50 ≥
      (1+13/25*s)*(1+13/25*t)*(7/50*u-47/50)+(s+t)/800 := by
  have h₁ := mul_nonneg (show 0 ≤ 9/4-u by linarith) (add_nonneg a b)
  have h₂ := mul_nonneg (show 0 ≤ 9/4-u by linarith) (mul_nonneg a b)
  linarith [mul_nonneg a b]

theorem reserve (s t : ℝ) (a : 0 ≤ s) (b : 0 ≤ t) (c : s ≤ 1) (d : t ≤ 1) :
    1 - (1-s)^2 * (1-t)^2 ≥ (s+t)/2 := by
  have h₁ : (1-s)^2 ≤ 1-s := by nlinarith
  have h₂ : (1-t)^2 ≤ 1-t := by nlinarith
  nlinarith [mul_le_mul_of_nonneg_right h₁ (sq_nonneg (1-t)),
     mul_le_mul_of_nonneg_left h₂ (show 0 ≤ 1-s by linarith)]

theorem bias (e : ℝ) (a : 0 ≤ e) (b : e ≤ 1/16384) :
    98*(e^2 + (1+(23/1000)^2)*e) + 49*e^2 < 7/1000 := by
  nlinarith [mul_nonneg a (sub_nonneg.mpr b)]

theorem iid (s L P : ℝ) (h : P ≥ 47/50)
    (r : L-47/50 ≥ (1+13/25*s)^2*(P-47/50)+s/400) :
    L ≥ 47/50+s/400 := by
  linarith [mul_nonneg (sq_nonneg (1+13/25*s)) (sub_nonneg.mpr h)]

#print axioms floor
#print axioms reserve
#print axioms bias
#print axioms iid
end StarTransfer
