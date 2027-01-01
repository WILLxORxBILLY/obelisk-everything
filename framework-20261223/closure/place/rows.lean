import Std.Data.HashMap
/- Place and bend in one past, if the start has room. The start: points in a grid of D directions, without end, and one start thing for each link between two neighbours. Then a thing is a way from one point to another (Place.lean, two_ends), and [p, q] joins two ways at a common point.
   Things are drawn evenly from all of depth N at most that begin at one point, each once: draw two things of depth N - 1, the second from where the first ends, and draw both again if the way comes back to its beginning (that is never made). A start thing comes with its own exact part.
   rows.bin layers D N MANY : for each layer of their pasts: how long are the things there, how far from the middle, and how many have their twin in the same past?
   rows.bin closed D N MANY SIDE : the same uses in a grid that closes after SIDE links in each direction. (The start part is that of the endless grid; it matters only at depth 1 to 4.)
   rows.bin room D N MANY : how often is each start link of the past used, and how many stand within b links of one that is used? -/
abbrev P := Int × Int × Int
def add (a b : P) : P := (a.1+b.1, a.2.1+b.2.1, a.2.2+b.2.2)
def neg (a : P) : P := (-a.1, -a.2.1, -a.2.2)
def sq (a : P) : Float := Float.ofInt (a.1*a.1 + a.2.1*a.2.1 + a.2.2*a.2.2)
def next (s : UInt64) : UInt64 := let s := s ^^^ (s <<< 13); let s := s ^^^ (s >>> 7); s ^^^ (s <<< 17)
def unit (s : UInt64) : Float := (s >>> 11).toNat.toFloat / 9007199254740992.0
def dirs (D : Nat) : Array P := (#[(1,0,0), (-1,0,0), (0,1,0), (0,-1,0), (0,0,1), (0,0,-1)] : Array P).extract 0 (2*D)
/-- the part of the start things among all of depth k at most, k = 0 .. 4, exact; after that it is less than 1 in 10 ^ 7 and set to 0 -/
def startPart (D : Nat) : Array Float := Id.run do
  let mut g : Std.HashMap P Float := {}; for d in dirs D do g := g.insert d 1
  let mut out := #[1.0]; let mut all := (2*D).toFloat
  for k in [0:4] do
    let closed := g.fold (fun t d x => t + x * (g.get? (neg d)).getD 0) 0.0
    all := (2*D).toFloat + 2 * (all*all - closed); out := out.push ((2*D).toFloat / all)
    if k < 3 then
      let l := g.toArray; let mut h : Std.HashMap P Float := {}; for d in dirs D do h := h.insert d 1
      for (a, x) in l do for (b, y) in l do { let c := add a b; if c != (0,0,0) then h := h.insert c ((h.get? c).getD 0 + 2*x*y) }
      g := h
  return out
inductive Tr | st (d : P) | nd (o : Bool) (l r : Tr) (d : P)
instance : Inhabited Tr := ⟨.st (0,0,0)⟩
def Tr.disp : Tr → P | .st d => d | .nd _ _ _ d => d
/-- does a way with this shift come back to its beginning? side 0 = an endless grid, else a grid closed after so many links in each direction -/
def back (side : Int) (d : P) : Bool := if side == 0 then d == (0,0,0) else d.1 % side == 0 && d.2.1 % side == 0 && d.2.2 % side == 0
partial def draw (D : Nat) (sp : Array Float) (k : Nat) (s0 : UInt64) (side : Int := 0) : Tr × UInt64 := Id.run do
  let mut s := next s0
  if k == 0 || unit s < sp.getD k 0 then s := next s; return (.st (dirs D)[(s >>> 20).toNat % (2*D)]!, s)
  let mut got : Option Tr := none
  while got.isNone do
    let (l, s1) := draw D sp (k-1) s side; let (r, s2) := draw D sp (k-1) s1 side; s := next s2
    let d := add l.disp r.disp; if !back side d then got := some (.nd (unit s < 0.5) l r d)
  return (got.get!, s)
abbrev Book := Std.HashMap (Nat × Nat) Nat
abbrev Steps := Std.HashMap (P × P) Nat
/-- names: the same makers in the same order are the same thing -/
partial def walk (t : Tr) (a : P) (down : Nat) (st : Book × Steps × Array (Nat × Nat × P × P)) : Nat × (Book × Steps × Array (Nat × Nat × P × P)) := Id.run do
  match t with
  | .st d =>
    let b := add a d; let e := if d.1 + d.2.1 + d.2.2 > 0 then (a, b) else (b, a); let (bk, sp, out) := st
    let (i, sp) := match sp.get? e with | some i => (i, sp) | none => let i := 2 * sp.size + 1; (i, sp.insert e i)
    return (i, (bk, sp, out.push (down, i, a, b)))
  | .nd o l r d =>
    let (x, st) := walk l a (down+1) st; let (y, (bk, sp, out)) := walk r (add a l.disp) (down+1) st
    let k := if o then (x, y) else (y, x)
    let (i, bk) := match bk.get? k with | some i => (i, bk) | none => let i := 2 * (bk.size + 1); (i, bk.insert k i)
    return (i, (bk, sp, out.push (down, i, a, add a d)))
def r1 (x : Float) : String := let y := (Float.round (x * 10)).toUInt64.toNat; s!"{y / 10}.{y % 10}"
/-- a closed grid: how often is each start link used, those not used counted too? -/
def closed (D N many side : Nat) : IO Unit := do
  let sp := startPart D; let mut s : UInt64 := 88172645463325252 + 77 * D.toUInt64; let m := Int.ofNat side; let md := fun (a : P) => (a.1 % m, a.2.1 % m, a.2.2 % m); let links := D * side ^ D
  let mut steps := 0; let mut used := 0
  for _ in [0:many] do
    let (t, s') := draw D sp N s m; s := s'; let (_, (_, _, out)) := walk t (0,0,0) 0 ({}, {}, #[])
    let mut h : Std.HashMap (P × P) Unit := {}
    for (_, i, a, b) in out do if i % 2 == 1 then { steps := steps + 1; let d := add b (neg a); let e := if d.1 + d.2.1 + d.2.2 > 0 then (md a, md b) else (md b, md a); h := h.insert e () }
    used := used + h.size
  IO.println s!"{D} directions, closed after {side} links ({links} start things), depth {N}, {many} things: {steps / many} start things behind each; each start link that is used is used {r1 (steps.toFloat / used.toFloat)} times; {r1 (100 * used.toFloat / (many * links).toFloat)} % of all are used"
def main (args : List String) : IO Unit := do
  if args[0]! == "closed" then return ← closed args[1]!.toNat! args[2]!.toNat! args[3]!.toNat! args[4]!.toNat!
  let D := args[1]!.toNat!; let N := args[2]!.toNat!; let many := args[3]!.toNat!; let sp := startPart D; let mut s : UInt64 := 88172645463325252 + 77 * D.toUInt64
  let z := Array.mkArray (N+1) 0.0; let mut len := z; let mut cnt := z; let mut far := z; let mut twin := z; let mut diff := z
  let mut steps := 0; let mut used := 0; let bs := [2, 4, 8, 16, 32]; let mut inb := Array.mkArray 5 0.0; let mut looks := 0
  for _ in [0:many] do
    let (t, s') := draw D sp N s; s := s'; let (_, (bk, st, out)) := walk t (0,0,0) 0 ({}, {}, #[])
    if args[0]! == "room" then
      let leaves := out.filter fun (_, i, _, _) => i % 2 == 1; steps := steps + leaves.size; used := used + st.size
      for q in [0:20] do
        let (_, _, c, _) := leaves[(q * 7919 + 13) % leaves.size]!; looks := looks + 1
        for (_, _, a, _) in leaves do let d := Float.sqrt (sq (add a (neg c))); for (b, i) in bs.zip [0,1,2,3,4] do if d <= b.toFloat then inb := inb.modify i (· + 1)
    else
      let mut back : Std.HashMap Nat (Nat × Nat) := {}; for (k, i) in bk.toList do back := back.insert i k
      let mut hi : Std.HashMap Nat Nat := {}; let mut c0 := z; let mut m2 := z; let mut m1 : Array P := Array.mkArray (N+1) (0,0,0)
      for (d, i, a, b) in out do
        len := len.modify d (· + sq (add b (neg a))); cnt := cnt.modify d (· + 1); c0 := c0.modify d (· + 1)
        m1 := m1.modify d (add · (add a b)); m2 := m2.modify d (· + sq (add a b) / 4)
        if i % 2 == 0 then { let c := (hi.get? i).getD 999; if d < c then hi := hi.insert i d }
      for d in [0:N+1] do { let n := c0[d]!; if n > 0 then far := far.modify d (· + (m2[d]! / n - sq m1[d]! / (4*n*n))) }
      for (i, d) in hi.toList do { let (p, q) := (back.get? i).getD (0, 0); diff := diff.modify d (· + 1); if bk.contains (q, p) then twin := twin.modify d (· + 1) }
  if args[0]! == "room" then
    IO.println s!"{D} directions, depth {N}, {many} things: {steps / many} start things behind each, so each start link that is used is used {r1 (steps.toFloat / used.toFloat)} times; start things within 2, 4, 8, 16, 32 links of one: {(List.range 5).map fun i => r1 (inb[i]! / looks.toFloat)}"
  else
    IO.println s!"{D} directions, {many} things of depth {N} at most"
    for d in [0:N+1] do
      let n := cnt[d]!; if n > 0 then
        IO.println s!"  {d} steps down: {r1 (n / many.toFloat)} things, usual length {r1 (Float.sqrt (len[d]! / n))} links, usual distance from the middle {r1 (Float.sqrt (far[d]! / many.toFloat))} links, twin in the same past {if diff[d]! == 0 then "-" else r1 (100 * twin[d]! / diff[d]!)} %"
