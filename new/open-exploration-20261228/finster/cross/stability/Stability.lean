import Mathlib

namespace CapExtension

theorem tangent (x m b n q : ℝ) :
    x - (2*b*m - b^2 - q) =
    (x - (m^2 - n^2)) + (m-b)^2 + (q - n^2) := by ring

theorem residual (h z d : ℝ) :
    z - h*(16/5*(z+d)) = (1 - 16/5*h)*z - 16/5*h*d := by ring

theorem strict_cap (h z d : ℝ) (hh : 0 < h) (hz : 0 ≤ z) (hd : 0 < d)
    (he : h*(16/5*(z+d)) ≤ z) : h < 5/16 := by
  by_contra! hf
  have h₁ := mul_nonpos_of_nonpos_of_nonneg (show 1 - 16/5*h ≤ 0 by linarith) hz
  have h₂ := mul_pos hh hd
  linarith [residual h z d]

theorem third_hit (a : ℝ) (h : (18/5 : ℝ)^2 ≤ (21/5)*(2 + 2*a)) :
    1/5 < a := by linarith

theorem fourth_hit (a : ℝ) (h : (12/5 : ℝ)^2 ≤ 4 + 10/5 + 2*a) :
    -3/5 < a := by linarith

theorem projection (x : ℝ) : (x + 3/5)^2 = x^2 + 6/5*x + 9/25 := by ring

theorem completion (a : ℝ) :
    a*(a-1) = 8*a - 20 + (a-4)*(a-5) := by ring

theorem cp (a : ℝ) :
    7/50*(a-1)^2 + (4*a+4*(24/25)*a*(5/2-a))/16 - 47/50 =
    -(2*a - 5)*(5*a - 16)/100 := by ring

theorem vector (a : ℝ) :
    7/50*(a-1)^2 + (4*a+5*(24/25)*a*(5/2-a))/16 - 47/50 =
    -2*(a-2)*(2*a-5)/25 := by ring

theorem mixed (u v t : ℝ) :
    (10 + 416/25*t - 32*t^2)*u^2 - 60*t*u*v + 9*v^2 -
    ((10 + 14*t + 170*t^2)*u^2 + 140*t*u*v) =
    (66/25 - 1452*t)*t*u^2 + v^2 + 8*(v-25/2*t*u)^2 := by ring

theorem margin (t : ℝ) (h : t ≤ 1/1000) :
    0 < 66/25-1452*t ∧ 14/5 < 16/5-242*t := by constructor <;> linarith

#print axioms tangent
#print axioms residual
#print axioms strict_cap
#print axioms third_hit
#print axioms fourth_hit
#print axioms projection
#print axioms completion
#print axioms cp
#print axioms vector
#print axioms mixed
#print axioms margin
end CapExtension
