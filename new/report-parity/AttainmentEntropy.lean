import Attainment

/-!
A sharp bound on the smallest binary entropy amongst nonempty report parities.
All entropies are in bits. The law on the finite nonempty bank is held fixed.
-/
namespace ReportParity
open CriticalCover Finset
variable {I W : Type} [Fintype I] [DecidableEq I] [Fintype W] [Nonempty W]
variable (m : I → W → Bool) (p : W → ℝ)

/-- Odd probability at equality, for a word indexed by I. -/
noncomputable def oddThreshold (I : Type) [Fintype I] : ℝ :=
  (1 + 1 / ((2:ℝ)^Fintype.card I - 1)) / 2

/-- Binary entropy in bits. -/
noncomputable def bits (q : ℝ) : ℝ := Real.binEntropy q / Real.log 2

omit [DecidableEq I] [Fintype W] in
theorem threshold_gt_half (h : Covers m) : (2:ℝ)⁻¹ < oddThreshold I := by
  unfold oddThreshold
  rw [← one_div]
  linarith [one_div_pos.mpr (denominator_pos m h)]

omit [DecidableEq I] [Fintype W] in
theorem threshold_lt_one_bit (h : Covers m) : bits (oddThreshold I) < 1 := by
  unfold bits
  rw [div_lt_iff₀ (Real.log_pos (by norm_num : (1:ℝ) < 2)), one_mul,
      Real.binEntropy_lt_log_two]
  exact (threshold_gt_half m h).ne'

omit [Fintype I] [DecidableEq I] [Nonempty W] in
theorem odd_le_one (hp : ∑ w, p w = 1) (hw : ∀ w, 0 ≤ p w) (s : Finset I) :
    oddProb m p s ≤ 1 := by
  apply le_trans _ hp.le
  unfold oddProb
  apply sum_le_sum
  intro w _
  split <;> simp [hw w]

theorem bits_strictAntiOn : StrictAntiOn bits (Set.Icc (2:ℝ)⁻¹ 1) := by
  intro x hx y hy hxy
  exact div_lt_div_of_pos_right (Real.binEntropy_strictAntiOn hx hy hxy)
    (Real.log_pos (by norm_num : (1:ℝ) < 2))

/-- Every probability law has some parity at or below the entropy bound. -/
theorem entropy_bound (h : Covers m) (hp : ∑ w, p w = 1) (hw : ∀ w, 0 ≤ p w) :
    ∃ s : Finset I, s ≠ ∅ ∧ oddThreshold I ≤ oddProb m p s ∧
      bits (oddProb m p s) ≤ bits (oddThreshold I) ∧ bits (oddThreshold I) < 1 := by
  obtain ⟨s,hs,le⟩ := exists_bias m p h hp
  rw [Nat.cast_sub (Nat.one_le_pow _ _ (by decide)), Nat.cast_pow, Nat.cast_ofNat,
      Nat.cast_one] at le
  have hb : bias m p s ≤ -1 / ((2:ℝ)^Fintype.card I - 1) :=
    (le_div_iff₀ (denominator_pos m h)).mpr ((mul_comm _ _).trans_le le)
  have large : oddThreshold I ≤ oddProb m p s := by
    unfold oddThreshold
    rw [neg_div] at hb
    linarith [odd_identity m p hp s]
  have upper := odd_le_one m p hp hw s
  have lower := (threshold_gt_half m h).le
  exact ⟨s,hs,large,bits_strictAntiOn.antitoneOn
    ⟨lower, large.trans upper⟩ ⟨lower.trans large, upper⟩ large, threshold_lt_one_bit m h⟩

/-- Meeting the entropy threshold on every parity and meeting the one-sided
bias threshold on every parity are equivalent for this fixed law. -/
theorem entropy_iff_bias (h : Covers m) (hp : ∑ w, p w = 1) (hw : ∀ w, 0 ≤ p w) :
    (∀ s : Finset I, s ≠ ∅ → bits (oddThreshold I) ≤ bits (oddProb m p s)) ↔
    (∀ s : Finset I, s ≠ ∅ → -1 / ((2:ℝ)^Fintype.card I - 1) ≤ bias m p s) := by
  constructor
  · intro he s hs
    by_contra! bad
    have large : oddThreshold I < oddProb m p s := by
      unfold oddThreshold
      rw [neg_div] at bad
      linarith [odd_identity m p hp s]
    have upper := odd_le_one m p hp hw s
    have lower := (threshold_gt_half m h).le
    exact (bits_strictAntiOn ⟨lower, large.le.trans upper⟩
      ⟨lower.trans large.le,upper⟩ large).not_ge (he s hs)
  · intro hb s hs
    have eq := (sharp m p h hp hb).1 s hs
    have prob : oddProb m p s = oddThreshold I := by
      unfold oddThreshold
      rw [neg_div] at eq
      linarith [odd_identity m p hp s]
    rw [prob]

/-- Equality for the worst entropy forces every odd probability and every
nonblank report mass. Individual site weights need not be unique. -/
theorem entropy_sharp (h : Covers m) (hp : ∑ w, p w = 1) (hw : ∀ w, 0 ≤ p w)
    (he : ∀ s : Finset I, s ≠ ∅ → bits (oddThreshold I) ≤ bits (oddProb m p s)) :
    (∀ s : Finset I, s ≠ ∅ → oddProb m p s = oddThreshold I) ∧
    (∀ v : I → Bool, v ≠ blank I → reportMass m p v = 1 / ((2:ℝ)^Fintype.card I - 1)) := by
  obtain ⟨eq,mass⟩ := sharp m p h hp ((entropy_iff_bias m p h hp hw).mp he)
  refine ⟨?_,mass⟩
  intro s hs
  have hb := eq s hs
  unfold oddThreshold
  rw [neg_div] at hb
  linarith [odd_identity m p hp s]

/-- The sharp worst-parity entropy is achievable exactly when the bank
realizes every nonblank report. -/
theorem entropy_attainment (h : Covers m) :
    (∀ v : I → Bool, v ≠ blank I → ∃ w, col m w = v) ↔
    ∃ p : W → ℝ, (∀ w, 0 ≤ p w) ∧ (∑ w, p w) = 1 ∧
      ∀ s : Finset I, s ≠ ∅ → bits (oddThreshold I) ≤ bits (oddProb m p s) := by
  rw [attainment m h]
  constructor
  · rintro ⟨p,hw,hp,hb⟩
    exact ⟨p,hw,hp,(entropy_iff_bias m p h hp hw).mpr hb⟩
  · rintro ⟨p,hw,hp,he⟩
    exact ⟨p,hw,hp,(entropy_iff_bias m p h hp hw).mp he⟩

#print axioms entropy_bound
#print axioms entropy_iff_bias
#print axioms entropy_sharp
#print axioms entropy_attainment
end ReportParity
