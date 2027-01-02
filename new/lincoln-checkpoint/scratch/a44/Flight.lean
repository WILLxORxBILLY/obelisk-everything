/-
Flight.lean -- after round 43: the whole and the start, when acts go one at a time. Lean 4.15.0 core only. No `sorry`. Imports Past.
`Audit43.the_whole_is_the_start` lets two others make in both orders in one step. One at a time, [u, v] may be there and [v, u] not yet. (The framework session's point.)
`Run s l p`: from the start s, the things in l are there, and the pairs in p have made in one order only: they are in flight.
1. `off_by_what_is_in_flight`   the whole answers as the start and the things in flight together. So it is off by just those, one meaning for each pair in flight, and by no more.
2. `none_in_flight`             so when no pair is in flight the whole answers as the start. At the end of every beat that does all that is ready, none is.
-/
import Past
namespace Flight
open Worlds
variable {U : Type} {D : U → U → Bool} {m : U → U → U}
inductive Run (D : U → U → Bool) (m : U → U → U) (s : List U) : List U → List (U × U) → Prop
  | start : Run D m s s []
  | first {l : List U} {p : List (U × U)} {u v : U} : Run D m s l p → D u v = true → Run D m s (m u v :: l) ((u, v) :: p)
  | second {l : List U} {p q : List (U × U)} {u v : U} : Run D m s l (p ++ (u, v) :: q) → D u v = true → Run D m s (m v u :: l) (p ++ q)
/-- what the pairs have made in the one order -/
def made (m : U → U → U) (p : List (U × U)) : List U := p.map fun e => m e.1 e.2
theorem more (a w : U) (l : List U) : together D w (a :: l) = xor (D w a) (together D w l) := rfl
theorem both (w : U) (k l : List U) : together D w (k ++ l) = xor (together D w k) (together D w l) := by
  induction k with
  | nil => show _ = xor false _; rw [Bool.false_xor]; rfl
  | cons a k ih => show xor (D w a) (together D w (k ++ l)) = _; rw [ih, more, Bool.xor_assoc]
/-- **Off by what is in flight, and by no more.** -/
theorem off_by_what_is_in_flight (h : World D m) {s l : List U} {p : List (U × U)} (r : Run D m s l p) (w : U) : together D w l = xor (together D w s) (together D w (made m p)) := by
  induction r with
  | start => show _ = xor _ false; rw [Bool.xor_false]
  | @first l p u v _ _ ih =>
    show xor (D w (m u v)) (together D w l) = xor _ (xor (D w (m u v)) (together D w (made m p)))
    rw [ih]; cases D w (m u v) <;> cases together D w s <;> cases together D w (made m p) <;> rfl
  | @second l p q u v _ uv ih =>
    have vu : D v u = true := (h.two _ _).trans uv
    have e : D w (m v u) = D w (m u v) := by rw [h.two w, h.two w, h.sum v u vu, h.sum u v uv, Bool.xor_comm]
    have a : made m (p ++ (u, v) :: q) = made m p ++ m u v :: made m q := by unfold made; rw [List.map_append]; rfl
    have b : made m (p ++ q) = made m p ++ made m q := by unfold made; rw [List.map_append]
    rw [a, both, more] at ih
    rw [more, ih, e, b, both]
    cases D w (m u v) <;> cases together D w s <;> cases together D w (made m p) <;> cases together D w (made m q) <;> rfl
theorem none_in_flight (h : World D m) {s l : List U} (r : Run D m s l []) (w : U) : together D w l = together D w s := by
  have := off_by_what_is_in_flight h r w
  rwa [show together D w (made m []) = false from rfl, Bool.xor_false] at this
#print axioms off_by_what_is_in_flight
#print axioms none_in_flight
end Flight
