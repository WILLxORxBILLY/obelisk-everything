import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic
/-! # The slower a body, the more its things must act. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 262, after EllisRest.lean)
Ways and links are of square length 2, as in LinkTurns.lean. V: over all things, place · way, added up. s, t: the things at the two ends p and p + w of a link that turns. -/
open Finset
open scoped RealInnerProductSpace
namespace SlowActs
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
/-- what the turn by a link does to V, for any number of things at its ends: it takes 2 x (the parts of the ways along the link at the far end) -/
theorem link_takes {w : E} (hw : ‖w‖ ^ 2 = 2) {ι : Type*} (s t : Finset ι) (v : ι → E) (p : E) (bal : ∑ i ∈ s, ⟪v i, w⟫ + ∑ i ∈ t, ⟪v i, w⟫ = 0) :
    ∑ i ∈ s, ⟪p, v i - ⟪v i, w⟫ • w⟫ + ∑ i ∈ t, ⟪p + w, v i - ⟪v i, w⟫ • w⟫ = ∑ i ∈ s, ⟪p, v i⟫ + ∑ i ∈ t, ⟪p + w, v i⟫ - 2 * ∑ i ∈ t, ⟪v i, w⟫ := by
  have ww : ⟪w, w⟫ = 2 := by rw [real_inner_self_eq_norm_sq, hw]
  simp only [inner_sub_right, inner_smul_right, inner_add_left, ww, sum_sub_distrib, sum_add_distrib, mul_add, ← sum_mul]
  linear_combination (-⟪p, w⟫) * bal
/-- and these parts are at most half as many as the things it turns, if none has more than 1 -/
theorem at_most_half {w : E} {ι : Type*} (s t : Finset ι) (v : ι → E) (bal : ∑ i ∈ s, ⟪v i, w⟫ + ∑ i ∈ t, ⟪v i, w⟫ = 0) (one : ∀ i, |⟪v i, w⟫| ≤ 1) : 2 * ∑ i ∈ t, ⟪v i, w⟫ ≤ s.card + t.card := by
  have h1 : ∑ i ∈ t, ⟪v i, w⟫ ≤ t.card := by
    calc _ ≤ ∑ _i ∈ t, (1 : ℝ) := sum_le_sum fun i _ => (abs_le.1 (one i)).2
      _ = _ := by simp
  have h2 : -(s.card : ℝ) ≤ ∑ i ∈ s, ⟪v i, w⟫ := by
    calc _ = ∑ _i ∈ s, (-1 : ℝ) := by simp
      _ ≤ _ := sum_le_sum fun i _ => (abs_le.1 (one i)).1
  linarith
/-- **The slower, the more acts.** N things. In beat n the links take 2 far n from V, and going adds 2 N. far n is at most half of m n, how often things are turned in this beat. After T beats the body is the same, moved on by T x (the mean of the ways); P2 is the square of the sum of the ways, so V has grown by T P2 / N, and the speed v beside a thing's own is given by v² = P2 / (2 N²). Then the things are turned at least 2 (1 - v²) T N times -/
theorem slower_more_acts (V far m : ℕ → ℝ) (N P2 : ℝ) (N0 : 0 < N) (T : ℕ) (beat : ∀ n, V (n + 1) = V n - 2 * far n + 2 * N) (few : ∀ n, 2 * far n ≤ m n) (back : V T = V 0 + T * (P2 / N)) :
    2 * (1 - P2 / (2 * N ^ 2)) * (T * N) ≤ ∑ n ∈ range T, m n := by
  have g : ∀ k : ℕ, V k = V 0 - 2 * ∑ n ∈ range k, far n + 2 * N * k := by
    intro k; induction k with
    | zero => simp
    | succ k h => rw [beat, h, sum_range_succ]; push_cast; ring
  have h := g T
  rw [back] at h
  have l : 2 * ∑ n ∈ range T, far n ≤ ∑ n ∈ range T, m n := by rw [mul_sum]; exact sum_le_sum fun n _ => few n
  have e : 2 * (1 - P2 / (2 * N ^ 2)) * (T * N) = 2 * N * T - T * (P2 / N) := by field_simp; ring
  rw [e]; linarith
end SlowActs
#print axioms SlowActs.link_takes
#print axioms SlowActs.at_most_half
#print axioms SlowActs.slower_more_acts
