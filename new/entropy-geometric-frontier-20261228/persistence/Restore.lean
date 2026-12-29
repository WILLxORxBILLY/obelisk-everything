import Phase
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.EquivFin

/-! F15 applied to a record unchanged by moving the starting phase.
    Prefix bijections count one common return, with no prior on starts. -/
set_option autoImplicit false
namespace ObeliskResume
open Finset Function

variable {S K J A L : Type} [Fintype J] [Fintype S] [Fintype K]
def score (P : J → Equiv.Perm (S × K)) (b : S → ℕ) (z : S × K) :=
  ∑ t, b (P t z).1

/-- Restrict attention to the starts with the same unphased record as z.
    The manual action fills every physical fibre over their control values. -/
theorem exact_count (act : A → S → S) (P : J → Equiv.Perm (S × K)) (q : S × K → L)
    (idle : ∀ a x, ∃ y, q x = q y ∧ Phase.pause act a y = y)
    (trans : ∀ s t, ∃ w, Phase.run act s w = t)
    (pred : Phase.Predict (Phase.pause act) q)
    (inv : ∀ t x, q (P t x) = q x) (b : S → ℕ)
    (read : ∀ x y, q x = q y → score P b x = score P b y) (z : S × K) :
    Fintype.card S * score P b z = Fintype.card J * ∑ s, b s := by
  classical
  let W : K → ℕ := fun k => if q (z.1,k) = q z then 1 else 0
  have weight (x : S × K) : W x.2 = if q x = q z then 1 else 0 := by
    unfold W
    rw [Phase.forget act q idle trans pred z.1 x.1 x.2]
  have constant (x : S × K) : W x.2 * score P b x = W x.2 * score P b z := by
    rw [weight]
    split
    · rw [read x z ‹_›]
    · simp
  have reindex (t : J) : (∑ x : S × K, W x.2 * b (P t x).1) =
      ∑ x : S × K, W x.2 * b x.1 := by
    refine Fintype.sum_equiv (P t) _ _ fun x => ?_
    rw [weight x,weight (P t x),inv]
  have pos : 0 < ∑ k, W k := by
    have one : W z.2 = 1 := by simp [W]
    exact lt_of_lt_of_le (show 0 < W z.2 by omega) (single_le_sum (f:=W)
      (fun _ _ => Nat.zero_le _) (mem_univ z.2))
  apply Nat.eq_of_mul_eq_mul_left pos
  calc
    _ = ∑ x : S × K, W x.2 * score P b z := by
      rw [Fintype.sum_prod_type_right]
      rw [sum_mul]
      apply sum_congr rfl
      intro k _
      simp [mul_left_comm]
    _ = ∑ x : S × K, W x.2 * score P b x := sum_congr rfl (fun x _ => (constant x).symm)
    _ = ∑ t : J, ∑ x : S × K, W x.2 * b (P t x).1 := by
      simp only [score, mul_sum]
      rw [sum_comm]
    _ = ∑ _ : J, ∑ x : S × K, W x.2 * b x.1 := sum_congr rfl fun t _ => reindex t
    _ = _ := by
      simp only [Fintype.sum_prod_type_right, ← mul_sum, ← sum_mul]
      simp [mul_left_comm]

variable {R : Type} [AddCommGroup R] [Fintype R] [DecidableEq R]

/- With a blind controller these are experiments with identical controller
    history. Only the rank in the initial condition has been translated. -/
omit [Fintype S] [Fintype K] [Fintype R] in
theorem shift_mark (v : J → Prop) [DecidablePred v] (u : J → R)
    (r : R) : (∑ j, if v j ∧ u j - r = 0 then 1 else 0 : ℕ) =
      ∑ j, if v j ∧ u j = r then 1 else 0 := by simp [sub_eq_zero]

#print axioms exact_count
#print axioms shift_mark
end ObeliskResume
