import Mathlib
namespace Isolate
theorem tail (M c d : ℝ) (hM : 0 ≤ M) (h : 7/800*M^2 ≤ c)
    (hd : d^2 ≤ 2*M+6) : d^4 ≤ 6400/7*c + 72 := by
  nlinarith [sq_nonneg (2*M-6), mul_nonneg (sub_nonneg.mpr hd)
     (show 0 ≤ 2*M+6+d^2 by positivity)]

theorem absorb (f T η : ℝ) (h : 0 ≤ f) (ht : f ≤ T)
    (hf : f ≤ 1/4) (hs : f ≤ η) :
    η*T/2 ≤ 2*(1-f)*η*T - 47/50*f^2 := by
  have hη : 0 ≤ η := by linarith
  have hT : 0 ≤ T := by linarith
  nlinarith [mul_nonneg (sub_nonneg.mpr hf) (mul_nonneg hη hT),
    mul_le_mul hs ht h hη]

theorem change (q t : ℝ) :
    8*((q+t)^2+(q-t)^2-2*q^2)=16*t^2 := by ring
theorem rate (t d : ℝ) (ht : 0 ≤ t) (h : t/4 ≤ d^2) :
    16*t^2 ≤ 256*d^4 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr h) (show 0 ≤ d^2+t/4 by positivity)]
end Isolate
#print axioms Isolate.tail
#print axioms Isolate.absorb
#print axioms Isolate.change
#print axioms Isolate.rate
