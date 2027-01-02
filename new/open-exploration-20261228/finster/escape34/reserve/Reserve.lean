import Mathlib
namespace Reserve34
theorem tangent (g u : ℝ) (hg : 0 ≤ g) (hu : 0 ≤ u) :
    (3*g^2-u^2)*u ≤ 2*g^3 := by
  nlinarith [mul_nonneg (sq_nonneg (g-u)) (show 0 ≤ 2*g+u by positivity)]

theorem transfer (p q r f a b : ℝ) (h : 0 ≤ f-r)
    (hp : p ≤ f-r) (hq : q ≤ f-r) (ha : 0 ≤ a) (hb : 0 ≤ b)
    (ht : a+b ≤ 1) : a*p+b*q+r ≤ f := by
  nlinarith [mul_le_mul_of_nonneg_left hp ha, mul_le_mul_of_nonneg_left hq hb,
    mul_nonneg (sub_nonneg.mpr ht) h]

theorem pair_gap (a b c d : ℝ) :
    (a*c-b*d)^2 - (a^2-b^2)*(c^2-d^2) = (a*d-b*c)^2 := by ring

theorem pressure (x z r : ℝ) (h : 0 < r) :
    157/150 - 2/3*z - 1/(9*r) ≤ 157/150-2/3*(x+z)+r*x^2 := by
  field_simp
  nlinarith [sq_nonneg (3*r*x-1)]

theorem cap (u v w : ℝ)
    (ht : u^2+v^2 ≤ 1) (hy : w^2 ≤ 1) : u*w ≤ 1 := by
  nlinarith [sq_nonneg (u-w)]

theorem one (x z : ℝ) (hz : z ≤ 1/20) :
    47/50 < 157/150 - 2/3*(x+z) + 84/53*x^2 := by
  linarith [pressure x z (84/53) (by norm_num)]
end Reserve34
#print axioms Reserve34.tangent
#print axioms Reserve34.transfer
#print axioms Reserve34.pair_gap
#print axioms Reserve34.pressure
#print axioms Reserve34.cap
#print axioms Reserve34.one
