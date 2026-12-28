import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-! Rigidity for any finite transition matrix. Probabilities on the
    retained record are kept separate from raw completion probabilities. -/
open Finset
set_option autoImplicit false
namespace PacketBalance
variable {I : Type} [Fintype I]
structure Step (I : Type) [Fintype I] where
  K : I → I → ℝ
  pos : ∀ i j, 0 ≤ K i j
  rows : ∀ i, ∑ j, K i j = 1

namespace Step
variable (T : Step I)
def balanced : Prop := ∀ j, ∑ i, T.K i j = 1
def fixed (w : I → ℝ) : Prop := ∀ j, ∑ i, T.K i j * w i = w j

theorem one_fixed : T.fixed (fun _ => 1) ↔ T.balanced := by
  simp [fixed, balanced]

theorem energy (b : T.balanced) (w : I → ℝ) (e : T.fixed w) :
    ∑ i, ∑ j, T.K i j * (w i - w j)^2 = 0 := by
  have a : ∑ i, ∑ j, T.K i j * w i ^ 2 = ∑ i, w i ^ 2 := by
    simp_rw [← sum_mul, T.rows, one_mul]
  have c : ∑ i, ∑ j, T.K i j * w j ^ 2 = ∑ j, w j ^ 2 := by
    rw [sum_comm]
    simp_rw [← sum_mul, b _, one_mul]
  have d : ∑ i, ∑ j, T.K i j * w i * w j = ∑ j, w j ^ 2 := by
    rw [sum_comm]
    simp_rw [← sum_mul, e _, sq]
  calc
    _ = ∑ i, ∑ j, (T.K i j * w i ^ 2 + T.K i j * w j ^ 2 -
                   2 * (T.K i j * w i * w j)) := by
      refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
      ring
    _ = 0 := by simp_rw [sum_sub_distrib,sum_add_distrib, ← mul_sum, a,c,d]; ring

theorem fixed_iff (b : T.balanced) (w : I → ℝ) :
    T.fixed w ↔ ∀ i j, 0 < T.K i j → w i = w j := by
  constructor
  · intro e i j pos
    have h := T.energy b w e
    have nn (x y : I) : 0 ≤ T.K x y * (w x - w y)^2 :=
      mul_nonneg (T.pos x y) (sq_nonneg _)
    have row := (sum_eq_zero_iff_of_nonneg (fun x _ => sum_nonneg
      (fun y _ => nn x y))).mp h i (mem_univ i)
    have cell := (sum_eq_zero_iff_of_nonneg (fun y _ => nn i y)).mp row j (mem_univ j)
    exact sub_eq_zero.mp (sq_eq_zero_iff.mp ((mul_eq_zero.mp cell).resolve_left pos.ne'))
  · intro h j
    calc
      _ = ∑ i, T.K i j * w j := by
        refine sum_congr rfl fun i _ => ?_
        rcases (T.pos i j).eq_or_lt with hz|hp
        · rw [← hz,zero_mul,zero_mul]
        rw [h i j hp]
      _ = _ := by rw [← sum_mul,b j, one_mul]

/-- Every flat can reach some curved record in the undirected support.
    Inductive closure allows zero moves and edges in either direction. -/
inductive Reaches (c : I → Prop) : I → Prop
  | start (i : I) (h : c i) : Reaches c i
  | step (i j : I) (h : Reaches c i)
    (e : 0 < T.K i j ∨ 0 < T.K j i) : Reaches c j

/-- Positive weights scaled to unit mass on each curved *class*.
    The conclusion is nonvacuous even when testing unbalanced matrices. -/
theorem forces (c : I → Prop) :
    (T.fixed (fun _ => 1) ∧ ∀ w : I → ℝ,
      (∀ i, 0 < w i) → (∀ i, c i → w i = 1) → T.fixed w → ∀ i, w i = 1) ↔
    T.balanced ∧ ∀ i, T.Reaches c i := by
  classical
  constructor
  · rintro ⟨h,u⟩
    have b := T.one_fixed.mp h
    refine ⟨b, ?_⟩
    let w : I → ℝ := fun i => if T.Reaches c i then 1 else 2
    have eq : T.fixed w := by
      apply (T.fixed_iff b w).mpr
      intro i j e
      have iff : T.Reaches c i ↔ T.Reaches c j :=
        ⟨fun a => .step i j a (.inl e), fun a => .step j i a (.inr e)⟩
      simp only [w,iff]
    have eq1 := u w (by intro i; unfold w; split <;> norm_num)
        (fun i hi => by simp [w, show T.Reaches c i from .start i hi]) eq
    intro i
    by_contra hn
    have hi := eq1 i
    simp [w,hn] at hi
  · rintro ⟨b,all⟩
    refine ⟨T.one_fixed.mpr b, ?_⟩
    intro w _ known fix i
    have same := (T.fixed_iff b w).mp fix
    induction all i with
    | start j h => exact known j h
    | step j k _ e ih =>
      rcases e with h|h
      · exact (same j k h).symm.trans ih
      exact (same k j h).trans ih

#print axioms one_fixed
#print axioms energy
#print axioms fixed_iff
#print axioms forces
end Step
end PacketBalance
