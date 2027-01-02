import Mathlib
/-! # Which box comes out? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026.
A box has four edges. Its table g says edge i times edge j. A way v = so many steps along each edge; its square is v g v. -/
namespace Box
open Finset
/-- all four edges alike, also in how they stand to each other: each has square α + β, each two have product β -/
def Q (α β : ℝ) (v : Fin 4 → ℝ) : ℝ := α * ∑ i, v i ^ 2 + β * (∑ i, v i) ^ 2
/-- **1. If all four edges are alike and some way counts the other way, then it is just one: the longest link.** The longest link counts the other way, and every way square to it (its steps add up to 0) counts as space. -/
theorem one_odd_way (α β : ℝ) (hα : 0 < α) (w : Fin 4 → ℝ) (hw : Q α β w < 0) : Q α β (fun _ => 1) < 0 ∧ ∀ v : Fin 4 → ℝ, ∑ i, v i = 0 → v ≠ 0 → 0 < Q α β v := by
  constructor
  · simp only [Q, Fin.sum_univ_four] at hw ⊢
    have cs : (w 0 + w 1 + w 2 + w 3) ^ 2 ≤ 4 * (w 0 ^ 2 + w 1 ^ 2 + w 2 ^ 2 + w 3 ^ 2) := by
      nlinarith [sq_nonneg (w 0 - w 1), sq_nonneg (w 0 - w 2), sq_nonneg (w 0 - w 3), sq_nonneg (w 1 - w 2), sq_nonneg (w 1 - w 3), sq_nonneg (w 2 - w 3)]
    have s0 : 0 ≤ w 0 ^ 2 + w 1 ^ 2 + w 2 ^ 2 + w 3 ^ 2 := by positivity
    have hβ : β < 0 := by
      by_contra h; push_neg at h
      have := mul_nonneg hα.le s0; have := mul_nonneg h (sq_nonneg (w 0 + w 1 + w 2 + w 3)); linarith
    have h1 := mul_le_mul_of_nonpos_left cs hβ.le
    have h2 : (α + 4 * β) * (w 0 ^ 2 + w 1 ^ 2 + w 2 ^ 2 + w 3 ^ 2) < 0 := by linarith
    have h3 : α + 4 * β < 0 := by by_contra h; push_neg at h; have := mul_nonneg h s0; linarith
    linarith
  · intro v hv ne
    have : 0 < ∑ i, v i ^ 2 := by
      obtain ⟨i, hi⟩ := Function.ne_iff.1 ne
      exact sum_pos' (fun i _ => sq_nonneg _) ⟨i, mem_univ i, by have : v i ≠ 0 := hi; positivity⟩
    simp only [Q, hv]; have := mul_pos hα this; linarith
/-- **2. Four edges alike at right angles have no time.** -/
theorem right_angles_no_time (α : ℝ) (hα : 0 < α) (v : Fin 4 → ℝ) : 0 ≤ Q α 0 v := by
  simp only [Q, zero_mul, add_zero]; exact mul_nonneg hα.le (sum_nonneg fun i _ => sq_nonneg _)
/-- places and ticks: three steps in space and one in ticks; a tick has square -1/3 (`TICK.md`) -/
def dot (u v : Fin 4 → ℚ) : ℚ := u 0 * v 0 + u 1 * v 1 + u 2 * v 2 - 1 / 3 * (u 3 * v 3)
def E : Fin 4 → Fin 4 → ℚ := ![![1/2, 1/2, 1/2, 1/2], ![1/2, -1/2, -1/2, 1/2], ![-1/2, 1/2, -1/2, 1/2], ![-1/2, -1/2, 1/2, 1/2]]
/-- **3. The act of run 43 lies inside an all-alike box.** These four edges are alike (table 1 - 1/3). Taken two by two they give the six links of the news: one step along an axis, one tick on. All four together are two ticks at one place. -/
theorem news_inside : (∀ i j, dot (E i) (E j) = (if i = j then 1 else 0) - 1 / 3) ∧ E 0 + E 1 = ![1, 0, 0, 1] ∧ E 2 + E 3 = ![-1, 0, 0, 1] ∧ E 0 + E 2 = ![0, 1, 0, 1] ∧ E 1 + E 3 = ![0, -1, 0, 1] ∧ E 0 + E 3 = ![0, 0, 1, 1] ∧ E 1 + E 2 = ![0, 0, -1, 1] ∧ E 0 + E 1 + E 2 + E 3 = ![0, 0, 0, 2] := by
  refine ⟨fun i j => ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · fin_cases i <;> fin_cases j <;> norm_num [dot, E, Fin.ext_iff]
  all_goals (ext i; fin_cases i <;> norm_num [E])
/-- **4. If it makes no difference to turn one direction round, no edge leans.** -/
theorem turned_round {n : ℕ} (g : Fin n → Fin n → ℝ) (h : ∀ k i j, g i j = (if i = k then -1 else 1) * (if j = k then -1 else 1) * g i j) (i j : Fin n) (ne : i ≠ j) : g i j = 0 := by
  have := h i i j; rw [if_pos rfl, if_neg ne.symm] at this; linarith
end Box
#print axioms Box.one_odd_way
#print axioms Box.right_angles_no_time
#print axioms Box.news_inside
#print axioms Box.turned_round
