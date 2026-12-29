import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

/-! An atom bound from matching moments. The combinatorial application
uses X = kernel size of a difference, roots = small kernel sizes of the
allowed parity. The moment hypotheses are statements about finite sums. -/
set_option autoImplicit false
open Finset
namespace MomentTest

def test : List ℝ → ℝ → ℝ
  | [], _ => 1
  | a::l, x => (x-a) * test l x

theorem test_sign (l : List ℝ) (x : ℝ)
    (allowed : x ∈ l ∨ ∀ a ∈ l, a ≤ x) : 0 ≤ test l x := by
  rcases allowed with h|h
  · suffices test l x = 0 by exact le_of_eq this.symm
    induction l with
    | nil => simp at h
    | cons a l ih =>
      rcases List.mem_cons.mp h with p|p
      · simp [test,p]
      · simp [test,ih p]
  · induction l with
    | nil => simp [test]
    | cons a l ih =>
      exact mul_nonneg (sub_nonneg.mpr (h a (by simp)))
        (ih fun b hb => h b (by simp [hb]))

variable {I : Type} [Fintype I]
def weighted (p X : I → ℝ) (l : List ℝ) (k : ℕ) : ℝ :=
  ∑ i, p i * X i ^ k * test l (X i)

theorem recurrence (p X : I → ℝ) (l : List ℝ) (k : ℕ) (a : ℝ) :
    weighted p X (a::l) k = weighted p X l (k+1) - a * weighted p X l k := by
  unfold weighted
  rw [Finset.mul_sum,← Finset.sum_sub_distrib]
  apply Finset.sum_congr rfl
  intro i _
  rw [test,pow_succ]
  ring

theorem match_test (p q X : I → ℝ) (l : List ℝ) (k : ℕ)
    (moments : ∀ r ≤ k+l.length, (∑ i, p i * X i^r) = ∑ i, q i * X i^r) :
    weighted p X l k = weighted q X l k := by
  induction l generalizing k with
  | nil => simpa [weighted,test] using moments k (by simp)
  | cons a l ih =>
    rw [recurrence,recurrence,ih (k+1) (fun r h => moments r (by simp; omega)),
        ih k (fun r h => moments r (by simp; omega))]

theorem atom (p q X : I → ℝ) (l : List ℝ) (a : I)
    (pos : ∀ i, 0 ≤ p i)
    (allowed : ∀ i, X i ∈ l ∨ ∀ r ∈ l, r ≤ X i)
    (top : 0 < test l (X a))
    (matchMoments : ∀ r ≤ l.length, (∑ i, p i * X i ^ r) = ∑ i, q i * X i ^ r)
    (witness : ∀ i, i ≠ a → q i * test l (X i) = 0) :
    p a ≤ q a := by
  have eq : (∑ i, p i * test l (X i)) = ∑ i, q i * test l (X i) := by
    simpa [weighted] using match_test p q X l 0 (by simpa using matchMoments)
  have out : (∑ i, q i * test l (X i)) = q a * test l (X a) :=
    sum_eq_single_of_mem a (mem_univ a) fun i _ h => witness i h
  have small : p a * test l (X a) ≤ ∑ i, p i * test l (X i) :=
    single_le_sum (f := fun i => p i * test l (X i))
      (fun i _ => mul_nonneg (pos i) (test_sign l _ (allowed i))) (mem_univ a)
  rw [eq,out] at small
  exact le_of_mul_le_mul_right small top

#print axioms test_sign
#print axioms recurrence
#print axioms match_test
#print axioms atom
end MomentTest
