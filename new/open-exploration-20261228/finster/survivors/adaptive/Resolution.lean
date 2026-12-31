import Mathlib
namespace Adaptive
theorem gap (g t : ℝ) (hg : (19/20)^2 ≤ g) (ht : 0 ≤ t)
    (h : t ≤ 1/40) (r : g ≤ 157*t^2) : False := by nlinarith
theorem perturb :
    (2000:ℝ)/10^10 + 250*(2000/10^10)^2 < 1/2 ∧
    1/240 - (2000:ℝ)/10^10 > 1/250 := by norm_num
theorem cap :
    (6:ℕ)*6+6*3 = 54 ∧ 4*6+8*3 = 48 := by decide
theorem cover :
    (10:ℕ)*6+6+4 = 70 ∧ 12*5+2*5 = 70 := by decide
theorem order : (70:ℚ)*(41/35)=70+12 := by norm_num
theorem schur (v a t : ℝ) (hv : |v| ≤ 12*a*t) :
    v^2 ≤ 144*a^2*t^2 := by nlinarith [sq_abs v, sq_nonneg (|v| - 12*a*t),
      mul_le_mul_of_nonneg_right hv (abs_nonneg v),
      mul_le_mul_of_nonneg_right hv (le_trans (abs_nonneg _) hv)]
theorem cluster :
    (215:ℝ)/1000*(24*2)^2+45/1000*40*24^2 < 2000 := by norm_num
theorem cubature (p d a b c : ℝ)
    (ha : |a-p| ≤ d) (hb : |b-p| ≤ d) (hc : |c-p| ≤ d) :
    (a+b)/2-c ≤ 2*d := by
  linarith [(abs_le.mp ha).2, (abs_le.mp hb).2, (abs_le.mp hc).1]
theorem insert (p k d : ℝ) (hk : 0 < k) :
    p^2*d/k-p^2*d/(k+1)=p^2*d/(k*(k+1)) := by
  field_simp
  ring
#print axioms gap
#print axioms perturb
#print axioms cap
#print axioms cover
#print axioms order
#print axioms schur
#print axioms cluster
#print axioms cubature
#print axioms insert
end Adaptive
