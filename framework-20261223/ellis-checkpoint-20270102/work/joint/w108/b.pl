s/end Far\n/section writer
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
\/-- **13. Acts keep the charge** (the Finster session). q: 1 if a thing is made, 0 if not. The charge of two together is the sum of both, and one more if they are other. Then an act of a made thing leaves the charge of everything as it is. So what is made never becomes what is not. -\/
theorem acts_keep_the_charge (q : V → ZMod 2) (two : ∀ u v, q (u + v) = q u + q v + B u v) (e x : V) (me : q e = 1) : q (act B e x) = q x := by
  rw [act]; rcases bit (B e x) with h | h
  · rw [h, zero_smul, add_zero]
  · rw [h, one_smul, add_comm x e, two, me, h]; rcases bit (q x) with k | k <;> rw [k] <;> decide
\/-- **14. Before and after.** o and o' are the two ends of the writer c = o + o'; i and j are other places. The act of c takes the place i as seen from o to the same place as seen from o'. And it leaves the way from i to j alone. So only the one who looks has gone over. -\/
theorem before_and_after (self : ∀ v, B v v = 0) (o o' i j : V) (a : B o o' = 1) (a' : B o' o = 1) (oi : B o i = 1) (oi' : B o' i = 1) (oj : B o j = 1) (oj' : B o' j = 1) : act B (o + o') (o + i) = o' + i ∧ act B (o + o') (i + j) = i + j := by
  have t : (1 : ZMod 2) + 1 = 0 := rfl
  constructor
  · rw [act, map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, self, a', oi, oi', t, add_zero, zero_add, one_smul, show o + i + (o + o') = (o + o) + (o' + i) by abel, twice, zero_add]
  · rw [act, map_add, map_add, LinearMap.add_apply, LinearMap.add_apply, oi, oi', oj, oj', t, add_zero, zero_smul, add_zero]
end writer
end Far\n/ or die 1;
s/\(a : B o o' = 1\) // or die 3;
s/(#print axioms Far\.four_axes\n)/$1#print axioms Far.acts_keep_the_charge\n#print axioms Far.before_and_after\n/ or die 2;
