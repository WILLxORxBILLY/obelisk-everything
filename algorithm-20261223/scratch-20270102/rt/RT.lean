structure Comparison (V : Type) where
  add : V → V → V
  zero : V
  add_comm : ∀ x y, add x y = add y x
  add_assoc : ∀ x y z, add (add x y) z = add x (add y z)
  add_zero : ∀ x, add x zero = x
  add_self : ∀ x, add x x = zero
  B : V → V → Bool
  B_add_left : ∀ x y z, B (add x y) z = xor (B x z) (B y z)
  B_symm : ∀ x y, B x y = B y x
  B_self : ∀ x, B x x = false
namespace Comparison
variable {V : Type} (C : Comparison V)
def T (a x : V) : V := if C.B a x then C.add x a else x
namespace Restore
/-- One restoring turn (Beal transcript, lines 250 to 252): if B(x, z) = 1 and D = x + z, the turn by D sends z to x. -/
theorem restore_turn (x z : V) (h : C.B x z = true) : C.T (C.add x z) z = x := by
  unfold T
  rw [C.B_add_left, h, C.B_self]
  simp only [Bool.xor_false, if_true]
  rw [C.add_comm x z, ← C.add_assoc, C.add_self, C.add_comm, C.add_zero]
/-- And if the record did not change (D = 0), the turn does nothing. -/
theorem restore_noop (z : V) (hz : ∀ v, C.B C.zero v = false) : C.T C.zero z = z := by
  unfold T; rw [hz]; rfl
end Restore
end Comparison
