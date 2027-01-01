/- Who reads the rings of a past? Real pasts, drawn evenly from all things of one depth, two linked pairs and three linked pairs.
   count.bin where : for each height of a reader: how many rings have their nearest reader there, counted as sets, and how many new ring signs there are.
   count.bin kinds 8 10 12 : rings of four against rings of six.
   count.bin gap 8 10 12 14 : told g1 + 2 g2 = t. Three ways to count: each ring once; only at the first reader in each branch; and there so that no act is used twice. The mean of g1 / t over the least squares part: 1 = the least gap. For t near 0.5, 1 and 2 times its usual size. -/
structure Frame where
  name : String
  start : Array Nat
  top : Nat
  J : Array Nat
def bit (x k : Nat) : Nat := (x >>> k) % 2
def lab (J : Array Nat) (x : Nat) : Nat := (List.range J.size).foldl (fun L k => if bit x k == 1 then L ^^^ J[k]! else L) 0
def par (x : Nat) : Nat := (List.range 8).foldl (fun s k => s + bit x k) 0 % 2
def other (J : Array Nat) (x y : Nat) : Bool := par (lab J x &&& y) == 1
def two : Frame := ⟨"two linked pairs", #[1, 2, 4, 8, 5], 15, #[2, 1, 8, 4]⟩
def three : Frame := ⟨"three linked pairs", #[1, 2, 4, 8, 16, 32, 5, 20], 63, #[2, 1, 8, 4, 32, 16]⟩
/-- what part of the things of depth n at most means v, for n = 0 .. d. Exact counts to depth 6, parts of one after that (start things no longer matter then: less than 1 in 10^30) -/
def parts (F : Frame) (d : Nat) : Array (Array Float) := Id.run do
  let ok := (Array.range (F.top+1)).map fun p => (Array.range (F.top+1)).map fun q => p != 0 && q != 0 && other F.J p q
  let s := (Array.range (F.top+1)).map fun v => (F.start.filter (· == v)).size
  let mut c := s; let mut f : Array Float := #[]; let mut out := #[]
  for n in [0:d+1] do
    if n ≤ 6 then
      if n > 0 then
        let b := c; c := (Array.range (F.top+1)).map fun v => if v == 0 then 0 else (List.range F.top).foldl (fun t i => if ok[i+1]![(i+1) ^^^ v]! then t + b[i+1]! * b[(i+1) ^^^ v]! else t) s[v]!
      let z := c.foldl (· + ·) 0; let sh := if z.log2 > 900 then z.log2 - 900 else 0
      f := c.map fun x => (x >>> sh).toFloat / (z >>> sh).toFloat
    else
      let b := f; let g : Array Float := (Array.range (F.top+1)).map fun v => if v == 0 then (0.0 : Float) else (List.range F.top).foldl (fun (t : Float) i => if ok[i+1]![(i+1) ^^^ v]! then t + b[i+1]! * b[(i+1) ^^^ v]! else t) 0.0
      let z : Float := g.foldl (· + ·) 0.0; f := g.map (· / z)
    out := out.push f
  return out
def next (s : UInt64) : UInt64 := let s := s ^^^ (s <<< 13); let s := s ^^^ (s >>> 7); s ^^^ (s <<< 17)
def unit (s : UInt64) : Float := (s >>> 11).toNat.toFloat / 9007199254740992.0
/-- the meanings j steps down in one thing of depth n, drawn evenly -/
def layer (F : Frame) (ps : Array (Array Float)) (n j : Nat) (s0 : UInt64) : Array Nat × UInt64 := Id.run do
  let mut s := next s0; let mut u := unit s; let mut v := 1
  for w in [1:F.top+1] do { if u >= 0 then { v := w; u := u - ps[n]![w]! } }
  let mut row := #[v]
  for k in [0:j] do
    let p := ps[n-k-1]!; let mut r := #[]
    for a0 in row do
      let w := fun (i : Nat) => if (i ^^^ a0) != 0 && other F.J i (i ^^^ a0) then p[i]! * p[i ^^^ a0]! else 0.0
      let z := (List.range F.top).foldl (fun (t : Float) i => t + w (i+1)) 0.0
      s := next s; let mut left := unit s * z; let mut a := 0
      for i in [1:F.top+1] do { let x := w i; if left >= 0 && x > 0 then { a := i; left := left - x } }
      r := (r.push a).push (a ^^^ a0)
    row := r
  return (row, s)
/-- the free meanings of a set -/
def put (b : Array Nat) (x : Nat) : Array Nat := Id.run do
  let mut x := x; for y in b do { if (x ^^^ y) < x then x := x ^^^ y }
  if x == 0 then return b
  return ((b.map fun y => if (y ^^^ x) < y then y ^^^ x else y).push x).qsort (· > ·)
def two_ (x : Float) : Float := Float.round (x * 1000) / 10
def whereMain : IO Unit := do
  for (F, kind) in [(two, #[1, 2, 4, 7]), (three, #[1, 2, 4, 7])] do
    let j := 12; let n := j + 4; let ps := parts F n; let mut s : UInt64 := 88172645463325252
    let mut sets := Array.mkArray (j+1) 0.0; let mut news := Array.mkArray (j+1) 0; let many := 20; let mut most := 0; let mut free := 0
    for _ in [0:many] do
      let (row, s') := layer F ps n j s; s := s'
      let mut B : Array (Array Nat) := row.map fun v => put #[] v
      let mut C : Array (Array Float) := row.map fun v => kind.map fun k => if k == v then 1.0 else 0.0
      for h in [1:j+1] do
        let mut B' := #[]; let mut C' := #[]
        for i in [0:B.size/2] do
          let p := B[2*i]!; let q := B[2*i+1]!; let y := q.foldl put p; let d := p.size + q.size - y.size
          news := news.modify h (· + d); most := max most d; B' := B'.push y; free := free + d
          let a := C[2*i]!; let b := C[2*i+1]!; let c := (Array.range 4).map fun k => a[k]! + b[k]!
          let pr := fun (x : Array Float) => x.foldl (· * ·) 1.0
          sets := sets.modify h (· + (pr c - pr a - pr b)); C' := C'.push c
        B := B'; C := C'
    let zs := sets.foldl (· + ·) 0; let zn := news.foldl (· + ·) 0
    IO.println s!"{F.name}: {many} things of depth {n}, {2^j} places {j} steps down. Rings of one kind of four, as sets: {(zs / many.toFloat).round} for each thing. New ring signs: {zn.toFloat / many.toFloat} for each thing, at most {most} at one reader"
    IO.println s!"  nearest reader 1, 2 .. {j} steps above them, rings as sets, in %: {(List.range j).map fun i => two_ (sets[i+1]! / zs)}"
    IO.println s!"  new ring signs there, in %: {(List.range j).map fun i => two_ (news[i+1]!.toFloat / zn.toFloat)}"
-- weights of - w .. w
abbrev D := Array Float
def conv (a b : D) : D := Id.run do
  let mut r : D := Array.mkArray (a.size + b.size - 1) 0
  for i in [0:a.size] do { let x := a[i]!; if x != 0 then for j in [0:b.size] do { let y := b[j]!; if y != 0 then r := r.modify (i+j) (· + x*y) } }
  return r
def walk (m : Nat) : D := (List.range m).foldl (fun d _ => conv d #[0.5, 0, 0.5]) #[1]
/-- a list of values with weights, in at most 600 bins -/
abbrev L := Array (Float × Float)
def ofD (d : D) : L := let w := ((d.size-1)/2).toFloat; ((Array.range d.size).filter fun i => d[i]! > 1e-13).map fun i => (i.toFloat - w, d[i]!)
def bins (l : L) : L := Id.run do
  let mx := l.foldl (fun m x => max m x.1.abs) 0
  let sd := Float.sqrt (l.foldl (fun s x => s + x.2 * x.1 * x.1) 0); let w := min mx (8 * sd) / 300 + 1e-9
  let mut a : Array Float := Array.mkArray 603 0; let mut b := a
  for (v, p) in l do { let k := (min 602 (max 0 (v / w + 301.5))).toUInt64.toNat; a := a.modify k (· + p); b := b.modify k (· + p*v) }
  return ((Array.range 603).filter fun k => a[k]! > 0).map fun k => (b[k]! / a[k]!, a[k]!)
def mul (a b : L) : L := Id.run do { let mut r : L := #[]; for (x, p) in a do { for (y, q) in b do r := r.push (x*y, p*q) }; return r }
/-- how the product of four sums of m signs is spread -/
def block (c : Array Nat) : L := let w := fun (k : Nat) => ofD (walk c[k]!); bins (mul (bins (mul (w 0) (w 1))) (bins (mul (w 2) (w 3))))
def blockD (c : Array Nat) : D := Id.run do
  let m := c.foldl (· * ·) 1; let mut r : D := Array.mkArray (2*m+1) 0; let w := c.map fun k => ofD (walk k)
  for (x, p) in w[0]! do for (y, q) in w[1]! do for (z, u) in w[2]! do for (t, e) in w[3]! do r := r.modify ((x*y*z*t + m.toFloat).toUInt64.toNat) (· + p*q*u*e)
  return r
def var (l : L) : Float := l.foldl (fun s x => s + x.2 * x.1 * x.1) 0
/-- mean of g1 / t over the least squares part, for t near 0.5, 1, 2 times its usual size -/
def line (g1 g2 : L) : Array Float := Id.run do
  let v1 := var g1; let v2 := var g2; let part := v1 / (v1 + 4*v2); let sd := Float.sqrt (v1 + 4*v2); let at_ : Array Float := #[0.5, 1, 2]
  let mut A : Array Float := #[0,0,0]; let mut B := A
  for (x, p) in g1 do for (y, q) in g2 do
    let t := x + 2*y; let u := t.abs / sd
    for k in [0:3] do if (u - at_[k]!).abs < 0.15 * at_[k]! then { let z := p*q*(if t < 0 then -1 else 1); A := A.modify k (· + z*x); B := B.modify k (· + z*t) }
  return (Array.range 3).map fun k => A[k]! / B[k]! / part
def gapMain (js : List Nat) : IO Unit := do
  let F := two; let k1 := #[1, 2, 4, 7]; let k2 := #[8, 3, 5, 14]   -- each four adds up to nothing, and they share no meaning
  for j in js do
    let n := j + 4; let ps := parts F n; let mut s : UInt64 := 1181783497276652981; let many := 12
    let mut all := #[0.0,0,0]; let mut once := all; let mut strict := all; let mut N := 0; let mut S := 0; let mut R := 0.0; let mut cnt := 0
    for _ in [0:many] do
      let (row, s') := layer F ps n j s; s := s'
      let count := fun (r : Array Nat) (k : Array Nat) => k.map fun m => (r.filter (· == m)).size
      let c1 := count row k1; let c2 := count row k2
      if c1.all (· > 0) && c2.all (· > 0) then
        -- the first readers: from the lowest up, a place takes part in the first ring it gets into
        let first := fun (k : Array Nat) => Id.run do
          let mut C : Array (Array Nat × Bool) := row.map fun v => (k.map fun m => if m == v then 1 else 0, false); let mut g : D := #[1]; let mut N := 0; let mut S := 0
          for _ in [0:j] do
            let mut C' := #[]
            for i in [0:C.size/2] do
              let (a, da) := C[2*i]!; let (b, db) := C[2*i+1]!; let c := (Array.range 4).map fun m => a[m]! + b[m]!
              if da || db then C' := C'.push (#[0,0,0,0], true)         -- a ring was read below: no first reader here
              else if c.all (· > 0) then { g := conv g (blockD c); N := N + 1; S := S + c.foldl min c[0]!; C' := C'.push (#[0,0,0,0], true) } else C' := C'.push (c, false)
            C := C'
          return (ofD g, N, S)
        let (f1, n1, s1) := first k1; let (f2, n2, s2) := first k2
        let a := line (block c1) (block c2); let o := line (bins f1) (bins f2); let q := line (bins (ofD (walk s1))) (bins (ofD (walk s2)))
        all := (Array.range 3).map fun i => all[i]! + a[i]!; once := (Array.range 3).map fun i => once[i]! + o[i]!; strict := (Array.range 3).map fun i => strict[i]! + q[i]!; N := N + n1 + n2; S := S + s1 + s2; cnt := cnt + 1
        R := R + (c1.foldl (fun t m => t * m.toFloat) 1.0) + (c2.foldl (fun t m => t * m.toFloat) 1.0)
    let out := fun (x : Array Float) => x.toList.map fun y => Float.round (y / cnt.toFloat * 1000) / 1000
    IO.println s!"{2^j} places, {cnt} things: each ring once ({(R / (2 * cnt.toFloat)).round} rings for a gap): {out all}; only at the first reader ({Float.round (N.toFloat / (2 * cnt.toFloat))} first readers): {out once}; and no act twice ({Float.round (S.toFloat / (2 * cnt.toFloat))} rings): {out strict}"
    (← IO.getStdout).flush
/-- rings of four against rings of six, in real pasts of three linked pairs: as sets, and if no act counts twice -/
def kindsMain (js : List Nat) : IO Unit := do
  let F := three; let k4 := #[1, 2, 4, 7]; let k6 := #[8, 16, 32, 3, 5, 62]   -- each adds up to nothing, and they share no meaning
  for j in js do
    let n := j + 4; let ps := parts F n; let mut s : UInt64 := 88172645463325252; let many := 20
    let mut a4 := 0.0; let mut a6 := 0.0; let mut b4 := 0; let mut b6 := 0; let mut all := 0
    for _ in [0:many] do
      let (row, s') := layer F ps n j s; s := s'
      let count := fun (k : Array Nat) => k.map fun m => (row.filter (· == m)).size
      let c4 := count k4; let c6 := count k6; let pr := fun (c : Array Nat) => c.foldl (fun t m => t * m.toFloat) 1.0
      a4 := a4 + pr c4; a6 := a6 + pr c6; b4 := b4 + c4.foldl min c4[0]!; b6 := b6 + c6.foldl min c6[0]!; all := all + c4.foldl (· + ·) 0 + c6.foldl (· + ·) 0
    let m := many.toFloat; let r := fun (x : Float) => Float.round (100 * x) / 100
    IO.println s!"{2^j} places, {many} things, {r (all.toFloat / (10 * m))} copies of each act: rings of six for each ring of four, as sets: {r (a6 / a4)}; if no act counts twice: {r (b6.toFloat / b4.toFloat)} ({r (b4.toFloat / m)} rings of four, {r (b6.toFloat / m)} rings of six)"
    (← IO.getStdout).flush
def main (args : List String) : IO Unit := do
  if args == ["where"] then whereMain
  else if args.head? == some "kinds" then kindsMain ((args.drop 1).filterMap String.toNat?)
  else gapMain ((args.drop 1).filterMap String.toNat?)
