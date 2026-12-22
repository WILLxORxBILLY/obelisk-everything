import Mathlib
namespace Cost
open Finset
variable {I J Q : Type} [Fintype I] [Fintype J] [DecidableEq I] [DecidableEq J]
    [AddCommGroup Q]

/-- Expansions in the two independent classes give injective quotient labels.
A compatible branch pair has sum zero there. -/
theorem matching (x : I → Q) (y : J → Q)
    (hx : Function.Injective x) (hy : Function.Injective y)
    (R : Finset (I × J)) (hits : ∀ p ∈ R, x p.1 + y p.2 = 0)
    (a : I → ℝ) (b : J → ℝ)
    (ha : ∑ i, a i ^ 2 = 1) (hb : ∑ j, b j ^ 2 = 1) :
    ∑ p ∈ R, a p.1 * b p.2 ≤ 1 := by
  have left : Set.InjOn (fun p : I × J => p.1) R := by
    intro p hp q hq e
    change p.1 = q.1 at e
    have l := hits p hp
    rw [e] at l
    exact Prod.ext e (hy (add_left_cancel (l.trans (hits q hq).symm)))
  have right : Set.InjOn (fun p : I × J => p.2) R := by
    intro p hp q hq e
    change p.2 = q.2 at e
    have l := hits p hp
    rw [e] at l
    exact Prod.ext (hx (add_right_cancel (l.trans (hits q hq).symm))) e
  have f : ∑ p ∈ R, a p.1 ^ 2 ≤ 1 := by
    rw [← ha, ← sum_image (f := fun i => a i ^ 2) left]
    exact sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun i _ _ => sq_nonneg _)
  have g : ∑ p ∈ R, b p.2 ^ 2 ≤ 1 := by
    rw [← hb, ← sum_image (f := fun j => b j ^ 2) right]
    exact sum_le_sum_of_subset_of_nonneg (subset_univ _) (fun j _ _ => sq_nonneg _)
  have h : ∑ p ∈ R, 2 * (a p.1 * b p.2) ≤ ∑ p ∈ R, (a p.1 ^ 2 + b p.2 ^ 2) := by
    apply sum_le_sum
    intro p _
    nlinarith [sq_nonneg (a p.1 - b p.2)]
  rw [← mul_sum,sum_add_distrib] at h
  linarith

/-- A branch supported on one translate of the peeled span cannot hit
both target labels. -/
theorem oneHit {V : Type} [AddCommGroup V] (T : AddSubgroup V) (v z : V)
    (hv : v ∉ T) (left : (0 : V) - z ∈ T) (right : v-z ∈ T) : False := by
  have h := T.sub_mem right left
  exact hv (by simpa using h)
#print axioms matching
#print axioms oneHit
end Cost
