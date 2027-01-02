/- The same as waves.lean without any rounding. All that is asked is an equation between fractions in z = e^(i k) for the four steps and in T. So it can be tested in whole numbers up to multiples of a large prime p = 2^31 - 1, with z any number and its mirror 1/z. If the equation did not hold for all, a point by chance would show it with odds of about ten million to one, each time.
   With  a (z) = 2 - z - 1/z  = 4 sin² (k/2)  the rule of TRACE.md is  a (z4) = - T (a (z1) + a (z2) + a (z3)).
   How many waves does M send to nothing? -/
abbrev F := UInt64
def p : F := 2147483647
@[inline] def ad (a b : F) : F := (a + b) % p
@[inline] def su (a b : F) : F := (a + p - b) % p
@[inline] def mu (a b : F) : F := (a * b) % p
def inv (a : F) : F := (List.range 31).reverse.foldl (fun r k => let r := mu r r; if ((p - 2) >>> k.toUInt64) &&& 1 == 1 then mu r a else r) 1
def dv (a b : F) : F := mu a (inv b)
def perms : List (List Nat) := (List.range 4).flatMap fun a => (List.range 4).flatMap fun b => (List.range 4).flatMap fun c => (List.range 4).filterMap fun d => if a != b && a != c && a != d && b != c && b != d && c != d then some [a,b,c,d] else none
def sq (T : F) (v : Nat) : F := (List.range 4).foldl (fun s i => if (v >>> i) % 2 == 1 then ad s (if i == 3 then T else 1) else s) 0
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
def cell (T : F) (v : Array Nat) : Array F := Id.run do
  let s := fun (i j : Nat) => sq T (v[i]! ^^^ v[j]!)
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
      for ((x, y), d) in part do let q := (pairs5.findIdx? (· == (x, y))).getD 0; K := K.modify (q*10+e) (su · (dv (mu d n) (mu 4 det)))
  return K
def table (T : F) (z : Array F) : Array F := Id.run do
  let ph := (Array.range 16).map fun v => (List.range 4).foldl (fun q i => if (v >>> i) % 2 == 1 then mu q z[i]! else q) 1
  let mut M : Array F := Array.mkArray 225 0
  for q in perms do
    let v := (List.range 5).toArray.map fun k => (q.take k).foldl (fun a b => a ||| (1 <<< b)) 0; let K := cell T v
    for e in [0:10] do for f in [0:10] do
      let (i, j) := pairs5[e]!; let (a, b) := pairs5[f]!
      let t := (v[i]! ^^^ v[j]!) - 1; let u := (v[a]! ^^^ v[b]!) - 1
      M := M.modify (t*15+u) fun m => ad m (mu K[e*10+f]! (dv ph[v[a]!]! ph[v[i]!]!))
  return M
def nothing (n : Nat) (M : Array F) : Nat := Id.run do   -- n less the rank
  let mut a := M; let mut row := 0
  for c in [0:n] do
    let mut q := n; for r in [row:n] do if q == n && a[r*n+c]! != 0 then q := r
    if q < n then
      for k in [0:n] do let t := a[row*n+k]!; a := a.set! (row*n+k) a[q*n+k]!; a := a.set! (q*n+k) t
      let d := inv a[row*n+c]!
      for r in [row+1:n] do let f := mu a[r*n+c]! d; if f != 0 then for k in [c:n] do a := a.set! (r*n+k) (su a[r*n+k]! (mu f a[row*n+k]!))
      row := row + 1
  return n - row
def a (z : F) : F := su (su 2 z) (inv z)
def main : IO Unit := do
  let mut g := mkStdGen 2026; let mut on : List Nat := []; let mut offr : List Nat := []; let mut third : List Nat := []; let mut long := true
  for _ in [0:200] do
    let mut z : Array F := #[]
    for _ in [0:4] do let (r, g') := randNat g 2 2147483600; g := g'; z := z.push r.toUInt64
    let T := su 0 (dv (a z[3]!) (ad (ad (a z[0]!) (a z[1]!)) (a z[2]!)))
    let M := table T z; on := nothing 15 M :: on; for k in [0:15] do if M[14*15+k]! != 0 || M[k*15+14]! != 0 then long := false
    let (r, g') := randNat g 2 2147483600; g := g'; offr := nothing 15 (table r.toUInt64 z) :: offr
    -- T = -1/3 and the rule solved for the third step: a (z3) = 3 a (z4) - a (z1) - a (z2) needs a root; try until there is one is not needed: corner to corner is on it
    third := nothing 15 (table (su 0 (inv 3)) #[z[0]!, z[0]!, z[0]!, z[0]!]) :: third
  let show_ := fun (l : List Nat) => (List.range 16).filterMap fun n => let c := l.filter (· == n) |>.length; if c > 0 then some (n, c) else none
  IO.println s!"(waves sent to nothing, how often in 200 tries by chance). On the rule: {show_ on}. Off the rule, any tick: {show_ offr}. T = -1/3 from corner to corner: {show_ third}"
  IO.println s!"the row and column of the longest link are all nothing: {long}"
