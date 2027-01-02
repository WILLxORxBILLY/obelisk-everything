def dig (u i : Nat) : Nat := u / 4 ^ i % 4
def B (r u v : Nat) : Bool := (List.range r).foldl (fun s i => xor s (dig u i != 0 && dig v i != 0 && dig u i != dig v i)) false
def q (r u : Nat) : Bool := (List.range r).foldl (fun s i => xor s (dig u i != 0)) false
def path (n : Nat) : List (Nat × Nat) := (List.range (n-1)).map fun i => (i,i+1)
def sheet := [(0,1),(2,3),(4,5),(6,7),(0,2),(2,4),(4,6),(1,3),(3,5),(5,7)]
def cube := [(0,1),(2,3),(4,5),(6,7),(0,2),(1,3),(4,6),(5,7),(0,4),(1,5),(2,6),(3,7)]
def linked (es : List (Nat × Nat)) (i j : Nat) : Bool := es.contains (i,j) || es.contains (j,i)
partial def embed (pool : List Nat) (b : Nat → Nat → Bool) (es : List (Nat × Nat)) (N : Nat) (acc : List Nat) : Option (List Nat) :=
  let k := acc.length
  if k == N then some acc else
  let cand := pool.filter fun u => !acc.contains u && (List.range k).all fun i => b (acc.getD i 0) u == linked es i k
  cand.findSome? fun u => embed pool b es N (acc ++ [u])
def order (b : Nat → Nat → Bool) (st : List Nat) : List Nat := Id.run do
  let mut l := st; let mut i := 0
  while i < l.length do
    let x := l.getD i 0
    for a in st do if b a x && !l.contains (Nat.xor x a) then l := l ++ [Nat.xor x a]
    i := i + 1
  return l
def rounds (b : Nat → Nat → Bool) (st : List Nat) : List Nat := Id.run do
  let mut w := st; let mut out := [w.length]; let mut go := true
  while go do
    let mut nw := w
    for x in w do for y in w do if b x y && !nw.contains (Nat.xor x y) then nw := nw ++ [Nat.xor x y]
    if nw.length == w.length then go := false else w := nw; out := out ++ [w.length]
  return out
def main : IO Unit := do
  let C4 := (List.range 256).filter (q 4); let C3 := (List.range 64).filter (q 3)
  IO.println s!"charged {C4.length} {C3.length}"
  for (n, N, es) in [("branch8", 8, path 7 ++ [(2,7)]), ("sheet", 8, sheet), ("cube", 8, cube), ("row8", 8, path 8)] do
    match embed C4 (B 4) es N [] with
    | some s => IO.println s!"{n} start {s} rounds {rounds (B 4) s}"; IO.println s!"{n} order {order (B 4) s}"
    | none => IO.println s!"{n} none"
  for (n, N, es) in [("row6", 6, path 6), ("branch6", 6, path 5 ++ [(2,5)])] do
    match embed C3 (B 3) es N [] with
    | some s => IO.println s!"{n} start {s} rounds {rounds (B 3) s} order {order (B 3) s}"
    | none => IO.println s!"{n} none"
  -- in the cube's own world: a branched row of eight, with how each is made
  let bc := fun u v => (cube.foldl (fun s (i,j) => xor s (xor (Nat.testBit u i && Nat.testBit v j) (Nat.testBit u j && Nat.testBit v i))) false)
  let st := (List.range 8).map (2 ^ ·)
  let w := order bc st
  let small := (w.toArray.qsort fun a b => (w.indexOf a) < (w.indexOf b)).toList
  match embed small bc (path 7 ++ [(2,7)]) 8 [] with
  | some s => IO.println s!"cube world {w.length}; branched row inside {s}"
              for t in s do
                -- way back to a start item
                let mut x := t; let mut way := []; 
                while !st.contains x do
                  let i := w.indexOf x
                  let some a := st.find? (fun a => bc a (Nat.xor x a) && w.indexOf (Nat.xor x a) < i) | break
                  way := (st.indexOf a) :: way; x := Nat.xor x a
                IO.println s!"  {t} = start {st.indexOf x} then {way}"
  | none => IO.println "none"
