import Mathlib.Data.Finset.SymmDiff
import Mathlib.Data.Finset.Card
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.List.OfFn
import Mathlib.Tactic
/-! # One after the other. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 610)
1. `cancel`     do n + 2 acts, each two other, in every order, and let each order count the same. Then all of it together is nothing. So "all steps at one place at once" is no act of a round in which all orders count alike.
2. `one_after_other`  words as in step 606. To act by what u and v make is to act by u, then by v, then by u again. (Signs are left aside.) So whatever is made can be done by steps and marks, one after the other. -/
open Finset Equiv
open scoped symmDiff
namespace OneAfterOther
section orders
variable {R : Type*} [Ring R]
theorem cancel (n : ℕ) (s : Fin (n + 2) → R) (other : ∀ i j, i ≠ j → s i * s j = -(s j * s i)) : ∑ σ : Perm (Fin (n + 2)), (List.ofFn fun i => s (σ i)).prod = 0 := by
  refine Finset.sum_involution (fun σ _ => σ * swap 0 1) (fun σ _ => ?_) (fun σ _ _ h => ?_) (fun _ _ => mem_univ _) (fun σ _ => by simp [mul_assoc, swap_mul_self])
  · have a : (σ * swap 0 1 : Perm (Fin (n + 2))) 0 = σ 1 := by simp
    have b : (σ * swap 0 1 : Perm (Fin (n + 2))) 1 = σ 0 := by simp
    have c : ∀ i : Fin n, (σ * swap 0 1 : Perm (Fin (n + 2))) i.succ.succ = σ i.succ.succ := fun i => by
      rw [Perm.mul_apply, swap_apply_of_ne_of_ne (Fin.succ_ne_zero _)]
      intro h; exact Fin.succ_ne_zero i (Fin.succ_injective _ (h.trans Fin.succ_zero_eq_one.symm))
    have ne : σ 0 ≠ σ 1 := fun h => by simpa using σ.injective h
    simp only [List.ofFn_succ, List.prod_cons, Fin.succ_zero_eq_one, a, b, c]
    rw [← mul_assoc, ← mul_assoc, other _ _ ne, neg_mul]
    exact neg_add_cancel _
  · have := congrArg (fun τ : Perm (Fin (n + 2)) => σ⁻¹ * τ) h
    simp at this
end orders
section words
variable {P L : Type*} [DecidableEq P] [DecidableEq L]
abbrev Word (P L : Type*) := Finset P × Finset L × Finset L
def meet (u v : Word P L) : ℕ := (u.1 ∩ v.1).card + (u.2.1 ∩ v.2.2).card + (u.2.2 ∩ v.2.1).card
def other (u v : Word P L) : Prop := meet u v % 2 = 1
instance (u v : Word P L) : Decidable (other u v) := inferInstanceAs (Decidable (_ = _))
def make (u v : Word P L) : Word P L := (u.1 ∆ v.1, u.2.1 ∆ v.2.1, u.2.2 ∆ v.2.2)
theorem just_one {A : Type*} [DecidableEq A] (S T : Finset A) : (S ∆ T).card + 2 * (S ∩ T).card = S.card + T.card := by
  have a := card_sdiff_add_card_inter S T
  have b := card_sdiff_add_card_inter T S
  have c : (S ∆ T).card = (S \ T).card + (T \ S).card := by
    rw [show S ∆ T = (S \ T) ∪ (T \ S) from rfl, card_union_of_disjoint disjoint_sdiff_sdiff]
  rw [inter_comm T S] at b
  omega
theorem overlap_mod_two {A : Type*} [DecidableEq A] (S T U : Finset A) : ((S ∆ T) ∩ U).card % 2 = ((S ∩ U).card + (T ∩ U).card) % 2 := by
  have e : (S ∆ T) ∩ U = (S ∩ U) ∆ (T ∩ U) := by ext x; simp only [mem_inter, mem_symmDiff]; tauto
  have := just_one (S ∩ U) (T ∩ U)
  rw [e]; omega
theorem meet_comm (u v : Word P L) : meet u v = meet v u := by
  unfold meet; rw [inter_comm u.1, inter_comm u.2.1, inter_comm u.2.2]; ring
theorem meet_make (u v w : Word P L) : meet (make u v) w % 2 = (meet u w + meet v w) % 2 := by
  unfold meet make
  have a := overlap_mod_two u.1 v.1 w.1
  have b := overlap_mod_two u.2.1 v.2.1 w.2.2
  have c := overlap_mod_two u.2.2 v.2.2 w.2.1
  simp only at a b c ⊢
  omega
theorem meet_self (u : Word P L) (h : u.1.card % 2 = 0) : meet u u % 2 = 0 := by
  unfold meet; rw [inter_self, inter_comm u.2.2]; omega
def turn (u w : Word P L) : Word P L := if other u w then make u w else w
theorem make_twice (u w : Word P L) : make u (make u w) = w := by simp [make, symmDiff_symmDiff_cancel_left]
theorem past {A : Type*} [DecidableEq A] (S T U : Finset A) : T ∆ (S ∆ U) = (S ∆ T) ∆ U := by rw [← symmDiff_assoc, symmDiff_comm T S]
theorem make_swap (u v w : Word P L) : make v (make u w) = make (make u v) w := Prod.ext (past _ _ _) (Prod.ext (past _ _ _) (past _ _ _))
theorem make_assoc (u v w : Word P L) : make u (make v w) = make (make u v) w := by simp [make, symmDiff_assoc]
theorem one_after_other (u v w : Word P L) (hu : u.1.card % 2 = 0) (o : other u v) : turn (make u v) w = turn u (turn v (turn u w)) := by
  have uu := meet_self u hu
  have vu : meet v u % 2 = 1 := by rw [meet_comm]; exact o
  have m1 := meet_make u v w
  have r : ∀ x y z : Word P L, meet x (make y z) % 2 = (meet x y + meet x z) % 2 := fun x y z => by rw [meet_comm, meet_make, meet_comm y, meet_comm z]
  unfold other at o
  by_cases a : meet u w % 2 = 1 <;> by_cases b : meet v w % 2 = 1
  · have x : turn u w = make u w := if_pos a
    have y : turn v (make u w) = make u w := if_neg (by unfold other; rw [r]; omega)
    have z : turn u (make u w) = make u (make u w) := if_pos (by unfold other; rw [r]; omega)
    rw [x, y, z, make_twice]; exact if_neg (by unfold other; omega)
  · have x : turn u w = make u w := if_pos a
    have y : turn v (make u w) = make v (make u w) := if_pos (by unfold other; rw [r]; omega)
    have z : turn u (make v (make u w)) = make v (make u w) := if_neg (by unfold other; have := r u v (make u w); have := r u u w; omega)
    rw [x, y, z, make_swap]; exact if_pos (by unfold other; omega)
  · have x : turn u w = w := if_neg a
    have y : turn v w = make v w := if_pos b
    have z : turn u (make v w) = make u (make v w) := if_pos (by unfold other; rw [r]; omega)
    rw [x, y, z, make_assoc]; exact if_pos (by unfold other; omega)
  · have x : turn u w = w := if_neg a
    have y : turn v w = w := if_neg b
    rw [x, y, x]; exact if_neg (by unfold other; omega)
end words
end OneAfterOther
#print axioms OneAfterOther.cancel
#print axioms OneAfterOther.one_after_other
