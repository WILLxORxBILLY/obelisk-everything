import Mathlib

namespace SplitGram

theorem wedgeLoss (b c : ℝ) :
    4*b^2-2*(c-b)^2+4/3*c^2 ≥ -(c-b)^2 := by
  linarith [sq_nonneg (3*b+c)]

theorem tilt (a h : ℝ) :
    2*a^2+2*a*h-h^2/6 ≥ -(h-2*a)^2/4 := by
  linarith [sq_nonneg (6*a+h)]

theorem anisotropy (x : ℝ) :
    -(2/3)*x + 25/48*(x-1/5)^2 ≥ -7/20 := by
  linarith [sq_nonneg (x-21/25)]

theorem corner (V R : ℝ) (a : 0 ≤ V) (b : V ≤ 3)
    (u : R ≥ -(7/20)*V^2) (v : R ≥ -(3-V)^2/4) : R ≥ -(49/100)*V := by
  by_cases h : V ≤ 7/5
  · nlinarith
  · nlinarith

theorem final_bound (K d V : ℝ) (h : 1 ≤ K) (j : K ≤ 2) (v : 0 ≤ V)
    (e : d ≤ 29/100) :
    1/2+K-K^2/2 + K^2/5 - 9/25*(K-1)^2 + (51/100 - 43/25*d)*V ≥
      47/50 + 7/625*V := by
  nlinarith [mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr j),
     mul_nonneg (sub_nonneg.mpr e) v]

#print axioms wedgeLoss
#print axioms tilt
#print axioms anisotropy
#print axioms corner
#print axioms final_bound

end SplitGram
