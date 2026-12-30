import Mathlib
namespace RadiusCap

theorem project (x t b : ℝ) :
    (1+b^2)*(x^2+t^2)-(-x+b*t)^2=(b*x+t)^2 := by ring

theorem leaf (x y p q : ℝ) (hp : 0 < p) (hq : 0 < q) :
    2*x*y ≤ x^2*(q/p)+y^2*(p/q) := by
  field_simp
  nlinarith [sq_nonneg (q*x-p*y)]

theorem triangle (x y r s : ℝ) :
    (x^2+y^2)*(r^2+s^2)-(x*r+y*s)^2=(x*s-y*r)^2 := by ring

theorem capacity (v x y : ℝ) (a : x^2+v^2 ≤ y^2)
    (b : y^2 ≤ x^2+v) : v ≤ 1 := by nlinarith

theorem hinge (d v q : ℝ) (hv : 0 ≤ v) (hd : v ≤ d) (hu : d ≤ 1) (hq : 1/2 ≤ q) :
    (d+v)*(d+v+2*q)/2 ≥ v*(v+2*q)+d^2 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr hd) (show 0 ≤ 2*q-d+v by linarith)]

theorem triple_margin (a b c w x : ℝ)
    (ha : (9/1000)*x*|b| ≤ a) (hb : |b| ≤ (36/10000)*x)
    (hc : 1/10 ≤ c) : 0 ≤ a + b*w + c*w^2 := by
  have e := mul_le_mul_of_nonneg_left hb (abs_nonneg b)
  rw [← sq, sq_abs] at e
  nlinarith [mul_nonneg (sub_nonneg.mpr hc) (sq_nonneg w), sq_nonneg (w+5*b)]

theorem recovery (d s v : ℝ) (h : d ≤ v+40*s) (hd : 0 ≤ d) :
    d^2 ≤ (11/10)*v^2+17600*s^2 := by
  nlinarith [sq_nonneg (v-400*s), mul_nonneg (sub_nonneg.mpr h)
    (show 0 ≤ v+40*s+d by linarith)]

theorem harmonic (m : ℝ) :
    m^3-3*m/7 - 16*m/175 - (3/5)*(m^2-1/5) =
    (m-1)*(m-1/5)*(m+3/5) := by ring

theorem price (a j u v e L : ℝ)
    (h : 25/9*j ≥ 2*u/100-26*v)
    (hh : 47/50+a^2*j-70664*e ≤ L) :
    47/50 + 9/25*a^2*(u/50-26*v) ≤ L + 70664*e := by
  nlinarith [mul_nonneg (sq_nonneg a) (sub_nonneg.mpr h)]

end RadiusCap
#print axioms RadiusCap.project
#print axioms RadiusCap.leaf
#print axioms RadiusCap.triangle
#print axioms RadiusCap.capacity
#print axioms RadiusCap.hinge
#print axioms RadiusCap.triple_margin
#print axioms RadiusCap.recovery
#print axioms RadiusCap.harmonic
#print axioms RadiusCap.price
