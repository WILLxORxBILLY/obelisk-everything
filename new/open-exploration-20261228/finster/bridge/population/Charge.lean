import Mathlib
namespace Population

theorem large (T P Q B : ℝ)
    (h : 13/4 * B ≥ T^2) (p : 13/4 * P ≤ T) (q : Q ≤ P) :
    T*(P+Q) ≤ B+13/4*P*Q := by
  have r := mul_nonneg (show 0 ≤ T-13/4*P by linarith)
    (show 0 ≤ T-13/4*Q by linarith)
  nlinarith

theorem collapse (T P Q : ℝ) (p : T ≤ 13/4*P) (q : 0 ≤ Q) :
    T*Q ≤ 13/4*P*Q := by
  exact mul_le_mul_of_nonneg_right p q

theorem weighted (L N z : ℝ) (hl : 13/4 ≤ L) (hu : L ≤ 829469/100000)
    (hz : N^2 ≤ 16*z) :
    L*N^2-(L-13/4)*z ≤ 79794/10000*N^2 := by
  have a := mul_nonneg (sub_nonneg.mpr hl) (sub_nonneg.mpr hz)
  have b := mul_nonneg (sub_nonneg.mpr hu) (sq_nonneg N)
  nlinarith [sq_nonneg N]

theorem small (u : ℝ) (hu : 0 ≤ u) (h : u ≤ 1/100) :
    79794/10000*u^2 < 3/10000+u/20 := by
  nlinarith [mul_nonneg hu (show 0 ≤ 1/100-u by linarith)]

#print axioms large
#print axioms collapse
#print axioms weighted
#print axioms small
end Population
