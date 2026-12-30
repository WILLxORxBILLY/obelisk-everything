import Mathlib

namespace SupportRank

theorem lower (a : ℝ) (h : 1 ≤ a) (h' : a < 2) :
    47/50 < 1+a^2/5-43/50*(a-1)^2 := by
  have hpos : 0 < (2-a)*(33*a-20) :=
    mul_pos (by linarith) (by linarith)
  linear_combination hpos / 50

theorem tangent (x a c v : ℝ) (hv : 0 ≤ v) (hc : 0 ≤ c)
    (hx : 0 < c-v*(x-1)) (ha : 0 < c-v*(a-1)) :
    4*a/(c-v*(a-1)) + 4*(c+v)/(c-v*(a-1))^2*(x-a) ≤ 4*x/(c-v*(x-1)) := by
  field_simp
  nlinarith only [mul_nonneg (mul_nonneg hv (add_nonneg hc hv)) (sq_nonneg (x-a))]

theorem more (a c : ℝ) (ha : 2 < a) (hc : c ≤ 47/50)
    (hp : 0 < c-7/50*(a-1)^2) :
    10 < 4*a/(c-7/50*(a-1)^2) := by
  rw [lt_div_iff₀ hp]
  nlinarith

theorem radius (x a c : ℝ) (ha : 2 ≤ a) (hc : c ≤ 47/50)
    (hx : 1 ≤ x) (hp : 0 < c-7/50*(a-1)*(x-1)) :
    x < 54/7 := by
  nlinarith [mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hx)]

#print axioms lower
#print axioms tangent
#print axioms more
#print axioms radius

end SupportRank

namespace SupportRank

theorem determinantTest (x : ℝ) :
    3*(x^4+3)-(x^2+3)^2+4*x=2*x*(x+2)*(x-1)^2 := by ring

theorem short (p g G K : ℝ) (h : 4*(1+g^2) ≤ K) :
    4/5*p*(1+G*g)-(1+G^2)/25 ≤ p^2*K := by
  linear_combination mul_le_mul_of_nonneg_left h (sq_nonneg p) +
      sq_nonneg (2*p-1/5) + sq_nonneg (2*p*g-G/5)

theorem long (p g G K : ℝ) (hp : 0 ≤ p) (hq : p ≤ 1/21)
    (hg : 0 ≤ g) (hx : g ≤ 1) (hk : 17/5 ≤ K) :
    4/5*p*(1+G*g)-(1+G^2)/25 < p^2*K := by
  have h : p^2 ≤ 1/441 := by nlinarith
  have hf : g^2 ≤ 1 := by nlinarith
  have h₁ := mul_le_mul_of_nonneg_left hf (sq_nonneg p)
  have h₂ := mul_le_mul_of_nonneg_left hk (sq_nonneg p)
  nlinarith only [h₁,h₂,h,hq,sq_nonneg (2*p*g-G/5)]

theorem finish (s d G : ℝ) (global : 3*s/2 + d/2 ≥ 17/10)
    (stationary : s+7*d/50 ≤ 47/50)
    (summed : 2/5*(1+G^2) ≤ s-2*d/5+2*G^2/5) :
    d=1 ∧ s=4/5 := by constructor <;> linarith

#print axioms determinantTest
#print axioms short
#print axioms long
#print axioms finish
end SupportRank
