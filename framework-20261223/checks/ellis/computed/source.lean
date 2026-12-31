import Std.Data.HashMap
/- What do the shortest waves do at cut after cut? As in settle.lean of run 72, but the cutting tick has no point of a tool. It is filled with cells whose corners are the old places at 0 and the new places at 2, and no others. Which cells: give each place a height, its distance from a fixed place squared, and a little more for the odd ones (this makes the five cells of a cube). The cells are those that lie lowest. The same rule gives the plain tick when no link is cut.
   steps WAY PARTS FIRST SLIDE SALT T TICK MODE ..
   WAY: acts, energy, undo, even:P (weight = beat to the power P/100; even:300 = the least gap), far:A,B,C,D,E,F (looks ahead). PARTS: 3, or 1 = no cut. FIRST: even or odd. SLIDE in tenths, SALT: 0 0 = as in the plain tick. T = tick² in hundredths of a fine link². TICK = length of the cutting tick in hundredths of the others.
   MODE: 0,0,1 WAVES.. in tenths of a coarse link; walk SEED HOW-MANY CUTS; kin SEED HOW-MANY CLASSES; life SEED HOW-MANY BIRTHS; breed SEED HOW-MANY CUTS -/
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
abbrev Map := Std.HashMap (Array Int) Nat
def up (p : P) (t : Int) : V := #[p[0]!, p[1]!, p[2]!, t]
/-- a space cell and a tick from t to t + 2 -/
def slab (c : P × P × P × P) (t : Int) : List (Array V) := (blocks c).map fun b => b.map fun v => #[v[0]!, v[1]!, v[2]!, t + 2*v[3]!]
/-- chance, the plain way -/
def next (s : UInt64) : UInt64 := let s := s ^^^ (s <<< 13); let s := s ^^^ (s >>> 7); s ^^^ (s <<< 17)
def toF (s : UInt64) : Float := (s >>> 11).toFloat / 9007199254740992.0
abbrev FV := Array Float
def dotF (a b : FV) : Float := a[0]!*b[0]! + a[1]!*b[1]! + a[2]!*b[2]! + a[3]!*b[3]!
def det3F (a b c : FV) (i j k : Nat) : Float := a[i]!*(b[j]!*c[k]! - b[k]!*c[j]!) - a[j]!*(b[i]!*c[k]! - b[k]!*c[i]!) + a[k]!*(b[i]!*c[j]! - b[j]!*c[i]!)
/-- the height of a place. first = which set goes first (1: even, as in the plain tick); slide = how far the new net is slid against the old one when the cells are picked (salt 0: a little, as in the plain tick; else by chance). Sliding changes the cells between the two nets, and not the nets -/
def height (a2 : Int) (first slide : Float) (salt : Nat) (v : V) : Float :=
  let u : Int := if v[3]! == 0 then 18 else a2; let odd := if (v[0]!/u + v[1]!/u + v[2]!/u) % 2 == 0 then 0.0 else 1.0
  let q := Float.ofInt (v[0]!*v[0]! + v[1]!*v[1]! + v[2]!*v[2]!); let rnd := fun (i : Nat) => 2 * toF (next (next (next (Nat.toUInt64 ((salt * 7 + i + 1) * 2654435761))))) - 1
  let lin := if salt == 0 then 0.31 * Float.ofInt (v[0]! + 2*v[1]! + 4*v[2]!) else slide * (rnd 0 * Float.ofInt v[0]! + rnd 1 * Float.ofInt v[1]! + rnd 2 * Float.ofInt v[2]!)
  let (h, _) := home v; let r := toF (next (next (next (Nat.toUInt64 (salt + 1 + 131 * (h[0]!.toNat + 37 * (h[1]!.toNat + 41 * (h[2]!.toNat + 43 * h[3]!.toNat))) * 2654435761)))))
  if v[3]! == 0 then q + (30 + 20*first) * odd + 0.1 * r else q + (20 - 10*first) * odd - lin + 0.1 * r
/-- fill the tick between the old places at 0 and the new ones at 2 -/
def fill (cutN : Nat) (first slide : Float) (salt : Nat) : List (Array V) := Id.run do
  let a2 : Int := 18 / Int.ofNat cutN; let ht := height a2 first slide salt
  let canon := fun (c : List V) => (c.map fun v => let s := (home v).2; ((c.map fun x => #[x[0]! - s[0]!, x[1]! - s[1]!, x[2]! - s[2]!, x[3]!]).toArray.qsort fun a b => a.toList < b.toList)).foldl (fun (b : Array V) (x : Array V) => if b.isEmpty || (x.toList.map (·.toList)) < (b.toList.map (·.toList)) then x else b) #[]
  let fl := fun (v : V) => (v.map Float.ofInt : FV)
  -- the lowest cell on that side of a wall on which `away` does not lie
  let find := fun (w : Array V) (away : V) => Id.run do
    let p := w.map fl; let e := (Array.range 3).map fun i => (Array.zipWith p[i+1]! p[0]! (· - ·) : FV)
    let n : FV := #[det3F e[0]! e[1]! e[2]! 1 2 3, -(det3F e[0]! e[1]! e[2]! 0 2 3), det3F e[0]! e[1]! e[2]! 0 1 3, -(det3F e[0]! e[1]! e[2]! 0 1 2)]
    let side := dotF n (Array.zipWith (fl away) p[0]! (· - ·)); let n := if side > 0 then n.map (- ·) else n
    let h := w.map ht
    -- a level that fits the four corners
    let g := (Array.range 9).map fun k => dotF e[k/3]! e[k%3]!; let b := (Array.range 3).map fun i => h[i+1]! - h[0]!
    let D := g[0]!*(g[4]!*g[8]! - g[5]!*g[7]!) - g[1]!*(g[3]!*g[8]! - g[5]!*g[6]!) + g[2]!*(g[3]!*g[7]! - g[4]!*g[6]!)
    let x0 := (b[0]!*(g[4]!*g[8]! - g[5]!*g[7]!) - g[1]!*(b[1]!*g[8]! - g[5]!*b[2]!) + g[2]!*(b[1]!*g[7]! - g[4]!*b[2]!)) / D
    let x1 := (g[0]!*(b[1]!*g[8]! - g[5]!*b[2]!) - b[0]!*(g[3]!*g[8]! - g[5]!*g[6]!) + g[2]!*(g[3]!*b[2]! - b[1]!*g[6]!)) / D
    let x2 := (g[0]!*(g[4]!*b[2]! - b[1]!*g[7]!) - g[1]!*(g[3]!*b[2]! - b[1]!*g[6]!) + b[0]!*(g[3]!*g[7]! - g[4]!*g[6]!)) / D
    let gr : FV := (Array.range 4).map fun i => x0*e[0]![i]! + x1*e[1]![i]! + x2*e[2]![i]!
    let mid := (Array.range 3).map fun i => (w.foldl (fun s v => s + v[i]!) 0) / 4
    let mut best := 1e300; let mut who : V := #[]
    for (t, u, far) in [((0 : Int), (18 : Int), (27 : Int)), (2, a2, 18 + a2)] do
      let lo := mid.map fun x => (x - far) / u; let k := (2 * far / u + 2).toNat
      for i in [0:k] do for j in [0:k] do for l in [0:k] do
        let v : V := #[(lo[0]! + Int.ofNat i)*u, (lo[1]! + Int.ofNat j)*u, (lo[2]! + Int.ofNat l)*u, t]
        let d := Array.zipWith (fl v) p[0]! (· - ·); let s := dotF n d
        if s > 1e-6 then let y := (ht v - h[0]! - dotF gr d) / s; if y < best then best := y; who := v
    return who
  let ev := [#[0,0,0], #[18,0,0]].map fun (o : P) => fiveCells o 3
  let (a, b, c, d) := (fiveCells #[0,0,0] (a2/6)).headD (#[], #[], #[], #[]); let _ := ev
  let w := #[up a 2, up b 2, up c 2, up d 2]
  let first_ := canon (find w #[0,0,0,99] :: w.toList); let mut seen : Std.HashMap (Array V) Unit := {}; seen := seen.insert first_ (); let mut todo := [first_]; let mut out : List (Array V) := [first_]
  while !todo.isEmpty do
    match todo with
    | [] => pure ()
    | s :: r =>
      todo := r
      for i in [0:5] do
        let w := ((List.range 5).filter (· != i)).map (s[·]!); let t0 := w.all fun v => v[3]! == 0; let t2 := w.all fun v => v[3]! == 2
        if !t0 && !t2 then
          let v := find w.toArray s[i]!; let y := canon (v :: w)
          if !seen.contains y then seen := seen.insert y (); todo := y :: todo; out := y :: out
  return out
/-- take out the first Ni columns, greatest entry each time; what is left: the rows on the other columns, with two right sides -/
def takeOut (Ni N R : Nat) (A : Array C) (b0 : Array (C × C)) (eps : Float) : Nat × Array (FloatArray × FloatArray × C × C) := Id.run do
  let mut X : FloatArray := ⟨A.map (·.1)⟩; let mut Y : FloatArray := ⟨A.map (·.2)⟩; let mut b := b0
  let mut usedR : Array Bool := Array.mkArray R false; let mut usedC : Array Bool := Array.mkArray Ni false; let mut n := 0
  for _ in [0:Ni] do
    let mut m := 0.0; let mut pr := 0; let mut pc := 0
    for r in [0:R] do if !usedR[r]! then for c in [0:Ni] do if !usedC[c]! then let u := X.get! (r*N+c); let v := Y.get! (r*N+c); let s := u*u + v*v; if s > m then m := s; pr := r; pc := c
    if Float.sqrt m < eps then break
    n := n + 1; usedR := usedR.set! pr true; usedC := usedC.set! pc true
    let d0 := X.get! (pr*N+pc); let d1 := Y.get! (pr*N+pc)
    let cols := (Array.range N).filter fun c => (X.get! (pr*N+c) != 0 || Y.get! (pr*N+c) != 0) && (c ≥ Ni || !usedC[c]!)
    for r in [0:R] do if !usedR[r]! then
      let x := X.get! (r*N+pc); let y := Y.get! (r*N+pc)
      if x != 0 || y != 0 then
        let fx := (x*d0 + y*d1)/m; let fy := (y*d0 - x*d1)/m
        for c in cols do let u := X.get! (pr*N+c); let v := Y.get! (pr*N+c); X := X.set! (r*N+c) (X.get! (r*N+c) - (fx*u - fy*v)); Y := Y.set! (r*N+c) (Y.get! (r*N+c) - (fx*v + fy*u))
        b := b.set! r (cs b[r]!.1 (cm (fx, fy) b[pr]!.1), cs b[r]!.2 (cm (fx, fy) b[pr]!.2))
  let left := ((List.range R).filter fun r => !usedR[r]!).toArray
  return (n, left.map fun r => (⟨(Array.range (N-Ni)).map fun m => X.get! (r*N+Ni+m)⟩, ⟨(Array.range (N-Ni)).map fun m => Y.get! (r*N+Ni+m)⟩, b[r]!))
/-- the smallest solution of the rows, column m weighed by wt m; also the sizes of the conditions and what is not met -/
def least (nm : Nat) (rows : Array (FloatArray × FloatArray × C × C)) (wt : Array Float) (eps : Float) : (Nat → Nat → C) × Array Float × Float := Id.run do
  let mut rs := rows.map fun (x, y, f, g) => ((⟨(Array.range nm).map fun m => x.get! m * wt[m]!⟩ : FloatArray), (⟨(Array.range nm).map fun m => y.get! m * wt[m]!⟩ : FloatArray), f, g)
  let mut a0 : FloatArray := ⟨Array.mkArray nm 0⟩; let mut a1 := a0; let mut c0 := a0; let mut c1 := a0; let mut sizes : Array Float := #[]
  let nrm := fun (z : FloatArray × FloatArray × C × C) => (List.range nm).foldl (fun s i => s + z.1.get! i * z.1.get! i + z.2.1.get! i * z.2.1.get! i) 0
  let mut done : Array Bool := Array.mkArray rs.size false; let mut miss := 0.0
  for _ in [0:rs.size] do
    let mut m := 0.0; let mut p := 0
    for r in [0:rs.size] do if !done[r]! then let s := nrm rs[r]!; if s > m then m := s; p := r
    if Float.sqrt m < eps then break
    let q := Float.sqrt m; done := done.set! p true; let (u, v, f, f') := rs[p]!; let u := FloatArray.mk (u.data.map (· / q)); let v := FloatArray.mk (v.data.map (· / q)); let f : C := (f.1/q, f.2/q); let f' : C := (f'.1/q, f'.2/q)
    sizes := sizes.push q
    for i in [0:nm] do a0 := a0.set! i (a0.get! i + f.1 * u.get! i + f.2 * v.get! i); a1 := a1.set! i (a1.get! i + f.2 * u.get! i - f.1 * v.get! i); c0 := c0.set! i (c0.get! i + f'.1 * u.get! i + f'.2 * v.get! i); c1 := c1.set! i (c1.get! i + f'.2 * u.get! i - f'.1 * v.get! i)
    for r in [0:rs.size] do if !done[r]! then
      let mut (x, y, g, g') := rs[r]!; rs := rs.set! r (⟨#[]⟩, ⟨#[]⟩, g, g')
      for _ in [0:2] do
        let mut cx := 0.0; let mut cy := 0.0
        for i in [0:nm] do cx := cx + x.get! i * u.get! i + y.get! i * v.get! i; cy := cy + y.get! i * u.get! i - x.get! i * v.get! i
        for i in [0:nm] do x := x.set! i (x.get! i - (cx * u.get! i - cy * v.get! i)); y := y.set! i (y.get! i - (cx * v.get! i + cy * u.get! i))
        g := cs g (cm (cx, cy) f); g' := cs g' (cm (cx, cy) f')
      rs := rs.set! r (x, y, g, g')
  for r in [0:rs.size] do if !done[r]! then let g := rs[r]!.2.2.1; let g' := rs[r]!.2.2.2; miss := max miss (Float.sqrt (g.1*g.1 + g.2*g.2 + g'.1*g'.1 + g'.2*g'.2))
  let (p, q, r, s) := (a0, a1, c0, c1)
  return (fun n m => if n == 0 then (p.get! m * wt[m]!, q.get! m * wt[m]!) else (r.get! m * wt[m]!, s.get! m * wt[m]!), sizes, miss)
def moment (st : Store) (way0 : String) (cutN : Nat) (cut : List (Array V)) (T long : Float) (k : Array Float) (eps : Float) : String × Float × Float × Array (Array Float × Float) := Id.run do
  let way := (way0.splitOn "|").headD ""; let worth := (((way0.splitOn "|").drop 1).headD "").splitOn "," |>.toArray |>.map fun s => (s.toNat?.getD 0).toFloat / 1000   -- what a new wave of each class is worth later
  let g1 : Array F := #[1,1,1,-36*T]; let g : Array F := #[1,1,1,-9*T]; let pi := 3.141592653589793
  let s := fun (x : Float) => Float.sin (x/2) * Float.sin (x/2)
  let beat := fun (q : Array Float) (a : Float) => 2.0 * Float.asin (Float.sqrt (36.0*T/(a*a) * (s (q[0]!*a) + s (q[1]!*a) + s (q[2]!*a))))
  let w0 := beat k 18; let (L1, inc) := plainWaves st g1 18 k (-w0)
  -- all waves of the fine net that fit: 27 ways to add a coarse step, each with its second set, both beats, two shapes
  let mut md : Array (Array Float × Float × Array C) := #[]; let mut L2 : Array (Array Int) := #[]
  let a2 : Int := 18 / Int.ofNat cutN; let af := Float.ofInt a2
  for a in [0:cutN] do for b in [0:cutN] do for c in [0:cutN] do for h in [0:2] do
    let q := #[k[0]! + 2*pi/18*a.toFloat + pi/af*h.toFloat, k[1]! + 2*pi/18*b.toFloat + pi/af*h.toFloat, k[2]! + 2*pi/18*c.toFloat + pi/af*h.toFloat]
    let w := beat q af
    for sg in [-1.0, 1.0] do let (L, vs) := plainWaves st g1 a2 q (sg*w); L2 := L; for v in vs do md := md.push (q, sg*w, v)
  let nm := md.size
  let val := fun (L : Array (Array Int)) (a : Int) (q : Array Float) (th : Float) (t0 : Int) (v : Array C) (l : Array Int) =>
    let i := (L.findIdx? (· == (#[(l[0]!/a + l[1]!/a + l[2]!/a) % 2] : Array Int) ++ #[l[4]!, l[5]!, l[6]!, l[7]!/2])).getD 9999
    if i == 9999 then (0.0/0.0, 0) else cm v[i]! (ex (dotk q l + th * Float.ofInt ((l[3]! - t0)/2)))
  let vals := fun (l : Array Int) (md : Array (Array Float × Float × Array C)) (L : Array (Array Int)) (a : Int) (t0 : Int) => Id.run do
    let i := (L.findIdx? (· == (#[(l[0]!/a + l[1]!/a + l[2]!/a) % 2] : Array Int) ++ #[l[4]!, l[5]!, l[6]!, l[7]!/2])).getD 9999; let dt := Float.ofInt ((l[3]! - t0)/2)
    return md.map fun (q, th, v) => if i == 9999 then ((0.0/0.0, 0) : C) else cm v[i]! (ex (dotk q l + th * dt))
  let base : List P := [#[0,0,0], #[18,0,0]]
  let before_ := (base.flatMap fun o => fiveCells o 3).flatMap (slab · (-2)); let _ := base
  let fine := base.flatMap fun o => (List.range (cutN*cutN*cutN)).flatMap fun n => fiveCells (add o #[a2*Int.ofNat (n%cutN), a2*Int.ofNat (n/cutN%cutN), a2*Int.ofNat (n/cutN/cutN)]) (a2/6)
  let after_ := fine.flatMap (slab · 2)
  let size := cut.foldl (fun s c => s + plainWaves.sizeOf4 c) 0
  -- kinds of links: 0 before or at the moment 0; 1 inside the cutting tick; 2 at the moment 2 or after
  let kind := fun (l : Array Int) => let t := l[3]!; let u := t + l[7]!; if t ≤ 0 && u ≤ 0 then 0 else if t ≥ 2 && u ≥ 2 then 2 else 1
  let isRow := fun (l : Array Int) => kind l == 1 || (l[7]! == 0 && (l[3]! == 0 || l[3]! == 2))
  let mut ins : Map := {}; let mut rows : Map := {}; let mut fut : Map := {}; let mut futs : Array (Array Int) := #[]
  for c in ([#[0,0,0], #[a2,0,0]] : List P).flatMap (fun o => (fiveCells o (a2/6)).flatMap (slab · 2)) do for (i, j) in pairs5 do
    let (l, _) := key k c[i]! c[j]!
    if kind l == 1 && !ins.contains l then ins := ins.insert l ins.size
    if isRow l && !rows.contains l then rows := rows.insert l rows.size
    if kind l == 2 && !fut.contains l then fut := fut.insert l fut.size; futs := futs.push l
  let Ni := ins.size; let N := Ni + nm; let R := rows.size
  let mut mv : Array (Array C) := futs.map fun l => vals l md L2 a2 2
  -- how much each fine wave carries, through the moment 2; made to carry one
  let mut J : Array C := Array.mkArray (2*nm) (0,0)
  for c in ([#[0,0,0], #[a2,0,0]] : List P).flatMap fun o => (fiveCells o (a2/6)).flatMap (slab · 2) do
    let K := st.look 1 c fun _ => cell g c (plainWaves.sizeOf4 c); let id := pairs5.map fun (i, j) => key k c[i]! c[j]!
    for a in [0:10] do let (la, pa) := id[a]!; if la[3]! == 2 && la[7]! == 0 then for b in [0:10] do let (lb, pb) := id[b]!; if !(lb[3]! == 2 && lb[7]! == 0) then
      let z := cm (cc pa) pb; let z : C := (K[a*10+b]! * z.1, K[a*10+b]! * z.2); let ua := mv[(fut.get? la).getD 0]!; let ub := mv[(fut.get? lb).getD 0]!
      for m in [0:nm] do for n in [0:2] do   -- with itself and with its twin
        let n' := (m/2)*2 + n; let x := cm (cc ua[m]!) (cm z ub[n']!); let y := cm (cc (cm z ub[m]!)) ua[n']!; J := J.modify (m*2+n) (ca · (cs x y))
  -- J is i times a table that is its own mirror. Take the i away: (x, y) -> (y, -x)
  let many := Float.ofInt (Int.ofNat (cutN*cutN*cutN)); let H := J.map fun z => ((many * z.2, -many * z.1) : C)
  let mut sign : Array Float := #[]; let mut tw : Array (C × C) := #[]   -- new = (α own + β twin)
  for m in [0:nm/2] do
    let h00 := H[(2*m)*2]!.1; let h01 := H[(2*m)*2+1]!; let h11 := H[(2*m+1)*2+1]!.1
    let sg := if h00 > 0 then 1.0 else -1.0; let n0 := 1 / Float.sqrt h00.abs
    -- second: v1 - v0 h01/h00
    let r : C := (h01.1/h00, h01.2/h00); let n1 := 1 / Float.sqrt (h11 - (h01.1*h01.1 + h01.2*h01.2)/h00).abs
    sign := (sign.push sg).push sg; tw := (tw.push ((n0,0), (0,0))).push ((n1,0), (-n1*r.1, -n1*r.2))
  mv := mv.map fun u => (Array.range nm).map fun m => let (a, b) := tw[m]!; if m % 2 == 0 then cm a u[m]! else ca (cm a u[m]!) (cm b u[m-1]!)
  -- the same for the wave that comes, through the moment 0
  let old := fun (n : Nat) (l : Array Int) => val L1 18 k (-w0) 0 inc[n]! l
  let mut Q : Array C := Array.mkArray 4 (0,0)
  for c in before_ do
    let K := st.look 1 c fun _ => cell g c (plainWaves.sizeOf4 c); let id := pairs5.map fun (i, j) => key k c[i]! c[j]!
    for a in [0:10] do let (la, pa) := id[a]!; if !(la[3]! == 0 && la[7]! == 0) then for b in [0:10] do let (lb, pb) := id[b]!; if lb[3]! == 0 && lb[7]! == 0 then
      let z := cm (cc pa) pb; let z : C := (K[a*10+b]! * z.1, K[a*10+b]! * z.2)
      for m in [0:2] do for n in [0:2] do let x := cm (cc (old m la)) (cm z (old n lb)); let y := cm (cc (cm z (old m lb))) (old n la); Q := Q.modify (m*2+n) (ca · (cs x y))
  let scale := 5000.0; let gc : Array F := #[1,1,1,-9*T*long*long]   -- the cutting tick may be longer than the others
  -- the equations of one side. what : 0 = an inner length, 1 = a fine wave, 2 = a coarse wave after, 3 = known
  let spatial := fun (l : Array Int) (t : Int) => l[3]! == t && l[7]! == 0
  -- made to carry one, as above
  let norm := fun (u : Array C) => (Array.range nm).map fun m => let (a, b) := tw[m]!; if m % 2 == 0 then cm a u[m]! else ca (cm a u[m]!) (cm b u[m-1]!)
  let fineAt := fun (l : Array Int) => norm (vals l md L2 a2 2)
  let homeF := fun (v : V) => let a := v[0]! / a2; let b := v[1]! / a2; let c := v[2]! / a2; let a := if (a+b+c) % 2 == 0 then a else a - 1; let s : V := #[a2*a, a2*b, a2*c, 0]; (subV v s, s)
  let pushes := fun (t0 : Int) => Id.run do
    let mut T : Std.HashMap (Array Int) (Array C) := {}; let mut atL : Std.HashMap (Array Int) (Array C) := {}
    for c in ([#[0,0,0], #[a2,0,0]] : List P).flatMap fun o => (fiveCells o (a2/6)).flatMap (slab · t0) do
      let K := st.look 1 c fun _ => cell g c (plainWaves.sizeOf4 c); let id := pairs5.map fun (i, j) => let (u, v) := if first c[i]! c[j]! then (c[i]!, c[j]!) else (c[j]!, c[i]!); u ++ subV v u
      for l in id do if !atL.contains l then atL := atL.insert l (fineAt l)
      for a in [0:10] do
        let l := id[a]!
        if spatial l 2 then
          let (h, s) := homeF (l.extract 0 4); let key := h ++ l.extract 4 8; let ph := md.map fun (q, _, _) => ex (-(dotk q s))
          let mut sum : Array C := (T.get? key).getD (Array.mkArray nm (0,0))
          for t in [0:10] do let u := (atL.get? id[t]!).getD #[]; let x := K[a*10+t]!; if x != 0 then for m in [0:nm] do let z := cm ph[m]! u[m]!; sum := sum.modify m fun y => (y.1 + x*z.1, y.2 + x*z.2)
          T := T.insert key sum
    return T
  let carry := fun (T : Std.HashMap (Array Int) (Array C)) (l : Array Int) => let (h, s) := homeF (l.extract 0 4); let p := (T.get? (h ++ l.extract 4 8)).getD #[]; (Array.range nm).map fun (m : Nat) => let (q, _, _) : Array Float × Float × Array C := md[m]!; cm (ex (dotk q s)) p[m]!
  let build := fun (cells : List (Array V)) (cutAt : Int) (what : Array Int → Nat) (row : Array Int → Bool) (fineAt : Array Int → Array C) (coarseAt : Array Int → Array C) (known : Array Int → C × C) (nb : Nat) (T : Std.HashMap (Array Int) (Array C)) => Id.run do
    let mut ins : Map := {}; let mut rows : Map := {}; let mut fa : Std.HashMap (Array Int) (Array C) := {}; let mut ca_ : Std.HashMap (Array Int) (Array C) := {}
    for c in cells do for (i, j) in pairs5 do
      let (l, _) := key k c[i]! c[j]!
      if what l == 0 && !ins.contains l then ins := ins.insert l ins.size
      if row l && !rows.contains l then rows := rows.insert l rows.size
      if what l == 1 && !fa.contains l then fa := fa.insert l (fineAt l)
      if what l == 2 && !ca_.contains l then ca_ := ca_.insert l (coarseAt l)
    let Ni := ins.size; let N := Ni + nm + nb; let R := rows.size
    let mut A : Array C := Array.mkArray (R*N) (0,0); let mut b : Array (C × C) := Array.mkArray R ((0,0),(0,0))
    for c in cells do
      let isCut := (c.foldl (fun s v => min s v[3]!) 99) == cutAt && (c.foldl (fun s v => max s v[3]!) (-99)) == cutAt + 2
      let K := st.look (if isCut then 2 else 1) c fun _ => cell (if isCut then gc else g) c (plainWaves.sizeOf4 c * (if isCut then long else 1)); let id := pairs5.map fun (i, j) => key k c[i]! c[j]!
      for a in [0:10] do
        let (la, pa) := id[a]!
        if row la then
          let r := (rows.get? la).getD 0
          for t in [0:10] do
            let (lb, pb) := id[t]!; let z := cm (cc pa) pb; let x := scale * K[a*10+t]!; let z : C := (x*z.1, x*z.2)
            match what lb with
            | 0 => A := A.modify (r*N + (ins.get? lb).getD 0) (ca · z)
            | 1 => let u := (fa.get? lb).getD #[]; for m in [0:nm] do A := A.modify (r*N + Ni + m) (ca · (cm z u[m]!))
            | 2 => let u := (ca_.get? lb).getD #[]; for m in [0:nb] do A := A.modify (r*N + Ni + nm + m) (ca · (cm z u[m]!))
            | _ => let (v, v') := known lb; b := b.modify r fun u => (cs u.1 (cm z v), cs u.2 (cm z v'))
    for (l, r) in rows.toList do if spatial l 2 then let p := carry T l; for m in [0:nm] do A := A.modify (r*N + Ni + m) fun y => (y.1 + scale * p[m]!.1, y.2 + scale * p[m]!.2)
    return takeOut Ni N R A b eps
  -- side 1: from the wave that comes, through the cut
  let (n1, rows1) := build (before_ ++ cut) 0 (fun l => match kind l with | 0 => 3 | 1 => 0 | _ => 1) isRow fineAt (fun _ => #[]) (fun l => (old 0 l, old 1 l)) 8 (pushes 2)
  -- side 2: the mirror image of the cut: fine before the moment 2, coarse after the moment 4
  let back : List (Array V) := cut.map fun c => c.map fun (v : V) => (#[v[0]!, v[1]!, v[2]!, 4 - v[3]!] : V)
  let mut cw : Array (Array Float × Float × Array C) := #[]; let mut L3 : Array (Array Int) := #[]
  for h in [0:2] do
    let q := k.map fun x => x + pi/18*h.toFloat; let w := beat q 18
    for sg in [-1.0, 1.0] do let (L, vs) := plainWaves st g1 18 q (sg*w); L3 := L; for v in vs do cw := cw.push (q, sg*w, v)
  -- the coarse waves after the taking back are made to carry one too, so that all 224 numbers have one unit
  let raw := fun (l : Array Int) => cw.map fun (q, th, v) => val L3 18 q th 4 v l
  let mut J3 : Array Float := Array.mkArray cw.size 0
  for c in (base.flatMap fun o => fiveCells o 3).flatMap (slab · 4) do
    let K := st.look 1 c fun _ => cell g c (plainWaves.sizeOf4 c); let id := pairs5.map fun (i, j) => key k c[i]! c[j]!
    for a in [0:10] do let (la, pa) := id[a]!; if la[3]! == 4 && la[7]! == 0 then for b in [0:10] do let (lb, pb) := id[b]!; if !(lb[3]! == 4 && lb[7]! == 0) then
      let z := cm (cc pa) pb; let z : C := (K[a*10+b]! * z.1, K[a*10+b]! * z.2); let ua := raw la; let ub := raw lb
      for m in [0:cw.size] do J3 := J3.modify m (· + 2 * (cm (cc ua[m]!) (cm z ub[m]!)).2)
  let unit := J3.map fun x => 1 / Float.sqrt x.abs
  let coarseAt := fun (l : Array Int) => ((raw l).zip unit).map fun (z, u) => ((u*z.1, u*z.2) : C)
  let kind2 := fun (l : Array Int) => let t := l[3]!; let u := t + l[7]!; if t ≤ 2 && u ≤ 2 then 1 else if t ≥ 4 && u ≥ 4 then 2 else 0
  let (n2, rows2) := if way == "undo" then build (back ++ ((base.flatMap fun o => fiveCells o 3).flatMap (slab · 4))) 2 kind2 (fun l => kind2 l == 0 || spatial l 2 || spatial l 4) fineAt coarseAt (fun _ => ((0,0),(0,0))) cw.size (pushes 0) else (0, #[])
  let nt := nm + 8; -- far = the choice that looks ahead: each new wave counts by what it will make later, given by the class it falls in (six numbers in hundredths, after "far:")
  let ahead := if way.startsWith "far:" then ((way.drop 4).splitOn ",").toArray.map fun s => s.toNat!.toFloat / 100 else #[]
  let how := fun (x : Array Float) => x.foldl (fun (a x : Float) => a + Float.sin (x*af/2) * Float.sin (x*af/2)) (0 : Float)
  -- even = the smoothest: each wave counts by its beat to a power, in hundredths after "even:" (0 = fewest acts, 100 = least energy)
  let pow : Float := if way.startsWith "even:" then (way.drop 5).toNat!.toFloat / 100 else 0
  let wt := (Array.range nt).map fun m => if m < nm && pow > 0 then Float.pow (md[m]!).2.1.abs (-pow / 2) else if m < nm && way == "energy" then 1 / Float.sqrt (md[m]!).2.1.abs else if m < nm && ahead.size == 6 then 1 / Float.sqrt (ahead[(Float.floor (2 * how (md[m]!).1)).toUInt64.toNat]!) else 1
  let (am, sizes, miss) := least nt (rows1 ++ rows2) wt eps
  -- for each mix of the two shapes that can come: the least and the most of a sum with weights u
  let sg0 := if Q[0]!.2 > 0 then 1.0 else -1.0; let H0 : Array C := Q.map fun z => (sg0 * z.2, -sg0 * z.1)
  let det2 := (cs (cm H0[0]! H0[3]!) (cm H0[1]! H0[2]!)).1
  let ev := fun (u : Nat → Float) => Id.run do
    let mut F : Array C := Array.mkArray 4 (0,0)
    for m in [0:nm] do let x := u m; if x != 0 then for i in [0:2] do for j in [0:2] do let z := cm (cc (am i m)) (am j m); F := F.modify (i*2+j) (ca · (x*z.1, x*z.2))
    let tr := ((ca (cm H0[3]! F[0]!) (cm H0[0]! F[3]!)).1 - (ca (cm H0[1]! F[2]!) (cm H0[2]! F[1]!)).1) / det2
    let de := (cs (cm F[0]! F[3]!) (cm F[1]! F[2]!)).1 / det2
    let r := Float.sqrt (max 0 (tr*tr/4 - de)); return (tr/2 - r, tr/2 + r)
  let w := fun (m : Nat) => (md[m]!).2.1.abs / w0; let same : Nat → Bool := fun m => decide (sign[m]! * sign[0]! > 0)
  let flip := if (md[0]!).2.1 * (-w0) > 0 then true else false
  let goes := ev fun m => if m < 4 && same m == flip then 1 else 0; let turned := ev fun m => if m < 4 && same m != flip then 1 else 0
  let kept := ev fun m => if same m == flip then 1 else -1; let new := ev fun m => if m ≥ 4 then w m else 0; let all := ev w
  -- after the taking back: the coarse news beside what two plain ticks would have made of it. gone = how far each shape is from that; other = all that is in other coarse waves
  let ph := ex (-2 * (-w0)); let cb := fun (n m : Nat) => let z := am n (nm + m); ((unit[m]! * z.1, unit[m]! * z.2) : C)
  let e := (List.range 2).map fun n => (List.range 2).map fun m => let z := cm ph (cb n m); let z := cs z (if m == n then 1 else 0, 0); Float.sqrt (z.1*z.1 + z.2*z.2)
  let o := (List.range 2).map fun n => (List.range 6).map fun m => let z := cb n (m+2); Float.sqrt (z.1*z.1 + z.2*z.2)
  let took := if way == "undo" then s!"\n   taken back: off by {e}; in other coarse waves {o}" else ""
  let show_ := fun (l : Array Float) => ((l.toList.reverse.take 6).map fun x => toString (Float.floor (100 * Float.log x / Float.log 10) / 100))
  -- the mean over both shapes: all energy, all acts, and where the acts are (phase for each link of the net after)
  let e0 := ev w; let e1 := ev fun _ => 1
  let share := (Array.range nm).map fun m => let e := ev fun n => if n == m then 1 else 0; ((md[m]!).1.map (· * af * (if same m == flip then 1 else -1)), (e.1 + e.2) / 2)
  return (s!"{way}: wave of {2.0*pi/(18.0*Float.sqrt (k[0]!*k[0]!+k[1]!*k[1]!+k[2]!*k[2]!))} coarse links; taken out {n1} {n2}; conditions {sizes.size} on {nt}, least, in tens {show_ sizes}; not met {miss*1e9} e-9\n   goes on {goes}; turned round {turned}; kept less 1 in e-9 {((kept.1-1)*1e9, (kept.2-1)*1e9)}; energy in new waves, in millionths {(new.1*1e6, new.2*1e6)}; all energy {all}; all acts {e1}" ++ took, (if worth.size == 6 then (ev fun m => if m ≥ 4 then worth[(Float.floor (2 * how (md[m]!).1)).toUInt64.toNat]! else 0).2 else (e0.1 + e0.2)/2), (e1.1 + e1.2)/2, share)
def main (args : List String) : IO Unit := do
  let cutN := args[1]!.toNat!; let first := if args[2]! == "odd" then -1.0 else 1.0; let slide := args[3]!.toNat!.toFloat / 10; let salt := args[4]!.toNat!
  let cut := fill cutN first slide salt; let size := cut.foldl (fun s c => s + plainWaves.sizeOf4 c) 0
  IO.println s!"{cut.length} cells, size {size / (2*18*18*18*2)} (24 is right); tops {(cut.filter fun c => (c.filter fun v => v[3]! == 2).size == 4).length}, bottoms {(cut.filter fun c => (c.filter fun v => v[3]! == 0).size == 4).length}"
  let way := args[0]!; let pi := 3.141592653589793; let T := args[5]!.toNat!.toFloat / 100; let eps := 1e-3; let long := args[6]!.toNat!.toFloat / 100; let args := (args.take 6 ++ args.drop 7)
  let mut st : Store := {}; let g : Array F := #[1,1,1,-9*T]; let g1 : Array F := #[1,1,1,-36*T]
  for a in [18, 18 / Int.ofNat cutN] do for o in ([#[0,0,0], #[a,0,0]] : List P) do for s in fiveCells o (a/6) do
    for c in blocks s do st := st.insert (shapeKey 0 c) (cell g1 c (plainWaves.sizeOf4 c))
    for c in slab s 0 do st := st.insert (shapeKey 1 c) (cell g c (plainWaves.sizeOf4 c))
  for c in cut do
    let back : Array V := c.map fun (v : V) => (#[v[0]!, v[1]!, v[2]!, 4 - v[3]!] : V)
    for c in [c, back] do st := st.insert (shapeKey 2 c) (cell #[1,1,1,-9*T*long*long] c (plainWaves.sizeOf4 c * long))
  if args[6]! == "breed" then   -- a population of short waves. At each cut all give birth; from all that are born as many are picked again, each by its share. Printed: how many times itself the population makes at each cut
    let mut s : UInt64 := next (next (next (Nat.toUInt64 (88172645463325252 + 7919 * args[7]!.toNat!)))); let M := args[8]!.toNat!; let fold := fun (x : Array Float) => x.map fun x => x - 2*pi * Float.round (x / (2*pi))
    let how := fun (x : Array Float) => x.foldl (fun (a x : Float) => a + Float.sin (x/2) * Float.sin (x/2)) (0 : Float)
    let mut pop : Array (Array Float) := #[]
    for _ in [0:M] do
      let mut th : Array Float := #[]; for _ in [0:3] do s := next s; th := th.push ((2 * toF s - 1) * pi)
      pop := pop.push th
    for g in [0:args[9]!.toNat!] do
      let mut kids : Array (Array Float × Float) := #[]; let mut born := 0.0; let mut most := 0.0
      for th in pop do
        let (_, _, _, sh) := moment st way cutN cut T long (th.map (· / 18)) eps
        let b := (sh.extract 4 sh.size).foldl (fun (a : Float) (x : Array Float × Float) => a + x.2) 0; born := born + b; if b > most then most := b
        kids := kids ++ sh.extract 4 sh.size
      s := next s; let step := born / M.toFloat; let mut at_ := toF s * step; let mut sum := 0.0; let mut new : Array (Array Float) := #[]
      for (q, e) in kids do
        sum := sum + e
        for _ in [0:M] do if at_ < sum && new.size < M then new := new.push (fold q); at_ := at_ + step
      IO.println s!"breed {g} {born / M.toFloat} most {most} mean shortness {(pop.foldl (fun (a : Float) x => a + how x) 0) / M.toFloat}"; (← IO.getStdout).flush
      pop := new
  else if args[6]! == "kin" then   -- waves by chance: how short each is (the sum of the three sin², 0 to 3), the acts that stay with it, and the acts born, sorted in six classes of the same measure
    let classes := if args.length > 9 then args[9]!.toNat! else 6; let sp := " "
    let mut s : UInt64 := next (next (next (Nat.toUInt64 (88172645463325252 + 7919 * args[7]!.toNat!)))); let how := fun (x : Array Float) => x.foldl (fun (a x : Float) => a + Float.sin (x/2) * Float.sin (x/2)) (0 : Float)
    for _ in [0:args[8]!.toNat!] do
      let mut th : Array Float := #[]; for _ in [0:3] do s := next s; th := th.push ((2 * toF s - 1) * pi)
      if args.length > 10 then   -- a wave of this length (in tenths of a link), direction by chance
        let mut n := 9.0; let mut u : Array Float := #[]
        while n > 1 || n < 0.01 do { u := #[]; for _ in [0:3] do { s := next s; u := u.push (2 * toF s - 1) }; n := u.foldl (fun (a x : Float) => a + x*x) (0 : Float) }
        th := u.map (· * (2.0*pi / (args[10]!.toNat!.toFloat / 10)) / Float.sqrt n)
      let (_, e, _, sh) := moment st way cutN cut T long (th.map (· / 18)) eps
      let own := (sh.extract 0 4).foldl (fun a x => a + x.2) 0
      let cl := (Array.range classes).map fun (i : Nat) => (sh.extract 4 sh.size).foldl (fun (a : Float) (y : Array Float × Float) => if (Float.floor (classes.toFloat / 3 * how y.1)).toUInt64.toNat == i then a + y.2 else a) (0 : Float)
      IO.println s!"kin {how th} {own}{cl.foldl (fun s x => s ++ sp ++ toString x) ""} {e}"; (← IO.getStdout).flush
  else if args[6]! == "life" then   -- the life of one short wave: at each cut it is three times as many links long. own = acts that stay in the wave itself (on or turned round), born = acts in new waves. R = all that are born in its life for each act. Then one of the new ones is picked and its life is followed
    let mut s : UInt64 := next (next (next (Nat.toUInt64 (88172645463325252 + 7919 * args[7]!.toNat!)))); let fold := fun (x : Array Float) => x.map fun x => x - 2*pi * Float.round (x / (2*pi))
    for _ in [0:args[8]!.toNat!] do
      let mut th : Array Float := #[]; for _ in [0:3] do s := next s; th := th.push ((2 * toF s - 1) * pi)
      for g in [0:args[9]!.toNat!] do
        let mut R := 0.0; let mut stay := 1.0; let mut kids : Array (Array Float × Float) := #[]; let mut line := ""; let mut now_ := th
        for _ in [0:2] do
          let (_, _, _, sh) := moment st way cutN cut T long (now_.map (· / 18)) eps
          let own := (sh.extract 0 4).foldl (fun a x => a + x.2) 0; let born := (sh.extract 4 sh.size).foldl (fun a x => a + x.2) 0
          R := R + stay * born; kids := kids ++ (sh.extract 4 sh.size).map fun (q, e) => (q, stay * e); stay := stay * own; now_ := now_.map (· / 3); line := line ++ s!" own {own} born {born};"
        let len : Float := 2.0*pi / Float.sqrt (th[0]!*th[0]! + th[1]!*th[1]! + th[2]!*th[2]!)
        IO.println s!"gen {g} length {len}:{line} R {R}"
        s := next s; let mut r := toF s * R; let mut p := th; let mut found := false
        for (q, e) in kids do if !found then r := r - e; if r ≤ 0 then p := q; found := true
        th := fold p
  else if args[6]! == "walk" then   -- waves by chance, any length. Each goes through cut after cut; what comes out is picked by its share of the acts. Printed: energy and acts beside those before, for each cut
    let mut s : UInt64 := next (next (next (Nat.toUInt64 (88172645463325252 + 7919 * args[7]!.toNat!))))
    for _ in [0:args[8]!.toNat!] do
      let mut th : Array Float := #[]; for _ in [0:3] do s := next s; th := th.push ((2 * toF s - 1) * pi)
      let mut line := ""; let mut weight := 1.0
      for _ in [0:args[9]!.toNat!] do
        let (_, e, g, sh) := moment st way cutN cut T long (th.map (· / 18)) eps
        weight := weight * g; line := line ++ s!"{e} {g} | "
        s := next s; let mut r := toF s * (sh.foldl (fun a x => a + x.2) 0); let mut p := sh[0]!.1; let mut found := false
        for (q, e) in sh do if !found then r := r - e; if r ≤ 0 then p := q; found := true
        th := p.map fun x => x - 2*pi * Float.round (x / (2*pi))
      IO.println s!"{line}{weight}"
  else
    let d := (args[6]!.splitOn ",").toArray.map fun s => (s.toInt!.natAbs.toFloat); let l := Float.sqrt (d[0]!*d[0]!+d[1]!*d[1]!+d[2]!*d[2]!)
    for s in args.drop 7 do let K := 2*pi/(s.toNat!.toFloat/10)/18; IO.println (moment st way cutN cut T long (d.map fun x => K*x/l + 1e-7) eps).1
