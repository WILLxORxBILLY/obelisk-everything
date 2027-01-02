import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
open Finset BigOperators
namespace Asking
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : LinearMap.BilinForm (ZMod 2) V)
def act (y x : V) : V := x + B x y • y
def asking (h q r x : V) : V := act B (q + h + r) (act B q x)
/-- what c has become when n have asked h, one after the other -/
def after (h : V) (q r : ℕ → V) (c : V) : ℕ → V
  | 0 => c
  | n + 1 => asking B h (q n) (r n) (after h q r c n)
/-- c is other to h and silent to all who ask. Then what c has become is other to h and to the p of each one who has asked, and silent to the p of each one who has not. -/
theorem one_holds_all (self : ∀ x, B x x = 0) (h c : V) (p q r : ℕ → V) (ch : B c h = 1) (cp : ∀ i, B c (p i) = 0) (cq : ∀ i, B c (q i) = 0) (cr : ∀ i, B c (r i) = 0)
    (qh : ∀ i, B (q i) h = 0) (rh : ∀ i, B (r i) h = 0) (hq : ∀ i, B h (q i) = 0) (hr : ∀ i, B h (r i) = 0) (hp : ∀ i, B h (p i) = 0)
    (qq : ∀ i j, B (q i) (q j) = 0) (qr : ∀ i j, B (q i) (r j) = 0) (rq : ∀ i j, B (r i) (q j) = 0) (rr : ∀ i j, B (r i) (r j) = 0) (rp : ∀ i j, B (r i) (p j) = 0) (qp : ∀ i j, B (q i) (p j) = if i = j then 1 else 0) (n : ℕ) :
    after B h q r c n = c + ∑ i ∈ range n, (q i + h + r i) ∧ B (after B h q r c n) h = 1 ∧ ∀ j, B (after B h q r c n) (p j) = if j < n then 1 else 0 := by
  have form : ∀ n, after B h q r c n = c + ∑ i ∈ range n, (q i + h + r i) := by
    intro n
    induction n with
    | zero => simp [after]
    | succ n ih =>
      have a : B (after B h q r c n) (q n) = 0 := by
        rw [ih]; simp [map_sum, LinearMap.sum_apply, cq, qq, hq, rq]
      have b : B (after B h q r c n) (q n + h + r n) = 1 := by
        rw [ih]; simp [map_sum, LinearMap.sum_apply, cq, qq, hq, rq, ch, qh, self, rh, cr, qr, hr, rr]
      show asking B h (q n) (r n) (after B h q r c n) = _
      unfold asking act
      rw [a, zero_smul, add_zero, b, one_smul, ih, sum_range_succ, add_assoc]
  refine ⟨form n, ?_, fun j => ?_⟩
  · rw [form]; simp [map_sum, LinearMap.sum_apply, ch, qh, self, rh]
  · rw [form]; simp only [map_add, LinearMap.add_apply, map_sum, LinearMap.sum_apply, cp, hp, rp, qp, add_zero, zero_add]
    rw [Finset.sum_ite_eq' (range n) j fun _ => (1 : ZMod 2)]; simp
end Asking
#print axioms Asking.one_holds_all
