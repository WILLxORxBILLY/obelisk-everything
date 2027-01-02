/-
Audit43.lean -- audit of PAST.md and Past.lean (round 43). Lean 4.15.0, core only. No `sorry`. Imports Past (and with it Worlds).
`Worlds.together D w l`: what w answers if it is asked about all things of l at once: is it other to an odd number of them?
1. `the_whole_stays`     if two others make in both orders, [u, v] and [v, u], what anyone answers to the whole does not change.
   `the_whole_tells`     so from one x and one y, after any number of beats: x and y are other to all that is there, taken together, and [x, y] is not. Comparing with the whole tells which of the three kinds was not there at the start.
   `three_say_nothing`   with just three things there, x, y and [x, y], the whole is silent to everyone. So there nothing tells.
   `the_whole_is_the_start`  from any start: what anyone answers to the whole is what it answers to the start.
   `not_without_the_start`  but only for one who knows that the start was one x and one y. From x, x and y the same reading is wrong of y and of [x, y].
2. `some_start`          p other to c: there is a start without anything like c, all else given, from which p and another make a thing like c. So "could" holds with makers that are there first. The start has to be free.
3. `on_one_pair`         on one pair, whoever is other to [u, v] means what u or what v means. So there comparing does tell what made it, if it was made. Only whether it was is open.
4. `alone`               a thing silent to all is in its own world and can not stand in its own past.
-/
import Past
namespace Audit43
open Worlds Past
variable {U : Type} {D : U → U → Bool} {m : U → U → U}
/-! ## 1. The whole -/
theorem one_more (a w : U) (l : List U) : together D w (a :: l) = xor (D w a) (together D w l) := rfl
theorem the_whole_stays (h : World D m) {u v : U} (uv : D u v = true) (w : U) (l : List U) : together D w (m u v :: m v u :: l) = together D w l := by
  have vu : D v u = true := (h.two _ _).trans uv
  rw [one_more, one_more, h.two w (m u v), h.two w (m v u), h.sum u v uv, h.sum v u vu]
  cases D u w <;> cases D v w <;> cases together D w l <;> rfl
/-- all that is there after some makings, each in both orders -/
inductive Both (D : U → U → Bool) (m : U → U → U) (s : List U) : List U → Prop
  | start : Both D m s s
  | made {l : List U} {u v : U} : Both D m s l → u ∈ l → v ∈ l → D u v = true → Both D m s (m u v :: m v u :: l)
/-- **The whole is the start,** to everyone, for ever. -/
theorem the_whole_is_the_start (h : World D m) {s l : List U} (b : Both D m s l) (w : U) : together D w l = together D w s := by
  induction b with
  | start => rfl
  | made _ _ _ uv ih => rw [the_whole_stays h uv, ih]
/-- **It tells x and y from what they made.** -/
theorem the_whole_tells (h : World D m) {x y : U} (xy : D x y = true) {l : List U} (b : Both D m [x, y] l) : together D x l = true ∧ together D y l = true ∧ together D (m x y) l = false := by
  have k : ∀ w, together D w l = xor (D w x) (D w y) := fun w => by
    rw [the_whole_is_the_start h b]; show xor (D w x) (xor (D w y) false) = _; rw [Bool.xor_false]
  have yx : D y x = true := (h.two _ _).trans xy
  refine ⟨by rw [k, h.self, xy]; rfl, by rw [k, h.self, yx]; rfl, by rw [k, h.sum x y xy, h.sum x y xy, h.self, h.self, xy, yx]; rfl⟩
theorem three_say_nothing (h : World D m) {x y : U} (xy : D x y = true) (w : U) : together D w [m x y, x, y] = false := by
  show xor (D w (m x y)) (xor (D w x) (xor (D w y) false)) = false
  rw [h.two w (m x y), h.sum x y xy, h.two w x, h.two w y]; cases D x w <;> cases D y w <;> rfl
/-- **Not without knowing the start.** From x, x and y the whole is silent to y, which was there, and other to what x and y make, which was not. Read as above it says the wrong thing of both. -/
theorem not_without_the_start (h : World D m) {x y : U} (xy : D x y = true) {l : List U} (b : Both D m [x, x, y] l) : together D x l = true ∧ together D y l = false ∧ together D (m x y) l = true := by
  have k : ∀ w, together D w l = D w y := fun w => by
    rw [the_whole_is_the_start h b]; show xor (D w x) (xor (D w x) (xor (D w y) false)) = _; cases D w x <;> cases D w y <;> rfl
  have yx : D y x = true := (h.two _ _).trans xy
  refine ⟨by rw [k, xy], by rw [k, h.self], by rw [k, h.sum x y xy, xy, h.self]; rfl⟩
/-! ## 2. A start for it -/
theorem some_start (h : World D m) {p c : U} (pc : D p c = true) : ∃ S : U → Prop, (∀ a, S a ↔ ∃ w, D a w ≠ D c w) ∧ S p ∧ ∃ q, S q ∧ D p q = true ∧ From D m S (m p q) ∧ ∀ w, D (m p q) w = D c w := by
  obtain ⟨q, pq, e⟩ := (could h p c).2 pc
  have sp : ∃ w, D p w ≠ D c w := ⟨c, by rw [pc, h.self]; decide⟩
  have qc : D q c = true := by
    have a := e c; rw [h.sum p q pq, pc, h.self] at a; revert a; cases D q c <;> decide
  have sq : ∃ w, D q w ≠ D c w := ⟨c, by rw [qc, h.self]; decide⟩
  exact ⟨fun a => ∃ w, D a w ≠ D c w, fun _ => Iff.rfl, sp, q, sq, pq, .made (.start sp) (.start sq) pq, e⟩
/-! ## 3. One pair -/
/-- the four meanings of one pair: 0 neither, 1 and 2 the start, 3 both. a is other to b when they differ and neither is 0. The sum. -/
def other (a b : Fin 4) : Bool := a != 0 && b != 0 && a != b
def plus (a b : Fin 4) : Fin 4 := ⟨a.1 ^^^ b.1, Nat.xor_lt_two_pow (n := 2) a.isLt b.isLt⟩
theorem on_one_pair : World other plus ∧ ∀ u v w, other u v = true → other w (plus u v) = true → w = u ∨ w = v := ⟨⟨by decide, by decide, by decide⟩, by decide⟩
/-! ## 4. Silent to all -/
theorem alone (h : World D m) {c : U} (quiet : ∀ a, D c a = false) : Linked D Any c c ∧ ¬ Back D m c c := by
  have none : ∀ {r}, ¬ Back D m c r := fun {r} b => by
    induction b with
    | one k => have := (could h _ _).1 k; rw [quiet] at this; cases this
    | more _ _ ih => exact ih
  exact ⟨.here, none⟩
end Audit43
#print axioms Audit43.the_whole_is_the_start
#print axioms Audit43.the_whole_tells
#print axioms Audit43.three_say_nothing
#print axioms Audit43.not_without_the_start
#print axioms Audit43.some_start
#print axioms Audit43.on_one_pair
#print axioms Audit43.alone
