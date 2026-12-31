/-
Everything.lean -- is the whole of all that is there one of the things in it? Lean 4.15.0 core only. No `sorry`. Imports Audit43 (round 43) and Audit41 (round 41).
`together D w l`: what w answers if it is asked about all things of l at once: is it other to an odd number of them? A thing c "means all of l" if everything answers c as it answers l, all at once.
`Both D m s l`: l is there after some makings from the start s, each in both orders, as at the end of every beat (round 43).
1. `the_first_thing`     from one x and one y: what x and y make means all that is there, at the end of every beat. Not when it is made: with x, y and [x, y] there the whole is nothing (`Audit45.not_at_first`). So it is no word for "everything present now" (`Audit45.not_one_word`).
2. `the_same_few`        from any start: all that is there means, at every such moment, what the same few things mean together: things made by twos from the start, all silent to each other.
   `nothing_one_or_more` so the whole is nothing, or it is one thing, or it is two or more silent things side by side. More than one of these can hold (`Audit45.sorts_overlap`); `Audit45.three_sorts` is the form in which just one does.
3. `one_world_only`      if one thing means the whole, all that is other to the whole hangs together. So of two worlds that both have a say in it no one thing is the whole (`not_of_two`).
4. `not_other_to_itself` a thing that means the whole is not other to the whole.
-/
import Audit43
import Audit41
namespace Everything
open Worlds Past Audit43
variable {U : Type} {D : U → U → Bool} {m : U → U → U}
/-- everything answers c as it answers all of l at once -/
def Means (D : U → U → Bool) (c : U) (l : List U) : Prop := ∀ w, D w c = together D w l
/-! ## 1. One x and one y -/
/-- **What x and y make means all that is there, at the end of every beat.** -/
theorem the_first_thing (h : World D m) {x y : U} (xy : D x y = true) {l : List U} (b : Both D m [x, y] l) : Means D (m x y) l := fun w => by
  rw [the_whole_is_the_start h b, h.two w (m x y), h.sum x y xy, h.two x w, h.two y w]
  show _ = xor (D w x) (xor (D w y) false); rw [Bool.xor_false]
/-! ## 2. Any start -/
theorem from_both_sides (h : World D m) (l : List U) (w : U) : Many.at_once D l w = together D w l := by
  induction l with
  | nil => rfl
  | cons a l ih => show xor (D a w) (Many.at_once D l w) = xor (D w a) (together D w l); rw [ih, h.two a w]
/-- **The same few things, at every such moment.** -/
theorem the_same_few (h : World D m) (s : List U) : ∃ p : List U, (∀ a, a ∈ p → Audit41.ByTwo D m s a) ∧ p.Pairwise (fun a b => D a b = false) ∧ ∀ l, Both D m s l → ∀ w, together D w l = together D w p := by
  obtain ⟨p, p1, p2, p3⟩ := Audit41.side_by_side (D := D) (m := m) ⟨h.self, h.two, h.sum⟩ s
  exact ⟨p, p1, p2, fun l b w => by rw [the_whole_is_the_start h b, ← from_both_sides h, ← from_both_sides h, p3]⟩
theorem nothing_one_or_more (h : World D m) (s : List U) : (∀ l, Both D m s l → ∀ w, together D w l = false) ∨ (∃ c, Audit41.ByTwo D m s c ∧ ∀ l, Both D m s l → Means D c l) ∨
    ∃ a b p, (∀ e, e ∈ a :: b :: p → Audit41.ByTwo D m s e) ∧ (a :: b :: p).Pairwise (fun a b => D a b = false) ∧ ∀ l, Both D m s l → ∀ w, together D w l = together D w (a :: b :: p) := by
  obtain ⟨p, p1, p2, p3⟩ := the_same_few h s
  match p, p1, p2, p3 with
  | [], _, _, e => exact .inl fun l b w => e l b w
  | [c], k, _, e => exact .inr (.inl ⟨c, k c (List.mem_cons_self _ _), fun l b w => by rw [e l b w]; show D w c = xor (D w c) false; rw [Bool.xor_false]⟩)
  | a :: b :: p, k, s, e => exact .inr (.inr ⟨a, b, p, k, s, e⟩)
/-! ## 3. One world only -/
/-- **One thing can stand for the whole of one world only.** -/
theorem one_world_only (h : World D m) {c : U} {l : List U} (k : Means D c l) {a b : U} (ha : together D a l = true) (hb : together D b l = true) : Linked D Any a b :=
  to_tell_is_to_join h (w := c) ((h.two _ _).trans ((k a).trans ha)) ((h.two _ _).trans ((k b).trans hb))
theorem not_of_two (h : World D m) {l : List U} {a b : U} (ha : together D a l = true) (hb : together D b l = true) (apart : ¬ Linked D Any a b) : ¬ ∃ c, Means D c l := fun ⟨_, k⟩ => apart (one_world_only h k ha hb)
/-! ## 4. To itself -/
theorem not_other_to_itself (h : World D m) {c : U} {l : List U} (k : Means D c l) : together D c l = false := (k c).symm.trans (h.self c)
#print axioms the_first_thing
#print axioms the_same_few
#print axioms nothing_one_or_more
#print axioms one_world_only
#print axioms not_other_to_itself
end Everything
