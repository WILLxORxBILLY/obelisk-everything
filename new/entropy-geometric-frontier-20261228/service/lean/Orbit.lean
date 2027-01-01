import Terminal
import Mathlib.Data.Fintype.EquivFin
import Mathlib.Algebra.Order.BigOperators.Group.Finset

namespace Orbit
open Nine Paired Finset
set_option autoImplicit false
set_option maxHeartbeats 1800000
def beta (x : Grade) : Bool := par (x &&& 11)
def sig (x : Grade) : Bool := par (x &&& 15)
def c (x : Grade) : Nat := frequencies[x.toNat]?.getD 0
def balanced (x : Grade) : Nat := if beta x then 29 else 35
def charge (x : Grade) : Nat := c x - balanced x
def paid (x : Grade) : Nat :=
  charge x + if c x + 1 = balanced x ∨ c x = balanced x + 1 then 1 else 0
def words : List Grade := (List.range 16).map (BitVec.ofNat 8)

theorem invariant : words.all (fun x =>
    beta x == beta (x ^^^ 3) && sig x == sig (x ^^^ 3) &&
    c x + c (x ^^^ 3) == 2 * balanced x) = true := by decide
theorem repair : words.all (fun x =>
    c x + paid (x ^^^ 3) == balanced x + paid x &&
    decide (paid x ≤ c x) && paid x + paid (x ^^^ 3) == 3) = true := by decide
theorem costs : (words.map charge).sum = 16 ∧ (words.map paid).sum = 24 := by decide
theorem both : ∀ a b : Bool,
    (((words.filter fun x => beta x == a && sig x == b).map paid).sum = 6) := by decide
theorem inverse (x : Grade) (a : Bool) :
    ((if a then x ^^^ 3 else x) ^^^ (if a then 3 else 0)) = x := by
  cases a <;> simp [BitVec.xor_assoc]

-- A fixed conditional output on the interior forces factorization through input
-- counts. The final step uses reverse cycles with a single output.
variable {A : Type*} [Fintype A] [DecidableEq A]
theorem reverse_cycle (r : A → A → ℕ) (nonempty : ∀ i, 0 < ∑ j, r i j)
    (pre : ∀ j, ∃ i, ∀ k, k ≠ j → r i k = 0) :
    ∃ π : A ≃ A, ∀ i k, k ≠ π i → r i k = 0 := by
  classical
  choose s hs using pre
  have inject : Function.Injective s := by
    intro a b h
    by_contra hne
    have z : ∑ k, r (s a) k = 0 := by
      apply Finset.sum_eq_zero
      intro k _
      by_cases hk : k = a
      · rw [h]
        exact hs b k (hk.symm ▸ hne)
      · exact hs a k hk
    exact (Nat.ne_of_gt (nonempty (s a))) z
  let e := Equiv.ofBijective s ((Fintype.bijective_iff_injective_and_card s).2 ⟨inject,rfl⟩)
  refine ⟨e.symm, ?_⟩
  intro i k h
  have q : s (e.symm i) = i := e.apply_symm_apply i
  simpa only [q] using hs (e.symm i) k h

#print axioms invariant
#print axioms repair
#print axioms costs
#print axioms both
#print axioms inverse
#print axioms reverse_cycle
end Orbit
