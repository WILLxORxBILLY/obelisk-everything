import Std

namespace ExposedProduct

-- Rational scalar components only. Products are written without radicals.
theorem low (p y : Rat) (hp : 0 < p) (hi : p ≤ 1/2)
    (hy : 0 ≤ y) (hs : y ≤ p/4) :
    (1-2*p)^2 ≤ (1-p)*(1-2*p+y) ∧ 4*p*y ≤ p^2 := by
  have := Rat.mul_nonneg (show 0 ≤ p by grind) (show 0 ≤ 1-2*p by grind)
  have := Rat.mul_nonneg (show 0 ≤ 1-p by grind) hy
  have := Rat.mul_nonneg (show 0 ≤ p by grind) (show 0 ≤ p-4*y by grind)
  grind

theorem factor (p u : Rat) :
    u^2*(1-p)*(1-2*p+p*u^2)-(u-p)^2 =
    p*(u-1)^2*((1-p)*(u+1)^2-1) := by grind

theorem high (p u : Rat) (hp : 0 < p) (hi : p ≤ 1/2) (hu : 1/2 ≤ u) :
    (u-p)^2 ≤ u^2*(1-p)*(1-2*p+p*u^2) ∧ p ≤ 4*p*u^2 := by
  have H : 0 ≤ (u-1)^2 := by
    by_cases hh : u < 1
    · have := Rat.mul_nonneg (show 0 ≤ 1-u by grind) (show 0 ≤ 1-u by grind)
      grind
    · have := Rat.mul_nonneg (show 0 ≤ u-1 by grind) (show 0 ≤ u-1 by grind)
      grind
  have A := Rat.mul_nonneg (show 0 ≤ u-1/2 by grind) (show 0 ≤ u-1/2 by grind)
  have B := Rat.mul_nonneg (show 0 ≤ 1/2-p by grind) (show 0 ≤ (u+1)^2 by grind)
  have C : 1/8 ≤ (1-p)*(u+1)^2-1 := by grind
  have K := Rat.mul_nonneg (Rat.mul_nonneg (show 0 ≤ p by grind) H)
    (show 0 ≤ (1-p)*(u+1)^2-1 by grind)
  have := Rat.mul_nonneg (show 0 ≤ p by grind) (show 0 ≤ 4*u^2-1 by grind)
  have := factor p u
  grind

theorem weighted (a b x y : Rat) (ab : a^2+b^2=1) :
    (a*x+b*y)^2 ≤ x^2+y^2 := by
  have hh : 0 ≤ (a*y-b*x)^2 := by
    by_cases h : a*y < b*x
    · have := Rat.mul_nonneg (show 0 ≤ b*x-a*y by grind) (show 0 ≤ b*x-a*y by grind)
      grind
    · have := Rat.mul_nonneg (show 0 ≤ a*y-b*x by grind) (show 0 ≤ a*y-b*x by grind)
      grind
  have eq : (a*x+b*y)^2 + (a*y-b*x)^2 = (a^2+b^2)*(x^2+y^2) := by grind
  rw [ab] at eq
  grind

theorem small (p beta cost : Rat)
    (h : cost ≤ (1-2*p)*p + p^2 + 4*p*beta) :
    cost ≤ p*(1-p) + 4*p*beta := by grind

theorem complement (p beta cost : Rat) (hp : 1/2 ≤ p) (hb : 0 ≤ beta)
    (h : cost ≤ 2*beta + (1-p)*p) :
    cost ≤ p*(1-p) + 4*p*beta := by
  have := Rat.mul_nonneg (show 0 ≤ 2*p-1 by grind) hb
  grind

theorem guard (p b g beta cost : Rat) (h : p = g+b)
    (hc : cost ≤ b + g*(1-g) + 4*g*beta) :
    cost ≤ p - g^2 + 4*g*beta := by grind

#print axioms low
#print axioms factor
#print axioms high
#print axioms weighted
#print axioms small
#print axioms complement
#print axioms guard
end ExposedProduct
