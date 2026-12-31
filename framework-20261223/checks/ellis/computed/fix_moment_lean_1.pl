s{(/-- \*\*4\. All later cuts)}{/-- **3b. No open number is free of charge.** If each wave has a beat greater than nothing, then only stillness has no energy. So no open number is a mere move of places. -/
theorem no_free_move (n : ℕ) (beat a : Fin n → ℝ) (h : ∀ i, 0 < beat i) (e : ∑ i, beat i * a i ^ 2 = 0) : ∀ i, a i = 0 := by
  intro i
  have z := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => mul_nonneg (h i).le (sq_nonneg (a i)))).mp e i (Finset.mem_univ i)
  exact pow_eq_zero_iff (two_ne_zero) |>.mp ((mul_eq_zero.mp z).resolve_left (h i).ne')
$1};
s{(#print axioms Moment\.all_cuts)}{#print axioms Moment.no_free_move\n$1};
