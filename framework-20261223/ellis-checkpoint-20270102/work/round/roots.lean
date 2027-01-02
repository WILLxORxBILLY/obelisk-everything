/- Things made by the turn with whole numbers and the even sign: x turned by y is x - (x . y) y, with x . x = 2 and x . y = -1 for linked items. How many things come out, and is the sum of (thing . k)^4 the same multiple of (k . k)^2 for all k? k runs over all whole sums with entries -2 to 2 (up to 4 items). -/
def dot (g : Array (Array Int)) (a b : Array Int) : Int := Id.run do
  let mut s := 0; for i in [0:a.size] do for j in [0:b.size] do s := s + a[i]! * g[i]![j]! * b[j]!
  return s
def main : IO Unit := do
  for (name, n, links) in [("one pair", 2, [(0,1)]), ("row of three", 3, [(0,1), (1,2)]), ("row of four", 4, [(0,1), (1,2), (2,3)]), ("one with three others", 4, [(0,1), (0,2), (0,3)])] do
    let g : Array (Array Int) := (Array.range n).map fun i => (Array.range n).map fun j => if i == j then 2 else if links.contains (i, j) || links.contains (j, i) then -1 else 0
    let mut l : Array (Array Int) := (Array.range n).map fun i => (Array.range n).map fun j => if i == j then 1 else 0
    let mut go := true
    while go do
      go := false
      for x in l do for y in l do
        let d := dot g x y; let z := (Array.range n).map fun i => x[i]! - d * y[i]!
        if !l.contains z then l := l.push z; go := true
    let mut ks : List (Array Int) := [#[]]; for _ in [0:n] do ks := ks.flatMap fun k => [-2, -1, 0, 1, 2].map fun c => k.push (c : Int)
    let mut lo : Option (Int × Int) := none; let mut round := true
    for k in ks do
      let q := dot g k k; let f := l.foldl (fun s x => let d := dot g x k; s + d*d*d*d) 0
      if q != 0 then match lo with
        | none => lo := some (f, q*q)
        | some (a, b) => if a * (q*q) != f * b then round := false
    IO.println s!"{name}: {l.size} ways; round in the fourth power: {round}"
