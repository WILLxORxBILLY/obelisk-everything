import Mathlib

/-! Report 51. Scalar parts of the explicit width proof. -/
namespace Width

theorem surplus (v u b t : ℝ) (hv : 0 ≤ v) (hu : u ≤ 3*v) (hb : 0 ≤ b)
    (hl : 2/5 ≤ t) (hh : t ≤ 9/20) :
    (0.86-t/2)*v+(0.14-t/2)*u+t*b ≥ (v+b)/5 := by
  linarith only [hv, hb,
    mul_nonneg (show 0 ≤ t/2-0.14 by linarith) (sub_nonneg.mpr hu),
    mul_nonneg (sub_nonneg.mpr hh) hv, mul_nonneg (sub_nonneg.mpr hl) hb]

theorem radial_error (r x y q : ℝ) (hr : r^2=x^2+y^2) (hs : q ≤ r+x)
    (hx : x ≤ r) : (x-q)^2+y^2 ≤ (r-q)^2 + 2*y^2 := by
  linarith only [hr, mul_nonneg (sub_nonneg.mpr hs) (sub_nonneg.mpr hx)]

theorem fourth_power (A s d : ℝ) (hd : 0 ≤ d) (h : d ≤ 1)
    (h4 : 8*A^2 ≤ 4*(30*s+1600*d^2)^2 + 10^6*d^3) :
    A^2 ≤ 10^7*(s^2+d^3) := by
  linarith only [h4, sq_nonneg (30*s-1600*d^2), sq_nonneg s,
    pow_nonneg hd 3, mul_nonneg (pow_nonneg hd 3) (sub_nonneg.mpr h)]

theorem split_kernel (x d b z t u : ℝ)
    (ht : 1/5 ≤ t) (hu : 15 ≤ u)
    (hz : z^2 ≤ 17*d^2 + 1296*b^2 + 2*x^2) :
    z^2/1000 ≤ 8*x^2 + t*d^2 + u*b^2 := by
  linarith only [hz, sq_nonneg x, sq_nonneg d, sq_nonneg b,
    mul_nonneg (sub_nonneg.mpr ht) (sq_nonneg d),
    mul_nonneg (sub_nonneg.mpr hu) (sq_nonneg b)]

theorem outside (c f h t r : ℝ) (hc : c ≤ 1) (hr : 0 ≤ r) (hf : 0 ≤ f)
    (hfr : f ≤ r) (hft : f ≤ t) (hf4 : f ≤ 1/4) (hh : 0 ≤ h)
    (hr4 : r ≤ 1/10000) :
    r/10*(h+t) ≤ (1-f)^2*h/10000 + 2*(1-f)*r*t - c*f^2 := by
  have ht : 0 ≤ t := hf.trans hft
  have h1 : 1/2 ≤ (1-f)^2 := by nlinarith
  linarith only [mul_nonneg (sub_nonneg.mpr h1) hh,
    mul_nonneg (sub_nonneg.mpr hr4) hh, hh,
    mul_nonneg (sub_nonneg.mpr hf4) (mul_nonneg hr ht),
    mul_nonneg (sub_nonneg.mpr hc) (sq_nonneg f),
    mul_le_mul hfr hft hf hr, mul_nonneg hr ht]

theorem large_price (L D t : ℝ) (hL : 47/50 + t ≤ L)
    (hD : D ≤ 6400/7*L + 72) (ht : 0 ≤ t) (ht1 : t ≤ 1) :
    47/50 + t/100000*D ≤ L := by
  linarith only [hL, ht, mul_le_mul_of_nonneg_left hD ht,
    mul_nonneg (sub_nonneg.mpr ht1) (show 0 ≤ L - 47/50 by linarith)]

theorem sign_opening (ρ : ℝ) :
    (1/5)^2 + (1/5)*(4/5+ρ) - (1/5-ρ) = (6/5)*ρ := by ring

theorem cap_center (m : ℝ) :
    0.64 - 2*|m+0.6| ≤ (m-0.2)^2 := by
  linarith only [sq_nonneg (m+0.6), le_abs_self (m+0.6), abs_nonneg (m+0.6)]

theorem cap_projection (u t m q : ℝ) (h : u=1/5)
    (h1 : |m+0.6*u| ≤ t) (h2 : q ≤ 0.16 + 0.2*u^2+t) :
    q-0.4*m + 0.04 ≤ 0.256 + 1.4*t := by
  subst u
  linarith only [h2, (abs_le.mp h1).1]

theorem cap_overlap (h p t r : ℝ)
    (h1 : 0.64*p-2*r ≤ h*(0.256+t)) :
    p ≤ 2/5*h + 25/16*h*t + 25/8*r := by linarith only [h1]

theorem incidence (n : ℤ) :
    (if n=0 then 20 else 0) ≤ n*(n-1)-8*n+20 := by
  split
  · subst n
    norm_num
  · by_cases h : n ≤ 4
    · linarith only [mul_nonneg (show 0 ≤ 4-n by omega) (show 0 ≤ 5-n by omega)]
    · linarith only [mul_nonneg (show 0 ≤ n-4 by omega) (show 0 ≤ n-5 by omega)]

theorem coverage (t r s : ℝ) :
    120*(1/8+t)+62*r-8*14*(5/16-s)+20 =
    120*t+62*r+112*s := by ring

end Width

#print axioms Width.surplus
#print axioms Width.radial_error
#print axioms Width.fourth_power
#print axioms Width.split_kernel
#print axioms Width.outside
#print axioms Width.large_price
#print axioms Width.sign_opening
#print axioms Width.cap_center
#print axioms Width.cap_projection
#print axioms Width.cap_overlap
#print axioms Width.incidence
#print axioms Width.coverage
