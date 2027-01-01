import Mathlib
namespace PriceTransfer

theorem floorBound (m p g e : ℝ) (hm : 0 ≤ m) (hp : m ≤ p)
    (hg : |g| ≤ 14) (he : |e| ≤ m/16) :
    m/8 ≤ p + e*g := by
  have h : |e*g| ≤ (m/16)*14 := by
    rw [abs_mul]
    exact mul_le_mul he hg (abs_nonneg _) (by positivity)
  linarith [(abs_le.mp h).1]

theorem normalized (r s t : ℝ) :
    r - (1/4-7/172)*s - (16/5)*(1+9*(7/172))*t =
    (200/43)*((215/1000)*r - (45/1000)*s - (47/50)*t) := by ring

theorem exterior (m o : ℝ) :
    m*m - (m-o)^2 = 2*m*o-o^2 := by ring

theorem probe (d delta R u a t h i : ℝ)
    (hu : i ≤ u)
    (hr : R ≤ (200/43)*(i-2*a*t+h*t^2) + d*delta) :
    R + (200/43)*(2*a*t-u-h*t^2) ≤ d*delta := by
  linarith

theorem exactColumn (d delta R a b h : ℝ) (hh : 0 < h)
    (hr : R ≤ (200/43)*(-a*b-2*a*(a/h)+h*(a/h)^2) + d*delta) :
    R + (200/43)*(a*b+a^2/h) ≤ d*delta := by
  have e : -a*b-2*a*(a/h)+h*(a/h)^2 = -(a*b+a^2/h) := by
    field_simp
    ring
  rw [e] at hr
  linarith

theorem strongColumn (d delta R a b h : ℝ)
    (hh : 0 < h) (ha : 0 < a) (hb : 0 ≤ b)
    (hR : 0 ≤ R)
    (hr : R + (200/43)*(a*b+a^2/h) ≤ d*delta) :
    0 < d*delta := by
  exact lt_of_lt_of_le (by positivity) hr

theorem sumReading (c d beta : ℝ) (hb : beta < 1/2)
    (hc : 0 ≤ c) (hd : c < d) :
    4+beta+c+(3/2-beta)*c^2 < 4+beta+d+(3/2-beta)*d^2 := by
  have h : 0 < (3/2-beta)*(d-c)*(d+c) :=
    mul_pos (mul_pos (by linarith) (by linarith)) (by linarith)
  linarith

#print axioms floorBound
#print axioms normalized
#print axioms exterior
#print axioms probe
#print axioms exactColumn
#print axioms strongColumn
#print axioms sumReading
end PriceTransfer
