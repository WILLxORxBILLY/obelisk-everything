s/end Far\n/\/-- **12. Four axes.** Count only made facts. Of a full set four are made, and together they are nothing, so each place is at an even number of them (the Finster session). If they tell eight places apart, each place has just one opposite, four facts away, and six near ones, two facts away. So the eight lie on four axes. -\/
theorem four_axes (tells : Fin 8 → Fin 4 → Bool) (told : Function.Injective tells) (even : ∀ p, (univ.filter fun i => tells p i = true).card % 2 = 0) (p : Fin 8) : (univ.filter fun q => (univ.filter fun i => tells p i ≠ tells q i).card = 4).card = 1 ∧ (univ.filter fun q => (univ.filter fun i => tells p i ≠ tells q i).card = 2).card = 6 := by
  let E : Finset (Fin 4 → Bool) := univ.filter fun c => (univ.filter fun i => c i = true).card % 2 = 0
  have img : univ.map ⟨tells, told⟩ = E := eq_of_subset_of_card_le (fun c hc => by
    obtain ⟨q, -, rfl⟩ := mem_map.1 hc; exact mem_filter.2 ⟨mem_univ _, even q⟩) (by rw [card_map]; decide)
  have move : ∀ n : ℕ, (univ.filter fun q => (univ.filter fun i => tells p i ≠ tells q i).card = n).card = (E.filter fun c => (univ.filter fun i => tells p i ≠ c i).card = n).card := fun n => by
    rw [← img, ← card_map ⟨tells, told⟩]; congr 1; ext c
    simp only [mem_map, mem_filter, mem_univ, true_and, Function.Embedding.coeFn_mk]
    constructor
    · rintro ⟨q, hq, rfl⟩; exact ⟨⟨q, rfl⟩, hq⟩
    · rintro ⟨⟨q, rfl⟩, hq⟩; exact ⟨q, hq, rfl⟩
  rw [move, move]
  have hp : tells p ∈ E := mem_filter.2 ⟨mem_univ _, even p⟩
  generalize tells p = c at hp; revert c; decide
end Far\n/ or die 1;
s/(#print axioms Far\.all_that_follows\n)/$1#print axioms Far.four_axes\n/ or die 2;
