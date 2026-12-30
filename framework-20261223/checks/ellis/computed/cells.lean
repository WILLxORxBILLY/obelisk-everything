/- A closed net of real cells: 3 x 3 x 3 cubes, each cut into six cells of four places. 27 places, 189 edges, 162 cells. Only the lengths of the edges are given. The angles of the cells follow from them, and so does the gap at each edge: a full turn less the angles round it. The store: - sum over the edges of (1 - g F) * length * gap. F at an edge = the mean of F at its two places.
The argument is a whole number n: F is at most 1 / n. Prints: the gaps when flat; whether the gaps answer alike both ways; what moved places do; how far the store is from rest if the lengths are stretched by s F, for some s; and the rule that is left for F. -/
def N := 3
def pi : Float := 3.141592653589793
def vid (x y z : Nat) : Nat := (x % N) + N * ((y % N) + N * (z % N))
def co (v : Nat) : Nat × Nat × Nat := (v % N, (v / N) % N, v / (N * N))
/-- the edge from v along the step t = (t % 2, t / 2 % 2, t / 4), t = 1 .. 7 -/
def eid (v t : Nat) : Nat := 7 * v + (t - 1)
def add (v t : Nat) : Nat := let (x, y, z) := co v; vid (x + t % 2) (y + t / 2 % 2) (z + t / 4)
/-- each cell: for its four places in a row 0 < a < a + b < 7 the six edges 01 02 03 12 13 23 -/
def cells : Array (Array Nat) := Id.run do
  let mut out := #[]
  for v in [0:N*N*N] do for (a, b) in [(1, 2), (1, 4), (2, 1), (2, 4), (4, 1), (4, 2)] do
    let p := add v a; let q := add v (a + b)
    out := out.push #[eid v a, eid v (a + b), eid v 7, eid p b, eid p (7 - a), eid q (7 - a - b)]
  return out
def nE := 7 * N * N * N
/-- the angle of a cell at its edge u, from the six squared lengths: u, p, q from one place, and the three across: up, uq, pq -/
def angle (u p q up uq pq : Float) : Float :=
  let a := (u + p - up) / 2; let b := (u + q - uq) / 2; let c := (p + q - pq) / 2
  Float.acos ((c - a * b / u) / Float.sqrt ((p - a * a / u) * (q - b * b / u)))
def gaps (l : FloatArray) : FloatArray := Id.run do
  let mut g : FloatArray := ⟨Array.mkArray nE (2 * pi)⟩
  for c in cells do
    let s := fun (i : Nat) => let x := l.get! (c[i]!); x * x
    let sub := fun (g : FloatArray) (i : Nat) (x : Float) => g.set! c[i]! (g.get! c[i]! - x)
    -- edges 0:01 1:02 2:03 3:12 4:13 5:23
    g := sub g 0 (angle (s 0) (s 1) (s 2) (s 3) (s 4) (s 5)); g := sub g 1 (angle (s 1) (s 0) (s 2) (s 3) (s 5) (s 4)); g := sub g 2 (angle (s 2) (s 0) (s 1) (s 4) (s 5) (s 3))
    g := sub g 3 (angle (s 3) (s 0) (s 4) (s 1) (s 5) (s 2)); g := sub g 4 (angle (s 4) (s 0) (s 3) (s 2) (s 5) (s 1)); g := sub g 5 (angle (s 5) (s 1) (s 3) (s 2) (s 4) (s 0))
  return g
def store (g : Float) (F l : FloatArray) : Float := let e := gaps l; (List.range nE).foldl (fun t i => t - (1 - g * F.get! i) * l.get! i * e.get! i) 0
def main (args : List String) : IO Unit := do
  let flat : FloatArray := ⟨(Array.range nE).map fun i => let t := i % 7 + 1; Float.sqrt (Float.ofNat (t % 2 + t / 2 % 2 + t / 4))⟩
  let big := fun (a : FloatArray) => a.data.foldl (fun m x => max m x.abs) 0
  IO.println s!"{N*N*N} places, {nE} edges, {cells.size} cells. Flat: largest gap {big (gaps flat)}"
  let d := 1e-5
  let A : Array FloatArray := (Array.range nE).map fun f => let u := gaps (flat.set! f (flat.get! f + d)); let v := gaps (flat.set! f (flat.get! f - d)); ⟨(Array.range nE).map fun e => (u.get! e - v.get! e) / (2 * d)⟩
  let mut m := 0.0; let mut asym := 0.0; let mut weight := 0.0
  for f in [0:nE] do
    let mut t := 0.0
    for e in [0:nE] do m := max m (A[f]!.get! e).abs; asym := max asym (A[f]!.get! e - A[e]!.get! f).abs; t := t + flat.get! e * A[f]!.get! e
    weight := max weight t.abs
  IO.println s!"answer of the gaps: largest {m}; largest difference both ways {asym}; lengths times gaps, largest sum {weight}"
  let mut g := mkStdGen 4; let rnd := fun (g : StdGen) => let (r, g') := randNat g 0 2000; (Float.ofNat r / 1000 - 1, g')
  let mut X : Array Float := #[]; for _ in [0:3*N*N*N] do let (r, g') := rnd g; g := g'; X := X.push (0.15 * r)
  let moved : FloatArray := ⟨(Array.range nE).map fun i => let v := i / 7; let t := i % 7 + 1; let q := add v t
    let c := fun (k : Nat) (s : Nat) => let x := Float.ofNat s + X[3*q+k]! - X[3*v+k]!; x * x
    Float.sqrt (c 0 (t % 2) + c 1 (t / 2 % 2) + c 2 (t / 4))⟩
  IO.println s!"places moved by up to 0.15 each way: lengths change by up to {big ⟨(Array.range nE).map fun i => moved.get! i - flat.get! i⟩}, largest gap {big (gaps moved)}"
  let size := 1.0 / Float.ofNat (args.head!.toNat!)   -- F is at most this large
  let mut P : Array Float := #[]; for _ in [0:N*N*N] do let (r, g') := rnd g; g := g'; P := P.push (size * r)
  let F : FloatArray := ⟨(Array.range nE).map fun i => (P[i / 7]! + P[add (i / 7) (i % 7 + 1)]!) / 2⟩
  for pace in [1.0, 0.5, 0.0] do
    let slope := fun (s : Float) => let l : FloatArray := ⟨(Array.range nE).map fun i => flat.get! i * (1 + s * F.get! i)⟩
      (Array.range nE).map fun f => (store pace F (l.set! f (l.get! f + d)) - store pace F (l.set! f (l.get! f - d))) / (2 * d) / size
    let r0 := slope 0; let r1 := slope 1
    let up := (List.range nE).foldl (fun t i => t + r0[i]! * (r0[i]! - r1[i]!)) 0; let dn := (List.range nE).foldl (fun t i => t + (r0[i]! - r1[i]!) * (r0[i]! - r1[i]!)) 0
    let far := fun (s : Float) => (slope s).foldl (fun m x => max m x.abs) 0
    IO.println s!"store of the lengths slowed by {pace} F. Farthest from rest, lengths stretched by 0, 0.5 F, 0.9 F, F, 1.1 F: {[0, 0.5, 0.9, 1, 1.1].map far}. Best ratio: {up / dn}"
  let W := fun (p : Nat) => (Array.range nE).map fun i => (if i / 7 == p then 0.5 else 0.0) * flat.get! i + (if add (i / 7) (i % 7 + 1) == p then 0.5 else 0.0) * flat.get! i
  let w0 := W 0
  IO.println "the rule left for F: how the place (0,0,0) reads the places at (x,y,z), with 2 for -1:"
  let mut line := ""
  for p in [0:N*N*N] do
    let wp := W p; let mut t := 0.0
    for f in [0:nE] do if wp[f]! != 0 then for e in [0:nE] do t := t + w0[e]! * A[f]!.get! e * wp[f]!
    line := line ++ s!"{co p}: {t}; "
  IO.println line
