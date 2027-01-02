if ($ARGV =~ /\.lean/) {
  s/(\/-- \*\*6\. And "all other to each other" is a start of links)/\/-- **5b. Less is enough: that no pair is singled out.** Let some exchanges keep who is other to whom, and let them carry each pair into each other pair, one way round or the other. Then again all are silent or all are other. (That they carry each thing into each other thing would not do: a closed grid of places has that.) -\/\ntheorem pairs_alike {S : Type*} (R : S → S → Prop) (sym : ∀ i j, R i j → R j i) (G : Set (Equiv.Perm S)) (keep : ∀ σ ∈ G, ∀ i j, R i j → R (σ i) (σ j)) (alike : ∀ i j k l, i ≠ j → k ≠ l → ∃ σ ∈ G, (σ i = k ∧ σ j = l) ∨ (σ i = l ∧ σ j = k)) (i j : S) (ij : i ≠ j) (r : R i j) (k l : S) (kl : k ≠ l) : R k l := by\n  obtain ⟨σ, hσ, ⟨a, b⟩ | ⟨a, b⟩⟩ := alike i j k l ij kl\n  · have := keep σ hσ i j r; rwa [a, b] at this\n  · have := keep σ hσ i j r; rw [a, b] at this; exact sym _ _ this\n$1/ or die 1;
  s/#print axioms Start\.nothing_singled_out/#print axioms Start.pairs_alike\n#print axioms Start.nothing_singled_out/ or die 2;
} elsif ($ARGV =~ /atlas/) {
  s/A start that singles out nothing is of the first kind\./A start that treats all pairs alike is of the first kind./ or die 3;
} elsif ($ARGV =~ /SHARED/) {
  s/- \*\*A start that singles out nothing is made of links\*\* \(`all_or_none`, `star`, `nothing_singled_out`\)/- **A start that treats all pairs alike is made of links** (`all_or_none`, `pairs_alike`, `star`, `nothing_singled_out`; sharpened by the framework session: that all things are alike is not enough, a closed grid of places has that and joins three sides)/ or die 4;
  s/So its start is not made of links, and it singles something out\. Rests/So its start is not made of links, and it does not treat all pairs alike. Rests/ or die 5;
  s/- \*\*Next:\*\* what singles out the first thing\?/- **Next:** what makes the first pair silent?/ or die 6;
} elsif ($ARGV =~ /SHORT|short/) {
  s/A start that singles out nothing is made of links\./A start that treats all pairs alike is made of links./ or die 7;
  s/\*\*The question to force now is: what singles out the first thing\?\*\*/**The question to force now is: what makes the first pair silent?**/ or die 8;
} else {
  s/\| What does a start that singles out nothing give\? \| \*\*Links\*\* \| \[Lean: `all_or_none`, `star`, `nothing_singled_out`\] \|/| What does a start give that treats all pairs alike? | **Links** | [Lean: `all_or_none`, `pairs_alike`, `star`, `nothing_singled_out`] |/ or die 9;
  s/\*\*Nature's start is not made of links, and it does single something out\*\*/**Nature's start is not made of links, and it does not treat all pairs alike**/ or die 10;
  s/## 2\. A start that singles out nothing is made of links/## 2. A start that treats all pairs alike is made of links/ or die 11;
  s/(So nothing in it ever joins three sides\. \[Lean: `nothing_singled_out`\])/$1 It is enough that no *pair* is singled out. [Lean: `pairs_alike`]\n\n**That all *things* are alike is not enough.** The framework session pointed this out. In a closed grid of places each thing is like each other thing, and yet some pairs are other and some are silent. And it joins three sides at every place./ or die 12;
  s/\*\*That is the plainest start there is, and it is not ours\.\*\*/**All other to each other is the plainest start there is, and it is not ours.**/ or die 13;
  s/So the least exception is \*\*one thing that is silent to two others\.\*\*/So the least exception, counted in silent pairs, is **one thing that is silent to two others.**/ or die 14;
  s/- \*\*Which thing is singled out, and why\.\*\* Nothing here says where the exception comes from\./- **Which pairs are silent, and why.** Nothing here says where the exception comes from./ or die 15;
  s/\*\*What singles out the first thing\?\*\* A law that singles out nothing keeps an even start even/**What makes the first pair silent?** A law that singles out nothing keeps an even start even/ or die 16;
  s/`all_or_none`, `star`, `nothing_singled_out`, `places_join_three`\./`all_or_none`, `pairs_alike`, `star`, `nothing_singled_out`, `places_join_three`./ or die 17;
}
