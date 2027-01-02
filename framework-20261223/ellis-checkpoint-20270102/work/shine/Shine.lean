import Mathlib
/-! # Does the edge shine, and what would that cost? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026. -/
open Real
namespace Shine
/-! ## By the five lines: no -/
/-- **1. What is still stays still.** News is made as: new = what the neighbours give, less the old (`NEWS.md`), and nothing gives nothing. The way may change from tick to tick. If the empty cells are still for two ticks, they stay so for good, also round a hole. -/
theorem still_stays_still {X : Type*} (L : ℕ → (X → ℝ) → (X → ℝ)) (L0 : ∀ t, L t 0 = 0) (f : ℕ → X → ℝ) (rule : ∀ t, f (t + 2) = L t (f (t + 1)) - f t) (a : f 0 = 0) (b : f 1 = 0) : ∀ t, f t = 0 ∧ f (t + 1) = 0 := by
  intro t; induction t with
  | zero => exact ⟨a, b⟩
  | succ t ih => exact ⟨ih.2, by rw [rule, ih.1, ih.2, L0, sub_zero]⟩
/-! ## If empty cells are not still -/
/-- **2. One number.** Who moves sees each pace w of a swing as k w. If no one can tell that he is at rest, the share of a swing, counted in acts, is the same for all paces. So it is one number. -/
theorem same_share (s : ℝ → ℝ) (no_rest : ∀ k > 0, ∀ w > 0, s (k * w) = s w) : ∃ h, ∀ w > 0, s w = h :=
  ⟨s 1, fun w hw => by simpa using no_rest w hw 1 one_pos⟩
/-- **3. The edge stretches.** News that goes outward close to the edge gets away at a speed k times its distance r. Then the distance grows by e^(k t). -/
theorem edge_stretch (k A B : ℝ) (r : ℝ → ℝ) (law : ∀ t ∈ Set.Ioo A B, HasDerivAt r (k * r t) t) {s t : ℝ} (hs : s ∈ Set.Ioo A B) (ht : t ∈ Set.Ioo A B) (st : s ≤ t) : r t = r s * exp (k * (t - s)) := by
  have d : ∀ x ∈ Set.Ioo A B, HasDerivAt (fun x => r x * exp (-(k * x))) 0 x := by
    intro x hx
    have := (law x hx).mul (((hasDerivAt_id x).const_mul k).neg.exp)
    convert this using 1; simp; ring
  have c := constant_of_has_deriv_right_zero (f := fun x => r x * exp (-(k * x))) (fun x hx => (d x ⟨hs.1.trans_le hx.1, hx.2.trans_lt ht.2⟩).continuousAt.continuousWithinAt) (fun x hx => (d x ⟨hs.1.trans_le hx.1, hx.2.trans ht.2⟩).hasDerivWithinAt) t ⟨st, le_rfl⟩
  simp only at c
  have e : r t = r t * exp (-(k * t)) * exp (k * t) := by rw [mul_assoc, ← exp_add]; simp
  rw [e, c, mul_assoc, ← exp_add]; congr 2; ring
/-- what a warm body has: the rates of its waves at two ticks that are u apart hang together like this; W = warmth over h -/
noncomputable def warm (W u : ℝ) : ℝ := (π * W) ^ 2 / sinh (π * W * u) ^ 2
/-- **4. Stretched stillness is warm.** Empty cells: the rates at U and U' hang together as 1 / (U - U')². Read through the stretch U = - e^(- k u) that is just a warm body, with W = k / 2π. No number is put in. -/
theorem stretched_is_warm (k u w : ℝ) (hk : k ≠ 0) (h : u ≠ w) : (k * exp (-(k * u))) * (k * exp (-(k * w))) / (-exp (-(k * u)) - -exp (-(k * w))) ^ 2 = warm (k / (2 * π)) (u - w) := by
  have pp := pi_ne_zero
  have e : π * (k / (2 * π)) = k / 2 := by field_simp; ring
  unfold warm; rw [e, sinh_eq]
  have a : exp (-(k * u)) = exp (-(k * u / 2)) ^ 2 := by rw [← exp_nat_mul]; congr 1; push_cast; ring
  have b : exp (-(k * w)) = exp (-(k * w / 2)) ^ 2 := by rw [← exp_nat_mul]; congr 1; push_cast; ring
  have c : exp (k / 2 * (u - w)) = exp (-(k * w / 2)) / exp (-(k * u / 2)) := by rw [← exp_sub]; congr 1; ring
  have d : exp (-(k / 2 * (u - w))) = exp (-(k * u / 2)) / exp (-(k * w / 2)) := by rw [← exp_sub]; congr 1; ring
  have ne : exp (-(k * u / 2)) ≠ exp (-(k * w / 2)) := by
    intro q; have := exp_injective q; apply h; have : k * u = k * w := by linarith
    exact mul_left_cancel₀ hk this
  rw [a, b, c, d]
  have p1 := exp_pos (-(k * u / 2)); have p2 := exp_pos (-(k * w / 2))
  generalize exp (-(k * u / 2)) = x at *; generalize exp (-(k * w / 2)) = y at *
  have q1 : y ^ 2 - x ^ 2 ≠ 0 := by
    intro q; apply ne; nlinarith [mul_pos p1 p2, sq_nonneg (x - y), (mul_eq_zero.1 (show (y - x) * (y + x) = 0 by linarith)).resolve_right (by positivity)]
  rw [show (-x ^ 2 - -y ^ 2) = y ^ 2 - x ^ 2 by ring, show (y / x - x / y) / 2 = (y ^ 2 - x ^ 2) / (2 * x * y) by field_simp; ring]
  field_simp; ring
/-- **5. Planck's count.** If the right part less the wrong part of a wave is 1, and the wrong is e^(- x) of the right, then the wrong part is 1 / (e^x - 1). -/
theorem planck (a b x : ℝ) (one : a - b = 1) (part : b = a * exp (-x)) (hx : 0 < x) : b = 1 / (exp x - 1) := by
  have p : 0 < exp x - 1 := by have := add_one_lt_exp hx.ne'; linarith
  rw [eq_div_iff p.ne']; have e : exp (-x) * exp x = 1 := by rw [← exp_add]; simp
  have : b * exp x = a := by rw [part, mul_assoc, e, mul_one]
  linarith
/-! ## What the edge counts, on shells of any number of places -/
/-- **6. The pull at the edge.** The tick is 2 sin p / √(1 + 3 sin² p) / w (`tick_is_slope`), and at the edge p = 0 with p' = g / (v l) (`ticks` in `Shells.lean`). So the tick grows there by k = 2 g / (v l w) for each length outward. -/
theorem pull_at_edge (v l g w e : ℝ) (p : ℝ → ℝ) (p0 : p e = 0) (dp : HasDerivAt p (g / (v * l)) e) : HasDerivAt (fun h => 2 * sin (p h) / √(1 + 3 * sin (p h) ^ 2) / w) (2 * g / (v * l * w)) e := by
  have s := dp.sin
  have q : HasDerivAt (fun h => 1 + 3 * sin (p h) ^ 2) 0 e := by
    convert ((s.pow 2).const_mul 3).const_add 1 using 1; rw [p0]; simp
  have r := q.sqrt (by rw [p0]; simp)
  have t := ((s.const_mul 2).div r (by rw [p0]; simp)).div_const w
  convert t using 1; rw [p0]; simp; field_simp
/-- the weight, the area and the pull of an edge with V places, triangles of edge l, gap g, and w = widening of flat shells -/
noncomputable def weight (V g w l : ℝ) : ℝ := V * (g * l) / (√3 * w)
noncomputable def area (V v l : ℝ) : ℝ := V * v / 3 * (√3 / 4 * l ^ 2)
noncomputable def pull (v g w l : ℝ) : ℝ := 2 * g / (v * l * w)
/-- **7. The first law holds on every shell net, coarse or fine:** change of weight = pull × change of area. No limit is taken. -/
theorem first_law (V v g w l : ℝ) (hv : v ≠ 0) (hw : w ≠ 0) (hl : l ≠ 0) : ∃ a, HasDerivAt (area V v) a l ∧ HasDerivAt (weight V g w) (pull v g w l * a) l := by
  refine ⟨V * v / 3 * (√3 / 4 * (2 * l)), ?_, ?_⟩
  · have := (((hasDerivAt_pow 2 l).const_mul (√3 / 4)).const_mul (V * v / 3)); convert this using 1; norm_num
  · have := (((hasDerivAt_id l).const_mul g).const_mul V).div_const (√3 * w)
    convert this using 1; unfold pull
    have s : √3 * √3 = 3 := mul_self_sqrt (by norm_num)
    have s0 : √3 ≠ 0 := by positivity
    rw [eq_div_iff (mul_ne_zero s0 hw)]; field_simp; linear_combination (4 * V * g * w * v * l) * s
/-- **8. So the edge counts area × a full turn.** With the warmth h k / 2π, the count S with (warmth × change of S = change of weight) is S = 2π × area / h, on every shell net. -/
theorem count (V v g w l h : ℝ) (hv : v ≠ 0) (hw : w ≠ 0) (hl : l ≠ 0) (hh : h ≠ 0) : ∃ s, HasDerivAt (fun l => 2 * π * area V v l / h) s l ∧ HasDerivAt (weight V g w) (h * pull v g w l / (2 * π) * s) l := by
  obtain ⟨a, ha, hM⟩ := first_law V v g w l hv hw hl
  refine ⟨2 * π * a / h, (ha.const_mul (2 * π)).div_const h, ?_⟩
  convert hM using 1; have := pi_ne_zero; field_simp; ring
/-! ## The cost -/
/-- **9. A hole that shines takes in less than nothing.** The edge is at C / g. It gets smaller just when what comes in is less than nothing. That is against line 3 of the price. -/
theorem less_than_nothing (C D g : ℝ) (hg : 0 < g) : (C + D) / g < C / g ↔ D < 0 := by rw [div_lt_div_iff_of_pos_right hg]; constructor <;> intro h <;> linarith
/-- **10. Places at rest run out.** What is at r at the tick t was at r e^(- k t) at the start. After log (r / b) / k ticks that is less than one link b, and there is no place. -/
theorem used_up (k r b t : ℝ) (hk : 0 < k) (hr : 0 < r) (hb : 0 < b) (h : log (r / b) / k < t) : r * exp (-(k * t)) < b := by
  rw [div_lt_iff₀ hk] at h
  have : r / b < exp (k * t) := (log_lt_iff_lt_exp (by positivity)).1 (by linarith)
  rw [exp_neg, ← div_eq_mul_inv, div_lt_iff₀ (exp_pos _)]; rw [div_lt_iff₀ hb] at this; linarith
/-! ## After a review: the weight -/
/-- the angle between two side walls that lean by p, and the gap, as in `Shells.lean` -/
noncomputable def wedge (p : ℝ) : ℝ := arccos (cos p ^ 2 / 2 - sin p ^ 2)
/-- how the angle changes with the leaning: √3 × the widening w = 2 sin p / √(1 + 3 sin² p) -/
theorem wedge_slope (p : ℝ) (hc : 0 < cos p) : HasDerivAt wedge (√3 * (2 * sin p / √(1 + 3 * sin p ^ 2))) p := by
  have sc := sin_sq_add_cos_sq p
  have sq : 1 - (cos p ^ 2 / 2 - sin p ^ 2) ^ 2 = 3 / 4 * cos p ^ 2 * (1 + 3 * sin p ^ 2) := by rw [show cos p ^ 2 = 1 - sin p ^ 2 by linarith]; ring
  have pos : 0 < 1 - (cos p ^ 2 / 2 - sin p ^ 2) ^ 2 := by rw [sq]; positivity
  have hx : HasDerivAt (fun p => cos p ^ 2 / 2 - sin p ^ 2) (-(3 * sin p * cos p)) p := by
    have := (((hasDerivAt_cos p).pow 2).div_const 2).sub ((hasDerivAt_sin p).pow 2)
    convert this using 1; norm_num; ring
  have h := (hasDerivAt_arccos (x := cos p ^ 2 / 2 - sin p ^ 2) (by intro h; rw [h] at pos; norm_num at pos) (by intro h; rw [h] at pos; norm_num at pos)).comp p hx
  convert h using 1
  have q : √(1 - (cos p ^ 2 / 2 - sin p ^ 2) ^ 2) = √3 / 2 * cos p * √(1 + 3 * sin p ^ 2) := by
    rw [sq, show 3 / 4 * cos p ^ 2 * (1 + 3 * sin p ^ 2) = (√3 / 2 * cos p) ^ 2 * (1 + 3 * sin p ^ 2) by rw [mul_pow, div_pow, sq_sqrt (by norm_num : (0:ℝ) ≤ 3)]; ring,
      sqrt_mul (by positivity), sqrt_sq (by positivity)]
  rw [q]
  have a : √3 ≠ 0 := by positivity
  have b : √(1 + 3 * sin p ^ 2) ≠ 0 := by positivity
  have s3 : √3 * √3 = 3 := mul_self_sqrt (by norm_num)
  have c := hc.ne'
  generalize √(1 + 3 * sin p ^ 2) = r at *; generalize √3 = t at *; generalize cos p = y at *; generalize sin p = s at *
  have e1 : (3 : ℝ) / t = t := by rw [div_eq_iff a]; exact s3.symm
  rw [show -(1 / (t / 2 * y * r)) * -(3 * s * y) = 3 / t * (2 * s / r) by field_simp; ring, e1]
/-- **11. The weight formula.** Matter m at each place of a shell l makes the walls outside lean less by m / (v l) (the demand for the tick, blocks thin). Then C = length × gap outside grows by √3 × w for each m, with w the widening at that shell. Far out w is that of flat shells. So whatever is inside already, a body that is weighed from far adds √3 w m to C: weight = V C / (√3 w), on every shell net. -/
theorem weighed (v l p : ℝ) (hv : v ≠ 0) (hl : l ≠ 0) (hc : 0 < cos p) : HasDerivAt (fun m => l * (2 * π - v * wedge (p - m / (v * l)))) (√3 * (2 * sin p / √(1 + 3 * sin p ^ 2))) 0 := by
  have i : HasDerivAt (fun m => p - m / (v * l)) (-(1 / (v * l))) 0 := ((hasDerivAt_id (0 : ℝ)).div_const (v * l)).const_sub p
  have w := wedge_slope p hc
  have e : p = p - 0 / (v * l) := by simp
  rw [e] at w
  have := (((w.comp 0 i).const_mul v).const_sub (2 * π)).const_mul l
  convert this using 1; rw [← e]; field_simp; ring
end Shine
#print axioms Shine.still_stays_still
#print axioms Shine.same_share
#print axioms Shine.edge_stretch
#print axioms Shine.stretched_is_warm
#print axioms Shine.planck
#print axioms Shine.pull_at_edge
#print axioms Shine.first_law
#print axioms Shine.count
#print axioms Shine.less_than_nothing
#print axioms Shine.used_up
#print axioms Shine.wedge_slope
#print axioms Shine.weighed
