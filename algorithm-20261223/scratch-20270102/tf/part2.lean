
/-! ## 46. The Production Forcing Theorem (DICTIONARY.md row 14: "Jacobi-unique positive production",
    F(x, y) = B(x, y)·(x + y), "128 → 56 → 1"). Part 1: produce cancels cyclically and respects every turn. -/
namespace Comparison
variable {V : Type} (C : Comparison V)
theorem sm_true (a : V) : C.sm true a = a := rfl
theorem sm_false (a : V) : C.sm false a = C.zero := rfl
/-- produce(x, y) = B(x, y)·(x + y). -/
def prod (x y : V) : V := C.sm (C.B x y) (C.add x y)
theorem T_by_zero (v : V) : C.T C.zero v = v := by unfold T; rw [C.B_zero_left]; rfl
theorem T_sm (a v : V) (b : Bool) : C.T a (C.sm b v) = C.sm b (C.T a v) := by
  cases b
  · exact C.T_zero a
  · rfl
/-- produce respects every turn. -/
theorem prod_turn (a x y : V) : C.prod (C.T a x) (C.T a y) = C.T a (C.prod x y) := by
  unfold prod; rw [C.T_preserves_B, ← C.T_linear, C.T_sm]
theorem add_three (u v w : V) : C.add (C.add u v) w = C.add u (C.add v w) := C.add_assoc u v w
/-- Cyclic cancellation: produce(produce(x, y), z) + produce(produce(y, z), x) + produce(produce(z, x), y) = 0. -/
theorem prod_jacobi (x y z : V) :
    C.add (C.add (C.prod (C.prod x y) z) (C.prod (C.prod y z) x)) (C.prod (C.prod z x) y) = C.zero := by
  -- each term is B-coefficient times x + y + z
  let s := C.add (C.add x y) z
  have term : ∀ (u v w : V), C.add (C.add u v) w = s ∨ True → C.prod (C.prod u v) w =
      C.sm (C.B u v && xor (C.B u w) (C.B v w)) (C.add (C.add u v) w) := by
    intro u v w _
    unfold prod
    cases h : C.B u v
    · show C.sm (C.B C.zero w) (C.add C.zero w) = C.zero
      rw [C.B_zero_left]; rfl
    · show C.sm (C.B (C.add u v) w) (C.add (C.add u v) w) = _
      rw [C.B_add_left]; rfl
  rw [term x y z (Or.inr trivial), term y z x (Or.inr trivial), term z x y (Or.inr trivial)]
  have e1 : C.add (C.add y z) x = s := by
    show C.add (C.add y z) x = C.add (C.add x y) z
    rw [C.add_comm (C.add y z) x, ← C.add_assoc]
  have e2 : C.add (C.add z x) y = s := by
    show C.add (C.add z x) y = C.add (C.add x y) z
    rw [C.add_assoc, C.add_comm x y, C.add_comm z, C.add_assoc]
  rw [e1, e2]
  rw [C.B_symm y x, C.B_symm z y, C.B_symm x z]
  generalize C.B x y = p; generalize C.B y z = q; generalize C.B z x = r
  cases p <;> cases q <;> cases r <;>
    simp only [Bool.and_false, Bool.and_true, Bool.xor_false, Bool.xor_true, Bool.not_false, Bool.not_true,
      Bool.false_and, Bool.true_and, sm_true, sm_false] <;>
    simp only [C.add_zero, C.zero_add', C.add_self]
end Comparison
