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
/- Who must know what? All near rules in which each new length goes only by a chosen set of old lengths.
   who.bin WHAT FLAT [OUT] : FLAT = 1 asks in addition that where nothing was bent, nothing gets bent.
   the new net is cut from the old one in three. Unknown: how much each new square goes by each old square j in the set of f. Asked, for every old net that meets the old law: the new law at every place, and the three thirds make up the old length.
   If there is such a rule, there is one that treats all turns and mirrors of the net alike (take the mean). So only such rules are looked for. Whole numbers modulo 2^61 - 1.
   WHAT = 0: the lengths of the smallest old thing that f lies in (link, face or cell). 1: the lengths of all old cells that f lies in. 2: all lengths at the old places of that smallest thing. 3: the lengths of all old cells that an end of f lies in. 4: 0 for thirds of old links, 1 for the others. 5: 2 for thirds of old links, 0 for the others. 6: 2 for thirds, 1 for the others -/
def pm : Nat := 2305843009213693951
partial def powm (b e : Nat) : Nat := if e == 0 then 1 else let h := powm (b*b % pm) (e/2); if e % 2 == 1 then h*b % pm else h
def toM (x : Rat) : Nat := (((x.num % (pm : Int)).toNat) * powm (x.den % pm) (pm-2)) % pm
partial def back (x : Nat) : Rat := go (pm : Int) (x : Int) 0 1
where go (r0 r1 t0 t1 : Int) : Rat := if r1.natAbs < 1073741824 then mkRat (if t1 < 0 then -r1 else r1) t1.natAbs else let q := r0 / r1; go r1 (r0 - q*r1) t1 (t0 - q*t1)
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
/-- what each link near p does to the law at p; u = the size of a cube -/
def star (u : Int) (p : P) : List (L × Rat) := Id.run do
  let mut m : Std.HashMap L Rat := {}; let q := fdiv3 p; let p0 := if u == 3 then q else p
  for i in [0:2] do for j in [0:2] do for k in [0:2] do for c in cells (sub p0 (Int.ofNat i, Int.ofNat j, Int.ofNat k)) do if c.contains p0 then
    let t := table c; let id := prs.map fun (i, j) => link (scale u c[i]!) (scale u c[j]!)
    for e in [0:6] do let (a, b) := id[e]!; if a == p || b == p then for f in [0:6] do { let x := t[e*6+f]! / (u : Rat); m := m.insert id[f]! ((m.get? id[f]!).getD 0 + x) }
  return m.toList.filter fun (_, x) => x.num != 0
/-- length x gap, over the length: the gap of a new link, by squares -/
def gapRow (e : L) : List (L × Rat) := Id.run do
  let mut m : Std.HashMap L Rat := {}
  for i in [0:3] do for j in [0:3] do for k in [0:3] do for c in cells (sub e.1 (Int.ofNat i - 1, Int.ofNat j - 1, Int.ofNat k - 1)) do if c.contains e.1 && c.contains e.2 then
    let t := table c; let id := prs.map fun (i, j) => link c[i]! c[j]!; for a in [0:6] do if id[a]! == e then for f in [0:6] do { let x := t[a*6+f]!; m := m.insert id[f]! ((m.get? id[f]!).getD 0 + x) }
  return m.toList.filter fun (_, x) => x.num != 0
def main (args : List String) : IO Unit := do
  let what := args[0]!.toNat!; let flat := args[1]! != "0"
  let mut uneven := 0
  for i in [0:6] do for j in [0:3] do for k in [0:3] do for q in [0:27] do
    let p : P := (Int.ofNat i, Int.ofNat j, Int.ofNat k); let d : P := (Int.ofNat (q/9) - 1, Int.ofNat (q/3%3) - 1, Int.ofNat (q%3) - 1); let n := dot d d
    if (n == 1 || (n == 2 && even p)) && lt p (add p d) then
      let f : L := (p, add p d); let a := (data what f).length; for o in [ops[7]!, ops[23]!, ops[40]!] do { let g := link (add (o p) (3,0,-3)) (add (o (add p d)) (3,0,-3)); if (data what g).length != a then uneven := uneven + 1 }
  if uneven > 0 then IO.println s!"what {what}: the choice is not the same for all turns ({uneven})"
  -- the places, one of each sort
  let mut sorts : List (List P) := []; let mut reps : List P := []
  for i in [0:6] do for j in [0:3] do for k in [0:3] do let p : P := (Int.ofNat i, Int.ofNat j, Int.ofNat k); let c := canon [p] []; if !sorts.contains c then sorts := c :: sorts; reps := p :: reps
  let mut un : Std.HashMap (List P) Nat := {}; let mut names : Array (List P) := #[]; let mut eq : Array (Std.HashMap Nat Rat × Rat) := #[]; let mut laws := 0; let mut most := 0
  for p in reps.reverse do
    let mut rows : Std.HashMap (List P) Nat := {}; let mut my : Array (Std.HashMap Nat Rat × Rat) := #[]
    for (f, x) in star 1 p do
      let d := data what f; most := max most d.length
      for j in d do
        let k := canon [f.1, f.2] [j.1, j.2]; let u := (un.get? k).getD names.size; if u == names.size then un := un.insert k u; names := names.push k
        let r := canon [p] [j.1, j.2]; let n := (rows.get? r).getD my.size; if n == my.size then rows := rows.insert r n; my := my.push ({}, 0)
        my := my.modify n fun (h, b) => (h.insert u ((h.get? u).getD 0 + x), b)
    -- what the old law lets go: any sum of the old laws near by
    for i in [0:7] do for j in [0:7] do for k in [0:7] do
      let v : P := scale 3 (add (fdiv3 p) (Int.ofNat i - 3, Int.ofNat j - 3, Int.ofNat k - 3)); let key := ((9999,0,0) : P) :: canon [p] [v]
      let st := star 3 v
      -- only if it has to do with what is there
      if st.any fun (j, _) => rows.contains (canon [p] [j.1, j.2]) then
        let u := (un.get? key).getD names.size; if u == names.size then un := un.insert key u; names := names.push key; laws := laws + 1
        for (j, x) in st do
          let r := canon [p] [j.1, j.2]; let n := (rows.get? r).getD my.size; if n == my.size then rows := rows.insert r n; my := my.push ({}, 0)
          my := my.modify n fun (h, b) => (h.insert u ((h.get? u).getD 0 + x), b)
    eq := eq ++ my
  let lawEq := eq.size
  -- where nothing was bent, nothing gets bent: move one old place, and no new link may have a gap
  if flat then
    let mut lsorts : List (List P) := []
    for i in [0:6] do for j in [0:3] do for k in [0:3] do for q in [0:27] do
      let p : P := (Int.ofNat i, Int.ofNat j, Int.ofNat k); let d : P := (Int.ofNat (q/9) - 1, Int.ofNat (q/3%3) - 1, Int.ofNat (q%3) - 1); let n := dot d d
      if n == 1 || (n == 2 && even p) then
        let e := link p (add p d); let c := canon [e.1, e.2] []
        if !lsorts.contains c then
          lsorts := c :: lsorts
          let row := gapRow e; let mut acc : Std.HashMap P Nat := {}; let mut my : Array (Std.HashMap Nat Rat × Rat) := #[]
          for (f, x) in row do for j in data what f do
            let k := canon [f.1, f.2] [j.1, j.2]; let u := (un.get? k).getD names.size; if u == names.size then un := un.insert k u; names := names.push k
            for (v, o) in [(j.1, j.2), (j.2, j.1)] do
              let n := (acc.get? v).getD my.size; if n == my.size then { acc := acc.insert v n; my := ((my.push ({}, 0)).push ({}, 0)).push ({}, 0) }
              let t := sub v o; for (s, z) in [(0, t.1), (1, t.2.1), (2, t.2.2)] do my := my.modify (n+s) fun (h, b) => (h.insert u ((h.get? u).getD 0 + x * ((2*z : Int) : Rat)), b)
          eq := eq ++ my.filter fun (h, _) => h.toList.any fun (_, x) => x.num != 0
  let flatEq := eq.size - lawEq
  -- the thirds make up the old link: the squares of the three thirds change in sum by 1/3 of the old one
  for (e, n0) in ([((3,0,0), 0), ((3,3,0), 0)] : List (P × Nat)) do
    let _ := n0; let E : L := link (0,0,0) e; let d : P := fdiv3 e; let mut rows : Std.HashMap (List P) Nat := {}; let mut my : Array (Std.HashMap Nat Rat × Rat) := #[]
    for s in [0,1,2] do let f := link (scale s d) (scale (s+1) d); for j in data what f do
      let k := canon [f.1, f.2] [j.1, j.2]; let u := (un.get? k).getD names.size; if u == names.size then un := un.insert k u; names := names.push k
      let r := canon [E.1, E.2] [j.1, j.2]; let n := (rows.get? r).getD my.size; if n == my.size then rows := rows.insert r n; my := my.push ({}, if j == E then 1/3 else 0)
      my := my.modify n fun (h, b) => (h.insert u ((h.get? u).getD 0 + 1), b)
    eq := eq ++ my
  let C := names.size
  -- elimination
  let mut R : Array (Array Nat) := eq.map fun (h, b) => Id.run do { let mut a := Array.mkArray (C+1) 0; for (u, x) in h.toList do { a := a.set! u (toM x) }; return a.set! C (toM b) }
  let mut piv : Array (Nat × Nat) := #[]; let mut row := 0
  for c in [0:C] do
    match (List.range (R.size - row)).find? fun i => (R[row+i]!)[c]! != 0 with
    | none => pure ()
    | some i =>
      let a := R[row+i]!; let b := R[row]!; R := (R.set! (row+i) b).set! row #[]; let inv := powm a[c]! (pm-2); let a := a.map fun x => x * inv % pm; 
      for r in [0:R.size] do if r != row then let z := (R[r]!)[c]!; if z != 0 then { let q := pm - z; let old := R[r]!; R := R.set! r #[]; let mut w := old; for k in [c:C+1] do { if a[k]! != 0 then w := w.set! k ((w[k]! + q * a[k]!) % pm) }; R := R.set! r w }
      R := R.set! row a; piv := piv.push (row, c); row := row + 1
  let bad := ((List.range (R.size - row)).filter fun i => (R[row+i]!)[C]! != 0).length
  IO.println s!"what {what}: {reps.length} sorts of places; each new length may go by at most {most} old ones; {C - laws} numbers to choose, {laws} ways to use the old law, {lawEq} + {eq.size - lawEq - flatEq} conditions, {flatEq} more so that nothing gets bent where nothing was bent; independent {piv.size}, left open {C - piv.size}: {if bad == 0 then "THERE IS such a rule" else "no such rule"}"
  if bad == 0 && args.length > 2 then
    let mut s := ""; for (r, c) in piv do let x := back (R[r]!)[C]!; let k := names[c]!; if x.num != 0 && k.head! != (9999,0,0) then s := s ++ String.join (k.map fun p => s!"{p.1} {p.2.1} {p.2.2} ") ++ s!"{x.num} {x.den}\n"
    IO.FS.writeFile args[2]! s
    -- all such rules: this one, and one for each number left open. A line for each number of the rule: the pair, its value here, and its change with each open number
    if args.length > 3 then
      let isP := piv.foldl (fun (m : Array Nat) (r, c) => m.set! c (r+1)) (Array.mkArray C 0); let free := ((List.range C).filter fun c => isP[c]! == 0)
      let mut o := ""
      for c in [0:C] do let k := names[c]!; if k.head! != (9999,0,0) then
        let vs := if isP[c]! == 0 then (0 : Rat) :: free.map fun g => if g == c then 1 else 0 else let r := R[isP[c]!-1]!; back r[C]! :: free.map fun g => back ((pm - r[g]!) % pm)
        o := o ++ String.join (k.map fun p => s!"{p.1} {p.2.1} {p.2.2} ") ++ String.join (vs.map fun x => s!"{x.num}/{x.den} ") ++ "\n"
      IO.FS.writeFile args[3]! o
