/- Many rings from depth. Do counts of them still give the least squares?
   A deep past holds m copies of each link of a ring. Two ways to get many rings round a link from that:
   ALL: every choice of one copy of each of the four links is a ring: m^4 rings, count = product of four sums.
   BLOCKS: N nearer things, each with its own m copies, and a ring lies in one of them: count = sum over N of such products.
   Told: g1 + 2 g2 = t. The least squares say: g1 = t / 5. All ways, each once. The mean of g1 / t is printed for t near 0.5, 1, 2, 4 times its usual size. -/
abbrev D := Array Float     -- weights of - w .. w
def conv (a b : D) : D := Id.run do
  let mut r : D := Array.mkArray (a.size + b.size - 1) 0
  for i in [0:a.size] do { let x := a[i]!; if x != 0 then for j in [0:b.size] do { let y := b[j]!; if y != 0 then r := r.modify (i+j) (· + x*y) } }
  return r
partial def pow (a : D) (n : Nat) : D := if n == 1 then a else if n % 2 == 0 then let h := pow a (n/2); conv h h else conv a (pow a (n-1))
/-- a sum of m signs -/
def walk (m : Nat) : D := pow #[0.5, 0, 0.5] m
/-- the product of two counts -/
def mulD (a b : D) : D := Id.run do
  let p := (a.size-1)/2; let q := (b.size-1)/2; let mut r : D := Array.mkArray (2*p*q+1) 0
  for i in [0:a.size] do { let x := a[i]!; if x != 0 then for j in [0:b.size] do { let y := b[j]!; if y != 0 then { let k := (Int.ofNat i - Int.ofNat p) * (Int.ofNat j - Int.ofNat q) + Int.ofNat (p*q); r := r.modify k.toNat (· + x*y) } } }
  return r
def ring4 (m : Nat) : D := let w := mulD (walk m) (walk m); mulD w w
def row (name : String) (g : D) : IO Unit := do
  let w := (g.size-1)/2; let f := fun (i : Nat) => i.toFloat - w.toFloat
  let sd := Float.sqrt ((List.range g.size).foldl (fun s i => s + g[i]! * f i * f i) 0)
  let mut Z : Array Float := #[0.0,0,0,0]; let mut A := Z; let mut B := Z; let at_ : Array Float := #[0.5, 1.0, 2.0, 4.0]
  let on := (Array.range g.size).filter fun i => g[i]! > 1e-14
  for i in on do for j in on do
    let t := f i + 2 * f j; let u := t.abs / (sd * Float.sqrt 5)
    for k in [0:4] do if (u - at_[k]!).abs < 0.15 * at_[k]! then
      let z := g[i]! * g[j]! * (if t < 0 then -1 else 1); Z := Z.modify k (· + z.abs); A := A.modify k (· + z * f i); B := B.modify k (· + z * t)
  IO.println s!"{name}: {((List.range 4).map fun (k : Nat) => if B[k]! == 0 then "-" else toString (Float.round (A[k]! / B[k]! * 1e4) / 1e4) : List String)}"; (← IO.getStdout).flush
def main (args : List String) : IO Unit := do
  let k := (args.head?.bind String.toNat?).getD 0
  if k == 0 then
    IO.println "mean of g1 / t, where least squares say 0.2, for t near 0.5, 1, 2, 4 times its usual size"
    for m in [3, 5, 10, 20] do row s!"ALL, {m} copies of each link, {m^4} rings round each link" (ring4 m)
  if k == 1 then for N in [4, 16, 64, 256] do row s!"BLOCKS, {N} nearer things with 2 copies, {N*16} rings round each link" (pow (ring4 2) N)
  if k == 2 then for N in [16, 64, 256, 1024] do row s!"BLOCKS, {N} nearer things with 1 copy, {N} rings round each link" (walk N)
