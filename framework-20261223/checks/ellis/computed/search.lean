/- What can be made from a small start? Items are sums of the n start items, as bits. B from the start's links. All turns are made until nothing new comes. Then: the longest plain row, and which nets of 9 or 8 places are there (all places with different readings as items). -/
def par (n : Nat) : Nat := (List.range 16).foldl (fun s i => (s + (n >>> i) % 2) % 2) 0
structure Start where (name : String) (n : Nat) (link : Nat → Nat → Bool)
def mkB (s : Start) : Array (Array Bool) := Id.run do
  let m := 1 <<< s.n
  let row := (Array.range s.n).map fun i => (List.range s.n).foldl (fun a j => if s.link i j then a ||| (1 <<< j) else a) 0
  let img := (Array.range m).map fun x => (List.range s.n).foldl (fun a i => if (x >>> i) % 2 == 1 then a ^^^ row[i]! else a) 0
  return (Array.range m).map fun x => (Array.range m).map fun y => par (img[x]! &&& y) == 1
def made (s : Start) (b : Array (Array Bool)) : Array Nat := Id.run do
  let m := 1 <<< s.n; let mut has := (Array.range m).map fun x => (List.range s.n).any fun i => x == 1 <<< i
  let mut list := (Array.range s.n).map fun i => 1 <<< i; let mut k := 0
  while k < list.size do
    let x := list[k]!
    for y in list[0:k+1] do if b[x]![y]! then
      let z := x ^^^ y; if !has[z]! then has := has.set! z true; list := list.push z
    k := k + 1
  return list
/-- can the net with the given links be found among the made items, all different? -/
partial def find (b : Array (Array Bool)) (list : Array Nat) (size : Nat) (link : Nat → Nat → Bool) (got : Array Nat) (left : Nat) : Bool × Nat := Id.run do
  if got.size == size then return (true, left)
  let i := got.size; let mut left := left
  for z in (if i == 0 then list[0:1] else list[0:list.size]) do       -- all made items are alike for the turns, so the first may be the first
    if left == 0 then return (false, 0)
    left := left - 1
    if !got.contains z && (List.range i).all (fun j => b[z]![got[j]!]! == link i j) then
      let (f, l) := find b list size link (got.push z) left
      if f then return (true, l)
      left := l
  return (false, left)
def say (r : Bool × Nat) : String := if r.1 then "yes" else if r.2 == 0 then "not found" else "no"
def main : IO Unit := do
  let rowL := fun i j : Nat => i + 1 == j || j + 1 == i
  let grid := fun w i j : Nat => (i / w == j / w && (i % w + 1 == j % w || j % w + 1 == i % w)) || (i % w == j % w && (i / w + 1 == j / w || j / w + 1 == i / w))
  let cube := fun i j : Nat => let d := i ^^^ j; d == 1 || d == 2 || d == 4
  for n in [4, 5, 6, 7] do
    for s in [Start.mk "all next to all" n (fun i j => i != j), Start.mk "row" n rowL, Start.mk "star" n (fun i j => (i == 0) != (j == 0)), Start.mk "ring" n (fun i j => rowL i j || (i + j == n - 1 && (i == 0 || j == 0)))] do
      let b := mkB s; let l := made s b
      let mut best := 0
      for k in [1:n+4] do if best + 1 == k && (find b l k rowL #[] 30000000).1 then best := k
      IO.println s!"{n} items, {s.name}: {l.size} items can be made of {(1 <<< n) - 1} sums; longest plain row {best}"
  let near := fun (i j : Nat) => i != j && !(i + j == 1)       -- all next to all, but for the first two
  let near2 := fun (i j : Nat) => i != j && !(i + j == 1) && !(i + j == 5 && (i == 2 || i == 3))
  for n in [6, 7, 8, 9, 10] do
    for s in [Start.mk "all next to all" n (fun i j => i != j), Start.mk "branching row" n (fun i j => if i == n-1 || j == n-1 then i + j == n + 1 else rowL i j), Start.mk "all next to all but one pair" n near, Start.mk "all next to all but two pairs" n near2] do
      let b := mkB s; let l := made s b; let c := 4000000
      IO.println s!"{n} items, {s.name}: {l.size} made; plane of 3 × 3 places: {say (find b l 9 (grid 3) #[] c)}; cube of 8: {say (find b l 8 cube #[] c)}; longest row {(List.range (n+3)).foldl (fun best k => if best + 1 == k && (find b l k rowL #[] c).1 then k else best) 0}"
