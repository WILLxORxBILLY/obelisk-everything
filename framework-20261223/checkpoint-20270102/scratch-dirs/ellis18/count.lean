/- Counts for START.md, section 3. A net on N items as a list of links; an item = which start items are in it. Prints the planes, the kept items, how many items firing makes, and how many are charged. -/
def par (n : Nat) : Bool := Id.run do
  let mut x := n; let mut p := false
  while x != 0 do p := p ^^ (x % 2 == 1); x := x / 2
  return p
def nb (es : List (Nat × Nat)) (N : Nat) : Array Nat := es.foldl (fun a (i,j) => let a := a.set! i (a[i]! ^^^ (1 <<< j)); a.set! j (a[j]! ^^^ (1 <<< i))) (Array.mkArray N 0)
def rank (a : Array Nat) : Nat := Id.run do
  let mut b : List Nat := []
  for v in a do
    let mut x := v
    for w in b do if x ^^^ w < x then x := x ^^^ w
    if x != 0 then b := (x :: b).mergeSort (· ≥ ·)
  return b.length
def made (a : Array Nat) : Nat := Id.run do
  let N := a.size; let mut seen := Array.mkArray (1 <<< N) false; let mut l : Array Nat := #[]
  for i in [0:N] do seen := seen.set! (1 <<< i) true; l := l.push (1 <<< i)
  let mut i := 0
  while i < l.size do
    let u := l[i]!
    for k in [0:N] do
      if par (u &&& a[k]!) then
        let w := u ^^^ (1 <<< k)
        if !seen[w]! then seen := seen.set! w true; l := l.push w
    i := i + 1
  return l.size
def charged (es : List (Nat × Nat)) (N : Nat) : Nat := (List.range (1 <<< N)).countP fun u => ((List.range N).countP (u.testBit ·) + es.countP fun (i,j) => u.testBit i && u.testBit j) % 2 == 1
def path (n : Nat) : List (Nat × Nat) := (List.range (n-1)).map fun i => (i,i+1)
def block (x y z : Nat) : List (Nat × Nat) := (List.range x).flatMap fun a => (List.range y).flatMap fun b => (List.range z).flatMap fun c =>
  let id := fun a b c => a + x*(b + y*c); (if a+1<x then [(id a b c, id (a+1) b c)] else []) ++ (if b+1<y then [(id a b c, id a (b+1) c)] else []) ++ (if c+1<z then [(id a b c, id a b (c+1))] else [])
def main : IO Unit := do
  for (n, N, es) in ([("row 8", 8, path 8), ("line with a branch 8", 8, path 7 ++ [(2,7)]), ("ring 8", 8, (7,0) :: path 8), ("sheet 2x4", 8, block 2 4 1), ("cube", 8, block 2 2 2), ("row 16", 16, path 16), ("line with a branch 16", 16, path 15 ++ [(2,15)]), ("sheet 4x4", 16, block 4 4 1), ("sheet 2x8", 16, block 2 8 1), ("block 2x2x4", 16, block 2 2 4)] : List (String × Nat × List (Nat × Nat))) do
    let a := nb es N; IO.println s!"{n}: planes {rank a / 2}, kept {N - rank a}, made {made a}, charged {charged es N}"
