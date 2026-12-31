import Mathlib.Combinatorics.SimpleGraph.Path
import Mathlib.Tactic
/-! # Whether it goes on is one question for a whole net, not one for each part. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 274)
V: the parts (places and links of steps 238, 258, 270), G: who waits for whom. n t i: how many acts part i has done at stage t of the run. The one rule (step 238): a part does its next act only when those it waits for have done as many as it has. So no part is ever more than one act ahead of a neighbour. Nothing is said on how fast, by what clock, or that anything happens. -/
namespace OneBit
variable {V : Type*} (G : SimpleGraph V) (n : ℕ → V → ℕ) (waits : ∀ t i j, G.Adj i j → n t i ≤ n t j + 1)
include waits
theorem near {i j : V} (w : G.Walk i j) (t : ℕ) : n t i ≤ n t j + w.length := by
  induction w with
  | nil => simp
  | cons h w ih => have := waits t _ _ h; simp only [SimpleGraph.Walk.length_cons]; omega
/-- a part that stops for good after k acts stops each other one: one that is d steps away does at most k + d acts -/
theorem stop_spreads {i j : V} (w : G.Walk i j) (k : ℕ) (stops : ∀ t, n t j ≤ k) (t : ℕ) : n t i ≤ k + w.length := (near G n waits w t).trans (Nat.add_le_add_right (stops t) _)
/-- **One question.** On a net that hangs together either every part goes on without end, or every part stops -/
theorem all_or_none (whole : G.Connected) : (∀ i k, ∃ t, k < n t i) ∨ ∀ i, ∃ k, ∀ t, n t i ≤ k := by
  by_cases h : ∃ j k, ∀ t, n t j ≤ k
  · obtain ⟨j, k, s⟩ := h
    refine Or.inr fun i => ?_
    obtain ⟨w⟩ := whole.preconnected i j
    exact ⟨k + w.length, stop_spreads G n waits w k s⟩
  · push_neg at h
    exact Or.inl fun i k => h i k
/-- **A part that lags is seen.** If some part i has done more than k + d acts, then one that is d steps away has done more than k. So as long as anything goes on, nothing near it can have stopped -/
theorem lag_is_seen {i j : V} (w : G.Walk i j) (k t : ℕ) (more : k + w.length < n t i) : k < n t j := by
  have := near G n waits w t; omega
omit waits in
/-- **The waiting needs no memory that grows.** Two neighbours are never more than one act apart. Then the remainders by three tell who is ahead: a part need only keep one of three marks -/
theorem three_marks (a b : ℕ) (h1 : a ≤ b + 1) (h2 : b ≤ a + 1) : (a % 3 = b % 3 ↔ a = b) ∧ (a % 3 = (b + 1) % 3 ↔ a = b + 1) ∧ (b % 3 = (a + 1) % 3 ↔ b = a + 1) := by omega
omit waits in
/-- and two marks do not: even and odd are the same for one ahead and for one behind -/
theorem two_do_not : ∃ a b a' b' : ℕ, a % 2 = a' % 2 ∧ b % 2 = b' % 2 ∧ a = b + 1 ∧ b' = a' + 1 := ⟨1, 0, 1, 2, rfl, rfl, rfl, rfl⟩
end OneBit
#print axioms OneBit.stop_spreads
#print axioms OneBit.all_or_none
#print axioms OneBit.lag_is_seen
#print axioms OneBit.three_marks
#print axioms OneBit.two_do_not
