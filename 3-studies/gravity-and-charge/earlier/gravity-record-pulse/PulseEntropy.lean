import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum

/-!
# Binary entropy of one pulsed pair

Entropy uses the natural logarithm. Near zero pulse strength both probabilities are
strictly positive, so the derivative formula holds on a neighborhood. The resulting
second derivative is that of the entropy itself.
-/

namespace PulseEntropy

open Real Filter
open scoped Topology

noncomputable section

/-- Binary entropy in nats. -/
def H (x : ℝ) : ℝ := -(x * log x) - (1 - x) * log (1 - x)

/-- First outcome probability for a pair of weight `w` at pulse strength `s`. -/
def p (w s : ℝ) : ℝ := (1 + sin (2 * w * s)) / 2

def entropy (w s : ℝ) : ℝ := H (p w s)

/-- Explicit first derivative on the interior of the probability interval. -/
def slope (w s : ℝ) : ℝ :=
  w * cos (2 * w * s) * (log (1 - p w s) - log (p w s))

theorem p_zero (w : ℝ) : p w 0 = 1 / 2 := by simp [p]

theorem p_deriv (w s : ℝ) :
    HasDerivAt (p w) (w * cos (2 * w * s)) s := by
  have h := (hasDerivAt_id' s).const_mul (2 * w)
  convert (h.sin.const_add 1).div_const 2 using 1
  · rfl
  ring

theorem entropy_deriv (w s : ℝ) (hp : p w s ≠ 0) (hq : 1 - p w s ≠ 0) :
    HasDerivAt (entropy w) (slope w s) s := by
  have h := p_deriv w s
  have k := h.const_sub 1
  convert (h.mul (h.log hp)).neg.sub (k.mul (k.log hq)) using 1
  · rfl
  unfold slope
  field_simp
  ring

theorem interior_near_zero (w : ℝ) :
    ∀ᶠ s in 𝓝 (0 : ℝ), 0 < p w s ∧ 0 < 1 - p w s := by
  have h := p_deriv w 0
  have hp : 0 < p w 0 := by norm_num [p_zero]
  have hq : 0 < 1 - p w 0 := by norm_num [p_zero]
  exact (h.continuousAt.eventually (lt_mem_nhds hp)).and
    ((h.const_sub 1).continuousAt.eventually (lt_mem_nhds hq))

theorem entropy_deriv_near_zero (w : ℝ) :
    deriv (entropy w) =ᶠ[𝓝 (0 : ℝ)] slope w := by
  filter_upwards [interior_near_zero w] with s hs
  exact (entropy_deriv w s hs.1.ne' hs.2.ne').deriv

theorem entropy_first (w : ℝ) : HasDerivAt (entropy w) 0 0 := by
  have hs : slope w 0 = 0 := by norm_num [slope, p_zero]
  have h := entropy_deriv w 0 (by norm_num [p_zero]) (by norm_num [p_zero])
  rwa [hs] at h

theorem slope_deriv_zero (w : ℝ) : HasDerivAt (slope w) (-4 * w ^ 2) 0 := by
  have h := p_deriv w 0
  have hp := h.log (by norm_num [p_zero])
  have hq := (h.const_sub 1).log (by norm_num [p_zero])
  have hc := ((hasDerivAt_id' (0 : ℝ)).const_mul (2 * w)).cos.const_mul w
  convert hc.mul (hq.sub hp) using 1
  · rfl
  norm_num [p_zero]
  ring

theorem entropy_second (w : ℝ) : HasDerivAt (deriv (entropy w)) (-4 * w ^ 2) 0 :=
  (slope_deriv_zero w).congr_of_eventuallyEq (entropy_deriv_near_zero w)

theorem derivatives_at_zero (w : ℝ) :
    deriv (fun s => H (p w s)) 0 = 0 ∧
    deriv (deriv (fun s => H (p w s))) 0 = -4 * w ^ 2 :=
  ⟨(entropy_first w).deriv, (entropy_second w).deriv⟩

#print axioms p_zero
#print axioms p_deriv
#print axioms entropy_deriv
#print axioms interior_near_zero
#print axioms entropy_deriv_near_zero
#print axioms entropy_first
#print axioms slope_deriv_zero
#print axioms entropy_second
#print axioms derivatives_at_zero

end

end PulseEntropy
