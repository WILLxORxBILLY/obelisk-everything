/- Attack on the arrival law: random nets in one piece. An event e comes in round t; it is linked with item 0 only. All things of all rounds are made; for each thing it is kept whether e is in its derivation. The first round in which something made from e is other to item b, d steps from item 0, must be the first n with d + 2^t <= 2^n. -/
def par (x : Nat) : Bool := Id.run do
  let mut y := x; let mut c := false
  while y != 0 do
    if y % 2 == 1 then c := !c
    y := y / 2
  return c
def main (a : List String) : IO Unit := do
  let v := a.toArray.map String.toNat!
  let N := v[0]!; let nets := v[1]!
  let mut g := mkStdGen v[2]!
  let mut tests := 0; let mut bad := 0; let mut stretched := 0; let mut together := 0; let mut pairs := 0; let mut far := 0
  for _ in [0:nets] do
    let mut nb := Array.mkArray (N + 1) 0
    let link := fun (nb : Array Nat) (i j : Nat) => let x := nb.set! i (nb[i]! ||| (1 <<< j)); x.set! j (x[j]! ||| (1 <<< i))
    for i in [1:N] do
      let (c, g') := randNat g 0 5; g := g'
      let (j, g') := randNat g 0 (i - 1); g := g'
      nb := link nb i (if c != 0 then i - 1 else j)
    let (extra, g') := randNat g 0 2; g := g'
    for _ in [0:extra] do
      let (i, g') := randNat g 0 (N - 1); g := g'
      let (j, g') := randNat g 0 (N - 1); g := g'
      if i != j then nb := link nb i j
    -- steps from item 0
    let mut d := Array.mkArray N 999
    d := d.set! 0 0
    for l in [0:N] do for i in [0:N] do if d[i]! == l then for j in [0:N] do if nb[i]!.testBit j && d[j]! == 999 then d := d.set! j (l + 1)
    nb := link nb N 0
    let nbOf := fun (m : Nat) => (List.range (N + 1)).foldl (fun s i => if m.testBit i then s ^^^ nb[i]! else s) 0
    let mut before : Array Nat := #[]
    for t in [0:4] do
      let mut seen := Array.mkArray (2 ^ (N + 2)) false
      let mut T : Array (Nat × Nat × Bool) := (Array.range N).map fun i => (1 <<< i, nb[i]!, false)
      for x in T do seen := seen.set! (2 * x.1) true
      let mut arr := Array.mkArray N 999
      for n in [0:t+6] do
        if n == t then T := T.push (1 <<< N, nb[N]!, true); seen := seen.set! (2 * (1 <<< N) + 1) true
        for x in T do if x.2.2 then for b in [0:N] do if arr[b]! == 999 && x.2.1.testBit b then arr := arr.set! b n
        if arr.all (· != 999) then break
        let old := T
        for i in [0:old.size] do for j in [0:i] do
          let p := old[i]!; let q := old[j]!
          if par (p.2.1 &&& q.1) then
            let m := p.1 ^^^ q.1; let w := p.2.2 || q.2.2; let k := 2 * m + (if w then 1 else 0)
            if !seen[k]! then seen := seen.set! k true; T := T.push (m, nbOf m, w)
      for b in [0:N] do
        far := max far d[b]!
        let law := ((List.range 20).find? fun n => d[b]! + 2 ^ t <= 2 ^ n).getD 999
        tests := tests + 1
        if arr[b]! != law then bad := bad + 1
        if t > 0 then
          pairs := pairs + 1
          if arr[b]! > before[b]! + 1 then stretched := stretched + 1
          if arr[b]! == before[b]! then together := together + 1
      before := arr
  IO.println s!"{nets} nets of {N} items, up to {far} steps, sent in rounds 0 to 3: {tests} arrivals, against the law: {bad}; {pairs} pairs of signals one round apart: arrived stretched {stretched}, arrived together {together}"
