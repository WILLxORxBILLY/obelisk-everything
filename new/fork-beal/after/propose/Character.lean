import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
set_option autoImplicit false
namespace Proposal.Character
open Finset

def sign (x : Bool) : ℤ := if x then -1 else 1

/-- Every affine perturbation of one binary product has sign sum ±2. -/
theorem onePair : ∀ a b c : Bool,
    let f := fun x y : Bool => sign ((x && y) ^^ (x && a) ^^ (y && b) ^^ c)
    let z := f false false + f false true + f true false + f true true
    z = 2 ∨ z = -2 := by decide

/-- Unnormalized Walsh expansion on a list of checks at one tape. -/
def expansion : List Bool → ℤ
  | [] => 1
  | x::xs => expansion xs + sign x * expansion xs

theorem indicator (s : List Bool) :
    expansion s = if s.all (!·) then 2^s.length else 0 := by
  induction s with
  | nil => rfl
  | cons x xs ih =>
    cases x <;> cases h : xs.all (!·) <;>
      simp [expansion,ih,sign,h,pow_succ]; ring

/-- Total of the majorants for the subsets of k pivot checks.
    Each additional chosen pivot contributes at most one half. -/
def cap : ℕ → ℕ
  | 0 => 1
  | n+1 => 2*cap n + cap n

theorem capPow (k : ℕ) : cap k = 3^k := by
  induction k with
  | zero => rfl
  | succ k ih => rw [cap,ih,pow_succ]; omega

/-- Sum the per-character inequalities. Each beta is in units with
    denominator 2^k, counting the characters with multiplicity. -/
theorem aggregate {I : Type} [Fintype I] (k : ℕ) (live all : ℕ)
    (coef : I → ℤ) (beta : I → ℕ)
    (expand : ∑ i, coef i = (2:ℤ)^k * live)
    (bound : ∀ i, (2:ℤ)^k * coef i ≤ (all:ℤ) * beta i)
    (total : ∑ i, beta i = cap k) :
    4^k * live ≤ 3^k * all := by
  have h := sum_le_sum (s := univ) (fun i _ => bound i)
  rw [← mul_sum, ← mul_sum,expand, ← Nat.cast_sum,total,capPow,← mul_assoc,← mul_pow] at h
  rw [mul_comm (3^k) all]
  norm_num at h
  exact_mod_cast h

#print axioms onePair
#print axioms indicator
#print axioms capPow
#print axioms aggregate
end Proposal.Character
