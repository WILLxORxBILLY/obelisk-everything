import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # Held or free, for each strength. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 622)
A rough count. A charge spread over s links beside an opposite one: that it is held so close costs a / s² (it has to go about in s links), and the light between them gives back g / s^(d-2) in d directions (steps 522 and 530). It is held if in all less than nothing is left.
1. `three`      d = 3: for each strength g, however small, there is a size at which it is held.
2. `size`       and the size that costs least is 2 a / g: the weaker, the larger.
3. `four`       d = 4: the size does not matter. It is held only if g is more than a.
4. `more`       d = 4 + k: the same, or worse, for each size of one link or more. -/
namespace HoldAndPart
theorem three {a g : ℝ} (ha : 0 < a) (hg : 0 < g) : ∃ s, 0 < s ∧ a / s ^ 2 - g / s < 0 := by
  refine ⟨2 * a / g, by positivity, ?_⟩
  have : a / (2 * a / g) ^ 2 - g / (2 * a / g) = -(g ^ 2 / (4 * a)) := by field_simp; ring
  rw [this]; exact neg_neg_of_pos (by positivity)
theorem size {a g s : ℝ} (ha : 0 < a) (hg : g ≠ 0) (hs : 0 < s) : a / (2 * a / g) ^ 2 - g / (2 * a / g) ≤ a / s ^ 2 - g / s := by
  have e : a / s ^ 2 - g / s - (a / (2 * a / g) ^ 2 - g / (2 * a / g)) = (2 * a - g * s) ^ 2 / (4 * a * s ^ 2) := by field_simp; ring
  have : 0 ≤ (2 * a - g * s) ^ 2 / (4 * a * s ^ 2) := by positivity
  linarith
theorem four {a g s : ℝ} (hs : 0 < s) : a / s ^ 2 - g / s ^ 2 < 0 ↔ a < g := by
  rw [← sub_div, div_neg_iff]
  have : 0 < s ^ 2 := by positivity
  constructor
  · rintro (⟨_, h⟩ | ⟨h, _⟩) <;> linarith
  · intro h; exact Or.inr ⟨by linarith, this⟩
theorem more {a g s : ℝ} (k : ℕ) (hg : 0 < g) (hs : 1 ≤ s) (held : a / s ^ 2 - g / s ^ (2 + k) < 0) : a < g := by
  have p : 0 < s := by linarith
  have q : g / s ^ (2 + k) ≤ g / s ^ 2 := div_le_div_of_nonneg_left hg.le (by positivity) (pow_le_pow_right₀ hs (by omega))
  exact (four p).1 (by linarith)
end HoldAndPart
#print axioms HoldAndPart.three
#print axioms HoldAndPart.size
#print axioms HoldAndPart.four
#print axioms HoldAndPart.more
