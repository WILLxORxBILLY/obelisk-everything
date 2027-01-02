import Lean.Data.HashSet
import Std.Data.HashMap
/-! # The loops of the two nets that the kept start items see. Computed, not proved. Lean 4.15.0. Agent-written, Dec 28, 2026.
To run: lean -c c.c Ninety.lean; leanc -O2 c.c -o c; ./c
Two routes count as different when some comparison of a turned start item with a kept one differs. `Kept.lean` proves the 96 of the step that carries. -/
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
/-- the start: four places and six edge charges. seen by comparing each turned start item with each kept start item -/
def startItems : List Nat := [pl 0, pl 1, pl 2, pl 3] ++ (List.range 6).map jj
def toImg (m : M) (v : Nat) : Nat := (List.range 12).foldl (fun s i => if v.testBit i then Nat.xor s (m[i]!) else s) 0
def tableOf (m : M) : List Bool := startItems.flatMap fun s => startItems.map fun k => B (toImg m s) k
def code (m : M) : Nat := (tableOf m).foldl (fun n b => 2 * n + (if b then 1 else 0)) 1
/-- the net seen by the kept start items: number the classes, list the three neighbours with the edge used -/
def seenNet (w : List Nat) : Array (Array (Nat × Nat)) := Id.run do
  let mut idx : Std.HashMap Nat Nat := {}; let mut reps : Array (Nat × M) := #[(0, one)]; idx := idx.insert (code one) 0
  let mut nb : Array (Array (Nat × Nat)) := #[]; let mut i := 0
  while i < reps.size do
    let (u, m) := reps[i]!; let mut row := #[]
    for (e, v) in moves u do
      let m' := act w u v e m; let c := code m'
      match idx.get? c with | some k => row := row.push (e, k) | none => idx := idx.insert c reps.size; row := row.push (e, reps.size); reps := reps.push (v, m')
    nb := nb.push row; i := i + 1
  return nb
partial def ls (nb : Array (Array (Nat × Nat))) (k u start : Nat) (path : List (Nat × Nat × Nat)) (vis : List Nat) : List (List (Nat × Nat × Nat)) :=
  if k == 0 then (if u == start then [path] else []) else
  nb[u]!.toList.flatMap fun (e, v) => match path with
    | (_, a, _) :: _ => if a == v || (k > 1 && vis.contains v) then [] else ls nb (k-1) v start ((e, u, v) :: path) (v :: vis)
    | [] => ls nb (k-1) v start [(e, u, v)] (v :: vis)
def rank (vs : List Nat) : Nat := Id.run do
  let mut b : Array Nat := Array.mkArray 500 0; let mut r := 0
  for v0 in vs do
    let mut v := v0
    while v != 0 do
      let h := v.log2
      if b[h]! == 0 then b := b.set! h v; r := r + 1; v := 0 else v := v ^^^ b[h]!
  return r
def report (name : String) (w : List Nat) : IO Unit := do
  let nb := seenNet w; let n := nb.size
  let mut front := [0]; let mut seen := [0]; let mut d := [1]
  for _ in [0:20] do
    let nx := (front.flatMap fun u => nb[u]!.toList.map (·.2)).eraseDups.filter fun v => !seen.contains v
    if !nx.isEmpty then d := d ++ [nx.length]; seen := seen ++ nx; front := nx
  IO.println s!"{name}: places {n}, simple {(List.range n).all fun u => (nb[u]!.map (·.2)).toList.eraseDups.length == 3}, by distance {d}"
  let edges := ((List.range n).flatMap fun u => nb[u]!.toList.filterMap fun (_, v) => if u < v then some (u, v) else none).toArray
  let eid := fun (a b : Nat) => (edges.findIdx? fun p => p == (min a b, max a b)).getD 999
  for k in [3:13] do
    let l : List (List (Nat × Nat × Nat)) := ls nb k 0 0 [] [0]
    if !l.isEmpty then
      let per : List (List Nat) := (nb[0]!.toList.map Prod.snd).map fun (a : Nat) => (nb[0]!.toList.map Prod.snd).map fun (b : Nat) => (l.filter fun (q : List (Nat × Nat × Nat)) => (q.getLastD (0,0,0)).2.2 == a && (q.headD (0,0,0)).2.1 == b).length
      let kinds : List (List Nat) := (l.map fun (q : List (Nat × Nat × Nat)) => q.reverse.map Prod.fst).take 8
      let all := (List.range n).map fun u => ((ls nb k u u [] [u]).map fun p => p.foldl (fun s (_, a, b) => s ||| (2 ^ (eid a b))) 0).eraseDups
      let set := all.flatten.eraseDups; let gains := all.map fun l => l.foldl (· ^^^ ·) 0
      IO.println s!"  loops of {k}: {l.length / 2} at a place, by pairs {per}; in all {set.length}; each edge in {((List.range edges.size).map fun e => (set.filter fun s => s.testBit e).length).eraseDups}; rank {rank set} of {edges.size - n + 1}; rank of gains {rank gains}; small edges {kinds}"
      if k ≥ 8 then return
def main : IO Unit := do
  report "carrying step, kept start items" [2,0,1,2]
  report "edge alone, kept start items" [2]
