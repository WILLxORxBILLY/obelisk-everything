import Mathlib
namespace StarStress

theorem mean_floor (G c : ℝ) (h : 0 ≤ G)
    (h₁ : 7/50*G^2 ≤ c)
    (h₂ : 1 + (1+G)^2/5 - 43/50*G^2 ≤ c) : 27/100 ≤ c := by
  by_cases hl : G ≤ 7/5
  · nlinarith [mul_nonneg h (sub_nonneg.mpr hl)]
  · nlinarith

theorem row_charge (a r d m t s c : ℝ) (h : (a-1)*(r-d)=0)
    (hx : c=m+2*t+s-d*(a-1)) (hy : t+s=a*r) :
    c = m + (a+1)*r - s := by
  linarith

theorem force (c m h g a r s : ℝ)
    (hc : 27/100 ≤ c) (hg : 0 ≤ g) (hg₂ : g^2 ≤ 7/50*c)
    (ha : 1 ≤ a) (hb : a ≤ 8)
    (hs : 0 ≤ s) (hh : 0 ≤ h) (hr : h ≤ g + r)
    (hrow : c=m+(a+1)*r-s)
    (hp : m^2+(m+h)^2/5-43/50*h^2 ≤ c*m) :
    1/500 < r := by
  by_contra! he
  have hm : c-9/500 ≤ m := by
    nlinarith [mul_nonneg (show 0 ≤ a+1 by linarith) (sub_nonneg.mpr he)]
  have hq : g ≤ 73/100*c := by
    by_contra! hx
    nlinarith [mul_nonneg (show 0 ≤ c by linarith) (sub_nonneg.mpr hc)]
  have hd : h ≤ 4/5*m := by linarith
  have h₀ : 109/100*m^2 ≤ c*m := by
    nlinarith [mul_nonneg hh (sub_nonneg.mpr hd),
      mul_nonneg (show 0 ≤ m by linarith) (sub_nonneg.mpr hd)]
  nlinarith [mul_pos (show 0 < m by linarith)
    (show 0 < 109/100*m-c by linarith)]

theorem tangent (r x : ℝ) (hr : 1/500 < r) (hx : x-r ≥ 0) :
    1/500 < x := by linarith

theorem dependent (d p g G : ℝ) (hd : d=p*(g+2))
    (he : d=p*g-7/50*G) (hp : 0 < p) (hg : 0 ≤ G) : False := by
  linarith

#print axioms mean_floor
#print axioms row_charge
#print axioms force
#print axioms tangent
#print axioms dependent
end StarStress
