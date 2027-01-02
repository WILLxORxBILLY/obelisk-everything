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
/- An old net that meets the old law everywhere, in which nothing that stands at either end of a link is changed, and yet that link has a bend. In whole numbers.
   blind.bin DX DY DZ R OUT : the link from (0,0,0) to (DX,DY,DZ); only old links with both ends within R of it may change. The smallest set that the elimination finds, links near by first -/
def pm : Nat := 2305843009213693951
partial def powm (b e : Nat) : Nat := if e == 0 then 1 else let h := powm (b*b % pm) (e/2); if e % 2 == 1 then h*b % pm else h
def toM (x : Rat) : Nat := (((x.num % (pm : Int)).toNat) * powm (x.den % pm) (pm-2)) % pm
partial def back (x : Nat) : Rat := go (pm : Int) (x : Int) 0 1
where go (r0 r1 t0 t1 : Int) : Rat := if r1.natAbs < 1073741824 then mkRat (if t1 < 0 then -r1 else r1) t1.natAbs else let q := r0 / r1; go r1 (r0 - q*r1) t1 (t0 - q*t1)
def main (args : List String) : IO Unit := do
  let g := fun i => args[i]!.toInt!; let d : P := (g 0, g 1, g 2); let R := g 3; let e : L := link (0,0,0) d
  let inB := fun (p : P) => max (max (-p.1) (p.1 - d.1)) (max (max (-p.2.1) (p.2.1 - d.2.1)) (max (-p.2.2) (p.2.2 - d.2.2))) ≤ R
  let held := fun (l : L) => l.1 == (0,0,0) || l.2 == (0,0,0) || l.1 == d || l.2 == d
  let mut col : Std.HashMap L Nat := {}; let mut cols : Array L := #[]; let mut row : Std.HashMap P Nat := {}; let mut A : Array (Std.HashMap Nat Rat) := #[]; let mut ng := 1   -- row 0 = the bend of e, times its length
  let n := (2*R + 5).toNat
  for i in [0:n] do for j in [0:n] do for k in [0:n] do for c in cells (Int.ofNat i - R - 2, Int.ofNat j - R - 2, Int.ofNat k - R - 2) do
    let id := prs.map fun (i, j) => link c[i]! c[j]!; let t := table c
    for f in [0:6] do let y := id[f]!; if inB y.1 && inB y.2 && !held y then
      if !col.contains y then col := col.insert y cols.size; cols := cols.push y; A := A.push {}
      let m := (col.get? y).getD 0
      for a in [0:6] do
        let x := t[a*6+f]!; if id[a]! == e then A := A.modify m fun h => h.insert 0 ((h.get? 0).getD 0 + x)
        for p in [id[a]!.1, id[a]!.2] do { if !row.contains p then { row := row.insert p ng; ng := ng + 1 }; let r := (row.get? p).getD 0; A := A.modify m fun h => h.insert r ((h.get? r).getD 0 + x) }
  let Rn := ng; let C := cols.size
  let far := fun (f : L) => let m := sub (add f.1 f.2) d; dot m m; let order := (Array.range C).qsort fun a b => far cols[a]! < far cols[b]! || (far cols[a]! == far cols[b]! && a < b)
  let mut piv : Array (Nat × Array (Nat × Nat) × Nat × Array Nat) := #[]
  let red := fun (v : Array Nat) (piv : Array (Nat × Array (Nat × Nat) × Nat × Array Nat)) => Id.run do { let mut v := v; let mut w : Array Nat := #[]; for (r, c, _, _) in piv do { let x := v[r]!; w := w.push x; if x != 0 then for (i, z) in c do v := v.modify i fun t => (t + (pm - x) * z) % pm }; return (v, w) }
  let b := (Array.mkArray Rn 0).set! 0 1
  for m in order do
    let mut v : Array Nat := Array.mkArray Rn 0; for (r, x) in A[m]!.toList do v := v.set! r (toM x)
    let (v2, w) := red v piv
    -- the law rows first, the bend last
    match ((List.range Rn).drop 1 ++ [0]).find? fun i => v2[i]! != 0 with
    | none => pure ()
    | some r => let inv := powm v2[r]! (pm-2); piv := piv.push (r, ((Array.range Rn).filter fun i => v2[i]! != 0).map fun i => (i, v2[i]! * inv % pm), m, w.push v2[r]!); if r == 0 then break
  let (left, w) := red b piv
  if left.any (· != 0) then IO.println s!"{d}: none within {R} ({C} links)"; return
  let mut y : Array Nat := Array.mkArray piv.size 0; let mut w := w
  for i in [0:piv.size] do { let n := piv.size - 1 - i; let (_, _, _, k) := piv[n]!; let z := w[n]! * powm k[n]! (pm-2) % pm; y := y.set! n z; if z != 0 then for j in [0:n] do w := w.modify j fun t => (t + (pm - z) * k[j]!) % pm }
  let sol := ((Array.range piv.size).filter fun n => y[n]! != 0).map fun n => ((piv[n]!).2.2.1, back y[n]!)
  let mut res : Array Rat := Array.mkArray Rn 0; for (m, x) in sol do for (r, z) in A[m]!.toList do res := res.modify r (· + x*z)
  let den := sol.foldl (fun (s : Nat) (_, x) => Nat.lcm s x.den) 1; let big := sol.foldl (fun (s : Nat) (_, x) => max s (x * ((den : Int) : Rat)).num.natAbs) 0
  IO.println s!"{d}: within {R}: {sol.size} old links changed, common denominator {den}, greatest number {big}; true fractions: bend {(res[0]!).num}/{(res[0]!).den}, law missed at {((List.range Rn).filter fun i => i > 0 && (res[i]!).num != 0).length} of {Rn-1} places"
  IO.FS.writeFile args[4]! (sol.foldl (fun (s : String) (m, x) => let (a, b) := cols[m]!; s ++ s!"{a.1} {a.2.1} {a.2.2} {b.1} {b.2.1} {b.2.2} {(x * ((den : Int) : Rat)).num}\n") "")
