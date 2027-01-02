sub must { my ($ok, $n) = @_; die "no match $n in $ARGV\n" unless $ok }
if ($ARGV =~ /Join\.lean/) {
  must(s/end Join\n/\/-- **10. No strangers** (the Finster session). Let each record have d facts, and let every two kinds of records have one fact in common. Then there are d + 1 kinds and (d + 1) d \/ 2 facts, and so d (d - 1) \/ 2 independent rings. These are as many as the facts of one record just for d = 3. -\/
theorem no_strangers (d : ℕ) (pos : 0 < d) : (d + 1).choose 2 + 1 = d.choose 2 + (d + 1) ∧ (d.choose 2 = d ↔ d = 3) := by
  constructor
  · rw [Nat.choose_succ_succ' d 1, Nat.choose_one_right]; ring
  · rw [Nat.choose_two_right]
    constructor
    · intro e
      have k : d * (d - 1) = 2 * d := by
        have := Nat.div_mul_cancel (Nat.even_mul_pred_self d).two_dvd
        omega
      have : d - 1 = 2 := Nat.eq_of_mul_eq_mul_left pos (by rw [k, mul_comm])
      omega
    · rintro rfl; rfl
\/-- **11. Twins among facts.** Two facts of the same two records are other to the same writers. So what they are together is silent to every writer: one meaning, as far as the pattern can tell. A record with three such facts has one side and not three (Finster and Lincoln sessions). -\/
theorem twins_among_facts {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (C : Set V) (f g : V) (same : ∀ c ∈ C, B c f = B c g) : ∀ c ∈ C, B c (f + g) = 0 := fun c hc => by
  rw [map_add, same c hc]; generalize B c g = z; revert z; decide
end Join\n/, 1);
  must(s/(#print axioms Join\.no_pairs\n)/$1#print axioms Join.no_strangers\n#print axioms Join.twins_among_facts\n/, 2);
} elsif ($ARGV =~ /join\/README/) {
  must(s/1\. \*\*"The fewest kinds\."\*\* Attack this first\. With six kinds there are four directions, and nothing in the core forbids six\. I have only the rule that nothing is there without need \(D7\)\.\n2\. \*\*"Two facts that join the same two kinds are one\."\*\* In a world of two kinds there is the flat net of hexagons\. There each record still has three different neighbours, and only the \*kinds\* are twins\. Who allows that gets two directions\. Against it speaks the Pusey session's finding that a pull ends and light can rest only with three or more\./1. **"The fewest kinds."** Attack this first. With six kinds there are four directions, and nothing in the core forbids six. I had only the rule that nothing is there without need (D7). **The Finster session has something better, and it is no count of kinds: *no strangers*.** Let every two kinds of records have a fact in common. With three facts for each record this leaves just the least pattern. And with d facts for each there are d(d − 1)\/2 rings, which is d **just for d = 3**. [Lean: `no_strangers`] In its words: "Least record and no strangers give three directions, and only there does a record have one side for each." But it is put in too. (That all sides of a record are alike does not pick the three: a pattern of six kinds has this as well, and so have larger ones. The framework session has counted it.)
2. **"Two facts that join the same two kinds are one."** In a world of two kinds there is the flat net of hexagons, with two directions. The Finster and the Lincoln session give the ground: two such facts are other to the same records, so they have one meaning, and a record there has one side and not three. [Lean: `twins_among_facts`] This holds for the pattern. In the unrolled net each record still has three different neighbours, and far ones tell them apart./, 3);
  must(s/4\. That a ring closes only when it must, and that the net looks alike everywhere\./4. That a ring closes only when it must, and that the net looks alike everywhere. In it lies what the Pusey session calls "who goes by two ways comes to the same" (506). I get it from run 108, where a place is what the facts say. Who does not take that, has to put it in./, 5);
  must(s/(It is the figure of run 108 once more, one floor up\. There a record has four made facts, and its six places are the pairs of them \(Finster session\)\. Here there are four records, and the six facts are the pairs of them\.)/$1 And the two fit into each other: the three neighbours of a record sit one on each of its three axes. (Finster session, by hand) **So the three axes of one record are the ways to its three neighbours.**/, 6);
  must(s/- \*\*The fewest kinds\.\*\* Why four, and not six\?/- **No strangers.** Why should every two kinds of records have a fact in common?/, 7);
  must(s/- `Join\.lean`: 9 theorems/- `Join.lean`: 11 theorems/, 8);
  must(s/The stands alone/The stands alone/ || 1, 9);
  must(s/- \*\*The Finster session:\*\* that one record does not grow;/- **The Finster session:** no strangers, and the count d(d − 1)\/2; three neighbours on three axes; that one record does not grow;/, 10);
  must(s/It stands alone\.\n- `G37/It stands alone. The framework session has unrolled all patterns again by a program of its own.\n- `G37/, 11);
} elsif ($ARGV =~ /SHARED/) {
  must(s/(- \*\*Read into it:\*\* the fewest kinds \(attack this first\); no twins among kinds \(the flat net of hexagons has two kinds and two directions\); a ring closes only if it must\.)/$1\n- **Added the same day:** "no strangers" (Finster session): if every two kinds have a fact in common, three facts for each record give just this pattern, and d facts give d(d - 1)\/2 rings, which is d just for d = 3 (`no_strangers`). Twins among facts have one meaning (`twins_among_facts`; Finster and Lincoln sessions). Both are for the pattern./, 12);
} else {
  must(s/Read into it: the fewest kinds, no twins among kinds, and that a ring closes only if it must\. \*\*The questions to force now are: why the fewest kinds, who picks the hand, and how do new records come in\?\*\*/Read into it: the fewest kinds, or better "no strangers", that every two kinds have a fact in common (Finster session), which gives as many rings as a record has sides just for three; and that a ring closes only if it must. **The questions to force now are: why no strangers, who picks the hand, and how do new records come in?**/, 13);
}
