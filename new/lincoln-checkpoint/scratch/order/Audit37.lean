/-
Audit37.lean -- audit of ORDER.md and Order.lean (round 37). Lean 4.15.0, core only. No `sorry`. Imports Order, Audit36.
1. `lines_from_sameness`   "it matters in which order" asks whether two results are the same. F2's line 1 is then that a thing is the same as itself, and line 2 that sameness goes both ways. `sameness_one_way`: with a sameness that does not, line 2 fails.
2. `changed_not_itself`, `changed_both_ways`   if "u is other to w" is said to be "u changes w", the two lines are not in the words. They follow from the carrying. `without_the_carrying`: and not without it.
3. `by_how_much`           ask how much the order matters, and not whether, and there are five answers, and b to a is the opposite of a to b.
4. `new_without_fair`      what two others make does the same as neither, with no word on "no maker is preferred".
5. `not_for_things`        for things that are how they were made (decision 2) the demands fail: a start item is nothing changed, and u done to [v, w] is not what [u, v] does to [u, w]. So turn first is for meanings only.
6. `doing_is_not_carrying` "a thing is what it does" does not give the carrying: seven things, each with its own change, undoable, no maker preferred, twice is no change, and no carrying.
7. `before_the_first_making`  x and y alone, before anything is made: the comparison tells whether they are other; the changes that are there do not, unless one counts that one is missing.
-/
import Order
import Audit36
namespace Audit37
open Order Turn
variable {U : Type} {R : U → U → U}
/-! ## 1. Sameness -/
/-- the order matters, judged by a sameness E -/
def OtherBy (E : U → U → Prop) (R : U → U → U) (u w : U) : Prop := ¬ ∀ k, E (R u (R w k)) (R w (R u k))
theorem lines_from_sameness (E : U → U → Prop) (R : U → U → U) : ((∀ a, E a a) → ∀ u, ¬ OtherBy E R u u) ∧ ((∀ a b, E a b → E b a) → ∀ u w, OtherBy E R u w → OtherBy E R w u) :=
  ⟨fun h _ n => n fun _ => h _, fun h _ _ n g => n fun k => h _ _ (g k)⟩
theorem sameness_one_way : let E : Bool → Bool → Prop := fun a b => a = true → b = true
    let R : Bool → Bool → Bool := fun u _ => u
    (∀ a, E a a) ∧ ¬ OtherBy E R false true ∧ OtherBy E R true false :=
  ⟨fun _ h => h, fun n => n fun _ h => (by cases h), fun h => by have := h true rfl; cases this⟩
/-! ## 2. The changing -/
/-- u changes w: what u makes of w does not do what w does -/
def Changes (R : U → U → U) (u w : U) : Prop := ¬ Alike R (R u w) w
theorem changed_not_itself (c : Carry R) (u : U) : ¬ Changes R u u := fun h => not_to_itself u ((changes c u u).2 h)
theorem changed_both_ways (c : Carry R) {u w : U} (h : Changes R u w) : Changes R w u := (changes c w u).1 (both_ways ((changes c u w).2 h))
/-- three things; 0 changes 1 into 2 and back, 1 and 2 change nothing -/
def one_acts (u w : Fin 3) : Fin 3 := if u = 0 then (if w = 1 then 0 else if w = 0 then 1 else 2) else w
theorem without_the_carrying : (∀ u a b, one_acts u a = one_acts u b → a = b) ∧ (∀ u b, one_acts u (one_acts u b) = b) ∧ Changes one_acts 0 0 ∧ Changes one_acts 0 1 ∧ ¬ Changes one_acts 1 0 := by
  unfold Changes Alike; decide
/-! ## 3. How much -/
theorem by_how_much : (∀ u w k, mirror u (mirror w k) - mirror w (mirror u k) = 4 * (u - w)) ∧ (∀ d : Fin 5, ∃ u, 4 * (u - 0) = d) ∧ (∀ u w : Fin 5, 4 * (w - u) = 0 - 4 * (u - w)) ∧ ∃ u w : Fin 5, 4 * (w - u) ≠ 4 * (u - w) :=
  ⟨by decide, fun d => ⟨4 * d, by revert d; decide⟩, by decide, ⟨0, 1, by decide⟩⟩
/-! ## 4. New without fairness -/
theorem new_without_fair (c : Carry R) {u v : U} (uv : Other R u v) : ¬ Alike R (R u v) v ∧ ¬ Alike R (R u v) u := by
  refine ⟨(changes c u v).1 uv, fun s => ?_⟩
  have h : Other R (R u v) (R u u) := (keeps c u v u).2 (both_ways uv)
  have uu : Alike R (R u u) u := silence_makes_nothing c (not_to_itself u)
  exact not_to_itself u ((like_right uu u).1 ((like_left s _).1 h))
/-! ## 5. Things that are how they were made -/
inductive Th | item (i : Nat) | made (u v : Th)
open Th
def size : Th → Nat | item _ => 1 | made u v => size u + size v
theorem size_pos : ∀ t, 0 < size t | item _ => Nat.one_pos | made u _ => Nat.add_pos_left (size_pos u) _
/-- the turn on things: u with w makes the thing [u, w] if they are other, and leaves w if not -/
def on (D : Th → Th → Bool) : Th → Th → Th := T D made
theorem not_for_things (D : Th → Th → Bool) : (∀ u i, D u (item i) = true → ¬ ∃ a, on D u a = item i) ∧
    ∀ u v w, D u v = true → D v w = true → D u (made v w) = true → on D u (on D v w) ≠ on D (on D u v) (on D u w) := by
  constructor
  · rintro u i h ⟨a, e⟩
    unfold on T at e
    split at e
    · cases e
    · subst e; rename_i n; exact n h
  · intro u v w uv vw uvw e
    have l : on D u (on D v w) = made u (made v w) := by unfold on; rw [turn_other vw, turn_other uvw]
    have m : on D u v = made u v := turn_other uv
    rw [l, m] at e
    have r : ∀ a b, on D a b = b ∨ on D a b = made a b := fun a b => by unfold on T; split; exact .inr rfl; exact .inl rfl
    have pu := size_pos u; have pv := size_pos v; have pw := size_pos w
    rcases r (made u v) (on D u w) with k | k <;> rw [k] at e
    · rcases r u w with k | k <;> rw [k] at e
      · have := congrArg size e; simp only [size] at this; omega
      · injection e with _ e; have := congrArg size e; simp only [size] at this; omega
    · injection e with e _; have := congrArg size e; simp only [size] at this; omega
/-! ## 6. What it does -/
theorem doing_is_not_carrying : let R := Audit36.on
    (∀ a b, (∀ w, R a w = R b w) → a = b) ∧ (∀ u w, R u (R u w) = w) ∧ (∀ u v, R u v = R v u) ∧ (∀ u, R u u = u) ∧ ¬ ∀ u v w, R u (R v w) = R (R u v) (R u w) := by decide
/-! ## 7. Before the first making -/
/-- x and y; a comparison; the changes that are there already: `none` is "not made yet" -/
def sofar (D : Bool → Bool → Bool) (u w : Bool) : Option Bool := if D u w = true then none else some w
/-- **Before anything is made.** If x and y are other, no change of the one by the other is there. So for no k can the two orders be compared: one of the results is missing. If they are silent, all is there, and the order does not matter. -/
theorem before_the_first_making : let other : Bool → Bool → Bool := fun a b => a != b
    (∀ k, (sofar other true k).bind (sofar other false) = none ∨ (sofar other false k).bind (sofar other true) = none) ∧
    ∀ k, (sofar (fun _ _ => false) true k).bind (sofar (fun _ _ => false) false) = some k ∧ (sofar (fun _ _ => false) false k).bind (sofar (fun _ _ => false) true) = some k := by decide
end Audit37
#print axioms Audit37.lines_from_sameness
#print axioms Audit37.sameness_one_way
#print axioms Audit37.changed_not_itself
#print axioms Audit37.changed_both_ways
#print axioms Audit37.without_the_carrying
#print axioms Audit37.by_how_much
#print axioms Audit37.new_without_fair
#print axioms Audit37.not_for_things
#print axioms Audit37.doing_is_not_carrying
#print axioms Audit37.before_the_first_making
