#!/bin/bash
# Writes World.lean. The list of the 252 items is printed by Lean from the definitions in the first part. Needs lean 4.15.0 on the PATH.
cat > w_head.txt <<'E'
/-! # All that firing makes from the four places. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
The start: the four places of the tetrahedron and its six edge charges. A profile = 12 bits: x on the edges 01 02 03 12 23 31 (low), j on them (high).
The meaning of an item in the frame of the start (F7) = its row: its ten comparisons with the start items. -/
namespace World
def ends : List (Nat × Nat) := [(0,1),(0,2),(0,3),(1,2),(2,3),(3,1)]
def place (v : Nat) : Nat := [7, 41, 26, 52].getD v 0
def edge (e : Nat) : Nat := 2 ^ (6 + e)
theorem places_ok : ([0,1,2,3].all fun v => (List.range 6).all fun e => (place v).testBit e == ((ends.getD e (9,9)).1 == v || (ends.getD e (9,9)).2 == v)) = true := by decide
/-- the row of x: with the edge charge e it is bit e of x; with the place v it is how many j of x are at v, by twos (`Kept.look_ok` checks this form) -/
def row (x : Nat) : Nat := (List.range 6).foldl (fun n e => if x.testBit (6 + e) then Nat.xor n (64 * (2 ^ (ends.getD e (9,9)).1 + 2 ^ (ends.getD e (9,9)).2)) else n) (x % 64)
def par6 (t : Nat) : Bool := (List.range 6).foldl (fun s i => xor s (t.testBit i)) false
def B (u v : Nat) : Bool := par6 (Nat.xor (Nat.land (u % 64) (v / 64)) (Nat.land (u / 64) (v % 64)))
def charged (u : Nat) : Bool := (List.range 6).foldl (fun s i => xor s (u.testBit i || u.testBit (6 + i))) false
def start : List Nat := [0,1,2,3].map place ++ (List.range 6).map edge
/-- all sums of start items: 8 sums of places (the four add to nothing) times 64 sums of edges -/
def placeSums : List Nat := [0, 7, 41, 26, 52, 46, 29, 51]
def sums : List Nat := (List.range 64).flatMap fun n => placeSums.map fun p => p + 64 * n
/-- the 252 items, by what they are: charged, and seen by somebody -/
def world : List Nat := sums.filter fun x => charged x && row x != 0
/-- **1. 252 items with 63 different rows, four items for each:** every row there is, but "neither" -/
theorem world_rows : world.length = 252 ∧ (world.map row).eraseDups.length = 63 ∧ ((world.map row).eraseDups.all fun r => (world.filter fun x => row x == r).length == 4) = true := by decide +kernel
/-- **2. Firing with a start item never leads out of the 252.** -/
theorem world_closed : (start.all world.contains && world.all fun x => start.all fun a => !B a x || world.contains (Nat.xor x a)) = true := by decide +kernel
/-- the same 252, in the order in which firing with the start items makes them -/
E
cat > w_tail.txt <<'E'
/-- **3. Firing makes all of them:** the first ten are the start, and each later one is an earlier one fired with a start item -/
theorem all_made : order.take 10 = start ∧ order.length = 252 ∧ (world.all order.contains) = true ∧
    ((List.range 242).all fun k => let x := order.getD (k + 10) 0; start.any fun a => B a x && (order.take (k + 10)).contains (Nat.xor x a)) = true := by decide +kernel
end World
#print axioms World.world_rows
#print axioms World.world_closed
#print axioms World.all_made
E
{ sed 's/ := by decide.*/ := sorry/' w_head.txt | sed '$d'; cat <<'E'
def bfs : List Nat := Id.run do
  let mut l := start; let mut i := 0
  while i < l.length do
    let x := l.getD i 0
    for a in start do if B a x && !l.contains (Nat.xor x a) then l := l ++ [Nat.xor x a]
    i := i + 1
  return l
#eval IO.println s!"def order : List Nat := {bfs}"
end World
E
} > w_gen.lean
{ cat w_head.txt; lean w_gen.lean 2>/dev/null | grep '^def order'; cat w_tail.txt; } > World.lean
rm -f w_head.txt w_tail.txt w_gen.lean
