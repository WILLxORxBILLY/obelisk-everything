import Std.Data.HashMap
/- The net of run 73 (steps.lean, lines 6 to 160), and what it costs to shift a told length after J cuts. Use: cost.bin gaps SEED HOW-MANY, or cost.bin price J SEED HOW-MANY [W] -/
abbrev P := Array Int
def sub (a b : P) : P := #[a[0]! - b[0]!, a[1]! - b[1]!, a[2]! - b[2]!]
def det (a b c : P) : Int := a[0]!*(b[1]!*c[2]! - b[2]!*c[1]!) - a[1]!*(b[0]!*c[2]! - b[2]!*c[0]!) + a[2]!*(b[0]!*c[1]! - b[1]!*c[0]!)
def len2 (a b : P) : Int := let d := sub a b; d[0]!*d[0]! + d[1]!*d[1]! + d[2]!*d[2]!
def shape (a b c d : P) : Float := let v := (det (sub b a) (sub c a) (sub d a)).natAbs; let l := [len2 a b, len2 a c, len2 a d, len2 b c, len2 b d, len2 c d].foldl max 0
  Float.sqrt 2 * v.toFloat / (Float.ofInt l * Float.sqrt (Float.ofInt l))
def cross2 (a b c : P) : Int := let u := sub b a; let v := sub c a; let x := u[1]!*v[2]! - u[2]!*v[1]!; let y := u[2]!*v[0]! - u[0]!*v[2]!; let z := u[0]!*v[1]! - u[1]!*v[0]!; x*x + y*y + z*z
/-- how good is a half face: 1 for the even-sided -/
def tri (a b c : P) : Float := let l := [len2 a b, len2 a c, len2 b c].foldl max 0; Float.sqrt (Float.ofInt (cross2 a b c)) / (Float.ofInt l) * 1.1547005
def even (unit : Int) (a : P) : Bool := (a[0]! / unit + a[1]! / unit + a[2]! / unit) % 2 == 0
/-- the best way to cut a face with corners q (in order round it) into triangles: greatest worst triangle; if two are as good, the one with more links between even places -/
def best (unit : Int) (q : Array P) : List (P × P × P) := Id.run do
  let n := q.size; let mut W : Array (Float × Nat) := Array.mkArray (n*n) (9.0, 0); let mut C : Array Nat := Array.mkArray (n*n) 0
  for s in [2:n] do for i in [0:n-s] do
    let j := i + s; let mut b := (-1.0, 0); let mut c := i+1
    for k in [i+1:j] do
      let t := tri q[i]! q[k]! q[j]!; let l := W[i*n+k]!; let r := W[k*n+j]!
      let ev := (if k - i > 1 && even unit q[i]! && even unit q[k]! then 1 else 0) + (if j - k > 1 && even unit q[k]! && even unit q[j]! then 1 else 0)
      let w := (min t (min l.1 r.1), l.2 + r.2 + ev)
      if w.1 > b.1 + 1e-9 || ((w.1 - b.1).abs ≤ 1e-9 && w.2 > b.2) then b := w; c := k
    W := W.set! (i*n+j) b; C := C.set! (i*n+j) c
  let mut out := []; let mut st := [(0, n-1)]
  while !st.isEmpty do
    match st with
    | (i, j) :: r => st := r; if j - i ≥ 2 then let k := C[i*n+j]!; out := (q[i]!, q[k]!, q[j]!) :: out; st := (i, k) :: (k, j) :: st
    | [] => pure ()
  return out
def ax (i : Nat) (x : Int) : P := (#[0,0,0] : P).set! i x
def add (a b : P) : P := #[a[0]! + b[0]!, a[1]! + b[1]!, a[2]! + b[2]!]
/-- skin of a cube at o with side 6 u (u = the unit of its level): cut a b says if the link from a to b has a pair -/
def skin (o : P) (u : Int) (cut : P → P → Bool) : List (P × P × P) := Id.run do
  let mut out := []
  for i in [0:3] do for s in [0, 1] do
    let j := (i+1) % 3; let k := (i+2) % 3; let o := add o (ax i (6*u*s)); let a := o; let b := add a (ax j (6*u)); let c := add b (ax k (6*u)); let d := add a (ax k (6*u))
    let c1 := cut a b; let c2 := cut b c; let c3 := cut d c; let c4 := cut a d
    if c1 && c2 && c3 && c4 then
      for x in [0:3] do for y in [0:3] do
        let a := add o (add (ax j (2*u*x)) (ax k (2*u*y))); let b := add a (ax j (2*u)); let c := add b (ax k (2*u)); let d := add a (ax k (2*u))
        out := (if even (2*u) a then [(a,b,c),(a,c,d)] else [(a,b,d),(b,c,d)]) ++ out
    else if !(c1 || c2 || c3 || c4) then out := (if even (6*u) a then [(a,b,c),(a,c,d)] else [(a,b,d),(b,c,d)]) ++ out
    else
      let mut q : Array P := #[a]
      if c1 then q := (q.push (add a (ax j (2*u)))).push (add a (ax j (4*u)))
      q := q.push b; if c2 then q := (q.push (add b (ax k (2*u)))).push (add b (ax k (4*u)))
      q := q.push c; if c3 then q := (q.push (add d (ax j (4*u)))).push (add d (ax j (2*u)))
      q := q.push d; if c4 then q := (q.push (add a (ax k (4*u)))).push (add a (ax k (2*u)))
      out := best (2*u) q ++ out
  return out
def fiveCells (o : P) (u : Int) : List (P × P × P × P) := Id.run do
  let c := (List.range 8).map fun b => add o #[6*u*Int.ofNat (b%2), 6*u*Int.ofNat (b/2%2), 6*u*Int.ofNat (b/4)]
  let ev := c.filter (even (6*u)); let od := c.filter fun v => !even (6*u) v
  let q := fun (l : List P) => (l[0]!, l[1]!, l[2]!, l[3]!)
  return q ev :: od.map fun w => q (w :: ev.filter fun v => len2 v w == 36*u*u)
abbrev V := Array Int
abbrev F := Float
@[inline] def ad (a b : F) : F := a + b
@[inline] def su (a b : F) : F := a - b
@[inline] def mu (a b : F) : F := a * b
def inv (a : F) : F := 1 / a
def dv (a b : F) : F := a / b
def pairs5 : Array (Nat × Nat) := ((List.range 5).flatMap fun i => (List.range 5).filterMap fun j => if i < j then some (i, j) else none).toArray
def subV (u v : V) : V := Array.zipWith u v (· - ·)
def addV (u v : V) : V := Array.zipWith u v (· + ·)
def sq (g : Array F) (d : V) : F := (List.range 4).foldl (fun s i => s + g[i]! * Float.ofInt (d[i]! * d[i]!)) 0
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
  let s := fun (i j : Nat) => sq T (subV v[j]! v[i]!)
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
abbrev C := Float × Float
@[inline] def cm (a b : C) : C := (a.1*b.1 - a.2*b.2, a.1*b.2 + a.2*b.1)
@[inline] def cc (a : C) : C := (a.1, -a.2)
@[inline] def ca (a b : C) : C := (a.1+b.1, a.2+b.2)
@[inline] def cs (a b : C) : C := (a.1-b.1, a.2-b.2)
def cd (a b : C) : C := let n := b.1*b.1 + b.2*b.2; let r := cm a (cc b); (r.1/n, r.2/n)
def ex (a : Float) : C := (Float.cos a, Float.sin a)
def det3 (a b c : P) : Int := det a b c
/-- which set a place is in: 0 even, 1 odd; the places in the middle of seam cubes go with the odd ones -/
def par (p : P) : Int := if p[0]! % 6 == 0 && p[1]! % 6 == 0 && p[2]! % 6 == 0 then (p[0]!/6 + p[1]!/6 + p[2]!/6) % 2 else 1
def before (u v : P) : Bool := let a := par u; let b := par v; if a != b then a < b else let l := fun (p : P) => p[0]! + 2*p[1]! + 4*p[2]!; l u < l v
def first (u v : V) : Bool := let d := subV v u; match d.toList.reverse.find? (· != 0) with | some x => x > 0 | none => true
def at_ (p : P) (n : Int) : V := #[p[0]!, p[1]!, p[2]!, n]
def blocks (c : P × P × P × P) : List (Array V) :=
  let (a, b, x, y) := c; let l := [a, b, x, y].foldl (fun (l : List P) x => (l.filter fun y => before y x) ++ [x] ++ (l.filter fun y => !before y x)) []
  (List.range 4).map fun j => ((l.take (j+1)).map (at_ · 0) ++ (l.drop j).map (at_ · 1)).toArray
def P.up (p : P) (i : Nat) (s : Int) : P := add p (ax i s)
abbrev Store := Std.HashMap (Array Int) (Array F)
def shapeKey (flag : Int) (c : Array V) : Array Int := c.foldl (fun a v => a ++ subV v c[0]!) #[flag]
def Store.look (s : Store) (flag : Int) (c : Array V) (mk : Unit → Array F) : Array F := match s.get? (shapeKey flag c) with | some K => K | none => mk ()
/-- plain cubes with links a, everywhere the same: the waves that cost nothing at steps k, th -/
def plainWaves (st : Store) (g : Array F) (a : Int) (k : Array Float) (th : Float) : Array (Array Int) × List (Array C) := Id.run do
  let ph := fun (u : V) => ex (k[0]! * Float.ofInt u[0]! + k[1]! * Float.ofInt u[1]! + k[2]! * Float.ofInt u[2]! + th * Float.ofInt u[3]!)
  let kk := fun (u v : V) => let (u, v) := if first u v then (u, v) else (v, u); ((#[(u[0]!/a + u[1]!/a + u[2]!/a) % 2] : Array Int) ++ subV v u, ph u)
  let mut L : Array (Array Int) := #[]; let cells := ([#[0,0,0], #[a,0,0]] : List P).flatMap fun o => (fiveCells o (a/6)).flatMap blocks
  for c in cells do for (i, j) in pairs5 do let (x, _) := kk c[i]! c[j]!; if !L.contains x then L := L.push x
  let N := L.size; let ix := fun x => (L.findIdx? (· == x)).getD 0; let mut M : Array C := Array.mkArray (N*N) (0,0)
  for c in cells do
    let d := (List.range 3).map fun i => subV c[i+1]! c[0]!
    let K := st.look 0 c fun _ => cell g c (sizeOf4 c); let id := pairs5.map fun (i, j) => let (x, p) := kk c[i]! c[j]!; (ix x, p)
    for s in [0:10] do for t in [0:10] do let (i, p) := id[s]!; let (j, q) := id[t]!; let x := K[s*10+t]!; let z := cm (cc p) q; M := M.modify (i*N+j) fun m => (m.1 + x*z.1, m.2 + x*z.2)
    if d.length > 9 then return (L, [])
  -- wishes
  let e := ex th; let big := 2e-4 / ((e.1-1)*(e.1-1) + e.2*e.2)
  for q in ([#[0,0,0], #[a,0,0]] : List P) do
    let mut ws : List (List (Nat × C)) := [[(ix (kk (at_ q 0) (at_ q 1)).1, (1,0))]]
    for r in [P.up q 0 (-a), P.up q 1 (-a), P.up q 2 a] do
      let (x1, p1, x2, p2) := if before q r then (let s := kk (at_ q 0) (at_ r 1); let t := kk (at_ q 0) (at_ r 0); (s.1, s.2, t.1, cm e t.2)) else (let s := kk (at_ r 0) (at_ q 1); let t := kk (at_ r 0) (at_ q 0); (s.1, s.2, t.1, t.2))
      ws := [(ix x1, p1), (ix x2, cm (-1,0) p2)] :: ws
    for w in ws do for (i, p) in w do for (j, q) in w do let z := cm (cc p) q; M := M.modify (i*N+j) fun m => (m.1 + big*z.1, m.2 + big*z.2)
  -- what M sends to nothing, by elimination with the greatest entry each time
  let mut piv : Array (Nat × Nat) := #[]; let mut used : Array Bool := Array.mkArray N false; let mut usedC : Array Bool := Array.mkArray N false
  for _ in [0:N-2] do
    let mut b := (0, 0); let mut m := 0.0
    for i in [0:N] do if !used[i]! then for j in [0:N] do if !usedC[j]! then let z := M[i*N+j]!; let x := z.1*z.1 + z.2*z.2; if x > m then m := x; b := (i, j)
    let (r, c) := b; used := used.set! r true; usedC := usedC.set! c true; piv := piv.push b
    for i in [0:N] do if i != r then
      let f := cd M[i*N+c]! M[r*N+c]!; if f.1 != 0 || f.2 != 0 then for j in [0:N] do M := M.set! (i*N+j) (cs M[i*N+j]! (cm f M[r*N+j]!))
  let fr := (List.range N).filter fun j => !usedC[j]!
  let rest := (List.range N).foldl (fun s i => if used[i]! then s else fr.foldl (fun s j => let z := M[i*N+j]!; max s (z.1*z.1 + z.2*z.2).sqrt) s) 0.0
  let vs := fr.map fun f => Id.run do
    let mut v : Array C := Array.mkArray N (0,0); v := v.set! f (1,0)
    for (r, c) in piv do v := v.set! c (cm (-1,0) (cd M[r*N+f]! M[r*N+c]!))
    return v
  return (L.push #[Int.ofNat (rest * 1e9).toUInt64.toNat], vs)
where sizeOf4 (c : Array V) : Float :=
  -- the size of a block: take away the first place; the tick is upright
  let m := (List.range 4).map fun i => subV c[i+1]! c[0]!
  let d := fun (x y z : V) => det #[x[0]!,x[1]!,x[2]!] #[y[0]!,y[1]!,y[2]!] #[z[0]!,z[1]!,z[2]!]
  let v := m.toArray; (v[0]![3]! * d v[1]! v[2]! v[3]! - v[1]![3]! * d v[0]! v[2]! v[3]! + v[2]![3]! * d v[0]! v[1]! v[3]! - v[3]![3]! * d v[0]! v[1]! v[2]!).natAbs.toFloat
/-- the net repeats after (18 a, 18 b, 18 c), a + b + c even. Time counts half ticks -/
def home (v : V) : V × V := let a := v[0]! / 18; let b := v[1]! / 18; let c := v[2]! / 18; let a := if (a+b+c) % 2 == 0 then a else a - 1; (#[v[0]! - 18*a, v[1]! - 18*b, v[2]! - 18*c, v[3]!], #[18*a, 18*b, 18*c])
def dotk (k : Array Float) (v : V) : Float := k[0]! * Float.ofInt v[0]! + k[1]! * Float.ofInt v[1]! + k[2]! * Float.ofInt v[2]!
def key (k : Array Float) (u v : V) : V × C := let (u, v) := if first u v then (u, v) else (v, u); let (h, s) := home u; (h ++ subV v u, ex (dotk k s))
/-- the angle of a cell of space at its link (i, j), from its six squared lengths (order 01 02 03 12 13 23) -/
def sIx (i j : Nat) : Nat := let (i, j) := if i < j then (i, j) else (j, i); if i == 0 then j - 1 else if i == 1 then j + 1 else 5
def angle (s : Array Float) (i j : Nat) : Float :=
  let r := (List.range 4).filter fun x => x != i && x != j; let a := r[0]!; let b := r[1]!
  let q := fun (x y : Nat) => s[sIx x y]!
  -- products of the links from i: to j (e), to a (u), to b (v); then the parts of u and v across e
  let e2 := q i j; let eu := (q i j + q i a - q j a)/2; let ev := (q i j + q i b - q j b)/2; let uv := (q i a + q i b - q a b)/2
  let uu := q i a - eu*eu/e2; let vv := q i b - ev*ev/e2; let uvx := uv - eu*ev/e2
  Float.acos (uvx / Float.sqrt (uu*vv))
/-- how the angle at link e goes with the squared length f -/
def dAngle (s : Array Float) (e f : Nat) : Float :=
  let p := #[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]; let (i, j) := p[e]!; let h := 1e-3
  let at_ := fun (d : Float) => angle (s.modify f (· + d)) i j
  (8*(at_ h - at_ (-h)) - (at_ (2*h) - at_ (-2*h))) / (12*h)
/- How far does a told length reach at a cut? The net of lengths at one moment, side 6, cut once in three. One coarse length is told anew, all others stay as told. The new lengths are the ones with the least charge. The charge is made of readings only: the sum over all pairs of gaps, gap x gap / (Laplace of the net)^((3 - n)/2). n = 3: the squared gaps, place by place. n = 1: as the energy. n = 0: as the acts. 2: between.
   Printed: how great the gaps are that this makes in the small cells beside the old place D links away along an axis (D even).
   Use: reach.bin NX NY PART PARTS : coarse places along the axis (half of them even), and across -/
def main (args : List String) : IO Unit := do
  let NX := args[0]!.toNat!; let NY := args[1]!.toNat!; let part := args[2]!.toNat!; let parts := args[3]!.toNat!; let pi := 3.141592653589793; let a : Int := 6
  let kk := fun (u v : V) => let (u, v) := if first u v then (u, v) else (v, u); ((#[(u[0]!/a + u[1]!/a + u[2]!/a) % 2] : Array Int) ++ (subV v u).extract 0 3, u)
  let pairs4 : Array (Nat × Nat) := #[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
  let tets : Array (Array V) := (([#[0,0,0], #[a,0,0]] : List P).flatMap fun o => fiveCells o 1).toArray.map fun (p, q, r, s) => #[at_ p 0, at_ q 0, at_ r 0, at_ s 0]
  let mut L : Array (Array Int) := #[]; for t in tets do for (i, j) in pairs4 do let (x, _) := kk t[i]! t[j]!; if !L.contains x then L := L.push x
  let ix := fun (x : Array Int) => (L.findIdx? (· == x)).getD 99
  let mut G3 : Array (Nat × Nat × V × Float) := #[]
  for t in tets do
    let id := pairs4.map fun (i, j) => kk t[i]! t[j]!; let s2 := pairs4.map fun (i, j) => Float.ofInt (len2 t[i]! t[j]!)
    for e in [0:6] do let (x, u) := id[e]!; for f in [0:6] do let (y, v) := id[f]!; G3 := G3.push (ix x, ix y, subV v u, - dAngle s2 e f)
  let dot := fun (k : Array Float) (v : V) => k[0]! * Float.ofInt v[0]! + k[1]! * Float.ofInt v[1]! + k[2]! * Float.ofInt v[2]!
  -- the gaps as a 12 x 12 table, and the moves of the two places made upright, 6 columns
  let gaps := fun (k : Array Float) => Id.run do
    let mut r : Array C := Array.mkArray 144 (0,0); for (e, f, d, x) in G3 do let z := ex (dot k d); r := r.modify (e*12+f) fun t => (t.1 + x*z.1, t.2 + x*z.2)
    return r
  let moves := fun (k : Array Float) => Id.run do
    let mut B : Array (Array C) := #[]
    for o in [0:2] do for i in [0:3] do
      let mut v : Array C := L.map fun y => let d : V := #[y[1]!, y[2]!, y[3]!, 0]; let odd := fun (n : Int) => n % 2 != 0; let here := (y[0]! != 0) == (o == 1); let there := (odd (y[0]! + (d[0]!+d[1]!+d[2]!)/6)) == (o == 1)
        let x : Float := Float.ofInt (d[i]! : Int); let e := ex (dot k d); ca (if there then (x*e.1, x*e.2) else (0,0)) (if here then (-x, 0) else (0,0))
      for _ in [0:2] do for w in B do let z := (Array.range 12).foldl (fun s j => ca s (cm (cc w[j]!) v[j]!)) ((0,0) : C); v := (Array.range 12).map fun j => cs v[j]! (cm z w[j]!)
      let n := Float.sqrt (v.foldl (fun s z => s + z.1*z.1 + z.2*z.2) 0); B := B.push (v.map fun z => (z.1/n, z.2/n))
    return B
  let mul := fun (x y : Array C) => Id.run do
    let mut r : Array C := Array.mkArray 144 (0,0)
    for i in [0:12] do for k in [0:12] do
      let a := x[i*12+k]!
      if a.1 != 0 || a.2 != 0 then
        for j in [0:12] do r := r.modify (i*12+j) fun t => ca t (cm a y[k*12+j]!)
    return r
  let star := fun (x : Array C) => (Array.range 144).map fun n => cc x[(n%12)*12 + n/12]!
  let plus := fun (x y : Array C) => (Array.range 144).map fun n => ca x[n]! y[n]!
  let both := fun (B : Array (Array C)) => (Array.range 144).map fun n => B.foldl (fun s w => ca s (cm w[n/12]! (cc w[n%12]!))) ((0,0) : C)   -- the table that keeps the moves only
  let inv := fun (x : Array C) => Id.run do   -- by elimination with the greatest entry of each column
    let mut a := x; let mut b : Array C := (Array.range 144).map fun n => if n/12 == n%12 then (1,0) else (0,0)
    for c in [0:12] do
      let mut p := c; let mut m := 0.0; for r in [c:12] do { let z := a[r*12+c]!; let y := z.1*z.1 + z.2*z.2; if y > m then m := y; p := r }
      if p != c then for j in [0:12] do { let t := a[c*12+j]!; a := a.set! (c*12+j) a[p*12+j]!; a := a.set! (p*12+j) t; let t := b[c*12+j]!; b := b.set! (c*12+j) b[p*12+j]!; b := b.set! (p*12+j) t }
      let d := a[c*12+c]!; for j in [0:12] do { a := a.modify (c*12+j) (cd · d); b := b.modify (c*12+j) (cd · d) }
      for r in [0:12] do if r != c then { let f := a[r*12+c]!; if f.1 != 0 || f.2 != 0 then for j in [0:12] do { a := a.set! (r*12+j) (cs a[r*12+j]! (cm f a[c*12+j]!)); b := b.set! (r*12+j) (cs b[r*12+j]! (cm f b[c*12+j]!)) } }
    return b
  let far := NX/2; let mut out : Array C := Array.mkArray (4*far*12) (0,0); let told := ix #[0,6,0,0]
  for qx in [0:NX] do for qy in [0:NY] do for qz in [0:NY] do if (qx*NY*NY + qy*NY + qz) % parts == part then
    -- even places only: the places (x, y, z) with x + y + z even; waves by halves, so that 0 is not met
    let q : Array Float := #[2*pi*(qx.toFloat+0.5)/NX.toFloat/6, 2*pi*(qy.toFloat+0.5)/NY.toFloat/6, 2*pi*(qz.toFloat+0.5)/NY.toFloat/6]
    let Vc := both (moves q); let P := (Array.range 144).map fun n => cs (if n/12 == n%12 then (1,0) else (0,0)) Vc[n]!
    let mut S : Array (Array C) := Array.mkArray 4 Vc; let mut keep : Array (Array (Array C)) := #[]; let mut kx : Array Float := #[]
    for l0 in [0:3] do for l1 in [0:3] do for l2 in [0:3] do
      let k : Array Float := #[(q[0]! + 2*pi/6*l0.toFloat)/3, (q[1]! + 2*pi/6*l1.toFloat)/3, (q[2]! + 2*pi/6*l2.toFloat)/3]
      let G := gaps k; let W := mul (star G) G; let Vm := both (moves k); let c := k.map fun x => Float.cos (6*x); let f : Float := 1.0 - (c[0]!*c[1]! + c[1]!*c[2]! + c[2]!*c[0]!)/3.0
      -- told = three fine lengths in a row
      let A : Array C := Id.run do
        let mut r : Array C := Array.mkArray 144 (0,0)
        for i in [0:12] do let y := L[i]!; for m in [0:3] do
          let u : V := #[y[1]!*Int.ofNat m, y[2]!*Int.ofNat m, y[3]!*Int.ofNat m, 0]; let p0 := (y[0]! + (u[0]!+u[1]!+u[2]!)/6) % 2; let j := ix #[p0, y[1]!, y[2]!, y[3]!]
          -- if the canonical start has the other parity, the same link is listed from its first end
          r := r.modify (i*12+j) fun t => ca t (ex (dot k u))
        return r
      let W1 := inv (plus W Vm); let As := star A; let GWA := mul (mul G W1) As; let AWA := mul (mul A W1) As
      let mut ks : Array (Array C) := #[]
      for n in [0:4] do
        let g := Float.pow f ((3.0 - n.toFloat)/2.0)   -- the charge is W / g, so its inverse is W1 g on what can be read
        S := S.modify n fun s => plus s ((mul (mul P AWA) P).map fun z => (z.1*g, z.2*g)); ks := ks.push (GWA.map fun z => (z.1*g, z.2*g))
      keep := keep.push ks; kx := kx.push k[0]!
    for n in [0:4] do
      let Si := inv S[n]!; let lam := (Array.range 12).map fun i => (Array.range 12).foldl (fun s j => ca s (cm Si[i*12+j]! P[j*12+told]!)) ((0,0) : C)
      let mut g : Array C := Array.mkArray 12 (0,0)
      for (ks, x) in keep.zip kx do   -- a link that starts at an odd place is taken one small link further on
        g := (Array.range 12).map fun i => let z := (Array.range 12).foldl (fun s j => ca s (cm ks[n]![i*12+j]! lam[j]!)) ((0,0) : C); ca g[i]! (if L[i]![0]! == 1 then cm (ex (6*x)) z else z)
      for D in [0:far] do let z := ex (q[0]! * 6 * (2*D).toFloat); for i in [0:12] do out := out.modify ((n*far+D)*12+i) fun t => ca t (cm z g[i]!)
  IO.println s!"links {L.size} told {told}"
  for n in [0:4] do for D in [0:far] do for i in [0:12] do let z := out[(n*far+D)*12+i]!; IO.println s!"r {n} {2*D} {i} {(z.1*1e9)} {(z.2*1e9)}"
