-- the smallest cases, on one pair: 0 = nothing, 1 = x, 2 = y, 3 = x + y. Lean 4.15.0 core only.
import Audit15
namespace Tiny
open Bit Start State Final Missing
def add (a b : Fin 4) : Fin 4 := ⟨(a.val ^^^ b.val) % 4, Nat.mod_lt _ (by decide)⟩
def B (a b : Fin 4) : Bool := a != 0 && b != 0 && a != b
theorem rules : Rules add B := ⟨by decide, by decide, by decide, by decide, by decide, by decide⟩
/-- counts seen, the newest thing of each meaning used: the picker of escape.py (A). A thing is a pair of numbers of the things it is made from. State: the meanings of the things, oldest first. -/
def pick (n : Nat) : Fin 4 × Fin 4 := if n % 3 = 2 then (1, 2) else if n % 3 = 0 then (2, 3) else (3, 1)
def counts (l : List (Fin 4)) : Nat × Nat × Nat := (l.count 1, l.count 2, l.count 3)
/-- the rarest pair at counts (1, 1, 2) is x with y, and every relabelling that keeps the counts keeps that pair -/
def Tn := turn add B
theorem rarest_is_nameless : ∀ a b : Fin 4, let g := fun m => Tn a (Tn b m); (g 3 = 3) → ((g 1 = 1 ∧ g 2 = 2) ∨ (g 1 = 2 ∧ g 2 = 1)) := by decide
/-- a turn by a member: a silent pair x, x "added" as x + x puts a meaning there that was not there -/
theorem silent_sum_is_new : add 1 1 = 0 ∧ ¬ (three add 1 2 0) := by
  refine ⟨by decide, ?_⟩; rintro (h | h | h) <;> revert h <;> decide
/-- Missing's premises and my any_separator are not empty: they hold on this frame -/
example : Nameless add B (noCopy add B) ∧ Acts B (noCopy add B) (two 1 2) := ⟨(independent rules (u := 1) (v := 2) (by decide)).2.1, (independent rules (u := 1) (v := 2) (by decide)).2.2.1⟩
end Tiny
