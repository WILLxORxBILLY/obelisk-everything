import Mathlib
/-! On step 258, question (c): can the turn of a link hold a body at rest? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026.
Things at places r with ways a, all ways of length 1. V = the sum of r · a over all things. A link w (length 1) from p to q turns a way a into a - 2 (a · w) w, if the parts of the two along w add up to nothing. Then each goes one link. -/
open RealInnerProductSpace
namespace Rest
variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
/-- **1. What one act does to V:** it adds 2 (a · w), and nothing else. -/
theorem one_act (p a b w : E) (hw : ‖w‖ = 1) (h : ⟪a, w⟫ + ⟪b, w⟫ = 0) :
    ⟪p, a - (2 * ⟪a, w⟫) • w⟫ + ⟪p + w, b - (2 * ⟪b, w⟫) • w⟫ = ⟪p, a⟫ + ⟪p + w, b⟫ + 2 * ⟪a, w⟫ := by
  have hb : ⟪b, w⟫ = - ⟪a, w⟫ := by linarith
  have ww : ⟪w, w⟫ = 1 := by rw [real_inner_self_eq_norm_sq, hw]; norm_num
  simp only [inner_sub_right, inner_smul_right, inner_add_left, hb, ww]; ring
/-- **2. What going does to V:** each thing adds the square of its way, that is 1. -/
theorem one_step (r a : E) (ha : ‖a‖ = 1) : ⟪r + a, a⟫ = ⟪r, a⟫ + 1 := by
  rw [inner_add_left, real_inner_self_eq_norm_sq, ha]; norm_num
/-- **3. So a body at rest cannot hold.** N things; in each beat acts that take at most m from V, with m less than N. Then V grows without end, and in a body that stays small it cannot. -/
theorem no_rest (V : ℕ → ℝ) (N m D : ℝ) (hm : m < N) (beat : ∀ n, V n - m + N ≤ V (n + 1)) (small : ∀ n, V n ≤ D) : False := by
  have g : ∀ n : ℕ, V 0 + n * (N - m) ≤ V n := by
    intro n; induction n with
    | zero => simp
    | succ n ih => have := beat n; push_cast; linarith
  obtain ⟨n, hn⟩ := exists_nat_gt ((D - V 0) / (N - m))
  have h := g n; have h' := small n; rw [div_lt_iff₀ (by linarith)] at hn; linarith
/-- 4. If each thing takes part in one act at most, there are at most N / 2 acts. A link at 60 degrees takes at most 1 from V, a link along the way 2. So the first never do, and the second just do. -/
theorem half (N acts : ℝ) (hN : 0 < N) (h : 2 * acts ≤ N) : acts * 1 < N ∧ acts * 2 ≤ N := ⟨by linarith, by linarith⟩
/-- 5. A body that goes. P2 = the square of the sum of all ways. Seen from the middle of the body the ways add N - P2 / N in each beat (by hand), and that must not be more than the acts can take. With one act for each thing at most, the body goes at 1 / √2 of a thing's speed or faster: P2 / N² is at least a half. -/
theorem speed (N P2 acts : ℝ) (hN : 0 < N) (h : 2 * acts ≤ N) (holds : N - P2 / N ≤ acts) : 1 / 2 ≤ P2 / N ^ 2 := by
  have e : P2 / N = N * (P2 / N ^ 2) := by field_simp; ring
  rw [e] at holds; by_contra c; push_neg at c; have := mul_lt_mul_of_pos_left c hN; linarith
end Rest
#print axioms Rest.one_act
#print axioms Rest.one_step
#print axioms Rest.no_rest
#print axioms Rest.speed
