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
/- Rings round the links of the net. In a cell with the corners i, j, k, l the link kl is opposite to ij. The places round the link ij make a ring, and the links between them are the opposite ones. The thing on a link of the net is made from its two ends; round a ring these things add up to nothing.
   rings.bin A B C : a round net of A x B x C places. Are all rings different? How many ring signs are free, and how many gaps, if they come from lengths? -/
def pm : Nat := 2305843009213693951
partial def powm (b e : Nat) : Nat := if e == 0 then 1 else let h := powm (b*b % pm) (e/2); if e % 2 == 1 then h*b % pm else h
def toM (x : Rat) : Nat := (((x.num % (pm : Int)).toNat) * powm (x.den % pm) (pm-2)) % pm
/-- rank, modulo q (a prime) -/
def rank (q : Nat) (rows : Array (Array (Nat × Nat))) (C : Nat) : Nat := Id.run do
  let inv := fun (x : Nat) => if q == 2 then 1 else powm x (pm-2)
  let mut piv : Array (Option (Array (Nat × Nat))) := Array.mkArray C none; let mut r := 0
  for row in rows do
    let mut v := Array.mkArray C 0; for (i, x) in row do v := v.modify i fun y => (y + x) % q
    for c in [0:C] do
      let z := v[c]!; if z != 0 then
        match piv[c]! with
        | some p => for (i, x) in p do v := v.modify i fun y => (y + (q - z) * x) % q
        | none => let w := inv z; piv := piv.set! c (some (((Array.range C).filter fun i => v[i]! != 0).map fun i => (i, v[i]! * w % q))); r := r + 1; break
  return r
def main (args : List String) : IO Unit := do
  let N : P := (args[0]!.toInt!, args[1]!.toInt!, args[2]!.toInt!); let wrap := fun (p : P) => (p.1 % N.1, p.2.1 % N.2.1, p.2.2 % N.2.2)
  let name := fun (a b : P) => let (a, b) := link a b; ((wrap a, sub b a) : L)
  let mut ix : Std.HashMap L Nat := {}; let mut ring : Array (Array Nat) := #[]; let mut G : Array (Array (Nat × Nat)) := #[]; let mut dirs : Array L := #[]; let mut places := 0; let mut cellsN := 0
  for i in [0:N.1.toNat] do for j in [0:N.2.1.toNat] do for k in [0:N.2.2.toNat] do
    places := places + 1
    for c in cells (Int.ofNat i, Int.ofNat j, Int.ofNat k) do
      cellsN := cellsN + 1; let t := table c; let id := prs.map fun (i, j) => name c[i]! c[j]!
      for e in id do if !ix.contains e then ix := ix.insert e ring.size; ring := ring.push #[]; G := G.push #[]; dirs := dirs.push e
      let n := id.map fun e => (ix.get? e).getD 0
      -- the links 0..5 are 01 02 03 12 13 23: opposite is 5 - e
      for e in [0:6] do ring := ring.modify n[e]! (·.push n[5-e]!); for f in [0:6] do G := G.modify n[e]! (·.push (n[f]!, toM t[e*6+f]!))
  let L := ring.size; let sorted := ring.map fun r => (r.qsort (· < ·)).toList
  let same := (List.range L).foldl (fun (s : Nat) i => (List.range i).foldl (fun (s : Nat) j => if sorted[i]! == sorted[j]! then s + 1 else s) s) 0
  let sizes := [3,4,5,6].map fun k => (k, (ring.filter (·.size == k)).size); let twice := (sorted.filter fun r => (List.range (r.length-1)).any fun i => r[i]! == r[i+1]!).size
  -- at each place: the rings of all its links together
  let mut odd := 0
  for p in (dirs.map (·.1)).foldl (fun (m : List P) p => if m.contains p then m else p :: m) [] do
    let mut cnt := Array.mkArray L 0; for e in [0:L] do { let (a, d) := dirs[e]!; if a == p || wrap (add a d) == p then for f in ring[e]! do cnt := cnt.modify f (· + 1) }
    if cnt.any (· % 2 == 1) then odd := odd + 1
  -- the three identities at a place. Odd place: the two links in line have one ring, and one gap. Even place, for each of the three directions: twice (one link in line less the other) plus the eight links across, each with its sign = 0 in length x gap; and for the signs: the eight rings across close up.
  let at_ := fun (p d : P) => (ix.get? (name p (add p d))).getD 99999; let mut badS := 0; let mut badG := 0; let mut looked := 0; let mut own := 0
  let row : Nat → Int → Array (Nat × Nat) := fun e k => G[e]!.map fun (f, x) => (f, x * (k % (pm : Int)).toNat % pm)
  let zero := fun (rs : Array (Nat × Nat)) => Id.run do { let mut v := Array.mkArray L 0; for (f, x) in rs do { v := v.modify f fun y => (y + x) % pm }; return v.all (· == 0) }
  let evenly := fun (rs : Array Nat) => Id.run do { let mut v := Array.mkArray L 0; for f in rs do { v := v.modify f (· + 1) }; return v.all (· % 2 == 0) }
  for i in [0:N.1.toNat] do for j in [0:N.2.1.toNat] do for k in [0:N.2.2.toNat] do
    let p : P := (Int.ofNat i, Int.ofNat j, Int.ofNat k)
    for ax in [0,1,2] do
      let u := fun (a b c : Int) => if ax == 0 then ((a,b,c) : P) else if ax == 1 then (b,a,c) else (b,c,a); looked := looked + 1
      if !even p then
        let a := at_ p (u 1 0 0); let b := at_ p (u (-1) 0 0)
        if sorted[a]! != sorted[b]! then badS := badS + 1
        let r : Array (Nat × Nat) := row a 1 ++ row b (-1); if !zero r then badG := badG + 1
      else
        let ds : List P := [(1,1,0),(1,-1,0),(1,0,1),(1,0,-1),(-1,1,0),(-1,-1,0),(-1,0,1),(-1,0,-1)]; let across : List (Int × Nat) := ds.map fun d => (d.1, at_ p (u d.1 d.2.1 d.2.2))
        let mut rs : Array Nat := #[]; for (_, e) in across do rs := rs ++ ring[e]!
        if !evenly rs then badS := badS + 1
        let mut r : Array (Nat × Nat) := row (at_ p (u 1 0 0)) 2 ++ row (at_ p (u (-1) 0 0)) (-2); for (a, e) in across do r := r ++ row e a
        if !zero r then badG := badG + 1
  let _ := own
  -- which sets of rings at an even place close up?
  for (nm, near_) in ([("at the place", 0), ("at the place and the links across round it", 1)] : List (String × Nat)) do
    let p : P := (0,0,0); let es := (List.range L).filter fun e => let (a, d) := dirs[e]!; let b := wrap (add a d); a == p || b == p || (near_ == 1 && (let c := fun (q : P) => let m := fun (x n : Int) => min x (n - x); m q.1 N.1 + m q.2.1 N.2.1 + m q.2.2 N.2.2 ≤ 2 && m q.1 N.1 ≤ 1 && m q.2.1 N.2.1 ≤ 1 && m q.2.2 N.2.2 ≤ 1; c a && c b))
    let mut piv : Array (Nat × Array Nat × List Nat) := #[]; let mut rel : List (List Nat) := []
    for e in es do
      let mut v := Array.mkArray L 0; for f in ring[e]! do { v := v.modify f fun x => (x+1) % 2 }; let mut w := [e]
      for (c, r, u) in piv do if v[c]! == 1 then { v := Array.zipWith v r fun a b => (a+b) % 2; w := w ++ u }
      match v.findIdx? (· == 1) with | some c => piv := piv.push (c, v, w) | none => rel := (w.filter fun x => w.count x % 2 == 1).eraseDups :: rel
    IO.println s!"{nm}: {es.length} links, {rel.length} relations: {rel.map fun r => r.map fun e => (dirs[e]!)}"
  let rk2 := rank 2 (ring.map fun r => r.map fun f => (f, 1)) L; let rkp := rank pm G L
  -- gaps from lengths: at each place, sum of gap x direction (by squares: length x gap x direction / length) = 0
  IO.println s!"{places} places, {L} links, {cellsN} cells. Rings of 3, 4, 5, 6 things: {sizes}; a thing twice in a ring: {twice}; pairs of links with the same ring: {same}; places whose rings do not close up: {odd}"
  IO.println s!"  the three identities at each place, {looked} in all: not so for the signs {badS}, not so for length x gap {badG}"
  IO.println s!"  free ring signs: {rk2} of {L}, so {L - rk2} identities ({(L - rk2).toFloat / places.toFloat} for each place)"; (← IO.getStdout).flush
  IO.println s!"  free gaps that come from lengths: {rkp} of {L}, so {L - rkp} identities ({(L - rkp).toFloat / places.toFloat} for each place)"
