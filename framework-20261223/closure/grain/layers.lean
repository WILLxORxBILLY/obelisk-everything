import Std.Data.HashMap
/- Is there a grain, a smallest size for the place of a bend? First the law of the layers: below which depth do both twins stand in a past? Then: how near can the two ends of a thing above it be? The start: points in a grid of D directions, closed after SIDE links in each, one start thing for each link (as closure/place/rows.lean, run 85).
   Law to test. Let T k = the number of things of depth k. A past of depth n has 2 ^ (n - k) things at depth k, drawn from them. So a thing there has its twin in the same past with chance 1 - exp (- 2 ^ (n - k) / T k), if the past is mixed well.
   grain.bin count : exact numbers: how many things begin at one point, and how long they are, for D = 1, 2, 3, and the two constants of the law
   grain.bin test D SIDE N MANY : drawn pasts against the law, and how much of a bend is left
   grain.bin ends D K : how many things join two points, by how far these are from each other
   grain.bin law : for deep pasts, the usual length of the lowest things without twins. (I took that for the grain. It is not one: see ends) -/
abbrev P := Int × Int × Int
def add (a b : P) : P := (a.1+b.1, a.2.1+b.2.1, a.2.2+b.2.2)
def neg (a : P) : P := (-a.1, -a.2.1, -a.2.2)
def sq (a : P) : Float := Float.ofInt (a.1*a.1 + a.2.1*a.2.1 + a.2.2*a.2.2)
def next (s : UInt64) : UInt64 := let s := s ^^^ (s <<< 13); let s := s ^^^ (s >>> 7); s ^^^ (s <<< 17)
def unit (s : UInt64) : Float := (s >>> 11).toNat.toFloat / 9007199254740992.0
def dirs (D : Nat) : Array P := (#[(1,0,0), (-1,0,0), (0,1,0), (0,-1,0), (0,0,1), (0,0,-1)] : Array P).extract 0 (2*D)
def back (side : Int) (d : P) : Bool := if side == 0 then d == (0,0,0) else d.1 % side == 0 && d.2.1 % side == 0 && d.2.2 % side == 0
structure Row where
  lg : Float      -- log2 of the number of things of depth k at most that begin at one point
  len2 : Float    -- the mean square of their length
  first : Float   -- the part of the start things
instance : Inhabited Row := ⟨⟨0, 0, 0⟩⟩
/-- exact to depth 5 (4 in three directions) in the grid without end; after that the ways that come back are counted as chance steps come back. side: for a small closed grid the ways that come back are counted in it, exactly as far as the exact part goes, then as 1 in (number of points) -/
def rowsOf (D : Nat) (side : Int) (K : Nat) : Array Row := Id.run do
  let n0 := (2*D).toFloat; let mut g : Std.HashMap P Float := {}; for d in dirs D do g := g.insert d 1
  let mut out : Array Row := #[⟨Float.log2 n0, 1, 1⟩]; let mut all := n0; let mut len2 := 1.0; let exact := if D == 1 then 7 else if D == 2 then 5 else 3
  let mut lg := Float.log2 n0
  for k in [0:K] do
    let part :=
      if k ≤ exact then
        if side == 0 then g.fold (fun t d x => t + x * (g.get? (neg d)).getD 0) 0.0 / (all*all)
        else Id.run do { let m : Std.HashMap P Float := g.fold (fun (m : Std.HashMap P Float) d x => let e := (d.1 % side, d.2.1 % side, d.2.2 % side); m.insert e ((m.get? e).getD 0 + x)) {}; return m.fold (fun t d x => let e := ((-d.1) % side, (-d.2.1) % side, (-d.2.2) % side); t + x * (m.get? e).getD 0) 0.0 / (all*all) }
      else if side == 0 then 2 * Float.pow (D.toFloat / (2 * 3.141592653589793 * 2 * len2)) (D.toFloat / 2) else (if side % 2 == 0 then 2.0 else 1.0) / Float.pow (Float.ofInt side) D.toFloat
    let lg' := 1 + 2 * lg + Float.log2 (1 - part); let f := n0 / Float.exp2 (min lg' 900); let lg' := lg' + Float.log2 (1 + f); let f := f / (1 + f)
    len2 := (1 - f) * (2 * len2 / (1 - part)) + f; lg := lg'; out := out.push ⟨lg, len2, f⟩
    if k < exact then
      let l := g.toArray; let mut h : Std.HashMap P Float := {}; for d in dirs D do h := h.insert d 1
      for (a, x) in l do for (b, y) in l do { let c := add a b; if !back side c then h := h.insert c ((h.get? c).getD 0 + 2*x*y) }
      g := h; all := g.fold (fun t _ x => t + x) 0
  return out
inductive Tr | st (d : P) | nd (o : Bool) (l r : Tr) (d : P)
instance : Inhabited Tr := ⟨.st (0,0,0)⟩
def Tr.disp : Tr → P | .st d => d | .nd _ _ _ d => d
partial def draw (D : Nat) (rs : Array Row) (k : Nat) (s0 : UInt64) (side : Int) : Tr × UInt64 := Id.run do
  let mut s := next s0
  if k == 0 || unit s < rs[k]!.first then s := next s; return (.st (dirs D)[(s >>> 20).toNat % (2*D)]!, s)
  let mut got : Option Tr := none
  while got.isNone do
    let (l, s1) := draw D rs (k-1) s side; let (r, s2) := draw D rs (k-1) s1 side; s := next s2
    let d := add l.disp r.disp; if !back side d then got := some (.nd (unit s < 0.5) l r d)
  return (got.get!, s)
abbrev Book := Std.HashMap (Nat × Nat) Nat
abbrev Steps := Std.HashMap (P × P) Nat
/-- names and signs. A thing = its two makers in their order. Its sign = the signs of the two, and minus if the one that stands second in the book acted first -/
partial def walk (t : Tr) (md : P → P) (a : P) (down : Nat) (st : Book × Steps × Array Bool × Array (Nat × Nat × P × P)) : Nat × (Book × Steps × Array Bool × Array (Nat × Nat × P × P)) := Id.run do
  match t with
  | .st d =>
    let b := add a d; let e := if d.1 + d.2.1 + d.2.2 > 0 then (md a, md b) else (md b, md a); let (bk, sp, sg, out) := st
    let (i, sp, sg) := match sp.get? e with | some i => (i, sp, sg) | none => (sg.size, sp.insert e sg.size, sg.push true)
    return (i, (bk, sp, sg, out.push (down, i, a, b)))
  | .nd o l r d =>
    let (x, st) := walk l md a (down+1) st; let (y, (bk, sp, sg, out)) := walk r md (add a l.disp) (down+1) st
    let k := if o then (x, y) else (y, x)
    let (i, bk, sg) := match bk.get? k with | some i => (i, bk, sg) | none => (sg.size, bk.insert k sg.size, sg.push ((sg[x]! == sg[y]!) == (k.1 < k.2)))
    return (i, (bk, sp, sg, out.push (down, i, a, add a d)))
def r1 (x : Float) : String := let y := (Float.round (x * 10)).toUInt64.toNat; s!"{y / 10}.{y % 10}"
def r3 (x : Float) : String := let y := (Float.round (x * 1000)).toUInt64.toNat; let f := y % 1000; s!"{y / 1000}.{if f < 10 then "00" else if f < 100 then "0" else ""}{f}"
def less (a b : P) : Bool := a.1 < b.1 || (a.1 == b.1 && (a.2.1 < b.2.1 || (a.2.1 == b.2.1 && a.2.2 < b.2.2)))
def test (D N many side : Nat) : IO Unit := do
  let m := Int.ofNat side; let md := fun (a : P) => (a.1 % m, a.2.1 % m, a.2.2 % m); let rs := rowsOf D m N; let pts := Float.pow side.toFloat D.toFloat; let mut s : UInt64 := 88172645463325252 + 77 * D.toUInt64
  let z := Array.mkArray (N+1) 0.0; let mut places := z; let mut diff := z; let mut twin := z; let mut bend := z; let mut near := z; let mut nbend := z
  for _ in [0:many] do
    let (t, s') := draw D rs N s m; s := s'; let (_, (bk, _, sg, out)) := walk t md (0,0,0) 0 ({}, {}, #[], #[])
    let mut mk : Std.HashMap Nat (Nat × Nat) := {}; for (k, i) in bk.toList do mk := mk.insert i k
    let mut here : Std.HashMap (Nat × Nat) (P × P) := {}
    for (d, i, a, b) in out do { places := places.modify d (· + 1); let e := if less (md a) (md b) then (md a, md b) else (md b, md a); here := here.insert (d, i) e }
    -- at each layer each different thing once: is its twin in the past? and the sum of the signs of all with the same two ends
    let one := fun (e : P × P) => let q := add e.2 (neg e.1); let f := fun (x : Int) => min (x % m) ((-x) % m); f q.1 + f q.2.1 + f q.2.2 == 1
    let mut sums : Std.HashMap (Nat × P × P) Int := {}
    for ((d, i), e) in here.toList do if let some (p, q) := mk.get? i then
      diff := diff.modify d (· + 1); near := (if one e then near.modify d (· + 1) else near); if let some j := bk.get? (q, p) then { if here.contains (d, j) then twin := twin.modify d (· + 1) }
      let k := (d, e.1, e.2); sums := sums.insert k ((sums.get? k).getD 0 + (if sg[i]! then 1 else -1))
    for ((d, e), v) in sums.toList do { bend := bend.modify d (· + Float.ofInt (v*v)); if one e then nbend := nbend.modify d (· + Float.ofInt (v*v)) }
  IO.println s!"{D} directions, closed after {side} links, {many} things of depth {N}"
  for h in [1:N+1] do
    let d := N - h; let lgT := rs[h]!.lg + Float.log2 pts - 1; let m := places[d]! / many.toFloat; let law := 1 - Float.exp (- m / Float.exp2 (min lgT 900))
    if h ≤ 5 then IO.println s!"  things of depth {h}, usual length {r1 (Float.sqrt rs[h]!.len2)} links: {r1 m} places, 2 ^ {r1 lgT} different things there can be; twin in the same past: drawn {r1 (100 * twin[d]! / diff[d]!)} %, by the law {r1 (100 * law)} %; of a bend is left {r1 (100 * bend[d]! / diff[d]!)} %. With ends one link apart: {r1 (near[d]! / many.toFloat)} different things, left {if near[d]! == 0 then "-" else r1 (100 * nbend[d]! / near[d]!)} %"
  (← IO.getStdout).flush
/-- how many things of depth k join two points, by how far these are from each other; the nearest = 1. Exact, grid without end -/
def ends (D K : Nat) : IO Unit := do
  let mut g : Std.HashMap P Float := {}; for d in dirs D do g := g.insert d 1
  let rs := rowsOf D 0 (K+1)
  let conv := fun (g : Std.HashMap P Float) (l : P) => g.fold (fun t c x => t + 2 * x * (g.get? (add l (neg c))).getD 0) 0.0
  let look : Array (String × P) := #[("1", (1,0,0)), ("across a face", (1,1,0)), ("2", (2,0,0)), ("3", (3,0,0)), ("5", (5,0,0)), ("8", (8,0,0)), ("12", (12,0,0))]
  for k in [1:K+2] do
    let n1 := conv g (1,0,0) + 1
    let s := look.toList.filterMap fun (n, l) => if n == "across a face" && D == 1 then none else some s!"{n}: {r3 ((conv g l + (if l == (1,0,0) then 1 else 0)) / n1)}"
    if k ≥ 3 then IO.println s!"{D} directions, things of depth {k}, usual length {r1 (Float.sqrt rs[k]!.len2)} links. Things for each link, by its length: {s}"
    if k ≤ K then
      let l := g.toArray; let mut h : Std.HashMap P Float := {}; for d in dirs D do h := h.insert d 1
      for (a, x) in l do for (b, y) in l do { let c := add a b; if c != (0,0,0) then h := h.insert c ((h.get? c).getD 0 + 2*x*y) }
      g := h
  (← IO.getStdout).flush
def main (args : List String) : IO Unit := do
  if args == ["count"] then
    for D in [1, 2, 3] do
      let r := rowsOf D 0 16; let l := (r[16]!.lg + 1) / 65536; let c := Float.sqrt (r[16]!.len2 / 65536)
      IO.println s!"{D} directions: log2 of the things that begin at one point, depth 0 to 5: {(List.range 6).map fun k => r1 r[k]!.lg}; usual length: {(List.range 6).map fun k => r1 (Float.sqrt r[k]!.len2)}. So log2 goes as {r3 l} x 2^k, and the length as {r3 c} x 2^(k/2)"
  else if args == ["law"] then
    for D in [1, 2, 3] do
      let r := rowsOf D 0 16; let l := (r[16]!.lg + 1) / 65536; let c := Float.sqrt (r[16]!.len2 / 65536)
      -- a start of 10^183 points; the layer at which as many things can be as the past has places: 2^k l + log2 points - 2 = n - k
      let pts := 183 * Float.log2 10
      for (n, name) in [(1000.0, "10^3"), (10000, "10^4"), (1e6, "10^6"), (1e12, "10^12"), (8.1e60, "8.1 x 10^60")] do
        let mut x := (n - pts + 2) / l; for _ in [0:60] do x := max 1 ((n - pts + 2 - Float.log2 (max x 1)) / l)
        let g := c * Float.sqrt x
        IO.println s!"{D} directions, depth {name}: usual length of the lowest things without twins {if g < 1e6 then r1 g else s!"{r3 (g / 1e30)} x 10^30"} links = {r3 (g / Float.sqrt n)} x root of the depth"
  else if args[0]! == "ends" then ends args[1]!.toNat! args[2]!.toNat!
  else test args[1]!.toNat! args[3]!.toNat! args[4]!.toNat! args[2]!.toNat!
