import Mathlib
namespace Joint
theorem price (q m d g r t z b : ℝ) (h : d = 2*m^2-q) (e : r = q-t)
    (c : b = t/2 - g/2 - z) :
    86/100*q - 72/100*m^2 - 14/100*g = b+z + r/2 - 36/100*(d-g) := by
  linarith
theorem cone (p a b : ℝ) (hp : 0 ≤ p) (hq : p ≤ 1)
    (ha : 0 ≤ a + 3/5*b) (hb : 0 ≤ b + 3/5*a) :
    0 ≤ p*a+(1-p)*b+max 0 (p-(1-p)*5/3)*max 0 (-a)+max 0 (1-p-p*5/3)*max 0 (-b) := by
  have g : 0 ≤ a+b := by linarith
  rcases le_total 0 a with h|h
  · rw [max_eq_left (neg_nonpos.mpr h),mul_zero,add_zero]
    rcases le_total 0 b with u|u
    · rw [max_eq_left (neg_nonpos.mpr u),mul_zero,add_zero]
      exact add_nonneg (mul_nonneg hp h) (mul_nonneg (by linarith) u)
    · rw [max_eq_right (by linarith : 0 ≤ -b)]
      nlinarith [mul_le_mul_of_nonneg_right (le_max_right 0 (1-p-p*5/3)) (neg_nonneg.mpr u),
        mul_nonneg hp ha]
  · rw [max_eq_right (neg_nonneg.mpr h),max_eq_left (by linarith : -b ≤ 0),mul_zero,add_zero]
    nlinarith [mul_le_mul_of_nonneg_right (le_max_right 0 (p-(1-p)*5/3)) (neg_nonneg.mpr h),
        mul_nonneg (show 0 ≤ 1-p by linarith) hb]
theorem absorb (e f d : ℝ) :
    Real.sqrt 40*(e+f)*d ≤ d^2/25+500*(e^2+f^2) := by
  have h := sq_nonneg (2*d-25*Real.sqrt 40*(e+f))
  rw [sub_sq,mul_pow,mul_pow,mul_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 40)] at h
  nlinarith [sq_nonneg (e-f)]
theorem incident (p : ℝ) : p^2+2*p*(1-p)/3=((1+p)^2-1)/3 := by ring
theorem orientation (r : ℝ) :
    (1+r)/2 - 5/3*((1-r)/2) = (4*r-1)/3 := by ring
#print axioms price
#print axioms cone
#print axioms absorb
#print axioms incident
#print axioms orientation
end Joint
