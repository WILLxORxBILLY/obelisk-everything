import Mathlib

namespace Phase33

theorem cutoff (c m₂ m₄ : ℝ) (hc : 0 < c) (h₂ : m₂ = c*(161/45))
    (h₄ : m₄ = c*(6817/405)) : 4*m₂ < m₄ := by linarith

theorem determinant :
    (161/45:ℝ)*(1062049/32805)-(6817/405)^2 = -247253512/1476225 ∧
    (9/4 - 0.94/16 : ℝ)*(6817/405) - (161/45)^2 > 0 := by norm_num

theorem odd (A B C : ℝ) (ha : 0 < A) (he : A*C - B^2 < 0) :
    A*B^2 - 2*B*B*A + C*A^2 < 0 := by
  have h := mul_neg_of_pos_of_neg ha he
  linarith

theorem gram (r d : ℝ)
    (h : 32*r ≤ d) : 4*r ≤ d/8 := by linarith

theorem dispersion (M g R a : ℝ) (ha : 0 < a) (hg : 0 ≤ M-g)
    (h : (M-g)*a ≤ R^2) (h₁ : M+g ≤ 8) :
    (M^2-g^2)*a ≤ 8*R^2 := by
  have l := mul_le_mul_of_nonneg_right h₁ (mul_nonneg hg ha.le)
  linarith

theorem remainder (z : ℝ) (hz : 0 ≤ z) :
    (110*16^4 + 27*200^2)*z ≤ 10^7*z := by linarith

end Phase33

#print axioms Phase33.cutoff
#print axioms Phase33.determinant
#print axioms Phase33.odd
#print axioms Phase33.gram
#print axioms Phase33.dispersion
#print axioms Phase33.remainder
