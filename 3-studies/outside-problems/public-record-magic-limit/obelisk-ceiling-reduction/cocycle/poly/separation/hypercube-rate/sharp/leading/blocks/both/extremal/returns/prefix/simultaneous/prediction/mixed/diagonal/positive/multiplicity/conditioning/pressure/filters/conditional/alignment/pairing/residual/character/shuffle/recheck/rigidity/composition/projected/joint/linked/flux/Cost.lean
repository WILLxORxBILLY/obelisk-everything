import Filter
open Finset
namespace Flux
noncomputable section
-- A signed average of the Boolean upper-set test.
-- The data are the signed shell weights, containment probabilities, multiplier
-- errors and the identity from expanding the product of (1 - character).
theorem signedCost {ι κ : Type} (s : Finset ι) (t : Finset κ)
    (w hit : ι → ℝ) (defect : κ → ℝ) (eps bound c : ℝ)
    (hc : 0 ≤ c)
    (row : ∀ i ∈ s, 0 ≤ hit i ∧ hit i ≤ bound)
    (test : ∀ j ∈ t, -eps ≤ defect j)
    (identity : 1 + ∑ j ∈ t, defect j = c * ∑ i ∈ s, w i * hit i) :
    1 - (t.card:ℝ)*eps ≤ c * bound * ∑ i ∈ s, |w i| := by
  have lo : ∑ j ∈ t, -eps ≤ ∑ j ∈ t, defect j := sum_le_sum test
  have hi : ∑ i ∈ s, w i*hit i ≤ ∑ i ∈ s, bound*|w i| := by
    apply sum_le_sum
    intro i hi
    rw [mul_comm bound]
    exact mul_le_mul (le_abs_self _) (row i hi).2 (row i hi).1 (abs_nonneg _)
  rw [← mul_sum] at hi
  rw [sum_const,nsmul_eq_mul] at lo
  rw [mul_assoc c]
  apply le_trans _ (mul_le_mul_of_nonneg_left hi hc)
  linarith

-- Deterministic amplification of an additive error.
theorem sensitivity {ι : Type} (s : Finset ι) (w a b : ι → ℝ)
    (eps : ℝ) (h : ∀ i ∈ s, |a i-b i| ≤ eps) :
    |∑ i ∈ s, w i * a i - ∑ i ∈ s, w i*b i| ≤ (∑ i ∈ s, |w i|) * eps := by
  rw [← sum_sub_distrib, sum_mul]
  apply le_trans (abs_sum_le_sum_abs _ _)
  apply sum_le_sum
  intro i hi
  rw [← mul_sub,abs_mul]
  exact mul_le_mul_of_nonneg_left (h i hi) (abs_nonneg _)

-- Bounded Q implies a vanishing K term on every fixed sublevel set.
theorem sublevel (F Q s K R t a err cap r : ℝ)
    (hr : 0 < r) (ha : t < a) (u : Q ≤ cap)
    (h : (a-t)*(r*s)-R ≤ Q) (d : K ≤ s+err)
    (prior : F ≤ Q+40*K+err) :
    F ≤ Q + 40*((cap+R)/(a-t)/r)+41*err := by
  have k := finiteRepair a t R Q r s ha h
  have q : s ≤ (cap+R)/(a-t)/r := by
    apply (le_div_iff₀ hr).mpr
    rw [mul_comm s]
    exact k.trans (div_le_div_of_nonneg_right (by linarith) (by linarith))
  linarith
end
end Flux
#print axioms Flux.signedCost
#print axioms Flux.sensitivity
#print axioms Flux.sublevel
