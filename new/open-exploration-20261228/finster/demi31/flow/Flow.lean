import Mathlib

namespace Flow31

theorem edge (a b s t x y : ℝ)
    (hh : a*b = s*t) :
    0 ≤ a^2*x^2 + 2*(s*t)*x*y + b^2*y^2 := by
  rw [← hh]
  nlinarith [sq_nonneg (a*x+b*y)]

theorem clipped (a b c d u : ℝ) (hu : 0 ≤ u) (hc : a*b-c*d ≤ u) :
    max 0 (a*b-c*d) ≤ u := max_le hu hc

theorem gap (r g t m f y : ℝ) :
    (t^2 + m - 2*y + (r*y)^2 + f*y^2) =
    (t-r*y)^2 + (m-2*(1-t*r)*y+g*y^2) + (f-g)*y^2 := by ring

theorem twin (e : ℝ) (hl : 0 < e) (hh : e ≤ 1/100) :
    (7/50*(1-6*e^2+e^4)+(8+12*e^2)/10 > 47/50) ∧
    (47/50 < 7/50*(1-6*e^2+e^4)+(2*(8+12*e^2)+24*(9/10*e))/20) := by
  have h : e^2 ≤ 1/10000 := by nlinarith
  constructor
  · nlinarith [sq_nonneg (e^2),sq_pos_of_pos hl]
  · nlinarith [sq_nonneg (e^2)]

theorem obstruction (e u : ℝ) (he : 0 < e) (hh : e ≤ 1/100)
    (ht : u^2 ≤ 8.15*12*e^2*8) : u + 24*e^2 < 28.8*e := by
  have h1 : u < 28*e := by
    by_contra! h
    nlinarith [mul_self_le_mul_self (by linarith : (0:ℝ) ≤ 28*e) h, sq_pos_of_pos he]
  nlinarith
end Flow31
#print axioms Flow31.edge
#print axioms Flow31.clipped
#print axioms Flow31.gap
#print axioms Flow31.twin
#print axioms Flow31.obstruction
