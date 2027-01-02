s/\bsays\b/tells/g;
s/told by what the facts tells of it/told by what the facts say of it/;
s/theorem going_undoes \[DecidableEq V\] \(F : Finset V\) \(p q : V\) : \(F\.filter fun f => act B \(p \+ q\) f ≠ f\) = F\.filter fun f => B \(p \+ q\) f = 1 := by.*?exact zero_ne_one h\n/theorem going_undoes [DecidableEq V] (sym : ∀ u v, B u v = B v u) (F : Finset V) (p q : V) : (F.filter fun f => act B (p + q) f ≠ f) = between B F p q := by
  refine filter_congr fun f _ => ?_
  rw [sym f (p + q), act]
  rcases bit (B (p + q) f) with h | h
  · rw [h, zero_smul, add_zero]; simp
  · rw [h, one_smul]
    refine ⟨fun _ => rfl, fun _ e => ?_⟩
    rw [add_right_eq_self] at e; rw [e, map_zero, LinearMap.zero_apply] at h; exact zero_ne_one h
/s or die 1;
s/end Far\n/\/-- **11. Written, and not all that follows.** If all that follows from the three facts is counted too, seven sure things in all, then every two places lie four apart, and nothing is near. -\/
theorem all_that_follows (c d : Fin 3 → Bool) (ne : c ≠ d) : (univ.filter fun s : Finset (Fin 3) => (s.filter fun i => c i ≠ d i).card % 2 = 1).card = 4 := by
  revert c d; decide
end Far\n/ or die 2;
s/(#print axioms Far\.the_cube_is_there\n)/$1#print axioms Far.all_that_follows\n/ or die 3;
