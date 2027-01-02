/-! # Three moments. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
Three charge planes, as in `Three.lean`: a profile = 3 digits in base 4: 0 neither, 1 x, 2 j, 3 y. The cell is the first one of `Cells.lean`. -/
namespace Moments
def dig (u i : Nat) : Nat := u / 4 ^ i % 4
def B (u v : Nat) : Bool := (List.range 3).foldl (fun s i => xor s (dig u i != 0 && dig v i != 0 && dig u i != dig v i)) false
def turn (a x : Nat) : Nat := if B a x then Nat.xor x a else x
def sum (l : List Nat) : Nat := l.foldl Nat.xor 0
/-- p0 p1 p2 p3, then the edges 01 02 03 12 13 23 -/
def c0 : List Nat := [21, 1, 4, 16, 2, 8, 32, 26, 38, 41]
def places (c : List Nat) : List Nat := c.take 4
def edges (c : List Nat) : List Nat := c.drop 4
def ends : List (Nat × Nat) := [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
def at' (e i : Nat) : Bool := (ends.getD e (9,9)).1 == i || (ends.getD e (9,9)).2 == i
def pick (c : List Nat) (f : Nat → Bool) : Nat := sum (((List.range 6).filter f).map fun e => (edges c).getD e 0)
def faces (c : List Nat) : List Nat := [0,1,2,3].map fun i => pick c fun e => !at' e i
def corners (c : List Nat) : List Nat := [0,1,2,3].map fun i => pick c fun e => at' e i
/-- what the three pairs of opposite edges make, and all six edges together -/
def across (c : List Nat) : List Nat := [pick c fun e => e == 0 || e == 5, pick c fun e => e == 1 || e == 4, pick c fun e => e == 2 || e == 3, pick c fun _ => true]
def same (a b : List Nat) : Bool := a.length == b.length && a.all b.contains && b.all a.contains
/-- **1. Three sets of four, from the same six edges:** round a face, across, at a corner. Inside a set all are silent. Two items of different sets are always other. -/
def three : List (List Nat) := [faces c0, across c0, corners c0]
theorem three_sets : faces c0 = places c0 ∧ (three.flatMap id).eraseDups.length = 12 ∧
    ((List.range 3).all fun s => (List.range 3).all fun t => (three.getD s []).all fun u => (three.getD t []).all fun v => B u v == (s != t)) = true := by decide +kernel
/-- **2. Each set is one item.** In the frame of the twelve alone they have only three rows, one for each set (F7). -/
theorem three_meanings : ((three.flatMap id).map fun u => (three.flatMap id).map (B u)).eraseDups.length = 3 := by decide +kernel
/-- **3. The turn by any member of one set exchanges the other two sets,** and leaves its own. That is the bare pair: x, j, y. -/
theorem like_the_bare_pair : ((List.range 3).all fun s => (three.getD s []).all fun a => (List.range 3).all fun t => same ((three.getD t []).map (turn a)) (three.getD (if t == s then s else 3 - s - t) [])) = true := by decide +kernel
/-- **4. The step.** Whichever pair of opposite edges fires, the new four places are the four corners, and the new six edges are the same six. The old places are the corners of the new cell. -/
theorem the_step : ([0,1,2].all fun k => let c := c0.map (turn ((across c0).getD k 0)); same (places c) (corners c0) && same (edges c) (edges c0) && faces c == places c && same (corners c) (places c0)) = true := by decide +kernel
/-- **5. Items kept: what is there, round by round.** 10 meanings, then 25, 35, 36, and then no more. The three across items come in round 1, the corners in round 2, and the sum of all six edges in round 3. -/
def grow (w : List Nat) : List Nat := (w ++ w.flatMap fun a => (w.filter fun b => B a b && !w.contains (Nat.xor a b)).map fun b => Nat.xor a b).eraseDups
def round : Nat → List Nat | 0 => c0 | n + 1 => grow (round n)
theorem rounds : (round 1).length = 25 ∧ (round 2).length = 35 ∧ (round 3).length = 36 ∧ (round 4).length = 36 ∧
    (corners c0).all (fun k => !(round 1).contains k) = true ∧ (corners c0).all (round 2).contains = true ∧ ((across c0).take 3).all (fun k => !c0.contains k && (round 1).contains k) = true ∧
    (round 2).contains 63 = false := by decide +kernel
/-- **6. The six edges alone never make a place.** They are three bare pairs, silent to each other: 9 meanings in all. -/
def grow6 : List Nat := grow (edges c0)
theorem edges_alone : grow6.length = 9 ∧ (grow grow6).length = 9 ∧ (faces c0 ++ corners c0).all (fun p => !grow6.contains p) = true := by decide +kernel
/-- **7. Nothing says which set is first.** The turn that takes the cell to the next one also takes the next one to the cell. A start with the corners instead of the faces makes the same meanings in the mirror order. -/
def mirror : List Nat := c0.map (turn ((across c0).getD 0 0))
theorem mirror_start : (grow mirror).length = 25 ∧ (faces c0).all (fun p => !(grow mirror).contains p) = true ∧ (faces c0).all (grow (grow mirror)).contains = true := by decide +kernel
/-- **8. With a wall before each step, the three sets come in turn,** and after three rounds each of the ten items is back. With the step first, they come in the other order. For each of the 4 walls and 3 pairs. -/
def wall (i : Nat) (c : List Nat) : List Nat := c.map (turn (c.getD i 0))
def fire (k : Nat) (c : List Nat) : List Nat := c.map (turn ((across c).getD k 0))
theorem wall_and_step : ([0,1,2,3].all fun i => [0,1,2].all fun k => let f := fun c => fire k (wall i c); let g := fun c => wall i (fire k c)
      same (places (f c0)) (across c0) && same (places (f (f c0))) (corners c0) && f (f (f c0)) == c0 && same (places (g c0)) (corners c0) && same (places (g (g c0))) (across c0) && g (g (g c0)) == c0) = true := by decide +kernel
/-- **9. One edge for one step.** All the ways to make the corner k in two rounds. Each starts from one place l, never from the place k, and uses the edge that joins k and l and the edge opposite. All three other places occur. -/
def parents (x : Nat) : List (List Nat) := if c0.contains x then [[x]] else c0.flatMap fun a => (c0.filter fun b => B a b && Nat.blt a b && Nat.xor a b == x).map fun b => [a, b]
def ways (x : Nat) : List (List Nat) := (round 1).flatMap fun a => ((round 1).filter fun b => B a b && Nat.blt a b && Nat.xor a b == x).flatMap fun b => (parents a).flatMap fun s => (parents b).map fun t => s ++ t
def edge (k l : Nat) : Nat := (edges c0).getD (((List.range 6).filter fun e => at' e k && at' e l).headD 9) 0
def opposite (k l : Nat) : Nat := (edges c0).getD (((List.range 6).filter fun e => !at' e k && !at' e l).headD 9) 0
theorem one_edge_per_step : ([0,1,2,3].all fun k => let w := ways ((corners c0).getD k 0)
      (w.all fun s => [0,1,2,3].any fun l => l != k && same s.eraseDups [(places c0).getD l 0, edge k l, opposite k l]) &&
      [0,1,2,3].all fun l => l == k || w.any fun s => s.contains ((places c0).getD l 0)) = true := by decide +kernel
end Moments
#print axioms Moments.three_sets
#print axioms Moments.three_meanings
#print axioms Moments.like_the_bare_pair
#print axioms Moments.the_step
#print axioms Moments.rounds
#print axioms Moments.edges_alone
#print axioms Moments.mirror_start
#print axioms Moments.wall_and_step
#print axioms Moments.one_edge_per_step
