if ($ARGV =~ /awk/) {
  s/# 17 to 21: where is the thing c\? It is other to r and to t only\. 22: and it is r t\./# 17 to 21: where is the thing c? It is other to s and to t only. 22: and it is s t./ or die 1;
  s/nil\(other\("c", Q\[2\]\)\); one\(other\("c", Q\[3\]\)\); nil\(other\("c", Q\[4\]\)\)/nil(other("c", Q[2])); nil(other("c", Q[3])); one(other("c", Q[4]))/ or die 2;
  s/same\("other\(" sum\(Q\[3\]\) ", " sum\(Q\[5\]\) "\)", "c"\)/same("other(" sum(Q[4]) ", " sum(Q[5]) ")", "c")/ or die 3;
} else {
  s/end meanings\n/\/-- **12. Who writes goes to no place.** An act of four places: c is what p and three others are together. It takes p to the three others together, and that is no place. (The Finster session's `goes_to_no_place`, by another proof.) -\/
theorem who_writes_goes_to_no_place [DecidableEq V] (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (P : Finset V) (h : IsPlaces B P) (A : Finset V) (hA : A ⊆ P) (four : A.card = 4) (p : V) (hp : p ∈ A) : act B (∑ x ∈ A, x) p = ∑ x ∈ A.erase p, x ∧ ∑ x ∈ A.erase p, x ∉ P := by
  have o : B (∑ x ∈ A, x) p = 1 := by rw [sym, ask B P self h.other A hA p (hA hp), four, if_pos hp]; decide
  have e : p + ∑ x ∈ A, x = ∑ x ∈ A.erase p, x := by rw [← sum_erase_add A _ hp, add_comm, add_assoc]; rw [twice, add_zero]
  refine ⟨by rw [act, o, one_smul, e], fun q => ?_⟩
  set z := ∑ x ∈ A.erase p, x with hz
  have three : (A.erase p).card = 3 := by rw [card_erase_of_mem hp, four]
  have sub : A.erase p ⊆ P := (erase_subset _ _).trans hA
  have k := ask B P self h.other (A.erase p) sub
  have inA : z ∈ A.erase p := by
    have := k z q; rw [← hz, self, three] at this
    by_contra no; rw [if_neg no] at this; exact absurd this (by decide)
  obtain ⟨y, hy⟩ : ((A.erase p).erase z).Nonempty := card_pos.1 (by rw [card_erase_of_mem inA, three]; norm_num)
  obtain ⟨n, hy⟩ := mem_erase.1 hy
  have a := k y (sub hy)
  rw [← hz, h.other y (sub hy) z q n, three, if_pos hy] at a; exact absurd a (by decide)
end meanings\n/ or die 4;
  s/\/-- \*\*11\. Two cells/\/-- **13. From links alone no record.** A link that is other to three links, of which no two share a place: there is none. So where all acts are links, nothing has the three sides of a record. (The Finster session's `no_three_sides`, and run 94.) Five places are enough, since each of the three has one place of the link. -\/
theorem no_record_from_links : (links.all fun m => links.all fun a => links.all fun b => links.all fun c => !(share m a && share m b && share m c) || share a b || share a c || share b c || a == b || a == c || b == c) = true := by decide +kernel\n\/-- **11. Two cells/ or die 5;
  s/(#print axioms Where\.six_places\n)/$1#print axioms Where.who_writes_goes_to_no_place\n#print axioms Where.no_record_from_links\n/ or die 6;
}
