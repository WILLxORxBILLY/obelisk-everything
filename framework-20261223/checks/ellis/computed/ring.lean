import Std.Data.HashSet
/- Attack on `endless_is_never_seen`: how big must a closed net be, so that nobody within L links at depth n sees that it is closed? Counts the things within L links of one start item, up to n rounds, for the closed net (N around, in k directions) and for the endless one (a piece that is large enough). The theorem says: N >= 2 (L + 1) 2^n is enough. Prints the smallest N from which on all counts agree. -/
def par (x : Nat) : Bool := Id.run do
  let mut y := x; let mut c := false
  while y != 0 do
    if y % 2 == 1 then c := !c
    y := y / 2
  return c
/-- the numbers of things within 0, 1, ..., top links of the middle item -/
def counts (k side n top : Nat) (closed : Bool) : Array Nat := Id.run do
  let N := side ^ k
  let co := fun (i d : Nat) => (i / side ^ d) % side
  let near := fun (i j : Nat) => Id.run do
    let mut s := 0
    for d in [0:k] do
      let a := co i d; let b := co j d; let e := max a b - min a b
      s := s + (if closed then min e (side - e) else e)
    return s == 1
  let nb := (Array.range N).map fun i => (List.range N).foldl (fun s j => if near i j then s ||| (1 <<< j) else s) 0
  let mut T : Array (Nat × Nat) := (Array.range N).map fun i => (1 <<< i, nb[i]!)
  let mut seen : Std.HashSet Nat := T.foldl (fun h t => h.insert t.1) {}
  for _ in [0:n] do
    let old := T
    for i in [0:old.size] do for j in [0:i] do
      let a := old[i]!; let b := old[j]!
      let x := a.2 &&& b.1
      if x != 0 then if par x then
        let m := a.1 ^^^ b.1
        if !seen.contains m then seen := seen.insert m; T := T.push (m, a.2 ^^^ b.2)
  let mid := (List.range k).foldl (fun s d => s + (side / 2) * side ^ d) 0
  let mut far := Array.mkArray T.size 999
  far := far.set! mid 0
  let mut front := #[mid]; let mut l := 0
  let mut out := #[1]
  while l < top do
    let mut nx := #[]; l := l + 1
    for f in front do
      let a := (T[f]!).2
      for g in [0:T.size] do
        if far[g]! == 999 then
          let x := a &&& (T[g]!).1
          if x != 0 then if par x then far := far.set! g l; nx := nx.push g
    front := nx
    out := out.push (out.back! + nx.size)
  return out
def main (a : List String) : IO Unit := do
  let v := a.toArray.map String.toNat!
  let k := v[0]!; let n := v[1]!; let top := v[2]!
  let enough := 2 * (top + 1) * 2 ^ n
  let free := counts k (enough + 1) n top false
  for L in [1:top+1] do
    let bound := 2 * (L + 1) * 2 ^ n
    let mut least := 0; let mut bad := 0
    for N in [3:bound+3] do
      let c := counts k N n L true
      let same := (List.range (L + 1)).all fun i => c[i]! == free[i]!
      if !same then least := N + 1; if N >= bound then bad := bad + 1
    IO.println s!"{k} directions, {n} rounds, within {L} links: endless {free.toList.take (L+1)}; seen as closed below {least} around; the theorem says {bound} is enough; against it: {bad}"
