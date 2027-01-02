sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /Join\.lean/) {
  must(s/end Join\n/\/-- **12. Every pair or none** (the Lincoln session). Let the joining of kinds single out nothing: whatever way the kinds change their names, who was joined is joined. Let each kind have three facts. Then there are four kinds, and each is joined to each other one. Neither the number of kinds nor "no strangers" is put in. -\/
theorem every_pair_or_none {V : Type*} [Fintype V] [DecidableEq V] [Nonempty V] (G : SimpleGraph V) [DecidableRel G.Adj] (nothing_singled_out : ∀ (σ : Equiv.Perm V) (v w : V), G.Adj v w → G.Adj (σ v) (σ w)) (three : ∀ v, G.degree v = 3) : Fintype.card V = 4 ∧ ∀ v w, v ≠ w → G.Adj v w := by
  obtain ⟨a⟩ := ‹Nonempty V›
  obtain ⟨b, hb⟩ : (G.neighborFinset a).Nonempty := card_pos.1 (by rw [SimpleGraph.card_neighborFinset_eq_degree, three]; norm_num)
  have ab : G.Adj a b := (G.mem_neighborFinset a b).1 hb
  have all : ∀ v w, v ≠ w → G.Adj v w := fun v w ne => by
    have h1 := nothing_singled_out (Equiv.swap a v) a b ab
    rw [Equiv.swap_apply_left] at h1
    have h2 := nothing_singled_out (Equiv.swap (Equiv.swap a v b) w) v _ h1
    rw [Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne h1.ne ne] at h2
    exact h2
  refine ⟨?_, all⟩
  have e : G.neighborFinset a = univ.erase a := by
    ext x; rw [SimpleGraph.mem_neighborFinset, mem_erase]
    exact ⟨fun h => ⟨h.ne', mem_univ _⟩, fun h => all a x (Ne.symm h.1)⟩
  have c := G.card_neighborFinset_eq_degree a
  rw [e, card_erase_of_mem (mem_univ a), card_univ, three] at c
  have : 0 < Fintype.card V := Fintype.card_pos_iff.2 ⟨a⟩
  omega
end Join\n/, 1);
  must(s/(#print axioms Join\.twins_among_facts\n)/$1#print axioms Join.every_pair_or_none\n/, 2);
}
