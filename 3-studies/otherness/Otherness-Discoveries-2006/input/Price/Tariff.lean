import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
Scalar price comparison for two local registers. The capacity inequality
and the physical implementations of the three endpoint budgets are separate
inputs. Here b, q count total classical bits and qubits, e is the shared
resource budget, and s is the extra capacity it enables across both arms.
-/

set_option autoImplicit false
namespace Tariff

noncomputable def rate (wC wQ δ : ℝ) : ℝ :=
  min wC (min (wQ / 2 + δ / 4) wQ)

/-- The Three Tariffs Theorem. Split q into q − s ordinary units and s units
with additional capacity. The latter require at least s / 2 shared units. -/
theorem split {b q e s g wC wQ δ : ℝ}
    (hb : 0 ≤ b) (hs : 0 ≤ s) (hsq : s ≤ q) (hse : s ≤ 2*e)
    (hg : g = b+q+s) (hd : 0 ≤ δ) :
    g * rate wC wQ δ ≤ wC*b + wQ*q + δ*e := by
  have hc : rate wC wQ δ ≤ wC := min_le_left _ _
  have hx : rate wC wQ δ ≤ wQ / 2 + δ / 4 :=
    (min_le_right _ _).trans (min_le_left _ _)
  have hq : rate wC wQ δ ≤ wQ :=
    (min_le_right _ _).trans (min_le_right _ _)
  subst g
  linarith only [mul_le_mul_of_nonneg_right hc hb,
    mul_le_mul_of_nonneg_right hq (sub_nonneg.mpr hsq),
    mul_le_mul_of_nonneg_right hx hs, mul_le_mul_of_nonneg_left hse hd]

/-- The total cost bound needs only a trial-weighted capacity lower bound. -/
theorem price {b q e s g R wC wQ δ : ℝ}
    (hb : 0 ≤ b) (hs : 0 ≤ s) (hsq : s ≤ q) (hse : s ≤ 2*e)
    (hg : g = b+q+s) (hc : 0 ≤ wC) (hq : 0 ≤ wQ) (hd : 0 ≤ δ)
    (hR : 0 ≤ R) (hcap : 16 * 175927 ≤ g*R) :
    16 * 175927 * rate wC wQ δ ≤ (wC*b + wQ*q + δ*e) * R := by
  have hr : 0 ≤ rate wC wQ δ := le_min hc (le_min (by positivity) hq)
  calc
    _ ≤ (g*R) * rate wC wQ δ := mul_le_mul_of_nonneg_right hcap hr
    _ = (g * rate wC wQ δ) * R := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_right (split hb hs hsq hse hg hd) hR

/-- Every endpoint has capacity 16 and satisfies the scalar constraints.
The coordinates in order are b, q, e, and s. -/
theorem endpoints {b q e s : ℝ}
    (h : (b,q,e,s) = (16,0,0,0) ∨ (b,q,e,s) = (0,8,4,8) ∨
      (b,q,e,s) = (0,16,0,0)) :
    0 ≤ b ∧ 0 ≤ q ∧ 0 ≤ e ∧ 0 ≤ s ∧ s ≤ q ∧ s ≤ 2*e ∧ b+q+s = 16 := by
  simp only [Prod.mk.injEq] at h
  rcases h with ⟨rfl,rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl,rfl⟩ | ⟨rfl,rfl,rfl,rfl⟩ <;>
    norm_num

/-- At least one of the three endpoints attains the price bound, including
ties. The endpoint realizing each of the three rates is explicit. -/
theorem attained (wC wQ δ : ℝ) :
    ∃ b q e s : ℝ, ((b,q,e,s) = (16,0,0,0) ∨ (b,q,e,s) = (0,8,4,8) ∨
      (b,q,e,s) = (0,16,0,0)) ∧
      (wC*b + wQ*q + δ*e) * 175927 = 16 * 175927 * rate wC wQ δ := by
  unfold rate
  rcases le_total wC (min (wQ / 2 + δ / 4) wQ) with h | h
  · rw [min_eq_left h]
    exact ⟨16,0,0,0, Or.inl rfl, by ring⟩
  rw [min_eq_right h]
  rcases le_total (wQ / 2 + δ / 4) wQ with h' | h'
  · rw [min_eq_left h']
    exact ⟨0,8,4,8, Or.inr (Or.inl rfl), by ring⟩
  · rw [min_eq_right h']
    exact ⟨0,16,0,0, Or.inr (Or.inr rfl), by ring⟩

end Tariff

#print axioms Tariff.split
#print axioms Tariff.price
#print axioms Tariff.endpoints
#print axioms Tariff.attained
