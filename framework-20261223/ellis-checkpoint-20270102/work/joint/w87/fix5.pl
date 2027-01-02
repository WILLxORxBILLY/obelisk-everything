if ($ARGV =~ /Forced\.lean/) {
  s/end law\nend Forced\n/end law\n\/-- **7. Only in four.** For long waves the number of such laws in D directions is D ^ 2 (D + 1) (D - 1) ^ 2 (D - 2) \/ 144 (counted for D = 2 .. 5, by hand for all). A metric has D (D + 1) \/ 2 numbers. With D = d + 2 the two are equal just when (d + 2) (d + 1) ^ 2 d = 72, and that is so for d = 2 only. -\/\ntheorem only_four (d : ℕ) : (d + 2) ^ 2 * (d + 3) * (d + 1) ^ 2 * d = 72 * ((d + 2) * (d + 3)) ↔ d = 2 := by\n  constructor\n  · intro h\n    have p : 0 < (d + 2) * (d + 3) := by positivity\n    have e : (d + 2) * (d + 1) ^ 2 * d = 72 := Nat.eq_of_mul_eq_mul_left p (by linarith [h, show (d + 2) * (d + 3) * ((d + 2) * (d + 1) ^ 2 * d) = (d + 2) ^ 2 * (d + 3) * (d + 1) ^ 2 * d by ring])\n    have l : d ≤ 2 := by\n      by_contra n\n      have g : 3 ≤ d := by omega\n      have : (3 + 2) * (3 + 1) ^ 2 * 3 ≤ (d + 2) * (d + 1) ^ 2 * d := by gcongr\n      omega\n    interval_cases d <;> simp_all\n  · rintro rfl; norm_num\nend Forced\n/ or die 1;
  s/(#print axioms Forced\.bends_balance\n)/$1#print axioms Forced.only_four\n/ or die 2;
} elsif ($ARGV =~ /atlas/) {
  s/They agree in four directions, and there only\.<\/p>/They agree in four directions, and there only. (Counted for long waves. On the net itself it is 0, 1, 10 and 81.)<\/p>/ or die 3;
} else {
  s/A slice: across one direction of space, down time\./A slice: across is space, down is time./ or die 4;
  s/No length is put in\. Counted exactly\./No length is put in. Counted exactly, for long waves./ or die 5;
}
