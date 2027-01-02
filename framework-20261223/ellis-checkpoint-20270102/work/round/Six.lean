import Mathlib
/-! On step 226: the six ways of one pair. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026. -/
namespace Six
/-- the six: x, x + y, y and their opposites, as whole sums of x and y -/
def six : List (ℤ × ℤ) := [(1,0), (1,1), (0,1), (-1,0), (-1,-1), (0,-1)]
/-- other, by twos -/
def other (a b : ℤ × ℤ) : Bool := (a.1 * b.2 - a.2 * b.1) % 2 != 0
/-- **1. Among the six, two that are other can do nothing that keeps the count and the sum,** but change places. So an act needs a seventh. -/
theorem only_swap : ∀ a ∈ six, ∀ b ∈ six, other a b = true → ∀ c ∈ six, ∀ d ∈ six, (a.1 + b.1, a.2 + b.2) = (c.1 + d.1, c.2 + d.2) → (c = a ∧ d = b) ∨ (c = b ∧ d = a) := by decide
/-- **2. Two that meet head on are not other,** so by the register they do nothing to each other. -/
theorem head_on_silent : ∀ a ∈ six, other a (-a.1, -a.2) = false := by decide
/-- **3. No turn makes nothing.** Let q be 1 on x and on y and obey q (x + y) = q x + q y + B x y. If x and y are other, x + y has q = 1 too, and nothing has q = 0. So nothing is never made. -/
theorem never_nothing {V : Type*} [AddCommGroup V] (B : V → V → ZMod 2) (q : V → ZMod 2) (law : ∀ x y, q (x + y) = q x + q y + B x y) (silent : B 0 0 = 0) (x y : V) (hx : q x = 1) (hy : q y = 1) (h : B x y = 1) : x + y ≠ 0 := by
  intro e; have a := law x y; have b := law 0 0
  rw [e, hx, hy, h] at a; rw [add_zero, silent, add_zero, a] at b; revert b; decide
/-! ## Three directions: which sets of ways are round in the fourth power -/
/-- one pair of directions a, b: the four ways ± a ± b -/
def four (a b : ℝ) : ℝ := (a + b)^4 + (a - b)^4 + (-a + b)^4 + (-a - b)^4
/-- **4. The twelve ways of three linked items** (all ± a ± b out of three directions) are not round in the fourth power. -/
theorem twelve_not_round : ¬ ∃ c : ℝ, ∀ a b d : ℝ, four a b + four a d + four b d = c * (a^2 + b^2 + d^2)^2 := by
  rintro ⟨c, h⟩; have h1 := h 1 0 0; have h2 := h 1 1 0; unfold four at h1 h2; norm_num at h1 h2; linarith
/-- **5. The twenty-four ways of one item with three others linked to it** (all ± a ± b out of four directions) are round in the fourth power. -/
theorem twenty_four_round (a b c d : ℝ) : four a b + four a c + four a d + four b c + four b d + four c d = 12 * (a^2 + b^2 + c^2 + d^2)^2 := by unfold four; ring
/-- **6. Seen in three directions they stay round.** -/
theorem seen_in_three (a b c : ℝ) : four a b + four a c + four a 0 + four b c + four b 0 + four c 0 = 12 * (a^2 + b^2 + c^2)^2 := by have := twenty_four_round a b c 0; simpa using this
/-- **7. In the second power the twelve are round already,** and that is what sets the speed of the front. -/
theorem twelve_second (a b d : ℝ) : ((a+b)^2 + (a-b)^2 + (-a+b)^2 + (-a-b)^2) + ((a+d)^2 + (a-d)^2 + (-a+d)^2 + (-a-d)^2) + ((b+d)^2 + (b-d)^2 + (-b+d)^2 + (-b-d)^2) = 8 * (a^2 + b^2 + d^2) := by ring
end Six
#print axioms Six.only_swap
#print axioms Six.head_on_silent
#print axioms Six.never_nothing
#print axioms Six.twelve_not_round
#print axioms Six.twenty_four_round
#print axioms Six.seen_in_three
