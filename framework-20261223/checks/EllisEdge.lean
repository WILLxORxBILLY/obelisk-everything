import Mathlib
/-! # What is there, where a tick has no length? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026.
`Shells.lean` has shells of equal triangles round a heavy body, v triangles at a place, all at rest. At the edge the shells do not widen and a tick has no length. Past it nothing can be at rest: the shells follow each other in ticks. f = how far the side walls lean, now against the ticks. l = the edge of a triangle, a = the length along the tube (outside it was the tick), h = the ticks in the middle of a cell. -/
open Real
namespace Edge
/-- the cosine of the angle between two side walls, past the edge -/
noncomputable def x (f : ℝ) : ℝ := cosh f ^ 2 / 2 + sinh f ^ 2
noncomputable def wedge (f : ℝ) : ℝ := arccos (x f)
noncomputable def gap (v f : ℝ) : ℝ := 2 * π - v * wedge f
/-- **1. The angle.** The outward directions of the side walls are (cosh f e, sinh f), and ticks count with the opposite sign. e · e' = - 1/2 for two walls. -/
theorem wall_angle (f : ℝ) : -(cosh f ^ 2 * (-1 / 2) - sinh f ^ 2) = x f := by unfold x; generalize cosh f = c; generalize sinh f = s; ring
/-- plain sums with letters -/
theorem root (c s : ℝ) (hc : 0 < c) : √(3 / 4 * c ^ 2 * (1 - 3 * s ^ 2)) = √3 / 2 * c * √(1 - 3 * s ^ 2) := by
  rw [show 3 / 4 * c ^ 2 * (1 - 3 * s ^ 2) = (√3 / 2 * c) ^ 2 * (1 - 3 * s ^ 2) by rw [mul_pow, div_pow, sq_sqrt (by norm_num : (0:ℝ) ≤ 3)]; ring, sqrt_mul (by positivity), sqrt_sq (by positivity)]
theorem tidy (c s r : ℝ) (hc : c ≠ 0) (hr : r ≠ 0) : -(1 / (√3 / 2 * c * r)) * (3 * s * c) = -(2 * √3 * s / r) := by
  have a : √3 ≠ 0 := by positivity
  have s3 : √3 * √3 = 3 := mul_self_sqrt (by norm_num)
  rw [show -(1 / (√3 / 2 * c * r)) * (3 * s * c) = -(3 / √3 * (2 * s / r)) by field_simp; ring_nf; rw [sq_sqrt (by norm_num : (0:ℝ) ≤ 3)]; ring, show (3 : ℝ) / √3 = √3 by rw [div_eq_iff a]; exact s3.symm]; ring
theorem cancel (v l g s c r t : ℝ) (hc : c ≠ 0) (hr : r ≠ 0) : 2 * t * s / c * (-(v * l * g * c) / r) + l * -(v * (-(2 * t * s / r) * g)) = 0 := by field_simp; ring
theorem x_sq (f : ℝ) : 1 - x f ^ 2 = 3 / 4 * cosh f ^ 2 * (1 - 3 * sinh f ^ 2) := by
  have h := cosh_sq f; unfold x; generalize cosh f = c at h ⊢; generalize sinh f = s at h ⊢; linear_combination (-c ^ 2 / 4 + s ^ 2 - 1) * h
/-- the lines of the places are ticks as long as 3 sinh² f < 1 -/
theorem wedge_slope (f : ℝ) (hr : 0 < 1 - 3 * sinh f ^ 2) : HasDerivAt wedge (-(2 * √3 * sinh f / √(1 - 3 * sinh f ^ 2))) f := by
  have hc : 0 < cosh f := cosh_pos f
  have pos : 0 < 1 - x f ^ 2 := by rw [x_sq]; positivity
  have hx : HasDerivAt x (3 * sinh f * cosh f) f := by
    have := (((hasDerivAt_cosh f).pow 2).div_const 2).add ((hasDerivAt_sinh f).pow 2)
    convert this using 1; generalize cosh f = c; generalize sinh f = s; norm_num; ring
  have h := (hasDerivAt_arccos (x := x f) (by intro h; rw [h] at pos; norm_num at pos) (by intro h; rw [h] at pos; norm_num at pos)).comp f hx
  convert h using 1
  rw [x_sq, root _ _ hc]; exact (tidy _ _ _ hc.ne' (sqrt_pos.2 hr).ne').symm
/-- **2. Length times gap goes on unchanged past the edge.** `leans`: l' = 2 √3 tanh f. `along`: a small change of the length along the tube costs nothing. -/
theorem length_gap (v : ℝ) (l f l' f' : ℝ → ℝ) (hr : ∀ h, 0 < 1 - 3 * sinh (f h) ^ 2) (dl : ∀ h, HasDerivAt l (l' h) h) (df : ∀ h, HasDerivAt f (f' h) h)
    (leans : ∀ h, l' h * cosh (f h) = 2 * √3 * sinh (f h)) (along : ∀ h, v * l h * f' h * cosh (f h) = -(√(1 - 3 * sinh (f h) ^ 2) * gap v (f h))) (h k : ℝ) :
    l h * gap v (f h) = l k * gap v (f k) := by
  have d : ∀ h, HasDerivAt (fun h => l h * gap v (f h)) 0 h := by
    intro h
    have g : HasDerivAt (fun h => gap v (f h)) (-(v * (-(2 * √3 * sinh (f h) / √(1 - 3 * sinh (f h) ^ 2)) * f' h))) h := (((wedge_slope (f h) (hr h)).comp h (df h)).const_mul v).const_sub (2 * π)
    convert (dl h).mul g using 1
    have c := (cosh_pos (f h)).ne'
    have r : √(1 - 3 * sinh (f h) ^ 2) ≠ 0 := (sqrt_pos.2 (hr h)).ne'
    have e : l' h = 2 * √3 * sinh (f h) / cosh (f h) := by rw [eq_div_iff c]; exact leans h
    have z : gap v (f h) = -(v * l h * f' h * cosh (f h)) / √(1 - 3 * sinh (f h) ^ 2) := by rw [eq_div_iff r]; linarith [along h]
    rw [e, z]; exact (cancel v (l h) (f' h) (sinh (f h)) (cosh (f h)) (√(1 - 3 * sinh (f h) ^ 2)) √3 c r).symm
  exact is_const_of_deriv_eq_zero (fun h => (d h).differentiableAt) (fun h => (d h).deriv) h k
/-- **3. No shell shrinks to nothing.** An angle between two walls is more than nothing. So the gap is less than a full turn, before the edge and past it. With length × gap = C, every shell has l > C / 2π. -/
theorem never_nothing (v w l C : ℝ) (hv : 0 < v) (hw : 0 < w) (hl : 0 < l) (law : l * (2 * π - v * w) = C) : C / (2 * π) < l := by
  rw [div_lt_iff₀ (by positivity)]; have : 0 < l * (v * w) := by positivity
  nlinarith
/-- and past the edge the angle is more than nothing as long as the lines of the places are ticks -/
theorem wedge_pos (f : ℝ) (hr : 0 < 1 - 3 * sinh f ^ 2) : 0 < wedge f := by
  unfold wedge; rw [arccos_pos]; unfold x; rw [cosh_sq]; linarith
/-- **4. The end.** Where the lines of the places go as fast as light, 3 sinh² f = 1, the angle is nothing and the gap is a full turn. -/
theorem full_turn (v f : ℝ) (h : 3 * sinh f ^ 2 = 1) : gap v f = 2 * π := by
  have : x f = 1 := by unfold x; rw [cosh_sq]; linarith
  unfold gap wedge; rw [this, arccos_one]; ring
/-- **5. How small.** The edge is at C / (2π - v π/3), the end at C / 2π. With V places on a shell v = 6 - 12 / V, and the end is 2 / V of the edge. -/
theorem how_small (C V : ℝ) (hC : 0 < C) (hV : 0 < V) : (C / (2 * π)) / (C / (2 * π - (6 - 12 / V) * (π / 3))) = 2 / V := by
  have : 2 * π - (6 - 12 / V) * (π / 3) = 4 * π / V := by field_simp; ring
  rw [this]; have := pi_pos; field_simp; ring
/-- **6. Who falls passes the edge.** The own time for each length of l is 1 / (k √(E² - n²)), with n the tick. That stays below 1 / (k √(E² - m²)) as long as n ≤ m < E: nothing happens where n is nothing. -/
theorem passes (k E m n : ℝ) (hk : 0 < k) (hn : 0 ≤ n) (hnm : n ≤ m) (hm : m < E) : 1 / (k * √(E ^ 2 - n ^ 2)) ≤ 1 / (k * √(E ^ 2 - m ^ 2)) := by
  have p : 0 < E ^ 2 - m ^ 2 := by nlinarith
  apply one_div_le_one_div_of_le (mul_pos hk (sqrt_pos.2 p))
  exact mul_le_mul_of_nonneg_left (sqrt_le_sqrt (by nlinarith)) hk.le
/-- **7. A clock far away never sees it.** In fine shells the tick is √(1 - C / l), and the far count grows as - C log (l - C). That has no bound near l = C. -/
theorem far_clock (C : ℝ) (hC : 0 < C) : Filter.Tendsto (fun l => -(C * log (l - C))) (nhdsWithin C (Set.Ioi C)) Filter.atTop := by
  have a : Filter.Tendsto (fun l => l - C) (nhdsWithin C (Set.Ioi C)) (nhdsWithin 0 (Set.Ioi 0)) := by
    apply tendsto_nhdsWithin_of_tendsto_nhds_of_eventually_within
    · have : Filter.Tendsto (fun l => l - C) (nhds C) (nhds (C - C)) := (continuous_id.sub continuous_const).tendsto C
      rw [sub_self] at this; exact this.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with l hl; exact sub_pos.2 (Set.mem_Ioi.1 hl)
  have b := (tendsto_log_nhdsWithin_zero_right.comp a).const_mul_atBot hC
  exact Filter.tendsto_neg_atBot_atTop.comp b
end Edge
#print axioms Edge.wedge_slope
#print axioms Edge.length_gap
#print axioms Edge.never_nothing
#print axioms Edge.wedge_pos
#print axioms Edge.full_turn
#print axioms Edge.how_small
#print axioms Edge.passes
#print axioms Edge.far_clock
