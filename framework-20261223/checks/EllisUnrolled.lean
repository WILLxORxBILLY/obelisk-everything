/-! # Two endless nets with three lines at each place. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
A small net, unrolled: a place is where a route ends, together with how often (forward less back) the route used each line outside a tree.
flat = unrolled from 2 places joined by 3 lines (the honeycomb). space = unrolled from the tetrahedron (4 places, 6 lines).
A place is one number: its kind a + 4 (X + 64 (Y + 64 Z)), with X, Y, Z counted from 32. -/
namespace Unrolled
/-- the lines of the small net: from, to, and what the line adds -/
abbrev Small := List (Nat × Nat × Nat)
def flat : Small := [(0,1,0),(0,1,4),(0,1,256)]
def space : Small := [(0,1,0),(0,2,0),(0,3,0),(1,2,4),(2,3,256),(3,1,16384)]
def o (a : Nat) : Nat := a + 4 * (32 + 64 * (32 + 64 * 32))
/-- from place p: every line at p with the place at its other end. A line is 8 (its first place) + its number in the small net. -/
def steps (N : Small) (p : Nat) : List (Nat × Nat) := (N.zip (List.range N.length)).flatMap fun ((a, b, s), i) =>
  (if p % 4 == a then [(8 * p + i, p + b + s - a)] else []) ++ (if p % 4 == b then [(8 * (p + a - b - s) + i, p + a - b - s)] else [])
/-- routes of k lines that never turn straight back: (lines, last first; the end) -/
def routes (N : Small) (p : Nat) : Nat → List (List Nat × Nat)
  | 0 => [([], p)]
  | k+1 => (routes N p k).flatMap fun (l, e) => ((steps N e).filter fun s => l.head? != some s.1).map fun s => (s.1 :: l, s.2)
/-- the loops of k lines through p, each once: two routes from p that part at once and meet, and do not come in by the same line -/
def loops (N : Small) (p k : Nat) : List (List Nat) := (routes N p (k / 2)).flatMap fun (r, e) => (routes N p (k - k / 2)).filterMap fun (t, d) =>
  if e == d && Nat.blt (r.getLastD 0) (t.getLastD 0) && r.head? != t.head? then some (r.reverse ++ t) else none
def sum (a b : List Nat) : List Nat := (a.filter fun e => !b.contains e) ++ (b.filter fun e => !a.contains e)
def gain (N : Small) (p k : Nat) : List Nat := (loops N p k).foldl sum []
def at' (N : Small) (p : Nat) : List Nat := (steps N p).map (·.1)
def other (N : Small) (p : Nat) : List Nat := (steps N p).map (·.2)
/-- the pair of lines at p that a loop uses: its first and its last -/
def uses (l : List Nat) (e f : Nat) : Bool := (l.head? == some e && l.getLast? == some f) || (l.head? == some f && l.getLast? == some e)
/-- **1. Flat.** No loop under 6 lines. 3 loops of 6 at each place, one for each pair of lines. -/
theorem flat_loops : ([0,1].all fun a => ([3,4,5].all fun k => (loops flat (o a) k).isEmpty) && (loops flat (o a) 6).length == 3 &&
    ((at' flat (o a)).all fun e => (at' flat (o a)).all fun f => e == f || ((loops flat (o a) 6).filter fun l => uses l e f).length == 1)) = true := by decide +kernel
/-- **2. Space.** No loop under 10 lines. 15 loops of 10 at each place, five for each pair of lines. -/
theorem space_short : ([0,1,2,3].all fun a => [3,4,5,6,7,8,9].all fun k => (loops space (o a) k).isEmpty) = true := by decide +kernel
theorem space_loops : ([0,1,2,3].all fun a => let L := loops space (o a) 10; L.length == 15 &&
    ((at' space (o a)).all fun e => (at' space (o a)).all fun f => e == f || (L.filter fun l => uses l e f).length == 5)) = true := by decide +kernel
/-- **3. Each shortest loop has 6 or 10 different lines, so each half has 3 or 5: an odd number, so it is charged.** -/
theorem halves_charged : ([0,1].all fun a => (loops flat (o a) 6).all fun l => l.eraseDups.length == 6) = true ∧
    ([0,1,2,3].all fun a => (loops space (o a) 10).all fun l => l.eraseDups.length == 10) = true ∧ 6 / 2 % 2 = 1 ∧ 10 / 2 % 2 = 1 := by decide +kernel
/-- **4. What a place gains is not nothing, and it is made of loops:** 12 lines (flat) and 36 lines (space), none of them at the place; each place on it is met an even number of times -/
def closed (N : Small) (g : List Nat) : Bool :=
  let ends := g.flatMap fun e => let s := N.getD (e % 8) (0,0,0); [e / 8, e / 8 + s.2.1 + s.2.2 - s.1]
  ends.all fun p => (ends.filter fun r => r == p).length % 2 == 0
theorem flat_gain : ([0,1].all fun a => let g := gain flat (o a) 6; g.length == 12 && closed flat g && (at' flat (o a)).all fun e => !g.contains e) = true := by decide +kernel
theorem space_gain : ([0,1,2,3].all fun a => let g := gain space (o a) 10; g.length == 36 && closed space g && (at' space (o a)).all fun e => !g.contains e) = true := by decide +kernel
/-- **5. Passing whole lists does not close here:** two places on either side of a third share only that one -/
def share (N : Small) (p r : Nat) : Nat := ((other N p).filter fun w => (other N r).contains w).length
theorem one_shared : ([(flat, 2), (space, 4)].all fun (N, n) => (List.range n).all fun a => (other N (o a)).all fun w => (other N w).all fun r => r == o a || share N (o a) r == 1) = true := by decide +kernel
/-- **6. Each shortest loop goes once each way over the lines it uses.** Flat: over all 3. Space: over 5 of the 6, so there are six kinds, one for each line left out. -/
def left (n : Nat) (l : List Nat) : List Nat := (List.range n).filter fun i => (l.filter fun e => e % 8 == i).length != 2
theorem six_kinds : ([0,1].all fun a => (loops flat (o a) 6).all fun l => left 3 l == []) = true ∧
    ([0,1,2,3].all fun a => (loops space (o a) 10).all fun l => (left 6 l).length == 1) = true ∧
    ([0,1,2,3].all fun a => (List.range 6).all fun i => ((loops space (o a) 10).filter fun l => left 6 l == [i]).length == (if (space.getD i (9,9,9)).1 == a || (space.getD i (9,9,9)).2.1 == a then 2 else 3)) = true := by decide +kernel
/-! ## The hand. A renaming of the small net's places moves its loops. Its determinant says whether it is a turn (1) or a mirror (-1). -/
def use (l : List Nat) (a b : Nat) : Int := ((l.zip (l.drop 1)).foldl (fun s p => if p == (a, b) then s + 1 else if p == (b, a) then s - 1 else s) 0)
def det (m : List (List Int)) : Int := let g := fun i k => (m.getD i []).getD k 0
  g 0 0 * (g 1 1 * g 2 2 - g 1 2 * g 2 1) - g 0 1 * (g 1 0 * g 2 2 - g 1 2 * g 2 0) + g 0 2 * (g 1 0 * g 2 1 - g 1 1 * g 2 0)
def perms : List (List Nat) := (List.range 4).flatMap fun a => (List.range 4).flatMap fun b => (List.range 4).flatMap fun c => (List.range 4).filterMap fun d =>
  if [a,b,c,d].eraseDups.length == 4 then some [a,b,c,d] else none
def moved (s : List Nat) : List (List Int) := [[0,1,2,0],[0,2,3,0],[0,3,1,0]].map fun l => let r := l.map fun a => s.getD a 0; [use r 1 2, use r 2 3, use r 3 1]
/-- **7. All 24 renamings of the tetrahedron are turns of its unrolled net, and none is a mirror.** -/
theorem no_mirror : perms.length = 24 ∧ (perms.all fun s => det (moved s) == 1) = true := by decide +kernel
/-! ## Firing makes a half (`Slide.slide`). Loop of n lines: line i joins places i and i+1, line n+i goes out from place i. -/
def touches (n g u : Nat) : Bool := xor (g.testBit u) (xor (g.testBit ((u + n - 1) % n)) (g.testBit (n + u)))
/-- one slide: two lines of a place that g touches are added -/
def slide (n g h : Nat) : Bool := (List.range n).any fun u => touches n g u &&
  [(u, (u + n - 1) % n), (u, n + u), ((u + n - 1) % n, n + u)].any fun (a, b) => Nat.xor (Nat.xor g (2 ^ a)) (2 ^ b) == h
def path (n : Nat) : List Nat → Bool
  | g :: h :: t => slide n g h && path n (h :: t)
  | _ => true
/-- **8. From one line, slides reach the lines 0, 2, 4 of a loop of 6, and the lines 0, 2, 4, 6, 8 of a loop of 10** -/
theorem half_is_made : path 6 [1, 97, 98, 100, 84, 21] = true ∧ 21 = 2^0 + 2^2 + 2^4 ∧
    path 10 [1, 1537, 1538, 1540, 1544, 17944, 17940, 17956, 1588, 1620, 1364, 341] = true ∧ 341 = 2^0 + 2^2 + 2^4 + 2^6 + 2^8 := by decide +kernel
end Unrolled
#print axioms Unrolled.space_loops
#print axioms Unrolled.space_gain
#print axioms Unrolled.six_kinds
#print axioms Unrolled.no_mirror
#print axioms Unrolled.half_is_made
