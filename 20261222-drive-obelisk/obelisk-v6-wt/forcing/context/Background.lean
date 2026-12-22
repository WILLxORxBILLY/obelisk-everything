import Batches
import Mathlib.Logic.Equiv.Fin.Rotate

/-! A common finite background built entirely from the two words being
compared. Every member contains k−1 copies. All interior comparisons
are literal equalities. Only the closing comparison uses the exchanges. -/
namespace Forcing.Reconstruction.Copies.Context
open Forcing.Reconstruction.Copies.Repeat Forcing.Reconstruction.Copies.Cover

noncomputable def blend (a b : Words) {k : ℕ} (i : Fin k) : Words :=
  i.val • a + (k-1-i.val) • b

theorem blend_nonnegative {a b : Words}
    (ha : ∀ v, 0 ≤ a v) (hb : ∀ v, 0 ≤ b v) {k : ℕ} (i : Fin k) (v : Bag) :
    0 ≤ blend a b i v := by
  simp only [blend,Finsupp.add_apply,Finsupp.smul_apply,nsmul_eq_mul]
  exact add_nonneg (mul_nonneg (by omega) (ha v)) (mul_nonneg (by omega) (hb v))

theorem blend_step (a b : Words) {k j : ℕ} (h : j < k) :
    a + blend a b (⟨j,h.trans_le k.le_succ⟩ : Fin (k+1)) =
      b + blend a b (⟨j+1,Nat.succ_lt_succ h⟩ : Fin (k+1)) := by
  simp only [blend,Nat.add_sub_cancel]
  rw [show k-j = k-(j+1)+1 by omega, succ_nsmul, succ_nsmul]
  abel

theorem blend_close (a b : Words) (k : ℕ) :
    (a + blend a b (Fin.last k)) - (b + blend a b (finRotate (k+1) (Fin.last k))) =
      (k+1) • (a-b) := by
  rw [finRotate_last]
  simp [blend,succ_nsmul,smul_sub]
  abel

theorem blend_rotate {k : ℕ} {a b : Words} {z : Bag}
    (h : k • (a-b) ∈ rel z) (i : Fin k) :
    (a + blend a b i) - (b + blend a b (finRotate k i)) ∈ rel z := by
  cases k with
  | zero => exact Fin.elim0 i
  | succ k =>
    obtain ⟨j,hj⟩ := i
    by_cases t : j < k
    · rw [finRotate_of_lt t]
      rw [blend_step a b t,sub_self]
      exact (rel z).zero_mem
    · have e : j = k := by omega
      subst j
      change (a + blend a b (Fin.last k)) - (b + blend a b (finRotate (k+1) (Fin.last k))) ∈ _
      rwa [blend_close]

theorem stable_blend (z : Bag) (a b : Words) :
    Stable z (a-b) ↔ ∃ k : ℕ, 0 < k ∧ ∀ i : Fin k,
      (a + blend a b i) - (b + blend a b (finRotate k i)) ∈ rel z := by
  rw [integral_iff]
  constructor
  · rintro ⟨k,hk,mem⟩
    have nat : k.toNat • (a-b) ∈ rel z := by
      rwa [← natCast_zsmul,Int.toNat_of_nonneg hk.le]
    exact ⟨k.toNat,by omega,blend_rotate nat⟩
  · rintro ⟨_|k,hk,h⟩
    · omega
    have e := h (Fin.last k)
    rw [blend_close] at e
    exact ⟨((k+1:ℕ):ℤ),by omega,by rwa [natCast_zsmul]⟩

end Forcing.Reconstruction.Copies.Context
#print axioms Forcing.Reconstruction.Copies.Context.blend_nonnegative
#print axioms Forcing.Reconstruction.Copies.Context.blend_rotate
#print axioms Forcing.Reconstruction.Copies.Context.stable_blend
