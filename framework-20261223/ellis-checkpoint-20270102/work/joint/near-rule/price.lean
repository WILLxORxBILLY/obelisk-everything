import Std.Data.HashMap
/- One patch for one old link, in fractions, no rounding.
   The fine net: whole-number places, each unit cube in five cells (the cell in the middle on its four even corners). The old net: the same, three times as large.
   Unknown: y(f) = the change of the SQUARE of the length of each fine link f inside a box. The law at a place: sum over its links of length x gap. In y it has only fractions in it:
   for the link e of a cell with the corners i, j | k, l, and a = j - i, u = k - i, v = l - i :  length x d(angle) = - (dN - N/2 (dP1/P1 + dP2/P2)) / |det|,
   N = aa.uv - av.au, P1 = aa.uu - au.au, P2 = aa.vv - av.av, all from squares of lengths.
   Asked: law(y) = -2 at the two new places on the old link, +2 at its two ends, 0 at all other places; and the sum of y over the three thirds of every old link is 0.
   patch.bin DX DY DZ PAR ACROSS ALONG OUT SUMS : the old link from (3 PAR,0,0) in the direction (DX,DY,DZ), box = all places at most ACROSS fine steps beside it and ALONG beyond it. SUMS 0 = old sums left free -/
/-- fractions -/
structure Rat where
  num : Int
  den : Nat
deriving BEq, Inhabited
def mkRat (n : Int) (d : Nat) : Rat := let g := Nat.gcd n.natAbs d; if g == 0 then ⟨0, 1⟩ else ⟨n / (g : Int), d / g⟩
instance : Coe Int Rat := ⟨fun n => ⟨n, 1⟩⟩
instance (n : Nat) : OfNat Rat n := ⟨⟨n, 1⟩⟩
instance : Inhabited Rat := ⟨0⟩
instance : Add Rat := ⟨fun a b => mkRat (a.num * b.den + b.num * a.den) (a.den * b.den)⟩
instance : Sub Rat := ⟨fun a b => mkRat (a.num * b.den - b.num * a.den) (a.den * b.den)⟩
instance : Mul Rat := ⟨fun a b => mkRat (a.num * b.num) (a.den * b.den)⟩
instance : Div Rat := ⟨fun a b => if b.num < 0 then mkRat (-(a.num * b.den)) (a.den * b.num.natAbs) else mkRat (a.num * b.den) (a.den * b.num.natAbs)⟩
abbrev P := Int × Int × Int
abbrev L := P × P
def add (a b : P) : P := (a.1+b.1, a.2.1+b.2.1, a.2.2+b.2.2)
def sub (a b : P) : P := (a.1-b.1, a.2.1-b.2.1, a.2.2-b.2.2)
def dot (a b : P) : Int := a.1*b.1 + a.2.1*b.2.1 + a.2.2*b.2.2
def even (a : P) : Bool := (a.1 + a.2.1 + a.2.2) % 2 == 0
def lt (a b : P) : Bool := a.1 < b.1 || (a.1 == b.1 && (a.2.1 < b.2.1 || (a.2.1 == b.2.1 && a.2.2 < b.2.2)))
def link (a b : P) : L := if lt a b then (a, b) else (b, a)
def corners : List P := [(0,0,0),(1,0,0),(0,1,0),(0,0,1),(1,1,0),(1,0,1),(0,1,1),(1,1,1)]
/-- the five cells of the unit cube with the least corner o -/
def cells (o : P) : List (Array P) :=
  let c := corners.map (add o ·); let ev := c.filter even; let od := c.filter (! even ·)
  ev.toArray :: od.map fun p => (p :: ev.filter fun q => dot (sub q p) (sub q p) == 1).toArray
def prs : Array (Nat × Nat) := #[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
/-- - length x d(angle at e) / d(square of f), for the six links of a cell: what the cell adds to length x gap -/
def table (c : Array P) : Array Rat := Id.run do
  let s := prs.map fun (i, j) => dot (sub c[i]! c[j]!) (sub c[i]! c[j]!)
  let ix := fun (i j : Nat) => (prs.findIdx? (· == (min i j, max i j))).getD 9
  let mut out : Array Rat := #[]
  for (i, j) in prs do
    let r := (List.range 4).filter fun x => x != i && x != j; let k := r[0]!; let l := r[1]!
    -- squares -> products, and their changes with the square f
    let q := fun (g : Nat → Rat) => let aa := g (ix i j); let uu := g (ix i k); let vv := g (ix i l)
      (aa, uu, vv, (aa + uu - g (ix j k))/2, (aa + vv - g (ix j l))/2, (uu + vv - g (ix k l))/2)
    let (aa, uu, vv, au, av, uv) := q fun n => ((s[n]! : Int) : Rat)
    let N := aa*uv - av*au; let P1 := aa*uu - au*au; let P2 := aa*vv - av*av
    let a := sub c[j]! c[i]!; let u := sub c[k]! c[i]!; let v := sub c[l]! c[i]!
    let det := a.1*(u.2.1*v.2.2 - u.2.2*v.2.1) - a.2.1*(u.1*v.2.2 - u.2.2*v.1) + a.2.2*(u.1*v.2.1 - u.2.1*v.1)
    for f in [0:6] do
      let (daa, duu, dvv, dau, dav, duv) := q fun n => if n == f then 1 else 0
      let dN := daa*uv + aa*duv - dav*au - av*dau; let dP1 := daa*uu + aa*duu - 2*au*dau; let dP2 := daa*vv + aa*dvv - 2*av*dav
      out := out.push ((dN - N/2*(dP1/P1 + dP2/P2)) / (((Int.natAbs det : Nat) : Int) : Rat))
  return out
/- rule.bin DIR : the whole near rule, in true fractions.
   Old squares Y (one old link changed by 1, all others 0) -> new squares: what the flat old cells tell, and for each old link 1/3 of its (length x gap) times its patch.
   Asked at every new-net place: the new law = the old law at an old place, 0 at a new place. Also: the thirds keep the old length. And the table against true angles, by small steps. -/
def scale (n : Int) (p : P) : P := (n*p.1, n*p.2.1, n*p.2.2)
def fdiv3 (p : P) : P := (p.1.fdiv 3, p.2.1.fdiv 3, p.2.2.fdiv 3)
/- price.bin REACH NX NY NZ AX AY AZ SEED : what nearness costs, for the join "an old length is the sum of its three thirds".
   Each old link mends itself with the least sum of squared gaps, using only new links with both ends at most REACH new steps (in each direction) from a place on the old link.
   Then a wave that fits AX, AY, AZ times in a round old net of NX x NY x NZ places (numbers by SEED, made to meet the old law) is cut; its squared gaps after the cut beside the least there can be. -/
def toFl (x : Rat) : Float := Float.ofInt x.num / x.den.toFloat
def cubes (p : P) (r : Nat) : List P := (List.range (2*r)).flatMap fun i => (List.range (2*r)).flatMap fun j => (List.range (2*r)).map fun k => add p (Int.ofNat i - r, Int.ofNat j - r, Int.ofNat k - r)
abbrev S := Array (Array (Nat × Float))   -- rows
def FA := FloatArray
def zeros (n : Nat) : FloatArray := ⟨Array.mkArray n 0⟩
def mul (A : S) (x : FloatArray) : FloatArray := ⟨A.map fun r => r.foldl (fun (s : Float) (j, a) => s + a * x.get! j) 0⟩
def mulT (A : S) (n : Nat) (x : FloatArray) : FloatArray := Id.run do { let mut y := zeros n; for i in [0:A.size] do { let c := x.get! i; if c != 0 then for (j, a) in A[i]! do y := y.set! j (y.get! j + c*a) }; return y }
def dotF (x y : FloatArray) : Float := Id.run do { let mut s := 0.0; for i in [0:x.size] do { s := s + x.get! i * y.get! i }; return s }
def axpy (x : FloatArray) (c : Float) (y : FloatArray) : FloatArray := Id.run do { let mut x := x; for i in [0:x.size] do { x := x.set! i (x.get! i + c * y.get! i) }; return x }
/-- rows that lean on others are left out; returns the lower triangle -/
def chol (C : S) (n : Nat) : Array FloatArray × Array Bool := Id.run do
  let m := C.size; let mut cols : Array (Array (Nat × Float)) := Array.mkArray n #[]
  for i in [0:m] do for (j, a) in C[i]! do cols := cols.modify j (·.push (i, a))
  let mut T : Array FloatArray := #[]; let mut ok : Array Bool := #[]
  for i in [0:m] do
    let mut r := zeros (i+1); for (j, a) in C[i]! do for (k, b) in cols[j]! do if k ≤ i then r := r.set! k (r.get! k + a*b)
    let d := r.get! i
    for k in [0:i] do
      if ok[k]! then
        let t := T[k]!; let mut s := r.get! k; for l in [0:k] do s := s - r.get! l * t.get! l
        r := r.set! k (s / t.get! k)
      else r := r.set! k 0
    let mut s := d; for l in [0:i] do s := s - r.get! l * r.get! l
    if s > 1e-9 * d && d > 0 then T := T.push (r.set! i (Float.sqrt s)); ok := ok.push true else T := T.push (zeros (i+1)); ok := ok.push false
  return (T, ok)
def solve (F : Array FloatArray × Array Bool) (b : FloatArray) : FloatArray := Id.run do
  let (T, ok) := F; let m := T.size; let mut y := zeros m
  for i in [0:m] do if ok[i]! then let t := T[i]!; let mut s := b.get! i; for l in [0:i] do { s := s - t.get! l * y.get! l }; y := y.set! i (s / t.get! i)
  for i' in [0:m] do let i := m-1-i'; if ok[i]! then { let t := T[i]!; let v := y.get! i / t.get! i; y := y.set! i v; for l in [0:i] do y := y.set! l (y.get! l - t.get! l * v) }
  return y
/-- the least |g + G y|^2 with C y = b -/
def leastOf (G : S) (g : FloatArray) (C : S) (b : FloatArray) (n : Nat) (steps : Nat) : FloatArray × Float × Float := Id.run do
  let F := chol C n; let proj := fun (v : FloatArray) => axpy v (-1) (mulT C n (solve F (mul C v)))
  let mut y := mulT C n (solve F b); let miss := Float.sqrt (let d := axpy (mul C y) (-1) b; dotF d d)
  let mut r := proj (mulT G n (axpy (axpy (zeros g.size) (-1) g) (-1) (mul G y))); let mut p := r; let mut rho := dotF r r; let r0 := rho
  for _ in [0:steps] do
    if rho ≤ 1e-22 * r0 || rho == 0 then break
    let q := mul G p; let a := rho / dotF q q; y := axpy y a p; r := axpy r (-a) (proj (mulT G n q)); r := proj r
    let n := dotF r r; p := axpy r (n/rho) p; rho := n
  let e := axpy (mul G y) 1 g; return (y, dotF e e, miss)
/-- a net of cubes with side 1, round after the sizes N. Links are named by where they start and their direction. Gives the links, and for each the row of its gap in the squares -/
structure Net where
  ix : Std.HashMap L Nat
  ls : Array L
  G : S
  law : S
  pl : Std.HashMap P Nat
def net (N : P) (use : L → Bool) (org : P) (size : P) (rnd : Bool) : Net := Id.run do
  let wrap := fun (p : P) => if rnd then (p.1 % N.1, p.2.1 % N.2.1, p.2.2 % N.2.2) else p
  let name := fun (a b : P) => let (a, b) := link a b; ((wrap a, sub b a) : L)
  let mut ix : Std.HashMap L Nat := {}; let mut ls : Array L := #[]; let mut gi : Std.HashMap L Nat := {}; let mut gs : Array (L × Std.HashMap Nat Float) := #[]
  for i in [0:size.1.toNat] do for j in [0:size.2.1.toNat] do for k in [0:size.2.2.toNat] do for c in cells (add org (Int.ofNat i, Int.ofNat j, Int.ofNat k)) do
    let id := prs.map fun (i, j) => name c[i]! c[j]!; let u := id.map use
    if u.any (·) then
      let t := table c
      for f in [0:6] do if u[f]! && !ix.contains id[f]! then ix := ix.insert id[f]! ls.size; ls := ls.push id[f]!
      for e in [0:6] do
        if !gi.contains id[e]! then gi := gi.insert id[e]! gs.size; gs := gs.push (id[e]!, {})
        let ro := (gi.get? id[e]!).getD 0; let len := Float.sqrt (Float.ofInt (dot id[e]!.2 id[e]!.2))
        for f in [0:6] do if u[f]! then { let m := (ix.get? id[f]!).getD 0; let x := toFl t[e*6+f]! / len; gs := gs.modify ro fun (l, h) => (l, h.insert m ((h.get? m).getD 0 + x)) }
  let mut pl : Std.HashMap P Nat := {}; let mut law : Array (Std.HashMap Nat Float) := #[]
  for (l, h) in gs do let len := Float.sqrt (Float.ofInt (dot l.2 l.2)); for p in [l.1, wrap (add l.1 l.2)] do
    if !pl.contains p then pl := pl.insert p law.size; law := law.push {}
    law := law.modify ((pl.get? p).getD 0) fun m => h.fold (fun m j x => m.insert j ((m.get? j).getD 0 + len * x)) m
  let rowsOf := fun (h : Std.HashMap Nat Float) => (h.toArray.filter fun (_, x) => x.abs > 1e-12)
  -- gaps in the order of the links of the net when all are used; links that do not change themselves come after
  let ord := (Array.range gs.size).qsort fun a b => let f := fun i => (ix.get? gs[i]!.1).getD (1000000 + i); f a < f b
  return ⟨ix, ls, ord.map fun i => rowsOf gs[i]!.2, law.map rowsOf, pl⟩
def main (args : List String) : IO Unit := do
  let g := fun (i : Nat) => args[i]!.toInt!; let reach := g 0; let N : P := (g 1, g 2, g 3); let A := #[g 4, g 5, g 6]; let pi := 3.141592653589793
  let n1 := fun (v : P) => max v.1.natAbs (max v.2.1.natAbs v.2.2.natAbs)
  -- two kinds of old link, from (0,0,0) to (3,0,0) and to (3,3,0): the least way to mend each
  let mut base : Array (P × List (L × Float)) := #[]
  for d in ([(1,0,0), (1,1,0)] : List P) do
    let sp := [0,1,2,3].map fun i => scale i d; let ok := fun (p : P) => sp.any fun s => (n1 (sub p s) : Int) ≤ reach
    let M := net (1,1,1) (fun l => ok l.1 && ok (add l.1 l.2)) (-reach-1, -reach-1, -reach-1) (2*reach+5, 2*reach+5, 2*reach+5) false
    let n := M.ls.size; let mut C := M.law; let mut b := zeros C.size
    for (s, x) in sp.zip [2.0, -2.0, -2.0, 2.0] do b := b.set! ((M.pl.get? s).getD 0) x
    let mut sums : Std.HashMap L (Array (Nat × Float)) := {}
    for m in [0:n] do let (a, e) := M.ls[m]!; for s in [0,1,2] do let p := sub a (scale s e); if scale 3 (fdiv3 p) == p then { let k : L := (p, e); sums := sums.insert k (((sums.get? k).getD #[]).push (m, 1)) }
    for (_, r) in sums.toList do C := C.push r
    let b' : FloatArray := ⟨b.data ++ Array.mkArray (C.size - b.size) 0⟩
    -- told: each third carries the load 1, so it has the gap 1 / its length
    let len := Float.sqrt (Float.ofInt (dot d d)); let mut g0 := zeros M.G.size
    for i in [0,1,2] do g0 := g0.set! ((M.ix.get? (scale i d, d)).getD 0) (1/len)
    let (y, e, miss) := leastOf M.G g0 C b' n 1500
    IO.println s!"reach {reach}, old link along {d}: {n} new links may change, {C.size} conditions, not met {miss*1e9}e-9; squared gaps {e} (with the link's own bend alone {3/(len*len)})"
    base := base.push (d, (List.range n).filterMap fun m => let x := y.get! m; if x.abs > 1e-13 then some (M.ls[m]!, x) else none)
  -- the round nets
  let oldN := net N (fun _ => true) (0,0,0) N true; let N3 := scale 3 N; let new_ := net N3 (fun _ => true) (0,0,0) N3 true; let nO := oldN.ls.size; let nN := new_.ls.size
  let wrap := fun (p : P) => (p.1 % N3.1, p.2.1 % N3.2.1, p.2.2 % N3.2.2); let at_ := fun (a e : P) => let (x, y) := link a (add a e); (new_.ix.get? (wrap x, sub y x)).getD 9999999
  let rnd := fun (i : Nat) => let x := Float.sin (Float.ofInt (g 7) * 12.9898 + i.toFloat * 78.233) * 43758.5453; x - Float.floor x - 0.5
  let kind := fun (l : L) => 9 * (((l.1.1 + l.1.2.1 + l.1.2.2) % 2).toNat) + ((l.2.1 + 1)*1 + (l.2.2.1+1)*3 + (l.2.2.2+1)*9).toNat
  let Y0 : FloatArray := ⟨oldN.ls.map fun l => let m := add (add l.1 l.1) l.2; let a := pi * (Float.ofInt (A[0]!*m.1)/Float.ofInt N.1 + Float.ofInt (A[1]!*m.2.1)/Float.ofInt N.2.1 + Float.ofInt (A[2]!*m.2.2)/Float.ofInt N.2.2); rnd (2*kind l) * Float.cos a + rnd (2*kind l + 1) * Float.sin a⟩
  let FO := chol oldN.law nO; let Y := axpy Y0 (-1) (mulT oldN.law nO (solve FO (mul oldN.law Y0)))
  let gO := mul oldN.G Y   -- gaps of the old net with sides 1, squares Y; the true old net is 3 times as large: squares 9 Y
  let mut y := zeros nN
  -- told
  let prs3 := prs
  for i in [0:N.1.toNat] do for j in [0:N.2.1.toNat] do for k in [0:N.2.2.toNat] do
    let co : P := (i, j, k)
    for c in cells co do
      let a := c.map (scale 3 ·); let e1 := sub a[1]! a[0]!; let e2 := sub a[2]! a[0]!; let e3 := sub a[3]! a[0]!
      let det3 := fun (a b c : P) => a.1*(b.2.1*c.2.2 - b.2.2*c.2.1) - a.2.1*(b.1*c.2.2 - b.2.2*c.1) + a.2.2*(b.1*c.2.1 - b.2.1*c.1)
      let D := det3 e1 e2 e3; let parts := fun (v : P) => let w1 := det3 v e2 e3; let w2 := det3 e1 v e3; let w3 := det3 e1 e2 v; #[D - w1 - w2 - w3, w1, w2, w3]
      let val := prs3.map fun (i, j) => let (x, z) := link c[i]! c[j]!; Y.get! ((oldN.ix.get? ((x.1 % N.1, x.2.1 % N.2.1, x.2.2 % N.2.2), sub z x)).getD 0)
      for fo in cubes (add (scale 3 co) (1,1,1)) 2 do for fc in cells fo do for (i, j) in prs do
        let w1 := parts (sub fc[i]! a[0]!); let w2 := parts (sub fc[j]! a[0]!)
        if w1.all (fun x => x * D ≥ 0) && w2.all (fun x => x * D ≥ 0) then
          let w := Array.zipWith w2 w1 (· - ·); let mut x := 0.0; for n in [0:6] do { let (i, j) := prs[n]!; x := x - Float.ofInt (w[i]!*w[j]!) * val[n]! }
          y := y.set! (at_ fc[i]! (sub fc[j]! fc[i]!)) (9 * x / Float.ofInt (D*D))
  let told := y
  -- each old link mends itself. The load of a third = length x gap = its old (length x gap, in the net with sides 1). Turn and mirror the two kinds to fit
  for m in [0:nO] do
    let (a, e) := oldN.ls[m]!; let len := Float.sqrt (Float.ofInt (dot e e)); let load := len * gO.get! m
    let ev := even a; let nz := (e.1.natAbs + e.2.1.natAbs + e.2.2.natAbs)
    -- start at an even place: an odd start is an even start seen from the other end
    let (s, d) := if ev then (a, e) else (add a e, sub (0,0,0) e); let s3 := scale 3 s
    let perm : P → P := if nz == 1 then (if d.1 != 0 then fun p => (d.1*p.1, p.2.1, p.2.2) else if d.2.1 != 0 then fun p => (p.2.1, d.2.1*p.1, p.2.2) else fun p => (p.2.2, p.2.1, d.2.2*p.1))
      else (if d.2.2 == 0 then fun p => (d.1*p.1, d.2.1*p.2.1, p.2.2) else if d.2.1 == 0 then fun p => (d.1*p.1, p.2.2, d.2.2*p.2.1) else fun p => (p.2.2, d.2.1*p.1, d.2.2*p.2.1))
    for ((p, q), x) in base[nz-1]!.2 do let i := at_ (add s3 (perm p)) (perm q); y := y.set! i (y.get! i + load * x)
  let nrm := fun (v : FloatArray) => Float.sqrt (dotF v v); let gap2 := fun (y : FloatArray) => let e := mul new_.G y; dotF e e
  -- the old thirds stay: rows
  let mut sums : S := #[]; for m in [0:nO] do { let (a, e) := oldN.ls[m]!; sums := sums.push (#[0,1,2].map fun (i : Int) => (at_ (add (scale 3 a) (scale i e)) e, 1.0)) }
  let want : FloatArray := ⟨(Array.range nO).map fun m => 3 * Y.get! m⟩
  let lawT := nrm (mul new_.law told); let lawN := nrm (mul new_.law y); let sumN := nrm (axpy (mul sums y) (-1) want)
  let C := new_.law ++ sums; let b : FloatArray := ⟨Array.mkArray new_.law.size 0 ++ want.data⟩
  let (_, best, miss) := leastOf new_.G (zeros new_.G.size) C b nN 1500
  IO.println s!"wave {A} in {N}: the new law is missed by {lawT} as told, by {lawN*1e9}e-9 when mended, the thirds by {sumN*1e9}e-9. Squared gaps: old {dotF gO gO}, told {gap2 told}, near {gap2 y}, least {best} (not met {miss*1e9}e-9); near / least = {gap2 y / best}"
