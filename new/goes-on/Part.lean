/-
Part.lean -- a world with no clock that holds part of a round. Lean 4.15.0, core only. No `sorry`. Imports Forced.
The framework session asked: must every record that can be reached, and that is closed under "ready", be the end of a round? Or can a world keep the rest and hold part of a round?
1. `never_closed`      no lawful record is closed under "ready": two others are always there that have not been compared, in neither order. So nothing is asked of any record by that.
2. `part_of_a_round`   one x and one y. [x, y] is made, then [x, [x, y]], which is two deep, and [y, x], which is one deep, is not there. This is no end of a round. Some world goes on from it, one way, in which each two get compared, in both orders. No clock is used.
What it does not say: a rule asked at each moment ("all that are ready go now") does not hold in that world. That rule needs the moments.
-/
import Forced
namespace Part
open Audit44 Th Happen Forced
variable {S K : Type}
theorem never_closed (N : Net S K) (new : ∀ a b, N.other a b = true → N.other (N.plus a b) b = true) {x y : S} (xy : N.other (N.k x) (N.k y) = true) {h : List (Act S)} (l : Lawful N h) :
    ¬ ∀ u v, There h u → There h v → N.other (kind N u) (kind N v) = true → (u, v) ∈ h ∨ (v, u) ∈ h := fun c => by
  obtain ⟨u, v, tu, tv, o, n1, n2⟩ := two_left N new xy l
  rcases c u v tu tv o with m | m
  · exact n1 m
  · exact n2 m
abbrev x : Th Bool := st false
abbrev y : Th Bool := st true
def h : List (Act Bool) := [(x, two x y), (x, y)]
theorem h_lawful : Lawful bn h := ⟨once_lawful, trivial, List.mem_cons_self _ _, by decide, by decide⟩
theorem part_of_a_round : There h (two x (two x y)) ∧ ¬ There h (two y x) ∧ depth (two y x) < depth (two x (two x y)) ∧
    ∃ W : World (List (Act Bool)), W.shows h ∧ One W ∧ Always (Lawful bn) W ∧ EachTwo bn W ∧ All bn W := by
  refine ⟨List.mem_cons_self _ _, by show ¬ (y, x) ∈ h; decide, by decide, ?_⟩
  obtain ⟨W, wh, _, one, l, _, a⟩ := can_go_on_to_all bn [false, true] (fun s => by cases s <;> decide) h_lawful
  exact ⟨W, wh, one, l, fun g u v w tu tv o => by
    have r := lawful_right bn (l g w)
    obtain ⟨k, sk, tk⟩ := a (two u v) ⟨r u tu, r v tv, o⟩; exact ⟨k, sk, .inl tk⟩, a⟩
end Part
#print axioms Part.never_closed
#print axioms Part.part_of_a_round
