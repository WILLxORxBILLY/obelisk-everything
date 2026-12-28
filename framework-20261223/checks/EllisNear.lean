/-! # In three planes nothing is far. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
A profile = 3 digits in base 4: 0 neither, 1 x, 2 j, 3 y. The 36 charged items, and the sets of four places, as in `Three.lean`. -/
namespace Near
def dig (u i : Nat) : Nat := u / 4 ^ i % 4
def B (u v : Nat) : Bool := (List.range 3).foldl (fun s i => xor s (dig u i != 0 && dig v i != 0 && dig u i != dig v i)) false
def q (u : Nat) : Bool := (List.range 3).foldl (fun s i => xor s (dig u i != 0)) false
def all : List Nat := [1, 2, 3, 4, 8, 12, 16, 21, 22, 23, 25, 26, 27, 29, 30, 31, 32, 37, 38, 39, 41, 42, 43, 45, 46, 47, 48, 53, 54, 55, 57, 58, 59, 61, 62, 63]
theorem all_ok : (List.range 64).filter q = all := by decide +kernel
/-- **1. Nothing is far.** Any two charged items are other, or one item joins them: there are always 12 that are other to both. So any two places, of any two cells, are at most one edge apart. -/
theorem nothing_is_far : (all.all fun a => all.all fun b => a == b || B a b || (all.filter fun e => B e a && B e b).length == 12) = true := by decide +kernel
/-- all sets of four places, each in rising order -/
def sets : List (List Nat) := all.flatMap fun a => (all.filter fun b => Nat.blt a b && !B a b).flatMap fun b => (all.filter fun c => Nat.blt b c && !B a c && !B b c).filterMap fun c => let d := Nat.xor a (Nat.xor b c); if Nat.blt c d then some [a, b, c, d] else none
/-- **2. How two sets of places can meet.** There are 135 sets. With one of them, 90 share no place, 32 share one, 12 share two, none share three. -/
theorem how_sets_meet : sets.length = 135 ∧ ((List.range 5).map fun k => (sets.filter fun r => (r.filter [1, 4, 16, 21].contains).length == k).length) = [90, 32, 12, 0, 1] := by decide +kernel
end Near
#print axioms Near.nothing_is_far
#print axioms Near.how_sets_meet
