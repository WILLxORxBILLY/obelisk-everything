import Mathlib
namespace Five
theorem taylor : ((86:ℝ)/100*64+72/100*16+93/100*4)*8 < 563 := by norm_num
theorem transport (a b : ℝ) :
    (a+b)^2 ≤ 2*(a^2+b^2) := by nlinarith [sq_nonneg (a-b)]
theorem tube (w u m h : ℝ) (ht : 14075*w*h ≤ w*u+5/2*m^2) :
    0 ≤ w*u/25 + m^2/10 - 563*w*h := by linarith
theorem cost : (7:ℚ)/50+8*(8*(3/32)^2+2*(4/32)^2)-47/50=1/80 := by norm_num
theorem transfer (p q : ℤ) (h : p ≥ q+2) :
    (p-1)^2+(q+1)^2 < p^2+q^2 := by nlinarith
#print axioms tube
#print axioms transfer
end Five
