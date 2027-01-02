namespace ObeliskChain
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
theorem B_add_right (x y z : V) : C.B z (C.add x y) = xor (C.B z x) (C.B z y) := by
  rw [C.B_symm, C.B_add_left, C.B_symm x, C.B_symm y]
theorem T_invol (a x : V) : C.T a (C.T a x) = x := by
  unfold T
  cases h : C.B a x
  · simp [h]
  · have : C.B a (C.add x a) = true := by rw [B_add_right, h, C.B_self]; rfl
    simp [this, C.add_assoc, C.add_self, C.add_zero]
end Comparison

theorem Comparison.silent_commute {V : Type} (C : Comparison V) (a x y : V) (h : C.B a x = false) : C.T a (C.T x y) = C.T x (C.T a y) := by
  sorry
/-! Row 106 (Jan 1 2027): the native turn of a positive parent pair, for every comparison structure. -/
namespace Comparison
variable {V : Type} (C : Comparison V)
theorem zero_add' (x : V) : C.add C.zero x = x := by rw [C.add_comm, C.add_zero]
/-- the turn by the sum of two positive parents exchanges them -/
theorem pair_turn_swap (p q : V) (h : C.B p q = true) : C.T (C.add p q) p = q ∧ C.T (C.add p q) q = p := by
  constructor
  · unfold T
    rw [C.B_add_left, C.B_self, C.B_symm q p, h]
    simp only [Bool.false_xor, if_true]
    rw [← C.add_assoc, C.add_self, zero_add']
  · unfold T
    rw [C.B_add_left, h, C.B_self]
    simp only [Bool.xor_false, if_true]
    rw [C.add_comm p q, ← C.add_assoc, C.add_self, zero_add']
/-- and fixes every profile that compares equally with both -/
theorem pair_turn_fix (p q r : V) (h : C.B p r = C.B q r) : C.T (C.add p q) r = r := by
  unfold T; rw [C.B_add_left, h]; simp
/-- two contacts whose cross comparisons have even parity commute natively, from every start -/
theorem even_cross_commute (p q r s x : V)
    (hpar : xor (xor (C.B p r) (C.B p s)) (xor (C.B q r) (C.B q s)) = false) :
    C.T (C.add p q) (C.T (C.add r s) x) = C.T (C.add r s) (C.T (C.add p q) x) := by
  apply C.silent_commute
  rw [C.B_add_left, C.B_add_right, C.B_add_right]
  have : xor (xor (C.B p r) (C.B p s)) (xor (C.B q r) (C.B q s)) = xor (xor (C.B p r) (C.B p s)) (xor (C.B q r) (C.B q s)) := rfl
  revert hpar; cases C.B p r <;> cases C.B p s <;> cases C.B q r <;> cases C.B q s <;> simp
/-- in particular, disjoint contacts with all four cross comparisons 1 (the cover's coordinate-disjoint witness, whose
literal lifts anticommute by row 99) give the same native state in either order -/
theorem disjoint_contacts_same_state (p q r s x : V) (h1 : C.B p r = true) (h2 : C.B p s = true)
    (h3 : C.B q r = true) (h4 : C.B q s = true) :
    C.T (C.add p q) (C.T (C.add r s) x) = C.T (C.add r s) (C.T (C.add p q) x) :=
  C.even_cross_commute p q r s x (by rw [h1, h2, h3, h4]; rfl)
end Comparison
end ObeliskChain
#print axioms ObeliskChain.Comparison.pair_turn_swap
#print axioms ObeliskChain.Comparison.pair_turn_fix
#print axioms ObeliskChain.Comparison.even_cross_commute
#print axioms ObeliskChain.Comparison.disjoint_contacts_same_state
