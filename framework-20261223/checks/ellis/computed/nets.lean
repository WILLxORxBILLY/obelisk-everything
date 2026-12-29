/- Attack on `no_growth`: random nets in one piece, all things of all rounds until nothing new comes. For all distances D and all rulers R >= 2: is 2 L (R + 1) <= 3 r D + 4 (R + 1)? Prints the largest growth of a reading, (L / r) / (D / R), among distances that are at least one ruler long. -/
def par (x : Nat) : Bool := Id.run do
  let mut y := x; let mut c := false
  while y != 0 do
    if y % 2 == 1 then c := !c
    y := y / 2
  return c
def links (T : Array (Nat × Nat)) (a : Nat) : Array Nat := Id.run do
  let mut d : Array Nat := Array.mkArray T.size 999
  d := d.set! a 0
  let mut front := #[a]; let mut l := 0
  while !front.isEmpty do
    let mut nx := #[]; l := l + 1
    for f in front do
      let x := (T[f]!).2
      for g in [0:T.size] do
        if d[g]! == 999 then if par (x &&& (T[g]!).1) then d := d.set! g l; nx := nx.push g
    front := nx
  return d
def grow (N : Nat) (nb : Array Nat) (T : Array (Nat × Nat)) : Array (Nat × Nat) := Id.run do
  let mut seen := Array.mkArray (2 ^ N) false
  for t in T do seen := seen.set! t.1 true
  let mut out := T
  for i in [0:T.size] do for j in [0:i] do
    let a := T[i]!; let b := T[j]!
    if par (a.2 &&& b.1) then
      let m := a.1 ^^^ b.1
      if !seen[m]! then
        seen := seen.set! m true
        out := out.push (m, (List.range N).foldl (fun s i => if m.testBit i then s ^^^ nb[i]! else s) 0)
  return out
def main (a : List String) : IO Unit := do
  let v := a.toArray.map String.toNat!
  let N := v[0]!; let nets := v[1]!
  let mut g := mkStdGen v[2]!
  let mut tests := 0; let mut bad := 0; let mut best : Float := 0; let mut depth := 0; let mut what := ""
  for k in [0:nets] do
    let mut nb := Array.mkArray N 0
    let link := fun (nb : Array Nat) (i j : Nat) => (nb.set! i (nb[i]! ||| (1 <<< j))).set! j ((nb.set! i (nb[i]! ||| (1 <<< j)))[j]! ||| (1 <<< i))
    for i in [1:N] do
      -- a long thin part, and crowding at one end
      let (c, g') := randNat g 0 3; g := g'
      let (j, g') := randNat g 0 (i - 1); g := g'
      nb := link nb i (if c != 0 then i - 1 else j)
    let (extra, g') := randNat g 0 6; g := g'
    for _ in [0:extra] do
      let (i, g') := randNat g 0 (N / 2); g := g'
      let (j, g') := randNat g 0 (N / 2); g := g'
      if i != j then nb := link nb i j
    let mut T := (Array.range N).map fun i => (1 <<< i, nb[i]!)
    let d0 := (Array.range N).map fun i => links T i
    let mut n := 0; let mut go := true
    while go do
      let T' := grow N nb T
      go := T'.size != T.size
      if go then
        T := T'; n := n + 1; depth := max depth n
        let dn := (Array.range N).map fun i => links T i
        for i in [0:N] do for j in [0:i] do
          let D := d0[i]![j]!; let L := dn[i]![j]!
          for p in [0:N] do for q in [0:p] do
            let R := d0[p]![q]!; let r := dn[p]![q]!
            if R >= 2 then
              tests := tests + 1
              if r < 2 || 2 * (L * (R + 1)) > 3 * (r * D) + 4 * (R + 1) then bad := bad + 1
              if D >= R then
                let f := (Float.ofNat (L * R)) / (Float.ofNat (r * D))
                if f > best then best := f; what := s!"D {D}, R {R}, L {L}, r {r}, round {n}, net {k}"
  IO.println s!"{nets} nets of {N} items: {tests} tests, against the bound: {bad}; rounds up to {depth}; largest growth {best} ({what})"
