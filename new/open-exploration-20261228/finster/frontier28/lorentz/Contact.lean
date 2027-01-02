import Mathlib
namespace Persistent
theorem bad (r : ℝ)
    (h : -r^2 + 2*(r-1)^2 + (2*r-1)^2/3 = 1) :
    r = 2 ∨ r = 2/7 := by
  have p : (r-2)*(r-2/7)=0 := by linarith
  exact (mul_eq_zero.mp p).imp sub_eq_zero.mp sub_eq_zero.mp

theorem saturate (x y : ℝ) (a : x+y=1) (b : -x/7-5*y/7 = -(5/7)) :
    x=0 ∧ y=1 := by constructor <;> linarith

theorem reflect (x y : ℝ) (a : x-y=1) (b : x^2/3+2*y^2=2) :
    y= -1 ∨ y=5/7 := by
  rw [show x=1+y by linarith] at b
  have p : (y- -1)*(y-5/7)=0 := by linarith
  exact (mul_eq_zero.mp p).imp sub_eq_zero.mp sub_eq_zero.mp

theorem cost (x y : ℝ) :
    (1+3/7+x*y)^2-(x*y)^2=100/49+20*x*y/7 := by ring

theorem lower (R : ℝ) :
    -2 < 258/100*(R-1)^2 - 72/100*(1+R^2) := by
  nlinarith [sq_nonneg (31*R-43)]

theorem quartic (p n : ℝ) :
    7/100*(p^4+n^4) ≤ 43/100*(p^4+n^4)-18/100*(p^2+n^2)^2 := by
  nlinarith [sq_nonneg (p^2-n^2)]

theorem dual (s b p : ℝ) (hs : 0 ≤ s) (hp : 0 ≤ p) :
    b*p - 4*(1+s)*p^2 ≤ (max b 0)^2/(16*(1+s)) := by
  apply le_div_iff₀ (by positivity : 0 < 16*(1+s)) |>.mpr
  have a := mul_le_mul_of_nonneg_right (le_max_left b 0) hp
  have w := mul_le_mul_of_nonneg_right a hs
  nlinarith only [a,w,sq_nonneg (max b 0-8*(1+s)*p)]
end Persistent
#print axioms Persistent.bad
#print axioms Persistent.saturate
#print axioms Persistent.reflect
#print axioms Persistent.cost
#print axioms Persistent.lower
#print axioms Persistent.quartic
#print axioms Persistent.dual
