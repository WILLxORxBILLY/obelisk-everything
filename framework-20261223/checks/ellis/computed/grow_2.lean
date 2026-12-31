import Std.Data.HashMap
/- Space grows by splitting its longest link, again and again. Only lengths are used (squares of lengths, one for each link). A pair of new places cuts the link into thirds; one alone, for comparison, into halves. Starts: five cells (five places all next to all, all lengths 1), the least closed space; and a closed box of 4 × 4 × 4 cubes, each cut into six cells.
   Shape of a cell: 6 √2 × volume / (longest edge)³, which is 1 for the regular cell. At the end: does each old place, as the region of its new places, read as in the start? -/
open Std
def key (a b : Nat) : UInt64 := let (x, y) := if a < b then (a, b) else (b, a); (x.toUInt64 <<< 32) ||| y.toUInt64
structure Net where
  len : HashMap UInt64 Float := {}
  at_ : HashMap UInt64 (Array Nat) := {}
  cells : Array (Array Nat) := #[]
  live : Array Bool := #[]
  heap : Array (Float × UInt64) := #[]
  home : Array Nat := #[]
deriving Inhabited
def push (h : Array (Float × UInt64)) (e : Float × UInt64) : Array (Float × UInt64) := Id.run do
  let mut h := h.push e; let mut i := h.size - 1
  while i > 0 && h[(i-1)/2]!.1 < h[i]!.1 do h := h.swapIfInBounds i ((i-1)/2); i := (i-1)/2
  return h
def pop (h : Array (Float × UInt64)) : Array (Float × UInt64) := Id.run do
  let mut h := (h.swapIfInBounds 0 (h.size - 1)).pop; let mut i := 0
  while true do
    let l := 2*i+1; let r := 2*i+2; let mut m := i
    if l < h.size && h[l]!.1 > h[m]!.1 then m := l
    if r < h.size && h[r]!.1 > h[m]!.1 then m := r
    if m == i then break
    h := h.swapIfInBounds i m; i := m
  return h
def setLen (s : Net) (a b : Nat) (l : Float) : Net := let k := key a b; if s.len.contains k then s else { s with len := s.len.insert k l, heap := push s.heap (l, k) }
def addCell (s : Net) (c : Array Nat) : Net := Id.run do
  let { len, at_, cells, live, heap, home } := s
  let t := cells.size; let mut inc := at_
  for i in [0:4] do for j in [0:i] do let k := key c[i]! c[j]!; inc := inc.insert k ((inc.getD k #[]).push t)
  return { len, at_ := inc, cells := cells.push c, live := live.push true, heap, home }
def shape (s : Net) (c : Array Nat) : Float := Id.run do
  let l := fun i j => s.len.getD (key c[i]! c[j]!) 0; let g := fun i j => if i == j then l 0 i else (l 0 i + l 0 j - l i j) / 2
  let det := g 1 1 * (g 2 2 * g 3 3 - g 2 3 * g 2 3) - g 1 2 * (g 1 2 * g 3 3 - g 2 3 * g 1 3) + g 1 3 * (g 1 2 * g 2 3 - g 2 2 * g 1 3)
  let mut m := 0.0; for i in [0:4] do for j in [0:i] do m := max m (l i j)
  return Float.sqrt (2 * max det 0) / (m * Float.sqrt m)
def split (s0 : Net) (two : Bool) : Net := Id.run do
  let mut s := s0
  while !(s.len.contains s.heap[0]!.2) do s := { s with heap := pop s.heap }
  let (l, k) := s.heap[0]!; let b := (k >>> 32).toNat; let c := (k &&& 0xffffffff).toNat
  let ts := (s.at_.getD k #[]).filter fun t => s.live[t]!
  let n := s.home.size; let news := if two then #[(n, 1/3), (n+1, 2/3)] else #[(n, 0.5)]
  s := { s with heap := pop s.heap, len := s.len.erase k, at_ := s.at_.erase k }
  let row := #[b] ++ news.map (·.1) ++ #[c]; let part := l / (if two then 9 else 4)
  for i in [1:row.size] do s := setLen s row[i-1]! row[i]! part
  let from_ := s.home[c]!
  for (p, f) in news do
    s := { s with home := s.home.push from_ }
    for t in ts do for r in s.cells[t]! do if r != b && r != c then s := setLen s p r ((1-f) * s.len.getD (key b r) 0 + f * s.len.getD (key c r) 0 - f*(1-f)*l)
  for t in ts do
    let o := s.cells[t]!.filter fun r => r != b && r != c
    s := { s with live := s.live.set! t false }
    for i in [1:row.size] do s := addCell s (#[row[i-1]!, row[i]!] ++ o)
  return s
def five (d : Float) : Net := Id.run do
  let mut s : Net := { home := Array.range 5 }
  for i in [0:5] do for j in [0:i] do s := setLen s i j (1 + d * ((i*7 + j*3) % 10).toFloat)
  for i in [0:5] do s := addCell s ((Array.range 5).filter (· != i))
  return s
def box : Net := Id.run do
  let L := 4; let at3 := fun x y z => (x % L) + L * ((y % L) + L * (z % L))
  let mut s : Net := { home := Array.range 64 }
  for x in [0:L] do for y in [0:L] do for z in [0:L] do
    for (u, v, w) in [(0,1,2), (0,2,1), (1,0,2), (1,2,0), (2,0,1), (2,1,0)] do
      let mut p := #[x, y, z]; let mut c := #[at3 x y z]
      for d in [u, v, w] do p := p.modify d (· + 1); c := c.push (at3 p[0]! p[1]! p[2]!)
      for i in [0:4] do for j in [0:i] do s := setLen s c[i]! c[j]! (i - j).toFloat
      s := addCell s c
  return s
def odd (s : Net) (m : Nat) : Array Bool := Id.run do
  let mut o := Array.mkArray (m*m) false
  for (k, _) in s.len.toList do
    let a := s.home[(k >>> 32).toNat]!; let b := s.home[(k &&& 0xffffffff).toNat]!
    if a != b then o := o.modify (a*m+b) (!·); o := o.modify (b*m+a) (!·)
  return o
def say (s : Net) (what : String) : IO Unit := do
  let mut worst := 1.0; let mut sum := 0.0; let mut n := 0
  for t in [0:s.cells.size] do if s.live[t]! then let q := shape s s.cells[t]!; worst := min worst q; sum := sum + q; n := n + 1
  let mut deg := Array.mkArray s.home.size 0; let mut lo := 1e9; let mut hi := 0.0
  for (k, l) in s.len.toList do deg := deg.modify (k >>> 32).toNat (· + 1); deg := deg.modify (k &&& 0xffffffff).toNat (· + 1); lo := min lo l; hi := max hi l
  IO.println s!"{what}: {s.home.size} places, {n} cells; shape worst {worst}, mean {sum / n.toFloat}; neighbours mean {2 * s.len.size.toFloat / s.home.size.toFloat}, most {deg.foldl max 0}; longest / shortest link {Float.sqrt (hi/lo)}"
def main (args : List String) : IO Unit := do
  let two := args.head! == "2"; let start := match args[1]! with | "five" => five 0 | "uneven" => five 0.02 | _ => box
  let m := start.home.size; let old := odd start m; let mut s := start; let mut goal := 300
  say s s!"{args}"
  while goal ≤ 8000 do
    while s.home.size < goal do s := split s two
    say s s!"{args}"; goal := goal * 5
  let now := odd s m; let mut same := 0; let mut size := Array.mkArray m 0
  for a in [0:m] do for b in [0:a] do if old[a*m+b]! == now[a*m+b]! then same := same + 1
  for h in s.home do size := size.modify h (· + 1)
  IO.println s!"{args}: old places as regions: {same} of {m*(m-1)/2} pairs read as in the start; regions of {size.foldl min 1000000} to {size.foldl max 0} places"
