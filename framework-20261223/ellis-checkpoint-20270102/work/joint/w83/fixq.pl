my $n=0;
for my $e ("e.1","e.2"){ my $q=quotemeta $e;
 s/        \| none => simp\n        \| some t => simpa using one \(k \+ j\) a \(by omega\) $q \(f t\)/        | none => rw [filter_eq_empty_iff.2 fun i _ ⟨t, h1, _⟩ => by rw [h] at h1; cases h1]; simp\n        | some t =>\n          refine (Nat.mul_le_mul_right _ (card_le_card fun i hi => ?_)).trans (one (k + j) a (by omega) $e (f t))\n          obtain ⟨hi, t', h1, h2⟩ := mem_filter.1 hi; rw [h] at h1; cases h1; exact mem_filter.2 ⟨hi, h2⟩/ and $n++; }
die $n unless $n==2;
