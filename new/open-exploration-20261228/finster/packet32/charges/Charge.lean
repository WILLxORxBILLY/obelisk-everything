import Mathlib

namespace Charge32

theorem upper (d f a : ℝ) (hd : 0 ≤ d) (hd' : d ≤ 0.1) (hf : 0 ≤ f)
    (hf' : f ≤ 0.38*d) (ha : 0 ≤ a) (ha' : a ≤ 0.04)
    (hc : 0.38*d - 0.81*a - 0.65*a^2 ≤ f) (hs : 0 < d+a) :
    1+0.63*d+0.106*d^2-2*f-0.672*d*f+2*f^2 <
    1+2*(0.865*a-0.048*d-0.12*a^2) := by
  have h1 : 2*f^2-0.672*d*f ≤ 0.034*d^2 := by
    nlinarith [mul_le_mul_of_nonneg_right hf' hf, mul_le_mul_of_nonneg_left hf' hd]
  nlinarith [mul_le_mul_of_nonneg_left hd' hd, mul_le_mul_of_nonneg_left ha' ha]

theorem lower (d f a : ℝ) (hd : 0 ≤ d) (hd' : d ≤ 0.1) (hf : 0 ≤ f)
    (hf' : f ≤ 0.78*d) (ha : a ≤ 0) (ha' : -0.04 ≤ a)
    (hc : 0.48*d - 1.44*a - 1.04*a^2 ≤ f) (hs : 0 < d-a) :
    1+0.63*d+0.106*d^2-2*f-0.672*d*f+2*f^2 <
    1+2*(0.865*a-0.048*d-0.12*a^2) := by
  have h1 := mul_self_le_mul_self hf hf'
  nlinarith [mul_le_mul_of_nonneg_left hd' hd, mul_le_mul_of_nonpos_left ha' ha]

theorem pay (b a m N h : ℝ) (hN : 0 ≤ N) (hm : N ≤ m-1)
    (hn : h ≤ (m-1)*N) (hb : b < 0)
    (hs : 0 ≤ 0.6*(2*a-0.06*(m-1))+b*(m-1)) :
    10*(a-0.06*N)^2 ≤ 10*a^2+b*h := by
  nlinarith [mul_nonneg hs hN,mul_le_mul_of_nonneg_right hm hN,mul_le_mul_of_nonpos_left hn hb.le]

theorem tangent (z : ℝ) :
    10*z^2+0.14*(5/2*z^2-1)^2-0.315-10*(1.105*z-0.105)^2 =
    7*(z-1)^2*(500*z^2+1000*z-163)/4000 := by ring
end Charge32
#print axioms Charge32.upper
#print axioms Charge32.lower
#print axioms Charge32.pay
#print axioms Charge32.tangent
