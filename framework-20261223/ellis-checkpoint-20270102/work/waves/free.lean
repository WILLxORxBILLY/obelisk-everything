/- As exact.lean, but the boxes may lean: how many waves cost nothing at steps taken by chance, for boxes of different shapes? Without rounding, by a large prime. -/
abbrev F := UInt64
def p : F := 2147483647
@[inline] def ad (a b : F) : F := (a + b) % p
@[inline] def su (a b : F) : F := (a + p - b) % p
@[inline] def mu (a b : F) : F := (a * b) % p
def inv (a : F) : F := (List.range 31).reverse.foldl (fun r k => let r := mu r r; if ((p - 2) >>> k.toUInt64) &&& 1 == 1 then mu r a else r) 1
def dv (a b : F) : F := mu a (inv b)
def perms : List (List Nat) := (List.range 4).flatMap fun a => (List.range 4).flatMap fun b => (List.range 4).flatMap fun c => (List.range 4).filterMap fun d => if a != b && a != c && a != d && b != c && b != d && c != d then some [a,b,c,d] else none
def sq (g : Array F) (v : Nat) : F := (List.range 4).foldl (fun s i => (List.range 4).foldl (fun s j => if (v >>> i) % 2 == 1 && (v >>> j) % 2 == 1 then ad s g[i*4+j]! else s) s) 0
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
def cell (T : Array F) (v : Array Nat) : Array F := Id.run do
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
def table (T : Array F) (z : Array F) : Array F := Id.run do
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
def main : IO Unit := do
  let mut g := mkStdGen 5
  for (name, on) in [("all right angles, any lengths", []), ("x leans to y only", [(0,1)]), ("x leans to the tick only", [(0,3)]), ("x to y and z to the tick", [(0,1),(2,3)]), ("x to y and x to z", [(0,1),(0,2)]), ("three links lean, the tick upright", [(0,1),(0,2),(1,2)]), ("all lean", [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)])] do
    let mut l : List Nat := []; let mut last := 0
    for _ in [0:40] do
      let mut m : Array F := Array.mkArray 16 0; let mut z : Array F := #[]
      for i in [0:4] do let (r, g') := randNat g 2 2147483600; let (q, g'') := randNat g' 2 2147483600; g := g''; m := m.set! (i*5) r.toUInt64; z := z.push q.toUInt64
      for (i, j) in on do let (r, g') := randNat g 2 2147483600; g := g'; m := (m.set! (i*4+j) r.toUInt64).set! (j*4+i) r.toUInt64
      let M := table m z; l := nothing 15 M :: l; if (List.range 15).all fun k => M[14*15+k]! == 0 then last := last + 1
    let e := l.eraseDups; IO.println s!"{name}: free waves {e} in 40 tries; the longest link in nothing: {last} times"
