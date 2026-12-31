/- Many together. The plain net of cubes cut into cells, closed (each place next to 14). Every old place becomes a block of new ones. Does the net of the blocks read as the old net, link by link and in the mark? And how many acts does a block need: is each of its places other to what is made of those before it? -/
def next (n : Nat × Nat × Nat) (a b : Nat × Nat × Nat) : Bool := Id.run do
  let x := (b.1 + n.1 - a.1) % n.1; let y := (b.2.1 + n.2.1 - a.2.1) % n.2.1; let z := (b.2.2 + n.2.2 - a.2.2) % n.2.2
  if x == 0 && y == 0 && z == 0 then return false
  return (x ≤ 1 && y ≤ 1 && z ≤ 1) || ((x == 0 || x + 1 == n.1) && (y == 0 || y + 1 == n.2.1) && (z == 0 || z + 1 == n.2.2))
/-- cut: for each old step along an axis, how many new ones -/
def spread (c : List Nat) : List Nat := (List.range c.length).flatMap fun i => List.replicate (c.getD i 0) i
def main : IO Unit := do
  for (name, cx, cy, cz) in [("every link halved", [2,2,2,2], [2,2,2,2], [2,2,2,2]), ("every link in three", [3,3,3,3], [3,3,3,3], [3,3,3,3]), ("one new sheet", [1,2,1,1], [1,1,1,1], [1,1,1,1]), ("sheets of three kinds, uneven", [1,2,1,3], [2,1,1,1], [1,1,4,1])] do
    let (hx, hy, hz) := (spread cx, spread cy, spread cz); let n := (hx.length, hy.length, hz.length); let o := (4, 4, 4)
    let places := (List.range n.1).flatMap fun x => (List.range n.2.1).flatMap fun y => (List.range n.2.2).map fun z => (x, y, z)
    let home := fun (p : Nat × Nat × Nat) => (hx.getD p.1 0, hy.getD p.2.1 0, hz.getD p.2.2 0)
    let id := fun (p : Nat × Nat × Nat) => p.1 * 16 + p.2.1 * 4 + p.2.2
    let mut count := Array.mkArray 4096 0; let mut mark := Array.mkArray 64 0
    for p in places do
      mark := mark.modify (id (home p)) (· + 1)
      for q in places do if next n p q then count := count.modify (id (home p) * 64 + id (home q)) (· + 1)
    let old := (List.range 4).flatMap fun x => (List.range 4).flatMap fun y => (List.range 4).map fun z => (x, y, z)
    let mut good := 0; let mut marks := 0; let mut acts := 0
    for a in old do
      if (mark[id a]! + count[id a * 65]! / 2) % 2 == 1 then marks := marks + 1
      for b in old do if a != b && (count[id a * 64 + id b]! % 2 == 1) == next o a b then good := good + 1
      -- take the places of the block by the sum of their steps, and see that each is other to the sum of those before
      let block := (places.filter fun p => home p == a).toArray.qsort fun p q => p.1 + p.2.1 + p.2.2 < q.1 + q.2.1 + q.2.2
      let mut ok := true
      for i in [1:block.size] do if ((block.toList.take i).filter (next n block[i]!)).length % 2 == 0 then ok := false
      if ok then acts := acts + 1
    IO.println s!"{name}: 64 places become {places.length}; pairs of old places that read right {good} of {64*63}; marks odd {marks} of 64; blocks made one place after the other {acts} of 64"
