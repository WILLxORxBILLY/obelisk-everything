import Mathlib
namespace Closure

theorem single (s t : ℝ) :
    2*(s*t) ≤ s^2 + t^2 := by
  nlinarith [sq_nonneg (s-t)]

theorem maxStep (m u : ℝ) (lo : 0 ≤ u) (hu : u ≤ 11/100000)
    (hm : m ≤ 5/2) (h : m ≤ m^2/3 + 96*u) :
    m ≤ 101*u := by
  by_cases mn : m ≤ 0
  · linarith
  have lm : m ≤ 576*u := by
    nlinarith
  have lm2 : m ≤ 576*(11/100000) := by linarith
  nlinarith

theorem mixed (x y d t : ℝ) :
    -1 - ((-3+x)*(-3+y) + (-3+d)*(-1) + (-1)*(-3+t)+2)/2
    + ((-9+x+d)*(-9+y+t))/6 =
    4-d-t-x*y/2+(x+d)*(y+t)/6 := by ring

theorem covariance (u v : ℝ) :
    (u+v)^2 ≥ 95/100*u^2-19*v^2 := by
  nlinarith [sq_nonneg (u+20*v)]

theorem signedHinge (e d : ℝ) (hd : 0 ≤ d) :
    67/10000*(max 0 (e+d)+max 0 (e-d))-8375/10000*e/80 ≥
      14/10000*(|e|+d) := by
  rcases le_total 0 e with h|h
  · rw [abs_of_nonneg h]
    have a := le_max_right (0:ℝ) (e+d)
    have b := le_max_right (0:ℝ) (e-d)
    have c := le_max_left (0:ℝ) (e-d)
    linarith
  · rw [abs_of_nonpos h]
    have a := le_max_right (0:ℝ) (e+d)
    have b := le_max_left (0:ℝ) (e-d)
    have c := le_max_left (0:ℝ) (e+d)
    linarith

theorem within (a b d : ℝ) (ha : a ≤ 26/10) (hb : b ≤ 26/10) (hd : 0 ≤ d) :
    (1+(a+b-d)/2)^2-(a-1)*(b-1) ≥ 2*(a+b)-36/10*d := by
  nlinarith [sq_nonneg (a-b), mul_le_mul_of_nonneg_right ha hd,
    mul_le_mul_of_nonneg_right hb hd, sq_nonneg d]
end Closure
#print axioms Closure.single
#print axioms Closure.maxStep
#print axioms Closure.mixed
#print axioms Closure.covariance
#print axioms Closure.signedHinge
#print axioms Closure.within

theorem Closure.octet (u v : ℝ) :
    27/2*(u^2+v^2)-6*(u+v)^2/2-351/100*(u^2+v^2+(u+v)^2/2) ≥
    12/25*(u^2+v^2) := by
  nlinarith [sq_nonneg (u-v)]

theorem Closure.combine (a d g t : ℝ) :
    -a*g/2+(a+d)*(g+t)/6 = ((d-2*a)*g+(a+d)*t)/6 := by ring
#print axioms Closure.octet
#print axioms Closure.combine
