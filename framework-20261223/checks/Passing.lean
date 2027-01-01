import Mathlib.Data.List.Chain
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # Passing it on. Lean 4.15.0, Mathlib. Agent-written, Jan 1, 2027. (CHAIN step 310)
Things stand in a line. An act is a pair (i, j), j before i. A turn is the list of the acts of one thing i with those before it.
1. `a_path`          if in each turn all acts are of one thing, and the last act of a turn shares a maker with the first of the next, then every act shares a maker with the one just before it.
   `a_link`          two things that have two others in common can be linked by one that is not the one the turn began with.
2. `first_is_free`   let each thing meet the others in the order of the line, and let nothing else wait. Then the acts of the first thing wait for nothing but one another.
   `a_star`          if all K meanings stand there equally often and one thing meets all, both ways, then the h meanings it is other to have 3 / (K + 2h) each, and the rest 1 / (K + 2h). -/
namespace Passing
def Share (a b : ℕ × ℕ) : Prop := a.1 = b.1 ∨ a.1 = b.2 ∨ a.2 = b.1 ∨ a.2 = b.2
theorem one_turn (n : ℕ) : ∀ l : List (ℕ × ℕ), (∀ a ∈ l, a.1 = n) → l.Chain' Share
  | [], _ => List.chain'_nil
  | [a], _ => List.chain'_singleton a
  | a :: b :: l, h => List.chain'_cons.2 ⟨Or.inl ((h a (by simp)).trans (h b (by simp)).symm), one_turn n (b :: l) fun x hx => h x (List.mem_cons_of_mem _ hx)⟩
/-- **A path** -/
theorem a_path (turns : List (List (ℕ × ℕ))) (some : [] ∉ turns) (own : ∀ l ∈ turns, ∃ n, ∀ a ∈ l, a.1 = n) (link : turns.Chain' fun l m => ∀ a ∈ l.getLast?, ∀ b ∈ m.head?, Share a b) : turns.flatten.Chain' Share :=
  (List.chain'_flatten some).2 ⟨fun l hl => by obtain ⟨n, hn⟩ := own l hl; exact one_turn n l hn, link⟩
theorem a_link {X : Type*} [DecidableEq X] (N : X → Finset X) (a b f : X) (two : 2 ≤ (N a ∩ N b).card) : ∃ c, c ∈ N a ∧ c ∈ N b ∧ c ≠ f := by
  obtain ⟨c, hc, ne⟩ := Finset.exists_mem_ne (by omega : 1 < (N a ∩ N b).card) f
  exact ⟨c, (Finset.mem_inter.1 hc).1, (Finset.mem_inter.1 hc).2, ne⟩
/-- act b must wait for act a: they share a thing, and for that thing the partner in a stands before the partner in b -/
def Waits (a b : ℕ × ℕ) : Prop := (a.1 = b.1 ∧ a.2 < b.2) ∨ (a.2 = b.2 ∧ a.1 < b.1) ∨ (a.1 = b.2 ∧ a.2 < b.1) ∨ (a.2 = b.1 ∧ a.1 < b.2)
/-- **The first thing is free** (the thing at place 0, with partners after it) -/
theorem first_is_free (a b : ℕ × ℕ) (ha : a.2 < a.1) (w : Waits a b) (first : b.2 = 0) : a.2 = 0 := by
  rcases w with ⟨_, h⟩ | ⟨h, _⟩ | ⟨h, _⟩ | ⟨_, h⟩ <;> omega
/-- **A star** -/
theorem a_star (K h c : ℝ) (cp : 0 < c) (Kp : 0 < K) (hp : 0 ≤ h) : (c + 2 * c) / (K * c + 2 * (h * c)) = 3 / (K + 2 * h) ∧ c / (K * c + 2 * (h * c)) = 1 / (K + 2 * h) := by
  have d : 0 < K + 2 * h := by linarith
  have e : K * c + 2 * (h * c) = (K + 2 * h) * c := by ring
  rw [e]; constructor
  · rw [show c + 2 * c = 3 * c by ring]; exact mul_div_mul_right _ _ cp.ne'
  · nth_rewrite 1 [← one_mul c]; exact mul_div_mul_right _ _ cp.ne'
end Passing
#print axioms Passing.a_path
#print axioms Passing.a_link
#print axioms Passing.first_is_free
#print axioms Passing.a_star
