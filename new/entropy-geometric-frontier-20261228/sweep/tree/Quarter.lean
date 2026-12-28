import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Basic

/-! Reading one bit a quarter period apart.
The sums count one complete finite population. -/
set_option autoImplicit false
namespace PacketQuarter
open Equiv Finset

variable {X : Type} [Fintype X]
variable (T : Perm X) (h : X → Bool) (flip : ∀ x, h (T (T x)) = !(h x))

def count (u v : Bool) := ∑ x, if h x = u ∧ h (T x) = v then 1 else 0

include flip in
theorem rotate (u v : Bool) : count T h u v = count T h v (!u) := by
  refine Fintype.sum_equiv T _ _ ?_
  intro x
  rw [flip x]
  cases h x <;> cases h (T x) <;> cases u <;> cases v <;> decide

include flip in
theorem uniform (u v : Bool) : 4 * count T h u v = Fintype.card X := by
  have total : count T h false false + count T h false true +
      count T h true true + count T h true false = Fintype.card X := by
    unfold count
    rw [← sum_add_distrib, ← sum_add_distrib, ← sum_add_distrib]
    have eq : Fintype.card X = ∑ _ : X, (1:ℕ) := by simp
    rw [eq]
    refine sum_congr rfl ?_
    intro x _
    cases h x <;> cases h (T x) <;> decide
  have a := rotate T h flip false false
  have b := rotate T h flip false true
  have c := rotate T h flip true true
  simp only [Bool.not_false, Bool.not_true] at a b c
  cases u <;> cases v <;> omega

def sign (u : Bool) : ℤ := if u then -1 else 1

include flip in
theorem centered : ∑ x, sign (h x) = 0 := by
  have e : ∑ x, sign (h x) = ∑ x, -sign (h x) := by
    symm
    refine Fintype.sum_equiv (T.trans T) _ _ ?_
    intro x
    simp only [Equiv.trans_apply, flip]
    cases h x <;> decide
  rw [sum_neg_distrib] at e
  omega

include flip in
theorem orthogonal : ∑ x, sign (h x) * sign (h (T x)) = 0 := by
  have e : ∑ x, sign (h x) * sign (h (T x)) =
      ∑ x, -(sign (h x) * sign (h (T x))) := by
    refine Fintype.sum_equiv T _ _ ?_
    intro x
    rw [flip x]
    cases h x <;> cases h (T x) <;> decide
  rw [sum_neg_distrib] at e
  omega

#print axioms rotate
#print axioms uniform
#print axioms centered
#print axioms orthogonal
end PacketQuarter
