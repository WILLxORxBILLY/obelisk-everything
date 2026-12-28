/-! # The tetrahedron, unrolled by threes and by fours. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
A place = where a route on the tetrahedron ends, together with how often it used the edges 12, 23 and 31, forward less back, by n's.
One number: kind + 4 (X + n (Y + n Z)). For n = 2 there are 32 places. An edge of this net = 6 (X + n (Y + n Z)) at its first end + its number in the tetrahedron. -/
namespace Fours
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
/-- **By threes and by fours.** By threes the shortest loops have 9 edges, an odd number: no halves. By fours they have 10, and there are 15 at a place, as in the endless net. -/
theorem by_threes : ([0,1,2,3].all fun p => ([3,4,5,6,7,8].all fun k => (loops 3 p k).isEmpty) && (loops 3 p 9).length == 3) = true := by decide +kernel
theorem by_fours : ([0,1,2,3].all fun p => ([3,4,5,6,7,8,9].all fun k => (loops 4 p k).isEmpty) && (loops 4 p 10).length == 15) = true := by decide +kernel
end Fours
#print axioms Fours.by_threes
#print axioms Fours.by_fours
