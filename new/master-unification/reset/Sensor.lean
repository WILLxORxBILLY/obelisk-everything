import Std
namespace Cycle
-- Binary row forms of the questions in the native frame.
def rows (u : Bool) : List Nat := if u then [96,111,249,206,141,232,151,139]
  else [96,111,249,193,237,135,152,235]
def twins (u : Bool) : List Nat := if u then [78,23,143,96,236,246,159,234]
  else [183,30,143,96,236,246,159,234]
def parity (x : Nat) : Nat :=
  let t := x ^^^ (x >>> 4)
  let s := t ^^^ (t >>> 2)
  (s ^^^ (s >>> 1)) % 2
def survives (u : Bool) (x : Nat) : Bool := (rows u).all (fun r => parity (x &&& r) == 0)
set_option maxHeartbeats 8000000 in
theorem full : ∀ u : Bool, ∀ x : Fin 256, survives u x.val = true ↔ x.val = 0 := by
  decide +kernel
set_option maxHeartbeats 4000000 in
theorem missing : ∀ u : Bool, ∀ i j : Fin 8,
    parity ((twins u)[i.val]! &&& (rows u)[j.val]!) = if i = j then 1 else 0 := by
  decide +kernel
theorem binaryCost (n : Nat) (h : 256 ≤ 2^n) : 8 ≤ n := by
  by_cases hn : 8 ≤ n
  · exact hn
  have e : n=0 ∨ n=1 ∨ n=2 ∨ n=3 ∨ n=4 ∨ n=5 ∨ n=6 ∨ n=7 := by omega
  rcases e with z|z|z|z|z|z|z|z <;> subst n <;> revert h <;> decide
#print axioms full
#print axioms missing
#print axioms binaryCost
end Cycle
