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
/-- a thing whose slope is nothing on a stretch does not change there -/
theorem flat (F : ℝ → ℝ) (A B : ℝ) (d : ∀ h ∈ Set.Ioo A B, HasDerivAt F 0 h) : ∀ h ∈ Set.Ioo A B, ∀ k ∈ Set.Ioo A B, F h = F k := by
  have key : ∀ h ∈ Set.Ioo A B, ∀ k ∈ Set.Ioo A B, h ≤ k → F k = F h := fun h hh k hk le =>
    constant_of_has_deriv_right_zero (fun x hx => (d x ⟨hh.1.trans_le hx.1, hx.2.trans_lt hk.2⟩).continuousAt.continuousWithinAt) (fun x hx => (d x ⟨hh.1.trans_le hx.1, hx.2.trans hk.2⟩).hasDerivWithinAt) k ⟨le, le_rfl⟩
  intro h hh k hk
  rcases le_total h k with le | le
  · exact (key h hh k hk le).symm
  · exact key k hk h hh le
/-- **2. Length times gap goes on unchanged past the edge.** `leans`: l' = 2 √3 tanh f. `along`: a small change of the length along the tube costs nothing. -/
theorem length_gap (v A B : ℝ) (l f l' f' : ℝ → ℝ) (hr : ∀ h ∈ Set.Ioo A B, 0 < 1 - 3 * sinh (f h) ^ 2) (dl : ∀ h ∈ Set.Ioo A B, HasDerivAt l (l' h) h) (df : ∀ h ∈ Set.Ioo A B, HasDerivAt f (f' h) h)
    (leans : ∀ h ∈ Set.Ioo A B, l' h * cosh (f h) = 2 * √3 * sinh (f h)) (along : ∀ h ∈ Set.Ioo A B, v * l h * f' h * cosh (f h) = -(√(1 - 3 * sinh (f h) ^ 2) * gap v (f h))) {h k : ℝ} (hh : h ∈ Set.Ioo A B) (kk : k ∈ Set.Ioo A B) :
    l h * gap v (f h) = l k * gap v (f k) := by
  have d : ∀ h ∈ Set.Ioo A B, HasDerivAt (fun h => l h * gap v (f h)) 0 h := by
    intro h hh
    have g : HasDerivAt (fun h => gap v (f h)) (-(v * (-(2 * √3 * sinh (f h) / √(1 - 3 * sinh (f h) ^ 2)) * f' h))) h := (((wedge_slope (f h) (hr h hh)).comp h (df h hh)).const_mul v).const_sub (2 * π)
    convert (dl h hh).mul g using 1
    have c := (cosh_pos (f h)).ne'
    have r : √(1 - 3 * sinh (f h) ^ 2) ≠ 0 := (sqrt_pos.2 (hr h hh)).ne'
    have e : l' h = 2 * √3 * sinh (f h) / cosh (f h) := by rw [eq_div_iff c]; exact leans h hh
    have z : gap v (f h) = -(v * l h * f' h * cosh (f h)) / √(1 - 3 * sinh (f h) ^ 2) := by rw [eq_div_iff r]; linarith [along h hh]
    rw [e, z]; exact (cancel v (l h) (f' h) (sinh (f h)) (cosh (f h)) (√(1 - 3 * sinh (f h) ^ 2)) √3 c r).symm
  exact flat _ A B d h hh k kk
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
/-! ## After a review: the second law, and the end on a net of any steps -/
/-- **8. The length along the tube is the speed.** `lines`: a small change of the line of a place costs nothing: v l a' sinh f √(1 - 3 sinh² f) = - a gap. Then a √(1 - 3 sinh² f) / sinh f never changes. 2 sinh f / √(1 - 3 sinh² f) is how fast the shells shrink for each tick of a place. -/
theorem a_is_speed (v A B : ℝ) (hv : v ≠ 0) (l f a f' a' : ℝ → ℝ) (hl : ∀ h ∈ Set.Ioo A B, l h ≠ 0) (hr : ∀ h ∈ Set.Ioo A B, 0 < 1 - 3 * sinh (f h) ^ 2) (hs : ∀ h ∈ Set.Ioo A B, sinh (f h) ≠ 0)
    (df : ∀ h ∈ Set.Ioo A B, HasDerivAt f (f' h) h) (da : ∀ h ∈ Set.Ioo A B, HasDerivAt a (a' h) h)
    (along : ∀ h ∈ Set.Ioo A B, v * l h * f' h * cosh (f h) = -(√(1 - 3 * sinh (f h) ^ 2) * gap v (f h))) (lines : ∀ h ∈ Set.Ioo A B, v * l h * a' h * sinh (f h) * √(1 - 3 * sinh (f h) ^ 2) = -(a h * gap v (f h)))
    {h k : ℝ} (hh : h ∈ Set.Ioo A B) (kk : k ∈ Set.Ioo A B) : a h * √(1 - 3 * sinh (f h) ^ 2) / sinh (f h) = a k * √(1 - 3 * sinh (f k) ^ 2) / sinh (f k) := by
  have d : ∀ h ∈ Set.Ioo A B, HasDerivAt (fun h => a h * √(1 - 3 * sinh (f h) ^ 2) / sinh (f h)) 0 h := by
    intro h hh
    have s1 := (hasDerivAt_sinh (f h)).comp h (df h hh)
    have s2 : HasDerivAt (fun h => 1 - 3 * sinh (f h) ^ 2) (-(6 * sinh (f h) * cosh (f h) * f' h)) h := by
      convert ((s1.pow 2).const_mul 3).const_sub 1 using 1; simp only [Function.comp]; norm_num; ring
    have q := ((da h hh).mul (s2.sqrt (hr h hh).ne')).div s1 (hs h hh)
    convert q using 1
    have t := along h hh; have e := lines h hh; have s0 := hs h hh; have l0 := hl h hh
    have rr : √(1 - 3 * sinh (f h) ^ 2) * √(1 - 3 * sinh (f h) ^ 2) = 1 - 3 * sinh (f h) ^ 2 := mul_self_sqrt (hr h hh).le
    have r : √(1 - 3 * sinh (f h) ^ 2) ≠ 0 := (sqrt_pos.2 (hr h hh)).ne'
    simp only [Function.comp]
    generalize √(1 - 3 * sinh (f h) ^ 2) = R at *
    generalize sinh (f h) = s at *
    generalize cosh (f h) = c at *
    generalize gap v (f h) = G at *
    have key : a' h * s * R ^ 2 = a h * f' h * c := by
      have z : v * l h * (a' h * s * R ^ 2) = v * l h * (a h * f' h * c) := by linear_combination R * e - a h * t
      exact mul_left_cancel₀ (mul_ne_zero hv l0) z
    symm; rw [div_eq_zero_iff]; left
    rw [show -(6 * s * c * f' h) / (2 * R) = -(3 * s * c * f' h) / R by rw [div_eq_div_iff (by positivity) r]; ring]
    refine (mul_eq_zero.1 (?_ : _ * R = 0)).resolve_right r
    have t1 : -(3 * s * c * f' h) / R * R = -(3 * s * c * f' h) := div_mul_cancel₀ _ r
    linear_combination key + a h * s * t1 - a h * c * f' h * rr
  exact flat _ A B d h hh k kk
/-- **9. Past the edge the gap is at least that of the edge.** -/
theorem gap_least (v f : ℝ) (hv : 0 ≤ v) : 2 * π - v * (π / 3) ≤ gap v f := by
  have : wedge f ≤ π / 3 := by
    unfold wedge x; rw [← arccos_cos (show 0 ≤ π / 3 by positivity) (by linarith [pi_pos]), cos_pi_div_three]
    have h : (1 : ℝ) / 2 ≤ cosh f ^ 2 / 2 + sinh f ^ 2 := by rw [cosh_sq]; nlinarith [sq_nonneg (sinh f)]
    unfold arccos; linarith [monotone_arcsin h]
  unfold gap; nlinarith
/-- **10. A net of any steps has an end.** Take blocks 0 to n, and the n shells between them. At each shell i the demand for a is: half of (ticks × gap) before and after = v × l × (how much more the walls lean after). While the lines of the places are ticks, the lean g stays below F. So the ticks of all blocks together stay below v L F / (least gap), and that bound does not know n. No step needs to be small. -/
theorem ends (v L F m : ℝ) (hv : 0 < v) (hm : 0 < m) (LL : 0 < L) (d G g l : ℕ → ℝ) (n : ℕ) (hd : ∀ i ≤ n, 0 < d i) (hG : ∀ i ≤ n, m ≤ G i) (l0 : ∀ i < n, 0 < l i) (hL : ∀ i < n, l i ≤ L) (g0 : 0 ≤ g 0) (hF : g n ≤ F)
    (demand : ∀ i < n, (d i * G i + d (i + 1) * G (i + 1)) / 2 = v * l i * (g (i + 1) - g i)) : ∑ i ∈ Finset.range n, (d i + d (i + 1)) / 2 ≤ v * L * F / m := by
  have one : ∀ i < n, m * ((d i + d (i + 1)) / 2) ≤ v * L * (g (i + 1) - g i) := by
    intro i hi
    have d0 := hd i hi.le; have d1 := hd (i + 1) hi
    have a := mul_le_mul_of_nonneg_left (hG i hi.le) d0.le
    have b := mul_le_mul_of_nonneg_left (hG (i + 1) hi) d1.le
    have p : 0 < v * l i * (g (i + 1) - g i) := by rw [← demand i hi]; nlinarith [mul_pos d0 hm, mul_pos d1 hm]
    have q : 0 < g (i + 1) - g i := (pos_iff_pos_of_mul_pos p).1 (mul_pos hv (l0 i hi))
    have r : v * l i * (g (i + 1) - g i) ≤ v * L * (g (i + 1) - g i) := by have := hL i hi; gcongr
    linarith [demand i hi]
  have all : m * ∑ i ∈ Finset.range n, (d i + d (i + 1)) / 2 ≤ v * L * (g n - g 0) := by
    rw [Finset.mul_sum, ← Finset.sum_range_sub, Finset.mul_sum]; exact Finset.sum_le_sum fun i hi => one i (Finset.mem_range.1 hi)
  rw [le_div_iff₀ hm]; have : v * L * (g n - g 0) ≤ v * L * F := by gcongr; linarith
  linarith
/-- **11. Where there is no next shell.** If the block before has used up what is left of the lean, no next block meets the demand, whatever its size and its ticks. -/
theorem no_next (v l F d G g d2 G2 g2 : ℝ) (hvl : 0 < v * l) (used : v * l * (F - g) ≤ d * G / 2) (h : 0 < d2 * G2) (hF : g2 ≤ F) : (d * G + d2 * G2) / 2 ≠ v * l * (g2 - g) := by
  intro e; nlinarith [mul_le_mul_of_nonneg_left hF hvl.le]
/-- **12. Who falls gets through.** From a shell M, where the tick is m < E, down to the edge e: the own ticks are at most (M - e) / (k √(E² - m²)). -/
theorem falls_through (k E m e M : ℝ) (n : ℝ → ℝ) (hk : 0 < k) (hm : m < E) (hM : e ≤ M) (hn : ∀ l ∈ Set.uIoc e M, 0 ≤ n l ∧ n l ≤ m) : |∫ l in e..M, 1 / (k * √(E ^ 2 - n l ^ 2))| ≤ 1 / (k * √(E ^ 2 - m ^ 2)) * (M - e) := by
  have := intervalIntegral.norm_integral_le_of_norm_le_const (f := fun l => 1 / (k * √(E ^ 2 - n l ^ 2))) (C := 1 / (k * √(E ^ 2 - m ^ 2))) (a := e) (b := M) (fun l hl => by
    rw [norm_eq_abs, abs_of_nonneg (by positivity)]; exact passes k E m (n l) hk (hn l hl).1 (hn l hl).2 hm)
  rwa [norm_eq_abs, abs_of_nonneg (sub_nonneg.2 hM)] at this
end Edge
#print axioms Edge.wedge_slope
#print axioms Edge.length_gap
#print axioms Edge.never_nothing
#print axioms Edge.wedge_pos
#print axioms Edge.full_turn
#print axioms Edge.how_small
#print axioms Edge.passes
#print axioms Edge.far_clock
#print axioms Edge.a_is_speed
#print axioms Edge.gap_least
#print axioms Edge.ends
#print axioms Edge.no_next
#print axioms Edge.falls_through
