/- What is loose in a net? Any net in four directions that repeats itself, given by its cells (five places each). Whole numbers up to multiples of a large prime: no rounding. The store is area × gap to second order, as in exact.lean of run 66.
   A link is named by its first place's sort and its way. The sorts: 0 = even, 1 = odd places (or all 0 if the net repeats at each step). Free waves: those that cost nothing at steps by chance. Moves of the places are 4 for each sort. What is more is loose. -/
abbrev F := UInt64
def p : F := 2147483647
@[inline] def ad (a b : F) : F := (a + b) % p
@[inline] def su (a b : F) : F := (a + p - b) % p
@[inline] def mu (a b : F) : F := (a * b) % p
def inv (a : F) : F := (List.range 31).reverse.foldl (fun r k => let r := mu r r; if ((p - 2) >>> k.toUInt64) &&& 1 == 1 then mu r a else r) 1
def dv (a b : F) : F := mu a (inv b)
abbrev V := Array Int
def sub (u v : V) : V := Array.zipWith u v (· - ·)
def addv (u v : V) : V := Array.zipWith u v (· + ·)
def toF (x : Int) : F := (x % 2147483647).toNat.toUInt64
def sq (g : Array F) (d : V) : F := (List.range 4).foldl (fun s i => (List.range 4).foldl (fun s j => ad s (mu g[i*4+j]! (toF (d[i]! * d[j]!)))) s) 0
def pairs5 : Array (Nat × Nat) := ((List.range 5).flatMap fun i => (List.range 5).filterMap fun j => if i < j then some (i, j) else none).toArray
def inv4 (g : Array F) : Array F := Id.run do
  let mut a := g; let mut b : Array F := (Array.range 16).map fun k => if k / 4 == k % 4 then 1 else 0
  for c in [0:4] do
    let mut q := c; for r in [c:4] do if a[r*4+c]! != 0 && a[q*4+c]! == 0 then q := r
    for k in [0:4] do let t := a[c*4+k]!; a := a.set! (c*4+k) a[q*4+k]!; a := a.set! (q*4+k) t; let t := b[c*4+k]!; b := b.set! (c*4+k) b[q*4+k]!; b := b.set! (q*4+k) t
    let d := inv a[c*4+c]!; for k in [0:4] do a := a.set! (c*4+k) (mu a[c*4+k]! d); b := b.set! (c*4+k) (mu b[c*4+k]! d)
    for r in [0:4] do if r != c then let f := a[r*4+c]!; for k in [0:4] do a := a.set! (r*4+k) (su a[r*4+k]! (mu f a[c*4+k]!)); b := b.set! (r*4+k) (su b[r*4+k]! (mu f b[c*4+k]!))
  return b
def half : F := inv 2
/-- the table of one cell. All cells of a net are weighed by their size (det): vol = how many times the least cell -/
def cell (T : Array F) (v : Array V) (vol : F) : Array F := Id.run do
  let s := fun (i j : Nat) => sq T (sub v[j]! v[i]!)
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
def det4 (m : Array Int) (n : Nat) : Int :=   -- size of a cell, by minors
  match n with
  | 0 => 1
  | n+1 => (List.range (n+1)).foldl (fun s c => s + (if c % 2 == 0 then 1 else -1) * m[c]! * det4 (((List.range ((n+1)*(n+1))).filterMap fun z => if z / (n+1) > 0 && z % (n+1) != c then some m[z]! else none).toArray) n) 0
structure Net where (cells : List (Array V))
def odd3 (v : V) : Int := v[0]! + v[1]! + v[2]!
/-- first place of a link: the one that comes first tick by tick, then by steps -/
def first (u v : V) : Bool := let d := sub v u; match d.toList.reverse.find? (· != 0) with | some x => x > 0 | none => true
def perms (n : Nat) : List (List Nat) := match n with
  | 0 => [[]]
  | n+1 => (perms n).flatMap fun l => (List.range (n+1)).map fun i => l.take i ++ [n] ++ l.drop i
def e (i : Nat) : V := (Array.range 4).map fun j => if i == j then 1 else 0
/-- the plain net: 24 cells -/
def plain : Net := ⟨(perms 4).map fun q => (q.foldl (fun (l : Array V) i => l.push (addv l.back! (e i))) #[#[0,0,0,0]])⟩
/-- a space net times ticks: each space cell, its places in a fixed order, gives four cells -/
def timesTick (cells : List (List V)) (before : V → V → Bool) : Net := ⟨cells.flatMap fun c =>
  let c := c.foldl (fun (l : List V) x => (l.filter fun y => before y x) ++ [x] ++ (l.filter fun y => !before y x)) []
  (List.range 4).map fun j => ((c.take (j+1)) ++ (c.drop j).map fun v => addv v (e 3)).toArray⟩
def cube (o : V) : List V := (List.range 8).map fun b => addv o #[Int.ofNat (b%2), Int.ofNat (b/2%2), Int.ofNat (b/4), 0]
/-- five cells to a cube: the four odd corners cut off, and the middle one of the four even places -/
def five : List (List V) := [#[0,0,0,0], #[1,0,0,0]].flatMap fun o =>
  let c := cube o; let ev := c.filter fun v => odd3 v % 2 == 0; let od := c.filter fun v => odd3 v % 2 != 0
  ev :: od.map fun w => w :: ev.filter fun v => (sub v w).foldl (fun s x => s + x*x) 0 == 1
def lin (v : V) : Int := v[0]! + 2*v[1]! + 4*v[2]!
def evenFirst (u v : V) : Bool := let a := odd3 u % 2; let b := odd3 v % 2; if a != b then a < b else lin u < lin v
def oddFirst (u v : V) : Bool := let a := odd3 u % 2; let b := odd3 v % 2; if a != b then a > b else lin u < lin v
def evenFirstTurned (u v : V) : Bool := let a := odd3 u % 2; let b := odd3 v % 2; if a != b then a < b else lin u > lin v
/-- sixteen cells to a box, ticks treated like links: the eight odd corners cut off; the eight even places make the middle, cut round one axis -/
def sixteen : Net := ⟨[#[0,0,0,0], #[1,0,0,0]].flatMap fun o =>
  let c := (List.range 16).map fun b => addv o #[Int.ofNat (b%2), Int.ofNat (b/2%2), Int.ofNat (b/4%2), Int.ofNat (b/8)]
  let par := fun (v : V) => (v.foldl (· + ·) 0) % 2; let ev := c.filter fun v => par v == 0; let od := c.filter fun v => par v != 0
  let far := fun (u v : V) => (sub u v).foldl (fun s x => s + x*x) 0
  let low := ev.filter fun v => v[3]! == 0; let prs := low.map fun v => (v, (ev.filter fun w => far v w == 4).headD v)
  let ax := prs.headD (o, o); let r := prs.drop 1
  (od.map fun w => (w :: ev.filter fun v => far v w == 1).toArray) ++ (List.range 8).map fun b => (#[ax.1, ax.2] ++ ((List.range 3).map fun i => let q := r.getD i (o,o); if (b >>> i) % 2 == 0 then q.1 else q.2).toArray)⟩
def size (n : Net) (c : Array V) : Nat := (det4 (((List.range 4).flatMap fun i => (sub c[i+1]! c[0]!).toList).toArray) 4).natAbs
def nothing (n : Nat) (M : Array F) : Nat := Id.run do
  let mut a := M; let mut row := 0
  for c in [0:n] do
    let mut q := n; for r in [row:n] do if q == n && a[r*n+c]! != 0 then q := r
    if q < n then
      for k in [0:n] do let t := a[row*n+k]!; a := a.set! (row*n+k) a[q*n+k]!; a := a.set! (q*n+k) t
      let d := inv a[row*n+c]!
      for r in [row+1:n] do let f := mu a[r*n+c]! d; if f != 0 then for k in [c:n] do a := a.set! (r*n+k) (su a[r*n+k]! (mu f a[row*n+k]!))
      row := row + 1
  return n - row
def pw (z : F) (k : Int) : F := let b := if k < 0 then inv z else z; (List.range k.natAbs).foldl (fun r _ => mu r b) 1
def table (n : Net) (sort : V → Nat) (g : Array F) (z : Array F) : Nat × Array F := Id.run do
  let key := fun (u v : V) => (sort u, sub v u)
  let mut L : Array (Nat × V) := #[]
  for c in n.cells do for (i, j) in pairs5 do
    let (u, v) := if first c[i]! c[j]! then (c[i]!, c[j]!) else (c[j]!, c[i]!); let k := key u v; if !L.contains k then L := L.push k
  let N := L.size; let mut M : Array F := Array.mkArray (N*N) 0; let ph := fun (v : V) => (List.range 4).foldl (fun q i => mu q (pw z[i]! v[i]!)) 1
  for c in n.cells do
    let K := cell g c (size n c).toUInt64
    let id := pairs5.map fun (i, j) => let (u, v) := if first c[i]! c[j]! then (c[i]!, c[j]!) else (c[j]!, c[i]!); ((L.findIdx? (· == key u v)).getD 0, ph u)
    for a in [0:10] do for b in [0:10] do let (t, x) := id[a]!; let (u, y) := id[b]!; M := M.modify (t*N+u) fun m => ad m (mu K[a*10+b]! (dv y x))
  return (N, M)
def a_ (z : F) : F := su (su 2 z) (inv z)
def main : IO Unit := do
  let par3 : V → Nat := fun v => (odd3 v % 2).toNat; let one : V → Nat := fun _ => 0; let par4 : V → Nat := fun v => ((v.foldl (· + ·) 0) % 2).toNat
  for (nm, n, sort, places) in ([("plain", plain, one, 1), ("five, even first", timesTick five evenFirst, par3, 2), ("five, odd first", timesTick five oddFirst, par3, 2), ("five, even first, evens in turned order", timesTick five evenFirstTurned, par3, 2), ("sixteen", sixteen, par4, 2)] : List (String × Net × (V → Nat) × Nat)) do
    let mut r := mkStdGen 6; let mut l := []; let mut l2 := []; let mut l3 := []; let mut l4 := []; let mut N := 0
    for _ in [0:6] do
      let mut z : Array F := #[]; let mut y : Array F := #[]
      for _ in [0:4] do let (a, r'') := randNat r 2 2147483600; let (b, r3) := randNat r'' 2 2147483600; r := r3; z := z.push a.toUInt64; y := y.push b.toUInt64
      let g : F → Array F := fun T => #[1,0,0,0, 0,1,0,0, 0,0,1,0, 0,0,0,T]
      let T := su 0 (dv (a_ z[3]!) (ad (ad (a_ z[0]!) (a_ z[1]!)) (a_ z[2]!)))
      let (k, M) := table n sort (g T) z; N := k; l := nothing k M :: l
      let (k, M) := table n sort (g y[0]!) z; l2 := nothing k M :: l2
      let (k, M) := table n sort (g y[0]!) #[1,1,1,1]; l3 := nothing k M :: l3
      let lean : Array F := #[1,y[0]!,y[1]!,y[2]!, y[0]!,1,y[3]!,y[1]!, y[1]!,y[3]!,1,y[2]!, y[2]!,y[1]!,y[2]!,3]
      let (k, M) := table n sort lean #[1,1,1,1]; l4 := nothing k M :: l4
    IO.println s!"{nm}: {n.cells.length} cells, sizes together {n.cells.foldl (fun s c => s + size n c) 0}, {N} lengths for {places} places. Free: off the rule {l2.eraseDups} (moves {4*places}), on it {l.eraseDups}; the same change everywhere, right angles {l3.eraseDups}, leaning {l4.eraseDups}"
