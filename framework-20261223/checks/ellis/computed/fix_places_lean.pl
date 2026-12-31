# Turns Places.lean (b6b51c03) into the next one: perl -0pi fix_places_lean.pl Places.lean
my $new = <<'LEAN';
/-! ## After a review: closed nets -/
/-- **9. A closed ring** of n places needs a start of at least n - 2 items. So to close it saves two at most. -/
theorem ring (n : ℕ) (p : ℕ → V) (next : ∀ i j, i < n → j < n → B (p i) (p j) = if (j = i + 1 ∨ i = j + 1) ∨ (i = 0 ∧ j + 1 = n) ∨ (j = 0 ∧ i + 1 = n) then 1 else 0) (start : Finset V) (made : ∀ i < n, Made B start (p i)) : n - 2 ≤ start.card := by
  have := no_more B start (fun i : Fin (n - 2) => p (i + 1)) (fun i : Fin (n - 2) => p (i + 2)) (fun i : Fin (n - 2) => (i : ℕ)) (fun i => made _ (by have := i.2; omega)) (fun i => by
    rw [next _ _ (by have := i.2; omega) (by have := i.2; omega), if_pos]; left; left; rfl) (fun i j ne le => by
    have a : (j : ℕ) ≠ i := fun e => ne (Fin.ext e); have b : (j : ℕ) ≤ i := le; have c := i.2; have d := j.2
    rw [next _ _ (by omega) (by omega), if_neg]; omega)
  simpa using this
end Places
LEAN
s{end Places\n}{$new};
s{\z}{#print axioms Places.ring\n};
