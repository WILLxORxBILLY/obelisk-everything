s{/- What does it cost to shift a told length\?.*?-/\n}{/- Two things, for the plain net with side 6.
   gaps SEED HOW-MANY : for waves by chance, what can be read at a moment: 12 lengths for each pair of places, 6 of them can be made by moving the places. Do the gaps (one at each link) see all the rest, and nothing else?
   price J SEED HOW-MANY : after J cuts a told link is 3^J fine links in a row. For a told wave q all fine waves k = (q + 2 pi l / 6) / 3^J can carry it (l in a box of 3^J on a side, and each with its second set).
     sum = over these waves, for one unit of cost each: |told lengths, without what moving the places does|^2. The price of shifting a told length is 1 / sum. Six costs: acts x beat^0 .. beat^4, and last the sum of the squared gaps themselves, as read at one moment, each counted with 1 / side.
     In units of the coarse net: a table of a cell of side r goes as 1 / r^2, a told s (length squared) as 3^J times the sum of the fine s, the beat as 3^J, the places as 27^J. -/\n}s;
s{def main \(args : List String\) : IO Unit := do\n  let J := args\[0\]!\.toNat!; let seed := args\[1\]!\.toNat!; let many := args\[2\]!\.toNat!;}{def main (args0 : List String) : IO Unit := do
  let mode := args0[0]!; let args := if mode == "gaps" then "0" :: args0.drop 1 else args0.drop 1
  let J := args[0]!.toNat!; let seed := args[1]!.toNat!; let many := args[2]!.toNat!;};
s{(  let side := 3\^J;)}{  -- the gaps at a moment: for each of the 12 links, a list (link f, its place, number): gap = minus the sum over the cells of space round it
  let pairs4 : Array (Nat × Nat) := #[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
  let tets : Array (Array V) := (([#[0,0,0], #[a,0,0]] : List P).flatMap fun o => fiveCells o 1).toArray.map fun (p, q, r, s) => #[at_ p 0, at_ q 0, at_ r 0, at_ s 0]
  let mut links : Array Nat := #[]; for t in tets do for (i, j) in pairs4 do let (x, _) := kk t[i]! t[j]!; if !links.contains (ix x) then links := links.push (ix x)
  let mut G3 : Array (Nat × Nat × V × Float) := #[]; let mut round := Array.mkArray 12 0.0
  for t in tets do
    let id := pairs4.map fun (i, j) => kk t[i]! t[j]!; let s2 := pairs4.map fun (i, j) => Float.ofInt (len2 t[i]! t[j]!)
    for e in [0:6] do
      let (x, u) := id[e]!; let en := (links.findIdx? (· == ix x)).getD 99; let (i, j) := pairs4[e]!; round := round.modify en (· + angle s2 i j)
      for f in [0:6] do let (y, v) := id[f]!; G3 := G3.push (en, ix y, subV v u, - dAngle s2 e f)
$1};
s{    let mut sum := Array\.mkArray 6 0\.0\n}{    if mode == "gaps" then
      -- the gaps of all 12 unit changes, as 12 rows; what moving the places gives; and how many of them are independent
      let mut rows : Array (Array C) := Array.mkArray 12 (Array.mkArray 12 (0,0))
      for (en, y, d, x) in G3 do let c := (links.findIdx? (· == y)).getD 99; let z := ex (dot q d); rows := rows.modify en fun r => r.modify c fun t => (t.1 + x*z.1, t.2 + x*z.2)
      -- moving a place: link (u, u + d) changes by 2 d . (move at u + d  -  move at u)
      let mut worst := 0.0
      for o in [0:2] do for i in [0:3] do
        let col := links.map fun l => let y := L[l]!; let d := y.extract 1 5; let s0 := y[0]!; let odd := fun (n : Int) => n % 2 != 0; let here := (s0 != 0) == (o == 1); let there := (odd (s0 + (d[0]!+d[1]!+d[2]!)/6)) == (o == 1)
          let x := 2 * Float.ofInt d[i]!; let e := ex (dot q d); ca (if there then (x*e.1, x*e.2) else (0,0)) (if here then (-x, 0) else (0,0))
        for r in rows do let z := (Array.range 12).foldl (fun s c => ca s (cm r[c]! col[c]!)) ((0,0) : C); worst := max worst (z.1*z.1 + z.2*z.2).sqrt
      -- independent gaps: take the greatest row left, take it out of the others
      let mut R := rows; let mut sizes : Array Float := #[]
      for _ in [0:12] do
        let n := R.map fun r => r.foldl (fun s z => s + z.1*z.1 + z.2*z.2) (0 : Float); let m := n.foldl max 0; sizes := sizes.push m.sqrt
        if m > 1e-20 then
          let b := R[(n.findIdx? (· == m)).getD 0]!.map fun z => (z.1/m.sqrt, z.2/m.sqrt)
          R := R.map fun r => let z := (Array.range 12).foldl (fun s c => ca s (cm (cc b[c]!) r[c]!)) ((0,0) : C); (Array.range 12).map fun c => cs r[c]! (cm z b[c]!)
      IO.println s!"wave {q.map (· * 6)}: moving the places makes gaps of {worst} at most; independent gaps, by size: {sizes}"; continue
    let mut sum := Array.mkArray 6 0.0\n};
s{for n in \[0:6\] do let wf : Float := w \* fs; sum := sum\.modify n \(· \+ x / Float\.pow wf n\.toFloat\)}{for n in [0:5] do let wf : Float := w * fs; sum := sum.modify n (· + x / Float.pow wf n.toFloat)
      -- the same with the gaps themselves in place of the acts
      let gp := vs.map fun v => Id.run do
        let mut g := Array.mkArray 12 ((0,0) : C)
        for (en, y, d, x) in G3 do let z := cm v[y]! (ex (dot k d)); g := g.modify en fun t => (t.1 + x*z.1, t.2 + x*z.2)
        return g
      let g00 := (ip gp[0]! gp[0]!).1; let g11 := (ip gp[1]! gp[1]!).1; let g01 := ip gp[0]! gp[1]!; let dg := g00*g11 - (g01.1*g01.1 + g01.2*g01.2)
      let xg : Float := (t00*g11 + t11*g00 - 2.0*(g01.1*t10.1 - g01.2*t10.2)) / dg; sum := sum.modify 5 (· + xg / Float.pow fs 3.0)};
s{let \(x, u\) := kk c\[i\]! c\[j\]!; \(ix x, u,}{let (x, u) := kk c[i]! c[j]!; (ix x, u,};
