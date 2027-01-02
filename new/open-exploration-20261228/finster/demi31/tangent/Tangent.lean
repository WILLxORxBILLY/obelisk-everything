import Mathlib

/-! Report 210. Scalar implications, with the geometric and analytic hypotheses
    supplied in README.md. -/

namespace Demi31Tangent

theorem retained (s h v b i : ℝ) (hs : s = 67/150 + (71/1050)*h)
    (hh : 0 ≤ h) (hu : h ≤ 1) (hv : 0 ≤ v) (hi : 0 ≤ i)
    (hb : b ≤ (1+0.02*h)*v) :
    0.06*h*(v+i) ≤ (0.86*s - 67/300)*v + (0.14*s - 67/300)*b + 67/150*i := by
  rw [hs]
  have hm : 0 ≤ 67/300 - 0.14*(67/150 + (71/1050)*h) := by linarith
  linarith only [mul_nonneg hm (sub_nonneg.mpr hb), mul_nonneg hh hv,
    mul_nonneg (sq_nonneg h) hv, mul_nonneg (sub_nonneg.mpr hu) hi, hi]

theorem fourth (m x r : ℝ) (hx : 0 ≤ x)
    (h4 : 18*m^2 ≤ 4*x^2 + 1500*r^2*m + 6300*r^4) :
    m ≤ 0.48*x + 90*r^2 := by
  by_contra! h
  have hp : 0 < m - (0.48*x + 90*r^2) := sub_pos.mpr h
  have h1 : 0 < 18*(m + (0.48*x + 90*r^2))-1500*r^2 := by
    linarith [sq_nonneg r]
  linarith only [h4, mul_pos hp h1, sq_nonneg x, mul_nonneg hx (sq_nonneg r),
    pow_nonneg (sq_nonneg r) 2, show 0 ≤ r^4 by positivity]

theorem cloud (d s v H c P : ℝ)
    (hd : d = 5/100000000) (hs : 0 ≤ s) (hH : 0 ≤ H)
    (hv : v ≤ 3400*d*s + 200000*d^2*H)
    (hc : c-0.94 ≥ 0.01*H+0.0076*s-3*v-360*d*(10*s+317*H)-20000*d*H)
    (hp : P ≥ c-8*d*s) :
    P ≥ 0.94+0.003*(H+s) := by
  subst d
  linarith only [hs, hH, hv, hc, hp]

theorem scalar_reciprocal (U c D : ℝ) (hu : 0 < U) (hc : 0 < c)
    (hm : c ≤ 1) (hd : 0 ≤ D) (hb : U ≤ 1/c + D) :
    c-D ≤ 1/U := by
  have hpos : 0 < 1/c + D := lt_of_lt_of_le hu hb
  apply le_trans _ (one_div_le_one_div_of_le hu hb)
  rw [le_div_iff₀ hpos]
  apply (mul_le_mul_iff_left₀ hc).mp
  field_simp
  nlinarith [mul_nonneg hd (show 0 ≤ 1-c^2 by nlinarith),
    mul_nonneg hc.le (sq_nonneg D)]

theorem radial_endpoint (x : ℝ) (hx : 0 < x) :
    0.14*(5/2-x-1)^2 + 4*(5/2-x)/16 + (5/8)*(67/150)*(24/25)*(5/2-x)*x
    < (0.94:ℝ) := by
  nlinarith [sq_pos_of_pos hx]

#print axioms retained
#print axioms fourth
#print axioms cloud
#print axioms scalar_reciprocal
#print axioms radial_endpoint
end Demi31Tangent
