import Mathlib
/-! # GoesOnOrder: one testable order rule turns "it goes on" into "all of it"
Framework session, Jan 1, 2027. Lean 4.15.0, Mathlib v4.15.0. For `closure/PRIMITIVE-CLOSURE-AUDIT.md`, section 13.
A run does one act at each step (`pick t`), each act at most once. An act is *ready* at a step if it may be done then,
and a ready act stays ready until it is done. The order rule: the act done is never later, in a fixed `key`, than
any act that is ready and not yet done. Each key has only finitely many acts at or below it (true for "first come,
first served", step 294, and for the shape order, step 302: each key is a pair of birth ranks or shape ranks, and
each rank holds finitely many things).
  `ready_is_done`   then every act that is ever ready is done at some step.
So with "it goes on" (the run never stops) and this rule, nothing that becomes ready waits for ever: no unbounded
wait, in every run, with no beat and no chance. Lincoln's `Two.any_one_can_wait` shows "it goes on" alone does not
give this; the rule is what adds it, and it reads more than the two (it compares with other ready acts). -/
namespace GoesOnOrder
variable {Act : Type*} (key : Act → ℕ) (pick : ℕ → Act) (ready : ℕ → Act → Prop)
/-- done before step t -/
def Done (t : ℕ) (a : Act) : Prop := ∃ s, s < t ∧ pick s = a
/-- **ready_is_done** -/
theorem ready_is_done (once : Function.Injective pick)
    (stays : ∀ t a, ready t a → ¬ Done pick (t + 1) a → ready (t + 1) a)
    (rule : ∀ t a, ready t a → ¬ Done pick t a → key (pick t) ≤ key a)
    (few : ∀ n, ∃ L : Finset Act, ∀ a, key a ≤ n → a ∈ L)
    (t0 : ℕ) (a : Act) (h : ready t0 a) : ∃ t, pick t = a := by
  classical
  by_contra no
  push_neg at no
  have nd : ∀ t, ¬ Done pick t a := fun t ⟨s, _, e⟩ => no s e
  have rd : ∀ i, ready (t0 + i) a := by
    intro i; induction i with
    | zero => simpa using h
    | succ i ih => exact stays _ _ ih (nd _)
  obtain ⟨L, hL⟩ := few (key a)
  have sub : (Finset.range (L.card + 1)).image (fun i => pick (t0 + i)) ⊆ L := by
    intro b hb; obtain ⟨i, _, rfl⟩ := Finset.mem_image.1 hb; exact hL _ (rule _ _ (rd i) (nd _))
  have inj : Function.Injective (fun i => pick (t0 + i)) := fun i j e => by simpa using once e
  have := Finset.card_le_card sub
  rw [Finset.card_image_of_injective _ inj, Finset.card_range] at this
  omega
end GoesOnOrder
#print axioms GoesOnOrder.ready_is_done
