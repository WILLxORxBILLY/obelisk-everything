# Turns Loss.lean (cb08e188) into the next one: perl -0pi fix_loss_lean.pl Loss.lean
my $new = <<'LEAN';
/-! ## After a review: the floor on the net itself -/
/-- **13. The floor on a closed net of equal cells.** At rest the rule for the ticks reads: A l - M - L B l³, with A l = length × gap of all edges, M the matter, B l³ the content, L = what an empty cell holds. The net can grow past the size l only if that is less than nothing. With 27 B M² L > 4 A³ it is so at every size. -/
theorem net_goes_on (A B M L l : ℝ) (hA : 0 < A) (hM : 0 < M) (hl : 0 < l) (h : 4 * A ^ 3 < 27 * B * M ^ 2 * L) : A * l - M - L * B * l ^ 3 < 0 := by
  have t : 0 ≤ (2 * A * l - 3 * M) ^ 2 * (A * l + 3 * M) := by positivity
  have u : 4 * A ^ 3 * l ^ 3 < 27 * B * M ^ 2 * L * l ^ 3 := by have := pow_pos hl 3; gcongr
  have w : 0 < 27 * M ^ 2 * -(A * l - M - L * B * l ^ 3) := by nlinarith
  have := (pos_iff_pos_of_mul_pos w).1 (by positivity); linarith
/-- **14. Below the floor it stops.** At l = 3 M / (2 A) the rule is more than nothing, so the net cannot get past that size. -/
theorem net_stops (A B M L : ℝ) (hA : 0 < A) (hM : 0 < M) (h : 27 * B * M ^ 2 * L < 4 * A ^ 3) : 0 < A * (3 * M / (2 * A)) - M - L * B * (3 * M / (2 * A)) ^ 3 := by
  have e : A * (3 * M / (2 * A)) - M - L * B * (3 * M / (2 * A)) ^ 3 = M * (4 * A ^ 3 - 27 * B * M ^ 2 * L) / (8 * A ^ 3) := by field_simp; ring
  rw [e]; apply div_pos (mul_pos hM (by linarith)) (by positivity)
end Loss
LEAN
s{end Loss\n}{$new};
s{\z}{#print axioms Loss.net_goes_on\n#print axioms Loss.net_stops\n};
