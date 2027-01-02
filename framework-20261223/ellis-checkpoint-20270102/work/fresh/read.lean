/- Do the old places still read right, if any links take in new places? The cube net: places next to each other are other, and no other pair. n × n × n places, closed round (n even). An old place is the sum of the new places of its region. -/
structure Net where (adj : Array (List Nat)) (reg : Array (List Nat)) (links : List (Nat × Nat))
def start (n : Nat) : Net := Id.run do
  let N := n*n*n; let id := fun (x y z : Nat) => (x%n)*n*n + (y%n)*n + z%n; let mut L := []
  for x in [0:n] do for y in [0:n] do for z in [0:n] do L := (id x y z, id (x+1) y z) :: (id x y z, id x (y+1) z) :: (id x y z, id x y (z+1)) :: L
  let mut adj : Array (List Nat) := Array.mkArray N []
  for (a, b) in L do adj := (adj.modify a (b :: ·)).modify b (a :: ·)
  return ⟨adj, (Array.range N).map fun i => [i], L⟩
/-- which old place a new one belongs to (N = none) -/
def owner (t : Net) (old : Nat) : Array Nat := Id.run do
  let mut o := Array.mkArray t.adj.size old; for r in [0:t.reg.size] do for i in t.reg[r]! do o := o.set! i r
  return o
/-- put k new places in a row on each chosen link b - c; they go to the region of c -/
def put (t : Net) (k : Nat) (choose : Nat → Bool) : Net := Id.run do
  let mut adj := t.adj; let mut reg := t.reg; let mut L := []; let mut i := 0; let own := owner t t.reg.size
  for (b, c) in t.links do
    if choose i then
      let s := adj.size; adj := adj.modify b (fun l => s :: l.erase c); adj := adj.modify c (fun l => (s+k-1) :: l.erase b)
      for j in [0:k] do adj := adj.push ((if j == 0 then b else s+j-1) :: [(if j == k-1 then c else s+j+1)])
      if own[c]! < reg.size then reg := reg.modify own[c]! (((List.range k).map (s + ·)) ++ ·)
      L := (b, s) :: (s+k-1, c) :: ((List.range (k-1)).map fun j => (s+j, s+j+1)) ++ L
    else L := (b, c) :: L
    i := i + 1
  return ⟨adj, reg, L⟩
/-- how many pairs of old places read otherwise than in the start -/
def wrong (t0 t : Net) : Nat := Id.run do
  let R := t.reg.size; let own := owner t R; let mut bad := 0
  for r in [0:R] do
    let mut row : Array Bool := Array.mkArray (R+1) false
    for i in t.reg[r]! do for j in t.adj[i]! do row := row.modify own[j]! not
    for s in [0:R] do if row[s]! != (t0.adj[r]!).contains s then bad := bad + 1
  return bad / 2
/-- can the places be sorted into two sets, so that links go only from the one to the other? how many links do not fit -/
def unfit (t : Net) : Nat := Id.run do
  let n := t.adj.size; let mut col : Array Nat := Array.mkArray n 2; let mut st := [0]; col := col.set! 0 0; let mut bad := 0
  while !st.isEmpty do
    match st with
    | i :: r => st := r; for j in t.adj[i]! do if col[j]! == 2 then col := col.set! j (1 - col[i]!); st := j :: st else if col[j]! == col[i]! then bad := bad + 1
    | [] => pure ()
  return bad / 2
def pick (g : StdGen) (n part : Nat) : Array Bool × StdGen := (List.range n).foldl (fun (a, g) _ => let (x, g) := randNat g 0 99; (a.push (x < part), g)) (#[], g)
/-- each place becomes m × m × m; region = the whole block, or the star: the corner and the steps along the three links -/
def blocks (n m : Nat) (star : Bool) : Net × Net := Id.run do
  let t := start (n*m); let id := fun (x y z : Nat) => x*(n*m)*(n*m) + y*(n*m) + z
  let reg := ((List.range n).flatMap fun x => (List.range n).flatMap fun y => (List.range n).map fun z => ((List.range m).flatMap fun a => (List.range m).flatMap fun b => (List.range m).filterMap fun c => if !star || (a > 0 && b == 0 && c == 0) || (a == 0 && b > 0 && c == 0) || (a == 0 && b == 0) then some (id (x*m+a) (y*m+b) (z*m+c)) else none)).toArray
  return (start n, ⟨t.adj, reg, t.links⟩)
def main : IO Unit := do
  let t0 := start 6; let mut g := mkStdGen 11
  IO.println s!"start: {t0.adj.size} places, {t0.links.length} links, not fitting two sets {unfit t0}"
  for k in [1, 2] do for part in [3, 30, 100] do
    let (c, g') := pick g t0.links.length part; g := g'; let t := put t0 k fun i => c[i]!
    let (c2, g'') := pick g t.links.length part; g := g''; let u := put t k fun i => c2[i]!
    IO.println s!"{k} new on {part} in 100 links: {t.adj.size} places, old pairs that read wrong {wrong t0 t}, links that fit no two sets {unfit t}; once more: {u.adj.size} places, wrong {wrong t0 u}, not fitting {unfit u}"
  for (m, s) in [(2,false),(3,false),(2,true),(3,true)] do let (a, b) := blocks 4 m s; IO.println s!"each place {m} x {m} x {m}, region = {if s then "star" else "whole block"}: old pairs that read wrong {wrong a b} of {a.links.length} links"
