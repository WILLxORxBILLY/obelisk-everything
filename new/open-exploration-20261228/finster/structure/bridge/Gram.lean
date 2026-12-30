import Mathlib
namespace ComparisonTransfer
theorem scalar (w v : ℝ) (h : 0 ≤ w) (h' : w ≤ 1) (k : 0 ≤ v) (k' : v ≤ 1) :
    (2-w*v)*(1+w^2)*(1+v^2) ≤ 4 := by
  have m : 0 ≤ 2-w*v := by nlinarith
  have a : 0 ≤ 1-w^2 := by nlinarith
  have b : 0 ≤ 1-v^2 := by nlinarith
  linear_combination mul_nonneg m (mul_nonneg a b) +
    2*mul_nonneg (mul_nonneg h k) (sq_nonneg (1-w*v))

theorem cubic (x y z : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    x/3+5*y/3+16*z/3 ≤ 8/9*(x+3*y+6*z) := by linarith

theorem price :
    (4:ℝ)+64/9+3/10+1/3+(13/3)^2/60+(7/3)^2/15+25/12*(7/12)^2 < 14 := by
  norm_num

theorem transfer (s r m e : ℝ) (hs : m ≤ s) (hr : |r| ≤ 14) :
    m-14*|e| ≤ s+e*r := by
  have h := neg_le_abs (e*r)
  rw [abs_mul] at h
  linarith [mul_le_mul_of_nonneg_left hr (abs_nonneg e)]

theorem exterior (x y : ℝ) (hy : 0 ≤ y) (h : y ≤ x) (hx : 4 ≤ x) :
    4*y ≤ x^2-(x-y)^2 := by
  nlinarith

theorem mode (D a b : ℝ) :
    D^2/2*(a+b)-D*(D/2*(a-b)) = D^2*b := by ring

theorem operatorCoincidence (D K : ℝ) (hd : 1 < D) (hk : 0 < K) :
    D^2*((D+2)*(D-K+1)/(2*D*K*(D+1))) =
    D*(D+2)*(D+1-K)/(2*K*(D+1)) := by
  have hd' : 0 < D := by linarith
  have hd'' : 0 < D+1 := by linarith
  field_simp
  ring

theorem upperSwitch (s t u r v : ℝ)
    (h : s+t/6 < 8) (ht : t < 144/5)
    (h₁ : -4*(r^2+v^2) ≤ s-t/4)
    (h₂ : (24+4*u)^2/20 ≤ s+5*t/4)
    (hv : 0 ≤ v) (hr : v ≤ r) (hu : r ≤ u) :
    12/25 < u ∧ u < 1 ∧ 12/13*u*(1-u)+(u^2-r^2) < v^2 := by
  have hi : 12/13*u*(1-u)+(u^2-r^2) < v^2 := by
    linarith
  have hn : 0 ≤ u := by linarith
  have hq : 0 ≤ r := by linarith
  have hvu : v ≤ u := by linarith
  have hr2 := pow_le_pow_left₀ hq hu 2
  have hv2 := pow_le_pow_left₀ hv hvu 2
  refine ⟨?_, ?_, hi⟩
  · by_contra! hc
    nlinarith [mul_nonneg hn (sub_nonneg.mpr hc)]
  · nlinarith

#print axioms upperSwitch
#print axioms scalar
#print axioms cubic
#print axioms price
#print axioms transfer
#print axioms exterior
#print axioms mode
#print axioms operatorCoincidence
end ComparisonTransfer
