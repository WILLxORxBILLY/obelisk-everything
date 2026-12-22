import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import ObeliskV6.Bridges.DistinctionGroup

/-! Real-valued, complement-odd contrasts on the four names. All added
structure is explicit. The action that exchanges pairs is independent of
the two named swaps. This file concerns a linear representation only. -/
namespace Otherness.Contrast
open ObeliskV6.Bridges.DistinctionGroup (Name onIs onBoth)
noncomputable section

def partner (n : Name) := onIs (onBoth n)
def OddRule (f : Name → ℝ) := ∀ n, f (partner n) = - f n

def extend (u v : ℝ) : Name → ℝ
  | .is => u
  | .isNot => -u
  | .both => v
  | .neither => -v

theorem extend_odd (u v : ℝ) : OddRule (extend u v) := by
  intro n
  cases n <;> simp [partner, onIs, onBoth, extend]

theorem coordinates (f : Name → ℝ) (h : OddRule f) :
    ∃! p : ℝ × ℝ, f = extend p.1 p.2 := by
  refine ⟨(f .is, f .both), ?_, ?_⟩
  · funext n
    cases n with
    | is => rfl
    | isNot => exact h .is
    | both => rfl
    | neither => exact h .both
  · intro p hp
    change f = extend p.1 p.2 at hp
    rw [hp]
    rfl

def across : Name → Name
  | .is => .both
  | .both => .is
  | .isNot => .neither
  | .neither => .isNot

theorem actions (u v : ℝ) :
    extend u v ∘ onIs = extend (-u) v ∧
    extend u v ∘ onBoth = extend u (-v) ∧
    extend u v ∘ across = extend v u ∧
    extend u v ∘ partner = extend (-u) (-v) := by
  refine ⟨?_,?_,?_,?_⟩ <;> funext n <;> cases n <;>
    simp [Function.comp, extend, partner, across, onIs, onBoth]

def X (p : ℝ × ℝ) := (p.2,p.1)
def Z (p : ℝ × ℝ) := (p.1,-p.2)
theorem sign (p : ℝ × ℝ) : X (Z p) = -(Z (X p)) ∧ X (Z (X (Z p))) = -p := by
  change (-p.2, p.1) = (-p.2, - -p.1) ∧ (-p.1, -p.2) = (-p.1,-p.2)
  rw [neg_neg]
  exact ⟨rfl,rfl⟩

def quadratic (a b c u v : ℝ) := a*u^2 + 2*b*u*v + c*v^2
theorem invariant (a b c : ℝ) :
    (∀ u v, quadratic a b c u v = quadratic a b c u (-v) ∧
      quadratic a b c u v = quadratic a b c v u) ↔ b = 0 ∧ a = c := by
  constructor
  · intro inv
    have h := (inv 1 1).1
    have k := (inv 1 0).2
    unfold quadratic at h k
    exact ⟨by linear_combination h / 4, by linear_combination k⟩
  · rintro ⟨rfl,rfl⟩ u v
    unfold quadratic
    constructor <;> ring

end
end Otherness.Contrast
#print axioms Otherness.Contrast.extend_odd
#print axioms Otherness.Contrast.coordinates
#print axioms Otherness.Contrast.actions
#print axioms Otherness.Contrast.sign
#print axioms Otherness.Contrast.invariant
