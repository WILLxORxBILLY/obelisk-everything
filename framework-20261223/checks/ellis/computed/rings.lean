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
/-- the longest closed ring among the made items, all different -/
def main : IO Unit := do
  let rowL := fun i j : Nat => i + 1 == j || j + 1 == i
  for n in [4, 5, 6, 7, 8] do
    for s in [Start.mk "all next to all" n (fun i j => i != j), Start.mk "branching row" n (fun i j => if i == n-1 || j == n-1 then i + j == n + 1 else rowL i j)] do
      let b := mkB s; let l := made s b
      let ok := (List.range 13).filter fun k => k ≥ 4 && (find b l k (fun i j => rowL i j || (i + j == k - 1 && (i == 0 || j == 0))) #[] 6000000).1
      IO.println s!"{n} items, {s.name}: rings of {ok} places"
