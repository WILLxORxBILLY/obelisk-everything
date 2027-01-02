/- nets on N items as edge lists; an item = bitmask of start items -/
def nb (es : List (Nat × Nat)) (N : Nat) : Array Nat := Id.run do
  let mut a := Array.mkArray N 0
  for (i,j) in es do a := (a.set! i (a[i]! ^^^ (1 <<< j))).set! j (a[j]! ^^^ (1 <<< i))
  return a
def par (n : Nat) : Bool := Id.run do
  let mut x := n; let mut p := false
  while x != 0 do p := p ^^ (x % 2 == 1); x := x / 2
  return p
def row (a : Array Nat) (u : Nat) : Nat := Id.run do
  let mut r := 0
  for i in [0:a.size] do if u.testBit i then r := r ^^^ a[i]!
  return r
def rank (a : Array Nat) : Nat := Id.run do
  let mut b : List Nat := []; 
  for v in a do
    let mut x := v
    for w in b do if x ^^^ w < x then x := x ^^^ w
    if x != 0 then b := (x :: b).mergeSort (· ≥ ·)
  return b.length
/-- closure: fire with start items only (enough) -/
def close (a : Array Nat) : Array Nat × Nat := Id.run do
  let N := a.size
  let mut seen := Array.mkArray (1 <<< N) false; let mut l : Array Nat := #[]
  for i in [0:N] do seen := seen.set! (1 <<< i) true; l := l.push (1 <<< i)
  let mut i := 0
  while i < l.size do
    let u := l[i]!
    for k in [0:N] do
      if par (u &&& a[k]!) then
        let w := u ^^^ (1 <<< k)
        if !seen[w]! then seen := seen.set! w true; l := l.push w
    i := i + 1
  return (l, N)
def path (n : Nat) : List (Nat × Nat) := (List.range (n-1)).map fun i => (i,i+1)
def grid (x y z : Nat) : List (Nat × Nat) := Id.run do
  let id := fun a b c => a + x*(b + y*c); let mut e := []
  for a in [0:x] do for b in [0:y] do for c in [0:z] do
    if a+1<x then e := (id a b c, id (a+1) b c) :: e
    if b+1<y then e := (id a b c, id a (b+1) c) :: e
    if c+1<z then e := (id a b c, id a b (c+1)) :: e
  return e
def main : IO Unit := do
  let nets : List (String × Nat × List (Nat × Nat)) := [
    ("row 8", 8, path 8), ("row with one branch (E8)", 8, path 7 ++ [(2,7)]), ("ring 8", 8, (7,0) :: path 8), ("sheet 2x4", 8, grid 2 4 1), ("cube", 8, grid 2 2 2),
    ("row 16", 16, path 16), ("branched row 16", 16, path 15 ++ [(2,15)]), ("sheet 4x4", 16, grid 4 4 1), ("sheet 2x8", 16, grid 2 8 1), ("block 2x2x4", 16, grid 2 2 4)]
  for (n, N, es) in nets do
    let a := nb es N; let (l,_) := close a
    let ch := (List.range (1 <<< N)).countP fun u => Id.run do   -- charged: q(u) = |u| + links inside u
      let mut e := 0
      for (i,j) in es do if u.testBit i && u.testBit j then e := e + 1
      let mut c := 0
      for i in [0:N] do if u.testBit i then c := c + 1
      return (c + e) % 2 == 1
    IO.println s!"{n}: planes {rank a / 2}, kept {N - rank a}, made {l.size}, charged {ch}"
