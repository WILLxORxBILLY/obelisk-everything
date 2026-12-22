import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.Convex.Jensen
import Mathlib.Analysis.Convex.SpecificFunctions.Pow
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Equality case of Jensen for `x ^ b`

For `0 < b < 1` and nonnegative points, the weighted `b`-power mean equals the
`b`-power of the weighted mean iff all points agree. The strict concavity is
Mathlib's `Real.strictConcaveOn_rpow` on `Set.Ici 0`. The equal-weights special
case is the sharp finite-column uniformity statement.
-/

namespace PinchingColumnsEquality

/-- Weighted Jensen equality for the concave power `x ^ b`. -/
theorem jensen_rpow_eq_iff {ι : Type*} [Fintype ι] (b : ℝ) (hb₀ : 0 < b) (hb₁ : b < 1)
    (w : ι → ℝ) (hw : ∀ i ∈ (Finset.univ : Finset ι), 0 < w i)
    (hwsum : ∑ i, w i = 1)
    (p : ι → ℝ) (hp : ∀ i, 0 ≤ p i) :
    (∑ i, w i * (p i) ^ b) = (∑ i, w i * p i) ^ b ↔
      ∀ j k, p j = p k := by
  have hf : StrictConcaveOn ℝ (Set.Ici (0 : ℝ)) (fun x : ℝ => x ^ b) :=
    Real.strictConcaveOn_rpow hb₀ hb₁
  have hmem : ∀ i ∈ (Finset.univ : Finset ι), p i ∈ Set.Ici 0 := fun i _ => hp i
  have hJ := StrictConcaveOn.map_sum_eq_iff (s := Set.Ici 0) hf hw hwsum hmem
  constructor
  · intro h
    have h' : (∑ i, w i • p i) ^ b = ∑ i, w i • (p i) ^ b := by
      simpa [smul_eq_mul] using h.symm
    have h4 := hJ.mp h'
    intro j k
    have hj : j ∈ (Finset.univ : Finset ι) := by simp
    have hk : k ∈ (Finset.univ : Finset ι) := by simp
    have hpj : p j = ∑ i, w i * p i := by simpa [smul_eq_mul] using h4 j hj
    have hpk : p k = ∑ i, w i * p i := by simpa [smul_eq_mul] using h4 k hk
    rw [hpj, hpk]
  · intro hconst
    have h' : (∑ i, w i • p i) ^ b = ∑ i, w i • (p i) ^ b := by
      apply hJ.mpr
      intro j hj
      have hpj : p j = ∑ i, w i * p i := by
        have hall : ∀ i, p i = p j := fun i => hconst i j
        have hsum : (∑ i, w i * p i) = ∑ i, w i * p j := by
          apply Finset.sum_congr rfl
          intro i _
          rw [hall i]
        rw [hsum]
        calc p j = (∑ i, w i) * p j := by rw [hwsum, one_mul]
          _ = ∑ i, w i * p j := by rw [Finset.sum_mul]
      simpa [smul_eq_mul] using hpj
    exact h'.symm

/-- `n * (S / n) ^ b = n ^ (1 - b) * S ^ b` for `0 ≤ S`, `0 < n`. -/
private lemma mul_div_rpow_eq (b : ℝ) {S n : ℝ} (hS : 0 ≤ S) (hn : 0 < n) :
    n * (S / n) ^ b = (n : ℝ) ^ (1 - b) * S ^ b := by
  calc
    n * (S / n) ^ b = n * (S ^ b / n ^ b) := by rw [Real.div_rpow hS hn.le]
    _ = (n / n ^ b) * S ^ b := by field_simp
    _ = (n : ℝ) ^ (1 - b) * S ^ b := by
      rw [Real.rpow_sub hn 1 b, Real.rpow_one]

/-- `(n ^ (1 - b) * S ^ b) / n = S ^ b / n ^ b` for `0 ≤ S`, `0 < n`. -/
private lemma div_mul_div_rpow (b : ℝ) {S n : ℝ} (hn : 0 < n) :
    (n : ℝ) ^ (1 - b) * S ^ b / n = S ^ b / n ^ b := by
  have hsplit : (n : ℝ) ^ (1 - b) / n = (n ^ b) ⁻¹ := by
    rw [Real.rpow_sub hn 1 b, Real.rpow_one]
    field_simp
  calc
    (n : ℝ) ^ (1 - b) * S ^ b / n = ((n : ℝ) ^ (1 - b) / n) * S ^ b := by field_simp
    _ = (n ^ b) ⁻¹ * S ^ b := by rw [hsplit]
    _ = S ^ b * (n ^ b) ⁻¹ := by ring
    _ = S ^ b / n ^ b := by rw [div_eq_mul_inv]

/-- Equal-weights Jensen equality: with `n` equal weights `1 / n`, the uniform
`b`-power mean is a `b`-power of the arithmetic mean iff all entries agree. -/
theorem equal_weights_equality {n : ℕ} (hn : 0 < n) (b : ℝ) (hb₀ : 0 < b) (hb₁ : b < 1)
    (t : Fin n → ℝ) (ht : ∀ i, 0 ≤ t i) :
    (∑ i, t i ^ b) = (n : ℝ) ^ (1 - b) * (∑ i, t i) ^ b ↔
      ∀ j k, t j = t k := by
  have hwpos : ∀ i ∈ (Finset.univ : Finset (Fin n)), 0 < (1 / (n : ℝ)) := by
    intro i _
    simp [hn]
  have hwsum : (∑ i : Fin n, (1 / (n : ℝ))) = 1 := by
    rw [Finset.sum_const, Finset.card_fin, nsmul_eq_mul]
    field_simp
  have hgen := jensen_rpow_eq_iff b hb₀ hb₁ (fun _ => (1 / (n : ℝ))) hwpos hwsum t ht
  have hscale : (∑ i, (1 / (n : ℝ)) * t i ^ b) = (∑ i, (1 / (n : ℝ)) * t i) ^ b ↔
      (∑ i, t i ^ b) = (n : ℝ) ^ (1 - b) * (∑ i, t i) ^ b := by
    constructor
    · intro h
      have hT : (∑ i, (1 / (n : ℝ)) * t i ^ b) = (1 / (n : ℝ)) * (∑ i, t i ^ b) := by
        rw [Finset.mul_sum]
      have hS : (∑ i, (1 / (n : ℝ)) * t i) = (1 / (n : ℝ)) * (∑ i, t i) := by
        rw [Finset.mul_sum]
      rw [hT, hS] at h
      have hnR : (0 : ℝ) < n := by exact_mod_cast hn
      have hT' : (1 / (n : ℝ)) * (∑ i, t i ^ b) = (∑ i, t i ^ b) / (n : ℝ) := by ring
      have hS' : ((1 / (n : ℝ)) * (∑ i, t i)) ^ b = ((∑ i, t i) / (n : ℝ)) ^ b := by
        rw [show (1 / (n : ℝ)) * (∑ i, t i) = (∑ i, t i) / (n : ℝ) by ring]
      rw [hT', hS'] at h
      calc
        (∑ i, t i ^ b) = n * ((∑ i, t i ^ b) / (n : ℝ)) := (mul_div_cancel₀ _ hnR.ne').symm
        _ = n * ((∑ i, t i) / (n : ℝ)) ^ b := by rw [h]
        _ = (n : ℝ) ^ (1 - b) * (∑ i, t i) ^ b := mul_div_rpow_eq b (Finset.sum_nonneg (fun i _ => ht i)) hnR
    · intro h
      have hnR : (0 : ℝ) < n := by exact_mod_cast hn
      have hT : (∑ i, (1 / (n : ℝ)) * t i ^ b) = (1 / (n : ℝ)) * (∑ i, t i ^ b) := by
        rw [Finset.mul_sum]
      have hS : (∑ i, (1 / (n : ℝ)) * t i) = (1 / (n : ℝ)) * (∑ i, t i) := by
        rw [Finset.mul_sum]
      rw [hT, hS]
      calc
        (1 / (n : ℝ)) * (∑ i, t i ^ b) = (∑ i, t i ^ b) / (n : ℝ) := by ring
        _ = ((n : ℝ) ^ (1 - b) * (∑ i, t i) ^ b) / (n : ℝ) := by rw [h]
        _ = (∑ i, t i) ^ b / (n : ℝ) ^ b := div_mul_div_rpow b hnR
        _ = ((∑ i, t i) / (n : ℝ)) ^ b := by rw [Real.div_rpow (Finset.sum_nonneg (fun i _ => ht i)) hnR.le]
        _ = ((1 / (n : ℝ)) * (∑ i, t i)) ^ b := by
          rw [show (1 / (n : ℝ)) * (∑ i, t i) = (∑ i, t i) / (n : ℝ) by ring]
  exact hscale.symm.trans hgen

/-- Strict Jensen: if the nonnegative points are not all equal, the weighted
`b`-power mean is strictly below the `b`-power of the weighted mean. -/
theorem jensen_rpow_lt_of_not_all_eq {ι : Type*} [Fintype ι] (b : ℝ) (hb₀ : 0 < b) (hb₁ : b < 1)
    (w : ι → ℝ) (hw : ∀ i ∈ (Finset.univ : Finset ι), 0 < w i)
    (hwsum : ∑ i, w i = 1)
    (p : ι → ℝ) (hp : ∀ i, 0 ≤ p i)
    (hne : ¬ ∀ j k, p j = p k) :
    (∑ i, w i * (p i) ^ b) < (∑ i, w i * p i) ^ b := by
  have hle : (∑ i, w i * (p i) ^ b) ≤ (∑ i, w i * p i) ^ b := by
    have hJ := (Real.concaveOn_rpow hb₀.le hb₁.le).le_map_sum
      (t := Finset.univ) (w := w) (p := p)
      (fun i hi => (hw i hi).le) hwsum (fun i hi => hp i)
    simpa [smul_eq_mul] using hJ
  have hne' : (∑ i, w i * (p i) ^ b) ≠ (∑ i, w i * p i) ^ b := by
    intro hEq
    exact hne ((jensen_rpow_eq_iff b hb₀ hb₁ w hw hwsum p hp).mp hEq)
  exact lt_of_le_of_ne hle hne'

#print axioms jensen_rpow_eq_iff
#print axioms equal_weights_equality
#print axioms jensen_rpow_lt_of_not_all_eq

end PinchingColumnsEquality