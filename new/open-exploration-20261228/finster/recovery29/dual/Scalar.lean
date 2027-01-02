import Mathlib

namespace ScalarDual

theorem barrier (r B : ℝ) (_hr : 1 < r) (hb : 2 ≤ B) (h3 : B ≤ 3)
    (hk : r+1 ≤ B*(r-1)) :
    12 ≤ (B-1)*(r^2-1)+2*(r+1) := by
  have u : 0 ≤ ((B-1)*r-(B+1))*((B-1)*r+(B+3)) :=
    mul_nonneg (by linarith) (by nlinarith)
  apply le_of_mul_le_mul_left _ (show 0 < B-1 by linarith)
  nlinarith

theorem small (B b h d m : ℝ) (hb : 0 < B) (he : 2*B*m = B^2+b^2+h^2)
    (hd : B*d ≤ 1) : b + h^2/2*d ≤ m := by
  apply le_of_mul_le_mul_left _ hb
  nlinarith [sq_nonneg (b-B),mul_le_mul_of_nonneg_right hd (sq_nonneg h)]

theorem large (B b h k m : ℝ) (_hk : 0 < k) (hb : k ≤ B)
    (he : 2*B*m = B^2+b^2+h^2) (hm : 2*m ≤ B+k) :
    2*k*b+h^2 ≤ 2*k*m := by
  nlinarith [sq_nonneg (b-k), mul_le_mul_of_nonneg_left hm (sub_nonneg.mpr hb)]

theorem clipped (R p b h : ℝ) :
    6+(R^2-1)+p^2/2-b*(R^2-1)-h*(R-1)*p ≥
    6-(b-1)*(R^2-1)-h^2/2*(R-1)^2 := by
  linarith [sq_nonneg (p-h*(R-1))]

theorem debit (m v B : ℝ) (hm : B/2 ≤ m) (hv : v ≤ 1) :
    7-B/2+(B/2-1)*(1-v) ≤ m-B/2+6-(m-1)*v := by
  nlinarith [mul_nonneg (sub_nonneg.mpr hm) (sub_nonneg.mpr hv)]

theorem stabilise (s x y : ℝ) (hs : 25/148*s ≤ y) :
    5/848*s+1023/1060*x ≤ (1-37/1060)*x + 37/1060*y := by linarith

end ScalarDual
#print axioms ScalarDual.barrier
#print axioms ScalarDual.small
#print axioms ScalarDual.large
#print axioms ScalarDual.clipped
#print axioms ScalarDual.debit
#print axioms ScalarDual.stabilise

theorem cone_growth (u v B k : ℝ) (hu : 1 ≤ u) (hv : u ≤ v)
    (hb : 2 ≤ B) (hk : 0 ≤ k) :
    (B-2)*(u^2-1)+k*(u+1)^2 ≤ (B-2)*(v^2-1)+k*(v+1)^2 := by
  have h : u^2 ≤ v^2 := by nlinarith
  have h' : (u+1)^2 ≤ (v+1)^2 := by nlinarith
  exact add_le_add (mul_le_mul_of_nonneg_left (by linarith) (by linarith))
    (mul_le_mul_of_nonneg_left h' hk)

#print axioms cone_growth
