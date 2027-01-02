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
def pm : Nat := 2305843009213693951   -- 2^61 - 1
partial def powm (b e : Nat) : Nat := if e == 0 then 1 else let h := powm (b*b % pm) (e/2); if e % 2 == 1 then h*b % pm else h
def toM (x : Rat) : Nat := (((x.num % (pm : Int)).toNat) * powm (x.den % pm) (pm-2)) % pm
/-- the fraction with small numbers that leaves x -/
partial def back (x : Nat) : Rat := go (pm : Int) (x : Int) 0 1
where go (r0 r1 t0 t1 : Int) : Rat := if r1.natAbs < 1073741824 then mkRat (if t1 < 0 then -r1 else r1) t1.natAbs else let q := r0 / r1; go r1 (r0 - q*r1) t1 (t0 - q*t1)
def main (args : List String) : IO Unit := do
  let g := fun (i : Nat) => args[i]!.toInt!; let d : P := (g 0, g 1, g 2); let o : P := (3 * g 3, 0, 0); let across := g 4; let along := g 5; let out := args[6]!; let sums := args[7]! != "0"
  let th := [0,1,2,3].map fun (i : Int) => add o (i*d.1, i*d.2.1, i*d.2.2)
  let lo : P := (o.1 + min 0 (3*d.1) - (if d.1 != 0 then along else across), min 0 (3*d.2.1) - (if d.2.1 != 0 then along else across), min 0 (3*d.2.2) - (if d.2.2 != 0 then along else across))
  let hi : P := (o.1 + max 0 (3*d.1) + (if d.1 != 0 then along else across), max 0 (3*d.2.1) + (if d.2.1 != 0 then along else across), max 0 (3*d.2.2) + (if d.2.2 != 0 then along else across))
  let inB := fun (p : P) => lo.1 ≤ p.1 && p.1 ≤ hi.1 && lo.2.1 ≤ p.2.1 && p.2.1 ≤ hi.2.1 && lo.2.2 ≤ p.2.2 && p.2.2 ≤ hi.2.2
  -- rows: places; columns: links inside. A[col] = list of (row, number)
  let mut col : Std.HashMap L Nat := {}; let mut cols : Array L := #[]; let mut row : Std.HashMap P Nat := {}; let mut rows : Array P := #[]; let mut A : Array (Std.HashMap Nat Rat) := #[]
  for i in [0:(hi.1-lo.1+3).toNat] do for j in [0:(hi.2.1-lo.2.1+3).toNat] do for k in [0:(hi.2.2-lo.2.2+3).toNat] do
    for c in cells (lo.1-1+i, lo.2.1-1+j, lo.2.2-1+k) do
      let id := prs.map fun (i, j) => link c[i]! c[j]!
      if id.any fun f => inB f.1 && inB f.2 then
        let t := table c
        for f in [0:6] do let y := id[f]!; if inB y.1 && inB y.2 then
          if !col.contains y then col := col.insert y cols.size; cols := cols.push y; A := A.push {}
          let m := (col.get? y).getD 0
          for e in [0:6] do for p in [id[e]!.1, id[e]!.2] do
            if !row.contains p then row := row.insert p rows.size; rows := rows.push p
            let r := (row.get? p).getD 0; let x := t[e*6+f]!; A := A.modify m fun h => h.insert r ((h.get? r).getD 0 + x)
  let law := rows.size; let mut R := law
  -- the thirds of old links: both ends of the old link are old places
  if sums then
    let mut sumRow : Std.HashMap L Nat := {}
    for m in [0:cols.size] do
      let (a, b) := cols[m]!; let e := sub b a; let three := fun (x : Int) => x % 3 == 0
      for s in [0,1,2] do
        let p : P := (a.1 - s*e.1, a.2.1 - s*e.2.1, a.2.2 - s*e.2.2)
        if three p.1 && three p.2.1 && three p.2.2 then
          let key : L := (p, e); if !sumRow.contains key then sumRow := sumRow.insert key R; R := R + 1
          let r := (sumRow.get? key).getD 0; A := A.modify m fun h => h.insert r 1
  let want := fun (p : P) => if p == th[0]! || p == th[3]! then (2 : Int) else if p == th[1]! || p == th[2]! then -2 else 0
  let C := cols.size
  IO.println s!"old link {th[0]!} to {th[3]!}: box {lo} to {hi}, {C} fine links that may change, law at {law} places, {R - law} old sums"
  -- elimination, in whole numbers modulo 2^61 - 1. Links near the old link are taken first
  let far := fun (f : L) => let m : P := add f.1 f.2; let c : P := add th[0]! th[3]!; let e := sub m c; dot e e
  let order := (Array.range C).qsort fun a b => far cols[a]! < far cols[b]! || (far cols[a]! == far cols[b]! && a < b)
  let mut piv : Array (Nat × Array (Nat × Nat)) := #[]   -- row of the pivot, column of numbers (made 1 at the pivot)
  let mut who : Array Nat := #[]; let mut atRow : Array (Option Nat) := Array.mkArray R none
  let reduce := fun (v : Array Nat) (piv : Array (Nat × Array (Nat × Nat))) => Id.run do { let mut v := v; let mut w : Array Nat := #[]; for (r, c) in piv do { let x := v[r]!; w := w.push x; if x != 0 then for (i, z) in c do v := v.modify i fun t => (t + (pm - x) * z) % pm }; return (v, w) }
  let mut coef : Array (Array Nat) := #[]
  for m in order do
    let mut v : Array Nat := Array.mkArray R 0; for (r, x) in A[m]!.toList do v := v.set! r (toM x)
    let (v2, w) := reduce v piv
    match v2.findIdx? (· != 0) with
    | none => pure ()
    | some r =>
      let inv := powm v2[r]! (pm-2); let c := ((Array.range R).filter fun i => v2[i]! != 0).map fun i => (i, v2[i]! * inv % pm)
      piv := piv.push (r, c); who := who.push m; atRow := atRow.set! r (some (piv.size-1)); coef := coef.push (w.push v2[r]!)
  let mut b : Array Nat := Array.mkArray R 0
  for p in th do match row.get? p with | some r => b := b.set! r (toM (want p)) | none => pure ()
  let (left, w) := reduce b piv
  let bad := (left.filter (· != 0)).size
  IO.println s!"independent conditions {piv.size} of {R}; open {C - piv.size}; places where the wanted change cannot be had: {bad}"
  if bad != 0 then return
  -- back: w = sum over pivots; column m_n = sum_{j<n} coef[n][j] piv_j + coef[n][n] piv_n
  let mut y : Array Nat := Array.mkArray piv.size 0; let mut w := w
  for i in [0:piv.size] do
    let n := piv.size - 1 - i; let z := w[n]! * powm (coef[n]!)[n]! (pm-2) % pm; y := y.set! n z
    if z != 0 then for j in [0:n] do w := w.modify j fun t => (t + (pm - z) * (coef[n]!)[j]!) % pm
  let sol := ((Array.range piv.size).filter fun n => y[n]! != 0).map fun n => (who[n]!, back y[n]!)
  -- the check, in true fractions
  let mut res : Array Rat := Array.mkArray R 0; for (m, x) in sol do for (r, z) in A[m]!.toList do res := res.modify r (· + x*z)
  let mut wrong := 0; for r in [0:R] do let t : Rat := if r < law then ((want rows[r]! : Int) : Rat) else 0; if res[r]! != t then wrong := wrong + 1
  let den := sol.foldl (fun (s : Nat) (_, x) => Nat.lcm s x.den) 1; let big := sol.foldl (fun (s : Nat) (_, x) => max s (x * ((den : Int) : Rat)).num.natAbs) 0
  IO.println s!"patch: {sol.size} links change; common denominator {den}, greatest number {big}; in true fractions: {wrong} of {R} conditions not met"
  if wrong == 0 then
    IO.FS.writeFile out (sol.foldl (fun (s : String) (m, x) => let (a, b) := cols[m]!; s ++ s!"{a.1} {a.2.1} {a.2.2} {b.1} {b.2.1} {b.2.2} {(x * ((den : Int) : Rat)).num}\n") s!"# den {den}\n")
