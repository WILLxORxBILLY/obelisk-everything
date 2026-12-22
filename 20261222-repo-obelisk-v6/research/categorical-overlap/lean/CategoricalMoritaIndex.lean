import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Scalar estimates for categorical overlap

Research lemmas for Theorems 1, 3 and 5. In the amplified rank-one comparison
on row i, slots t = (a,k) run over copies of the smaller simple summands.
The complex matrix T contains inner products of test-vector and input-vector
components within each a, with zero between different a. The estimate below
even allows arbitrary off-diagonal entries. The diagonal example is realized
by orthogonal reference vectors within each a and masses sₐ / Sᵢ.

The representation-theoretic part treats the dimension identities for
restriction and induction as inputs. These results address the scalar steps,
not the categorical construction, operator decomposition or reciprocity.
-/

set_option autoImplicit false

namespace CategoricalOverlap

open Finset

section Witness

variable {ι : Type*} [Fintype ι]

/-- The squared norm before applying the expectation, tested on one row. -/
noncomputable def before (T : ι → ι → ℂ) : ℝ :=
  ‖∑ t, T t t‖ ^ 2

/-- The contribution of that input row to its own output row.
The real numbers s t are repeated column weights, w is the row weight. -/
noncomputable def after (s : ι → ℝ) (w : ℝ) (T : ι → ι → ℂ) : ℝ :=
  w * ∑ t, (∑ u, ‖T t u‖ ^ 2) / s t

/-- Weighted Cauchy–Schwarz, with all cross terms in the expectation retained. -/
theorem weightedCS {s : ι → ℝ} (hs : ∀ t, 0 < s t) {w : ℝ} (hw : 0 < w)
    (T : ι → ι → ℂ) :
    before T ≤ ((∑ t, s t) / w) * after s w T := by
  unfold before after
  rw [← mul_assoc, div_mul_cancel₀ _ hw.ne']
  refine ((sq_le_sq₀ (norm_nonneg _) (sum_nonneg (fun _ _ => norm_nonneg _))).mpr
    (norm_sum_le univ (fun t => T t t))).trans ?_
  refine sum_sq_le_sum_mul_sum_of_sq_le_mul univ
    (fun t _ => (hs t).le) (fun t _ => div_nonneg
      (sum_nonneg (fun _ _ => sq_nonneg _)) (hs t).le) ?_
  intro t _
  rw [mul_div_cancel₀ _ (hs t).ne']
  exact single_le_sum (f := fun u => ‖T t u‖ ^ 2)
    (fun _ _ => sq_nonneg _) (mem_univ t)

/-- Diagonal inner products of the reference-assisted attaining vector. -/
noncomputable def diagonalTest [DecidableEq ι] (s : ι → ℝ) (t u : ι) : ℂ :=
  if u = t then ((s t / ∑ v, s v : ℝ) : ℂ) else 0

variable [Nonempty ι]

theorem masses_sum_one {s : ι → ℝ} (hs : ∀ t, 0 < s t) :
    ∑ t, s t / ∑ u, s u = 1 := by
  have hS : 0 < ∑ t, s t := sum_pos (fun t _ => hs t) univ_nonempty
  simp only [div_eq_mul_inv, ← sum_mul, mul_inv_cancel₀ hS.ne']

/-- Acceptance probabilities 1 and w / S for the attaining test. -/
theorem witness_probabilities [DecidableEq ι] {s : ι → ℝ} (hs : ∀ t, 0 < s t)
    (w : ℝ) :
    before (diagonalTest s) = 1 ∧ after s w (diagonalTest s) = w / ∑ t, s t := by
  have hS : 0 < ∑ t, s t := sum_pos (fun t _ => hs t) univ_nonempty
  constructor
  · simp only [before, diagonalTest, ite_true, ← Complex.ofReal_sum, masses_sum_one hs]
    simp
  · have row (t : ι) :
        (∑ u, ‖diagonalTest s t u‖ ^ 2) / s t =
          (s t / ∑ v, s v) * (∑ v, s v)⁻¹ := by
      rw [sum_eq_single t]
      · simp only [diagonalTest, ite_true, Complex.norm_of_nonneg
          (div_nonneg (hs t).le hS.le)]
        have ht := hs t
        field_simp
      · intro u _ hu
        simp [diagonalTest, hu]
      · simp
    unfold after
    simp only [row, ← sum_mul, masses_sum_one hs, one_mul]
    exact (div_eq_mul_inv _ _).symm

/-- The least domination factor for these finite quadratic forms is S / w. -/
theorem domination_iff {s : ι → ℝ} (hs : ∀ t, 0 < s t) {w : ℝ} (hw : 0 < w)
    (c : ℝ) :
    (∀ T, before T ≤ c * after s w T) ↔ (∑ t, s t) / w ≤ c := by
  classical
  constructor
  · intro h
    have hS : 0 < ∑ t, s t := sum_pos (fun t _ => hs t) univ_nonempty
    have hT := h (diagonalTest s)
    rw [(witness_probabilities hs w).1, (witness_probabilities hs w).2,
      ← mul_div_assoc, le_div_iff₀ hS, one_mul] at hT
    exact (div_le_iff₀ hw).mpr hT
  · intro hc T
    refine (weightedCS hs hw T).trans (mul_le_mul_of_nonneg_right hc ?_)
    unfold after
    exact mul_nonneg hw.le (sum_nonneg (fun t _ => div_nonneg
      (sum_nonneg (fun _ _ => sq_nonneg _)) (hs t).le))

end Witness

section Support

variable {H K : Type*} [Fintype H] [Nonempty H]

/-- The trace per minimal projection in the column a. -/
noncomputable def columnWeight (n : H → K → ℕ) (w : H → ℝ) (a : K) : ℝ :=
  ∑ i, (n i a : ℝ) * w i

/-- Maximum of the weighted inclusion ratios on represented H-types.
Only K-types in support contribute columns. -/
noncomputable def weightedIndex (support : Finset K) (n : H → K → ℕ)
    (w : H → ℝ) : ℝ :=
  univ.sup' univ_nonempty (fun i =>
    (∑ a ∈ support, (n i a : ℝ) * columnWeight n w a) / w i)

/-- Each occurrence of a column in row i gives one slot. -/
abbrev Slot (support : Finset K) (n : H → K → ℕ) (i : H) :=
  Σ a : support, Fin (n i a.val)

/-- Index as the sharp simultaneous constant for the scalar tests across
all represented rows, with the multiplicities expanded explicitly. -/
theorem weightedIndex_iff (support : Finset K) (n : H → K → ℕ) {w : H → ℝ}
    (hw : ∀ i, 0 < w i) (rows : ∀ i, ∃ a ∈ support, 0 < n i a) (c : ℝ) :
    weightedIndex support n w ≤ c ↔
      ∀ i, ∀ T : Slot support n i → Slot support n i → ℂ,
        before T ≤ c * after (fun t => columnWeight n w t.1.val) (w i) T := by
  unfold weightedIndex
  rw [sup'_le_iff]
  apply forall_congr'
  intro i
  simp only [mem_univ, forall_true_left]
  obtain ⟨a, ha, hn⟩ := rows i
  let _ : Nonempty (Slot support n i) := ⟨⟨⟨a, ha⟩, ⟨0, hn⟩⟩⟩
  let s : Slot support n i → ℝ := fun t => columnWeight n w t.1.val
  have hs (t : Slot support n i) : 0 < s t := by
    have ht : 0 < n i t.1.val := Nat.zero_lt_of_lt t.2.isLt
    unfold s columnWeight
    exact (mul_pos (Nat.cast_pos.mpr ht) (hw i)).trans_le
      (single_le_sum (f := fun j => (n j t.1.val : ℝ) * w j)
        (fun j _ => mul_nonneg (Nat.cast_nonneg _) (hw j).le) (mem_univ i))
  have hsum : ∑ t, s t = ∑ b ∈ support, (n i b : ℝ) * columnWeight n w b := by
    rw [Fintype.sum_sigma]
    simp only [s, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
    exact sum_coe_sort support (fun b => (n i b : ℝ) * columnWeight n w b)
  rw [← hsum]
  exact (domination_iff hs (hw i) c).symm

/-- The action of the Gram matrix M Mᵀ in row i. -/
noncomputable def gram (support : Finset K) (n : H → K → ℕ) (w : H → ℝ) (i : H) : ℝ :=
  ∑ a ∈ support, (n i a : ℝ) * columnWeight n w a

omit [Nonempty H] in
theorem gram_pairing (support : Finset K) (n : H → K → ℕ) (v w : H → ℝ) :
    ∑ i, v i * gram support n w i =
      ∑ a ∈ support, columnWeight n v a * columnWeight n w a := by
  unfold gram
  simp only [mul_sum]
  rw [sum_comm]
  refine sum_congr rfl (fun a _ => ?_)
  unfold columnWeight
  rw [sum_mul]
  exact sum_congr rfl (fun i _ => by ring)

/-- The total slack of the row inequalities, measured against an eigenvector. -/
theorem eigen_gap (support : Finset K) (n : H → K → ℕ) {v : H → ℝ}
    {r : ℝ} (eigen : ∀ i, gram support n v i = r * v i) (w : H → ℝ) :
    ∑ i, v i * (weightedIndex support n w * w i - gram support n w i) =
      (weightedIndex support n w - r) * ∑ i, v i * w i := by
  have symm : ∑ i, v i * gram support n w i = ∑ i, w i * gram support n v i := by
    rw [gram_pairing, gram_pairing]
    exact sum_congr rfl (fun _ _ => mul_comm _ _)
  simp only [mul_sub, sum_sub_distrib, symm, eigen, mul_sum]
  rw [← sum_sub_distrib]
  exact sum_congr rfl (fun _ _ => by ring)

theorem row_slack (support : Finset K) (n : H → K → ℕ) {w : H → ℝ}
    (hw : ∀ i, 0 < w i) (i : H) :
    0 ≤ weightedIndex support n w * w i - gram support n w i := by
  apply sub_nonneg.mpr
  apply (div_le_iff₀ (hw i)).mp
  exact le_sup' (fun j => gram support n w j / w j) (mem_univ i)

/-- Apply to a nonnegative Perron vector for the spectral-radius lower bound.
An eigenpair is an input. No irreducibility hypothesis is needed here. -/
theorem eigenvalue_le_index (support : Finset K) (n : H → K → ℕ)
    {v w : H → ℝ} (hw : ∀ i, 0 < w i) (hv : ∀ i, 0 ≤ v i)
    (hn : ∃ i, 0 < v i) {r : ℝ} (eigen : ∀ i, gram support n v i = r * v i) :
    r ≤ weightedIndex support n w := by
  obtain ⟨i, hi⟩ := hn
  have hp : 0 < ∑ j, v j * w j :=
    (mul_pos hi (hw i)).trans_le
      (single_le_sum (f := fun j => v j * w j)
        (fun j _ => mul_nonneg (hv j) (hw j).le) (mem_univ i))
  apply sub_nonneg.mp
  apply nonneg_of_mul_nonneg_left _ hp
  rw [← eigen_gap support n eigen w]
  exact sum_nonneg (fun j _ => mul_nonneg (hv j) (row_slack support n hw j))

/-- For a strictly positive Perron vector, equality holds exactly when w
is also an eigenvector for r. Uniqueness up to scale is a separate input. -/
theorem eigenvalue_eq_iff (support : Finset K) (n : H → K → ℕ)
    {v w : H → ℝ} (hw : ∀ i, 0 < w i) (hv : ∀ i, 0 < v i)
    {r : ℝ} (eigen : ∀ i, gram support n v i = r * v i) :
    weightedIndex support n w = r ↔ ∀ i, gram support n w i = r * w i := by
  constructor
  · intro h i
    have zero := eigen_gap support n eigen w
    rw [show weightedIndex support n w - r = 0 from sub_eq_zero.mpr h, zero_mul] at zero
    have hrow := (sum_eq_zero_iff_of_nonneg (fun j _ =>
      mul_nonneg (hv j).le (row_slack support n hw j))).mp zero i (mem_univ i)
    rw [h] at hrow
    exact (sub_eq_zero.mp ((mul_eq_zero.mp hrow).resolve_left (hv i).ne')).symm
  · intro he
    obtain ⟨i, _, hi⟩ := exists_mem_eq_sup' univ_nonempty
      (fun j => gram support n w j / w j)
    exact hi.trans ((div_eq_iff (hw i).ne').mpr (he i))

/-- Restriction dimensions identify the represented numerator. -/
theorem represented_formula (support : Finset K) (n : H → K → ℕ)
    (dH : H → ℝ) (dK : K → ℝ)
    (restriction : ∀ a ∈ support, columnWeight n dH a = dK a) :
    weightedIndex support n dH = univ.sup' univ_nonempty
      (fun i => (∑ a ∈ support, (n i a : ℝ) * dK a) / dH i) := by
  unfold weightedIndex
  congr 1
  funext i
  exact congrArg (fun x => x / dH i)
    (sum_congr rfl (fun a ha => by rw [restriction a ha]))

/-- The index bound and its sharp support criterion. H indexes the represented
subgroup types, K all ambient irreducibles, q the subgroup index. -/
theorem represented_support [Fintype K] (support : Finset K) (n : H → K → ℕ)
    {dH : H → ℝ} {dK : K → ℝ} (hH : ∀ i, 0 < dH i) (hK : ∀ a, 0 < dK a)
    (q : ℝ) (restriction : ∀ a ∈ support, columnWeight n dH a = dK a)
    (induction_dim : ∀ i, ∑ a, (n i a : ℝ) * dK a = q * dH i) :
    weightedIndex support n dH ≤ q ∧
      (weightedIndex support n dH = q ↔
        ∃ i, ∀ a, n i a ≠ 0 → a ∈ support) := by
  classical
  rw [represented_formula support n dH dK restriction]
  let f (i : H) (a : K) : ℝ := (n i a : ℝ) * dK a
  let ratio (i : H) : ℝ := (∑ a ∈ support, f i a) / dH i
  have hn (i : H) (a : K) : 0 ≤ f i a :=
    mul_nonneg (Nat.cast_nonneg _) (hK a).le
  have bound : univ.sup' univ_nonempty ratio ≤ q := by
    apply sup'_le
    intro i _
    apply (div_le_iff₀ (hH i)).mpr
    rw [← induction_dim i]
    exact sum_le_sum_of_subset_of_nonneg (subset_univ support)
      (fun a _ _ => hn i a)
  refine ⟨bound, ?_⟩
  constructor
  · intro he
    obtain ⟨i, _, hi⟩ := exists_mem_eq_sup' univ_nonempty ratio
    have heq : ratio i = q := hi.symm.trans he
    have hrest : ∑ a ∈ univ \ support, f i a = 0 := by
      rw [sum_sdiff_eq_sub (subset_univ support), (div_eq_iff (hH i).ne').mp heq]
      exact sub_eq_zero.mpr (induction_dim i)
    refine ⟨i, fun a ha => ?_⟩
    by_contra hmissing
    have hz := (sum_eq_zero_iff_of_nonneg (fun a _ => hn i a)).mp hrest a
      (mem_sdiff.mpr ⟨mem_univ a, hmissing⟩)
    exact (mul_ne_zero (Nat.cast_ne_zero.mpr ha) (hK a).ne') hz
  · rintro ⟨i, hi⟩
    have hsum : ∑ a ∈ support, f i a = ∑ a, f i a := by
      apply sum_subset (subset_univ support)
      intro a _ ha
      have hzero : n i a = 0 := by_contra (fun ne => ha (hi a ne))
      simp [f, hzero]
    have heq : ratio i = q := by
      apply (div_eq_iff (hH i).ne').mpr
      exact hsum.trans (induction_dim i)
    exact le_antisymm bound (heq.symm.le.trans (le_sup' ratio (mem_univ i)))

end Support

end CategoricalOverlap
