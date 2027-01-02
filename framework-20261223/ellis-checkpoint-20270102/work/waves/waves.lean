/- Short waves of the lengths, from area × gap alone. The plain net in four directions: each box (three links of length 1 and one tick) is cut into 24 cells. Each place has 15 links. T = the square of a tick (below 0 for a tick, -1/3 in TICK.md).
   For small changes z of the squared lengths of a wave the store is z* M z. In one cell the part is - Σ over triangles (change of area) × (change of angle). With the Gram table g of a cell, G = its inverse for the five corners, and det h = the square of twice the area:
     change of area × change of angle = √det g / (4 det h) × (change of det h) × (change of G_ij - G_ij/2 (change of G_ii / G_ii + change of G_jj / G_jj)),   i, j = the two corners not on the triangle.
   √det g is the same for all cells, so all is a fraction in T, and holds for ticks as well as for links.
   Moving the places changes nothing: that gives four waves z that M sends to nothing (tested). M + N N* lifts them. The longest link of a box (the last of the 15) has nothing in its row and column (tested), so it is left out below. A wave of the news is a pace where one more own value of M goes through nothing. -/
abbrev C := Float × Float
@[inline] def cm (a b : C) : C := (a.1*b.1 - a.2*b.2, a.1*b.2 + a.2*b.1)
def pi : Float := 3.141592653589793
def perms : List (List Nat) := (List.range 4).flatMap fun a => (List.range 4).flatMap fun b => (List.range 4).flatMap fun c => (List.range 4).filterMap fun d => if a != b && a != c && a != d && b != c && b != d && c != d then some [a,b,c,d] else none
def bit (v i : Nat) : Float := if (v >>> i) % 2 == 1 then 1 else 0
def dotv (T : Float) (a b : Nat) : Float := bit a 0 * bit b 0 + bit a 1 * bit b 1 + bit a 2 * bit b 2 + T * bit a 3 * bit b 3
def pairs5 : Array (Nat × Nat) := ((List.range 5).flatMap fun i => (List.range 5).filterMap fun j => if i < j then some (i, j) else none).toArray
def inv4 (g : Array Float) : Array Float := Id.run do   -- 4 × 4, by elimination
  let mut a := g; let mut b := (Array.range 16).map fun k => if k / 4 == k % 4 then 1.0 else 0.0
  for c in [0:4] do
    let mut p := c; for r in [c:4] do if a[r*4+c]!.abs > a[p*4+c]!.abs then p := r
    for k in [0:4] do let t := a[c*4+k]!; a := a.set! (c*4+k) a[p*4+k]!; a := a.set! (p*4+k) t; let t := b[c*4+k]!; b := b.set! (c*4+k) b[p*4+k]!; b := b.set! (p*4+k) t
    let d := a[c*4+c]!; for k in [0:4] do a := a.set! (c*4+k) (a[c*4+k]! / d); b := b.set! (c*4+k) (b[c*4+k]! / d)
    for r in [0:4] do if r != c then let f := a[r*4+c]!; for k in [0:4] do a := a.set! (r*4+k) (a[r*4+k]! - f * a[c*4+k]!); b := b.set! (r*4+k) (b[r*4+k]! - f * b[c*4+k]!)
  return b
/-- the table of one cell over its ten links (without √det g) -/
def cell (T : Float) (v : Array Nat) : Array Float := Id.run do
  let s := fun (i j : Nat) => let d := v[i]! ^^^ v[j]!; dotv T d d
  let g := (Array.range 16).map fun k => (s 0 (k/4+1) + s 0 (k%4+1) - (if k/4 == k%4 then 0 else s (k/4+1) (k%4+1))) / 2
  let q := inv4 g
  let G := (Array.range 25).map fun k => let i := k / 5; let j := k % 5
    if i > 0 && j > 0 then q[(i-1)*4+(j-1)]! else if i == 0 && j == 0 then q.foldl (· + ·) 0 else let m := (max i j) - 1; -(q[m*4]! + q[m*4+1]! + q[m*4+2]! + q[m*4+3]!)
  -- change of G_ij with the squared length of the link (k,l): G_ij changes by (G_ik G_jl + G_il G_jk) / 2
  let dG := fun (i j k l : Nat) => (G[i*5+k]! * G[j*5+l]! + G[i*5+l]! * G[j*5+k]!) / 2
  let mut K := Array.mkArray 100 0.0
  for (i, j) in pairs5 do
    let r := ((List.range 5).filter fun x => x != i && x != j).toArray; let a := r[0]!; let b := r[1]!; let c := r[2]!
    let s1 := s a b; let s2 := s a c; let s3 := s b c; let det := s1*s2 - (s1+s2-s3)*(s1+s2-s3)/4
    let part := [((a, b), (s2+s3-s1)/2), ((a, c), (s1+s3-s2)/2), ((b, c), (s1+s2-s3)/2)]
    for e in [0:10] do
      let (k, l) := pairs5[e]!
      let n := dG i j k l - G[i*5+j]! / 2 * (dG i i k l / G[i*6]! + dG j j k l / G[j*6]!)
      for ((x, y), d) in part do let p := (pairs5.findIdx? (· == (x, y))).getD 0; K := K.modify (p*10+e) (· - d * n / (4 * det))
  return K
structure Net where (cells : Array (Array Nat × Array Float))
def build (T : Float) : Net := ⟨(perms.map fun p => let v := (List.range 5).toArray.map fun k => (p.take k).foldl (fun a b => a ||| (1 <<< b)) 0; (v, cell T v)).toArray⟩
/-- M for the steps k (three links, one tick), as 15 × 15 complex numbers -/
def table (n : Net) (k : Array Float) : Array C := Id.run do
  let ph := (Array.range 16).map fun v => let a := bit v 0 * k[0]! + bit v 1 * k[1]! + bit v 2 * k[2]! + bit v 3 * k[3]!; (Float.cos a, Float.sin a)
  let mut M : Array C := Array.mkArray 225 (0, 0)
  for (v, K) in n.cells do for e in [0:10] do for f in [0:10] do
    let (i, j) := pairs5[e]!; let (a, b) := pairs5[f]!; let x := K[e*10+f]!
    let t := (v[i]! ^^^ v[j]!) - 1; let u := (v[a]! ^^^ v[b]!) - 1; let p := ph[v[i]!]!; let q := ph[v[a]!]!
    M := M.modify (t*15+u) fun m => let r := cm (p.1, -p.2) q; (m.1 + x * r.1, m.2 + x * r.2)
  return M
/-- the four waves that only move the places -/
def moves (T : Float) (k : Array Float) : Array C := Id.run do
  let mut N : Array C := Array.mkArray 60 (0, 0)
  for t in [1:16] do let a := bit t 0 * k[0]! + bit t 1 * k[1]! + bit t 2 * k[2]! + bit t 3 * k[3]!
                     for i in [0:4] do let w := bit t i * (if i == 3 then T else 1); N := N.set! ((t-1)*4+i) (w * (Float.cos a - 1), w * Float.sin a)
  return N
/-- own values of a table A + iB (A even, B odd) by turning the 2n × 2n table; each comes twice -/
def own (n : Nat) (H : Array C) : Array Float := Id.run do
  let m := 2*n; let mut a : FloatArray := ⟨(Array.range (m*m)).map fun z => let i := z / m; let j := z % m; let h := H[(i%n)*n + j%n]!; if i / n == j / n then h.1 else if i < n then -h.2 else h.2⟩
  for _ in [0:14] do
    let mut off := 0.0
    for p in [0:m] do for q in [p+1:m] do
      let x := a.get! (p*m+q); off := off + x*x
      if x.abs > 1e-15 then
        let d := (a.get! (q*m+q) - a.get! (p*m+p)) / (2*x); let t := (if d >= 0 then 1 else -1) / (d.abs + Float.sqrt (d*d + 1)); let c := 1 / Float.sqrt (t*t + 1); let s := t*c
        for r in [0:m] do let u := a.get! (r*m+p); let v := a.get! (r*m+q); a := a.set! (r*m+p) (c*u - s*v); a := a.set! (r*m+q) (s*u + c*v)
        for r in [0:m] do let u := a.get! (p*m+r); let v := a.get! (q*m+r); a := a.set! (p*m+r) (c*u - s*v); a := a.set! (q*m+r) (s*u + c*v)
    if off < 1e-22 then break
  return ((Array.range m).map fun i => a.get! (i*m+i)).qsort (· < ·)
def lifted (n : Net) (T : Float) (k : Array Float) : Array C := Id.run do
  let M := table n k; let N := moves T k
  return (Array.range 225).map fun z => let i := z / 15; let j := z % 15
    (List.range 4).foldl (fun s a => let x := N[i*4+a]!; let y := N[j*4+a]!; let r := cm x (y.1, -y.2); (s.1 + r.1, s.2 + r.2)) M[z]!
def below (n : Net) (T : Float) (k : Array Float) : Nat := let H := lifted n T k; ((own 14 ((Array.range 196).map fun z => H[(z/14)*15 + z%14]!)).filter (· < 0)).size / 2
def main (args : List String) : IO Unit := do
  let T := -1.0 / args.head!.toNat!.toFloat; let tick := Float.sqrt (-T); let n := build T
  -- tests: M is its own mirror, and the moves are sent to nothing
  let k := #[0.7, -0.4, 1.1, 0.5]; let M := table n k; let N := moves T k
  let mut e1 := 0.0; let mut e2 := 0.0; let mut e3 := 0.0
  for i in [0:15] do e3 := max e3 (max (M[i*15+14]!.1.abs + M[i*15+14]!.2.abs) (M[14*15+i]!.1.abs + M[14*15+i]!.2.abs))
  for i in [0:15] do
    for j in [0:15] do let x := M[i*15+j]!; let y := M[j*15+i]!; e1 := max e1 (max (x.1 - y.1).abs (x.2 + y.2).abs)
    for a in [0:4] do let r := (List.range 15).foldl (fun (s : C) j => let r := cm M[i*15+j]! N[j*4+a]!; (s.1 + r.1, s.2 + r.2)) (0, 0); e2 := max e2 (max r.1.abs r.2.abs)
  IO.println s!"tick² = {T}. mirror off by {e1}; moves off by {e2}; longest link off by {e3}"
  for (name, d) in [("+x", #[1.0,0,0]), ("-x", #[-1.0,0,0]), ("+x+y", #[1.0,1,0]), ("+x-y", #[1.0,-1,0]), ("+x+y+z", #[1.0,1,1]), ("-x-y-z", #[-1.0,-1,-1]), ("+x+y-z", #[1.0,1,-1])] do
    let l := Float.sqrt (d[0]!*d[0]! + d[1]!*d[1]! + d[2]!*d[2]!); let mut out := s!"{name}:"
    for K in [0.2, 0.4, 0.8] do
      let count := fun (u : Float) => below n T #[K*d[0]!/l, K*d[1]!/l, K*d[2]!/l, -u*K*tick]
      let c0 := count 0.7; let c1 := count 1.3
      out := out ++ s!"  K={K} below: {c0} -> {c1};"
      -- find where the count changes, one by one
      let mut a := 0.7; let mut c := c0
      for _ in [0:3] do if c != c1 then
        let mut lo := a; let mut hi := 1.3
        for _ in [0:26] do let m := (lo+hi)/2; if count m == c then lo := m else hi := m
        out := out ++ s!" (1-u)/K² = {(1 - (lo+hi)/2) / (K*K)}"; a := hi; c := count (hi + 1e-9)
    IO.println out
