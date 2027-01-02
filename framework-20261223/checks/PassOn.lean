import Mathlib.Combinatorics.SimpleGraph.Path
import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Data.Real.Basic
import Mathlib.Order.Fin.Basic
import Mathlib.Tactic
/-! # What is passed on from link to link. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 522)
Each place x of a net has a number u x. Two places that are linked pass something on: h (u y - u x) goes to x. So a link reads its own two ends only (P2). What the one gets the other gives: h (-d) = - h d.
1. `flat`      a finite net that hangs together, where at each place as much comes as goes, and h has the sign of the difference: then u is the same everywhere. So a slope needs a place where that is not so, a source.
2. `border`    what goes into a region in all is what goes over the links of its border. What is passed on inside goes out.
3. `same_for_all_borders`  so if there is nothing but one source in it, as much goes over the border of each region round it, however large. -/
open Finset
namespace PassOn
variable {V : Type*} [Fintype V] [DecidableEq V]
/-- what comes to x over all its links -/
def comes (G : SimpleGraph V) [DecidableRel G.Adj] (h : ℝ → ℝ) (u : V → ℝ) (x : V) : ℝ := ∑ y, if G.Adj x y then h (u y - u x) else 0
omit [DecidableEq V] in
theorem flat (G : SimpleGraph V) [DecidableRel G.Adj] (one : G.Connected) (h : ℝ → ℝ) (zero : h 0 = 0) (down : ∀ d < 0, h d < 0) (u : V → ℝ) (rest : ∀ x, comes G h u x = 0) : ∀ x y, u x = u y := by
  haveI := one.nonempty
  obtain ⟨t, ht⟩ := Finite.exists_max u
  have next : ∀ x, u x = u t → ∀ y, G.Adj x y → u y = u t := fun x hx y a => by
    have le : ∀ z ∈ univ, (if G.Adj x z then h (u z - u x) else 0) ≤ 0 := fun z _ => by
      split_ifs
      · rcases (show u z - u x ≤ 0 by linarith [ht z]).lt_or_eq with l | e
        · exact (down _ l).le
        · rw [e, zero]
      · exact le_rfl
    have := (sum_eq_zero_iff_of_nonpos le).1 (rest x) y (mem_univ y)
    rw [if_pos a] at this
    by_contra ne
    have : u y - u x < 0 := by rw [hx]; exact sub_neg.2 (lt_of_le_of_ne (ht y) ne)
    linarith [down _ this]
  have along : ∀ {p q : V}, G.Walk p q → u p = u t → u q = u t := fun w => by
    induction w with
    | nil => exact id
    | cons a _ ih => exact fun hp => ih (next _ hp _ a)
  have all : ∀ x, u x = u t := fun x => by
    obtain ⟨w⟩ := one.preconnected t x
    exact along w rfl
  exact fun x y => (all x).trans (all y).symm
theorem border (G : SimpleGraph V) [DecidableRel G.Adj] (h : ℝ → ℝ) (odd : ∀ d, h (-d) = -h d) (u : V → ℝ) (S : Finset V) :
    ∑ x ∈ S, comes G h u x = ∑ x ∈ S, ∑ y ∈ Sᶜ, if G.Adj x y then h (u y - u x) else 0 := by
  have inside : ∑ x ∈ S, ∑ y ∈ S, (if G.Adj x y then h (u y - u x) else 0) = 0 := by
    have swap : ∑ x ∈ S, ∑ y ∈ S, (if G.Adj x y then h (u y - u x) else 0) = -∑ x ∈ S, ∑ y ∈ S, (if G.Adj x y then h (u y - u x) else 0) := by
      conv_lhs => rw [sum_comm]
      rw [← sum_neg_distrib]
      refine sum_congr rfl fun x _ => ?_
      rw [← sum_neg_distrib]
      refine sum_congr rfl fun y _ => ?_
      by_cases a : G.Adj x y
      · rw [if_pos a, if_pos a.symm, ← odd, neg_sub]
      · rw [if_neg a, if_neg fun b => a b.symm, neg_zero]
    linarith
  have split : ∀ x, comes G h u x = (∑ y ∈ S, if G.Adj x y then h (u y - u x) else 0) + ∑ y ∈ Sᶜ, if G.Adj x y then h (u y - u x) else 0 := fun x => (sum_add_sum_compl S _).symm
  rw [sum_congr rfl fun x _ => split x, sum_add_distrib, inside, zero_add]
theorem same_for_all_borders (G : SimpleGraph V) [DecidableRel G.Adj] (h : ℝ → ℝ) (odd : ∀ d, h (-d) = -h d) (u : V → ℝ) (o : V) (S : Finset V) (ho : o ∈ S) (rest : ∀ x ∈ S, x ≠ o → comes G h u x = 0) :
    ∑ x ∈ S, ∑ y ∈ Sᶜ, (if G.Adj x y then h (u y - u x) else 0) = comes G h u o := by
  rw [← border G h odd u S]; exact sum_eq_single_of_mem o ho rest
end PassOn
#print axioms PassOn.flat
#print axioms PassOn.border
#print axioms PassOn.same_for_all_borders
