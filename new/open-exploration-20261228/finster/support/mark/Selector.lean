import Mathlib

/- Scalar proof controls for Report 18. The interval placement argument
   and spectral reduction are written proofs. -/
namespace Selector18

theorem price_inverse (e c : ℝ) :
    -(5 + 3*(5-e-5*c) - 5*(4+e-3*c))/8 = e := by ring

theorem positive_contraction (x y : ℝ) :
    2*(x/2-2*y+1) < x-y+1 ↔ 1 < 3*y := by constructor <;> intro h <;> linarith

theorem negative_contraction (x y : ℝ) (hx : 0 < x) :
    2*(y/2-2*x-1) < y-x-1 := by linarith

theorem separate_modes (D : ℝ) (h : 8 ≤ D) :
    (D+1)^2 < 2*(D-1)^2 := by nlinarith [sq_nonneg (D-8)]

theorem interval_root (f : ℝ → ℝ) (hf : Continuous f)
    (u v a b : ℝ) (h : u ≤ v) (ha : 0 < a) (hb : 0 < b)
    (he : a*f u + b*f v = 0) :
    ∃ w ∈ Set.Icc u v, f w = 0 := by
  by_cases hu : f u ≤ 0
  · have hv : 0 ≤ f v := by
      by_contra! hn
      linarith [mul_nonpos_of_nonneg_of_nonpos ha.le hu, mul_neg_of_pos_of_neg hb hn]
    exact intermediate_value_Icc h hf.continuousOn ⟨hu, hv⟩
  · push Not at hu
    have hv : f v ≤ 0 := by
      by_contra! hn
      linarith [mul_pos ha hu, mul_pos hb hn]
    exact intermediate_value_Icc' h hf.continuousOn ⟨hv, hu.le⟩

noncomputable def exits (t x : ℝ) := (1-t)^2 * ((t-x)^2+x^2)/2

theorem exit_change (t x y : ℝ) :
    exits t x - exits t y = (1-t)^2 * (y-x) * (t-x-y) := by
  unfold exits
  ring

theorem exit_stability (t x y : ℝ) (hxy : x ≤ y) (hy : 5*y ≤ t) :
    (1-t)^2*(y-x)*(3*t/5) ≤ exits t x - exits t y := by
  rw [exit_change]
  exact mul_le_mul_of_nonneg_left (by linarith)
    (mul_nonneg (sq_nonneg _) (sub_nonneg.mpr hxy))

theorem exit_covariance (t x : ℝ) :
    exits t x - (t*(1-t)/2)^2 = ((1-t)*(t-2*x)/2)^2 := by
  unfold exits
  ring

theorem lag_two (t x s : ℝ) :
    let f := (t-x)^2+x^2
    (1-(t-x)*(1-t))^2 + (1-x*(1-t))^2 + t^2*(s-f) =
      2*(1-t*(1-t)) + (1-2*t)*f + t^2*s := by
  dsimp
  ring

#print axioms interval_root
#print axioms exit_stability
#print axioms lag_two
end Selector18

namespace Selector18
-- Ratio odds advance under [[a,b],[b,d]]. Strict monotonicity
-- propagates the first strict drop for an arbitrary number of repeats.
theorem odds_monotonicity (a b d x y : ℝ) (h : b^2 < a*d)
    (hx : 0 < b*x+d) (hy : 0 < b*y+d) (hxy : x < y) :
    (a*x+b)/(b*x+d) < (a*y+b)/(b*y+d) := by
  rw [div_lt_div_iff₀ hx hy]
  linarith [mul_pos (sub_pos.mpr h) (sub_pos.mpr hxy)]

theorem odds_entry (x y : ℝ) (h : y < x) (hy : 0 < y) :
    (1-x+x^2)*x + x*y*y < x*(1-y+x^2+y^2) := by
  have hx := lt_trans hy h
  linarith [mul_pos hx (sub_pos.mpr h)]

#print axioms odds_monotonicity
#print axioms odds_entry
end Selector18
