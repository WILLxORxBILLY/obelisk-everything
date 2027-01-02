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
namespace Descent
variable {V : Type} (C : Comparison V)
/-- The turn by a, applied to x + k, differs from its value at x by the turn of k (the turn is additive). -/
theorem T_add (a x k : V) : C.T a (C.add x k) = C.add (C.T a x) (C.T a k) := by
  unfold T
  rw [show C.B a (C.add x k) = xor (C.B a x) (C.B a k) by rw [C.B_symm, C.B_add_left, C.B_symm x, C.B_symm k]]
  cases C.B a x <;> cases C.B a k <;> simp only [Bool.xor_false, Bool.xor_true, Bool.not_false, Bool.not_true, if_true, if_false]
  · rfl
  · rw [C.add_assoc]
  · rw [C.add_assoc, C.add_comm a k, ← C.add_assoc]
  · rw [C.add_assoc, C.add_assoc, C.add_comm a (C.add k a), C.add_assoc, C.add_self, C.add_zero]
/-- **Descent of a turn** (Fork transcript F0131): for a subspace K (the variations a function cannot see), the turn
    by a respects the cosets of K, that is T_a(x + k) − T_a(x) ∈ K for every x and every k ∈ K, exactly when a ∈ K
    or a is silent to all of K. -/
theorem descends_iff (K : V → Prop) (h0 : K C.zero) (hadd : ∀ u v, K u → K v → K (C.add u v)) (a : V) :
    (∀ x k, K k → K (C.add (C.T a (C.add x k)) (C.T a x))) ↔ (K a ∨ ∀ k, K k → C.B a k = false) := by
  have diff : ∀ x k, C.add (C.T a (C.add x k)) (C.T a x) = C.T a k := by
    intro x k
    rw [T_add, C.add_comm (C.T a x) (C.T a k), C.add_assoc, C.add_self, C.add_zero]
  simp only [diff]
  constructor
  · intro h
    apply Classical.byContradiction; intro hno
    obtain ⟨hKa, hperp⟩ := not_or.mp hno
    obtain ⟨k, hk, hB⟩ := Classical.not_forall.mp hperp |> fun ⟨k, hk⟩ => ⟨k, by
      exact Classical.byContradiction fun h' => hk (fun hk' => absurd hk' h'), by
      apply Classical.byContradiction; intro hB'
      exact hk (fun _ => by cases hb : C.B a k <;> simp_all)⟩
    have hTk := h C.zero k hk
    unfold T at hTk
    have hB1 : C.B a k = true := by cases hb : C.B a k <;> simp_all
    rw [hB1] at hTk
    simp only [if_true] at hTk
    have := hadd _ _ hk hTk
    rw [← C.add_assoc, C.add_self, C.add_comm, C.add_zero] at this
    exact hKa this
  · intro h x k hk
    unfold T
    rcases h with hKa | hperp
    · cases C.B a k
      · exact hk
      · exact hadd _ _ hk hKa
    · rw [hperp k hk]; exact hk
end Descent
end Comparison
