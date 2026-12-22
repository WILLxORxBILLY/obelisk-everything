import Obelisk
namespace SignOrbit
-- p is the number of lost symmetry bits, q is the block-size exponent.
theorem invisible (r b k p q : Nat) (large : b + k ≤ r)
    (orbit : r ≤ p + q) (budget : q ≤ k) : b ≤ p := by
  have h : b + k ≤ p + k := Nat.le_trans large
    (Nat.le_trans orbit (Nat.add_le_add_left budget p))
  exact Nat.le_of_add_le_add_right h

theorem reveal (r b k : Nat) (hb : 0 < b) (small : r < b + k) :
    ∃ p q : Nat, p + q = r ∧ p < b ∧ q ≤ k := by
  cases Nat.le_total r k with
  | inl h => exact ⟨0,r,Nat.zero_add _,hb,h⟩
  | inr h =>
    have hp : r-k < b := by
      apply Nat.lt_of_add_lt_add_right
      rw [Nat.sub_add_cancel h]
      exact small
    exact ⟨r-k,k,Nat.sub_add_cancel h,hp,Nat.le_refl _⟩

theorem noDecode {X R : Type} (read : X → R) (goal : X → Bool)
    (x y : X) (same : read x = read y) (diff : goal x ≠ goal y) :
    ¬ ∃ d : {a // ∃ z, read z = a} → Bool, ∀ z, d ⟨read z,z,rfl⟩ = goal z := by
  intro h
  exact diff ((Obelisk.recovery_iff_constant_on_fibres read goal).mp h x y same)
#print axioms invisible
#print axioms reveal
#print axioms noDecode
end SignOrbit
