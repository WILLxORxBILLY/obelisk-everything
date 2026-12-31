# Turns Edge.lean (8e89195e) into the next one: perl -0pi fix_edge_lean.pl Edge.lean
my $flat = "/-- a thing whose slope is nothing on a stretch does not change there -/\ntheorem flat (F : ℝ → ℝ) (A B : ℝ) (d : ∀ h ∈ Set.Ioo A B, HasDerivAt F 0 h) : ∀ h ∈ Set.Ioo A B, ∀ k ∈ Set.Ioo A B, F h = F k := by\n  have key : ∀ h ∈ Set.Ioo A B, ∀ k ∈ Set.Ioo A B, h ≤ k → F k = F h := fun h hh k hk le =>\n    constant_of_has_deriv_right_zero (fun x hx => (d x ⟨hh.1.trans_le hx.1, hx.2.trans_lt hk.2⟩).continuousAt.continuousWithinAt) (fun x hx => (d x ⟨hh.1.trans_le hx.1, hx.2.trans hk.2⟩).hasDerivWithinAt) k ⟨le, le_rfl⟩\n  intro h hh k hk\n  rcases le_total h k with le | le\n  · exact (key h hh k hk le).symm\n  · exact key k hk h hh le\n";
my $n = 0;
s{(theorem (?:length_gap|tick_is_slope) .*?is_const_of_deriv_eq_zero[^\n]*\n)}{
  my $t = $1;
  $t =~ s/∀ h, /∀ h ∈ Set.Ioo A B, /g;
  $t =~ s/theorem (\w+) \(v : ℝ\)/theorem $1 (v A B : ℝ)/;
  $t =~ s/\(h k : ℝ\) :/{h k : ℝ} (hh : h ∈ Set.Ioo A B) (kk : k ∈ Set.Ioo A B) :/;
  $t =~ s/intro h\n/intro h hh\n/g;
  $t =~ s/\b(hc|dl|dp|leans|ticks|edges|dN|hs|hl|hr|df|along) h\b/$1 h hh/g;
  $t =~ s/exact is_const_of_deriv_eq_zero[^\n]*\n/exact flat _ A B d h hh k kk\n/;
  $n++; $t }sge;
s{(/-- \*\*2\. )}{$flat$1};
my $new = <<'LEAN';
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
/-- **10. A net of any steps has an end.** At each shell i the demand for a is: half of (ticks × gap) before and after = v × l × (how much more the walls lean after). While the lines of the places are ticks, the lean g stays below F. So the ticks of all blocks together stay below v L F / (least gap), however many blocks there are. No step needs to be small. -/
theorem ends (v L F m : ℝ) (hv : 0 < v) (hm : 0 < m) (d G g l : ℕ → ℝ) (hd : ∀ i, 0 < d i) (hG : ∀ i, m ≤ G i) (l0 : ∀ i, 0 < l i) (hL : ∀ i, l i ≤ L) (g0 : 0 ≤ g 0) (hF : ∀ i, g i ≤ F)
    (demand : ∀ i, (d i * G i + d (i + 1) * G (i + 1)) / 2 = v * l i * (g (i + 1) - g i)) (n : ℕ) : ∑ i ∈ Finset.range n, (d i + d (i + 1)) / 2 ≤ v * L * F / m := by
  have one : ∀ i, m * ((d i + d (i + 1)) / 2) ≤ v * L * (g (i + 1) - g i) := by
    intro i
    have a := mul_le_mul_of_nonneg_left (hG i) (hd i).le
    have b := mul_le_mul_of_nonneg_left (hG (i + 1)) (hd (i + 1)).le
    have p : 0 < v * l i * (g (i + 1) - g i) := by rw [← demand i]; nlinarith [mul_pos (hd i) hm, mul_pos (hd (i + 1)) hm]
    have q : 0 < g (i + 1) - g i := (pos_iff_pos_of_mul_pos p).1 (mul_pos hv (l0 i))
    have r : v * l i * (g (i + 1) - g i) ≤ v * L * (g (i + 1) - g i) := by have := hL i; gcongr
    linarith [demand i]
  have all : m * ∑ i ∈ Finset.range n, (d i + d (i + 1)) / 2 ≤ v * L * (g n - g 0) := by
    rw [Finset.mul_sum, ← Finset.sum_range_sub, Finset.mul_sum]; exact Finset.sum_le_sum fun i _ => one i
  have LL : 0 < L := (l0 0).trans_le (hL 0)
  rw [le_div_iff₀ hm]; have : v * L * (g n - g 0) ≤ v * L * F := by have := hF n; gcongr; linarith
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
LEAN
s{end Edge\n}{$new};
s{\z}{#print axioms Edge.a_is_speed\n#print axioms Edge.gap_least\n#print axioms Edge.ends\n#print axioms Edge.no_next\n#print axioms Edge.falls_through\n};
