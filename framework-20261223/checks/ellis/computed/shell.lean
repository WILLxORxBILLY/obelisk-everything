import Std.Data.HashMap
/- A net that is fine in the middle and coarse outside. Start: a box of 8 × 8 × 8 cubes, each cut into six cells, edge 1. In a ball round the middle no link may be longer than a limit (arguments: way, most cuts, radius, limit, in hundredths; how often all places move in the end, 10 if not given; and how often the near ones move after each cut, 2 if not given). Three ways to cut the longest link that is too long:
   sheet: a closed sheet round all cells that hold the link (every place on it becomes two);  pair: two new places on the link;  one: one new place in its middle.
   A fourth way, round: large closed sheets round the middle, the first at the radius given, each next one 0.4 further in.
   Then the places near it are moved a little, each time so that the worst cell round it gets better. The outside of the box is held. Shape of a cell: 6 √2 × volume / (longest edge)³, 1 for the regular cell, below 0 if it is turned inside out. At the end: do all old places, as regions of new ones, read as in the start? "Inside" counts only the cells in the inner half of the ball, far from the change between fine and coarse. -/
open Std
abbrev P := Float × Float × Float
def sub (a b : P) : P := (a.1 - b.1, a.2.1 - b.2.1, a.2.2 - b.2.2)
def add (a b : P) : P := (a.1 + b.1, a.2.1 + b.2.1, a.2.2 + b.2.2)
def mul (t : Float) (a : P) : P := (t * a.1, t * a.2.1, t * a.2.2)
def sq (a : P) : Float := a.1*a.1 + a.2.1*a.2.1 + a.2.2*a.2.2
def det (u v w : P) : Float := u.1*(v.2.1*w.2.2 - v.2.2*w.2.1) - u.2.1*(v.1*w.2.2 - v.2.2*w.1) + u.2.2*(v.1*w.2.1 - v.2.1*w.1)
structure Net where
  pos : Array P := #[]
  held : Array Bool := #[]
  home : Array Nat := #[]
  cells : Array (Array Nat) := #[]
  live : Array Bool := #[]
  at_ : Array (Array Nat) := #[]
deriving Inhabited
def shapeOf (p : Array P) (c : Array Nat) : Float :=
  let a := p[c[0]!]!; let b := p[c[1]!]!; let d := p[c[2]!]!; let e := p[c[3]!]!
  let m := max (max (max (sq (sub a b)) (sq (sub a d))) (max (sq (sub a e)) (sq (sub b d)))) (max (sq (sub b e)) (sq (sub d e)))
  1.4142135623730951 * det (sub b a) (sub d a) (sub e a) / (m * Float.sqrt m)
def addCell (s : Net) (c : Array Nat) : Net := Id.run do
  let { pos, held, home, cells, live, at_ } := s; let t := cells.size; let mut w := at_
  for v in c do w := w.modify v (·.push t)
  return { pos, held, home, cells := cells.push c, live := live.push true, at_ := w }
def addPlace (s : Net) (p : P) (h : Nat) : Net := { s with pos := s.pos.push p, held := s.held.push false, home := s.home.push h, at_ := s.at_.push #[] }
def kill (s : Net) (t : Nat) : Net := { s with live := s.live.set! t false }
def around (s : Net) (v : Nat) : Array Nat := s.at_[v]!.filter fun t => s.live[t]!
def worstAt (s : Net) (ts : Array Nat) (p : Array P) : Float := ts.foldl (fun m t => min m (shapeOf p s.cells[t]!)) 9
/-- move v so that its worst cell gets better -/
def better (s0 : Net) (v : Nat) (seed : Nat) : Net := Id.run do
  let mut s := s0; if s.held[v]! then return s
  let ts := around s v; let mut p := s.pos; s := { s with pos := #[] }
  let mut best := worstAt s ts p; let here := p[v]!; let mut now := here
  let mut mid : P := (0,0,0); let mut n := 0.0; let mut r := 0.0
  for t in ts do for u in s.cells[t]! do if u != v then mid := add mid p[u]!; n := n + 1; r := max r (sq (sub p[u]! here))
  mid := mul (1/n) mid; r := Float.sqrt r
  let mut tries : Array P := #[mid, add here (mul 0.5 (sub mid here)), add here (mul 0.2 (sub mid here))]
  let mut z := seed * 7919 + v * 104729 + 1
  for k in [0:12] do
    z := (z * 1103515245 + 12345) % 2147483648; let a := (z / 65536 % 1000).toFloat / 500 - 1
    z := (z * 1103515245 + 12345) % 2147483648; let b := (z / 65536 % 1000).toFloat / 500 - 1
    z := (z * 1103515245 + 12345) % 2147483648; let c := (z / 65536 % 1000).toFloat / 500 - 1
    tries := tries.push (mul (r * (if k < 4 then 0.3 else if k < 8 then 0.1 else 0.03)) (a, b, c))
  for i in [0:tries.size] do
    let to_ := if i < 3 then tries[i]! else add now tries[i]!
    p := p.set! v to_; let q := worstAt s ts p
    if q > best then best := q; now := to_
  return { s with pos := p.set! v now }
def key (a b : Nat) : Nat := if a < b then a * 1000000 + b else b * 1000000 + a
/-- a closed sheet round the cells R -/
def sheet (s0 : Net) (R : Array Nat) : Net × Array Nat := Id.run do
  let mut s := s0; let mut faces : HashMap (Nat × Nat × Nat) (Nat × Nat) := {}
  for t in R do let c := s.cells[t]!; for i in [0:4] do
    let f := (c.eraseIdx! i).qsort (· < ·); let k := (f[0]!, f[1]!, f[2]!); let (n, _) := faces.getD k (0, 0); faces := faces.insert k (n + 1, c[i]!)
  let rim := faces.toList.filter fun (_, n, _) => n == 1
  let mut twin : HashMap Nat Nat := {}; let mut near : Array Nat := #[]
  for ((a, b, c), _) in rim do for v in [a, b, c] do if !twin.contains v then
    let ts := (around s v).filter R.contains; let mut m : P := (0,0,0)
    for t in ts do for u in s.cells[t]! do m := add m (mul (0.25 / ts.size.toFloat) s.pos[u]!)
    twin := twin.insert v s.pos.size; near := near.push v |>.push s.pos.size; s := addPlace s (add s.pos[v]! (mul 0.5 (sub m s.pos[v]!))) s.home[v]!
  let old := s.pos
  for t in R do let c := s.cells[t]!; s := kill s t; s := addCell s (c.map fun v => twin.getD v v)
  for ((a, b, c), _, v) in rim do
    let up := decide (det (sub old[b]! old[a]!) (sub old[c]! old[a]!) (sub old[v]! old[a]!) > 0)
    let (a', b', c') := (twin.getD a a, twin.getD b b, twin.getD c c)
    for (q, o) in [(#[a, b, c, c'], up), (#[a, b, b', c'], !up), (#[a, a', b', c'], up)] do s := addCell s (if o then q else #[q[1]!, q[0]!, q[2]!, q[3]!])
  return (s, near)
/-- new places on the link b - c -/
def onLink (s0 : Net) (b c : Nat) (R : Array Nat) (two : Bool) : Net × Array Nat := Id.run do
  let mut s := s0; let n := s.pos.size; let d := sub s.pos[c]! s.pos[b]!; let pb := s.pos[b]!; let h := s.home[c]!
  for f in (if two then #[1/3, 2/3] else #[0.5]) do s := addPlace s (add pb (mul f d)) h
  let row := if two then #[b, n, n+1, c] else #[b, n, c]; let mut near := row
  for t in R do
    let q := s.cells[t]!; s := kill s t; for v in q do if !near.contains v then near := near.push v
    for i in [1:row.size] do s := addCell s (q.map fun v => if v == b then row[i-1]! else if v == c then row[i]! else v)
  return (s, near)
def start (L : Nat) : Net := Id.run do
  let id := fun (p : Array Nat) => p[0]! + (L+1) * (p[1]! + (L+1) * p[2]!); let mut s : Net := {}
  for z in [0:L+1] do for y in [0:L+1] do for x in [0:L+1] do
    s := addPlace s (x.toFloat, y.toFloat, z.toFloat) s.pos.size
    if [x, y, z].any fun u => u == 0 || u == L then s := { s with held := s.held.set! (s.pos.size - 1) true }
  for x in [0:L] do for y in [0:L] do for z in [0:L] do for (u, v, w, up) in [(0,1,2,true), (0,2,1,false), (1,0,2,false), (1,2,0,true), (2,0,1,true), (2,1,0,false)] do
    let mut p := #[x, y, z]; let mut c := #[id p]
    for d in [u, v, w] do p := p.modify d (· + 1); c := c.push (id p)
    s := addCell s (if up then c else #[c[1]!, c[0]!, c[2]!, c[3]!])
  return s
def links (s : Net) : HashMap Nat Unit := Id.run do
  let mut l : HashMap Nat Unit := {}
  for t in [0:s.cells.size] do if s.live[t]! then let c := s.cells[t]!; for i in [0:4] do for j in [0:i] do l := l.insert (key c[i]! c[j]!) ()
  return l
def main (args : List String) : IO Unit := do
  let way := args.head!; let steps := args[1]!.toNat!; let num := fun (i : Nat) => args[i]!.toNat!.toFloat / 100; let rad := num 2; let limit := num 3; let s0 := start 8; let mut s := s0; let mid : P := (4, 4, 4); let mut n := 0; let mut cut := 0
  while n < steps do
    let mut far := 0.0; let mut b := 0; let mut c := 0
    for (k, _) in links s do
      let x := k / 1000000; let y := k % 1000000; let m := mul 0.5 (add s.pos[x]! s.pos[y]!)
      if sq (sub m mid) < rad * rad then let l := sq (sub s.pos[x]! s.pos[y]!); if l > far then far := l; b := x; c := y
    if far < limit * limit && way != "round" then break
    let r := rad - 0.4 * n.toFloat
    let R := if way == "round" then ((Array.range s.cells.size).filter fun t => s.live[t]! && sq (sub (s.cells[t]!.foldl (fun m u => add m (mul 0.25 s.pos[u]!)) (0,0,0)) mid) < r * r) else (around s b).filter fun t => s.cells[t]!.contains c
    let (s', near) := if way == "sheet" || way == "round" then sheet s R else onLink s b c R (way == "pair")
    s := s'; n := n + 1; let mut wide := near
    for v in near do for t in around s v do for u in s.cells[t]! do if !wide.contains u then wide := wide.push u
    for k in [0:if way == "round" then 12 else (args[5]?.bind (·.toNat?)).getD 2] do for v in wide do s := better s v (n * 10 + k)
    cut := n
  for k in [0:((args[4]?.bind (·.toNat?)).getD 10)] do for v in [0:s.pos.size] do s := better s v k
  let mut worst := 9.0; let mut sum := 0.0; let mut m := 0; let mut thin := 0; let mut inWorst := 9.0; let mut inSum := 0.0; let mut inM := 0
  for t in [0:s.cells.size] do if s.live[t]! then let q := shapeOf s.pos s.cells[t]!; worst := min worst q; sum := sum + q; m := m + 1; let deep := decide (sq (sub (s.cells[t]!.foldl (fun m u => add m (mul 0.25 s.pos[u]!)) (0,0,0)) mid) < rad * rad / 4); inWorst := (if deep then min inWorst q else inWorst); inSum := (if deep then inSum + q else inSum); inM := (if deep then inM + 1 else inM); if q < 0.05 then thin := thin + 1
  let mut long := 0.0; let ls := links s
  for (k, _) in ls do let x := k / 1000000; let y := k % 1000000; if sq (sub (mul 0.5 (add s.pos[x]! s.pos[y]!)) mid) < rad * rad then long := max long (sq (sub s.pos[x]! s.pos[y]!))
  let was := links s0; let mut odd : HashMap Nat Bool := {}
  for (k, _) in ls do let a := s.home[k / 1000000]!; let b := s.home[k % 1000000]!; if a != b then odd := odd.insert (key a b) (!(odd.getD (key a b) false))
  let mut wrong := 0
  for (k, _) in was do if !(odd.getD k false) then wrong := wrong + 1
  for (k, o) in odd do if o && !was.contains k then wrong := wrong + 1
  IO.println s!"{args}: {cut} cuts, {s0.pos.size} places become {s.pos.size}, cells {m}; longest link in the middle {Float.sqrt long}; shape worst {worst}, mean {sum / m.toFloat}, below 0.05: {thin}; inside {inM} cells, worst {inWorst}, mean {inSum / inM.toFloat}; old pairs that read wrong: {wrong} of {was.size} links"
