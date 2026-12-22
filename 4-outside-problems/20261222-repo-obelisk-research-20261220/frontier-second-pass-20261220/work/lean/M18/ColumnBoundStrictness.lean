import ColumnInequality
import ColumnEquality

set_option autoImplicit false

/-!
# Strictness of the sharp finite-column bound

`PinchingColumns.column_bound` gives the sharp upper bound. This file proves the
strictness direction: if one column is not uniform (its entries are not all equal),
then the bound is strict. Together with the equality characterization in
`PinchingColumnsEquality` this gives the equality case: equality forces every
column to be uniform (the Hölder-step equality condition is a separate written argument).
Build order: `ColumnInequality.lean`, `PinchingColumnsEquality.lean`, then this file.
-/

open scoped BigOperators

namespace PinchingColumnsStrictness

/-- `n * (S / n) ^ b = n ^ (1 - b) * S ^ b` for `0 ≤ S`, `0 < n`. -/
private lemma mul_div_rpow_eq (b : ℝ) {S n : ℝ} (hS : 0 ≤ S) (hn : 0 < n) :
    n * (S / n) ^ b = (n : ℝ) ^ (1 - b) * S ^ b := by
  calc
    n * (S / n) ^ b = n * (S ^ b / n ^ b) := by rw [Real.div_rpow hS hn.le]
    _ = (n / n ^ b) * S ^ b := by field_simp
    _ = (n : ℝ) ^ (1 - b) * S ^ b := by rw [Real.rpow_sub hn 1 b, Real.rpow_one]

/-- Unweighted finite-column Jensen, `Fin m` columns. -/
private theorem column_jensen_le_fin {m : ℕ} (hm : 0 < m) (b : ℝ) (hb0 : 0 ≤ b) (hb1 : b ≤ 1)
    (t : Fin m → ℝ) (ht : ∀ i, 0 ≤ t i) :
    (∑ i, t i ^ b) ≤ (m : ℝ) ^ (1 - b) * (∑ i, t i) ^ b := by
  have hwpos : ∀ i ∈ (Finset.univ : Finset (Fin m)), 0 < (1 / (m : ℝ)) := by
    intro i _
    positivity
  have hwsum : (∑ i : Fin m, (1 / (m : ℝ))) = 1 := by
    rw [Finset.sum_const, Finset.card_fin, nsmul_eq_mul]
    field_simp
  have hJ0 := (Real.concaveOn_rpow hb0 hb1).le_map_sum
    (t := Finset.univ) (w := fun _ => (1 / (m : ℝ))) (p := t)
    (fun i hi => (hwpos i hi).le) hwsum (fun i hi => ht i)
  have hJ : (∑ i, (1 / (m : ℝ)) * t i ^ b) ≤ (∑ i, (1 / (m : ℝ)) * t i) ^ b := by
    simpa [smul_eq_mul] using hJ0
  have h1 : (∑ i, (1 / (m : ℝ)) * t i ^ b) = (1 / (m : ℝ)) * (∑ i, t i ^ b) := by
    rw [Finset.mul_sum]
  have h2 : (∑ i, (1 / (m : ℝ)) * t i) = (1 / (m : ℝ)) * (∑ i, t i) := by
    rw [Finset.mul_sum]
  rw [h1, h2] at hJ
  have hT : (1 / (m : ℝ)) * (∑ i, t i ^ b) = (∑ i, t i ^ b) / (m : ℝ) := by ring
  have hS : ((1 / (m : ℝ)) * (∑ i, t i)) ^ b = ((∑ i, t i) / (m : ℝ)) ^ b := by
    rw [show (1 / (m : ℝ)) * (∑ i, t i) = (∑ i, t i) / (m : ℝ) by ring]
  rw [hT, hS] at hJ
  have hle : (∑ i, t i ^ b) ≤ (m : ℝ) * ((∑ i, t i) / (m : ℝ)) ^ b := by
    calc
      (∑ i, t i ^ b) = ((∑ i, t i ^ b) / (m : ℝ)) * (m : ℝ) := by field_simp
      _ ≤ ((∑ i, t i) / (m : ℝ)) ^ b * (m : ℝ) := mul_le_mul_of_nonneg_right hJ (by positivity)
      _ = (m : ℝ) * ((∑ i, t i) / (m : ℝ)) ^ b := by ring
  exact hle.trans_eq (mul_div_rpow_eq b (Finset.sum_nonneg (fun i _ => ht i)) (by exact_mod_cast hm))

/-- Non-equality of the unweighted bound when the entries are not all equal. -/
private theorem column_jensen_ne_fin {m : ℕ} (hm : 0 < m) (b : ℝ) (hb0 : 0 < b) (hb1 : b < 1)
    (t : Fin m → ℝ) (ht : ∀ i, 0 ≤ t i) (hune : ¬ ∀ j k, t j = t k) :
    (∑ i, t i ^ b) ≠ (m : ℝ) ^ (1 - b) * (∑ i, t i) ^ b := by
  intro hEq
  exact hune ((PinchingColumnsEquality.equal_weights_equality hm b hb0 hb1 t ht).mp hEq)

private theorem column_jensen_lt_fin {m : ℕ} (hm : 0 < m) (b : ℝ) (hb0 : 0 < b) (hb1 : b < 1)
    (t : Fin m → ℝ) (ht : ∀ i, 0 ≤ t i) (hune : ¬ ∀ j k, t j = t k) :
    (∑ i, t i ^ b) < (m : ℝ) ^ (1 - b) * (∑ i, t i) ^ b :=
  lt_of_le_of_ne (column_jensen_le_fin hm b hb0.le hb1.le t ht)
    (column_jensen_ne_fin hm b hb0 hb1 t ht hune)

/-- If one column is not uniform, the sharp finite-column bound is strict. -/
theorem column_bound_fin_strict {I : Type*} [Fintype I] (n : I → ℕ) (hn : ∀ i, 1 ≤ n i)
    (b g : ℝ) (hb : 0 < b) (hbg : b < g) (hg1 : g < 1)
    (t : ∀ i, Fin (n i) → ℝ) (ht : ∀ i y, 0 ≤ t i y)
    (hbudget : (∑ i, (∑ y, t i y) ^ g) ≤ 1)
    (i0 : I) (hune : ¬ ∀ y z : Fin (n i0), t i0 y = t i0 z) :
    (∑ i, ∑ y, t i y ^ b) <
      (∑ i, (n i : ℝ) ^ (g * (1 - b) / (g - b))) ^ (1 - b / g) := by
  have hb1 : b < 1 := lt_trans hbg hg1
  have hcard_nonneg : ∀ i, 0 ≤ (n i : ℝ) := fun i => Nat.cast_nonneg _
  have hS_nonneg : ∀ i, 0 ≤ ∑ y, t i y := fun i => Finset.sum_nonneg (fun y _ => ht i y)
  have hle_all : ∀ i, (∑ y, t i y ^ b) ≤ (n i : ℝ) ^ (1 - b) * (∑ y, t i y) ^ b := by
    intro i
    exact column_jensen_le_fin (Nat.succ_le_iff.mp (hn i)) b hb.le (lt_trans hbg hg1).le
      (t i) (ht i)
  have hlt_i0 : (∑ y, t i0 y ^ b) < (n i0 : ℝ) ^ (1 - b) * (∑ y, t i0 y) ^ b :=
    column_jensen_lt_fin (Nat.succ_le_iff.mp (hn i0)) b hb hb1 (t i0) (ht i0) hune
  have hsum : (∑ i, ∑ y, t i y ^ b) <
      ∑ i, (n i : ℝ) ^ (1 - b) * (∑ y, t i y) ^ b := by
    refine Finset.sum_lt_sum (fun i hi => hle_all i) ?_
    exact ⟨i0, Finset.mem_univ i0, hlt_i0⟩
  have hsum2 := PinchingColumns.column_sums_bound b g hb hbg (fun i => (n i : ℝ))
    (fun i => ∑ y, t i y) hcard_nonneg hS_nonneg hbudget
  exact lt_of_lt_of_le hsum hsum2

#print axioms PinchingColumnsStrictness.column_bound_fin_strict

end PinchingColumnsStrictness