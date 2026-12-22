import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
Harmonic capacity and the eight-generator whole-unit price comparison.
Inputs to these lemmas are real coefficient bounds, not a postulated
physical model. The derivation of the coefficients from local encoders
and the lower bound on the number of trials are separate arguments.
-/

set_option autoImplicit false
namespace Capacity
open Finset

/-- The Harmonic Capacity Theorem. The finite index set omits the neutral
question. The termwise coefficient estimate suffices for this direction. -/
theorem harmonic {T : Type*} [Fintype T] (β a b : T → ℝ) {mA mB : ℝ}
    (pos : ∀ t, 0 < β t) (coef : ∀ t, β t ≤ a t * b t)
    (left : ∑ t, a t ^ 2 ≤ mA) (right : ∑ t, b t ^ 2 ≤ mB) :
    (Fintype.card T : ℝ)^4 ≤ (∑ t, (β t)⁻¹)^2 * (mA * mB) := by
  have hsum : 0 ≤ ∑ t, β t := sum_nonneg fun t _ => (pos t).le
  have hc : (Fintype.card T : ℝ)^2 ≤ (∑ t, (β t)⁻¹) * ∑ t, β t := by
    have j := sum_sq_le_sum_mul_sum_of_sq_le_mul
        (r := fun _ : T => (1 : ℝ)) (f := fun t => (β t)⁻¹) (g := β) univ
        (fun t _ => inv_nonneg.mpr (pos t).le)
        (fun t _ => (pos t).le)
        (fun t _ => by simp [inv_mul_cancel₀ (pos t).ne'])
    simpa using j
  have hc2 : (Fintype.card T : ℝ)^4 ≤ (∑ t, (β t)⁻¹)^2 * (∑ t, β t)^2 := by
    rw [← mul_pow, show (4:ℕ) = 2*2 by decide, pow_mul]
    exact pow_le_pow_left₀ (sq_nonneg _) hc 2
  have ca : 0 ≤ ∑ t, a t ^ 2 := sum_nonneg fun t _ => sq_nonneg _
  have cb : 0 ≤ ∑ t, b t ^ 2 := sum_nonneg fun t _ => sq_nonneg _
  have bound : (∑ t, β t)^2 ≤ mA * mB := by
    calc
      _ ≤ (∑ t, a t * b t)^2 :=
        pow_le_pow_left₀ hsum (sum_le_sum fun t _ => coef t) 2
      _ ≤ (∑ t, a t ^ 2) * ∑ t, b t ^ 2 := sum_mul_sq_le_sq_mul_sq univ a b
      _ ≤ _ := mul_le_mul left right cb (ca.trans left)
  exact hc2.trans (mul_le_mul_of_nonneg_left bound (sq_nonneg _))

/-- The only finite enumeration needed in the price comparison.
The exponent coefficient is 1 for classical and 2 for quantum. -/
theorem arithmetic {g c : ℕ} (kind : c = 1 ∨ c = 2)
    (lo : 1 ≤ g) (hi : g < 16 / c) :
    (2 * ((16 / c : ℕ) : ℝ) * 175927 + 3 * g) * 2^(c*g) ≤
      3 * (g : ℝ) * 255^4 := by
  rcases kind with rfl | rfl
  · norm_num at hi
    interval_cases g <;> norm_num
  · norm_num at hi
    interval_cases g <;> norm_num

/-- If the reliability argument gives the stated real trial lower bound,
no smaller whole-budget design beats the reference capacity charge. -/
theorem price {g c : ℕ} (kind : c = 1 ∨ c = 2)
    (lo : 1 ≤ g) (hi : g < 16 / c) {H R mA mB : ℝ}
    (harm : 255^4 ≤ H^2 * (mA*mB)) (size : mA*mB ≤ 2^(c*g))
    (trials : (3:ℝ)/2 * (H^2 - 1) < R) :
    (((16 / c : ℕ) : ℝ) * 175927) < (g : ℝ)*R := by
  have gh : 0 < (g:ℝ) := by exact_mod_cast lo
  have power : 0 < (2:ℝ)^(c*g) := by positivity
  have weight : 0 < 3 * (g:ℝ) := by positivity
  have h := harm.trans (mul_le_mul_of_nonneg_left size (sq_nonneg _))
  have h1 := (arithmetic kind lo hi).trans (mul_le_mul_of_nonneg_left h weight.le)
  rw [← mul_assoc] at h1
  have h2 := (mul_le_mul_iff_left₀ power).mp h1
  have h3 := mul_lt_mul_of_pos_left trials gh
  linarith only [h2,h3]

end Capacity

#print axioms Capacity.harmonic
#print axioms Capacity.arithmetic
#print axioms Capacity.price
