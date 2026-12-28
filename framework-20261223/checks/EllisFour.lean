/-! # The four places. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
The start: the four places of the tetrahedron and its six edge charges. A profile = 12 bits: x on the edges 01 02 03 12 23 31 (low), j on them (high).
The meaning of an item in the frame of the start (F7) = its row: its ten comparisons with the start items. -/
namespace Four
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
theorem sums_ok : ((List.range 16).all fun m => placeSums.contains ((List.range 4).foldl (fun s v => if m.testBit v then Nat.xor s (place v) else s) 0)) = true := by decide
/-- **1. Three charge planes.** The sums have 64 = 4 · 4 · 4 different rows. -/
theorem sixty_four_rows : (sums.map row).eraseDups.length = 64 := by decide +kernel
/-- **2. What nobody sees:** the 8 closed sets of edges, and nothing else. In the frame of the start a loop is "neither". -/
theorem loops_are_neither : (sums.filter fun x => row x == 0) = [0, 704, 1408, 1856, 2368, 2944, 3264, 3584] ∧
    ([704, 1408, 1856, 2368, 2944, 3264, 3584].all fun x => x % 64 == 0 && (List.range 4).all fun v => !((row x) / 64).testBit v) = true := by decide +kernel
/-- the 252 items that firing makes (`World.all_made`, `world_closed`): charged, and seen by somebody -/
def world : List Nat := sums.filter fun x => charged x && row x != 0
/-- **3. Two full silent sets.** The rows silent to all four places are the 8 sums of places. The rows silent to all six edges are the 8 sums of edges: neither, the six edges, and one more. -/
def silentTo (s : List Nat) : List Nat := ((sums.filter fun x => s.all fun k => !B x k).map row).eraseDups
theorem two_full_sets : (silentTo ([0,1,2,3].map place)).length = 8 ∧ ((placeSums.map row).all (silentTo ([0,1,2,3].map place)).contains) = true ∧
    (silentTo ((List.range 6).map edge)).length = 8 ∧ ((((List.range 6).map edge).map row).all (silentTo ((List.range 6).map edge)).contains) = true := by decide +kernel
/-- **4. Eight forms of each place:** the place with any of its own three edge charges added. 32 different rows, all of them made. -/
def forms (v : Nat) : List Nat := (List.range 64).filterMap fun n => if ((List.range 6).all fun e => !n.testBit e || (place v).testBit e) then some (place v + 64 * n) else none
theorem eight_forms : ([0,1,2,3].all fun v => (forms v).length == 8 && (forms v).all world.contains) = true ∧ (([0,1,2,3].flatMap forms).map row).eraseDups.length = 32 := by decide +kernel
/-- **5. 64 nets of four places.** Turn by any set n of the six edges: four places again, silent to each other, with the same edges. The 64 are all different. -/
def netOf (n : Nat) : List Nat := [0,1,2,3].map fun v => place v + 64 * Nat.land n (place v)
theorem sixty_four_nets : ((List.range 64).map fun n => (netOf n).map row).eraseDups.length = 64 ∧
    ((List.range 64).all fun n => (netOf n).all fun p => (netOf n).all fun r => !B p r) = true := by decide +kernel
/-- **6. And no more.** Any four rows that meet the edges as the places do, are silent to each other and add to neither, are one of the 64. (The first three are chosen: 8 · 8 · 8.) -/
def shift (s : Nat) : Nat := 64 * ([0, 1, 2, 4, 3, 5, 6, 17].getD s 0)
theorem shifts_ok : ((List.range 8).map fun s => row (shift s)).eraseDups.length = 8 := by decide +kernel
theorem no_more_nets : ((List.range 512).filter fun k => let p := place 0 + shift (k % 8); let r := place 1 + shift (k / 8 % 8); let s := place 2 + shift (k / 64); !B p r && !B p s && !B r s).length = 64 := by decide +kernel
end Four
#print axioms Four.sixty_four_rows
#print axioms Four.loops_are_neither
#print axioms Four.two_full_sets
#print axioms Four.eight_forms
#print axioms Four.sixty_four_nets
#print axioms Four.no_more_nets
