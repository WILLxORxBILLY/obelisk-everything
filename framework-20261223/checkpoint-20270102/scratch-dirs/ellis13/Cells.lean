/-! # The sixteen cells. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
Three charge planes, as in `Three.lean`: a profile = 3 digits in base 4: 0 neither, 1 x, 2 j, 3 y. That these 16 are all the cells on the four places is `Three.loops_are_places` and `sixteen_are_one`. -/
namespace Cells
def dig (u i : Nat) : Nat := u / 4 ^ i % 4
def B (u v : Nat) : Bool := (List.range 3).foldl (fun s i => xor s (dig u i != 0 && dig v i != 0 && dig u i != dig v i)) false
def q (u : Nat) : Bool := (List.range 3).foldl (fun s i => xor s (dig u i != 0)) false
def turn (a x : Nat) : Nat := if B a x then Nat.xor x a else x
/-- the four places xxx, x··, ·x·, ··x -/
def place (i : Nat) : Nat := [21, 1, 4, 16].getD i 0
def four : List Nat := [0, 1, 2, 3]
/-- the edges are kept in the order 01 02 03 12 13 23 -/
def ends : List (Nat × Nat) := [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
def six : List Nat := [0, 1, 2, 3, 4, 5]
def at' (e i : Nat) : Bool := (ends.getD e (9,9)).1 == i || (ends.getD e (9,9)).2 == i
/-- the cell m: the first cell, turned by the places i with bit i of m -/
def cell (m : Nat) : List Nat := [2, 8, 32, 26, 38, 41].map fun e => four.foldl (fun e i => if m.testBit i then turn (place i) e else e) e
def ms : List Nat := List.range 16
/-- the triangle opposite the place i -/
def tri (m i : Nat) : List Nat := (six.filter fun e => !at' e i).map fun e => (cell m).getD e 0
def across (m i : Nat) : Nat := Nat.xor m (2 ^ i)
/-- **1. Two cells at every triangle.** The cells that have the triangle opposite i of the cell m are m and one more. 32 triangles in all. -/
theorem two_at_a_triangle : (ms.all fun m => four.all fun i => (ms.filter fun n => tri n i == tri m i) == (ms.filter fun n => n == m || n == across m i)) = true ∧
    (ms.flatMap fun m => four.map (tri m)).eraseDups.length = 32 := by decide +kernel
/-- **2. To go through a triangle is to turn by the place opposite it.** The turn moves no place. The turned edges are the three at that place, and each is made by firing: the place is other to it. -/
theorem through_is_a_turn : (ms.all fun m => four.all fun i => cell (across m i) == (cell m).map (turn (place i))) = true ∧
    (four.all fun i => four.all fun k => turn (place i) (place k) == place k) = true ∧
    (ms.all fun m => four.all fun i => six.all fun e => B (place i) ((cell m).getD e 0) == at' e i) = true := by decide +kernel
/-- **3. The law holds in all sixteen, with the same loops:** the three edges round the triangle opposite i add up to the place i, in every cell -/
theorem same_loops : (ms.all fun m => four.all fun i => (tri m i).foldl Nat.xor 0 == place i) = true := by decide +kernel
/-- **4. The shape.** Give each place two sides, 0 and 1. A cell = one side of each place (bit i of m). Two cells have the same edge i k exactly when they have the same side of i and the same side of k. So there are 24 edges, four for each pair. -/
theorem the_shape : (ms.all fun m => ms.all fun n => six.all fun e => ((cell m).getD e 0 == (cell n).getD e 0) == four.all fun i => !at' e i || m.testBit i == n.testBit i) = true ∧
    (ms.flatMap cell).eraseDups.length = 24 ∧ (ms.map cell).eraseDups.length = 16 := by decide +kernel
/-- **5. Round every edge there are four cells, in a ring:** through one triangle, then the other, then the first, then the other -/
theorem ring_of_four : (ms.all fun m => six.all fun e => (ms.filter fun n => (cell n).getD e 0 == (cell m).getD e 0).length == 4 &&
    (four.all fun i => four.all fun k => i == k || at' e i || at' e k || (ms.filter fun n => (cell n).getD e 0 == (cell m).getD e 0) == ms.filter fun n => [m, across m i, across (across m i) k, across m k].contains n)) = true := by decide +kernel
/-- **6. The order of the walls does not matter, and the same wall twice leads back.** -/
theorem order_is_free : ((List.range 4).all fun i => four.all fun k => (ms.flatMap cell).eraseDups.all fun e => turn (place i) (turn (place k) e) == turn (place k) (turn (place i) e) && turn (place i) (turn (place i) e) == e) = true := by decide +kernel
/-- **7. The farthest cell** is through all four walls: every edge is different, and the four places are the same -/
theorem farthest : (ms.all fun m => six.all fun e => (cell m).getD e 0 != (cell (15 - m)).getD e 0) = true := by decide +kernel
/-- **8. What is left:** 36 charged items = 4 places, 24 edges and 8 others. Two opposite edges are other to each other; fired, they make one of the 8. It is other to all four places, and the turn by it moves all four at once, to four new places. -/
theorem opposite_edges_fire : (ms.all fun m => [(0,5),(1,4),(2,3)].all fun (a, b) => let z := Nat.xor ((cell m).getD a 0) ((cell m).getD b 0)
      B ((cell m).getD a 0) ((cell m).getD b 0) && q z && (four.all fun i => B z (place i) && q (turn z (place i)) && !(four.map place).contains (turn z (place i))) &&
      four.all fun i => four.all fun k => !B (turn z (place i)) (turn z (place k))) = true ∧
    (ms.flatMap fun m => [(0,5),(1,4),(2,3)].map fun (a, b) => Nat.xor ((cell m).getD a 0) ((cell m).getD b 0)).eraseDups.length = 8 := by decide +kernel
end Cells
#print axioms Cells.two_at_a_triangle
#print axioms Cells.through_is_a_turn
#print axioms Cells.same_loops
#print axioms Cells.the_shape
#print axioms Cells.ring_of_four
#print axioms Cells.order_is_free
#print axioms Cells.farthest
#print axioms Cells.opposite_edges_fire
