import Mathlib.Tactic.Ring
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
/-! Real combinations of signs with arbitrary index and probe sets.
Absorb the sign of each coefficient into its row. No table axioms. -/
set_option autoImplicit false
namespace Width
open Finset
variable {I T : Type} [Fintype I] (f : T → ℝ) (h : I → T → ℝ) (w : I → ℝ)
  (unitF : ∀ t, f t = 1 ∨ f t = -1)
  (unitH : ∀ i t, h i t = 1 ∨ h i t = -1)
  (pos : ∀ i, 0 ≤ w i)
  (expand : ∀ t, ∑ i, w i * h i t = f t)
  (miss : ∀ i, ∃ t, h i t ≠ f t)
include unitF unitH pos expand miss

theorem charge (i : I) : 2 * w i + 1 ≤ ∑ j, w j := by
  obtain ⟨t,ne⟩ := miss i
  let loss := fun j => w j - w j * h j t * f t
  have nn (j : I) (_ : j ∈ univ) : 0 ≤ loss j := by
    unfold loss
    rcases unitF t with a|a <;> rcases unitH j t with b|b <;>
      rw [a,b] <;> linarith [pos j]
  have sum : ∑ j, loss j = (∑ j, w j) - 1 := by
    unfold loss
    rw [sum_sub_distrib,← Finset.sum_mul,expand]
    rcases unitF t with e|e <;> rw [e] <;> ring
  have one : loss i = 2 * w i := by
    unfold loss
    rcases unitF t with a|a <;> rcases unitH i t with b|b <;>
      rw [a,b] <;> first | ring1 | exact (ne (b.trans a.symm)).elim
  have bound := single_le_sum nn (mem_univ i)
  rw [one,sum] at bound
  linarith

theorem tradeoff :
    (Fintype.card I : ℝ) + 2 * (∑ i, w i) ≤ (Fintype.card I : ℝ) * (∑ i, w i) := by
  have hsum := Finset.sum_le_sum (s := univ)
    (fun i _ => charge f h w unitF unitH pos expand miss i)
  rw [sum_add_distrib,← Finset.mul_sum] at hsum
  simp only [sum_const,card_univ,nsmul_eq_mul,mul_one] at hsum
  linarith

omit unitF unitH pos expand miss in
private theorem sharpen {m L : ℝ} (nz : 0 < m) (nn : 0 ≤ L)
    (bound : m + 2 * L ≤ m * L) :
    8 ≤ m * L ∧ (m * L = 8 ↔ m = 4 ∧ L = 2) := by
  have two : 2 < m := by
    by_contra! le
    nlinarith [mul_le_mul_of_nonneg_right le nn]
  have gap : (m-4)^2 ≤ (m-2)*(m*L-8) := by
    nlinarith [mul_le_mul_of_nonneg_left bound (le_of_lt nz)]
  constructor
  · by_contra! lt
    nlinarith [mul_neg_of_pos_of_neg (sub_pos.mpr two) (sub_neg.mpr lt)]
  constructor
  · intro e
    rw [e] at gap
    have eq : m = 4 := by nlinarith
    exact ⟨eq,by rw [eq] at e; linarith⟩
  · rintro ⟨rfl,rfl⟩; norm_num

theorem extremum [Nonempty I] :
    8 ≤ (Fintype.card I : ℝ) * (∑ i, w i) ∧
    ((Fintype.card I : ℝ) * (∑ i, w i) = 8 ↔ Fintype.card I = 4 ∧ ∑ i, w i = 2) := by
  have e := sharpen (by exact_mod_cast Fintype.card_pos : 0 < (Fintype.card I : ℝ))
    (sum_nonneg (fun i _ => pos i)) (tradeoff f h w unitF unitH pos expand miss)
  exact_mod_cast e

end Width
#print axioms Width.tradeoff
#print axioms Width.extremum
