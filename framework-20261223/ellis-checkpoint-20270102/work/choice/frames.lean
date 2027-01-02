/- Which nets are the same things? For each net as a start: how many things it makes. Then: is a cube of 8 places among the things of a row with one branch, does it make all of them, and how many choices of places with one table are there? -/
def par (n : Nat) : Bool := Id.run do
  let mut x := n; for s in [16, 8, 4, 2, 1] do x := x ^^^ (x >>> s)
  return x % 2 == 1
def images (n : Nat) (link : Nat → Nat → Bool) : Array Nat := Id.run do
  let row := (Array.range n).map fun i => (List.range n).foldl (fun a j => if link i j then a ||| (1 <<< j) else a) 0
  return (Array.range (1 <<< n)).map fun x => (List.range n).foldl (fun a i => if (x >>> i) % 2 == 1 then a ^^^ row[i]! else a) 0
def made (img : Array Nat) (start : Array Nat) : Array Nat := Id.run do
  let mut has := (Array.range img.size).map fun x => start.contains x
  let mut list := start; let mut k := 0
  while k < list.size do
    let x := list[k]!; let ix := img[x]!
    for j in [0:k] do
      let y := list[j]!
      if !has[x ^^^ y]! then if par (ix &&& y) then has := has.set! (x ^^^ y) true; list := list.push (x ^^^ y)
    k := k + 1
  return list
def rowL (i j : Nat) : Bool := i + 1 == j || j + 1 == i
def branch (n i j : Nat) : Bool := if i == n-1 || j == n-1 then i + j == n + 1 else rowL i j
def box (a b i j : Nat) : Bool :=   -- a wide, b deep, the rest high
  let (x, y, z) := (i % a, i / a % b, i / (a*b)); let (u, v, w) := (j % a, j / a % b, j / (a*b))
  let d := (max x u - min x u) + (max y v - min y v) + (max z w - min z w); d == 1
def silentToAll (img : Array Nat) : Nat := (img.filter (· == 0)).size
/-- count (or find) the ways to put a table on made things; the first thing is held, and the count is taken times the number of things -/
partial def ways (img list : Array Nat) (n : Nat) (link : Nat → Nat → Bool) (got : Array Nat) (stop : Bool) : Nat × Array Nat := Id.run do
  if got.size == n then return (1, got)
  let i := got.size; let mut c := 0; let mut f : Array Nat := #[]
  for z in (if i == 0 then list[0:1] else list[0:list.size]) do
    if !got.contains z && (List.range i).all (fun j => par (img[z]! &&& got[j]!) == link i j) then
      let (d, g) := ways img list n link (got.push z) stop
      if d > 0 && f.size == 0 then f := g
      c := c + d
      if stop && c > 0 then return (c, f)
  return (c, f)
def main : IO Unit := do
  for (name, n, link) in [("row of 8", 8, rowL), ("all next to all, 8", 8, fun i j => i != j), ("row with a branch, 8", 8, branch 8), ("cube of 2 × 2 × 2", 8, box 2 2), ("plane of 2 × 4", 8, box 2 8),
      ("row with a branch, 12", 12, branch 12), ("plane of 3 × 4", 12, box 3 12), ("box of 2 × 2 × 3", 12, box 2 2), ("plane of 2 × 6", 12, box 2 12), ("row of 12", 12, rowL)] do
    let img := images n link; let l := made img ((Array.range n).map fun i => 1 <<< i)
    IO.println s!"{name}: makes {l.size} things of {(1 <<< n) - 1} sums; {silentToAll img - 1} sums silent to all"
  let img := images 8 (branch 8); let all := made img ((Array.range 8).map fun i => 1 <<< i)
  let (c, f) := ways img all 8 (box 2 2) #[] true
  IO.println s!"a cube among the {all.size} things of the row with a branch: {decide (c > 0)}, as sums {f}; the cube alone makes {(made img f).size} of them"
  let s := images 8 (box 2 2); let allc := made s ((Array.range 8).map fun i => 1 <<< i); let (c2, f2) := ways s allc 8 (branch 8) #[] true
  IO.println s!"a row with a branch among the {allc.size} things of the cube: {decide (c2 > 0)}, as sums {f2}; it makes {(made s f2).size} of them"
  for (name, n, link) in [("row", 5, rowL), ("row", 6, rowL), ("row", 7, rowL), ("row with a branch", 6, branch 6), ("row with a branch", 7, branch 7)] do
    let img := images n link; let l := made img ((Array.range n).map fun i => 1 <<< i)
    IO.println s!"{name} of {n}: {l.size} things; choices of places with this table: {(ways img l n link #[] false).1 * l.size}"
