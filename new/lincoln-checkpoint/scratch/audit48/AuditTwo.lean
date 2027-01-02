/-
AuditTwo.lean -- audit of Queue.lean and of the claims on "the three problems on two lines". Lean 4.15.0, core only. No `sorry`. Imports Queue.
1. `against_all`                 asked against what can be done now, or against all that can ever be made: the same rule.
2. `in_step_brings_it_at_once`   the minus after two acts needs "in step" only.
3. `queue_where_own_step_fails`  two pairs silent to each other: with "it goes on" the rule gives all of it, own step does not.
4. `all_of_it_without_the_rule`  some world has all of it, and does not keep the rule.
5. `minus_is_not_in_the_two_lines`  the same world, kept in words whose minus is nothing: no two things that mean the same are opposite.
-/
import Queue
namespace AuditTwo
open Audit44 Th Happen Queue
variable {S K : Type}
/-- the rule, asked against all that can ever be made -/
def QueueAll (N : Net S K) : List (Act S) → Prop | [] => True | e :: h => QueueAll N h ∧ ∀ p v, Right N (two p v) → earlier (p, v) e → (p, v) ∈ h
/-- **Ready acts, or all acts: no difference.** -/
theorem against_all (N : Net S K) : ∀ {h : List (Act S)}, Lawful N h → (Queue.Queue N h ↔ QueueAll N h)
  | [], _ => Iff.rfl
  | e :: h, l => by
    refine and_congr (against_all N l.1) ⟨fun q p v r o => no_gap N q _ p v (Nat.le_refl _) r o, fun q a r o => r.2.2.2 (q a.1 a.2 ⟨lawful_right N l.1 _ r.1, lawful_right N l.1 _ r.2.1, r.2.2.1⟩ o)⟩
abbrev bn := Audit46.bareNet
/-- **One x and one y, "in step" alone: after two acts a minus is there,** for any signed words. -/
theorem in_step_brings_it_at_once {L : Type} (C : Closure.Words bn L) {e f : Act Bool} (l : Lawful bn [f, e]) (i : InStep bn [f, e]) : Both.Minus C [f, e] := by
  have xy : Right bn (two (st false) (st true)) := ⟨trivial, trivial, by decide⟩
  have yx : Right bn (two (st true) (st false)) := ⟨trivial, trivial, by decide⟩
  have both : (st false, st true) ∈ [f, e] ∧ (st true, st false) ∈ [f, e] := by
    by_cases d : deep f = 0
    · have start : ∀ g : Act Bool, deep g = 0 → bn.other (kind bn g.1) (kind bn g.2) = true → g = (st false, st true) ∨ g = (st true, st false) := fun ⟨a, b⟩ d o => by
        have da : depth a = 0 := Nat.le_zero.1 (d ▸ Nat.le_max_left _ _); have db : depth b = 0 := Nat.le_zero.1 (d ▸ Nat.le_max_right _ _)
        cases a with
        | two _ _ => cases da
        | st s => cases b with
          | two _ _ => cases db
          | st t => cases s <;> cases t
                    · exact absurd o (by decide)
                    · exact .inl rfl
                    · exact .inr rfl
                    · exact absurd o (by decide)
      have de : deep e = 0 := Nat.le_zero.1 (Nat.le_of_not_lt fun p => by
        have := i.1.2 (st false) (st true) xy (by show 0 < deep e; exact p); cases this)
      have he := start e de l.1.2.2.2.1; have hf := start f d l.2.2.2.1
      have ne : f ≠ e := fun c => l.2.2.2.2 (by rw [c]; exact List.mem_cons_self _ _)
      rcases he with he | he <;> rcases hf with hf | hf
      · exact absurd (hf.trans he.symm) ne
      · exact ⟨by rw [he]; exact List.mem_cons_of_mem _ (List.mem_cons_self _ _), by rw [hf]; exact List.mem_cons_self _ _⟩
      · exact ⟨by rw [hf]; exact List.mem_cons_self _ _, by rw [he]; exact List.mem_cons_of_mem _ (List.mem_cons_self _ _)⟩
      · exact absurd (hf.trans he.symm) ne
    · have p : 0 < deep f := Nat.pos_of_ne_zero d
      have a := List.mem_singleton.1 (i.2 (st false) (st true) xy p); have b := List.mem_singleton.1 (i.2 (st true) (st false) yx p)
      have := a.trans b.symm; injection this with c; injection c with c; cases c
  exact Both.turned C Audit46.bare.1 xy both.1 both.2
/-- **Two pairs silent to each other:** the rule with "it goes on" gives all of it; own step with "it goes on" does not. -/
theorem queue_where_own_step_fails :
    (∀ W : World (List (Act (Bool × Bool))), W.shows [] → Always (Lawful Audit48.pn) W → Always (Queue.Queue Audit48.pn) W → GoesOn W → All Audit48.pn W) ∧
    ∃ W : World (List (Act (Bool × Bool))), W.shows [] ∧ One W ∧ Always (Lawful Audit48.pn) W ∧ Always (Audit46.OwnStep Audit48.pn) W ∧ GoesOn W ∧ ¬ All Audit48.pn W := by
  refine ⟨fun W i l q g => queue_is_all _ [(false, false), (false, true), (true, false), (true, true)] (fun ⟨a, b⟩ => by cases a <;> cases b <;> decide) i l q g, ?_⟩
  obtain ⟨_, W, i, one, l, o, _, g, r, no⟩ := Audit48.not_enough_on_two_pairs
  exact ⟨W, i, one, l, o, g, fun all => let ⟨h, w, t⟩ := all _ r; no h w t⟩
/-- **All of it does not give the rule.** -/
theorem all_of_it_without_the_rule (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) :
    ∃ W : World (List (Act S)), W.shows [] ∧ One W ∧ Always (Lawful N) W ∧ All N W ∧ ¬ Always (Queue.Queue N) W :=
  Audit46.no_weakest N all every new xy (queue_testable N) fun _ i _ l q g => queue_is_all N all every i l q g
/-- **The two lines do not say that the minus is something:** there are words, good for every net, that obey all the laws and in which every two words are the same. -/
theorem minus_is_not_in_the_two_lines (N : Net S K) : ∃ C : Closure.Words N Unit, ∀ a b : Th S, Closure.lit C a = Closure.lit C b :=
  ⟨⟨fun _ _ => (), fun _ => (), fun _ => (), fun _ _ _ => rfl, fun _ => rfl, fun _ _ => rfl, fun _ _ => rfl, fun _ _ => by split <;> rfl⟩, fun _ _ => rfl⟩
end AuditTwo
#print axioms AuditTwo.against_all
#print axioms AuditTwo.in_step_brings_it_at_once
#print axioms AuditTwo.queue_where_own_step_fails
#print axioms AuditTwo.all_of_it_without_the_rule
#print axioms AuditTwo.minus_is_not_in_the_two_lines
