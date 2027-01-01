/-
Inside.lean -- can a thing find out from what it holds that the acts did not go in step? Lean 4.15.0, core only. No `sorry`. Imports Start.
A thing holds its own past and nothing else. A rule on the world is found wrong *from inside* if some thing that can be made is there in no world that keeps the rule.
1. `all_hides_it`         a rule that is kept by some world in which all of it is made is never found wrong from inside: every thing is there.
2. `no_clock_found_wrong` so for every clock f, "the acts go by f" is never found wrong from inside. `in_step_never`: for "in step".
3. `both_ways`            a thing of two acts or more is there in a world that goes in step, and in one that does not. So it does not find it right either.
   (`AuditInside`: nor does it make it unlikely, `same_things_either_way`. A rule on the order that leaves something out can be found wrong, `newest_found_wrong`.)
4. `once_found_wrong`     "each two once" can be found wrong from inside: by a thing with both twins behind it. `such_a_thing`: one x and one y, there is one.
-/
import Start
namespace Inside
open Audit44 Th Happen OneLine Clock Sure SureOnce AuditTwins
variable {S K : Type}
/-- some thing that can be made is there in no world that keeps L -/
def FoundWrong (N : Net S K) (L : World (List (Act S)) → Prop) : Prop := ∃ z, Right N z ∧ ∀ W h, L W → W.shows h → ¬ There h z
/-- **Where all of it is made, nothing shows from inside.** -/
theorem all_hides_it (N : Net S K) {L : World (List (Act S)) → Prop} {W : World (List (Act S))} (k : L W) (a : All N W) : ¬ FoundWrong N L := fun ⟨z, r, no⟩ => by
  obtain ⟨h, s, t⟩ := a z r; exact no W h k s t
theorem no_clock_found_wrong (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {f : Th S → Nat} (c : IsClock f) : ¬ FoundWrong N fun W => Plain N W ∧ Always (By N f) W := by
  obtain ⟨W, i, one, l, b, a⟩ := by_world N all every c; exact all_hides_it N (W := W) ⟨⟨i, one, l, a⟩, b⟩ a
theorem in_step_never (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) : ¬ FoundWrong N fun W => Plain N W ∧ Always (InStep N) W := by
  obtain ⟨W, i, one, l, b, a⟩ := by_world N all every (depth_is_a_clock (S := S)); exact all_hides_it N (W := W) ⟨⟨i, one, l, a⟩, fun h s => (by_depth_is_in_step N h).1 (b h s)⟩ a
/-- **Nor is it found right.** -/
theorem both_ways (N : Net S K) (all : List S) (every : ∀ s, s ∈ all) {u v : Th S} (r : Right N (two u v)) (deep : into u ≠ [] ∨ into v ≠ []) :
    (∃ W h, (Plain N W ∧ Always (InStep N) W) ∧ W.shows h ∧ There h (two u v)) ∧ ∃ W h, (Plain N W ∧ ¬ Always (InStep N) W) ∧ W.shows h ∧ There h (two u v) := by
  constructor
  · exact Classical.byContradiction fun n => in_step_never N all every ⟨two u v, r, fun W h l s t => n ⟨W, h, l, s, t⟩⟩
  · obtain ⟨g, _, l, t, only⟩ := just_that N (two u v) r [] trivial
    obtain ⟨W, sg, i, one, lW, _, a⟩ := can_go_on_to_all N all every l
    refine ⟨W, g, ⟨⟨i, one, lW, a⟩, fun st' => no_past_is_in_step N r deep (st' g sg) fun p q => ⟨fun m => (only _ m).elim (fun m => nomatch m) id, fun m => it_tells N l _ t _ m⟩⟩, sg, t⟩
/-- **"Each two once" can be found wrong:** by a thing with twins behind it. -/
theorem once_found_wrong (N : Net S K) {z : Th S} (r : Right N z) {p q : Th S} (a : (p, q) ∈ into z) (b : (q, p) ∈ into z) : FoundWrong N (Once1 N) := ⟨z, r, fun W h L s t => by
  have l := L.2.2.1 h s
  have m := it_tells N l z t _ a
  exact AuditSure.not_both N L (lawful_right N l (two p q) m).2.2 ⟨h, s, m⟩ ⟨h, s, it_tells N l z t _ b⟩⟩
/-- x with [x, y], and y with [y, x], together -/
def has_twins : Th Bool := two (two X (two X Y)) (two Y (two Y X))
theorem such_a_thing : Right Clock.bn has_twins ∧ (X, Y) ∈ into has_twins ∧ (Y, X) ∈ into has_twins ∧ FoundWrong Clock.bn (Once1 Clock.bn) := by
  have r : Right Clock.bn has_twins := by simp only [has_twins, Right]; decide
  have a : (X, Y) ∈ into has_twins := by decide
  have b : (Y, X) ∈ into has_twins := by decide
  exact ⟨r, a, b, once_found_wrong Clock.bn r a b⟩
end Inside
#print axioms Inside.all_hides_it
#print axioms Inside.no_clock_found_wrong
#print axioms Inside.in_step_never
#print axioms Inside.both_ways
#print axioms Inside.once_found_wrong
#print axioms Inside.such_a_thing
