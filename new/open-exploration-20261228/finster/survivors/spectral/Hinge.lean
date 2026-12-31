import Mathlib
namespace Spectral

theorem rootSplit (a b c d : ℝ) :
    2 * ((a+b+c+d)/4)^2 - (a^2+b^2+c^2+d^2)/4 =
    (a*b+c*d)/2 - (a+b-c-d)^2/8 := by ring

theorem charge (u w t : ℝ) :
    (14:ℝ)/100*u^2 + 36/100*w^2 + (u-w)*(t*u-w) =
    (t+14/100)*u^2 - (t+1)*u*w + 136/100*w^2 := by ring

theorem tangent (t k z : ℝ) (hk : 0 ≤ k)
    (h : 4 * (k+136/100) * (t+14/100-k)=(t+1)^2) :
    0 ≤ t+14/100-k - (t+1)*z + (k+136/100)*z^2 := by
  have he : 4 * (k+136/100)*(t+14/100-k - (t+1)*z + (k+136/100)*z^2) =
      (2*(k+136/100)*z-(t+1))^2 := by linarith
  exact nonneg_of_mul_nonneg_right (by rw [he]; positivity)
      (by positivity : 0 < 4*(k+136/100))

theorem exactIdentity (c g d w : ℝ) :
    (3/2+29/100*w)*(c-14/100*g) =
    (17/10-1/2*g)+(3/2*c+29/100*d-17/10)
      +29/100*(w*(c-14/100*g)-d+g) := by ring

theorem mask (u v s : ℝ) (h : 0 ≤ u) (h2 : s*v ≤ 1) :
    s*v*u ≤ u := by nlinarith [mul_le_mul_of_nonneg_right h2 h]

theorem row (a b c z : ℝ) (hc : 0 < c) (hab : 0 < a+b)
    (h : z^2 ≤ (c*a-z)*(c*b-z)) :
    z ≤ c*a*b/(a+b) := by
  rw [le_div_iff₀ hab]
  apply le_of_mul_le_mul_left _ hc
  nlinarith

#print axioms rootSplit
#print axioms charge
#print axioms tangent
#print axioms exactIdentity
#print axioms mask
#print axioms row
end Spectral
