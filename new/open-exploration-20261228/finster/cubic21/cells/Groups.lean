import Mathlib
namespace Groups
theorem quota (n m : ℕ) (hn : 0 < n) :
    2*(m:ℝ)+1 ≤ (n:ℝ)+(m:ℝ)*(m+1)/n := by
  have a : (0:ℝ) < n := by exact_mod_cast hn
  have b : 0 ≤ ((n:ℝ)-m)*((n:ℝ)-m-1) := by
    rcases le_or_gt n m with l|l
    · have u : (n:ℝ) ≤ m := by exact_mod_cast l
      exact mul_nonneg_of_nonpos_of_nonpos (by linarith) (by linarith)
    · have u : (m:ℝ)+1 ≤ n := by exact_mod_cast l
      exact mul_nonneg (by linarith) (by linarith)
  field_simp
  linarith
theorem packet (k p z : ℝ) (h : z*(1+k*p) ≤ 1) (hp : 0 ≤ p) :
    k*(p^2*z) ≤ p*(1-z) := by
  linarith [mul_le_mul_of_nonneg_left h hp]
theorem sparse (n u v : ℝ) (h : (n-3)*u ≤ v) :
    (n-4)*u ≤ v-u := by linarith
theorem endpoint :
    16*(3-2/(1+5/11:ℝ)) = 26 ∧
    28 < 16*(3-2/(1+10/16:ℝ)) ∧
    16*(3-2/(1+10/16:ℝ)) ≤ 29 ∧
    (3-7/40:ℝ)^2 < 8 ∧
    (4:ℝ)/10^8 < 1/2000*(1/25)*(2/5)^3/(4*172/25) := by norm_num
#print axioms quota
#print axioms packet
#print axioms sparse
#print axioms endpoint
end Groups
