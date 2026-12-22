import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
Scalar and finite-sum arguments for delayed questions without retained
coordination. The finite question type omits the constant mask. The
operator estimates and entropy curvature enter as separate hypotheses.
-/
set_option autoImplicit false

namespace Lock

open Finset

/-- The Reciprocal Tangent Theorem, on a single mask. -/
theorem pointwise {x b : ℝ} (hx : 0 < x) (hb : 0 < b)
    (P : Prop) [Decidable P] :
    (if P then 1 else b) - x ≤
      (1 - b^2) * (if P then 1 - x else 0) +
      b^2 * (1/x - 1/(if P then 1 else b)) := by
  by_cases h : P
  · simp only [ite_eq_left h]
    have a : 0 ≤ b^2 * (x - 1)^2 / x := by positivity
    have eq : (1 - b^2) * (1 - x) + b^2 * (1/x - 1/1) - (1 - x)
        = b^2 * (x - 1)^2 / x := by field_simp; ring
    rw [← sub_nonneg, eq]
    exact a
  · simp only [ite_eq_right h, mul_zero, zero_add]
    have a : 0 ≤ (x - b)^2 / x := by positivity
    have eq : b^2 * (1/x - 1/b) - (b - x)
        = (x - b)^2 / x := by field_simp; ring
    rw [← sub_nonneg, eq]
    exact a

/-- The Reciprocal Tangent Theorem. This implication needs no upper
bound on the strengths. -/
theorem tangent {T : Type*} [Fintype T] (K : T → Prop) [DecidablePred K]
    (β : T → ℝ) {b : ℝ} (pos : ∀ t, 0 < β t) (hb : 0 < b)
    (harm : (∑ t, 1 / β t) ≤ ∑ t, 1 / (if K t then 1 else b)) :
    (∑ t, ((if K t then 1 else b) - β t)) ≤
      (1 - b^2) * ∑ t ∈ univ.filter K, (1 - β t) := by
  have h := sum_le_sum (s := (univ : Finset T))
    (fun t _ => pointwise (pos t) hb (K t))
  rw [sum_add_distrib, ← mul_sum, ← mul_sum, ← sum_filter] at h
  have hs : (∑ t, (1 / β t - 1 / (if K t then 1 else b))) ≤ 0 := by
    rw [sum_sub_distrib]
    exact sub_nonpos.mpr harm
  exact h.trans (add_le_of_nonpos_right
    (mul_nonpos_of_nonneg_of_nonpos (sq_nonneg b) hs))

/-- The Entropy Margin Theorem. The hypotheses encode the reader's
quarter bound and the exact entropy bookkeeping identity. -/
theorem margin {D Γ m b loss shortfall E E₀ : ℝ}
    (hd : 0 < D) (hg : 0 ≤ Γ) (hm : 0 < m) (upper : m ≤ 3)
    (near : 1 - b^2 ≤ 1 / 3750) (loss0 : 0 ≤ loss)
    (quarter : loss ≤ 1000 * D * Γ) (tan : shortfall ≤ (1 - b^2) * loss)
    (ledger : E - E₀ = Γ - m * shortfall / D) :
    Γ / 5 ≤ E - E₀ := by
  have hc : shortfall ≤ (1 / 3750 : ℝ) * (1000 * D * Γ) :=
    tan.trans ((mul_le_mul_of_nonneg_right near loss0).trans
      (mul_le_mul_of_nonneg_left quarter (by norm_num)))
  have h := (mul_le_mul_of_nonneg_left hc hm.le).trans
    (mul_le_mul_of_nonneg_right upper (by positivity))
  have scaled : m * shortfall / D ≤ 4 * Γ / 5 := by
    apply (div_le_iff₀ hd).mpr
    linarith only [h]
  rw [ledger]
  linarith only [scaled]

/-- The Fixed-Reader Entropy Theorem, assuming the physical quarter
estimate. The entropy margin survives the full harmonic constraint. -/
theorem lock {T : Type*} [Fintype T] (K : T → Prop) [DecidablePred K]
    (β : T → ℝ) {b D Γ m E E₀ : ℝ}
    (pos : ∀ t, 0 < β t) (top : ∀ t, β t ≤ 1)
    (hb : 0 < b) (near : 1 - b^2 ≤ 1 / 3750)
    (hd : 0 < D) (hg : 0 ≤ Γ) (hm : 0 < m) (upper : m ≤ 3)
    (harm : (∑ t, 1 / β t) ≤ ∑ t, 1 / (if K t then 1 else b))
    (quarter : (∑ t ∈ univ.filter K, (1 - β t)) ≤ 1000 * D * Γ)
    (ledger : E - E₀ = Γ - m * (∑ t, ((if K t then 1 else b) - β t)) / D) :
    Γ / 5 ≤ E - E₀ := by
  exact margin hd hg hm upper near
    (sum_nonneg fun i _ => sub_nonneg.mpr (top i)) quarter
    (tangent K β pos hb harm) ledger

/-- The Weighted Mismatch Theorem. For each component, J is the mean
of its two local entropy slacks and M is the normalized joint mismatch.
The mask defect L is in unnormalized units. No rank assumption enters. -/
theorem weighted {I : Type*} [Fintype I] (w J M L : I → ℝ)
    {m D Γ loss : ℝ} (hd : 0 < D) (hm : 1 ≤ m)
    (hw : ∀ i, 0 ≤ w i) (hj : ∀ i, 0 ≤ J i) (hr : ∀ i, 0 ≤ M i)
    (localBound : ∀ i, L i ≤ 1000 * D * (J i + M i))
    (hLoss : loss ≤ ∑ i, w i * L i)
    (hLedger : Γ = ∑ i, w i * (J i + m * M i)) :
    0 ≤ Γ ∧ loss ≤ 1000 * D * Γ := by
  have hm0 : 0 ≤ m := zero_le_one.trans hm
  rw [hLedger]
  constructor
  · exact sum_nonneg fun i _ => mul_nonneg (hw i)
      (add_nonneg (hj i) (mul_nonneg hm0 (hr i)))
  · rw [mul_sum]
    refine hLoss.trans (sum_le_sum fun i _ => ?_)
    rw [mul_left_comm (1000 * D) (w i)]
    refine mul_le_mul_of_nonneg_left ((localBound i).trans ?_) (hw i)
    exact mul_le_mul_of_nonneg_left
      (add_le_add_right (le_mul_of_one_le_left (hr i) hm) (J i))
      (by positivity)

end Lock

#print axioms Lock.pointwise
#print axioms Lock.tangent
#print axioms Lock.margin
#print axioms Lock.lock
#print axioms Lock.weighted
