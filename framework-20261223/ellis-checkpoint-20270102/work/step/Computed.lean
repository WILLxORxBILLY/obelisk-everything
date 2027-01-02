import Lean.Data.HashSet
/-! # The ten steps on the tetrahedron, counted. Computed, not proved. Lean 4.15.0. Agent-written, Dec 28, 2026.
To run: lean -c c.c Computed.lean; leanc -O2 c.c -o c; ./c
For each step that is undone by the step back: how many places the unrolled net has, when a place is told by where the route ends and by what the route does
to the traveller alone, to the four places, to the edges' charges, or to everything (all 12 bits). -/
/- V = 12 bits: x on edges 0..5 (low), j on edges 0..5 (high). tetrahedron edges 01 02 03 12 23 31 -/
def ends : Array (Nat × Nat) := #[(0,1),(0,2),(0,3),(1,2),(2,3),(3,1)]
def par (t : Nat) : Bool := let a := Nat.xor t (t / 256); let a := Nat.xor a (a / 16); let a := Nat.xor a (a / 4); (Nat.xor a (a / 2)) % 2 == 1
def B (u v : Nat) : Bool := par (Nat.xor (Nat.land (u % 64) (v / 64)) (Nat.land (u / 64) (v % 64)))
def pl (v : Nat) : Nat := (List.range 6).foldl (fun s e => if ends[e]!.1 == v || ends[e]!.2 == v then s + 2 ^ e else s) 0
def jj (e : Nat) : Nat := 2 ^ (6 + e)
abbrev M := Array Nat
def one : M := (Array.range 12).map fun i => 2 ^ i
def turn (a : Nat) (m : M) : M := m.map fun v => if B a v then Nat.xor v a else v
/-- a step is a word in u, w, e: 0 = turn by the place left, 1 = by the place reached, 2 = by the edge; first letter acts first -/
def act (word : List Nat) (u w e : Nat) (m : M) : M := word.foldl (fun m l => turn (if l == 0 then pl u else if l == 1 then pl w else jj e) m) m
def moves (u : Nat) : List (Nat × Nat) := (List.range 6).filterMap fun e => let (a,b) := ends[e]!; if a == u then some (e,b) else if b == u then some (e,a) else none
/-- all 24 acts on one edge, as shortest words -/
def words : List (List Nat) := Id.run do
  let mut seen : List (M × List Nat) := [(one, [])]; let mut front := seen
  for _ in [0:7] do
    let mut nxt := []
    for (m, w) in front do for l in [0,1,2] do
      let m' := act [l] 0 1 0 m
      if !(seen ++ nxt).any (fun s => s.1 == m') then nxt := nxt ++ [(m', w ++ [l])]
    seen := seen ++ nxt; front := nxt
  return seen.map (·.2)
def undone (w : List Nat) : Bool := act w 1 0 0 (act w 0 1 0 one) == one
def carries (w : List Nat) : Bool := (act w 0 1 0 #[pl 0]) == #[pl 1]
def key (u : Nat) (m : M) : Nat := m.foldl (fun s v => s * 4096 + v) u
def bfsOn (w : List Nat) (ask : M) (limit : Nat) : Array (Nat × M) × List Nat := Id.run do
  let mut seen : Std.HashSet Nat := {}; seen := seen.insert (key 0 ask)
  let mut front : Array (Nat × M) := #[(0, ask)]; let mut all := front; let mut out := [1]
  for _ in [0:200] do
    let mut nxt : Array (Nat × M) := #[]
    for (u, m) in front do for (e, v) in moves u do
      let m' := act w u v e m; let k := key v m'
      if !seen.contains k then seen := seen.insert k; nxt := nxt.push (v, m')
    if nxt.isEmpty then break
    out := out ++ [nxt.size]; all := all ++ nxt; front := nxt
    if all.size > limit then break
  return (all, out)
partial def loopsOn (w : List Nat) (ask : M) (k : Nat) (u : Nat) (m : M) (path : List Nat) : List (List Nat) :=
  if k == 0 then (if u == 0 && m == ask && path.head? != path.getLast? then [path] else []) else
  (moves u).flatMap fun (e, v) => if path.head? == some e then [] else loopsOn w ask (k-1) v (act w u v e m) (e :: path)
def undoneWords : List (List Nat) := words.filter undone
def main : IO Unit := do
  for w in undoneWords do
    let ask := [("traveller", (#[pl 0] : M)), ("places", #[pl 0, pl 1, pl 2, pl 3]), ("edges", (Array.range 6).map jj), ("everything", one)]
    let rs := ask.map fun (n, a) => let (all, d) := bfsOn w a 100000; s!"{n} {all.size} {d.take 8}"
    IO.println s!"{w} carries {carries w}: {rs}"
  let w := [2,0,1,2]
  let (all, _) := bfsOn w one 100000
  let home := all.filter fun (u, m) => u == 0 && [0,1,2,3].all fun v => (m.toList.zip (List.range 12)).foldl (fun s (t, i) => if (pl v).testBit i then Nat.xor s t else s) 0 == pl v
  let mul := fun (a b : M) => a.map fun v => (List.range 12).foldl (fun s i => if v.testBit i then Nat.xor s (b[i]!) else s) 0
  IO.println s!"closed routes that put every place back: {home.size}; each is nothing when done twice: {home.all fun (_, m) => mul m m == one}; order among them does not matter: {home.all fun (_, a) => home.all fun (_, b) => mul a b == mul b a}"
  let ls := (List.range 13).filterMap fun k => if k < 3 then none else let l := loopsOn w one k 0 one []; if l.isEmpty then none else some (k, l.length / 2)
  IO.println s!"loops at a place, for everything: {ls}"
