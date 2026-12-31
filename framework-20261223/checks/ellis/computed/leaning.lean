/- As waves.lean, but the boxes may lean. g = the table of a box: g i j = edge i times edge j. All 15 links of a box follow from g, and every gap is nothing, so each such net is flat and costs nothing. Speeds are measured beside the long waves of the same net. -/
abbrev C := Float × Float
@[inline] def cm (a b : C) : C := (a.1*b.1 - a.2*b.2, a.1*b.2 + a.2*b.1)
def perms : List (List Nat) := (List.range 4).flatMap fun a => (List.range 4).flatMap fun b => (List.range 4).flatMap fun c => (List.range 4).filterMap fun d => if a != b && a != c && a != d && b != c && b != d && c != d then some [a,b,c,d] else none
def bit (v i : Nat) : Float := if (v >>> i) % 2 == 1 then 1 else 0
abbrev G4 := Array Float
def dotv (g : G4) (a b : Nat) : Float := (List.range 4).foldl (fun s i => (List.range 4).foldl (fun s j => s + bit a i * bit b j * g[i*4+j]!) s) 0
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
def cell (T : G4) (v : Array Nat) : Array Float := Id.run do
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
def build (T : G4) : Net := ⟨(perms.map fun p => let v := (List.range 5).toArray.map fun k => (p.take k).foldl (fun a b => a ||| (1 <<< b)) 0; (v, cell T v)).toArray⟩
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
def moves (k : Array Float) : Array C := Id.run do
  let mut N : Array C := Array.mkArray 60 (0, 0)
  for t in [1:16] do let a := bit t 0 * k[0]! + bit t 1 * k[1]! + bit t 2 * k[2]! + bit t 3 * k[3]!
                     for i in [0:4] do let w := bit t i; N := N.set! ((t-1)*4+i) (w * (Float.cos a - 1), w * Float.sin a)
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
def lifted (n : Net) (k : Array Float) : Array C := Id.run do
  let M := table n k; let N := moves k
  return (Array.range 225).map fun z => let i := z / 15; let j := z % 15
    (List.range 4).foldl (fun s a => let x := N[i*4+a]!; let y := N[j*4+a]!; let r := cm x (y.1, -y.2); (s.1 + r.1, s.2 + r.2)) M[z]!
def below (n : Net) (k : Array Float) : Nat := ((own 15 (lifted n k)).filter (· < 0)).size / 2
/-- the paces, beside the long waves, at which a wave runs: k u = the four steps for the pace u -/
def paces (n : Net) (k : Float → Array Float) (lo hi : Float) : List Float := Id.run do
  let count := fun u => below n (k u); let mut out := []; let steps := 24
  let mut a := lo; let mut c := count lo
  for i in [1:steps+1] do
    let b := lo + (hi - lo) * i.toFloat / steps.toFloat; let d := count b
    for _ in [0:4] do if d != c then   -- more than one may lie in this part
      let mut l := a; let mut h := b
      for _ in [0:22] do let m := (l+h)/2; if count m == c then l := m else h := m
      out := out ++ [(l+h)/2]; a := h; c := count h
    a := b; c := d
  return out
def show_ (name : String) (g : G4) (k : Float → Float → Array Float) (Ks : List Float) (span : Float) : IO Unit := do
  let n := build g; let mut out := name ++ ":"
  for K in Ks do out := out ++ s!"  K={K}: {(paces n (k K) (1 - span*K*K) (1 + span*K*K)).map fun u => (u - 1) / (K*K)}"
  IO.println out
def main (args : List String) : IO Unit := do
  if args.head! == "paper" then
    -- g = 1 - (all ones), the box of Washburn and Allahyarov with their kappa = 1; time runs along the longest link
    let g : G4 := (Array.range 16).map fun z => (if z/4 == z%4 then 1 else 0) - 1
    let r := Float.sqrt 3 / 2; let e := Float.sqrt 12
    for (name, q) in ([("face way", #[0.5,0.5,-0.5,-0.5]), ("threefold way", #[3/e,-1/e,-1/e,-1/e]), ("threefold way, back", #[-3/e,1/e,1/e,1/e])] : List (String × Array Float)) do
      show_ name g (fun K u => q.map fun x => r*u*K + K*x) [0.05, 0.1] 3.1
  else
    let s := (args[1]!.toNat!).toFloat / 100; let T := -1.0/3; let tick := Float.sqrt (-T)
    -- the links x and y lean toward each other: x times y = s. The tick stays upright.
    let g : G4 := #[1,s,0,0, s,1,0,0, 0,0,1,0, 0,0,0,T]; let D := 1 - s*s
    for (name, q) in ([("along z", #[0,0,1]), ("along x", #[1.0,0,0]), ("across +x+y", #[1.0,1,0]), ("across +x-y", #[1.0,-1,0]), ("corner +x+y+z", #[1.0,1,1]), ("corner +x-y+z", #[1.0,-1,1])] : List (String × Array Float)) do
      let a : Float := q[0]!; let b : Float := q[1]!; let c : Float := q[2]!; let l : Float := Float.sqrt ((a*a + b*b - (2.0:Float)*s*a*b)/D + c*c)
      show_ s!"lean {s}, {name}" g (fun K u => #[K*q[0]!/l, K*q[1]!/l, K*q[2]!/l, -u*K*tick]) [0.2] 0.6
