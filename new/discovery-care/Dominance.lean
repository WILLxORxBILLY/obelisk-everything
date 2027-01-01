import Std
namespace Capacity
variable {K : Type} (p : Nat → K → K → Nat) (a b : K) (N : Nat)

/-- Nonnegative continuation preserves a componentwise row inequality. -/
theorem propagate
    (step : ∀ n x y, (∀ z, p n x z ≤ p n y z) → ∀ z, p (n+1) x z ≤ p (n+1) y z)
    (base : ∀ x, x ≠ b → ∀ z, p N x z ≤ p N a z)
    (t : Nat) : ∀ x, x ≠ b → ∀ z, p (N+t) x z ≤ p (N+t) a z := by
  induction t with
  | zero => exact base
  | succ t ih => intro x hx; exact step (N+t) x a (ih x hx)

/-- Given the branch symmetry, the diagonal is worst for every horizon. -/
theorem worst
    (step : ∀ n x y, (∀ z, p n x z ≤ p n y z) → ∀ z, p (n+1) x z ≤ p (n+1) y z)
    (base : ∀ x, x ≠ b → ∀ z, p N x z ≤ p N a z)
    (early : ∀ n, n < N → ∀ x y, p n x y ≤ p n a a)
    (rev : ∀ n x y, p n x y = p n y x)
    (mirror : ∀ n, p n b b = p n a a)
    (reflect : ∀ n, p n a b ≤ p n a a)
    (n : Nat) (x y : K) : p n x y ≤ p n a a := by
  by_cases h : n < N
  · exact early n h x y
  have dom : ∀ u, u ≠ b → ∀ z, p n u z ≤ p n a z := by
    have D := propagate p a b N step base (n-N)
    rwa [Nat.add_sub_of_le (Nat.le_of_not_gt h)] at D
  by_cases hx : x = b
  · subst x
    by_cases hy : y = b
    · subst y; exact Nat.le_of_eq (mirror n)
    · rw [rev]; exact Nat.le_trans (dom y hy b) (reflect n)
  · apply Nat.le_trans (dom x hx y)
    by_cases hy : y = b
    · subst y; exact reflect n
    · rw [rev]; exact dom y hy a
end Capacity
#print axioms Capacity.propagate
#print axioms Capacity.worst
