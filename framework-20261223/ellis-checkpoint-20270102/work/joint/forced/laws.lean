import Std.Data.HashMap
/- Which laws can a net have? No lengths are put in, only places with a picture in D directions. The pattern of the cells: the plain grid, each cube cut into D! cells, one for each order of the directions. The places may stand unevenly.
   News = one number for each link. A reading = a sum of news. Asked of it:
     near:         it reads only links that share a cell with its own link
     no position:  if a place is moved, the news that this makes reads 0. So at each place the reading, as arrows along its links, adds up to nothing
   A law = one reading for each link. Asked of it besides:
     two-way:      what link a reads of link b is what b reads of a
   laws.bin plain D              : how many free numbers has such a law, the same at every place? For D = 4 beside it: the law of Regge for each of the ten numbers of a metric
   laws.bin uneven D K SEED      : the places stand unevenly, in a pattern that repeats after K cubes in the first direction (and K in the second, if SEED is over 100)
   laws.bin change D             : laws whose strength changes from place to place like a wave: for waves of 2, 3, 6, 7 cubes and for 40 drawn ones
   laws.bin own D                : laws that live only in the cells round one place (in five directions also round one link)
   laws.bin sum                  : in four directions: the law of one place; and a number for each place x the law of that place, added up
   laws.bin wave D               : the same question for long waves (two derivatives), no net
   All sums are exact, modulo the prime 2^31 - 1. That can only make the number of laws too large, never too small. The laws shown to be there, with whole numbers, settle it from below. -/
def q : UInt64 := 2147483647
def ad (a b : UInt64) : UInt64 := (a + b) % q
def mu (a b : UInt64) : UInt64 := a * b % q
def ne (a : UInt64) : UInt64 := (q - a) % q
partial def pw (a : UInt64) (n : Nat) : UInt64 := if n == 0 then 1 else let h := pw (mu a a) (n/2); if n % 2 == 1 then mu h a else h
def iv (a : UInt64) : UInt64 := pw a (q.toNat - 2)
def im (x : Int) : UInt64 := (x % 2147483647).toNat.toUInt64
abbrev V := Array Int
abbrev Row := Array UInt64
/-- the free solutions of rows x = 0 -/
def kernel (rows : Array Row) (n : Nat) : Array Row := Id.run do
  let mut R := rows; let mut piv : Array Nat := #[]; let mut r := 0
  for c in [0:n] do
    let mut p := R.size; for i in [r:R.size] do if p == R.size && R[i]![c]! != 0 then p := i
    if p < R.size then
      let a := R[p]!; let b := R[r]!; let w := iv a[c]!; let a := a.map (mu w); R := (R.set! p b).set! r a
      for i in [0:R.size] do if i != r then
        let z := R[i]![c]!; if z != 0 then { let m := ne z; let row := R[i]!; R := R.set! i #[]; R := R.set! i (Id.run do { let mut x := row; for j in [c:n] do { let y := a[j]!; if y != 0 then x := x.set! j (ad x[j]! (mu m y)) }; return x }) }
      piv := piv.push c; r := r + 1
  let mut out := #[]
  for c in [0:n] do if !piv.contains c then
    let mut v : Row := (Array.mkArray n 0).set! c 1
    for i in [0:piv.size] do v := v.set! piv[i]! (ne R[i]![c]!)
    out := out.push v
  return out
/-- only how many, from rows that come one by one: keeps the free rows only -/
def nullity (rows : Array Row) (n : Nat) : Nat := Id.run do
  let mut piv : Array (Option Row) := Array.mkArray n none; let mut r := 0
  for row in rows do
    let mut x := row; let mut c := 0
    while c < n do
      let z := x[c]!
      if z == 0 then c := c + 1 else
      match piv[c]! with
      | some a => let m := ne z; for j in [c:n] do { let y := a[j]!; if y != 0 then x := x.set! j (ad x[j]! (mu m y)) }; c := c + 1
      | none => let w := iv z; piv := piv.set! c (some (x.map (mu w))); r := r + 1; c := n
  return n - r
partial def perms (l : List Nat) : List (List Nat) := if l.isEmpty then [[]] else l.flatMap fun x => (perms (l.filter (· != x))).map (x :: ·)
def vadd (a b : V) : V := Array.zipWith a b (· + ·)
def vsub (a b : V) : V := Array.zipWith a b (· - ·)
def vneg (a : V) : V := a.map (- ·)
/-- a link: where it begins, and its arrow in the pattern (all numbers 0 or 1) -/
abbrev Lk := V × V
def chains (D : Nat) : List (Array V) := (perms (List.range D)).map fun s => (s.foldl (fun (c : Array V) d => c.push (c.back!.modify d (· + 1))) #[Array.mkArray D 0])
def types (D : Nat) : Array V := ((Array.range (2^D)).filter (· > 0)).map fun m => (Array.range D).map fun i => if (m >>> i) % 2 == 1 then 1 else 0
def setup (D : Nat) : Array (Array Lk) := (types D).map fun a => Id.run do
  let mut S : Array Lk := #[]; let mut seen : Std.HashMap Lk Unit := {}
  for c in chains D do for i in [0:D+1] do for j in [i+1:D+1] do if vsub c[j]! c[i]! == a then
    for k in [0:D+1] do for l in [k+1:D+1] do { let f : Lk := (vsub c[k]! c[i]!, vsub c[l]! c[k]!); if !seen.contains f then { seen := seen.insert f (); S := S.push f } }
  return S
/-- the readings near link a that no position changes; pos = where a place stands -/
def readings (D : Nat) (pos : V → V) (S : Array Lk) : Array Row := Id.run do
  let mut pl : Array V := #[]; for (x, e) in S do { for y in [x, vadd x e] do if !pl.contains y then pl := pl.push y }
  let mut rows := #[]
  for p in pl do for d in [0:D] do
    rows := rows.push (S.map fun (x, e) => let u := vsub (pos (vadd x e)) (pos x); if x == p then im u[d]! else if vadd x e == p then im (- u[d]!) else 0)
  return kernel rows S.size
def index (st : Array (Array Lk)) : Array (Std.HashMap Lk Nat) := st.map fun S => (Array.range S.size).foldl (fun (h : Std.HashMap Lk Nat) i => h.insert S[i]! i) {}
/-- the number of two-way laws. sup = the pattern of the places repeats after so many cubes; turn t = what a shift by t does to the strength -/
def count (D : Nat) (sup : Array Nat) (pos : V → V) (turn : V → UInt64) : Nat × Nat := Id.run do
  let ty := types D; let st := setup D; let idx := index st; let tix := fun (v : V) => (ty.indexOf? v).elim 0 (·.val)
  let cells := sup.foldl (· * ·) 1
  let at_ := fun (s : Nat) => Id.run do { let mut s := s; let mut v : V := #[]; for m in sup do { v := v.push (Int.ofNat (s % m)); s := s / m }; return v }
  let no := fun (v : V) => (Array.range D).reverse.foldl (fun s i => s * sup[i]! + (v[i]! % Int.ofNat sup[i]!).toNat) 0
  let mut rd : Array (Array Row) := #[]; let mut off := #[]; let mut n := 0
  for s in [0:cells] do { let o := at_ s; for a in [0:ty.size] do { let r := readings D (fun x => pos (vadd o x)) st[a]!; rd := rd.push r; off := off.push n; n := n + r.size } }
  let mut eqs : Array Row := #[]
  for s in [0:cells] do for a in [0:ty.size] do for i in [0:st[a]!.size] do
    let (x, e) := st[a]![i]!; let b := tix e; let o := at_ s; let s' := no (vadd o x); let A := s * ty.size + a; let B := s' * ty.size + b
    let j := (idx[b]!.get? (vneg x, ty[a]!)).getD 0
    if B > A || (B == A && j ≥ i) || cells == 1 then
      let mut row : Row := Array.mkArray n 0; let w := ne (turn x)
      for k in [0:rd[A]!.size] do row := row.modify (off[A]! + k) (ad · rd[A]![k]![i]!)
      for k in [0:rd[B]!.size] do row := row.modify (off[B]! + k) (ad · (mu w rd[B]![k]![j]!))
      if row.any (· != 0) then eqs := eqs.push row
  return (n, nullity eqs n)
def next (s : UInt64) : UInt64 := let s := s ^^^ (s <<< 13); let s := s ^^^ (s >>> 7); s ^^^ (s <<< 17)
def plain (D : Nat) : IO Unit := do
  let ty := types D; let st := setup D; let rd := st.map (readings D id); let idx := index st; let tix := fun (v : V) => (ty.indexOf? v).elim 0 (·.val)
  let (n, k) := count D (Array.mkArray D 1) id (fun _ => 1)
  IO.println s!"{D} directions: {(chains D).length} cells for each cube, {ty.size} kinds of links. Readings near one link that no position changes: {(rd.map (·.size)).toList.eraseDups}. Laws that are near and know no position: {n} free numbers. Two-way besides: {k}. Numbers of a metric: {D*(D+1)/2}"
  if D == 4 then
    let tri := ty.foldl (fun (t : Array (V × V)) u => ty.foldl (fun t w => if (vadd u w).all (· ≤ 1) then t.push (u, w) else t) t) #[]
    let z0 := Array.mkArray D (0:Int); let mut ones := 0; let mut rings : Array (V × V × Array Lk × Array Int) := #[]; let mut odd := 0
    for (u, w) in tri do      -- the triangle 0, u, u + w, and all links of the cells round it
      let mut S : Array Lk := #[]
      for c in chains D do for i in [0:D+1] do for j in [i+1:D+1] do for m in [j+1:D+1] do if vsub c[j]! c[i]! == u && vsub c[m]! c[j]! == w then
        for k in [0:D+1] do for l in [k+1:D+1] do { let f : Lk := (vsub c[k]! c[i]!, vsub c[l]! c[k]!); if !S.contains f then S := S.push f }
      let r := readings D id S; if r.size == 1 then ones := ones + 1
      let T := [z0, u, vadd u w]; let opp := (Array.range S.size).filter fun i => let (x, e) := S[i]!; !(T.contains x) && !(T.contains (vadd x e))
      let z := iv r[0]![opp[0]!]!      -- unit: the links opposite to the triangle read 1. Then all are small whole numbers
      let r := r[0]!.map fun x => let y := mu z x; if y < 1000000 then Int.ofNat y.toNat else Int.ofNat y.toNat - 2147483647
      if opp.any (fun i => r[i]! != 1) || r.any (fun x => x.natAbs > 20) then odd := odd + 1
      rings := rings.push (u, w, S, r)
    IO.println s!"  triangles: {tri.size} kinds, {ones} of them have just one reading round them, in small whole numbers (faults {odd})"
    -- the law of Regge for the metric g, without any length: M(a, .) = sum over the triangles at a of g(the arrows from the third place to the two ends of a) x the one reading round the triangle
    let mut all : Array Row := #[]; let mut bad := 0
    for m in [0:D] do for k in [m:D] do
      let g := fun (x y : V) => if m == k then x[m]! * y[m]! else x[m]! * y[k]! + x[k]! * y[m]!
      let mut M := st.map fun S => (Array.mkArray S.size 0 : Array Int)
      for (u, w, S, r) in rings do
        let z := vadd u w
        for (b, e, c) in [(z0, u, g (vneg z) (vneg w)), (u, w, g u z), (z0, z, g (vneg u) w)] do
          let a := tix e
          for i in [0:S.size] do { let (x, f) := S[i]!; match idx[a]!.get? (vsub x b, f) with | some j => M := M.modify a fun v => v.modify j (· + c * r[i]!) | none => bad := bad + 1 }
      for a in [0:ty.size] do for i in [0:st[a]!.size] do { let (x, e) := st[a]![i]!; let b := tix e; let j := (idx[b]!.get? (vneg x, ty[a]!)).getD 0; if M[a]![i]! != M[b]![j]! then bad := bad + 1 }
      all := all.push ((M.foldl (· ++ ·) #[]).map im)
    let n := all[0]!.size; let rank := all.size - nullity ((Array.range n).map fun i => all.map (·[i]!)) all.size
    IO.println s!"  the law of Regge for each of the {all.size} numbers of a metric, in whole numbers: faults of near and two-way {bad}; free of each other: {rank}. Are these all the laws there are? {bad == 0 && rank == k}"
def uneven (D K seed : Nat) : IO Unit := do
  let sup := (Array.mkArray D 1).set! 0 K; let sup := if seed > 100 then sup.set! 1 K else sup
  let pos := fun (x : V) => (Array.range D).map fun d => 10 * x[d]! + Id.run do { let mut h : UInt64 := 88172645463325252 + 7919 * seed.toUInt64 + 104729 * d.toUInt64; for i in [0:D] do { h := next (h + (x[i]! % Int.ofNat sup[i]!).toNat.toUInt64 * 15485863 + i.toUInt64) }; return Int.ofNat ((next h >>> 20).toNat % 7) - 3 }
  let (n, k) := count D sup pos (fun _ => 1)
  IO.println s!"{D} directions, places moved at random by up to 3 tenths of a link, pattern of {sup.foldl (· * ·) 1} cubes, draw {seed}: near and no position {n} free numbers, two-way besides {k}"
def change (D : Nat) : IO Unit := do
  let roots := [(2, pw 7 ((q.toNat-1)/2)), (3, pw 7 ((q.toNat-1)/3)), (6, pw 7 ((q.toNat-1)/6)), (7, pw 7 ((q.toNat-1)/7))]
  let test := fun (w : Array UInt64) => (count D (Array.mkArray D 1) id (fun (t : V) => (List.range D).foldl (fun (p : UInt64) (i : Nat) => mu p (if t[i]! ≥ 0 then pw w[i]! t[i]!.toNat else iv (pw w[i]! (-t[i]!).toNat))) 1)).2
  let mut seen : List Nat := []
  for (o, r) in roots do
    let all := (if o == 2 then 2^D else if o == 3 then 3^D else 40); let mut s : UInt64 := 1181783497276652981; let mut found := 0; let mut tried := 0
    for c in [1:all] do
      let mut w : Array UInt64 := #[]; let mut c' := c
      if o ≤ 3 then { for _ in [0:D] do { w := w.push (pw r (c' % o)); c' := c' / o } } else { for _ in [0:D] do { s := next s; w := w.push (pw r ((s >>> 20).toNat % o)) } }
      if w.any (· != 1) then { tried := tried + 1; let t := test w; seen := (if seen.contains t then seen else t :: seen); if t > 0 then found := found + 1 }
    IO.println s!"{D} directions, strength that changes like a wave of {o} cubes: {tried} waves tried, laws found for {found}"
  let mut s : UInt64 := 88172645463325252; let mut found := 0
  for _ in [0:40] do { let mut w : Array UInt64 := #[]; for _ in [0:D] do { s := next s; w := w.push ((s >>> 3) % (q - 2) + 1) }; let t := test w; seen := (if seen.contains t then seen else t :: seen); if t > 0 then found := found + 1 }
  IO.println s!"{D} directions, any wave, 40 drawn: laws found for {found}. Number of laws for each wave of all these: {seen}"
/-- long waves: M(p) = C(mn, rs, ab) p_a p_b, the same if mn and rs change places, and M(p) (p_r x_s + p_s x_r) = 0 for all p and x -/
def wave (D : Nat) : IO Unit := do
  let pr := (List.range D).flatMap fun i => ((List.range D).filter (· ≥ i)).map fun j => (i, j); let P := pr.length; let pa := pr.toArray
  let ix := fun (i j : Nat) => (pa.indexOf? (min i j, max i j)).elim 0 (·.val)
  let n := P * (P+1) / 2 * P; let un := fun (a b c : Nat) => let (a, b) := (min a b, max a b); (b * (b+1) / 2 + a) * P + c
  let mut rows : Array Row := #[]
  for a in [0:P] do for s in [0:D] do
    for i in [0:D] do for j in [i:D] do for k in [j:D] do      -- the number before p_i p_j p_k
      let mut row : Row := Array.mkArray n 0
      for (r, u, v) in [(i,j,k), (j,k,i), (k,i,j), (i,k,j), (j,i,k), (k,j,i)] do row := row.modify (un a (ix r s) (ix u v)) (ad · 1)
      rows := rows.push row
  IO.println s!"{D} directions, long waves: {nullity rows n} laws; numbers of a metric {D*(D+1)/2}"
/-- laws that live only in the cells round one thing: a place (w empty), or the link from 0 along w -/
def own (D : Nat) (name : String) (core : Array V) : IO Unit := do
  let mut cells : Array (Array V) := #[]
  for c in chains D do for i in [0:D+1] do
    let c' := c.map fun x => vsub x c[i]!
    if core.all (fun x => c'.contains x) && !cells.contains c' then cells := cells.push c'
  let linksOf := fun (c : Array V) => (List.range (D+1)).flatMap fun k => ((List.range (D+1)).filter (· > k)).map fun l => ((c[k]!, vsub c[l]! c[k]!) : Lk)
  let mut ix : Std.HashMap Lk Nat := {}; let mut ls : Array Lk := #[]; let mut near : Array (Array Lk) := #[]
  for c in cells do for f in linksOf c do if !ix.contains f then { ix := ix.insert f ls.size; ls := ls.push f; near := near.push #[] }
  for c in cells do { let l := linksOf c; for f in l do { let i := (ix.get? f).getD 0; near := near.modify i fun s => l.foldl (fun s g => if s.contains g then s else s.push g) s } }
  let rd := near.map (readings D id); let mut off := #[]; let mut n := 0; for r in rd do { off := off.push n; n := n + r.size }
  let at_ := fun (i : Nat) (row : Row) (sgn : Bool) (g : Lk) => Id.run do { let mut row := row; let j := (near[i]!.indexOf? g).elim 0 (·.val); for k in [0:rd[i]!.size] do { let z := rd[i]![k]![j]!; row := row.modify (off[i]! + k) (ad · (if sgn then z else ne z)) }; return row }
  let mut eqs : Array Row := #[]
  for i in [0:ls.size] do for g in near[i]! do { let j := (ix.get? g).getD 0; if j > i then { let row := at_ j (at_ i (Array.mkArray n 0) true g) false ls[i]!; if row.any (· != 0) then eqs := eqs.push row } }
  IO.println s!"{D} directions, only the {cells.size} cells round one {name}: {ls.size} links, laws: {nullity eqs n}"
/-- four directions: the one law of one place, in whole numbers. Then the sum over all places of (a number for each place) x (the law of that place): what law does it make? -/
def sums : IO Unit := do
  let D := 4; let z0 : V := Array.mkArray D 0; let ty := types D; let st := setup D; let tix := fun (v : V) => (ty.indexOf? v).elim 0 (·.val); let idx := index st
  let mut cells : Array (Array V) := #[]
  for c in chains D do for i in [0:D+1] do cells := cells.push (c.map fun x => vsub x c[i]!)
  let linksOf := fun (c : Array V) => (List.range (D+1)).flatMap fun k => ((List.range (D+1)).filter (· > k)).map fun l => ((c[k]!, vsub c[l]! c[k]!) : Lk)
  let mut ix : Std.HashMap Lk Nat := {}; let mut ls : Array Lk := #[]; let mut near : Array (Array Lk) := #[]
  for c in cells do for f in linksOf c do if !ix.contains f then { ix := ix.insert f ls.size; ls := ls.push f; near := near.push #[] }
  for c in cells do { let l := linksOf c; for f in l do { let i := (ix.get? f).getD 0; near := near.modify i fun s => l.foldl (fun s g => if s.contains g then s else s.push g) s } }
  let rd := near.map (readings D id); let mut off := #[]; let mut n := 0; for r in rd do { off := off.push n; n := n + r.size }
  let at_ := fun (i : Nat) (row : Row) (sgn : Bool) (g : Lk) => Id.run do { let mut row := row; let j := (near[i]!.indexOf? g).elim 0 (·.val); for k in [0:rd[i]!.size] do { let z := rd[i]![k]![j]!; row := row.modify (off[i]! + k) (ad · (if sgn then z else ne z)) }; return row }
  let mut eqs : Array Row := #[]
  for i in [0:ls.size] do for g in near[i]! do { let j := (ix.get? g).getD 0; if j > i then { let row := at_ j (at_ i (Array.mkArray n 0) true g) false ls[i]!; if row.any (· != 0) then eqs := eqs.push row } }
  let k := kernel eqs n; let c := k[0]!
  let mut L : Std.HashMap (Lk × Lk) UInt64 := {}; let mut unit_ : UInt64 := 0
  for i in [0:ls.size] do for j in [0:near[i]!.size] do
    let v := (List.range rd[i]!.size).foldl (fun s m => ad s (mu c[off[i]! + m]! rd[i]![m]![j]!)) 0
    if v != 0 then { L := L.insert (ls[i]!, near[i]![j]!) v; if unit_ == 0 then unit_ := v }
  let wholeBy := fun (m : Nat) (v : UInt64) => let y := mu (mu (iv unit_) m.toUInt64) v; if y < 1000000000 then Int.ofNat y.toNat else Int.ofNat y.toNat - 2147483647
  -- the least unit in which all its numbers are whole and small
  let m := (((List.range 48).map (· + 1)).find? fun m => L.fold (fun (b : Bool) _ v => b && (wholeBy m v).natAbs < 1000) true).getD 1
  let whole := wholeBy m
  let big := L.fold (fun m _ v => max m (whole v).natAbs) 0
  IO.println s!"the law of one place in four directions: {k.size} of them; {L.size} numbers that are not 0, all whole and at most {big} in size"
  -- the places p whose law has to do with both links a = (0, t) and f = (x, e): within 1 of both
  let box := (List.range 81).map fun m => #[Int.ofNat (m % 3) - 1, Int.ofNat (m / 3 % 3) - 1, Int.ofNat (m / 9 % 3) - 1, Int.ofNat (m / 27) - 1]
  let law := fun (phi : V → Int) => st.mapIdx fun a S => S.map fun (x, e) => box.foldl (fun s p => match L.get? ((vneg p, ty[a]!), (vsub x p, e)) with | some v => s + phi p * whole v | none => s) 0
  let flat := fun (M : Array (Array Int)) => M.foldl (· ++ ·) #[]
  let zero := fun (M : Array (Array Int)) => (flat M).all (· == 0)
  IO.println s!"  the same number at each place: law 0: {zero (law fun _ => 1)}. Numbers that go up evenly in one direction: law 0: {(List.range D).map fun i => zero (law fun p => p[i]!)}"
  -- Regge for the metric with the one number (m, k)
  let tri := ty.foldl (fun (t : Array (V × V)) u => ty.foldl (fun t w => if (vadd u w).all (· ≤ 1) then t.push (u, w) else t) t) #[]
  let rings := tri.map fun (u, w) => Id.run do
    let mut S : Array Lk := #[]
    for c in chains D do for i in [0:D+1] do for j in [i+1:D+1] do for m in [j+1:D+1] do if vsub c[j]! c[i]! == u && vsub c[m]! c[j]! == w then
      for k in [0:D+1] do for l in [k+1:D+1] do { let f : Lk := (vsub c[k]! c[i]!, vsub c[l]! c[k]!); if !S.contains f then S := S.push f }
    let r := readings D id S; let T := [z0, u, vadd u w]; let opp := ((Array.range S.size).filter fun i => let (x, e) := S[i]!; !(T.contains x) && !(T.contains (vadd x e)))[0]!
    let z := iv r[0]![opp]!; return (u, w, S, r[0]!.map fun x => let y := mu z x; if y < 1000000 then Int.ofNat y.toNat else Int.ofNat y.toNat - 2147483647)
  let mut ratios : List (Int × Int) := []; let mut same := true
  for m in [0:D] do for k in [m:D] do
    let g := fun (x y : V) => if m == k then x[m]! * y[m]! else x[m]! * y[k]! + x[k]! * y[m]!
    let mut M := st.map fun S => (Array.mkArray S.size 0 : Array Int)
    for (u, w, S, r) in rings do
      let z := vadd u w
      for (b, e, c) in [(z0, u, g (vneg z) (vneg w)), (u, w, g u z), (z0, z, g (vneg u) w)] do
        let a := tix e; for i in [0:S.size] do { let (x, f) := S[i]!; match idx[a]!.get? (vsub x b, f) with | some j => M := M.modify a fun v => v.modify j (· + c * r[i]!) | none => same := false }
    let A := flat M; let B := flat (law fun p => g p p)       -- the number at p = the squared distance of p from one place, by g
    let i := ((Array.range A.size).filter fun i => A[i]! != 0)[0]!; let q := (B[i]!, A[i]!)
    if (Array.range A.size).any fun i => B[i]! * q.2 != A[i]! * q.1 then same := false
    let d := Int.ofNat (Int.gcd q.1 q.2); let q := if q.2 < 0 then (-q.1 / d, -q.2 / d) else (q.1 / d, q.2 / d); if !ratios.contains q then ratios := q :: ratios
  IO.println s!"  squared distances at the places, for each of the 10 numbers of a metric: is the sum the law of Regge for that metric? {same}, always with the same factor: {ratios.length == 1} {ratios}"
def main (args : List String) : IO Unit := do
  let D := (args[1]?.bind String.toNat?).getD 4
  match args[0]! with
  | "sum" => sums
  | "plain" => plain D
  | "uneven" => uneven D args[2]!.toNat! args[3]!.toNat!
  | "change" => change D
  | "own" => own D "place" #[Array.mkArray D 0]; if D == 5 then own D "link" #[Array.mkArray D 0, (Array.mkArray D 0).set! 0 1]
  | _ => wave D
