import PhaseGain
import Inevitable

/-!
# Two preparations and one comparison
The input states have coefficients v and v*z respectively. Projecting
their product onto the antisymmetric pair at x,y gives the probability
defined below. The last theorem uses the separate normalized-palette
extension semantics of the finite clause construction.
-/
set_option autoImplicit false
noncomputable section
namespace TwoInputs
open scoped Classical

def click (a b z w : ℂ) : ℝ :=
  Complex.normSq (a * (b*w) - b * (a*z)) / 2

theorem intensity (a b z w : ℂ) :
    click a b z w = Complex.normSq a * Complex.normSq b * PhaseGain.gain z w / 2 := by
  unfold click PhaseGain.gain
  rw [show a*(b*w) - b*(a*z) = -(a*b*(z-w)) by ring, Complex.normSq_neg, map_mul, map_mul]

variable {X : Type*} {H : X → X → X → Prop} {z : X → ℂ}

theorem detection (hj : Phase.Joined H) (hz : Phase.Flat H z) (x y : X)
    (a b : ℂ) :
    click a b (z x) (z y) = if z x = z y then 0 else
      3 * Complex.normSq a * Complex.normSq b / 2 := by
  rw [intensity, PhaseGain.unit_cubes (hz.1 x) (hz.1 y) (Phase.cubic hj hz y x)]
  split <;> ring

theorem active (hj : Phase.Joined H) (hz : Phase.Flat H z) (x y : X)
    {a b : ℂ} (ha : 0 < Complex.normSq a) (hb : 0 < Complex.normSq b)
    {n : ℝ} (hn : 0 < n) :
    0 < 12*(click a b (z x) (z y)/n)^2 ↔ z x ≠ z y := by
  rw [detection hj hz]
  split <;> rename_i h
  · simp [h]
  · exact iff_of_true (by positivity) h

open Inevitable
/-- The Boolean palette contains false (0) and true (1).
Compare false with the *negated* switch. -/
theorem fallback (s : Bool) :
    (PhaseGain.six (Phase.ray 0) (Phase.ray (bit (!s))) =
      if s then 0 else 3) := by
  cases s <;> norm_num [PhaseGain.six, PhaseGain.gain, bit, Phase.ray, Complex.normSq_apply]
  have hs := Real.sq_sqrt (show (0:ℝ) ≤ 3 by norm_num)
  ring_nf
  rw [hs, show Real.sqrt 3 ^ 4 = 9 by rw [show (4:ℕ) = 2*2 from rfl, pow_mul, hs]; norm_num]
  norm_num

theorem inevitable_gain (F : List Clause) :
    (∀ s, Extend F s → PhaseGain.six (Phase.ray 0) (Phase.ray (bit (!s))) = 3) ↔
      ¬Sat F := by
  constructor
  · intro h sat
    have ext := (contract F true).mpr (Or.inr sat)
    have he := h true ext
    rw [fallback true] at he
    norm_num at he
  · intro h s hs
    rw [fallback s, ((contract F s).mp hs).resolve_right h]
    rfl

#print axioms intensity
#print axioms detection
#print axioms active
#print axioms fallback
#print axioms inevitable_gain

end TwoInputs
