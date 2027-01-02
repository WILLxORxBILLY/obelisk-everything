-- the hypotheses `Laws` of TraceReading.lean are met by the smallest frame (one other pair), so the theorems are not empty
def add (u v : Fin 4) : Fin 4 := ⟨(u.val ^^^ v.val) % 4, Nat.mod_lt _ (by decide)⟩
def B (u v : Fin 4) : Bool := u != 0 && v != 0 && u != v
example : (∀ x y z, add (add x y) z = add x (add y z)) ∧ (∀ x y, add x y = add y x) ∧ (∀ x, add x x = 0) ∧ (∀ x, add x 0 = x) ∧
  (∀ x y z, B x (add y z) = xor (B x y) (B x z)) ∧ (∀ x y, B x y = B y x) ∧ (∀ x, B x x = false) ∧ B 1 2 = true := by decide
