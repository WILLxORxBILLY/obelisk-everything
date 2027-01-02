import Std.Data.HashMap
/- Which laws can a net have? No lengths are put in, only places with a picture in D directions (the plain grid, each cube cut into D! cells, one for each order of the directions).
   News = one number for each link. A reading = a sum of news. Asked of it:
     near:         it reads only links that share a cell with its own link
     no position:  if a place is moved, the news that this makes reads 0. So at each place the reading, as arrows along its links, adds up to nothing
   A law = one reading for each link, the same at every place of the grid. Asked of it besides:
     two-way:      what link a reads of link b is what b reads of a
   laws.bin D : how many free numbers has such a law? All sums are exact, modulo the prime 2^31 - 1. That can only make the number of laws too large, never too small. So the laws shown to be there (metrics) settle it from below. -/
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
partial def perms (l : List Nat) : List (List Nat) := if l.isEmpty then [[]] else l.flatMap fun x => (perms (l.filter (· != x))).map (x :: ·)
def vadd (a b : V) : V := Array.zipWith a b (· + ·)
def vsub (a b : V) : V := Array.zipWith a b (· - ·)
def vneg (a : V) : V := a.map (- ·)
/-- a link: where it begins, and its arrow (all numbers 0 or 1) -/
abbrev Lk := V × V
def chains (D : Nat) : List (Array V) := (perms (List.range D)).map fun s => (s.foldl (fun (c : Array V) d => c.push (c.back!.modify d (· + 1))) #[Array.mkArray D 0])
def types (D : Nat) : Array V := ((Array.range (2^D)).filter (· > 0)).map fun m => (Array.range D).map fun i => if (m >>> i) % 2 == 1 then 1 else 0
def setup (D : Nat) : Array (Array Lk) := (types D).map fun a => Id.run do
  let mut S : Array Lk := #[]; let mut seen : Std.HashMap Lk Unit := {}
  for c in chains D do for i in [0:D+1] do for j in [i+1:D+1] do if vsub c[j]! c[i]! == a then
    for k in [0:D+1] do for l in [k+1:D+1] do { let f : Lk := (vsub c[k]! c[i]!, vsub c[l]! c[k]!); if !seen.contains f then { seen := seen.insert f (); S := S.push f } }
  return S
/-- the readings near link a that no position changes -/
def readings (D : Nat) (S : Array Lk) : Array Row := Id.run do
  let mut pl : Array V := #[]; for (x, e) in S do { for y in [x, vadd x e] do if !pl.contains y then pl := pl.push y }
  let mut rows := #[]
  for p in pl do for d in [0:D] do
    rows := rows.push (S.map fun (x, e) => if x == p then im e[d]! else if vadd x e == p then im (- e[d]!) else 0)
  return kernel rows S.size
def main (args : List String) : IO Unit := do
  let D := args[0]!.toNat!; let ty := types D; let st := setup D; let rd := st.map (readings D)
  let idx := st.map fun S => (Array.range S.size).foldl (fun (h : Std.HashMap Lk Nat) i => h.insert S[i]! i) {}
  IO.println s!"{D} directions: {(chains D).length} cells for each cube, {ty.size} kinds of links. Links near one link: {(st.map (·.size)).toList.eraseDups}. Readings near one link that no position changes: {(rd.map (·.size)).toList}"
  (← IO.getStdout).flush
  -- unknown: how much of each reading link a uses
  let mut off := #[]; let mut n := 0; for r in rd do { off := off.push n; n := n + r.size }
  let tix := fun (v : V) => (ty.indexOf? v).elim 0 (·.val)
  let mut eqs : Array Row := #[]
  for a in [0:ty.size] do for i in [0:st[a]!.size] do
    let (x, e) := st[a]![i]!; let b := tix e; if b > a || (b == a && (x.toList.map Int.toNat != x.toList.map (fun z => (-z).toNat))) then
      let j := (idx[b]!.get? (vneg x, ty[a]!)).getD 0
      let mut row : Row := Array.mkArray n 0
      for k in [0:rd[a]!.size] do row := row.modify (off[a]! + k) (ad · rd[a]![k]![i]!)
      for k in [0:rd[b]!.size] do row := row.modify (off[b]! + k) (ad · (ne rd[b]![k]![j]!))
      if row.any (· != 0) then eqs := eqs.push row
  let K := kernel eqs n
  IO.println s!"  laws: near and no position {n} free numbers; two-way besides: {K.size}"
  (← IO.getStdout).flush
  if D == 4 then
    -- for each metric g: the law of Regge, without any length: M(a, .) = sum over the triangles h at a of g(the other two sides) x the one reading round h
    -- first the one reading round each triangle: in the basis of readings near a it is found by its links
    let tri := ty.foldl (fun (t : Array (V × V)) u => ty.foldl (fun t w => if (vadd u w).all (· ≤ 1) then t.push (u, w) else t) t) #[]
    let ringOf := fun (u w : V) => Id.run do      -- triangle 0, u, u + w
      let mut S : Array Lk := #[]
      for c in chains D do for i in [0:D+1] do for j in [i+1:D+1] do for m in [j+1:D+1] do if vsub c[j]! c[i]! == u && vsub c[m]! c[j]! == w then
        for k in [0:D+1] do for l in [k+1:D+1] do { let f : Lk := (vsub c[k]! c[i]!, vsub c[l]! c[k]!); if !S.contains f then S := S.push f }
      let r := readings D S; return (S, r)
    let mut ones := 0; let mut rings : Array (V × V × Array Lk × Row) := #[]
    for (u, w) in tri do
      let (S, r) := ringOf u w; if r.size == 1 then ones := ones + 1
      -- unit: the links opposite to the triangle (no place in common) read 1
      let T := [Array.mkArray D (0:Int), u, vadd u w]; let opp := (Array.range S.size).filter fun i => let (x, e) := S[i]!; !(T.contains x) && !(T.contains (vadd x e))
      let z := iv r[0]![opp[0]!]!; let r := r[0]!.map (mu z)
      if opp.any (fun i => r[i]! != 1) then IO.println "  ! the opposite links do not read alike"
      rings := rings.push (u, w, S, r)
    IO.println s!"  triangles: {tri.size} kinds, {ones} of them have just one reading round them"
    let law := fun (g : V → V → Int) => Id.run do     -- as one long row over (a, link near a)
      let mut M := st.map fun S => (Array.mkArray S.size 0 : Row); let mut out := 0
      for (u, w, S, r) in rings do
        for (side, c) in [((Array.mkArray D (0:Int), u), g (vneg w) (vneg (vadd u w))), ((u, w), g (vneg u) w), ((Array.mkArray D (0:Int), vadd u w), g u (vneg w))] do
          let a := tix side.2
          for i in [0:S.size] do { let (x, e) := S[i]!; match idx[a]!.get? (vsub x side.1, e) with | some j => M := M.modify a fun m => m.modify j (ad · (mu (im c) r[i]!)) | none => if r[i]! != 0 then out := out + 1 }
      return (M, out)
    let mut all : Array Row := #[]; let mut bad := 0
    for m in [0:D] do for k in [m:D] do
      let g := fun (x y : V) => if m == k then x[m]! * y[m]! else x[m]! * y[k]! + x[k]! * y[m]!
      let (M, out) := law g; bad := bad + out
      for a in [0:ty.size] do for i in [0:st[a]!.size] do { let (x, e) := st[a]![i]!; let b := tix e; let j := (idx[b]!.get? (vneg x, ty[a]!)).getD 0; if M[a]![i]! != M[b]![j]! then bad := bad + 1 }
      all := all.push (M.foldl (· ++ ·) #[])
    let w := all[0]!.size; let rank := w - (kernel all w).size
    IO.println s!"  the law of Regge for each of the {all.size} numbers of a metric: faults of two-way and near {bad}; free of each other: {rank}. So the laws are just these: {rank == K.size}"
