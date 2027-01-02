/- which of the three does "x with y, x with z, x with [y, z]" need? o: any comparison with one bit for an answer that adds up on its second side. Not asked: the same both ways, or nothing other to itself. -/
theorem only_two {T : Type} (two : T → T → T) (o : T → T → Bool) (adds : ∀ x y z, o x (two y z) = xor (o x y) (o x z)) (x y z : T) : ¬ (o x y = true ∧ o x z = true ∧ o x (two y z) = true) := fun ⟨a, b, c⟩ => by
  rw [adds, a, b] at c; cases c
/- and twins: here "nothing other to itself" is needed. Without it: every thing other to every start thing, adding up; then [u, v] can be other to [v, u]. -/
theorem twins_need_it : ∃ b : Bool → Bool → Bool, (∀ i j, b i j = b j i) ∧ b true true = true ∧
    (xor (xor (b true false) (b true true)) (xor (b false false) (b false true))) = true := ⟨fun i j => i && j, by decide, rfl, rfl⟩
#print axioms only_two
#print axioms twins_need_it
