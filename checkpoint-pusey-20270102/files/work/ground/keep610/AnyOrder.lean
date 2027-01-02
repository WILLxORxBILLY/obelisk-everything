import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.GroupTheory.Perm.Basic
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.List.OfFn
import Mathlib.Tactic
/-! # All at once gives nothing. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 610)
Acts are elements of a ring. Two that are other give minus one another when their order is changed.
1. `cancel`   do n + 2 acts, each two other, in every order, and let each order count the same. Then all that comes of it together is nothing.
2. `turned`   a word of acts read from behind: if each two are other, three of them give minus the word. `three_back`.
3. `never`    let H be any sum of acts that are the same read from behind, and W a word that is minus itself read from behind. Then H, done any number of times, has no part along W. tr is what reads off a part: it does not see the order of two, and not from which end one reads. -/
open Finset Equiv
namespace AnyOrder
variable {R : Type*} [Ring R]
theorem cancel (n : ℕ) (s : Fin (n + 2) → R) (other : ∀ i j, i ≠ j → s i * s j = -(s j * s i)) : ∑ σ : Perm (Fin (n + 2)), (List.ofFn fun i => s (σ i)).prod = 0 := by
  refine Finset.sum_involution (fun σ _ => σ * swap 0 1) (fun σ _ => ?_) (fun σ _ _ h => ?_) (fun _ _ => mem_univ _) (fun σ _ => by rw [mul_assoc, swap_mul_self, mul_one])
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
theorem three_back (a b c : R) (ab : a * b = -(b * a)) (ac : a * c = -(c * a)) (bc : b * c = -(c * b)) : c * b * a = -(a * b * c) := by
  rw [ab, neg_mul, mul_assoc b a c, ac, mul_neg, neg_neg, ← mul_assoc, bc, neg_mul, neg_neg]
theorem never {K : Type*} [Field K] [CharZero K] (back : R → R) (mul : ∀ a b, back (a * b) = back b * back a) (one : back 1 = 1) (tr : R →+ K) (cyc : ∀ a b, tr (a * b) = tr (b * a)) (ends : ∀ a, tr (back a) = tr a)
    (H W : R) (hH : back H = H) (hW : back W = -W) (n : ℕ) : tr (W * H ^ n) = 0 := by
  have p : back (H ^ n) = H ^ n := by
    induction n with
    | zero => simpa using one
    | succ n ih => rw [pow_succ, mul, ih, hH, ← pow_succ', pow_succ]
  have h : tr (W * H ^ n) = -tr (W * H ^ n) := by
    conv_lhs => rw [← ends, mul, p, hW, mul_neg, map_neg, cyc]
  exact self_eq_neg.1 h
end AnyOrder
#print axioms AnyOrder.cancel
#print axioms AnyOrder.three_back
#print axioms AnyOrder.never
