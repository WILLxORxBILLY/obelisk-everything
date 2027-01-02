/- The news on any net in four directions that repeats itself, given by its cells: how many waves run, and how much they lag. Decimal numbers; the nets are those of free.lean. -/
abbrev F := Float
@[inline] def ad (a b : F) : F := a + b
@[inline] def su (a b : F) : F := a - b
@[inline] def mu (a b : F) : F := a * b
def inv (a : F) : F := 1 / a
def dv (a b : F) : F := a / b
abbrev V := Array Int
def sub (u v : V) : V := Array.zipWith u v (· - ·)
def addv (u v : V) : V := Array.zipWith u v (· + ·)
def toF (x : Int) : F := Float.ofInt x
def sq (g : Array F) (d : V) : F := (List.range 4).foldl (fun s i => (List.range 4).foldl (fun s j => ad s (mu g[i*4+j]! (toF (d[i]! * d[j]!)))) s) 0
def pairs5 : Array (Nat × Nat) := ((List.range 5).flatMap fun i => (List.range 5).filterMap fun j => if i < j then some (i, j) else none).toArray
def inv4 (g : Array F) : Array F := Id.run do
  let mut a := g; let mut b : Array F := (Array.range 16).map fun k => if k / 4 == k % 4 then 1 else 0
  for c in [0:4] do
    let mut q := c; for r in [c:4] do if a[r*4+c]!.abs > a[q*4+c]!.abs then q := r
    for k in [0:4] do let t := a[c*4+k]!; a := a.set! (c*4+k) a[q*4+k]!; a := a.set! (q*4+k) t; let t := b[c*4+k]!; b := b.set! (c*4+k) b[q*4+k]!; b := b.set! (q*4+k) t
    let d := inv a[c*4+c]!; for k in [0:4] do a := a.set! (c*4+k) (mu a[c*4+k]! d); b := b.set! (c*4+k) (mu b[c*4+k]! d)
    for r in [0:4] do if r != c then let f := a[r*4+c]!; for k in [0:4] do a := a.set! (r*4+k) (su a[r*4+k]! (mu f a[c*4+k]!)); b := b.set! (r*4+k) (su b[r*4+k]! (mu f b[c*4+k]!))
  return b
def half : F := inv 2
/-- the table of one cell. All cells of a net are weighed by their size (det): vol = how many times the least cell -/
def cell (T : Array F) (v : Array V) (vol : F) : Array F := Id.run do
  let s := fun (i j : Nat) => sq T (sub v[j]! v[i]!)
  let g := (Array.range 16).map fun k => mu half (su (ad (s 0 (k/4+1)) (s 0 (k%4+1))) (if k/4 == k%4 then 0 else s (k/4+1) (k%4+1)))
  let q := inv4 g
  let G := (Array.range 25).map fun k => let i := k / 5; let j := k % 5
    if i > 0 && j > 0 then q[(i-1)*4+(j-1)]! else if i == 0 && j == 0 then q.foldl ad 0 else let m := (max i j) - 1; su 0 (ad (ad q[m*4]! q[m*4+1]!) (ad q[m*4+2]! q[m*4+3]!))
  let dG := fun (i j k l : Nat) => mu half (ad (mu G[i*5+k]! G[j*5+l]!) (mu G[i*5+l]! G[j*5+k]!))
  let mut K : Array F := Array.mkArray 100 0
  for (i, j) in pairs5 do
    let r := ((List.range 5).filter fun x => x != i && x != j).toArray; let a := r[0]!; let b := r[1]!; let c := r[2]!
    let s1 := s a b; let s2 := s a c; let s3 := s b c; let w := su (ad s1 s2) s3; let det := su (mu s1 s2) (dv (mu w w) 4)
    let part := [((a, b), mu half (su (ad s2 s3) s1)), ((a, c), mu half (su (ad s1 s3) s2)), ((b, c), mu half w)]
    for e in [0:10] do
      let (k, l) := pairs5[e]!
      let n := su (dG i j k l) (mu (mu half G[i*5+j]!) (ad (dv (dG i i k l) G[i*6]!) (dv (dG j j k l) G[j*6]!)))
      for ((x, y), d) in part do let q := (pairs5.findIdx? (· == (x, y))).getD 0; K := K.modify (q*10+e) (su · (mu vol (dv (mu d n) (mu 4 det))))
  return K
def det4 (m : Array Int) (n : Nat) : Int :=   -- size of a cell, by minors
  match n with
  | 0 => 1
  | n+1 => (List.range (n+1)).foldl (fun s c => s + (if c % 2 == 0 then 1 else -1) * m[c]! * det4 (((List.range ((n+1)*(n+1))).filterMap fun z => if z / (n+1) > 0 && z % (n+1) != c then some m[z]! else none).toArray) n) 0
structure Net where (cells : List (Array V))
def odd3 (v : V) : Int := v[0]! + v[1]! + v[2]!
/-- first place of a link: the one that comes first tick by tick, then by steps -/
def first (u v : V) : Bool := let d := sub v u; match d.toList.reverse.find? (· != 0) with | some x => x > 0 | none => true
def perms (n : Nat) : List (List Nat) := match n with
  | 0 => [[]]
  | n+1 => (perms n).flatMap fun l => (List.range (n+1)).map fun i => l.take i ++ [n] ++ l.drop i
def e (i : Nat) : V := (Array.range 4).map fun j => if i == j then 1 else 0
/-- the plain net: 24 cells -/
def plain : Net := ⟨(perms 4).map fun q => (q.foldl (fun (l : Array V) i => l.push (addv l.back! (e i))) #[#[0,0,0,0]])⟩
/-- a space net times ticks: each space cell, its places in a fixed order, gives four cells -/
def timesTick (cells : List (List V)) (before : V → V → Bool) : Net := ⟨cells.flatMap fun c =>
  let c := c.foldl (fun (l : List V) x => (l.filter fun y => before y x) ++ [x] ++ (l.filter fun y => !before y x)) []
  (List.range 4).map fun j => ((c.take (j+1)) ++ (c.drop j).map fun v => addv v (e 3)).toArray⟩
def cube (o : V) : List V := (List.range 8).map fun b => addv o #[Int.ofNat (b%2), Int.ofNat (b/2%2), Int.ofNat (b/4), 0]
/-- five cells to a cube: the four odd corners cut off, and the middle one of the four even places -/
def five : List (List V) := [#[0,0,0,0], #[1,0,0,0]].flatMap fun o =>
  let c := cube o; let ev := c.filter fun v => odd3 v % 2 == 0; let od := c.filter fun v => odd3 v % 2 != 0
  ev :: od.map fun w => w :: ev.filter fun v => (sub v w).foldl (fun s x => s + x*x) 0 == 1
def lin (v : V) : Int := v[0]! + 2*v[1]! + 4*v[2]!
def evenFirst (u v : V) : Bool := let a := odd3 u % 2; let b := odd3 v % 2; if a != b then a < b else lin u < lin v
def oddFirst (u v : V) : Bool := let a := odd3 u % 2; let b := odd3 v % 2; if a != b then a > b else lin u < lin v
def evenFirstTurned (u v : V) : Bool := let a := odd3 u % 2; let b := odd3 v % 2; if a != b then a < b else lin u > lin v
/-- sixteen cells to a box, ticks treated like links: the eight odd corners cut off; the eight even places make the middle, cut round one axis -/
def sixteen : Net := ⟨[#[0,0,0,0], #[1,0,0,0]].flatMap fun o =>
  let c := (List.range 16).map fun b => addv o #[Int.ofNat (b%2), Int.ofNat (b/2%2), Int.ofNat (b/4%2), Int.ofNat (b/8)]
  let par := fun (v : V) => (v.foldl (· + ·) 0) % 2; let ev := c.filter fun v => par v == 0; let od := c.filter fun v => par v != 0
  let far := fun (u v : V) => (sub u v).foldl (fun s x => s + x*x) 0
  let low := ev.filter fun v => v[3]! == 0; let prs := low.map fun v => (v, (ev.filter fun w => far v w == 4).headD v)
  let ax := prs.headD (o, o); let r := prs.drop 1
  (od.map fun w => (w :: ev.filter fun v => far v w == 1).toArray) ++ (List.range 8).map fun b => (#[ax.1, ax.2] ++ ((List.range 3).map fun i => let q := r.getD i (o,o); if (b >>> i) % 2 == 0 then q.1 else q.2).toArray)⟩
def size (n : Net) (c : Array V) : Nat := (det4 (((List.range 4).flatMap fun i => (sub c[i+1]! c[0]!).toList).toArray) 4).natAbs
abbrev C := Float × Float
@[inline] def cm (a b : C) : C := (a.1*b.1 - a.2*b.2, a.1*b.2 + a.2*b.1)
/-- the table, put together beforehand: entries (row, column, step from the first place of the row to that of the column, number) -/
structure Quick where (N : Nat) (places : Nat) (L : Array (Nat × V)) (t : Array Nat) (d : Array V) (x : FloatArray)
def quick (n : Net) (sort : V → Nat) (places : Nat) (g : Array F) : Quick := Id.run do
  let mut L : Array (Nat × V) := #[]; let key := fun (u v : V) => (sort u, sub v u)
  for c in n.cells do for (i, j) in pairs5 do
    let (u, v) := if first c[i]! c[j]! then (c[i]!, c[j]!) else (c[j]!, c[i]!); let k := key u v; if !L.contains k then L := L.push k
  let N := L.size; let mut es : Array (Array (V × Float)) := Array.mkArray (N*N) #[]
  for c in n.cells do
    let K := cell g c (size n c).toFloat
    let id := pairs5.map fun (i, j) => let (u, v) := if first c[i]! c[j]! then (c[i]!, c[j]!) else (c[j]!, c[i]!); ((L.findIdx? (· == key u v)).getD 0, u)
    for a in [0:10] do for b in [0:10] do
      let (t, x) := id[a]!; let (u, y) := id[b]!; if u <= t then
        let d := sub y x; es := es.modify (t*N+u) fun l => match l.findIdx? (·.1 == d) with | some i => l.modify i fun (d, m) => (d, m + K[a*10+b]!) | none => l.push (d, K[a*10+b]!)
  let mut q : Quick := ⟨N, places, L, #[], #[], ⟨#[]⟩⟩
  for z in [0:N*N] do for (d, m) in es[z]! do if m.abs > 1e-12 then q := { q with t := q.t.push z, d := q.d.push d, x := q.x.push m }
  return q
/-- how many own values lie below 0, with the moves of the places lifted -/
def neg (q : Quick) (sort : V → Nat) (k : Array Float) : Nat := Id.run do
  let N := q.N; let ph := fun (d : V) => let a := (List.range 4).foldl (fun s i => s + Float.ofInt d[i]! * k[i]!) 0; ((Float.cos a, Float.sin a) : C)
  let mut M : Array C := Array.mkArray (N*N) (0, 0)
  for i in [0:q.t.size] do let p := ph q.d[i]!; let x := q.x.get! i; M := M.modify q.t[i]! fun m => (m.1 + x*p.1, m.2 + x*p.2)
  let m := 4*q.places; let mut W : Array C := Array.mkArray (N*m) (0, 0)
  for t in [0:N] do
    let (s, d) := q.L[t]!; let o : V := if s == 0 then #[0,0,0,0] else #[1,0,0,0]; let s2 := sort (addv o d); let e := ph d
    for i in [0:4] do let w := Float.ofInt d[i]!; W := W.modify (t*m + s2*4+i) (fun z => (z.1 + w*e.1, z.2 + w*e.2)); W := W.modify (t*m + s*4+i) (fun z => (z.1 - w, z.2))
  for i in [0:N] do for j in [0:i+1] do
    let mut s := M[i*N+j]!
    for a in [0:m] do let x := W[i*m+a]!; let y := W[j*m+a]!; if (x.1 != 0 || x.2 != 0) && (y.1 != 0 || y.2 != 0) then let r := cm x (y.1, -y.2); s := (s.1 + r.1, s.2 + r.2)
    M := M.set! (i*N+j) s
  let mut c := 0
  for p in [0:N] do
    let d := M[p*N+p]!.1; if d < 0 then c := c + 1
    for i in [p+1:N] do
      let x := M[i*N+p]!; if x.1 != 0 || x.2 != 0 then
        let f : C := (x.1/d, x.2/d)
        for j in [p+1:i+1] do let y := M[j*N+p]!; if y.1 != 0 || y.2 != 0 then let r := cm f (y.1, -y.2); M := M.modify (i*N+j) fun z => (z.1 - r.1, z.2 - r.2)
  return c
def total (q : Quick) (sort : V → Nat) (k : Float → Array Float) (steps : Nat) : Nat := Id.run do
  let st := 0.0013; let first := neg q sort (k st); let mut c := first; let mut s := 0
  for i in [1:steps+1] do let d := if i == steps then first else neg q sort (k (st + 6.283185307179586 * i.toFloat / steps.toFloat)); s := s + (if d > c then d - c else c - d); c := d
  return s
def lags (q : Quick) (sort : V → Nat) (k : Float → Array Float) (K lo hi : Float) : List Float := Id.run do
  let cnt := fun (u : Float) => neg q sort (k u); let mut out := []; let lo := 1 - lo*K*K; let hi := 1 + hi*K*K; let mut p := lo; let mut c0 := cnt lo
  for i in [1:31] do
    let e := lo + (hi-lo)*i.toFloat/30; let d := cnt e
    for _ in [0:3] do if d != c0 then
      let mut x := p; let mut y := e
      for _ in [0:28] do let m := (x+y)/2; if cnt m == c0 then x := m else y := m
      let c1 := cnt y; for _ in [0:(if c1 > c0 then c1 - c0 else c0 - c1)] do out := out ++ [(1 - (x+y)/2)/(K*K)]
      p := y; c0 := c1
    p := e; c0 := d
  return out
def gs (a b c T : Float) : Array F := #[1,a,b,0, a,1,c,0, b,c,1,0, 0,0,0,-T]
def upright (a b c T : Float) (v : Array Float) (K : Float) : Float → Array Float :=
  let q := #[v[0]! + a*v[1]! + b*v[2]!, a*v[0]! + v[1]! + c*v[2]!, b*v[0]! + c*v[1]! + v[2]!]; let l := Float.sqrt (v[0]!*q[0]! + v[1]!*q[1]! + v[2]!*q[2]!)
  fun u => #[K*q[0]!/l, K*q[1]!/l, K*q[2]!/l, u*K*Float.sqrt T]
def par3 : V → Nat := fun v => (odd3 v % 2).toNat
def survey (nm : String) (n : Net) (sort : V → Nat) (places : Nat) (g : Array F) (tries steps : Nat) : IO Unit := do
  let q := quick n sort places g; let mut r := mkStdGen 3; let mut hist : List (Nat × Nat) := []
  for _ in [0:tries] do
    let mut k : Array Float := #[]
    for _ in [0:3] do let (x, r') := randNat r 0 1000000; r := r'; k := k.push (x.toFloat / 1000000 * 6.283185307179586 - 3.141592653589793)
    let c := total q sort (fun th => k.push th) steps; hist := if hist.any (·.1 == c) then hist.map fun (a, m) => if a == c then (a, m+1) else (a, m) else (c, 1) :: hist
  IO.println s!"{nm}: (waves that run, how often) {hist.toArray.qsort (fun a b => a.1 > b.1)}"
def main (args : List String) : IO Unit := do
  let ev := timesTick five evenFirst; let od := timesTick five oddFirst
  match args[0]! with
  | "count" => for T in [0.2, 0.3, 0.3332] do survey s!"five cells, even first, tick² -{T}" ev par3 2 (gs 0 0 0 T) 25 120
  | "count2" => for T in [0.2, 0.3332] do survey s!"five cells, odd first, tick² -{T}" od par3 2 (gs 0 0 0 T) 25 120
  | "lag" => for (nm, n) in [("even first", ev), ("odd first", od)] do
               let q := quick n par3 2 (gs 0 0 0 0.25)
               for v in ([#[1,0,0], #[0,0,1], #[1,1,0], #[1,1,1], #[-1,-1,-1], #[1,2,3]] : List (Array Float)) do IO.println s!"{nm}, right angles, tick² -1/4, way {v}: {lags q par3 (upright 0 0 0 0.25 v 0.2) 0.2 0.25 0.15}"
  | "order" => for (a, b, c) in ([(0.05,0,0), (0.05,-0.05,0), (0.05,0.02,0.07)] : List (Float × Float × Float)) do
           for (nm, n) in [("even first", ev), ("odd first", od), ("evens turned", timesTick five evenFirstTurned)] do
             let q := quick n par3 2 (gs a b c 0.25); let mut o := s!"leans {a}, {b}, {c}, {nm}:"
             for v in ([#[1,0,0], #[1,1,0], #[1,2,3]] : List (Array Float)) do o := o ++ s!"  {lags q par3 (upright a b c 0.25 v 0.2) 0.2 0.25 0.15}"
             IO.println o
  | "lean" =>
    for (a, b, c) in ([(0.01,0,0), (0.02,0,0), (0.05,0,0), (0.1,0,0), (0.2,0,0), (0.2,-0.2,0)] : List (Float × Float × Float)) do
      let q := quick ev par3 2 (gs a b c 0.25); let mut o := s!"leans {a}, {b}, {c}, tick² -1/4:"
      for v in ([#[1,0,0], #[1,1,0], #[1,-1,0], #[1,1,1], #[1,2,3]] : List (Array Float)) do o := o ++ s!"  {lags q par3 (upright a b c 0.25 v 0.2) 0.2 0.25 0.15}"
      IO.println o
  | "leancount" => for (s, T) in [(0.05, 0.25), (0.2, 0.25), (-0.33333333, 0.2)] do survey s!"five cells, leans {s} three times, tick² -{T}" ev par3 2 (gs s s s T) 20 120
  | "ticklean" =>   -- the tick leans too: is there a trace of the order then?
    for (nm, n) in [("even first", ev), ("odd first", od), ("evens turned", timesTick five evenFirstTurned)] do
      let g : Array F := #[1,0.03,0,0.02, 0.03,1,-0.05,0.01, 0,-0.05,1,-0.03, 0.02,0.01,-0.03,-0.25]; let q := quick n par3 2 g
      let k := fun (u : Float) => #[0.1, 0.05, -0.12, 0.08*u]; IO.println s!"tick and links lean, {nm}: paces {(lags q par3 k 0.2 12 12).map fun x => 1 - x*0.04}"
  | "small" =>   -- small leans of the links, by chance: is the change of the lag as small as the lean? the plain net beside the five cells
    let mut r := mkStdGen 12; let s := 0.001; let q0 := quick ev par3 2 (gs 0 0 0 0.25); let mut m5 := 0.0; let mut m1 := 0.0
    for t in [0:12] do
      let mut l : Array Float := #[]
      for _ in [0:3] do let (x, r') := randNat r 0 1000000; r := r'; l := l.push (s*(x.toFloat/500000 - 1))
      if t % 2 == 0 then l := l.set! 2 (-l[0]! - l[1]!)
      let g := gs l[0]! l[1]! l[2]! 0.25; let q5 := quick ev par3 2 g; let q1 := quick plain (fun _ => 0) 1 g
      for v in ([#[1,2,3], #[1,1,0]] : List (Array Float)) do
        let k := upright l[0]! l[1]! l[2]! 0.25 v 0.2; let a := lags q0 par3 (upright 0 0 0 0.25 v 0.2) 0.2 0.25 0.15
        for (x, y) in List.zip (lags q5 par3 k 0.2 0.25 0.15) a do m5 := max m5 (x-y).abs
        for (x, y) in List.zip (lags q1 (fun _ => 0) k 0.2 0.25 0.15) a do m1 := max m1 (x-y).abs
    IO.println s!"12 small leans up to {s}, half of them adding up to nothing: greatest change of a lag, five cells {m5}, plain net {m1}"
  | _ => for s in [0.02, 0.0002] do
           let q := quick ev par3 2 (gs s (-s) 0 0.25); IO.println s!"even first, leans ({s}, -{s}, 0): way 1,2,3 {lags q par3 (upright s (-s) 0 0.25 #[1,2,3] 0.2) 0.2 0.25 0.15}; way 1,1,0 {lags q par3 (upright s (-s) 0 0.25 #[1,1,0] 0.2) 0.2 0.25 0.15}"
