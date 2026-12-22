import Orientation

/-! The first obstruction has four equally large coefficients.
Its signed patterns are classified when the silent row is present. -/
set_option autoImplicit false
namespace Parity.Table
open Finset
variable {W : Type} [Fintype W] (B : Parity.Table W)

def support (a b : W) := univ.filter fun c => B.bias a b c ≠ 0

theorem size_pos (a : W) : 0 < (Fintype.card W : ℤ) := by
  exact_mod_cast Fintype.card_pos_iff.mpr ⟨a⟩

theorem width_bound (a b : W) :
    4 * (Fintype.card W : ℤ) * B.mass a b ≤
    4 * ((Fintype.card W : ℤ) * Fintype.card W) +
      ((B.support a b).card : ℤ) * ((Fintype.card W : ℤ) * Fintype.card W) := by
  have bound (i : W) :
      4 * (Fintype.card W : ℤ) * |B.bias a b i| ≤
      4 * (|B.bias a b i| * |B.bias a b i|) +
      (if B.bias a b i ≠ 0 then (1 : ℤ) else 0) *
        ((Fintype.card W : ℤ) * Fintype.card W) := by
    by_cases e : B.bias a b i = 0
    · simp [e]
    · rw [ite_eq_left e,one_mul]
      nlinarith only [sq_nonneg (2 * |B.bias a b i| - (Fintype.card W : ℤ))]
  have s := Finset.sum_le_sum (s := univ) (fun i _ => bound i)
  rw [Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum,B.energy,
    ← Finset.sum_mul,Finset.sum_boole] at s
  exact s

theorem width_four {a b : W} (high : 2 * (Fintype.card W : ℤ) ≤ B.mass a b) :
    4 ≤ (B.support a b).card := by
  have n := size_pos a
  have h := mul_le_mul_of_nonneg_left high (show (0 : ℤ) ≤ 4 * (Fintype.card W : ℤ) by linarith)
  have m := B.width_bound a b
  have sq := mul_pos n n
  by_contra! k
  have k' : ((B.support a b).card : ℤ) < 4 := by exact_mod_cast k
  have v := mul_lt_mul_of_pos_right k' sq
  linarith

theorem sparse_iff : (∀ a b, B.D a b = true → (B.support a b).card < 4) ↔ B.Closed := by
  constructor
  · intro s
    apply B.threshold.mp
    intro a b hit
    exact lt_of_not_ge (fun high => (not_le.mpr (s a b hit)) (B.width_four high))
  · intro closed a b _
    obtain ⟨c,rep⟩ := closed a b
    have hc (t u : W) : B.phase a b c t = B.phase a b c u := by
      simp only [phase,B.exact_signs.mp rep,B.prod_self]
    have sub : B.support a b ⊆ {c} := by
      intro i hi
      by_contra missing
      have ne : i ≠ c := fun e => missing (by simp [e])
      exact (Finset.mem_filter.mp hi).2 (B.coefficient_on_line hc i ne)
    have le := Finset.card_le_card sub
    rw [card_singleton] at le
    omega

theorem boundary_half {a b : W} (h : B.mass a b = 2 * (Fintype.card W : ℤ))
    (i : W) (live : B.bias a b i ≠ 0) :
    2 * |B.bias a b i| = (Fintype.card W : ℤ) := by
  have no : ¬ B.Line a b := by
    intro yes
    have low := B.mass_on_line yes
    linarith [size_pos a]
  let slack (c : W) := (Fintype.card W : ℤ) * |B.bias a b c| -
    2 * (|B.bias a b c| * |B.bias a b c|)
  have nn (c : W) : 0 ≤ slack c := by
    have lim := B.ceiling no c
    have q : 2 * |B.bias a b c| ≤ (Fintype.card W : ℤ) := by linarith
    have s := mul_le_mul_of_nonneg_right q (abs_nonneg (B.bias a b c))
    unfold slack
    linarith
  have z : (∑ c, slack c) = 0 := by
    unfold slack
    rw [Finset.sum_sub_distrib,← Finset.mul_sum,← Finset.mul_sum,B.energy]
    unfold mass at h
    rw [h]
    ring
  have r := (Finset.sum_eq_zero_iff_of_nonneg (fun c _ => nn c)).mp z i (mem_univ _)
  have mul : ((Fintype.card W : ℤ) - 2 * |B.bias a b i|) * |B.bias a b i| = 0 := by
    unfold slack at r
    linarith
  have ne : |B.bias a b i| ≠ 0 := fun e => live (abs_eq_zero.mp e)
  exact (sub_eq_zero.mp ((mul_eq_zero.mp mul).resolve_right ne)).symm

theorem boundary_four {a b : W} (h : B.mass a b = 2 * (Fintype.card W : ℤ)) :
    (B.support a b).card = 4 := by
  have eq (c : W) : 2 * |B.bias a b c| =
      (if B.bias a b c ≠ 0 then (1 : ℤ) else 0) * Fintype.card W := by
    by_cases yes : B.bias a b c ≠ 0
    · rw [ite_eq_left yes,one_mul,B.boundary_half h c yes]
    · simp [not_ne_iff.mp yes]
  have sum := Finset.sum_congr (s₁ := univ) rfl fun c _ => eq c
  rw [← Finset.mul_sum,← Finset.sum_mul,Finset.sum_boole] at sum
  change 2 * B.mass a b = ((B.support a b).card : ℤ) * Fintype.card W at sum
  have v : ((B.support a b).card : ℤ) = 4 := by
    apply mul_right_cancel₀ (ne_of_gt (size_pos a))
    linarith
  exact_mod_cast v

theorem one_negative {o a b : W} (silent : ∀ t, B.D o t = false)
    (h : B.mass a b = 2 * (Fintype.card W : ℤ)) :
    (univ.filter fun c => B.bias a b c < 0).card = 1 := by
  have eq (c : W) : |B.bias a b c| - B.bias a b c =
      (if B.bias a b c < 0 then (1 : ℤ) else 0) * Fintype.card W := by
    by_cases neg : B.bias a b c < 0
    · have hf := B.boundary_half h c (ne_of_lt neg)
      rw [ite_eq_left neg,one_mul]
      rw [abs_of_neg neg] at hf ⊢
      linarith
    · rw [ite_eq_right neg,abs_of_nonneg (le_of_not_gt neg),zero_mul,sub_self]
  have s := Finset.sum_congr (s₁ := univ) rfl fun c _ => eq c
  rw [Finset.sum_sub_distrib,← Finset.sum_mul,Finset.sum_boole,B.sum_bias silent] at s
  unfold mass at h
  have v : ((univ.filter fun c => B.bias a b c < 0).card : ℤ) = 1 := by
    apply mul_right_cancel₀ (ne_of_gt (size_pos a))
    linarith
  exact_mod_cast v

end Parity.Table
#print axioms Parity.Table.width_four
#print axioms Parity.Table.sparse_iff
#print axioms Parity.Table.boundary_half
#print axioms Parity.Table.boundary_four
#print axioms Parity.Table.one_negative
