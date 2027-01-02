/-! Own replay: context-1220/Cycle.md and gamma-reciprocal collision. -/
def B (a b : Nat) : Nat × Nat := ((2*a + 8 - b) % 4, a)   -- pivot first
def avail (p o : Nat) : Bool := p % 2 != o % 2           -- B² changes the pair
-- three sites x y z, middle pivot y; left edge (y,x), right edge (y,z)
def moves (t : Nat × Nat × Nat) : List (Nat × Nat × Nat) :=
  let (x, y, z) := t
  (if avail y x then let (y', x') := B y x; [(x', y', z)] else []) ++
  (if avail y z then let (y', z') := B y z; [(x, y', z')] else [])
def agree (t : Nat × Nat × Nat) : Bool := let (x, y, z) := t; x == y || y == z || x == z
def both (t : Nat × Nat × Nat) : Bool := (moves t).length == 2
def mixed : List (Nat × Nat × Nat) :=
  (List.range 4).flatMap fun x => (List.range 4).flatMap fun y => (List.range 4).filterMap fun z =>
    let ps := [x % 2, y % 2, z % 2]; if ps.contains 0 && ps.contains 1 then some (x, y, z) else none
def law : Bool := mixed.all fun t => (moves t).length ≥ 1 && (moves t).all fun u =>
  mixed.contains u && both u == !both t && agree u == xor (agree t) (both t)
-- enabled edges are exactly those touching the minority-parity site
def minority (t : Nat × Nat × Nat) : Nat := let (x, y, z) := t
  if x % 2 != y % 2 && x % 2 != z % 2 then 0 else if y % 2 != x % 2 && y % 2 != z % 2 then 1 else 2
def incident : Bool := mixed.all fun t => (moves t).length == (if minority t == 1 then 2 else 1)
#eval (mixed.length, law, incident)
/-! gamma-reciprocal: three forced sends on wiring 0 land on 254. -/
def M0 : List Nat := [76, 84, 59, 181, 110, 156, 147, 104]   -- bits B C E F G H I J
#eval ([(75, 3), (109, 6), (197, 2)].map fun (s, i) => s ^^^ M0[i]!)   -- F=3, I=6, E=2
