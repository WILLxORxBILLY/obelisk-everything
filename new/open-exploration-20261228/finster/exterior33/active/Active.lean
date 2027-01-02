import Mathlib

namespace StarProbe

theorem lever (F X Y T r : ℝ) (hF : Y ≤ F) (hX : X / 2 - T ≤ F)
    (hr : 0 ≤ r) (hs : r ≤ 1/2) (hb : Y * (1/2-r) ≥ r*T) :
    r*X ≤ F := by
  nlinarith [mul_le_mul_of_nonneg_left hX hr, mul_le_mul_of_nonneg_right hF (sub_nonneg.mpr hs)]

theorem hinge (m b c t : ℝ) (hm : b ≤ m) (hm' : m ≤ 1)
    (hb : 0 ≤ b) (ht : 0 ≤ t) (ht' : t ≤ 1) (hc : t ≤ b+2*c) :
    (m+t)^2*(1+c) ≤ (1+t)^2*(m+c) := by
  have aux : 0 ≤ (m+t)*(1-t) + (m+2*c-t)*(1+t) := by
    nlinarith [mul_nonneg (show 0 ≤ m+t by linarith) (show 0 ≤ 1-t by linarith),
               mul_nonneg (show 0 ≤ m+2*c-t by linarith) (show 0 ≤ 1+t by linarith)]
  have aux2 : 0 ≤ m+c+m*c+2*c*t-t^2 := by
    nlinarith [mul_nonneg (show 0 ≤ 1-m by linarith) (show 0 ≤ m+2*c-t by linarith)]
  nlinarith [mul_nonneg (show 0 ≤ 1-m by linarith) aux2]

theorem mix (a b : ℝ) (ha : 0 ≤ a) (hb : 0 < b) (hs : a+b=1) :
    (94/100:ℝ) < a^2*(94/100)+2*a*b*(941/1000)+b^2*(103/100) := by
  nlinarith [sq_pos_of_pos hb,mul_nonneg ha hb.le,congrArg (fun x : ℝ => x^2) hs]

end StarProbe
#print axioms StarProbe.lever
#print axioms StarProbe.hinge
#print axioms StarProbe.mix
