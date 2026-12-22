import Retain

namespace Selector
open Persistent Retain

-- Even give the controller the complete other three wires.
def view (s : S) := (s.1.1, s.2)
def flip : State := (2,0,0,0)
theorem blind (s : S) : view (offset flip s) = view s := by
  have zero : ∀ h : H, shift 0 h = h := by
    rintro ⟨a,b⟩
    exact Prod.ext rfl ((by decide +kernel : ∀ x : V, xor x 0 = x) b)
  simp only [view,offset,flip,zero]
  rfl

inductive Plan where
  | stop
  | act (o : Op) (next : Plan)
  | test (check : V × H × H × H → Bool) (yes no : Plan)

def run : Plan → S → S
  | .stop, s => s
  | .act o n, s => run n (step s o)
  | .test f y n, s => if f (view s) then run y s else run n s

theorem carry (p : Plan) (s : S) : run p (offset flip s) = offset flip (run p s) := by
  induction p generalizing s with
  | stop => rfl
  | act o n ih => simp only [run,commute,ih]
  | test f y n hy hn => simp only [run,blind,hy,hn]; split <;> rfl

def start (s : S) (i : Fin 6) : S := (finish s.1 i,s.2)
theorem reverse (s : S) : start s 3 = offset flip (start s 0) := by
  have zero : ∀ h : H, shift 0 h = h := by
    rintro ⟨a,b⟩
    exact Prod.ext rfl ((by decide +kernel : ∀ x : V, xor x 0 = x) b)
  have rev : ∀ h : H, finish h 3 = shift 2 (finish h 0) := by
    rintro ⟨a,b⟩
    rw [closure,closure]
    exact Prod.ext rfl ((by decide +kernel : ∀ x : V, xor x 3 = xor (xor x 1) 2) b)
  simp only [start,offset,flip,zero,← rev]

theorem noRead (p : Plan) (s : S) :
    ¬ reads (fun i => view (run p (start s i))) sense := by
  intro h
  have same : view (run p (start s 0)) = view (run p (start s 3)) := by
    rw [reverse,carry,blind]
  exact (by decide : sense 0 ≠ sense 3)
    ((Obelisk.recovery_iff_constant_on_fibres (fun i => view (run p (start s i))) sense).mp h 0 3 same)

theorem sameTests {W Y : Type} (plan : W → Plan) (s : S) (read : S → Y)
    (stable : ∀ a b, read (offset flip a) = read (offset flip b) ↔ read a = read b)
    (u v : W) :
    (read (run (plan u) (start s 3)) = read (run (plan v) (start s 3)) ↔
     read (run (plan u) (start s 0)) = read (run (plan v) (start s 0))) := by
  rw [reverse,carry,carry,stable]

end Selector
#print axioms Selector.noRead
#print axioms Selector.sameTests
