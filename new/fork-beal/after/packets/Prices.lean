import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Data.Rat.Defs
namespace Prices
set_option autoImplicit false

-- Weak duality and substitution of matching moments for a finite dictionary of tests.
theorem transfer {X : Type} (A B : X → ℚ) (S : Finset X)
    (nonneg : ∀ i ∈ S, 0 ≤ A i)
    (total : ∑ i ∈ S, A i = 1)
    (marked : ∀ i ∈ S, 1 ≤ B i) (u : ℚ)
    (equalMoments : ∑ i ∈ S, A i * B i = u) : 1 ≤ u := by
  rw [← equalMoments, ← total]
  exact Finset.sum_le_sum fun i hi =>
    le_mul_of_one_le_right (nonneg i hi) (marked i hi)

theorem fracUpper (x y z : ℕ) (h : 2 ≤ x + y + z) :
    (1 : ℚ) ≤ ((x : ℚ) + y + z) / 2 := by
  have g : (2 : ℚ) ≤ (x : ℚ) + y + z := by exact_mod_cast h
  linarith

theorem fracOptimal (a b c d : ℚ) (empty : 0 ≤ a)
    (ab : 1 ≤ a+b+c) (ac : 1 ≤ a+b+d) (bc : 1 ≤ a+c+d) :
    15/64 ≤ a + 5/32 * (b+c+d) := by linarith

-- Optimizing the continuation separately for each child.
theorem policy (s t l r p q : ℕ) (hs : l+r ≤ s) (ht : p+q ≤ t) :
    min l p + min r q ≤ min s t := by omega

-- Sound propagation of local charges through state merging.
inductive Plan where
  | stop (realCost slots : ℕ)
  | branch (left right : Plan)
def Plan.safe : Plan → Prop
  | .stop x y => x ≤ y
  | .branch l r => l.safe ∧ r.safe
def Plan.weight (paid : Bool) : Plan → ℕ
  | .stop x y => if paid then y else x
  | .branch l r => l.weight paid + r.weight paid
theorem Plan.upper (p : Plan) (h : p.safe) : p.weight false ≤ p.weight true := by
  induction p with
  | stop x y => exact h
  | branch l r hl hr =>
    change l.safe ∧ r.safe at h
    exact Nat.add_le_add (hl h.1) (hr h.2)

#print axioms transfer
#print axioms fracUpper
#print axioms fracOptimal
#print axioms policy
#print axioms Plan.upper
end Prices

namespace Prices

-- Fill a hereditary upper bound up to any larger quota that fits.
theorem completeSplit {a b l r z : ℕ} (ha : a ≤ l) (hb : b ≤ r)
    (hz : a+b ≤ z) (fit : z ≤ l+r) :
    let x := min l (z-b)
    a ≤ x ∧ x ≤ l ∧ b ≤ z-x ∧ z-x ≤ r ∧ x+(z-x)=z := by
  dsimp
  omega

-- A cut of a dyadic initial segment pays at least half its fractional rate.
theorem rankGain {n p s t : ℕ} (h : n < 2*p)
    (rate : p ≤ t*(p-s)) :
    n < 2*t*(p-s) := by
  linarith

theorem telescope {lo mid hi : ℕ} (a : lo ≤ mid) (b : mid ≤ hi) :
    mid-lo + (hi-mid) = hi-lo := by omega

#print axioms completeSplit
#print axioms rankGain
#print axioms telescope
end Prices
