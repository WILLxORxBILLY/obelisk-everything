import Lean03.GeneralBounds
import Lean03.MinOneReduction

/-!
Scratch check, not part of the paper package.

`Lean03.GeneralBounds` and `Lean03.MinOneReduction` are the paper's files
`lean/GeneralBounds.lean` and `lean/MinOneReduction.lean`, unchanged, compiled as modules
under these names.

The conclusions of `FermionicMinOneReduction.schur_psd_implies_4x4_contraction` are exactly
the hypotheses of `FermionicGeneralBounds.general_11MC_nonnegative` and
`FermionicGeneralBounds.general_11MC_sharp_bounds` (with `a := a_eq`). The two theorems below
chain them and cancel the common positive factor `(1 + a_eq ^ 2) ^ 2`.
-/

/-- Lower side: `X ≤ Y`, from `general_11MC_nonnegative`. -/
theorem chain_min_one_nonneg (b j l1 l2 : ℝ)
    (hl1 : 0 < l1) (hl2 : 0 < l2)
    (hj_lt : j ^ 2 < l1 * l2)
    (h_psd_diag1 : 0 ≤ 1 - ((1 + j ^ 2 / (l1 * l2)) / (1 - j ^ 2 / (l1 * l2))) * l1)
    (h_psd_diag2 : 0 ≤ 1 - ((1 + j ^ 2 / (l1 * l2)) / (1 - j ^ 2 / (l1 * l2))) * l2)
    (h_psd_det :
      (b - ((1 + j ^ 2 / (l1 * l2)) / (1 - j ^ 2 / (l1 * l2))) * j) ^ 2 ≤
      (1 - ((1 + j ^ 2 / (l1 * l2)) / (1 - j ^ 2 / (l1 * l2))) * l1) *
      (1 - ((1 + j ^ 2 / (l1 * l2)) / (1 - j ^ 2 / (l1 * l2))) * l2)) :
    (1 + l1 ^ 2) * (1 + l2 ^ 2) + 2 * (b + j) ^ 2 * (1 + l1 * l2) + (b + j) ^ 4 ≤
      (1 + b ^ 2) * ((1 + l1) * (1 + l2) + (b + j) ^ 2) := by
  obtain ⟨⟨ha1, ha2⟩, ⟨hb1, hb2⟩, hP, hT, hid1, hid2⟩ :=
    FermionicMinOneReduction.schur_psd_implies_4x4_contraction b j l1 l2 hl1 hl2 hj_lt
      h_psd_diag1 h_psd_diag2 h_psd_det
  have key := FermionicGeneralBounds.general_11MC_nonnegative ha1 ha2 hb1 hb2 hP hT
  simp only at key hid1 hid2
  rw [hid1, hid2] at key
  have hpos : 0 < (1 + (-j / Real.sqrt (l1 * l2)) ^ 2) ^ 2 := by positivity
  exact le_of_mul_le_mul_left key hpos

/-- Upper side: `81 * Y ≤ 125 * X`, from the first half of `general_11MC_sharp_bounds`. -/
theorem chain_min_one_upper (b j l1 l2 : ℝ)
    (hl1 : 0 < l1) (hl2 : 0 < l2)
    (hj_lt : j ^ 2 < l1 * l2)
    (h_psd_diag1 : 0 ≤ 1 - ((1 + j ^ 2 / (l1 * l2)) / (1 - j ^ 2 / (l1 * l2))) * l1)
    (h_psd_diag2 : 0 ≤ 1 - ((1 + j ^ 2 / (l1 * l2)) / (1 - j ^ 2 / (l1 * l2))) * l2)
    (h_psd_det :
      (b - ((1 + j ^ 2 / (l1 * l2)) / (1 - j ^ 2 / (l1 * l2))) * j) ^ 2 ≤
      (1 - ((1 + j ^ 2 / (l1 * l2)) / (1 - j ^ 2 / (l1 * l2))) * l1) *
      (1 - ((1 + j ^ 2 / (l1 * l2)) / (1 - j ^ 2 / (l1 * l2))) * l2)) :
    81 * ((1 + b ^ 2) * ((1 + l1) * (1 + l2) + (b + j) ^ 2)) ≤
      125 * ((1 + l1 ^ 2) * (1 + l2 ^ 2) + 2 * (b + j) ^ 2 * (1 + l1 * l2) + (b + j) ^ 4) := by
  obtain ⟨⟨ha1, ha2⟩, ⟨hb1, hb2⟩, hP, hT, hid1, hid2⟩ :=
    FermionicMinOneReduction.schur_psd_implies_4x4_contraction b j l1 l2 hl1 hl2 hj_lt
      h_psd_diag1 h_psd_diag2 h_psd_det
  have key := FermionicGeneralBounds.general_11MC_sharp_bounds ha1 ha2 hb1 hb2 hP hT
  simp only at key hid1 hid2
  obtain ⟨key, -⟩ := key
  rw [hid1, hid2] at key
  have hpos : 0 < (1 + (-j / Real.sqrt (l1 * l2)) ^ 2) ^ 2 := by positivity
  rw [mul_left_comm (81 : ℝ), mul_left_comm (125 : ℝ)] at key
  exact le_of_mul_le_mul_left key hpos

#print axioms chain_min_one_nonneg
#print axioms chain_min_one_upper
