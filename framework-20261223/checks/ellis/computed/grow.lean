import Std.Data.HashSet
/- Real nets, by yes or no. All things that are made in n rounds from a patch of the net of k dimensions; for the start item in the middle, the number of links to each start item, and how many start items are within L links. Tests D/2^n - 1 <= links <= D/2^n + 2 (D = steps at the start). -/
def par (x : Nat) : Bool := Id.run do
  let mut y := x; let mut c := false
  while y != 0 do
    if y % 2 == 1 then c := !c
    y := y / 2
  return c
def run (k side n : Nat) : IO Unit := do
  let N := side ^ k
  let co := fun (i : Nat) => (List.range k).map fun d => (i / side ^ d) % side
  let dist := fun (i j : Nat) => ((co i).zip (co j)).foldl (fun s p => s + (p.1 - p.2) + (p.2 - p.1)) 0
  let nb := (Array.range N).map fun i => (List.range N).foldl (fun s j => if dist i j == 1 then s ||| (1 <<< j) else s) 0
  let nbOf := fun (u : Nat) => (List.range N).foldl (fun s i => if u.testBit i then s ^^^ nb[i]! else s) 0
  let mut T : Array (Nat × Nat) := (Array.range N).map fun i => (1 <<< i, nb[i]!)
  let mut seen : Std.HashSet Nat := T.foldl (fun h t => h.insert t.1) {}
  for _ in [0:n] do
    let old := T
    for i in [0:old.size] do for j in [0:i] do
      let a := old[i]!; let b := old[j]!
      if a.2 &&& b.1 != 0 then if par (a.2 &&& b.1) then
        let m := a.1 ^^^ b.1
        if !seen.contains m then
          seen := seen.insert m; T := T.push (m, nbOf m)
  let mid := (List.range k).foldl (fun s d => s + (side / 2) * side ^ d) 0
  let mut d : Array Nat := Array.mkArray T.size 999
  d := d.set! mid 0
  let mut front := #[mid]; let mut l := 0
  while !front.isEmpty do
    let mut nx := #[]; l := l + 1
    for f in front do
      let a := (T[f]!).2
      for g in [0:T.size] do
        if d[g]! == 999 then
          let x := a &&& (T[g]!).1
          if x != 0 then if par x then d := d.set! g l; nx := nx.push g
    front := nx
  let s := 2 ^ n
  let mut bad := 0; let mut tab : Array (Nat × Nat × Nat) := #[]
  for D in [1:side] do
    let ls := (List.range N).filterMap fun i => if dist mid i == D then some d[i]! else none
    if !ls.isEmpty then
      let lo := ls.foldl min 999; let hi := ls.foldl max 0
      tab := tab.push (D, lo, hi)
      if D > (lo + 1) * s || hi * s > D + 2 * s then bad := bad + 1
  let cnt := (List.range 7).map fun L => ((List.range N).filter fun i => d[i]! <= L).length
  IO.println s!"{k} dimensions, side {side}, {n} rounds: {T.size} things; (steps, least links, most links) {tab.toList}; outside the bounds: {bad}; start items within 0..6 links: {cnt}"
def main (a : List String) : IO Unit := do
  let v := a.toArray.map String.toNat!
  run v[0]! v[1]! v[2]!
