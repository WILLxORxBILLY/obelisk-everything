import Mathlib.Basic.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-! Opposite double boosts and the delay bound for finite weighted packets. -/
set_option autoImplicit false
namespace Split

noncomputable section

def plusTime (t x : ℝ) : ℝ := (5*t + 3*x) / 4
def plusSpace (t x : ℝ) : ℝ := (5*x + 3*t) / 4
def minusTime (t x : ℝ) : ℝ := (5*t - 3*x) / 4
def minusSpace (t x : ℝ) : ℝ := (5*x - 3*t) / 4
def forward (t x : ℝ) : ℝ := (17*t + 15*x) / 8
def backward (t x : ℝ) : ℝ := (17*t - 15*x) / 8

theorem twice_plus (t x : ℝ) :
    plusTime (plusTime t x) (plusSpace t x) = forward t x ∧
    plusSpace (plusTime t x) (plusSpace t x) = forward x t := by
  unfold plusTime plusSpace forward
  constructor <;> ring

theorem twice_minus (t x : ℝ) :
    minusTime (minusTime t x) (minusSpace t x) = backward t x ∧
    minusSpace (minusTime t x) (minusSpace t x) = backward x t := by
  unfold minusTime minusSpace backward
  constructor <;> ring

/-- One of the two boosted times exceeds T even with no assumption on x. -/
theorem outside {t x T : ℝ} (hT : 0 < T) (ht : T / 2 < t) :
    T < forward t x ∨ T < backward t x := by
  unfold forward backward
  by_cases h : 0 ≤ x
  · left
    linarith
  · right
    linarith

/-- The probability arithmetic does not require separate sign assumptions. -/
theorem delay_bound {a b d : ℝ} (hm : 3 / 4 ≤ a + b)
    (ha : a ≤ 2*d) (hb : b ≤ 2*d) : 3 / 16 ≤ d := by
  linarith

variable {ι : Type} (s : Finset ι) (w t x : ι → ℝ)

def lateMass (T : ℝ) : ℝ := ∑ i ∈ s, if T < t i then w i else 0

/-- Each late packet contributes to at least one of the two outside masses.
Overlap can only increase their sum. -/
theorem union_bound {T : ℝ} (hT : 0 < T) (hw : ∀ i ∈ s, 0 ≤ w i) :
    lateMass s w t (T / 2) ≤
      lateMass s w (fun i => forward (t i) (x i)) T +
      lateMass s w (fun i => backward (t i) (x i)) T := by
  unfold lateMass
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_le_sum fun i hi => ?_
  have h := hw i hi
  have hm (y : ℝ) : 0 ≤ (if T < y then w i else 0) := by
    split
    · exact h
    · exact le_rfl
  by_cases ht : T / 2 < t i
  · rw [ite_eq_left ht]
    rcases outside (x := x i) hT ht with hf | hb
    · rw [ite_eq_left hf]
      exact le_add_of_nonneg_right (hm _)
    · rw [ite_eq_left hb]
      exact le_add_of_nonneg_left (hm _)
  · rw [ite_eq_right ht]
    exact add_nonneg (hm _) (hm _)

theorem packet_bound {T d : ℝ} (hT : 0 < T) (hw : ∀ i ∈ s, 0 ≤ w i)
    (hlate : 3 / 4 ≤ lateMass s w t (T / 2))
    (hf : lateMass s w (fun i => forward (t i) (x i)) T ≤ 2*d)
    (hb : lateMass s w (fun i => backward (t i) (x i)) T ≤ 2*d) :
    3 / 16 ≤ d :=
  delay_bound (hlate.trans (union_bound s w t x hT hw)) hf hb

end

#print axioms twice_plus
#print axioms twice_minus
#print axioms outside
#print axioms delay_bound
#print axioms union_bound
#print axioms packet_bound

end Split
