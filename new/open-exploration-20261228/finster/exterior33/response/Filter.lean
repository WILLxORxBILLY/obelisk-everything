import Mathlib
namespace Response33
theorem replace_weight (u c e : ℝ) (hu : 0 < u) (hc : c ≤ 0)
    (h : 0 ≤ 2*u*(c-e)+2*u^2*(1-c)) (h1 : u ≤ 1) : e ≤ u := by
  have h2 : 0 ≤ (u-e)+c*(1-u) := by
    apply nonneg_of_mul_nonneg_right _ (show 0 < 2*u by positivity)
    nlinarith
  linarith [mul_nonpos_of_nonpos_of_nonneg hc (sub_nonneg.mpr h1)]
theorem average (e c a : ℝ) (he : 0 ≤ e) (hc : c ≤ 0)
    (ha : 0 ≤ a) (h : (c-e)^2 * a ≤ 1-e) : e^2*a ≤ 1-e := by
  have : e^2 ≤ (c-e)^2 := by nlinarith [mul_nonpos_of_nonpos_of_nonneg hc he]
  exact (mul_le_mul_of_nonneg_right this ha).trans h
theorem reweight (e a t : ℝ) (h : t=e*a-1) (g : e+e*t ≤ 1) :
    e^2*a ≤ 1 := by rw [h] at g; nlinarith
theorem rank_floor (e : ℝ) (he : e < 1/208000)
    (sup : ℝ) (hs : sup < 1/208000) (h : 1/104000 ≤ e + sup) : False := by linarith
theorem diagonal (v t : ℝ) (hv : 4*t^4 ≤ v) :
    0.14 ≤ 0.86*v+0.14-0.94*t^4 := by nlinarith [show 0 ≤ t^4 by positivity]
end Response33
#print axioms Response33.replace_weight
#print axioms Response33.average
#print axioms Response33.reweight
#print axioms Response33.rank_floor
#print axioms Response33.diagonal
