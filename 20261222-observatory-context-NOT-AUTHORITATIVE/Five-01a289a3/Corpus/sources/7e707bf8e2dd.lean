import Obelisk.Primitives
import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.IntervalCases

/-! Standalone study. Choose a rational meridian, binary interval flips and
a finite row table. The spectral certificate is supplied as a quadratic bound. -/
namespace RecordFuture

open Obelisk

theorem endpoints (a b : Rat) (ha : 0 ≤ a) (hab : a ≤ b) (hb : b < 1) :
    let p : Pt Rat Unit := ⟨1-a, (), b⟩
    IsCell p ∧ (verticalSetpoint p).h = a ∧ (radialSetpoint p).h = b := by
  simp only [IsCell, IsExteriorSite, TwoSetpointAdmissible, InCone,
    radialSetpoint, verticalSetpoint]
  grind

def segment (i j t : ℕ) : Bool := decide (i ≤ t ∧ t < j)

theorem charge (i j t : ℕ) (h : 0 < i) (hij : i < j) :
    (segment i j (t-1) != segment i j t) = decide (t = i ∨ t = j) := by
  simp [segment]
  grind

open Finset
variable {X F E : Type} [Fintype X] [Fintype F] [Fintype E]

theorem average (a : F → X → ℝ) (l r : E → X) (v L : ℝ)
    (norm : ∀ x, ∑ f, a f x ^ 2 = 1)
    (edge : ∀ e, v ≤ ∑ f, a f (l e) * a f (r e))
    (row : ∀ f, 2 * (∑ e, a f (l e) * a f (r e)) ≤ L * ∑ x, a f x ^ 2) :
    2 * (Fintype.card E : ℝ) * v ≤ L * Fintype.card X := by
  calc
    _ = 2 * ∑ _e : E, v := by simp [mul_assoc]
    _ ≤ 2 * ∑ e, ∑ f, a f (l e) * a f (r e) :=
      mul_le_mul_of_nonneg_left (sum_le_sum fun e _ => edge e) (by norm_num)
    _ = ∑ f, 2 * ∑ e, a f (l e) * a f (r e) := by
      rw [sum_comm, mul_sum]
    _ ≤ ∑ f, L * ∑ x, a f x ^ 2 := sum_le_sum fun f _ => row f
    _ = _ := by rw [← mul_sum, sum_comm]; simp [norm]

theorem triple (a b c : ℝ) :
    2 * (a*b + b*c + c*a) ≤ a^2 + b^2 + c^2 + (a^2 + b^2 + c^2) := by
  nlinarith [sq_nonneg (a-b), sq_nonneg (b-c), sq_nonneg (c-a)]

#print axioms endpoints
#print axioms charge
#print axioms average
#print axioms triple
/-- The branch tradeoff at eight charge positions, assuming the affine
direction count and the dimension bound on conditional failure. -/
theorem branch (h : ℕ) (hh : h ≤ 7) (v e : ℝ) (he : 0 ≤ e)
    (hv : 56 * v ≤ (h : ℝ) * (h + 1))
    (err : (2:ℝ)^h * (1-e) ≤ 8) :
    v ≤ 3/14 + 88/105 * e := by
  interval_cases h <;> norm_num at hv err <;> linarith

theorem witness (v e : ℝ) (hv : v ≤ 3/14 + 88/105 * e)
    (he : e < 15/352) : v < 1/4 := by linarith

#print axioms branch
#print axioms witness
end RecordFuture
