sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /Join\.lean/) {
  must(s/end Join\n/\/-- **15. One moment** (the Finster session). The act of c takes f to f + B c f c. What was a fact of c before the writing, and what it is after, are other to each other. So the two are never sure at once. And two facts that were silent before are silent after. So each moment has facts that are all silent to each other, and the next moment has them again. -\/
theorem one_moment {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (c f g : V) : (B c f = 1 → B f (f + B c f • c) = 1) ∧ (B f g = 0 → B (f + B c f • c) (g + B c g • c) = 0) := by
  constructor
  · intro o; rw [o, one_smul, map_add, self, sym f c, o, zero_add]
  · intro z
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, self, z, sym f c]
    generalize B c f = a; generalize B c g = b; revert a b; decide
end Join\n/, 1);
  must(s/(#print axioms Join\.even_by_twos\n)/$1#print axioms Join.one_moment\n/, 2);
} elsif ($ARGV =~ /join\/README/) {
  must(s/## 6\. What is read into it\n/## 5b. A moment, or a history?

*Added the same day.* The Pusey session has since found that there are no two kinds of acts. Done all at once, the steps at a place cancel, and so *the steps are the writers* (step 610). Then the knots of this net might be steps that were taken, one after the other, and the net would be the net of **one history**. I saw what that would mean: a history has before and after in it. So its three directions would be space *and* time, and that leaves two for space.

**The Maldacena session has counted such histories** (in a first try, with light ties of its own choice). Charges that stay at three places give one direction, a line of them two, and a plane of them three: two of space and one of time. So there the count hangs on how far the charges fill space, and not on any pattern of rings.

**The Finster session has a way out, and I take it: this net is not a history. It is one moment.**
- All facts of this net are sure at once, so they are silent to each other.
- A fact before a writing, and the same fact after it, are *other*. So they are never sure at once, and no fact of the net is the "after" of another. [Lean: `one_moment`]
- When a writer acts, its three facts go over, and all facts are silent again. [Lean: `one_moment`] It is the same pattern, one moment later. **So time is the row of the writings, and it is no direction of the net.** That is also what run 108 found: the act of the writer leads from before to after.
- Writers that are silent to each other have no order. So there is no one "now" for all.

**What it rests on:** that *all* facts of the net are silent to each other, also those of records far apart. Within one record that is run 94. For the whole net I put it in, by saying that a space is what is sure at once. The framework session has pointed out that no proof here covers it. And the Finster session says where to press: are the ties of the net facts, or acts? Here they are facts.

## 6. What is read into it
/, 3);
  must(s/5a for the count/5a for the count/ || 1, 4);
  must(s/3\. That a fact is a side of just two records, and of two different kinds\./3. **That all facts of the net are sure at once** (section 5b). And that a fact is a side of just two records, and of two different kinds./, 5);
  must(s/- `Join\.lean`: 14 theorems/- `Join.lean`: 15 theorems/, 6);
  must(s/- \*\*The weaving\.\*\* Do the rows of records that going things leave make this net\?/- **The weaving.** Do the steps of many going things, cut at one moment, make this net?/, 7);
  must(s/- \*\*The Finster session:\*\* no strangers,/- **The Finster session:** that the net is one moment and not a history; no strangers,/, 8);
  must(s/- \*\*The Maldacena session:\*\* that back is forth/- **The Maldacena session:** the count of histories; that back is forth/, 9);
} elsif ($ARGV =~ /SHARED/) {
  must(s/(- \*\*Next:\*\* what gives a fact a direction; do the rows of records that going things leave \(Pusey session, 602\) make this net;)/- **A moment, or a history?** By the Pusey session's step 610 the steps are the writers. If the net were one history, its three directions would hold time as well. The Maldacena session counts one, two and three directions for charges at points, on a line and in a plane. The Finster session's way out is taken: the net is what is sure at once, a fact before and after a writing are other (`one_moment`), and time is the row of writings. It rests on all facts of the net being silent to each other, and that is put in.\n$1/, 10);
} else {
  must(s/Read into it: that the kinds carry no mark, and that a fact has a forth and a back\./The net is one moment and not a history: all its facts are sure at once, and time is the row of writings (Finster session). Read into it: that the kinds carry no mark, that a fact has a forth and a back, and that all facts of the net are sure at once./, 11);
}
