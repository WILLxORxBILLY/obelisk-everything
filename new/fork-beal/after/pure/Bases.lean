import Mathlib.Data.Finset.Card
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Data.Fintype.Pigeonhole
set_option autoImplicit false
namespace Leakage
open Finset

/-- Disjoint complete batches for one answer cannot all spend an exception. -/
theorem safe {P I C : Type} [DecidableEq P] [Fintype I]
    (answerAt : P → C) (answer out : C)
    (batch : I → Finset P) (exceptions : Finset P) (zero : P → Prop)
    (few : exceptions.card < Fintype.card I)
    (apart : ∀ i j x, x ∈ batch i → x ∈ batch j → i = j)
    (same : ∀ i x, x ∈ batch i → answerAt x = out)
    (full : ∀ i, ∃ x ∈ batch i, ¬zero x)
    (relation : ∀ x, answerAt x = answer → x ∉ exceptions → zero x) :
    out ≠ answer := by
  intro h
  choose x hx hn using full
  have he : ∀ i, x i ∈ exceptions := by
    intro i
    by_contra H
    exact hn i (relation _ ((same i _ (hx i)).trans h) H)
  let f : I → ↥exceptions := fun i => ⟨x i,he i⟩
  have inj : Function.Injective f := by
    intro i j hij
    have eq : x i = x j := congrArg Subtype.val hij
    exact apart i j _ (hx i) (eq.symm ▸ hx j)
  have le := Fintype.card_le_of_injective f inj
  rw [Fintype.card_coe] at le
  omega

/-- Total capacity counts completed bases times dimension plus the active rank. -/
theorem finish {C : Type} [Fintype C] (size : C → ℕ) (bound : ℕ)
    (large : Fintype.card C * bound < ∑ c, size c) :
    ∃ c, bound < size c := by
  by_contra h
  have hh : ∀ c, size c ≤ bound := by intro c; by_contra hn; exact h ⟨c,by omega⟩
  have le := Finset.sum_le_sum (s := (univ : Finset C)) (fun i _ => hh i)
  rw [sum_const,card_univ] at le
  change (∑ c, size c) ≤ Fintype.card C * bound at le
  omega

/-- Enough live children at every step suffice to avoid all old probes. -/
theorem twoBranch (n : ℕ) (ways : ℕ → ℕ)
    (base : 0 < ways 0) (step : ∀ j, j < n → 2 * ways j ≤ ways (j+1)) :
    2^n ≤ ways n := by
  induction n with
  | zero => simp; omega
  | succ n ih =>
    have t := ih (fun j hj => step j (by omega))
    have s := step n (by omega)
    rw [Nat.pow_succ]
    omega

#print axioms safe
#print axioms finish
#print axioms twoBranch
end Leakage
