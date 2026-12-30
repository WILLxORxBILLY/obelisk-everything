import Mathlib

/- Report 24. Scalar support determinant and radial comparison.
   The probability and interpolation arguments are written separately. -/
namespace Marks24

theorem determinant (x y β c : ℝ) :
    (2 + 2*x + β*x^2 - c) * (2 + 2*y + β*y^2 - c) -
      (2 + x + y + β*x*y - c)^2 = (β*(2-c) - 1)*(x-y)^2 := by ring

theorem chord (A β : ℝ) :
    1 + A^2/5 - (1-β)*(A-1)^2 -
    ((2-A)*(6/5) + (A-1)*(4/5+β)) = (4/5-β)*(2-A)*(A-1) := by ring

noncomputable def deficit (x y : ℝ) := (x+y)/2 - min 1 (x*y)
noncomputable def excess (x : ℝ) := max 0 ((x-3/2)/x)

theorem min_avg (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ deficit x y := by
  unfold deficit
  rcases le_total 2 (x+y) with h|h
  · linarith [min_le_left (1:ℝ) (x*y)]
  · nlinarith [min_le_right (1:ℝ) (x*y), sq_nonneg (x-y),
      mul_nonneg (add_nonneg hx hy) (sub_nonneg.mpr h)]

theorem star_pair (x y β t : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) (hb : 0 ≤ β)
    (ht : 0 ≤ t) (h : 12*t ≤ 2-5*β) :
    deficit x y / 2 ≤
    5*β/4*x*y + (1/2+3*t)*(x+y)/2 - min 1 (x*y) + (1/2-5*β/4-3*t) := by
  have H := min_avg x y hx hy
  unfold deficit at *
  nlinarith [mul_nonneg hb (sub_nonneg.mpr (min_le_right (1:ℝ) (x*y))),
    mul_nonneg ht H,
    mul_nonneg (sub_nonneg.mpr h) (sub_nonneg.mpr (min_le_left (1:ℝ) (x*y)))]

theorem star_reserve (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y) :
    excess x ≤ deficit x y := by
  unfold excess
  refine max_le (min_avg x y hx hy) ?_
  by_cases hz : x = 0
  · subst x
    simpa using min_avg 0 y hx hy
  have hp : 0 < x := lt_of_le_of_ne hx (Ne.symm hz)
  rw [sub_div, div_self hp.ne']
  by_cases h : x ≤ 3/2
  · have h1 : 1 ≤ 3/2/x := by rw [le_div_iff₀ hp]; linarith
    linarith [min_avg x y hx hy]
  unfold deficit
  rw [sub_le_comm, le_div_iff₀ hp]
  have h1 := min_le_left (1:ℝ) (x*y)
  have h2 := min_le_right (1:ℝ) (x*y)
  nlinarith [mul_nonneg (show 0 ≤ 2*x-1 by linarith) (sub_nonneg.mpr h1),
    sq_nonneg (x-2)]

theorem cross_price (x y : ℝ) (_hx : 0 ≤ x) (hy : 0 ≤ y) :
    min 1 (x*y) ≤ (3/2)*y + excess x := by
  by_cases h : x ≤ 3/2
  · unfold excess
    nlinarith [min_le_right (1:ℝ) (x*y), le_max_left (0:ℝ) ((x-3/2)/x)]
  have hp : 0 < x := by linarith
  have h1 := min_le_left (1:ℝ) (x*y)
  have h2 := min_le_right (1:ℝ) (x*y)
  have h3 : 1-3/2/x ≤ excess x := by
    unfold excess
    rw [sub_div, div_self hp.ne']
    exact le_max_right _ _
  have h4 : 1-excess x ≤ 3/2/x := by linarith
  rw [le_div_iff₀ hp] at h4
  apply le_of_mul_le_mul_right _ hp
  nlinarith [mul_nonneg (show 0 ≤ 2*x-3 by linarith) (sub_nonneg.mpr h1)]

theorem two_phases (β t : ℝ) :
    25*β + 10*(1+6*t) - 20 = 5*(12*t - (2-5*β)) := by ring

theorem lag_inversion (t x f : ℝ) (hx : 2*x ≤ t)
    (hf : f = (t-x)^2 + x^2) :
    (t - Real.sqrt (2*f - t^2))/2 = x := by
  rw [show 2*f - t^2 = (t-2*x)^2 by rw [hf]; ring,
      Real.sqrt_sq (by linarith : 0 ≤ t-2*x)]
  ring

#print axioms determinant
#print axioms chord
#print axioms min_avg
#print axioms star_pair
#print axioms star_reserve
#print axioms cross_price
#print axioms two_phases
#print axioms lag_inversion
end Marks24
