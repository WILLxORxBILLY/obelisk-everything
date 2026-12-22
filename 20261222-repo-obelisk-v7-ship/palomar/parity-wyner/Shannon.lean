module

public import ParityModel

public import Mathlib.Analysis.SpecialFunctions.BinaryEntropy
public import Mathlib.Analysis.Convex.Deriv
public import Mathlib.Analysis.Convex.Jensen
public import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.FunProp
public import Mathlib.Tactic.GCongr

/-! Finite probability laws and Shannon entropy in nats. -/

@[expose] public section

namespace Shannon

open Finset Real

noncomputable section

/-! ## 1. Relative entropy and Gibbs's inequality -/

section Gibbs

variable {ι : Type*} [Fintype ι]

/-- The relative entropy `Σ p log (p / q)` (`Real.log 0 = 0`, so places with `p = 0` add nothing). -/
def relEnt (p q : ι → ℝ) : ℝ := ∑ i, p i * Real.log (p i / q i)

theorem gibbs_pt {s t : ℝ} (hs : 0 ≤ s) (ht : 0 ≤ t) (hst : 0 < s → 0 < t) :
    s - t ≤ s * Real.log (s / t) := by
  rcases hs.lt_or_eq with hs' | hs'
  · have ht' := hst hs'
    have h1 : Real.log (t / s) ≤ t / s - 1 := Real.log_le_sub_one_of_pos (div_pos ht' hs')
    have h2 : Real.log (s / t) = - Real.log (t / s) := by
      rw [← Real.log_inv, inv_div]
    have h3 := mul_le_mul_of_nonneg_left h1 hs'.le
    have h4 : s * (t / s - 1) = t - s := by field_simp
    rw [h2, mul_neg]
    linarith
  · subst hs'
    simp only [zero_sub, zero_mul, neg_nonpos]
    exact ht

theorem gibbs_pt_strict {s t : ℝ} (hs : 0 < s) (ht : 0 < t) (hne : s ≠ t) :
    s - t < s * Real.log (s / t) := by
  have hx : t / s ≠ 1 := by
    intro h
    apply hne
    field_simp at h
    linarith
  have h1 : Real.log (t / s) < t / s - 1 := Real.log_lt_sub_one_of_pos (div_pos ht hs) hx
  have h2 : Real.log (s / t) = - Real.log (t / s) := by
    rw [← Real.log_inv, inv_div]
  have h3 := mul_lt_mul_of_pos_left h1 hs
  have h4 : s * (t / s - 1) = t - s := by field_simp
  rw [h2, mul_neg]
  linarith

theorem relEnt_ge_sub {p q : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (hq : ∀ i, 0 ≤ q i)
    (hpq : ∀ i, 0 < p i → 0 < q i) : ∑ i, p i - ∑ i, q i ≤ relEnt p q := by
  rw [← Finset.sum_sub_distrib]
  exact Finset.sum_le_sum fun i _ => gibbs_pt (hp i) (hq i) (hpq i)

/-- **Gibbs.** Nonnegative `p`, `q` with equal totals and `q > 0` wherever `p > 0`. -/
theorem relEnt_nonneg {p q : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (hq : ∀ i, 0 ≤ q i)
    (hpq : ∀ i, 0 < p i → 0 < q i) (htot : ∑ i, p i = ∑ i, q i) : 0 ≤ relEnt p q := by
  have := relEnt_ge_sub hp hq hpq
  linarith

end Gibbs
/-! ## 3. Shannon entropy -/

section Entropy

variable {ι : Type*} [Fintype ι]

/-- `relEnt p q = Σ p log p − Σ p log q` when `q > 0` wherever `p > 0` (no positivity of `p`
needed: places with `p = 0` add nothing to either side). -/
theorem relEnt_eq_sub {p q : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (hpq : ∀ i, 0 < p i → 0 < q i) :
    relEnt p q = -ent p - ∑ i, p i * Real.log (q i) := by
  unfold relEnt ent
  rw [← Finset.sum_neg_distrib, ← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rcases (hp i).lt_or_eq with h | h
  · rw [Real.log_div h.ne' (hpq i h).ne', negMulLog]; ring
  · rw [← h]; simp

end Entropy

end
end Shannon
