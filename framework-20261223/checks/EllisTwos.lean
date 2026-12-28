/-! # The tetrahedron, unrolled by twos. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
A place = where a route on the tetrahedron ends, together with how often it used the edges 12, 23 and 31, forward less back, by n's.
One number: kind + 4 (X + n (Y + n Z)). For n = 2 there are 32 places. An edge of this net = 6 (X + n (Y + n Z)) at its first end + its number in the tetrahedron. -/
namespace Twos
def small : List (Nat × Nat × Nat × Nat × Nat) := [(0,1,0,0,0),(0,2,0,0,0),(0,3,0,0,0),(1,2,1,0,0),(2,3,0,1,0),(3,1,0,0,1)]
def steps (n p : Nat) : List (Nat × Nat) :=
  let a := p % 4; let X := p / 4 % n; let Y := p / 4 / n % n; let Z := p / 4 / n / n
  (small.zip (List.range 6)).flatMap fun ((b, c, x, y, z), i) =>
    (if a == b then [(6 * (p / 4) + i, c + 4 * ((X + x) % n + n * ((Y + y) % n + n * ((Z + z) % n))))] else []) ++
    (if a == c then let q := (X + n - x) % n + n * ((Y + n - y) % n + n * ((Z + n - z) % n)); [(6 * q + i, b + 4 * q)] else [])
/-- routes of k edges that never turn straight back: (edges, last first; the end) -/
def routes (n p : Nat) : Nat → List (List Nat × Nat)
  | 0 => [([], p)]
  | k+1 => (routes n p k).flatMap fun (l, e) => ((steps n e).filter fun s => l.head? != some s.1).map fun s => (s.1 :: l, s.2)
/-- the closed routes of k edges through p, each once: two routes from p that part at once and meet -/
def loops (n p k : Nat) : List (List Nat) := (routes n p (k / 2)).flatMap fun (r, e) => (routes n p (k - k / 2)).filterMap fun (t, d) =>
  if e == d && Nat.blt (r.getLastD 0) (t.getLastD 0) && r.head? != t.head? then some (r.reverse ++ t) else none
def at' (n p : Nat) : List Nat := (steps n p).map (·.1)
def uses (l : List Nat) (e f : Nat) : Bool := (l.head? == some e && l.getLast? == some f) || (l.head? == some f && l.getLast? == some e)
def places : List Nat := List.range 32
/-- **1. No loop under six edges. Three loops of six at each place, one for each pair of edges.** -/
theorem one_for_each_pair : (places.all fun p => ([3,4,5].all fun k => (loops 2 p k).isEmpty) && (loops 2 p 6).length == 3 &&
    ((at' 2 p).all fun e => (at' 2 p).all fun f => e == f || ((loops 2 p 6).filter fun l => uses l e f).length == 1)) = true := by decide +kernel
/-- **2. Each of them is a triangle of the tetrahedron, gone round twice.** Its six edges are different, so each half has three: it is charged. -/
theorem triangle_twice : (places.all fun p => (loops 2 p 6).all fun l => l.eraseDups.length == 6 &&
    (l.map (· % 6)).take 3 == (l.map (· % 6)).drop 3 && ((l.map (· % 6)).take 3).eraseDups.length == 3) = true := by decide +kernel
def bits (l : List Nat) : Nat := l.foldl (fun s e => Nat.xor s (2 ^ e)) 0
/-- all the loops of six, each as one number with 48 bits -/
def six : List Nat := (places.flatMap fun p => (loops 2 p 6).map bits).eraseDups
/-- **3. A closed sheet:** 32 places, 48 edges and 16 loops, each edge in exactly two loops. 32 - 48 + 16 = 0. -/
theorem closed_sheet : six.length = 16 ∧ ((List.range 48).all fun e => (six.filter fun l => l.testBit e).length == 2) = true ∧ 32 + 16 = 48 := by decide +kernel
/-- **4. The sheet has two sides:** the loops can be given directions so that every edge is used once each way. -/
def far (n e : Nat) : Nat × Nat := let p := 4 * (e / 6) + (small.getD (e % 6) (9,9,0,0,0)).1; (p, (((steps n p).filter fun s => s.1 == e).map (·.2)).headD 0)
/-- the places one after the other round a loop from p, as pairs (from, to) -/
def round (p : Nat) (l : List Nat) : List (Nat × Nat) := (l.foldl (fun (s : List (Nat × Nat) × Nat) e => let f := far 2 e; let q := if f.1 == s.2 then f.2 else f.1; (s.1 ++ [(s.2, q)], q)) ([], p)).1
def directed : List (List (Nat × Nat)) :=
  -- start from one loop and give each neighbour the opposite direction on the edge they share
  let all := (places.flatMap fun p => (loops 2 p 6).map (round p)).foldl (fun (s : List (List (Nat × Nat))) r => if s.any fun t => r.all fun (a, b) => t.contains (a, b) || t.contains (b, a) then s else s ++ [r]) []
  let rev := fun (r : List (Nat × Nat)) => r.map fun (a, b) => (b, a)
  (List.range 6).foldl (fun s _ => all.foldl (fun s r => if s.any fun t => t == r || t == rev r then s else
    if s.any fun t => t.any fun (a, b) => r.contains (b, a) then s ++ [r] else if s.any fun t => t.any fun (a, b) => r.contains (a, b) then s ++ [rev r] else s) s) (all.take 1)
theorem two_sides : directed.length = 16 ∧ directed.flatten.length = 96 ∧ directed.flatten.eraseDups.length = 96 := by decide +kernel
def gain (p : Nat) : Nat := (loops 2 p 6).foldl (fun s l => Nat.xor s (bits l)) 0
/-- **5. What a place gains:** 12 edges, none at the place. -/
theorem gains : (places.all fun p => ((List.range 48).filter fun e => (gain p).testBit e).length == 12 && (at' 2 p).all fun e => !(gain p).testBit e) = true := by decide +kernel
/-- the sum of the gains of a set of places, the set given by 32 bits -/
def gains_of (m : Nat) : Nat := places.foldl (fun s p => if m.testBit p then Nat.xor s (gain p) else s) 0
/-- for each of the 16 loops of six, in the order of `six`, a set of places -/
def sets : List Nat := [13229, 913, 12349, 12350, 916, 13220, 12313, 932, 13117, 1945, 13988, 5181, 143413, 209828, 1179692, 1254962]
/-- **6. The places fix the loops:** each loop of six is the sum of the gains of a set of places. So if every place is even, every loop of six is flat. -/
theorem places_fix_the_loops : (sets.map gains_of == six) = true := by decide +kernel
/-- **7. Two directions.** All 16 loops of six add to nothing. No smaller sum of them does: each edge is in exactly two loops (3), so a loop in such a sum brings in
every loop that shares an edge with it, and in at most five steps that is all 16. So 15 are independent. The net has 48 - 32 + 1 = 17 independent loops. Two are left: the two ways round. -/
def spread (s : List Nat) : List Nat := six.filter fun l => s.any fun t => Nat.land l t != 0
theorem two_directions : (six.foldl Nat.xor 0 == 0) = true ∧ (spread (spread (spread (spread (spread (six.take 1))))) == six) = true ∧ 48 + 1 = 32 + 17 ∧ 17 = 15 + 2 := by decide +kernel
end Twos
#print axioms Twos.one_for_each_pair
#print axioms Twos.closed_sheet
#print axioms Twos.two_directions
#print axioms Twos.two_sides
#print axioms Twos.places_fix_the_loops
#print axioms Twos.gains
#print axioms Twos.triangle_twice
