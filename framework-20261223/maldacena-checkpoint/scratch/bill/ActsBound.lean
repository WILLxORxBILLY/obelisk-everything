/-
ActsBound.lean -- how far can the register's count run ahead of the acts? Lean 4.15.0 core only. No `sorry`. Imports PaidStep.
Agent-written, Jan 1, 2027 (Maldacena session). Step 240: step 228's open item, with turns by things that carry x and any nesting.
An act program is a tree (`PaidStep.Act`): x, a fixed thing, or one thing turned by another. A reading compares two of them.
1. `factor`: in every world, a reading depends only on x's answers to the fixed things the two trees use.
2. `leaves`: fixed things used + uses of x = turns + 1, for every tree. So a reading that uses x at all depends on at most (turns + 1) answers: at most the number of acts.
So the reading is a function of at most (acts) bits: its degree is at most the number of acts, and its register count at most the largest register count of a function of that many bits.
-/
import PaidStep
namespace ActsBound
open WhatComesOut PaidStep
variable {U : Type} {E : U → U → Bool}
/-- the fixed things a tree uses, the uses of x, the turns, the size -/
def fixeds : Act U → List U | .x => [] | .fixed u => [u] | .turned s t => fixeds s ++ fixeds t
def xs : Act U → Nat | .x => 1 | .fixed _ => 0 | .turned s t => xs s + xs t
def turns : Act U → Nat | .x => 0 | .fixed _ => 0 | .turned s t => turns s + turns t + 1
def size : Act U → Nat | .x => 1 | .fixed _ => 1 | .turned s t => size s + size t + 1
theorem size_pos (a : Act U) : 1 ≤ size a := by cases a <;> simp [size] <;> omega
/-- membership helpers -/
theorem m_left {p q r : List U} {f : U} (h : f ∈ p ∨ f ∈ q) : (f ∈ p ∨ f ∈ q) ∨ f ∈ r := Or.inl h
theorem mem3 {s t b : List U} (f : U) :
    ((f ∈ t ∨ f ∈ b) → (f ∈ s ∨ f ∈ t) ∨ f ∈ b) ∧ ((f ∈ s ∨ f ∈ t) → (f ∈ s ∨ f ∈ t) ∨ f ∈ b) ∧ ((f ∈ s ∨ f ∈ b) → (f ∈ s ∨ f ∈ t) ∨ f ∈ b) := by
  refine ⟨fun h => ?_, fun h => Or.inl h, fun h => ?_⟩
  · rcases h with h | h
    · exact Or.inl (Or.inr h)
    · exact Or.inr h
  · rcases h with h | h
    · exact Or.inl (Or.inl h)
    · exact Or.inr h
theorem mem3' {s t b : List U} (f : U) :
    ((f ∈ t ∨ f ∈ b) → f ∈ b ∨ (f ∈ s ∨ f ∈ t)) ∧ ((f ∈ s ∨ f ∈ t) → f ∈ b ∨ (f ∈ s ∨ f ∈ t)) ∧ ((f ∈ s ∨ f ∈ b) → f ∈ b ∨ (f ∈ s ∨ f ∈ t)) := by
  refine ⟨fun h => ?_, fun h => Or.inr h, fun h => ?_⟩
  · rcases h with h | h
    · exact Or.inr (Or.inr h)
    · exact Or.inl h
  · rcases h with h | h
    · exact Or.inr (Or.inl h)
    · exact Or.inl h
/-- **Every tree: fixed things used + uses of x = turns + 1.** -/
theorem leaves (a : Act U) : (fixeds a).length + xs a = turns a + 1 := by
  induction a with
  | x => rfl
  | fixed u => rfl
  | turned s t hs ht => simp only [fixeds, xs, turns, List.length_append]; omega
/-- **A reading depends only on the answers to the fixed things used.** -/
theorem factor (F : Frame E) : ∀ n (a b : Act U), size a + size b ≤ n → ∀ x x' : U,
    (∀ f ∈ fixeds a ++ fixeds b, E f x = E f x') → E (a.at F x) (b.at F x) = E (a.at F x') (b.at F x') := by
  intro n
  induction n with
  | zero => intro a b h; have := size_pos a; omega
  | succ n ih =>
    intro a b hs x x' hf
    have sub : ∀ (p q : Act U), (∀ f, f ∈ fixeds p ++ fixeds q → f ∈ fixeds a ++ fixeds b) → size p + size q ≤ n →
        E (p.at F x) (q.at F x) = E (p.at F x') (q.at F x') := fun p q hpq hn => ih p q hn x x' fun f m => hf f (hpq f m)
    cases a with
    | turned s t =>
      show E (turn F (s.at F x) (t.at F x)) (b.at F x) = E (turn F (s.at F x') (t.at F x')) (b.at F x')
      have hs' := size_pos s; have ht' := size_pos t; have hb' := size_pos b
      simp only [size] at hs
      rw [turn_is F, turn_is F,
        sub t b (fun f m => by simp only [fixeds, List.mem_append] at m ⊢; exact (mem3 f).1 m) (by omega),
        sub s t (fun f m => by simp only [fixeds, List.mem_append] at m ⊢; exact (mem3 f).2.1 m) (by omega),
        sub s b (fun f m => by simp only [fixeds, List.mem_append] at m ⊢; exact (mem3 f).2.2 m) (by omega)]
    | x =>
      cases b with
      | turned s t =>
        show E x (turn F (s.at F x) (t.at F x)) = E x' (turn F (s.at F x') (t.at F x'))
        have hs' := size_pos s; have ht' := size_pos t
        simp only [size] at hs
        have h1 : E (Act.at F x t) x = E (Act.at F x' t) x' := sub t .x (fun f m => by
          rw [show fixeds (Act.x : Act U) = [] from rfl, List.append_nil] at m; exact List.mem_append.2 (Or.inr (List.mem_append.2 (Or.inr m)))) (by simp only [size]; omega)
        have h2 : E (Act.at F x s) (Act.at F x t) = E (Act.at F x' s) (Act.at F x' t) := sub s t (fun f m => List.mem_append.2 (Or.inr m)) (by omega)
        have h3 : E (Act.at F x s) x = E (Act.at F x' s) x' := sub s .x (fun f m => by
          rw [show fixeds (Act.x : Act U) = [] from rfl, List.append_nil] at m; exact List.mem_append.2 (Or.inr (List.mem_append.2 (Or.inl m)))) (by simp only [size]; omega)
        rw [F.sym x, F.sym x', turn_is F, turn_is F, h1, h2, h3]
      | x => show E x x = E x' x'; rw [F.self, F.self]
      | fixed g => show E x g = E x' g; rw [F.sym x, F.sym x']; exact hf g (by simp [fixeds])
    | fixed u =>
      cases b with
      | turned s t =>
        show E u (turn F (s.at F x) (t.at F x)) = E u (turn F (s.at F x') (t.at F x'))
        have hs' := size_pos s; have ht' := size_pos t
        simp only [size] at hs
        have h1 : E (Act.at F x t) u = E (Act.at F x' t) u := sub t (.fixed u) (fun f m => by
          rcases List.mem_append.1 m with h | h
          · exact List.mem_append.2 (Or.inr (List.mem_append.2 (Or.inr h)))
          · exact List.mem_append.2 (Or.inl h)) (by simp only [size]; omega)
        have h2 : E (Act.at F x s) (Act.at F x t) = E (Act.at F x' s) (Act.at F x' t) := sub s t (fun f m => List.mem_append.2 (Or.inr m)) (by omega)
        have h3 : E (Act.at F x s) u = E (Act.at F x' s) u := sub s (.fixed u) (fun f m => by
          rcases List.mem_append.1 m with h | h
          · exact List.mem_append.2 (Or.inr (List.mem_append.2 (Or.inl h)))
          · exact List.mem_append.2 (Or.inl h)) (by simp only [size]; omega)
        rw [F.sym u, F.sym u, turn_is F, turn_is F, h1, h2, h3]
      | x => show E u x = E u x'; exact hf u (by simp [fixeds])
      | fixed g => rfl
/-- **So a reading that uses x depends on at most as many answers as there are acts** (turns + the comparing). -/
theorem at_most_acts (a b : Act U) (hx : 1 ≤ xs a + xs b) : (fixeds a ++ fixeds b).length ≤ turns a + turns b + 1 := by
  have := leaves a; have := leaves b; simp only [List.length_append]; omega
#print axioms leaves
#print axioms factor
#print axioms at_most_acts
end ActsBound
