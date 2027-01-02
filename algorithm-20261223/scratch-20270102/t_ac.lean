structure S (V : Type) where
  add : V → V → V
  add_assoc : ∀ x y z, add (add x y) z = add x (add y z)
  add_comm : ∀ x y, add x y = add y x
example {V : Type} (C : S V) (a b c d : V) : C.add (C.add a b) (C.add c d) = C.add d (C.add (C.add b c) a) := by
  have : Std.Associative C.add := ⟨C.add_assoc⟩
  have : Std.Commutative C.add := ⟨C.add_comm⟩
  ac_rfl
