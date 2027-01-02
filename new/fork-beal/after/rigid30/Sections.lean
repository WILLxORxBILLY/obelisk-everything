import Std

namespace Section30
-- XOR is the specified binary addition. A row is shared across all planes through it.
theorem linear {V : Type} (add : V → V → V) (e : V → Bool)
    (zero : V) (base : e zero = false)
    (zl : ∀ x, add zero x = x) (zr : ∀ x, add x zero = x)
    (sq : ∀ x, add x x = zero)
    (even : ∀ x y, x ≠ zero → y ≠ zero → x ≠ y →
       (e x ^^ e y ^^ e (add x y)) = false) (x y : V) :
    e (add x y) = (e x ^^ e y) := by
  by_cases a : x = zero
  · simp [a,zl,base]
  by_cases b : y = zero
  · simp [b,zr,base]
  by_cases c : x = y
  · simp [c,sq,base]
  have w := even x y a b c
  cases i : e x <;> cases j : e y <;> cases k : e (add x y) <;> simp_all

-- Seven nonzero points numbered 1..7. Lines are the triples of XOR zero.
abbrev EmptyLine (a b c : Bool) := a = false ∧ b = false ∧ c = false
theorem kernelLine (a b c : Bool) :
    EmptyLine a b (a ^^ b) ∨ EmptyLine a c (a ^^ c) ∨
    EmptyLine b c (b ^^ c) ∨ EmptyLine a (b ^^ c) (a ^^ b ^^ c) ∨
    EmptyLine b (a ^^ c) (a ^^ b ^^ c) ∨ EmptyLine c (a ^^ b) (a ^^ b ^^ c) ∨
    EmptyLine (a ^^ b) (a ^^ c) (b ^^ c) := by
  cases a <;> cases b <;> cases c <;> decide

theorem rigid {P : Type} (rank : Nat) (bad : P → Bool)
    (bill : ∀ p, rank = if bad p then 4 else 3)
    (one : ∃ p, bad p = false) (p : P) : bad p = false := by
  obtain ⟨q,h⟩ := one
  have a := bill q
  have b := bill p
  cases w : bad p <;> simp_all

-- If two forced bits disagree, one position is the exceptional one.
theorem sides (a b : Bool) (h : (a ^^ b) = true) :
    (a = true ∧ b = false) ∨ (a = false ∧ b = true) := by
  cases a <;> cases b <;> simp_all

-- Terminal second difference at fixed earlier inputs, with affine corrections.
def gate (u v p a b x y : Bool) :=
  ((x ^^ u) && (y ^^ v)) ^^ p ^^ (x && a) ^^ (y && b)
theorem terminal (u v p a b : Bool) :
    (gate u v p a b false false ^^ gate u v p a b true false ^^
      gate u v p a b false true ^^ gate u v p a b true true) = true := by
  cases u <;> cases v <;> cases p <;> cases a <;> cases b <;> rfl
end Section30

#print axioms Section30.linear
#print axioms Section30.kernelLine
#print axioms Section30.rigid
#print axioms Section30.sides
#print axioms Section30.terminal
