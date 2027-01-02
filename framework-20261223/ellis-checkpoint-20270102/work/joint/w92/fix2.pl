my $new = <<'E';
/-- **4. A double is more than it seems.** What it has beyond its double is silent to all that the past can ever make. -/
theorem beyond (K : Set S) (t d : Thing S) (looks : ∀ s ∈ K, B (m s) (mean B m t) = B (m s) (mean B m d)) (r : V) (tells : B r (mean B m t) ≠ B r (mean B m d)) : (∀ w, From K w → B (mean B m w) (mean B m t + mean B m d) = 0) ∧ mean B m t ≠ mean B m d := by
  refine ⟨fun w f => ?_, fun e => tells (by rw [e])⟩
  rw [map_add, alike_on B m K _ _ looks w f]; exact CharTwo.add_self_eq_zero _
E
s/\/-- \*\*4\. A double is more than it seems.*?(?=\/-- \*\*5\.)/$new/s or die 1;
s/theorem ends \(a b k l : X\) \(ab : a ≠ b\) \(kl : k ≠ l\)/theorem ends (a b k l : X) (kl : k ≠ l)/ or die 3;
s/ends _ _ _ _ (az|ab|ij) /ends _ _ _ _ /g;
