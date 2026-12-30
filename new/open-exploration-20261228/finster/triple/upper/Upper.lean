import Mathlib
namespace HighSide

theorem low_cut (x y : ℝ) (hx : x ≤ 1/5) (hy : y ≤ 1/5) :
  (1-x)*(1-y) ≥ (4/5)^2 := by
  nlinarith [mul_le_mul_of_nonneg_right (show 4/5 ≤ 1-x by linarith)
    (show 0 ≤ 1-y by linarith)]

theorem cap (P H Z x d : ℝ) :
 ((P*(x+d)+H*((x+d)^2-1/5)+Z*((x+d)^3-3*(x+d)/7))+
  (P*(x-d)+H*((x-d)^2-1/5)+Z*((x-d)^3-3*(x-d)/7)))/2 =
 P*x+H*(x^2-1/5)+Z*(x^3-3*x/7)+(H+3*x*Z)*d^2 := by ring

theorem change (d s : ℝ) (hs : 0 ≤ s) (hd : 0 ≤ d) :
 d^2/3 ≤ (max (d-40*s) 0)^2+800*s^2 := by
  rcases le_total 0 (d-40*s) with h|h
  · rw [max_eq_left h]
    nlinarith [sq_nonneg (d-60*s)]
  · rw [max_eq_right h]
    nlinarith [mul_nonpos_of_nonpos_of_nonneg h (show 0 ≤ d+40*s by linarith)]

theorem gap (r s b : ℝ) (hs : 0 ≤ s) (hb : 0 ≤ b) (hr : 40*s ≤ r)
    (h : r^2-27*r*s-28*s^2 ≤ b^2) :
    r-19*s ≤ b := by
  by_contra! hh
  nlinarith [mul_le_mul_of_nonneg_right hr hs,
    mul_pos (sub_pos.mpr hh) (show 0 < r-19*s+b by linarith)]

theorem bigGap (r s t : ℝ) (hs : 0 ≤ s) (hr : 0 ≤ r) (ht : 0 ≤ t)
    (he : t = 0 ∨ t + 40*s ≤ r) :
    t^2 ≤ r^2-14*r*s+49*s^2 := by
  rcases he with h|h
  · rw [h]; nlinarith [sq_nonneg (r-7*s)]
  · nlinarith [mul_nonneg (show 0 ≤ r-7*s-t by linarith)
      (show 0 ≤ r-7*s+t by linarith)]

theorem multiplier (a : ℝ) (ha : 0 < a) :
    a^2 * (2*(1-2/a-1/5)/2500) = 2*a*(a-5/2)/3125 := by
  field_simp
  ring

theorem cutoff :
    let x := (130969/206045 : ℝ)
    0 < 0.23*x - 0.146 - (x-0.2)/2500 := by norm_num

theorem losses :
    (66:ℝ) + 4 * 800 ≤ 3266 := by norm_num

#print axioms low_cut
#print axioms cap
#print axioms change
#print axioms gap
#print axioms bigGap
#print axioms multiplier
#print axioms cutoff
#print axioms losses
end HighSide
