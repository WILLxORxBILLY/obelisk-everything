import Mathlib
namespace Sector

-- The touching slope at one, the binary simplex and the variance transfer.
theorem tangent (q : ℝ) : 7/50*q^2 - 17/20*q + 7/40 + q/2 + 7/200*q^2 =
    7/40*(q-1)^2 := by ring

theorem cross (q m : ℝ) (hm : q ≤ m) (hm' : m ≤ 3*q/2) :
    7/50*m^2+43/50*(m-q)*(3*q-m)-17/20*m+7/40+q/2+7/200*q^2 ≥ 0 := by
  by_cases h : 164*q ≥ 85
  · nlinarith [sq_nonneg (q-1), mul_nonneg (sub_nonneg.mpr hm) (sub_nonneg.mpr hm'),
      mul_nonneg (sub_nonneg.mpr hm) (sub_nonneg.mpr h)]
  · nlinarith [sq_nonneg (398*q-155), mul_nonneg (sub_nonneg.mpr hm) (sub_nonneg.mpr hm'),
      mul_nonneg (sub_nonneg.mpr hm') (show 0 ≤ 85-164*q by linarith)]

theorem middle (q m : ℝ) :
    7/50*m^2+43/50*(3*m^2-8*m*q+6*q^2)-17/20*m+7/40+q/2+7/200*q^2 > 0 := by
  nlinarith [show (7/50*m^2+43/50*(3*m^2-8*m*q+6*q^2)-17/20*m+7/40+q/2+7/200*q^2 : ℝ)
    = (544*m-688*q-85)^2/108800 + (91872*q^2-62560*q+11815)/108800 by ring,
    sq_nonneg (544*m-688*q-85), sq_nonneg (183744*q-62560)]

theorem small (h : ℝ) :
    h^2-87/100*(h-1) ≥ 27231/40000 := by nlinarith [sq_nonneg (h-87/200)]

theorem glue (a b c d : ℝ) :
    (a^2+b^2+c^2+d^2) - (a+b+c+d)^2/4 =
    ((a-b)^2+(a-c)^2+(a-d)^2+(b-c)^2+(b-d)^2+(c-d)^2)/4 := by ring

theorem split (u v : ℝ) :
  u^2+v^2+86/25*u*v-93/200*u^2 =
    (v+43/25*u)^2-12117/5000*u^2 := by ring

theorem projected (s n : ℝ) (hs : 0 ≤ s) (hu : s ≤ n) :
    43/50*n*s - 43/100*s^2+s^2/6 ≥ 179/300*n*s := by
  nlinarith [mul_nonneg hs (sub_nonneg.mpr hu)]

theorem residual (n : ℝ) :
    (179/300 - 27/50)*n^2-1/20*n+1/80 > 0 := by
  nlinarith [sq_nonneg (34*n-15)]

theorem endwall (y : ℝ) : 1-y+33/50*y^2 > 0 := by
  nlinarith [sq_nonneg (66*y-50)]

#print axioms cross
#print axioms middle
#print axioms projected
#print axioms endwall
end Sector
