import Mathlib
/-! # GoesOnOrder: one testable order rule turns "it goes on" into "all of it"
Framework session, Jan 1, 2027. Lean 4.15.0, Mathlib v4.15.0. For `closure/PRIMITIVE-CLOSURE-AUDIT.md`, section 13.
A run does one act at each step (`pick t`), each act at most once. An act is *ready* at a step if it may be done then,
and a ready act stays ready until it is done. The order rule: the act done is never later, in a fixed `key`, than
any act that is ready and not yet done. Each key has only finitely many acts at or below it (true for "first come,
first served", step 294, and for the shape order, step 302: each key is a pair of birth ranks or shape ranks, and
each rank holds finitely many things).
  `ready_is_done`   then every act that is ever ready is done at some step.
  `all_done`        and if an act is ready once the acts that made its makers are done (each less deep), every act is done.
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

/-- **all_done**: if an act is ready as soon as the acts that made its makers are done, and each of those is less deep,
then with the order rule every act is done at some step. The depth induction that `ready_is_done` left open. -/
theorem all_done (once : Function.Injective pick) (need : Act → Finset Act) (depth : Act → ℕ)
    (deeper : ∀ a b, b ∈ need a → depth b < depth a)
    (rule : ∀ t a, (∀ b ∈ need a, Done pick t b) → ¬ Done pick t a → key (pick t) ≤ key a)
    (few : ∀ n, ∃ L : Finset Act, ∀ a, key a ≤ n → a ∈ L) : ∀ a, ∃ t, pick t = a := by
  classical
  have mono : ∀ t s b, t ≤ s → Done pick t b → Done pick s b := fun t s b h ⟨r, hr, e⟩ => ⟨r, by omega, e⟩
  suffices H : ∀ n a, depth a ≤ n → ∃ t, pick t = a from fun a => H _ a le_rfl
  intro n
  induction n with
  | zero =>
    intro a ha
    have empty : ∀ b ∈ need a, False := fun b hb => by have := deeper a b hb; omega
    exact ready_is_done key pick (fun t a => ∀ b ∈ need a, Done pick t b) once
      (fun t c hc _ b hb => mono t (t + 1) b (by omega) (hc b hb)) rule few 0 a (fun b hb => (empty b hb).elim)
  | succ n ih =>
    intro a ha
    -- each maker-act is done at some step; take the latest
    have each : ∀ b ∈ need a, ∃ t, pick t = b := fun b hb => ih b (by have := deeper a b hb; omega)
    choose! when hwhen using each
    let T := (need a).sup when + 1
    have ready0 : ∀ b ∈ need a, Done pick T b := fun b hb =>
      ⟨when b, Nat.lt_succ_of_le (Finset.le_sup (f := when) hb), hwhen b hb⟩
    exact ready_is_done key pick (fun t a => ∀ b ∈ need a, Done pick t b) once
      (fun t c hc _ b hb => mono t (t + 1) b (by omega) (hc b hb)) rule few T a ready0
end GoesOnOrder
#print axioms GoesOnOrder.ready_is_done
#print axioms GoesOnOrder.all_done
