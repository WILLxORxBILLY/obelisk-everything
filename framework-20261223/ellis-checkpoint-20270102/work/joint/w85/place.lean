import Std.Data.HashMap
/- Place and bend in one past, if the start has room. The start: an endless row, each item joins a point and the next. Then a thing is a way from one point to another (Place.lean, two_ends), and [p, q] joins two ways at a common point.
   rows.bin N MANY : things of depth N, drawn evenly (each thing of depth N at most once, one of its ends at the point 0). For each layer of their pasts: how long are the things there, how far apart are they, and how many have their twin in the same past?
   rows.bin count : how many things of one meaning there are, layer by layer -/
def next (s : UInt64) : UInt64 := let s := s ^^^ (s <<< 13); let s := s ^^^ (s >>> 7); s ^^^ (s <<< 17)
def unit (s : UInt64) : Float := (s >>> 11).toNat.toFloat / 9007199254740992.0
/-- g k = how many things of depth k at most join 0 and l (as part of all), for |l| <= 2^k; st k = the part of the start thing among those with l = 1; lg = log2 of all -/
structure Level where
  g : FloatArray     -- index l + w
  w : Nat
  st : Float
  lg : Float
instance : Inhabited Level := ⟨⟨⟨#[]⟩, 0, 0, 0⟩⟩
def levels (N : Nat) : Array Level := Id.run do
  let mut L : Array Level := #[⟨⟨#[0.5, 0, 0.5]⟩, 1, 1, 1⟩]
  for k in [0:N] do
    let a := L[k]!; let w := 2 * a.w; let mut r : FloatArray := ⟨Array.mkArray (2*w+1) 0⟩
    for i in [0:a.g.size] do { let x := a.g.get! i; if x > 1e-300 then for j in [0:a.g.size] do { let y := a.g.get! j; if y > 1e-300 then r := r.set! (i+j) (r.get! (i+j) + 2*x*y) } }
    r := r.set! w 0                                        -- a way back to its own beginning means nothing: never made
    let s := Float.exp2 (-2 * a.lg)                        -- the start thing, beside the square of all
    r := r.set! (w+1) (r.get! (w+1) + s); r := r.set! (w-1) (r.get! (w-1) + s)
    let z := r.data.foldl (· + ·) 0; L := L.push ⟨⟨r.data.map (· / z)⟩, w, s / r.get! (w+1), 2 * a.lg + Float.log2 z⟩
  return L
def at_ (v : Level) (l : Int) : Float := let i := l + Int.ofNat v.w; if i < 0 then 0 else v.g.data.getD i.toNat 0
abbrev Book := Std.HashMap (Nat × Nat) Nat
/-- one thing of depth k at most that joins a and b -/
partial def one (L : Array Level) (k : Nat) (a b : Int) (down : Nat) (st : UInt64 × Book × Array (Nat × Nat × Int × Int)) : Nat × (UInt64 × Book × Array (Nat × Nat × Int × Int)) := Id.run do
  let (s, bk, out) := st; let d := b - a; let leaf := (2 * (min a b + 1000000)).toNat * 2 + 1
  let s := next s
  if d.natAbs == 1 && unit s < L[k]!.st then return (leaf, (s, bk, out.push (down, leaf, a, b)))
  let u := L[k-1]!; let mut z := 0.0; let lo := max (-(Int.ofNat u.w)) (d - u.w); let hi := min (Int.ofNat u.w) (d + u.w)
  for i in [0:(hi - lo + 1).toNat] do let c := lo + i; if c != 0 && c != d then z := z + at_ u c * at_ u (d - c)
  let s := next s; let mut r := unit s * z; let mut pick := 0
  for i in [0:(hi - lo + 1).toNat] do let c := lo + i; if c != 0 && c != d && r >= 0 then { let p := at_ u c * at_ u (d - c); if p > 0 then { r := r - p; pick := c } }
  let (x, st) := one L (k-1) a (a + pick) (down+1) (s, bk, out); let (y, (s, bk, out)) := one L (k-1) (a + pick) b (down+1) st
  let s := next s; let (p, q) := if unit s < 0.5 then (x, y) else (y, x)
  let (id, bk) := match bk.get? (p, q) with | some i => (i, bk) | none => let i := 2 * (bk.size + 1); (i, bk.insert (p, q) i)
  return (id, (s, bk, out.push (down, id, a, b)))
def r1 (x : Float) : Float := Float.round (x * 10) / 10
def main (args : List String) : IO Unit := do
  if args == ["count"] then
    let L := levels 9
    for k in [0:10] do
      let v := L[k]!; let of := fun (l : Int) => v.lg + Float.log2 (at_ v l)
      let sp := Float.sqrt ((List.range v.g.size).foldl (fun t i => t + v.g.get! i * (i.toFloat - v.w.toFloat) * (i.toFloat - v.w.toFloat)) 0)
      IO.println s!"depth {k} at most: 2 ^ {r1 v.lg} things begin at one point; 2 ^ {r1 (of 1)} of them join it to the next; usual length {r1 sp} links"
    return
  let N := args[0]!.toNat!; let many := args[1]!.toNat!; let L := levels N; let mut s : UInt64 := 88172645463325252
  let mut len := Array.mkArray (N+1) 0.0; let mut cnt := Array.mkArray (N+1) 0; let mut far := Array.mkArray (N+1) 0.0; let mut twin := Array.mkArray (N+1) 0; let mut diff := Array.mkArray (N+1) 0
  for _ in [0:many] do
    s := next s; let v := L[N]!; let mut u := unit s; let mut l : Int := 1
    for i in [0:v.g.size] do { if u >= 0 && v.g.get! i > 0 then { l := Int.ofNat i - v.w; u := u - v.g.get! i } }
    let (_, (s', bk, out)) := one L N 0 l 0 (s, {}, #[]); s := s'
    let mut back : Std.HashMap Nat (Nat × Nat) := {}; for (k, i) in bk.toList do back := back.insert i k
    let mut hi : Std.HashMap Nat Nat := {}; let mut m1 := Array.mkArray (N+1) 0.0; let mut m2 := m1; let mut c0 := Array.mkArray (N+1) 0
    for (d, i, a, b) in out do
      let x := Float.ofInt (b - a); len := len.modify d (· + x*x); cnt := cnt.modify d (· + 1)
      let mid := Float.ofInt (a + b) / 2; m1 := m1.modify d (· + mid); m2 := m2.modify d (· + mid*mid); c0 := c0.modify d (· + 1)
      if i % 2 == 0 then { let c := (hi.get? i).getD 999; if d < c then hi := hi.insert i d }
    for d in [0:N+1] do { let n := c0[d]!.toFloat; if n > 0 then far := far.modify d (· + (m2[d]! / n - (m1[d]! / n) * (m1[d]! / n))) }
    for (i, d) in hi.toList do { let (p, q) := (back.get? i).getD (0, 0); diff := diff.modify d (· + 1); if bk.contains (q, p) then twin := twin.modify d (· + 1) }
  IO.println s!"endless row, {many} things of depth {N} at most"
  for d in [0:N+1] do
    let n := cnt[d]!.toFloat
    IO.println s!"  {d} steps down: {r1 (n / many.toFloat)} things, usual length {r1 (Float.sqrt (len[d]! / n))} links, usual distance from their middle {r1 (Float.sqrt (far[d]! / many.toFloat))} links, twin in the same past {if diff[d]! == 0 then "-" else toString (r1 (100 * twin[d]!.toFloat / diff[d]!.toFloat))} %"
