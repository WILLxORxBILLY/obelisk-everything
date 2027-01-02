sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
must(s/end Join\n/\/-- **13. Back is forth** (the Maldacena session, step 300). In the register a fact crossed twice is nothing. So a place that is told by kinds of facts is told by which of them were crossed an odd number of times. With four kinds of records and three independent rings these are 32 places, and no more. -\/
theorem back_is_forth {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (place f : V) : place + f + f = place ∧ Fintype.card (Fin 4 × (Fin 3 → ZMod 2)) = 32 := by
  refine ⟨?_, by decide⟩
  have h : (2 : ZMod 2) • f = 0 := by rw [show (2 : ZMod 2) = 0 from rfl, zero_smul]
  rw [two_smul] at h
  rw [add_assoc, h, add_zero]
\/-- **14. And no odd ring there either.** If a ring has crossed each kind of fact an even number of times, its length is even. So that an odd ring may not close is no reason for an endless net. -\/
theorem even_by_twos {K : Type*} [Fintype K] [DecidableEq K] (l : List K) (twos : ∀ k, Even (l.count k)) : Even l.length := by
  have len : ∀ l : List K, l.length = ∑ a, l.count a := fun l => by
    induction l with
    | nil => simp
    | cons a l ih => simp only [List.length_cons, List.count_cons, sum_add_distrib, ← ih, beq_iff_eq, sum_ite_eq, mem_univ, if_true]
  rw [len]; exact even_sum _ fun k _ => twos k
end Join\n/, 1);
must(s/(#print axioms Join\.every_pair_or_none\n)/$1#print axioms Join.back_is_forth\n#print axioms Join.even_by_twos\n/, 2);
must(s/Then all facts round the ring, together, are silent to every writer\. No act changes them\. -\//Then all facts round the ring, together, are silent to every writer. No writer changes them. (A thing that goes over one of the ties does: Pusey session, step 606.) -\//, 3);
