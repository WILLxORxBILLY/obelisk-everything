import Mathlib
/-! # What does the full rule say near one heavy body? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026.
Shells of equal triangles stand round the body, one outside the other. v triangles meet at each place. Between two shells stand blocks with a triangle below and a larger one above. p = how far their side walls lean outward. l = the edge of a triangle, N = the tick, h = the height, from shell to shell. All at rest. -/
open Real
namespace Shells
/-! ## One block -/
/-- the cosine of the angle between two side walls -/
noncomputable def x (p : ℝ) : ℝ := cos p ^ 2 / 2 - sin p ^ 2
/-- the angle between two side walls, and the gap at an edge that goes outward -/
noncomputable def wedge (p : ℝ) : ℝ := arccos (x p)
noncomputable def gap (v p : ℝ) : ℝ := 2 * π - v * wedge p
/-- **1. The angle.** The outward directions of the side walls are (cos p e, - sin p), with e · e' = - 1/2 for two walls. -/
theorem wall_angle (p : ℝ) : -(cos p ^ 2 * (-1 / 2) + sin p ^ 2) = x p := by unfold x; ring
theorem x_sq (p : ℝ) : 1 - x p ^ 2 = 3 / 4 * cos p ^ 2 * (1 + 3 * sin p ^ 2) := by
  unfold x; have := sin_sq_add_cos_sq p; rw [show cos p ^ 2 = 1 - sin p ^ 2 by linarith]; ring
/-- how the angle changes with the leaning -/
theorem wedge_slope (p : ℝ) (hc : 0 < cos p) : HasDerivAt wedge (2 * √3 * sin p / √(1 + 3 * sin p ^ 2)) p := by
  have pos : 0 < 1 - x p ^ 2 := by rw [x_sq]; positivity
  have hx : HasDerivAt x (-(3 * sin p * cos p)) p := by
    have := (((hasDerivAt_cos p).pow 2).div_const 2).sub ((hasDerivAt_sin p).pow 2)
    convert this using 1; norm_num; ring
  have h := (hasDerivAt_arccos (x := x p) (by intro h; rw [h] at pos; norm_num at pos) (by intro h; rw [h] at pos; norm_num at pos)).comp p hx
  convert h using 1
  have q : √(1 - x p ^ 2) = √3 / 2 * cos p * √(1 + 3 * sin p ^ 2) := by
    rw [x_sq, show 3 / 4 * cos p ^ 2 * (1 + 3 * sin p ^ 2) = (√3 / 2 * cos p) ^ 2 * (1 + 3 * sin p ^ 2) by rw [mul_pow, div_pow, sq_sqrt (by norm_num : (0:ℝ) ≤ 3)]; ring,
      sqrt_mul (by positivity), sqrt_sq (by positivity)]
  rw [q]
  have a : √3 ≠ 0 := by positivity
  have b : √(1 + 3 * sin p ^ 2) ≠ 0 := by positivity
  have s3 : √3 * √3 = 3 := mul_self_sqrt (by norm_num)
  rw [show -(1 / (√3 / 2 * cos p * √(1 + 3 * sin p ^ 2))) * -(3 * sin p * cos p) = 3 / √3 * (2 * sin p / √(1 + 3 * sin p ^ 2)) by field_simp; linear_combination (-2 * sin p * cos p * √(1 + 3 * sin p ^ 2)) * s3,
    show (3 : ℝ) / √3 = √3 by rw [div_eq_iff a]; exact s3.symm]
  ring
/-! ## The full rule, area times gap -/
/-- a thing whose slope is nothing on a stretch does not change there -/
theorem flat (F : ℝ → ℝ) (A B : ℝ) (d : ∀ h ∈ Set.Ioo A B, HasDerivAt F 0 h) : ∀ h ∈ Set.Ioo A B, ∀ k ∈ Set.Ioo A B, F h = F k := by
  have key : ∀ h ∈ Set.Ioo A B, ∀ k ∈ Set.Ioo A B, h ≤ k → F k = F h := fun h hh k hk le =>
    constant_of_has_deriv_right_zero (fun x hx => (d x ⟨hh.1.trans_le hx.1, hx.2.trans_lt hk.2⟩).continuousAt.continuousWithinAt) (fun x hx => (d x ⟨hh.1.trans_le hx.1, hx.2.trans hk.2⟩).hasDerivWithinAt) k ⟨le, le_rfl⟩
  intro h hh k hk
  rcases le_total h k with le | le
  · exact (key h hh k hk le).symm
  · exact key k hk h hh le
/-- **2. Length times gap never changes.** `leans`: l goes with the leaning, l' = 2 √3 tan p. `ticks`: a small change of the tick costs nothing: v l p' cos p = √(1 + 3 sin² p) gap. Then l times the gap at the outward edges is the same at every shell. That number is what the body weighs. -/
theorem length_gap (v A B : ℝ) (l p l' p' : ℝ → ℝ) (hc : ∀ h ∈ Set.Ioo A B, 0 < cos (p h)) (dl : ∀ h ∈ Set.Ioo A B, HasDerivAt l (l' h) h) (dp : ∀ h ∈ Set.Ioo A B, HasDerivAt p (p' h) h)
    (leans : ∀ h ∈ Set.Ioo A B, l' h * cos (p h) = 2 * √3 * sin (p h)) (ticks : ∀ h ∈ Set.Ioo A B, v * l h * p' h * cos (p h) = √(1 + 3 * sin (p h) ^ 2) * gap v (p h)) {h k : ℝ} (hh : h ∈ Set.Ioo A B) (kk : k ∈ Set.Ioo A B) :
    l h * gap v (p h) = l k * gap v (p k) := by
  have d : ∀ h ∈ Set.Ioo A B, HasDerivAt (fun h => l h * gap v (p h)) 0 h := by
    intro h hh
    have g : HasDerivAt (fun h => gap v (p h)) (-(v * (2 * √3 * sin (p h) / √(1 + 3 * sin (p h) ^ 2) * p' h))) h := (((wedge_slope (p h) (hc h hh)).comp h (dp h hh)).const_mul v).const_sub (2 * π)
    convert (dl h hh).mul g using 1
    have c := (hc h hh).ne'
    have r : √(1 + 3 * sin (p h) ^ 2) ≠ 0 := by positivity
    have e : l' h = 2 * √3 * sin (p h) / cos (p h) := by rw [eq_div_iff c]; exact leans h hh
    have f : gap v (p h) = v * l h * p' h * cos (p h) / √(1 + 3 * sin (p h) ^ 2) := by rw [eq_div_iff r]; linarith [ticks h hh]
    rw [e, f]; field_simp; ring
  exact flat _ A B d h hh k kk
/-- **3. The tick is the slope.** `edges`: a small change of an outward edge costs nothing: v l N' sin p √(1 + 3 sin² p) = N gap. Then N √(1 + 3 sin² p) / sin p never changes. 2 sin p / √(1 + 3 sin² p) is how much wider the shells get for each length outward. So a tick is as long as that slope, beside its value far away. -/
theorem tick_is_slope (v A B : ℝ) (hv : v ≠ 0) (l p N p' N' : ℝ → ℝ) (hl : ∀ h ∈ Set.Ioo A B, 0 < l h) (hc : ∀ h ∈ Set.Ioo A B, 0 < cos (p h)) (hs : ∀ h ∈ Set.Ioo A B, 0 < sin (p h)) (dp : ∀ h ∈ Set.Ioo A B, HasDerivAt p (p' h) h) (dN : ∀ h ∈ Set.Ioo A B, HasDerivAt N (N' h) h)
    (ticks : ∀ h ∈ Set.Ioo A B, v * l h * p' h * cos (p h) = √(1 + 3 * sin (p h) ^ 2) * gap v (p h)) (edges : ∀ h ∈ Set.Ioo A B, v * l h * N' h * sin (p h) * √(1 + 3 * sin (p h) ^ 2) = N h * gap v (p h)) {h k : ℝ} (hh : h ∈ Set.Ioo A B) (kk : k ∈ Set.Ioo A B) :
    N h * √(1 + 3 * sin (p h) ^ 2) / sin (p h) = N k * √(1 + 3 * sin (p k) ^ 2) / sin (p k) := by
  have d : ∀ h ∈ Set.Ioo A B, HasDerivAt (fun h => N h * √(1 + 3 * sin (p h) ^ 2) / sin (p h)) 0 h := by
    intro h hh
    have r0 : (0 : ℝ) < 1 + 3 * sin (p h) ^ 2 := by positivity
    have s1 := (hasDerivAt_sin (p h)).comp h (dp h hh)
    have s2 : HasDerivAt (fun h => 1 + 3 * sin (p h) ^ 2) (6 * sin (p h) * cos (p h) * p' h) h := by
      convert ((s1.pow 2).const_mul 3).const_add 1 using 1; simp only [Function.comp]; norm_num; ring
    have q := ((dN h hh).mul (s2.sqrt r0.ne')).div s1 (hs h hh).ne'
    convert q using 1
    have r : √(1 + 3 * sin (p h) ^ 2) ≠ 0 := by positivity
    have rr : √(1 + 3 * sin (p h) ^ 2) * √(1 + 3 * sin (p h) ^ 2) = 1 + 3 * sin (p h) ^ 2 := mul_self_sqrt r0.le
    have s0 := (hs h hh).ne'; have c0 := (hc h hh).ne'; have l0 := (hl h hh).ne'
    have key : N' h * sin (p h) * (1 + 3 * sin (p h) ^ 2) = N h * p' h * cos (p h) := by
      have t := ticks h hh; have e := edges h hh
      have z : v * l h * (N' h * sin (p h) * (√(1 + 3 * sin (p h) ^ 2) * √(1 + 3 * sin (p h) ^ 2))) = v * l h * (N h * p' h * cos (p h)) := by
        calc _ = (v * l h * N' h * sin (p h) * √(1 + 3 * sin (p h) ^ 2)) * √(1 + 3 * sin (p h) ^ 2) := by ring
          _ = N h * (√(1 + 3 * sin (p h) ^ 2) * gap v (p h)) := by rw [e]; ring
          _ = _ := by rw [← t]; ring
      rw [rr] at z; exact mul_left_cancel₀ (mul_ne_zero hv l0) z
    symm; rw [div_eq_zero_iff]; left
    simp only [Function.comp]
    have e1 : 6 * sin (p h) * cos (p h) * p' h / (2 * √(1 + 3 * sin (p h) ^ 2)) = 3 * sin (p h) * cos (p h) * p' h / √(1 + 3 * sin (p h) ^ 2) := by field_simp; ring
    have t1 : 3 * sin (p h) * cos (p h) * p' h / √(1 + 3 * sin (p h) ^ 2) * √(1 + 3 * sin (p h) ^ 2) = 3 * sin (p h) * cos (p h) * p' h := div_mul_cancel₀ _ r
    rw [e1]
    refine (mul_eq_zero.1 (?_ : _ * √(1 + 3 * sin (p h) ^ 2) = 0)).resolve_right r
    linear_combination N' h * sin (p h) * rr + N h * sin (p h) * t1 - N h * cos (p h) * p' h * rr + key
  exact flat _ A B d h hh k kk
/-! ## The number b -/
/-- **3b. There is a smallest shell.** Where walls do not lean at all, shells do not get wider and a tick has no length. There the gap is 2π - v π/3, and no larger. So l is not below its constant divided by that. -/
theorem edge (v : ℝ) : gap v 0 = 2 * π - v * (π / 3) := by
  unfold gap wedge x; rw [cos_zero, sin_zero, show (1 : ℝ) ^ 2 / 2 - 0 ^ 2 = 1 / 2 by norm_num, ← cos_pi_div_three, arccos_cos (by positivity) (by linarith [pi_pos])]
/-- In fine shells the gap goes as 1 - n², with n = the tick beside its value far away. Then length times gap = const says n² = 1 - C / l: Einstein's law for one body at rest. -/
theorem fine_shells (k C l n : ℝ) (hk : k ≠ 0) (hl : l ≠ 0) (rule : l * (k * (1 - n ^ 2)) = k * C) : n ^ 2 = 1 - C / l := by
  have : l * (1 - n ^ 2) = C := mul_left_cancel₀ hk (by linarith)
  field_simp; linarith
/-- **4. The number b of `MOVE.md`,** for shells with u = (half the width of a triangle, from corner to middle, beside the size of the shell)². From the second power in 3 and 2: b = 1/2 - 3u/(4 - 3u) - u/(2(1 - u)). -/
noncomputable def b (u : ℝ) : ℝ := 1 / 2 - 3 * u / (4 - 3 * u) - u / (2 * (1 - u))
/-- shells of 4, 8 triangles: far off. -/
theorem coarse : b (8 / 9) = -11 / 2 ∧ b (2 / 3) = -3 / 2 := by unfold b; constructor <;> norm_num
/-- fine shells: b is 1/2, but for less than 3 u / 2 (for u up to 1/10) -/
theorem fine (u : ℝ) (h0 : 0 ≤ u) (h1 : u ≤ 1 / 10) : |b u - 1 / 2| ≤ 3 / 2 * u := by
  have a : 0 < 4 - 3 * u := by linarith
  have c : 0 < 2 * (1 - u) := by linarith
  have e1 : 3 * u / (4 - 3 * u) ≤ 5 / 6 * u := by rw [div_le_iff₀ a]; nlinarith
  have e2 : u / (2 * (1 - u)) ≤ 2 / 3 * u := by rw [div_le_iff₀ c]; nlinarith
  have p1 : 0 ≤ 3 * u / (4 - 3 * u) := by positivity
  have p2 : 0 ≤ u / (2 * (1 - u)) := by positivity
  unfold b; rw [abs_le]; constructor <;> linarith
end Shells
#print axioms Shells.wedge_slope
#print axioms Shells.length_gap
#print axioms Shells.tick_is_slope
#print axioms Shells.edge
#print axioms Shells.fine_shells
#print axioms Shells.coarse
#print axioms Shells.fine
