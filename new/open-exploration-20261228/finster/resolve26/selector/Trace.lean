import Mathlib

namespace Selector
theorem stressW : -(2:ℚ)*(7/50)*2*(2-1)-4*2/10+2*2*(17/40)*8/10=0 := by norm_num
theorem stressD : -(2:ℚ)*(7/50)*(5/2)*(3/2)-4*(5/2)/16+2*3*(67/150)*10/16=0 := by norm_num
theorem stress (x y : ℝ) :
    5/2*((x-1)^2+(y-1)^2)+(x-1)*(y-1) ≥ 0 := by
  nlinarith [sq_nonneg (x+y-2), sq_nonneg (x-1), sq_nonneg (y-1)]
theorem repair (v w a k c : ℝ) (hk : 0<k) (hc : 0<c) (ha : 0<a) :
    2*c/k*w^2+a*(v+2*w/k)^2 =
    (a*c/(c+2*a/k))*v^2+(2*c/k+4*a/k^2)*(w+a*v/(c+2*a/k))^2 := by
  have h : 0<c+2*a/k := by positivity
  field_simp
  ring
theorem transfer (x y : ℤ) (h : y+3<x) :
    (x-3)^2+(y+3)^2 < x^2+y^2 := by nlinarith
theorem signW : (10:ℚ)*(255/16)-8*(201/10) = -57/40 := by norm_num
theorem flip : (10:ℚ)*47/(47+100*10/16)*(255/16) -
    8*47/(47+100*8/10)*(201/10)=1650029/185420 := by norm_num
end Selector
