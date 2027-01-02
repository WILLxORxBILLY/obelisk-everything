import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
/-! # A thing that touches the border of a region. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 482)
A net of points and links. f is no link: it is other to just the links that have one end in the region S and one outside.
1. `crossings`   a closed way crosses the border an even number of times. So f is silent to each ring as a whole, and turns no ring sign. A link is the case of a region of two points.
2. `same_colour` let the points be coloured with two colours so that each link joins two of different colour. A way from one point to another of the same colour has an even number of links. So f and the links of such a way are an odd number of things: where all points of S have one colour, there is no even ring that f is in. -/
open Finset
namespace Region
theorem crossings {P : Type*} [DecidableEq P] {n : ℕ} [NeZero n] (p : ZMod n → P) (S : Finset P) : ∑ i, (if p i ∈ S ↔ p (i + 1) ∈ S then (0 : ZMod 2) else 1) = 0 := by
  let c : P → ZMod 2 := fun q => if q ∈ S then 1 else 0
  have two : (1 : ZMod 2) + 1 = 0 := rfl
  have e : ∀ i, (if p i ∈ S ↔ p (i + 1) ∈ S then (0 : ZMod 2) else 1) = c (p i) + c (p (i + 1)) := fun i => by
    by_cases h : p i ∈ S <;> by_cases k : p (i + 1) ∈ S <;> simp [c, h, k, two]
  rw [sum_congr rfl fun i _ => e i, sum_add_distrib]
  have all : ∑ i, c (p (i + 1)) = ∑ i, c (p i) := Equiv.sum_comp (Equiv.addRight (1 : ZMod n)) fun i => c (p i)
  rw [all, ← two_mul, show (2 : ZMod 2) = 0 from rfl, zero_mul]
theorem same_colour {P : Type*} (colour : P → ZMod 2) (p : ℕ → P) (k : ℕ) (way : ∀ i < k, colour (p (i + 1)) = colour (p i) + 1) (same : colour (p 0) = colour (p k)) : Even k ∧ ¬ Even (k + 1) := by
  have h : ∀ j ≤ k, colour (p j) = colour (p 0) + j := fun j => by
    induction j with
    | zero => simp
    | succ j ih => intro hj; rw [way j hj, ih (Nat.le_of_succ_le hj)]; push_cast; ring
  have z : (k : ZMod 2) = 0 := by have := h k le_rfl; rw [← same] at this; simpa using this.symm
  have ev : Even k := (ZMod.eq_zero_iff_even).1 z
  exact ⟨ev, by rw [Nat.even_add_one]; exact not_not.2 ev⟩
end Region
#print axioms Region.crossings
#print axioms Region.same_colour
