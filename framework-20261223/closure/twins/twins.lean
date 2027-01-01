import Std.Data.HashMap
/- Are both twins in a thing's own past? All things are made, round by round (T n = all of depth n at most), each counts once.
   twins.bin [0 | 1 | bound] : 1. how many things there are, exactly. 2. things drawn evenly from depth n (n = 1 .. 13): of the made things in their pasts, how many have their twin there too, layer by layer. 3. from which layer on the bound of Past.lean bites. -/
structure Frame where
  name : String
  start : Array Nat        -- what the start things mean
  top : Nat                -- meanings are 1 .. top
  other : Nat → Nat → Bool
def bit (x k : Nat) : Nat := (x >>> k) % 2
/-- J of the framework session's twins_in_past.py: lab x & y -/
def byJ (J : Array Nat) (x y : Nat) : Bool := let L := (List.range J.size).foldl (fun L k => if bit x k == 1 then L ^^^ J[k]! else L) 0; (List.range J.size).foldl (fun s k => s + bit (L &&& y) k) 0 % 2 == 1
def frames : List Frame := [⟨"one pair: x and z", #[1, 2], 3, byJ #[2, 1]⟩, ⟨"two linked pairs (the start set of the framework session's count)", #[1, 2, 4, 8, 5], 15, byJ #[2, 1, 8, 4]⟩]
/-- |T n v| for n = 0 .. d -/
def counts (F : Frame) (d : Nat) : Array (Array Nat) := Id.run do
  let s := (Array.range (F.top+1)).map fun v => (F.start.filter (· == v)).size; let mut T := #[s]
  for n in [0:d] do
    let c := T[n]!; T := T.push ((Array.range (F.top+1)).map fun v => if v == 0 then 0 else (List.range F.top).foldl (fun t i => let p := i+1; let q := p ^^^ v; if q != 0 && F.other p q then t + c[p]! * c[q]! else t) s[v]!)
  return T
def next (s : UInt64) : UInt64 := let s := s ^^^ (s <<< 13); let s := s ^^^ (s >>> 7); s ^^^ (s <<< 17)
/-- an even draw below n -/
def draw (n : Nat) (s : UInt64) : Nat × UInt64 := Id.run do
  let mut x := 0; let mut s := s; for _ in [0 : n.log2 / 32 + 3] do { s := next s; x := x * 4294967296 + (s >>> 32).toNat }
  return (x % n, s)
abbrev Book := Std.HashMap (Nat × Nat) Nat   -- the two makers -> the number of the thing
/-- one thing of T n that means v, drawn evenly; lay = (steps down, number) of all made things in it -/
partial def one (F : Frame) (T : Array (Array Nat)) (n v at_ : Nat) (st : UInt64 × Book × Array (Nat × Nat)) : Nat × (UInt64 × Book × Array (Nat × Nat)) := Id.run do
  let (s, b, lay) := st; let (x, s) := draw (T[n]![v]!) s; let k := T[0]![v]!
  if x < k then return (v * 100 + x + 1, (s, b, lay))           -- a start thing
  let mut x := x - k
  for i in [0:F.top] do
    let p := i+1; let q := p ^^^ v
    if q != 0 && F.other p q then
      let w := T[n-1]![p]! * T[n-1]![q]!
      if x < w then
        let (l, st) := one F T (n-1) p (at_+1) (s, b, lay); let (r, (s, b, lay)) := one F T (n-1) q (at_+1) st
        let (id, b) := match b.get? (l, r) with | some i => (i, b) | none => let i := 10000 + b.size; (i, b.insert (l, r) i)
        return (id, (s, b, lay.push (at_, id)))
      x := x - w
  return (0, (s, b, lay))
/-- 2 ^ x, rough -/
def log2f (n : Nat) : Float := let k := n.log2; if k < 60 then Float.log2 n.toFloat else Float.log2 (n >>> (k-52)).toFloat + (k-52).toFloat
/-- from which depth k on is the bound 4 ^ (n - k + 1) / m k below 1 in 1000? m k = the least |T k v|; beyond depth 13 by m (k+1) >= d m k ^ 2 -/
def low (F : Frame) (n : Nat) : Nat × Float := Id.run do
  let T := counts F 13; let d := (List.range F.top).foldl (fun t i => if (i+1) ^^^ 1 != 0 && F.other (i+1) ((i+1) ^^^ 1) then t+1 else t) 0
  let mut l := 0.0
  for k in [0:n+1] do
    l := if k < 14 then log2f ((List.range F.top).foldl (fun m i => min m T[k]![i+1]!) T[k]![1]!) else 2 * l + log2f d
    let b := 2 * (n - k + 1).toFloat - l; if b < -9.97 then return (k, b)
  return (n+1, 0)
/-- the same share by a rough count: 2 ^ (n-k) draws at k up from the start, spread evenly over the things that are there -/
def rough (F : Frame) (n : Nat) : Float := Id.run do
  let T := counts F 13; let mut a := 0.0; let mut b := 0.0
  for k in [1:min n 13 + 1] do
    let N := Float.exp2 (log2f (T[k]!.foldl (· + ·) 0 - T[k-1]!.foldl (· + ·) 0)); let m := Float.exp2 (n - k).toFloat; let r := m / N; let p := if r < 1e-9 then r else 1 - Float.exp (-r); let c := if r < 1e-9 then m else N * p
    a := a + c * p; b := b + c
  return Float.round (1000 * a / b) / 10
def main (args : List String) : IO Unit := do
  if args == ["bound"] then
    for F in frames do
      IO.println s!"{F.name}"
      for n in [5, 10, 20, 50, 100, 1000, 1000000] do { let (k, b) := low F n; IO.println s!"  depth {n}: but for the lowest {k} layers the past is a pick of twins, with at most 2 ^ {Float.round b} of the things left out" }
      IO.println s!"  rough share of made things in a past that have their twin there, in %, for depth 2, 3 .. 40: {(List.range 39).map fun i => rough F (i+2)}"
    return
  let only := (args.head?.bind String.toNat?).getD 9
  for (F, fi) in frames.zip [0, 1] do if only == 9 || only == fi then
    let T := counts F 1; let T := if T.size > 0 then counts F 13 else T
    let all := T.map fun c => c.foldl (· + ·) 0
    IO.println s!"{F.name}: things of depth 0, 1, 2, 3, 4 at most: {(all.toList.take 5)}"
    let mut s : UInt64 := 88172645463325252 + 977 * fi.toUInt64
    for n in [1:14] do
      let many := if n < 9 then 3000 else if n < 12 then 300 else 60
      let mut one_ := 0; let mut both := 0; let mut lay1 := Array.mkArray 14 0; let mut lay2 := Array.mkArray 14 0; let mut twice := 0
      for _ in [0:many] do
        -- depth just n: draw from T n until the thing is not in T (n-1); nearly all are not
        let mut okd := false; let mut got : Book × Array (Nat × Nat) := ({}, #[])
        while !okd do
          let (x, s') := draw all[n]! s; s := s'; let mut x := x; let mut v := 0
          for w in [1:F.top+1] do if v == 0 then { if x < T[n]![w]! then v := w else x := x - T[n]![w]! }
          let (_, (s', b, lay)) := one F T n v 0 (s, {}, #[]); s := s'; got := (b, lay)
          okd := lay.any fun (a, _) => a == n-1
        let (b, lay) := got; let mut back : Std.HashMap Nat (Nat × Nat) := {}; for (k, i) in b.toList do back := back.insert i k
        -- each made thing once, at its highest place
        let mut hi : Std.HashMap Nat Nat := {}; for (a, i) in lay do { let c := (hi.get? i).getD 999; if a < c then hi := hi.insert i a; if c < 999 then twice := twice + 1 }
        for (i, a) in hi.toList do
          let (l, r) := (back.get? i).getD (0, 0)
          if b.contains (r, l) then both := both + 1; lay2 := lay2.modify a (· + 1) else one_ := one_ + 1
          lay1 := lay1.modify a (· + 1)
      let pct := fun (a b : Nat) => if b == 0 then "-" else s!"{Float.round (a.toFloat / b.toFloat * 1000) / 10}"
      IO.println s!"  depth {n}, {many} things: made things in their pasts {one_ + both}, with the twin there too {both} ({pct both (one_ + both)} %). By steps down 0, 1, 2 ..: {(List.range n).map fun a => pct lay2[a]! lay1[a]!}"
      (← IO.getStdout).flush
