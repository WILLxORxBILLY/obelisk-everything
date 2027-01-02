# Turns Shine.lean (16aefd83) into the next one: perl -0pi fix_shine_lean.pl Shine.lean
my $new = <<'LEAN';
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
LEAN
s{end Shine\n}{$new};
s{\z}{#print axioms Shine.wedge_slope\n#print axioms Shine.weighed\n};
