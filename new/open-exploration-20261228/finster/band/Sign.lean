import Mathlib
namespace Band

/-- Save the lower product in the sign correction. The square roots are
    u = sqrt(top), v = sqrt(bot), a and b for the two paired products. -/
theorem factor {u v a b s : ℝ} (hv : 0 ≤ v) (hb : v ≤ b) (hba : b ≤ a)
    (ha : a ≤ u) (hs : 2*(a+b) ≤ s) (pos : 0 < s) :
    (a^2-b^2)/s ≤ (u-v)/2 := by
  rw [div_le_iff₀ pos]
  have h := mul_le_mul (show a-b ≤ u-v by linarith) hs
    (by linarith : 0 ≤ 2*(a+b)) (by linarith : 0 ≤ u-v)
  nlinarith

theorem factor_thin {u v e : ℝ} (hv : 0 ≤ v) (h : v ≤ u) (he : u^2-v^2 ≤ e) :
    u-v ≤ Real.sqrt e := by
  apply Real.le_sqrt_of_sq_le
  nlinarith [mul_nonneg hv (sub_nonneg.mpr h)]

theorem merged {X Y s t c d m L P N K : ℝ} (hs : 0 < s)
    (ht : 0 ≤ t) (hu : t ≤ s) (hx : 0 ≤ X) (hy : 0 ≤ Y)
    (h : X+2*Y = s^2-t^2) (hc : m ≤ c) (hd : 2*m ≤ d)
    (hp : 0 ≤ L-P + 2*s*(s-t)*m) (hn : N ≤ L)
    (bound : s*K ≤ (s+t)/2*P+(s-t)/2*N-s*(c*X+d*Y)) :
    K ≤ L := by
  have a := mul_nonneg (show 0 ≤ (s+t)/2 by linarith) hp
  have b := mul_nonneg (show 0 ≤ (s-t)/2 by linarith) (sub_nonneg.mpr hn)
  have y : m*(s^2-t^2) ≤ c*X+d*Y := by
    rw [←h]
    nlinarith [mul_le_mul_of_nonneg_right hc hx, mul_le_mul_of_nonneg_right hd hy]
  apply le_of_mul_le_mul_left _ hs
  linarith [mul_le_mul_of_nonneg_left y hs.le]
#print axioms factor
#print axioms factor_thin
#print axioms merged
end Band
