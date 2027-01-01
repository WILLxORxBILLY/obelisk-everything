import Std.Data.HashMap
import Std.Data.HashSet
/- The count of rows.lean for the other kind of start: one start thing for each place of a grid of D directions, other to the places next to it. So a thing means a set of places. (The cut nets of runs 75 to 82 start so.)
   Things of depth N at most, each once, up to where they are. Two things p, q can be joined at every shift of q at which an odd number of places of p are next to places of q. So a pair counts once for each such shift. Drawn layer by layer from a pool: pairs at random, kept in the measure of their number of shifts. That is nearly even, not exactly, as the pool is finite.
   sets.bin D N : how often is each start thing of the past used, and how many uses are within b steps of one?  In a row (D = 1) this start and that of rows.lean are the same. -/
abbrev P := Int × Int × Int
def add (a b : P) : P := (a.1+b.1, a.2.1+b.2.1, a.2.2+b.2.2)
def sub (a b : P) : P := (a.1-b.1, a.2.1-b.2.1, a.2.2-b.2.2)
def sq (a : P) : Float := Float.ofInt (a.1*a.1 + a.2.1*a.2.1 + a.2.2*a.2.2)
def next (s : UInt64) : UInt64 := let s := s ^^^ (s <<< 13); let s := s ^^^ (s >>> 7); s ^^^ (s <<< 17)
def unit (s : UInt64) : Float := (s >>> 11).toNat.toFloat / 9007199254740992.0
def dirs (D : Nat) : Array P := (#[(1,0,0), (-1,0,0), (0,1,0), (0,-1,0), (0,0,1), (0,0,-1)] : Array P).extract 0 (2*D)
structure Thing where
  used : Array P      -- the start things behind it, each as often as it stands there
  means : Array P     -- the places that stay when two of the same cancel
instance : Inhabited Thing := ⟨⟨#[], #[]⟩⟩
/-- a place as one number, for speed -/
def key (a : P) : UInt64 := ((a.1 + 100000).toNat.toUInt64 <<< 40) ||| ((a.2.1 + 100000).toNat.toUInt64 <<< 20) ||| (a.2.2 + 100000).toNat.toUInt64
/-- all shifts of q at which p and q are other -/
def shifts (D : Nat) (p q : Thing) : Array P := Id.run do
  let mut h : Std.HashMap UInt64 (P × Bool) := Std.HashMap.empty (p.means.size * q.means.size)
  for a in p.means do for d in dirs D do { let e := add a d; for b in q.means do { let t := sub e b; let k := key t; h := h.insert k (t, !((h.get? k).getD (t, false)).2) } }
  return h.fold (fun (r : Array P) _ x => if x.2 then r.push x.1 else r) #[]
def sum2 (p q : Array P) : Array P := Id.run do
  let mut h : Std.HashMap UInt64 (P × Bool) := {}
  for a in p do h := h.insert (key a) (a, true)
  for a in q do { let k := key a; h := h.insert k (a, !((h.get? k).getD (a, false)).2) }
  return h.fold (fun (r : Array P) _ x => if x.2 then r.push x.1 else r) #[]
def r1 (x : Float) : String := let y := (Float.round (x * 10)).toUInt64.toNat; s!"{y / 10}.{y % 10}"
def tell (D n : Nat) (pool : Array Thing) (s0 : UInt64) : IO Unit := do
  let mut s := s0; let mut steps := 0; let mut used := 0; let bs := [2, 4, 8, 16]; let mut inb := Array.mkArray 4 0.0; let mut looks := 0; let mut ms := 0
  for t in pool.extract 0 40 do
    let st : Std.HashSet UInt64 := t.used.foldl (fun h a => h.insert (key a)) {}; steps := steps + t.used.size; used := used + st.size; ms := ms + t.means.size
    for _ in [0:20] do
      s := next s; let c := t.used[(s >>> 20).toNat % t.used.size]!; looks := looks + 1
      for a in t.used do { let d := Float.sqrt (sq (sub a c)); for (b, i) in bs.zip [0,1,2,3] do if d <= b.toFloat then inb := inb.modify i (· + 1) }
  let m := (min pool.size 40)
  IO.println s!"{D} directions, depth {n}: {steps / m} start things behind each, {ms / m} places in what it means; each start thing that is used is used {r1 (steps.toFloat / used.toFloat)} times; within 2, 4, 8, 16 steps of one: {(List.range 4).map fun i => r1 (inb[i]! / looks.toFloat)}"
  (← IO.getStdout).flush
def main (args : List String) : IO Unit := do
  let D := args[0]!.toNat!; let N := args[1]!.toNat!; let mut s : UInt64 := 88172645463325252 + 131 * D.toUInt64
  let one : Thing := ⟨#[(0,0,0)], #[(0,0,0)]⟩; let mut pool : Array Thing := #[one]; let mut all := 1.0
  for n in [1:N+1] do
    let size := (if D == 1 then #[4000, 4000, 4000, 4000, 3000, 1500, 600, 240, 100, 50] else #[4000, 4000, 4000, 4000, 3000, 1500, 600, 240, 40, 14]).getD (n-1) 14; let tries := 3 * size
    let mut ws : Array (Float × Nat × Nat) := #[]; let mut tot := 0.0
    for _ in [0:tries] do
      s := next s; let i := (s >>> 20).toNat % pool.size; s := next s; let j := (s >>> 20).toNat % pool.size
      let c := (shifts D pool[i]! pool[j]!).size.toFloat; ws := ws.push (c, i, j); tot := tot + c
    all := 1 + all * all * (tot / tries.toFloat)
    -- keep each pair in the measure of its number of shifts; the start thing with its own part
    let mut out : Array Thing := #[]; s := next s; let mut u := unit s; let step := tot / size.toFloat; u := u * step; let mut acc := 0.0
    for (c, i, j) in ws do
      acc := acc + c
      while u < acc && out.size < size do
        u := u + step; s := next s
        if unit s < 1 / all then out := out.push one
        else
          let p := pool[i]!; let q := pool[j]!; let sh := shifts D p q; s := next s; let t := sh[(s >>> 20).toNat % sh.size]!
          out := out.push ⟨p.used ++ q.used.map (add t), sum2 p.means (q.means.map (add t))⟩
    pool := out
    if n ≥ 4 && n % 2 == 0 then tell D n pool s
