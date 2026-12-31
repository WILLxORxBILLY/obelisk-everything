import Std.Data.HashMap
/- What does the news do at a seam? Below: coarse cubes, links of 18. Then one layer of seam cubes (THIRDS.md): the links of their upper faces have taken in pairs. Above: fine cubes, links of 6. The tick is the same all over. A wave of the lengths comes from below. The store is area × gap to second order, cell by cell, as in news.lean of run 68. How much goes back, how much goes on?
   Far below and far above the wave obeys the rule of WAVES.md exactly, so there it is known. Between, all lengths are solved for. The moves of the places are fixed by asking at each place: the tick keeps its length, and for three links the slanted length keeps step with the straight one. -/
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
/-- the net repeats after two coarse cubes: move a place back by (18 a, 18 b), a + b even -/
def home (v : V) : V × Int × Int := let a := v[0]! / 18; let b := v[1]! / 18; let a := if (a+b) % 2 == 0 then a else a - 1; (#[v[0]! - 18*a, v[1]! - 18*b, v[2]!], 18*a, 18*b)
structure W where (kx : Float) (ky : Float) (th : Float)
/-- a link: its key, and the phase of the copy that is meant -/
def key (w : W) (u v : V) : Array Int × C := let (u, v) := if first u v then (u, v) else (v, u); let (h, sx, sy) := home u; (h ++ subV v u, ex (w.kx * Float.ofInt sx + w.ky * Float.ofInt sy + w.th * Float.ofInt u[3]!))
abbrev Map := Std.HashMap (Array Int) Nat
/-- the wishes that fix the moves at place q: each a list of (link, number) -/
def wish (w : W) (q r : P) : List (Array Int × C) :=
  let e := ex w.th; if before q r then (let (k1, p1) := key w (at_ q 0) (at_ r 1); let (k2, p2) := key w (at_ q 0) (at_ r 0); [(k1, p1), (k2, cm (-1, 0) (cm e p2))])
  else (let (k1, p1) := key w (at_ r 0) (at_ q 1); let (k2, p2) := key w (at_ r 0) (at_ q 0); [(k1, p1), (k2, cm (-1, 0) p2)])
def P.up (p : P) (i : Nat) (s : Int) : P := add p (ax i s)
/-- plain cubes with links a, everywhere the same: the waves that cost nothing at steps k, th -/
def plainWaves (g : Array F) (a : Int) (k : Array Float) (th : Float) : Array (Array Int) × List (Array C) := Id.run do
  let ph := fun (u : V) => ex (k[0]! * Float.ofInt u[0]! + k[1]! * Float.ofInt u[1]! + k[2]! * Float.ofInt u[2]! + th * Float.ofInt u[3]!)
  let kk := fun (u v : V) => let (u, v) := if first u v then (u, v) else (v, u); ((#[(u[0]!/a + u[1]!/a + u[2]!/a) % 2] : Array Int) ++ subV v u, ph u)
  let mut L : Array (Array Int) := #[]; let cells := ([#[0,0,0], #[a,0,0]] : List P).flatMap fun o => (fiveCells o (a/6)).flatMap blocks
  for c in cells do for (i, j) in pairs5 do let (x, _) := kk c[i]! c[j]!; if !L.contains x then L := L.push x
  let N := L.size; let ix := fun x => (L.findIdx? (· == x)).getD 0; let mut M : Array C := Array.mkArray (N*N) (0,0)
  for c in cells do
    let d := (List.range 3).map fun i => subV c[i+1]! c[0]!
    let vol := sizeOf4 c; let K := cell g c vol; let id := pairs5.map fun (i, j) => let (x, p) := kk c[i]! c[j]!; (ix x, p)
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
def asin (x : Float) : Float := Float.asin x
/-- solve A x = b in a band, several right sides, with exchange of rows. Entry (i, j) at i*w + (j + bw - i), room for the exchange on the right -/
def solve (N bw : Nat) (A0 A1 : FloatArray) (B : Array (FloatArray × FloatArray)) : Array (FloatArray × FloatArray) := Id.run do
  let mut a := A0; let mut b := A1; let w := 3*bw + 1; let mut X := B
  for j in [0:N] do
    let top := min N (j + bw + 1); let far := min N (j + 2*bw + 1)
    let mut p := j; let mut m := 0.0
    for i in [j:top] do let q := i*w + (j + bw - i); let u := a.get! q; let v := b.get! q; let s := u*u + v*v; if s > m then m := s; p := i
    if p != j then
      let rj := j*w + bw - j; let rp := p*w + bw - p
      for k in [j:far] do
        let u := a.get! (rj + k); a := a.set! (rj + k) (a.get! (rp + k)); a := a.set! (rp + k) u
        let u := b.get! (rj + k); b := b.set! (rj + k) (b.get! (rp + k)); b := b.set! (rp + k) u
      X := X.map fun (x, y) => ((x.set! j (x.get! p)).set! p (x.get! j), (y.set! j (y.get! p)).set! p (y.get! j))
    let rj := j*w + bw - j; let d0 := a.get! (rj + j); let d1 := b.get! (rj + j); let n := d0*d0 + d1*d1
    for i in [j+1:top] do
      let ri := i*w + bw - i; let x := a.get! (ri + j); let y := b.get! (ri + j)
      if x != 0 || y != 0 then
        let fx := (x*d0 + y*d1)/n; let fy := (y*d0 - x*d1)/n
        for k in [j+1:far] do
          let u := a.get! (rj + k); let v := b.get! (rj + k)
          if u != 0 || v != 0 then
            a := a.set! (ri + k) (a.get! (ri + k) - (fx*u - fy*v)); b := b.set! (ri + k) (b.get! (ri + k) - (fx*v + fy*u))
        X := X.map fun (s, t) => let u := s.get! j; let v := t.get! j; (s.set! i (s.get! i - (fx*u - fy*v)), t.set! i (t.get! i - (fx*v + fy*u)))
  return X.map fun (x0, y0) => Id.run do
    let mut x := x0; let mut y := y0
    for jj in [0:N] do
      let j := N - 1 - jj; let rj := j*w + bw - j; let mut u := x.get! j; let mut v := y.get! j
      for k in [j+1:min N (j + 2*bw + 1)] do let p := a.get! (rj + k); let q := b.get! (rj + k); let r := x.get! k; let s := y.get! k; u := u - (p*r - q*s); v := v - (p*s + q*r)
      let d0 := a.get! (rj + j); let d1 := b.get! (rj + j); let n := d0*d0 + d1*d1
      x := x.set! j ((u*d0 + v*d1)/n); y := y.set! j ((v*d0 - u*d1)/n)
    return (x, y)
/-- small systems, with exchange of rows -/
def small (n : Nat) (M : Array C) (B : Array C) (m : Nat) : Array C := Id.run do
  let mut a := M; let mut b := B
  for c in [0:n] do
    let mut p := c; for r in [c:n] do let z := a[r*n+c]!; let y := a[p*n+c]!; if z.1*z.1+z.2*z.2 > y.1*y.1+y.2*y.2 then p := r
    for k in [0:n] do let t := a[c*n+k]!; a := a.set! (c*n+k) a[p*n+k]!; a := a.set! (p*n+k) t
    for k in [0:m] do let t := b[c*m+k]!; b := b.set! (c*m+k) b[p*m+k]!; b := b.set! (p*m+k) t
    let d := a[c*n+c]!
    for k in [0:n] do a := a.set! (c*n+k) (cd a[c*n+k]! d)
    for k in [0:m] do b := b.set! (c*m+k) (cd b[c*m+k]! d)
    for r in [0:n] do if r != c then
      let f := a[r*n+c]!
      for k in [0:n] do a := a.set! (r*n+k) (cs a[r*n+k]! (cm f a[c*n+k]!))
      for k in [0:m] do b := b.set! (r*m+k) (cs b[r*m+k]! (cm f b[c*m+k]!))
  return b
/-- J = coarse layers, Fi = fine layers kept in the middle. seam = false: coarse all through (test). th = the step for each tick, T = tick² beside a fine link². Result: (part back, part on) for the two shapes that go back least and most, and rests -/
def seam (J Fi : Nat) (withSeam : Bool) (T kx ky th : Float) : String := Id.run do
  let g : Array F := #[1, 1, 1, -36*T]; let w : W := ⟨kx, ky, th⟩
  -- the steps upward, from the rule
  let up := fun (a : Float) => let s := fun (x : Float) => (Float.sin (x/2))*(Float.sin (x/2)); let y := s th / (36*T/(a*a)) - s (kx*a) - s (ky*a); if y < 0 || y > 1 then (0.0/0.0) else 2 * asin (Float.sqrt y) / a
  let K := up 18; let a2 : Int := if withSeam then 6 else 18; let K2 := up (Float.ofInt a2)
  let (L1, inc) := plainWaves g 18 #[kx, ky, K] th; let (_, ref) := plainWaves g 18 #[kx, ky, -K] th; let (L2, tra) := plainWaves g a2 #[kx, ky, K2] th
  let rest := L1.back![0]!; let rest2 := L2.back![0]!
  -- the cells
  let lo : Int := -18 * Int.ofNat J; let hi : Int := if withSeam then 18 + 6 * Int.ofNat Fi else 18 * Int.ofNat Fi
  let mut sp : List (P × P × P × P) := []; let base : List P := [#[0,0,0], #[18,0,0]]
  for j in [0:J] do for o in base do sp := fiveCells (P.up o 2 (-18 * Int.ofNat (j+1))) 3 ++ sp
  if withSeam then
    for o in base do sp := ((skin o 3 fun a b => a[2]! == 18 && b[2]! == 18).map fun (a,b,c) => (add o #[9,9,9], a, b, c)) ++ sp
    for f in [0:Fi] do for o in base do for x in [0:3] do for y in [0:3] do sp := fiveCells (add o #[6*Int.ofNat x, 6*Int.ofNat y, 18 + 6*Int.ofNat f]) 1 ++ sp
  else for f in [0:Fi] do for o in base do sp := fiveCells (P.up o 2 (18 * Int.ofNat f)) 3 ++ sp
  let cells := sp.flatMap blocks
  -- the links, from below to above
  let mut seen : Map := {}; let mut all : Array (Array Int) := #[]; let mut pts : Std.HashMap (Array Int) Unit := {}
  for c in cells do
    for (i, j) in pairs5 do let (k, _) := key w c[i]! c[j]!; if !seen.contains k then seen := seen.insert k 0; all := all.push k
    for v in c do let (h, _, _) := home v; pts := pts.insert h ()
  let zz := fun (k : Array Int) => (min k[2]! (k[2]! + k[5]!), max k[2]! (k[2]! + k[5]!))
  let inside := (all.filter fun k => let (x, y) := zz k; !(x == lo && y == lo) && !(x == hi && y == hi)).qsort fun a b => let (x, y) := zz a; let (s, t) := zz b; if x + y != s + t then x + y < s + t else a.toList < b.toList
  let N := inside.size; let mut ix : Map := {}; for i in [0:N] do ix := ix.insert inside[i]! i
  -- how wide is the band
  let mut bw := 0
  for c in cells do let l := pairs5.toList.filterMap fun (i, j) => ix.get? (key w c[i]! c[j]!).1; let a := l.foldl min N; let b := l.foldl max 0; if !l.isEmpty then bw := max bw (b - a)
  bw := bw + 2
  let W := 3*bw + 1; let mut A : FloatArray := ⟨Array.mkArray (N*W) 0⟩; let mut B : FloatArray := ⟨Array.mkArray (N*W) 0⟩
  -- the known waves at a link
  let val := fun (L : Array (Array Int)) (a : Int) (kz : Float) (v : Array C) (k : Array Int) => let b := k.extract 0 3; let i := (L.findIdx? (· == (#[(b[0]!/a + b[1]!/a + b[2]!/a) % 2] : Array Int) ++ k.extract 3 7)).getD 9999
    if i == 9999 then (0.0/0.0, 0) else cm v[i]! (ex (kx * Float.ofInt b[0]! + ky * Float.ofInt b[1]! + kz * Float.ofInt b[2]!))
  let modes : Array (Array Int → C) := #[val L1 18 K inc[0]!, val L1 18 K inc[1]!, val L1 18 (-K) ref[0]!, val L1 18 (-K) ref[1]!, val L2 a2 K2 tra[0]!, val L2 a2 K2 tra[1]!]
  let mut rhs : Array (FloatArray × FloatArray) := Array.mkArray 6 (⟨Array.mkArray N 0⟩, ⟨Array.mkArray N 0⟩)
  let mut link : List (Array Int × Array Int × C × Bool) := []   -- border link, inside link, number, lower?
  for c in cells do
    let K := cell g c (plainWaves.sizeOf4 c); let id := pairs5.map fun (i, j) => key w c[i]! c[j]!
    for s in [0:10] do for t in [0:10] do
      let (k, p) := id[s]!; let (l, q) := id[t]!; let x := K[s*10+t]!; let z := cm (cc p) q; let z : C := (x*z.1, x*z.2)
      match ix.get? k, ix.get? l with
      | some i, some j => if j ≤ i + bw && i ≤ j + bw then let m := i*W + (j + bw - i); A := A.set! m (A.get! m + z.1); B := B.set! m (B.get! m + z.2)
      | none, some _ => link := (k, l, z, (zz k).1 == lo) :: link
      | _, _ => pure ()
  -- fixing the moves
  let e := ex th; let big := 2e-4 / ((e.1-1)*(e.1-1) + e.2*e.2)
  for (q, _) in pts.toList do
    let tick := if q[2]! == lo || q[2]! == hi then [] else [[((key w (at_ q 0) (at_ q 1)).1, ((1,0) : C))]]
    let side := if q[2]! == lo || q[2]! == hi then [] else if q[0]! % 6 != 0 then [add q #[-9,-9,-9], add q #[9,-9,-9], add q #[-9,9,-9]]
      else let a : Int := if withSeam && q[2]! ≥ 18 then 6 else 18; [P.up q 0 (-a), P.up q 1 (-a)]
    let a : Int := if withSeam && q[2]! ≥ 18 then 6 else 18
    let up := if q[2]! == hi || q[0]! % 6 != 0 then [] else [P.up q 2 a]
    for ws in tick ++ (side ++ up).map (wish w q) do
      for (k, p) in ws do for (l, r) in ws do
        match ix.get? k, ix.get? l with
        | some i, some j => if j ≤ i + bw && i ≤ j + bw then let m := i*W + (j + bw - i); let z := cm (cc p) r; A := A.set! m (A.get! m + big*z.1); B := B.set! m (B.get! m + big*z.2)
        | _, _ => return s!"a wish names a link that is not there: {k}"
  -- right sides: the waves outside push on the links inside
  for (k, l, z, low) in link do
    let i := (ix.get? l).getD 0
    for m in (if low then [0,1,2,3] else [4,5]) do let v := cm (cc z) ((modes[m]!) k); rhs := rhs.modify m fun (x, y) => (x.set! i (x.get! i - v.1), y.set! i (y.get! i - v.2))
  let sol := solve N bw A B rhs
  -- four conditions at the two borders for the four numbers (back 2, on 2)
  let mut Q : Array C := Array.mkArray 16 (0,0); let mut R : Array C := Array.mkArray 8 (0,0)
  let mut flux : Array C := Array.mkArray 16 (0,0)
  for (k, l, z, low) in link do
    let i := (ix.get? l).getD 0
    let tests := if low then [(0, modes[2]!), (1, modes[3]!)] else [(2, modes[4]!), (3, modes[5]!)]
    for (row, t) in tests do
      let c := cm (cc (t k)) z
      for m in [0:6] do
        let s := sol[m]!; let mut v : C := (s.1.get! i, s.2.get! i)
        if low && m < 4 then v := cs v ((modes[m]!) l)
        if !low && m ≥ 4 then v := cs v ((modes[m]!) l)
        let y := cm c v
        if m < 2 then R := R.modify (row*2+m) (cs · y) else Q := Q.modify (row*4+(m-2)) (ca · y)
    -- how much each known wave carries through the border
    let ms := if low then [(0,0),(0,1),(1,0),(1,1),(2,2),(2,3),(3,2),(3,3)] else [(4,4),(4,5),(5,4),(5,5)]
    for (a, b) in ms do
      let x := cm (cc ((modes[a]!) k)) (cm z ((modes[b]!) l)); let y := cm (cc (cm z ((modes[a]!) l))) ((modes[b]!) k); let d := cs x y
      let n := (a/2)*4 + (a%2)*2 + b%2; flux := flux.modify n (ca · d)
  let sol4 := small 4 Q R 2   -- rows: back 0, 1, on 0, 1; columns: the two shapes that come
  let mat := fun (o : Nat) => (flux.extract (4*o) (4*o+4))
  let form := fun (o r0 : Nat) => Id.run do   -- X = c† J c
    let j := mat o; let mut x : Array C := Array.mkArray 4 (0,0)
    for a in [0:2] do for b in [0:2] do for s in [0:2] do for t in [0:2] do x := x.modify (a*2+b) (ca · (cm (cc sol4[(r0+s)*2+a]!) (cm j[s*2+t]! sol4[(r0+t)*2+b]!)))
    return x
  let ev := fun (x : Array C) => let y := small 2 (mat 0) x 2; let tr := (ca y[0]! y[3]!).1; let de := (cs (cm y[0]! y[3]!) (cm y[1]! y[2]!)).1; let r := Float.sqrt (max 0 (tr*tr/4 - de)); (tr/2 - r, tr/2 + r)
  let bk := ev (form 1 0); let on := ev (form 2 2)
  return s!"back, in millionths {(-bk.2*1e6, -bk.1*1e6)}; on {(-on.1, -on.2)}; back and on less 1, in millionths {((-bk.2 - on.1 - 1)*1e6, (-bk.1 - on.2 - 1)*1e6)}  [{N} lengths, rests {rest} {rest2}]"
def main (args : List String) : IO Unit := do
  let J := args[1]!.toNat!; let Fi := args[2]!.toNat!; let pi := 3.141592653589793
  let T := 0.33; let a := (args[3]!.toNat!).toFloat * pi / 180; let b := (args[4]!.toNat!).toFloat * pi / 180   -- tilt from straight up, and turned round the vertical
  for s in args.drop 5 do
    let len := s.toNat!.toFloat / 10; let k := 2*pi/len; let kx := k * Float.sin a * Float.cos b; let ky := k * Float.sin a * Float.sin b; let kz := k * Float.cos a
    let q := fun (x : Float) => Float.sin (x/2) * Float.sin (x/2)
    let th := -2 * asin (Float.sqrt (T/9 * (q kx + q ky + q kz)))
    IO.println s!"wave of {len} coarse links, tilt {args[3]!}, turned {args[4]!}: {seam J Fi (args[0]! == "seam") T (kx/18) (ky/18) th}"
