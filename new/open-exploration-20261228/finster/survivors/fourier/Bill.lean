import Mathlib
namespace Bill

theorem cubic : (56:ℝ)/64 + 249/64^2 < 1 := by norm_num
theorem close (x y : ℝ) :
    3*x^2+2*y^2 ≤ 10*x^2+524/100*y^2-281*(2*x*y/64+x^2/64^2) := by
  nlinarith [sq_nonneg (x-17984*y/28391), sq_nonneg y]
theorem det (u p q d T : ℝ) (h : 3*d-d^2 = T-p^2*q^2)
    (h1 : d^2 ≤ 25*u^2) (h2 : p^2*q^2 ≤ u^2) :
    |3/2*d-T/2| ≤ 13*u^2 := by
  rw [abs_le]
  constructor <;> nlinarith [sq_nonneg (p*q)]
theorem miss (u : ℝ) (hu : 0 < u) (hv : u ≤ 1/64) :
    625/1000+25*u^2 < (625/1000 : ℝ)*(1+72/100*u) := by nlinarith
#print axioms cubic
#print axioms close
#print axioms det
#print axioms miss
end Bill
