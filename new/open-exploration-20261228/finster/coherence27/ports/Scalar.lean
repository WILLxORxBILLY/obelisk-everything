import Mathlib
namespace Ports

-- Linear supporting inequality after multiplying by 200(1+q)^2.
noncomputable def Gap (q p c : ℝ) := 200*(1+q)^2*(c-47/50)-(53+100*q+7*q^2)*(p-3-2*q)
theorem small (q : ℝ) (a : 0 ≤ q) (b : q ≤ 1/10) :
    0 < Gap q ((100-154*q^2)/32) (1-43*q^2/25) := by
  unfold Gap
  have h1 := mul_nonneg a (sub_nonneg.mpr b)
  have h2 := mul_nonneg (sq_nonneg q) (sub_nonneg.mpr b)
  have h3 := mul_nonneg (pow_nonneg a 3) (sub_nonneg.mpr b)
  linarith [sq_nonneg q]
theorem below (q : ℝ) (a : 1/10 ≤ q) (b : q < 1) :
    0 < Gap q (2-q^2) (16/25-q^2/2) := by
  unfold Gap
  have e : 0 < (1-q)*(93*q-7)*(1+q)^2 :=
    mul_pos (mul_pos (by linarith) (by linarith)) (pow_pos (by linarith) 2)
  linarith
theorem endL (q : ℝ) (a : 1 < q) : 0 < Gap q 1 (7/50) := by
  unfold Gap
  have e : 0 < 2*(1+q)*(q-1)*(7*q+27) := by
    exact mul_pos (mul_pos (mul_pos (by norm_num) (by linarith)) (by linarith)) (by linarith)
  linarith
theorem endR (q : ℝ) (a : 1 < q) : 0 < Gap q (q^2) (7/50*q^2) := by
  unfold Gap
  have e : 0 < (1+q)*(q-1)*(21*q^2-30*q+29) :=
    mul_pos (mul_pos (by linarith) (by linarith)) (by nlinarith [sq_nonneg (7*q-5)])
  linarith
theorem slope (q : ℝ) (a : 0 ≤ q) :
    53+100*q+7*q^2 < 64*(1+q)^2 := by nlinarith

theorem bessel (k s d : ℝ) (hk : 5 ≤ k) (hd : d ≤ 2*s-s^2) :
    (k-1)/2*d ≤ (k-1)*s-2*s^2 := by
  linarith [mul_nonneg (sub_nonneg.mpr hk) (sq_nonneg s),
    mul_nonneg (show 0 ≤ k-1 by linarith) (sub_nonneg.mpr hd)]

theorem graph (k d : ℝ) (a : 3 ≤ d) (b : d ≤ k-1) :
    k-3 ≤ (k-d)*(d-2) := by nlinarith

theorem merge (z : ℝ) :
    2*z*(1-z) ≤ 1/2 := by nlinarith [sq_nonneg (2*z-1)]
end Ports
