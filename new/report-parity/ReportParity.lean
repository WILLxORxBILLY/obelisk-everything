import Mathlib
import Saturation

/-!
A conditional consequence for reports in the CriticalCover namespace.
This file is a separate derivation for the discussion. An explicit law
on required sites is supplied. The source register is unchanged.

Use Lean 4.36.0 with Mathlib, and compile the original Saturation.lean
from 3-studies/memory-and-records/earlier/minimum-recovery/critical-cover/
first. Add its compiled module to LEAN_PATH.
-/

namespace ReportParity
open CriticalCover Finset

variable {I W : Type} [Fintype I] [DecidableEq I] [Fintype W]
variable (m : I → W → Bool) (p : W → ℝ)

/-- Walsh sign of a report for a subset of bit positions. -/
def sign (s : Finset I) (w : W) : ℝ :=
  ∏ i ∈ s, if m i w then (-1 : ℝ) else 1

def bias (s : Finset I) : ℝ := ∑ w, p w * sign m s w

omit [DecidableEq I] [Fintype W] in
/-- Any nonzero report has balanced Walsh signs across all subsets. -/
theorem cancel (h : Covers m) (w : W) : (∑ s : Finset I, sign m s w) = 0 := by
  obtain ⟨j,hj⟩ := pivot (h w)
  change m j w = true at hj
  unfold sign
  rw [← powerset_univ, ← prod_one_add]
  exact prod_eq_zero (mem_univ j) (by simp [hj])

/-- Summing biases over nonempty parities gives minus one. -/
theorem total (h : Covers m) (hp : ∑ w, p w = 1) :
    ∑ s ∈ (univ : Finset (Finset I)).erase ∅, bias m p s = -1 := by
  have all : (∑ s, bias m p s) = 0 := by
    unfold bias
    rw [sum_comm]
    simp_rw [← Finset.mul_sum, cancel m h, mul_zero, Finset.sum_const_zero]
  have empty : bias m p ∅ = 1 := by simp [bias,sign,hp]
  rw [← sum_erase_add _ _ (mem_univ ∅), empty] at all
  linarith

/-- Some nonempty parity has bias at most −1/(2^d−1), d the report width.
This conclusion does not require width minimality or closure under XOR. -/
theorem exists_bias (h : Covers m) (hp : ∑ w, p w = 1) :
    ∃ s : Finset I, s ≠ ∅ ∧ ((2 ^ Fintype.card I - 1 : ℕ) : ℝ) * bias m p s ≤ -1 := by
  let B := (univ : Finset (Finset I)).erase ∅
  have hm : (∑ s ∈ B, bias m p s) = -1 := total m p h hp
  have hb : B.Nonempty := by
    by_contra e
    rw [not_nonempty_iff_eq_empty.mp e, sum_empty] at hm
    norm_num at hm
  obtain ⟨s, hs, hs'⟩ := exists_min_image B (bias m p) hb
  refine ⟨s, (mem_erase.mp hs).1, ?_⟩
  have le : (∑ _t ∈ B, bias m p s) ≤ ∑ t ∈ B, bias m p t := sum_le_sum hs'
  have size : B.card = 2 ^ Fintype.card I - 1 := by
    simp [B,Finset.card_erase_of_mem,Fintype.card_finset]
  rw [hm, sum_const, nsmul_eq_mul, size] at le
  exact le

omit [Fintype I] [DecidableEq I] [Fintype W] in
theorem sign_values (s : Finset I) (w : W) : sign m s w = 1 ∨ sign m s w = -1 := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [sign]
  | @insert i s hi ih =>
    unfold sign at *
    rw [prod_insert hi]
    cases h : m i w <;> rcases ih with e | e <;> simp [e]

/-- Probability of odd parity under the supplied law. -/
noncomputable def oddProb (s : Finset I) : ℝ := ∑ w, p w * (if sign m s w = -1 then 1 else 0)

omit [Fintype I] [DecidableEq I] in
theorem odd_identity (hp : ∑ w, p w = 1) (s : Finset I) :
    1 - 2 * oddProb m p s = bias m p s := by
  unfold oddProb bias
  nth_rw 1 [← hp]
  rw [mul_sum, ← sum_sub_distrib]
  apply sum_congr rfl
  intro w _
  rcases sign_values m s w with h | h <;> norm_num [h]
  ring

/-- It is impossible for every nonempty parity of covered reports to carry
one bit of Shannon entropy. This refers to the *same* law for all parities. -/
theorem below_one (h : Covers m) (hp : ∑ w, p w = 1) (hw : ∀ w, 0 ≤ p w) :
    ∃ s : Finset I, s ≠ ∅ ∧ 1/2 < oddProb m p s ∧ oddProb m p s ≤ 1 ∧
      Real.binEntropy (oddProb m p s) / Real.log 2 < 1 := by
  obtain ⟨s,hs,le⟩ := exists_bias m p h hp
  have neg : bias m p s < 0 := by
    by_contra! ge
    have z := mul_nonneg (Nat.cast_nonneg (α := ℝ) (2 ^ Fintype.card I - 1)) ge
    linarith
  have large : 1/2 < oddProb m p s := by linarith [odd_identity m p hp s]
  refine ⟨s,hs,large,?_,?_⟩
  · apply le_trans _ hp.le
    apply Finset.sum_le_sum
    intro w _
    split <;> simp [hw w]
  · rw [div_lt_iff₀ (Real.log_pos (by norm_num : (1:ℝ) < 2)), one_mul,
        Real.binEntropy_lt_log_two]
    rw [← one_div]
    exact ne_of_gt large

#print axioms total
#print axioms below_one
#print axioms exists_bias
end ReportParity
