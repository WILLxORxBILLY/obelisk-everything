import Mathlib
namespace Row

theorem lift (F Y J w Xi d : ℝ) (hf : F = Y + J/2 - 36/100*d)
    (hd : Xi = w*F-d) :
    (1+36/100*w)*F = Y+J/2+36/100*Xi := by linarith

theorem variance (a g : ℝ) (ha : 2 ≤ a) (hb : a ≤ 5/2)
    (_hg : 0 ≤ g) (hh : g ≤ 1/2) :
    32521/32700 ≤ (1+a+(1-3*a/5)*(1+25*g/24)-(a-1)*g-121/2400)*50/109
                    + 14/100*(a-1)*g := by
  nlinarith [mul_nonneg (sub_nonneg.mpr hb) (sub_nonneg.mpr hh),
             mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hh),
             mul_nonneg (sub_nonneg.mpr hb) _hg]

theorem spectral (g : ℝ) (h : 0 ≤ g) (k : g ≤ 1/2) :
    2023/2000 ≤ 14/100*g^2+62/100*(17/10-g^2/2) := by nlinarith

theorem outside (p q r : ℝ) (h : p+q+r = 1)
    (k : 32521/32700*p+2023/2000*q < 47/50) :
    (32521/32700-47/50)*p+(2023/2000-47/50)*q < 47/50*r := by linarith

theorem mesh (e : ℝ) : (8*e+e)/2+6/5*e*(5/2) = 15/2*e := by ring

#print axioms lift
#print axioms variance
#print axioms spectral
#print axioms outside
#print axioms mesh
end Row
