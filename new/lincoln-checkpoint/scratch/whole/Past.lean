/-
Past.lean -- can anything in the world tell what made it? Not by comparing one thing with one thing. Lean 4.15.0 core only. No `sorry`. Imports Worlds (round 42).
Two others u and v make m u v, by the sum. By decision 2 the record keeps who made what. Who is inside tells things apart by comparing only. So: which things COULD have made c, as far as comparing tells? `Could p c`: p, with some q that it is other to, makes a thing that everything answers as it answers c. (From some start, with q there first: `Audit43.some_start`.)
1. `could`              p could have made c just when p is other to c. So "other" and "could have made" are one.
   `either_way`         so if p could have made c, c could have made p. Nothing inside tells which way it went.
   `one_of_three`       x, y and what they make: each of the three could have been made by the two others.
   Comparing with ALL that is there at once tells more, if the start is known: `Audit43.the_whole_is_the_start`, `the_whole_tells`.
2. `the_other_maker`    who has c and knows one of its makers has the other: what c and p make means what the other maker means.
3. `near`               two things in one world are other to each other, or both are other to some third.
   `whole_world`        so all that is in c's world could stand in c's past, one step back or two; and c itself, two steps back (`own_past`).
   `nothing_else`       and nothing of another world could, however far back. So if c is other to something, what could stand in its past is just its world: `past_is_world`. A thing silent to all has no possible past (`Audit43.alone`).
-/
import Worlds
namespace Past
open Worlds
variable {U : Type} {D : U → U → Bool} {m : U → U → U}
/-- as far as comparing tells, p could be one of the two that made c -/
def Could (D : U → U → Bool) (m : U → U → U) (p c : U) : Prop := ∃ q, D p q = true ∧ ∀ w, D (m p q) w = D c w
/-! ## 1. One step back -/
/-- **To be other to a thing is to be a thing that could have made it.** -/
theorem could (h : World D m) (p c : U) : Could D m p c ↔ D p c = true := by
  constructor
  · rintro ⟨q, pq, e⟩
    rw [h.two, ← e, h.sum p q pq, h.self, h.two q p, pq]; rfl
  · intro pc
    have k : D p (m p c) = true := by rw [h.two, h.sum p c pc, h.self, h.two c p, pc]; rfl
    exact ⟨m p c, k, fun w => by rw [h.sum p _ k, h.sum p c pc]; cases D p w <;> cases D c w <;> rfl⟩
/-- **Either way.** -/
theorem either_way (h : World D m) (p c : U) : Could D m p c ↔ Could D m c p := by rw [could h, could h, h.two]
theorem one_of_three (h : World D m) {x y : U} (xy : D x y = true) : Could D m x (m x y) ∧ Could D m y (m x y) ∧ Could D m (m x y) x ∧ Could D m y x ∧ Could D m (m x y) y ∧ Could D m x y := by
  have cx : D (m x y) x = true := by rw [h.sum x y xy, h.self, h.two y x, xy]; rfl
  have cy : D (m x y) y = true := by rw [h.sum x y xy, h.self, xy]; rfl
  exact ⟨(could h _ _).2 ((h.two _ _).trans cx), (could h _ _).2 ((h.two _ _).trans cy), (could h _ _).2 cx, (could h _ _).2 ((h.two _ _).trans xy), (could h _ _).2 cy, (could h _ _).2 xy⟩
/-! ## 2. With one maker in hand -/
/-- **Who knows one maker has the other.** -/
theorem the_other_maker (h : World D m) {p q : U} (pq : D p q = true) : D (m p q) p = true ∧ ∀ w, D (m (m p q) p) w = D q w := by
  have k : D (m p q) p = true := by rw [h.sum p q pq, h.self, h.two q p, pq]; rfl
  exact ⟨k, fun w => by rw [h.sum _ p k, h.sum p q pq]; cases D p w <;> cases D q w <;> rfl⟩
/-! ## 3. Further back -/
/-- **In one world all are near.** -/
theorem near (h : World D m) {p c : U} (some_other : ∃ a, D p a = true) (l : Linked D Any p c) : D p c = true ∨ ∃ r, D p r = true ∧ D r c = true := by
  induction l with
  | here => obtain ⟨a, k⟩ := some_other; exact .inr ⟨a, k, (h.two _ _).trans k⟩
  | @step b c _ _ bc ih =>
    rcases ih with pb | ⟨r, pr, rb⟩
    · exact .inr ⟨b, pb, bc⟩
    · cases rc : D r c with
      | true => exact .inr ⟨r, pr, rc⟩
      | false =>
        cases pb : D p b with
        | true => exact .inr ⟨b, pb, bc⟩
        | false => exact .inr ⟨m r b, by rw [h.two, h.sum r b rb, h.two r p, h.two b p, pr, pb]; rfl, by rw [h.sum r b rb, rc, bc]; rfl⟩
/-- p could stand in the past of c, some steps back -/
inductive Back (D : U → U → Bool) (m : U → U → U) (p : U) : U → Prop
  | one {c : U} : Could D m p c → Back D m p c
  | more {r c : U} : Back D m p r → Could D m r c → Back D m p c
theorem whole_world (h : World D m) {p c : U} (some_other : ∃ a, D p a = true) (l : Linked D Any p c) : Could D m p c ∨ ∃ r, Could D m p r ∧ Could D m r c := by
  rcases near h some_other l with k | ⟨r, a, b⟩
  · exact .inl ((could h _ _).2 k)
  · exact .inr ⟨r, (could h _ _).2 a, (could h _ _).2 b⟩
theorem own_past (h : World D m) {p a : U} (pa : D p a = true) : Could D m p a ∧ Could D m a p := ⟨(could h _ _).2 pa, (could h _ _).2 ((h.two _ _).trans pa)⟩
theorem nothing_else (h : World D m) {p c : U} (b : Back D m p c) : Linked D Any p c := by
  induction b with
  | one k => exact .step .here trivial ((could h _ _).1 k)
  | more _ k ih => exact .step ih trivial ((could h _ _).1 k)
/-- **What could stand in its past is its world.** -/
theorem past_is_world (h : World D m) {p c : U} (some_other : ∃ a, D p a = true) : Back D m p c ↔ Linked D Any p c := by
  refine ⟨nothing_else h, fun l => ?_⟩
  rcases whole_world h some_other l with k | ⟨r, a, b⟩
  · exact .one k
  · exact .more (.one a) b
#print axioms could
#print axioms either_way
#print axioms one_of_three
#print axioms the_other_maker
#print axioms near
#print axioms whole_world
#print axioms past_is_world
end Past
