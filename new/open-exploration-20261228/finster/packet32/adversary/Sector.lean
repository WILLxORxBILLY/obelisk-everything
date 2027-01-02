import Mathlib

namespace Sector

theorem branch (u v a b : ℝ) :
    (a*(1+u*v)-b*(u+v))^2 - (a^2-b^2)*(1-u^2)*(1-v^2)
      = (b*(1+u*v)-a*(u+v))^2 := by ring

theorem guard (s t x : ℝ) (hs : 0 ≤ s) (hs' : s ≤ 0.085)
    (ht : t^2 ≤ 3*x) :
    0.143*(3*s + 2*s*t) ≤ s/2-3*s^2/4+x := by
  nlinarith [sq_nonneg (t-3*0.143*s),mul_nonneg hs (sub_nonneg.mpr hs')]

theorem graph (s : ℝ) (hl : 0.085 ≤ s) (hh : s ≤ 0.55) :
    0.143*0.508^2 ≤ s/2-3*s^2/4 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr hl) (sub_nonneg.mpr hh)]

theorem projection (s t : ℝ) :
    (1-3*s)^2/4+2*(1-s)*s-s^2+t = 1/4+s/2-3*s^2/4+t := by ring

theorem payment (x y d a h : ℝ) :
    a*(x^2+(x-2*y)^2-h) - (0.36:ℝ)*(h-2*y^2) -
      (-(0.36-a+d)*h+(2*a-d)*(x^2-h))
      = (4*a+0.72)*y^2-4*a*x*y+d*x^2 := by ring

private def val (x t a b c : ℚ) := (1/2-a)*(2+(1+x)^2/2-x^2-2*(1/6-143/1000)*(x*t)^2)
    - x^2*(b*(1+t^2)-2*c*t)

private def tests (i j a b c : ℚ) : Prop :=
   941/1000 < val (59/100) i a b c ∧ 941/1000 < val (59/100) j a b c ∧
   941/1000 < val (103/100) i a b c ∧ 941/1000 < val (103/100) j a b c

theorem slices :
    tests 0 (101/125) (741/10000) (1368697134243/4326399770000) (1464936993/10815999425) ∧
    tests (101/125) (229/250) (1469/10000) (25671814757521/54848556910000) (57141677619/137121392275) ∧
    tests (229/250) (119/125) (401/2500) (92195354101/135625997500) (881314191/1356259975) ∧
    tests (119/125) 1 (339/2000) (1322599683/1151486000) (16303527/14393575) := by
  unfold tests val
  norm_num

end Sector
#print axioms Sector.branch
#print axioms Sector.guard
#print axioms Sector.graph
#print axioms Sector.projection
#print axioms Sector.payment
#print axioms Sector.slices
