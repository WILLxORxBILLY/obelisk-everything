import Mathlib.Tactic.LinearCombination
import Mathlib.Basic.Complex.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
namespace MetricEcho
theorem exchange (x : ℂ) (h : -x = x) : x = 0 := by
  linear_combination -h / 2
theorem weighted (a b c d u v z : ℂ)
    (h : u*a*star b + v*c*star d = 0) :
    u*(z*a*c*d)*star (z*c*b*c) = -v*((z*c*c*d)*star (z*c*c*d)) := by
  simp only [star_mul]
  linear_combination z * star z * c * star c * d * star c * h
theorem echoDet (a b c d : ℂ) :
    (a*d+b*c)^2 - (2*b*d)*(2*a*c) = (a*d-b*c)^2 := by ring
theorem discriminant (a b c d : ℂ) :
    (2*(a*d+b*c))^2 - 4*(a*d-b*c)^2 = 16*a*b*c*d := by ring
theorem traceRatio (x y t : ℂ) (h : t*(x-y) = 2*(x+y)) :
    (t-2)*x = (t+2)*y := by linear_combination h
theorem shrinking (g : ℝ) (pos : 0 < g) (h : g*(1/2)*(1/2) = g) : False := by linarith
end MetricEcho
