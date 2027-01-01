import Std.Data.HashMap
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
def scale (n : Int) (p : P) : P := (n*p.1, n*p.2.1, n*p.2.2)
def fdiv3 (p : P) : P := (p.1.fdiv 3, p.2.1.fdiv 3, p.2.2.fdiv 3)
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
def neg (p : P) : P := (-p.1, -p.2.1, -p.2.2)
def ops : Array (P → P) := Id.run do
  let perms : Array (P → P) := #[fun p => p, fun p => (p.2.1, p.1, p.2.2), fun p => (p.1, p.2.2, p.2.1), fun p => (p.2.2, p.2.1, p.1), fun p => (p.2.1, p.2.2, p.1), fun p => (p.2.2, p.1, p.2.1)]
  let mut o : Array (P → P) := #[]; for a in [(1:Int),-1] do for b in [(1:Int),-1] do for c in [(1:Int),-1] do for q in perms do o := o.push fun p => let r := q p; (a*r.1, b*r.2.1, c*r.2.2)
  return o
/-- the even old step that brings p home -/
def home (p : P) : P := let c := p.2.2.fdiv 3; let b := p.2.1.fdiv 3; let a := p.1.fdiv 3; let a := if (a+b+c) % 2 == 0 then a else a-1; (3*a, 3*b, 3*c)
def lpt (a b : P) : Bool := lt a b
def leL (a b : List P) : Bool := match a, b with | [], _ => true | _, [] => false | x :: r, y :: s => if x == y then leL r s else lt x y
/-- the same for all turns, mirrors and even old steps: first the link or place, then the other -/
def canon (f : List P) (x : List P) : List P := Id.run do
  let mut best : List P := []; let so := fun (l : List P) => (l.toArray.qsort lt).toList
  for o in ops do
    let g := so (f.map o); let t := home g.head!; let k := (g.map (sub · t)) ++ so (x.map fun p => sub (o p) t); if best.isEmpty || !leL best k then best := k
  return best
def det3 (a b c : P) : Int := a.1*(b.2.1*c.2.2 - b.2.2*c.2.1) - a.2.1*(b.1*c.2.2 - b.2.2*c.1) + a.2.2*(b.1*c.2.1 - b.2.1*c.1)
/-- twice the point, as parts of the corners of the old cell -/
def parts (a : Array P) (p2 : P) : Array Int := let e1 := sub a[1]! a[0]!; let e2 := sub a[2]! a[0]!; let e3 := sub a[3]! a[0]!; let v := sub p2 (scale 2 a[0]!); let D := det3 e1 e2 e3; let s := if D < 0 then -1 else 1
  let w1 := det3 v e2 e3; let w2 := det3 e1 v e3; let w3 := det3 e1 e2 v; #[s*(2*D - w1 - w2 - w3), s*w1, s*w2, s*w3]
def olds (q : P) : List (Array P) := let o := fdiv3 q; (List.range 5).flatMap fun i => (List.range 5).flatMap fun j => (List.range 5).flatMap fun k => (cells (add o (Int.ofNat i - 2, Int.ofNat j - 2, Int.ofNat k - 2))).map fun c => c.map (scale 3 ·)
def edges (c : List P) : List L := (c.flatMap fun a => (c.filter fun b => lt a b).map fun b => (a, b))
def isOld (l : L) : Bool := let d := sub l.2 l.1; let n := dot d d; n == 9 || (n == 18 && even l.1)
/-- all old links at an old place -/
def atPlace (v : P) : List L := ((List.range 27).map fun n => (Int.ofNat (n/9) - 1, Int.ofNat (n/3%3) - 1, Int.ofNat (n%3) - 1)).filterMap fun (d : P) => let l := link v (add v (scale 3 d)); if isOld l then some l else none
def dedup {A : Type} [BEq A] (l : List A) : List A := l.foldl (fun m x => if m.contains x then m else m ++ [x]) []
def holds (f : L) : List (Array P) := (olds f.1).filter fun c => (parts c (scale 2 f.1)).all (· ≥ 0) && (parts c (scale 2 f.2)).all (· ≥ 0)
def carrier (f : L) : List P := match holds f with | c :: _ => ((parts c (add f.1 f.2)).zip c).toList.filterMap fun (w, v) => if w > 0 then some v else none | [] => []
def data (what : Nat) (f : L) : List L :=
  let c := carrier f; let d0 := fun (_ : Unit) => edges c; let d1 := fun (_ : Unit) => dedup ((holds f).flatMap fun c => edges c.toList); let d2 := fun (_ : Unit) => dedup (c.flatMap atPlace)
  let d9 := fun (_ : Unit) => let ec := edges c; dedup (d0 () ++ (olds f.1).flatMap fun x => let ex := edges x.toList; if ec.any ex.contains then ex else [])
  -- 1000 and three figures: what a new length in an old link, in an old face, in an old cell goes by
  if what ≥ 100 then (let t := if c.length == 2 then what/100%10 else if c.length == 3 then what/10%10 else what%10; if t == 0 then d0 () else if t == 1 then d1 () else if t == 2 then d2 () else d9 ()) else
  match what with
  | 0 => d0 () | 1 => d1 () | 2 => d2 ()
  | 3 => dedup ((olds f.1).flatMap fun c => if (parts c (scale 2 f.1)).all (· ≥ 0) || (parts c (scale 2 f.2)).all (· ≥ 0) then edges c.toList else [])
  | 4 => if c.length == 2 then d0 () else d1 ()
  | 5 => if c.length == 2 then d2 () else d0 ()
  | 6 => if c.length == 2 then d2 () else d1 ()
  -- 7: as in run 77: f lies in an old cell, or in one that has an old link in common with a place at most one step from f
  | 7 => let near := fun (e : L) => let t := fdiv3 (sub e.2 e.1); [0,1,2,3].any fun i => let s := add e.1 (scale i t); let n1 := fun (p : P) => let q := sub p s; max q.1.natAbs (max q.2.1.natAbs q.2.2.natAbs) ≤ 1; n1 f.1 && n1 f.2
      let all := dedup ((olds f.1).flatMap fun c => edges c.toList); let es := all.filter fun e => [0,1,2,3].any fun i => let s := add e.1 (scale i (fdiv3 (sub e.2 e.1))); let n1 := fun (p : P) => let q := sub p s; (max q.1.natAbs (max q.2.1.natAbs q.2.2.natAbs)) ≤ 1; n1 f.1 && n1 f.2
      let _ := near; dedup (d0 () ++ (olds f.1).flatMap fun c => let ec := edges c.toList; if ec.any es.contains then ec else [])
  -- 8: the lengths of all old cells that touch the smallest thing of f. 9: those of all cells round an old link that f's smallest thing has
  | 8 => dedup ((olds f.1).flatMap fun x => if c.any x.contains then edges x.toList else [])
  | _ => let ec := edges c; dedup (d0 () ++ (olds f.1).flatMap fun x => let ex := edges x.toList; if ec.any ex.contains then ex else [])
/- The cheapest rule in which each new length knows no more than WHAT says.
   cheap.bin ALL WHAT FIT.. / TEST.. : ALL = the rules from who.bin. FIT and TEST = waves, each NX,NY,NZ,AX,AY,AZ,SEED (AX = 99: all waves together). The open numbers are taken so that the squared gaps of the FIT waves, each beside the least there can be, are least in sum. Then the same rule cuts the TEST waves. -/
def main (args : List String) : IO Unit := do
  let what := args[1]!.toNat!; let pi := 3.141592653589793
  let mut ix : Std.HashMap (List P) Nat := {}; let mut vals : Array (Array Float) := #[]
  for l in ((← IO.FS.readFile args[0]!).splitOn "\n").filter (· != "") do
    let w := (l.splitOn " ").filter (· != ""); let n := ((w.take 12).map String.toInt!).toArray
    ix := ix.insert [(n[0]!,n[1]!,n[2]!),(n[3]!,n[4]!,n[5]!),(n[6]!,n[7]!,n[8]!),(n[9]!,n[10]!,n[11]!)] vals.size
    vals := vals.push ((w.drop 12).map fun s => let p := s.splitOn "/"; Float.ofInt p[0]!.toInt! / Float.ofInt p[1]!.toInt!).toArray
  let nb := vals[0]!.size; let fit := (args.drop 2).takeWhile (· != "/"); let test := ((args.drop 2).dropWhile (· != "/")).drop 1
  -- the numbers that a new link uses, for each link up to an even old step
  let mut cache : Std.HashMap L (Array (L × Nat)) := {}
  let mut G : Array (FloatArray × Array FloatArray × Float × Float × String) := #[]   -- gaps of the first rule, of each open number, the least, the old, the name
  let mut miss : Array (FloatArray × Array FloatArray) := #[]
  for st in fit ++ test do
    let g := (st.splitOn ",").map String.toInt! |>.toArray; let N : P := (g[0]!, g[1]!, g[2]!); let A := #[g[3]!, g[4]!, g[5]!]
    let oldN := net N (fun _ => true) (0,0,0) N true; let N3 := scale 3 N; let new_ := net N3 (fun _ => true) (0,0,0) N3 true; let nO := oldN.ls.size; let nN := new_.ls.size
    let rnd := fun (i : Nat) => let x := Float.sin (Float.ofInt g[6]! * 12.9898 + i.toFloat * 78.233) * 43758.5453; x - Float.floor x - 0.5
    let kind := fun (l : L) => 9 * (((l.1.1 + l.1.2.1 + l.1.2.2) % 2).toNat) + ((l.2.1 + 1)*1 + (l.2.2.1+1)*3 + (l.2.2.2+1)*9).toNat
    let Y0 : FloatArray := ⟨(Array.range nO).map fun q => let l := oldN.ls[q]!; if A[0]! == 99 then rnd q else let m := add (add l.1 l.1) l.2; let a := pi * (Float.ofInt (A[0]!*m.1)/Float.ofInt N.1 + Float.ofInt (A[1]!*m.2.1)/Float.ofInt N.2.1 + Float.ofInt (A[2]!*m.2.2)/Float.ofInt N.2.2); rnd (2*kind l) * Float.cos a + rnd (2*kind l + 1) * Float.sin a⟩
    let FO := chol oldN.law nO; let Y := axpy Y0 (-1) (mulT oldN.law nO (solve FO (mul oldN.law Y0))); let gO := mul oldN.G Y
    let oldAt := fun (j : L) => let (a, b) := link (fdiv3 j.1) (fdiv3 j.2); 9 * Y.get! ((oldN.ix.get? ((a.1 % N.1, a.2.1 % N.2.1, a.2.2 % N.2.2), sub b a)).getD 0)
    let mut y : Array FloatArray := Array.mkArray nb (zeros nN)
    for m in [0:nN] do
      let (a, e) := new_.ls[m]!; let t := home a; let f0 : L := (sub a t, add (sub a t) e)
      let u ← match cache.get? f0 with | some u => pure u | none => do { let u := ((data what f0).filterMap fun j => (ix.get? (canon [f0.1, f0.2] [j.1, j.2])).map fun i => (j, i)).toArray; cache := cache.insert f0 u; pure u }
      let mut s : Array Float := Array.mkArray nb 0
      for (j, i) in u do { let x := oldAt (add j.1 t, add j.2 t); let v := vals[i]!; for b in [0:nb] do { let z := v[b]!; if z != 0 then s := s.set! b (s[b]! + z * x) } }
      for b in [0:nb] do let z := s[b]!; if z != 0 then y := y.modify b fun w => w.set! m z
    let wrap := fun (p : P) => (p.1 % N3.1, p.2.1 % N3.2.1, p.2.2 % N3.2.2); let at_ := fun (a e : P) => let (x, y) := link a (add a e); (new_.ix.get? (wrap x, sub y x)).getD 9999999
    let mut sums : S := #[]; for m in [0:nO] do { let (a, e) := oldN.ls[m]!; sums := sums.push (#[0,1,2].map fun (i : Int) => (at_ (add (scale 3 a) (scale i e)) e, 1.0)) }
    let want : FloatArray := ⟨(Array.range nO).map fun m => 3 * Y.get! m⟩
    let (_, best, _) := leastOf new_.G (zeros new_.G.size) (new_.law ++ sums) ⟨Array.mkArray new_.law.size 0 ++ want.data⟩ nN 1500
    let lw := new_.law ++ sums; miss := miss.push (axpy (mul lw y[0]!) (-1) ⟨Array.mkArray new_.law.size 0 ++ want.data⟩, (y.extract 1 nb).map (mul lw ·)); G := G.push (mul new_.G y[0]!, (y.extract 1 nb).map (mul new_.G ·), best, dotF gO gO, st)
  -- least squares by columns made upright
  let nf := fit.length; let len := (List.range nf).foldl (fun s i => s + (G[i]!).1.size) 0
  let join := fun (pick : Nat → FloatArray) => (⟨(Array.range nf).foldl (fun (a : Array Float) i => let w := 1 / Float.sqrt (G[i]!).2.2.1; a ++ (pick i).data.map (· * w)) #[]⟩ : FloatArray)
  let _ := len; let mut r := join fun i => (G[i]!).1; let mut z : Array Float := Array.mkArray (nb-1) 0; let mut Q := #[0]; Q := #[]
  -- the longest column that is left goes first; near copies of those taken are left out
  let mut cs : Array (FloatArray × Array Float) := (Array.range (nb-1)).map fun b => (join fun i => (G[i]!).2.1[b]!, (Array.mkArray (nb-1) 0.0).set! b 1.0)
  let mut big := 0.0
  for _ in [0:nb-1] do
    let mut m := 0.0; let mut p := 0; for b in [0:cs.size] do { let n := dotF cs[b]!.1 cs[b]!.1; if n > m then m := n; p := b }
    let n := Float.sqrt m; if big == 0 then big := n
    if n < 1e-7 * big || n == 0 then break
    let (c, h) := cs[p]!; let c := axpy (zeros c.size) (1/n) c; let h := h.map (· / n); Q := Q.push p
    let s := dotF c r; r := axpy r (-s) c; z := Array.zipWith z h fun x y => x - s*y
    for b in [0:cs.size] do
      let (d, k) := cs[b]!; cs := cs.set! b (⟨#[]⟩, #[]); if b == p then cs := cs.set! b (zeros d.size, k) else { let s := dotF c d; cs := cs.set! b (axpy d (-s) c, Array.zipWith k h fun x y => x - s*y) }
  IO.println s!"{nb-1} open numbers, {Q.size} of them change the gaps; the greatest taken is {z.foldl (fun (a : Float) x => max a x.abs) 0}"
  for i in [0:G.size] do
    let (g0, gs, best, old, nm) := G[i]!; let mut e := g0; for b in [0:nb-1] do { if z[b]! != 0 then e := axpy e z[b]! gs[b]! }
    let mut d := (miss[i]!).1; for b in [0:nb-1] do { if z[b]! != 0 then d := axpy d z[b]! (miss[i]!).2[b]! }
    IO.println s!"{if i < nf then "fit " else "test"} {nm}: law and thirds missed by {Float.sqrt (dotF d d)*1e9}e-9; squared gaps old {old}, by the rule {dotF e e}, least {best}: rule / least = {dotF e e / best}"
