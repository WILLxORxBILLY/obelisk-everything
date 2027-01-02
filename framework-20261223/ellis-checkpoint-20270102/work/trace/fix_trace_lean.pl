# Turns Trace.lean (ea834bde) into the next one: perl -0pi fix_trace_lean.pl Trace.lean
my $new = <<'LEAN';
/-- **5. The lag over the sky.** For long enough waves the square of the speed falls short by k² f, with f = (the sum of the fourth powers of the three parts of the way) / 12 - 1/36. It is never below 0 and never above 1/18. -/
theorem over_the_sky (a b c : ℝ) (h : a ^ 2 + b ^ 2 + c ^ 2 = 1) : 0 ≤ (a ^ 4 + b ^ 4 + c ^ 4) / 12 - 1 / 36 ∧ (a ^ 4 + b ^ 4 + c ^ 4) / 12 - 1 / 36 ≤ 1 / 18 := by
  constructor
  · nlinarith [sq_nonneg (a ^ 2 - b ^ 2), sq_nonneg (b ^ 2 - c ^ 2), sq_nonneg (a ^ 2 - c ^ 2)]
  · nlinarith [mul_nonneg (sq_nonneg a) (sq_nonneg b), mul_nonneg (sq_nonneg b) (sq_nonneg c), mul_nonneg (sq_nonneg a) (sq_nonneg c)]
/-- **6. There is no lag only from corner to corner.** -/
theorem only_corners (a b c : ℝ) (h : a ^ 2 + b ^ 2 + c ^ 2 = 1) (z : (a ^ 4 + b ^ 4 + c ^ 4) / 12 - 1 / 36 = 0) : a ^ 2 = b ^ 2 ∧ b ^ 2 = c ^ 2 := by
  have s : (a ^ 2 - b ^ 2) ^ 2 + (b ^ 2 - c ^ 2) ^ 2 + (a ^ 2 - c ^ 2) ^ 2 = 0 := by linear_combination 36 * z - (a ^ 2 + b ^ 2 + c ^ 2 + 1) * h
  constructor
  · have : (a ^ 2 - b ^ 2) ^ 2 = 0 := by nlinarith [sq_nonneg (a ^ 2 - b ^ 2), sq_nonneg (b ^ 2 - c ^ 2), sq_nonneg (a ^ 2 - c ^ 2)]
    exact sub_eq_zero.1 (pow_eq_zero_iff (two_ne_zero) |>.1 this)
  · have : (b ^ 2 - c ^ 2) ^ 2 = 0 := by nlinarith [sq_nonneg (a ^ 2 - b ^ 2), sq_nonneg (b ^ 2 - c ^ 2), sq_nonneg (a ^ 2 - c ^ 2)]
    exact sub_eq_zero.1 (pow_eq_zero_iff (two_ne_zero) |>.1 this)
end Trace
LEAN
s{end Trace\n}{$new};
s{\z}{#print axioms Trace.over_the_sky\n#print axioms Trace.only_corners\n};
