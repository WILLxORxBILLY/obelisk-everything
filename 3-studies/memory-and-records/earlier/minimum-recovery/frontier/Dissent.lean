import Boundary

/-! Geometry of a minimal failure. Each probe disagrees with exactly one
of four coefficient-corrected answers. Each exception occurs equally often. -/
set_option autoImplicit false
namespace Parity.Table
open Finset
variable {W : Type} [Fintype W] (B : Parity.Table W)

def cost (a b i t : W) := |B.bias a b i| - B.bias a b i * B.phase a b i t

theorem width_eq {a b : W} (no : ¬ B.Line a b) :
    (B.support a b).card = 4 ↔ B.mass a b = 2 * (Fintype.card W : ℤ) := by
  refine ⟨fun size => ?_,B.boundary_four⟩
  have s := B.width_bound a b
  rw [size] at s
  push_cast at s
  apply le_antisymm _ (B.first_gap no)
  by_contra! h
  have m := mul_lt_mul_of_pos_left h (size_pos a)
  linarith

theorem cost_indicator {a b : W} (h : B.mass a b = 2 * (Fintype.card W : ℤ)) (i t : W) :
    B.cost a b i t = (if B.bias a b i * B.phase a b i t < 0 then (1 : ℤ) else 0) *
      (Fintype.card W : ℤ) := by
  unfold cost
  by_cases z : B.bias a b i = 0
  · simp [z]
  have hf := B.boundary_half h i z
  rcases B.phase_pm a b i t with p|p <;>
    rcases lt_or_gt_of_ne z with r|r <;> rw [p] <;>
    first | rw [abs_of_neg r] at hf ⊢ | rw [abs_of_pos r] at hf ⊢
  all_goals split <;> linarith

theorem one_dissent {a b : W} (h : B.mass a b = 2 * (Fintype.card W : ℤ)) (t : W) :
    (univ.filter fun i => B.bias a b i * B.phase a b i t < 0).card = 1 := by
  have s := Finset.sum_congr (s₁ := univ) rfl fun i _ => B.cost_indicator h i t
  rw [← Finset.sum_mul,Finset.sum_boole] at s
  unfold cost at s
  rw [B.loss,h] at s
  have e : ((univ.filter fun i => B.bias a b i * B.phase a b i t < 0).card : ℤ) = 1 := by
    apply mul_right_cancel₀ (ne_of_gt (size_pos a))
    linarith
  exact_mod_cast e

theorem quarter {a b : W} (h : B.mass a b = 2 * (Fintype.card W : ℤ))
    (i : W) (live : B.bias a b i ≠ 0) :
    4 * (univ.filter fun t => B.bias a b i * B.phase a b i t < 0).card = Fintype.card W := by
  have s := Finset.sum_congr (s₁ := univ) rfl fun t _ => B.cost_indicator h i t
  rw [← Finset.sum_mul,Finset.sum_boole] at s
  unfold cost at s
  rw [Finset.sum_sub_distrib,← Finset.mul_sum,
    show (∑ t, B.phase a b i t) = B.bias a b i from rfl,
    show (∑ _ : W, |B.bias a b i|) = (Fintype.card W : ℤ) * |B.bias a b i| by simp] at s
  have hf := B.boundary_half h i live
  have e : (4 : ℤ) * (univ.filter fun t => B.bias a b i * B.phase a b i t < 0).card =
      (Fintype.card W : ℤ) := by
    apply mul_right_cancel₀ (ne_of_gt (size_pos a))
    rcases lt_or_gt_of_ne live with r|r
    · rw [abs_of_neg r] at hf s
      nlinarith only [s,congrArg (fun x : ℤ => x*x) hf,congrArg (fun x : ℤ => x*Fintype.card W) hf]
    · rw [abs_of_pos r] at hf s
      nlinarith only [s,congrArg (fun x : ℤ => x*x) hf,congrArg (fun x : ℤ => x*Fintype.card W) hf]
  exact_mod_cast e

end Parity.Table
#print axioms Parity.Table.width_eq
#print axioms Parity.Table.one_dissent
#print axioms Parity.Table.quarter
