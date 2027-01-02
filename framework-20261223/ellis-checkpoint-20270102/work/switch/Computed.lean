/-! # Two counts on the cube, computed and not proved. Lean 4.15.0, core only. Agent-written, Dec 27, 2026. To run: lean -c c.c Computed.lean; leanc -O2 c.c -o c; ./c
8 places, 12 lines, 6 faces. A profile is 24 bits: the low 12 are x (places use them), the high 12 are j. y = x + j. -/
namespace Computed
def ends : List (Nat × Nat) := [(0,1),(2,3),(4,5),(6,7), (0,2),(1,3),(4,6),(5,7), (0,4),(1,5),(2,6),(3,7)]
def V : List Nat := List.range 8
def lines (v : Nat) : List Nat := (List.range 12).filter fun e => (ends.getD e (99,99)).1 == v || (ends.getD e (99,99)).2 == v
def place (v : Nat) : Nat := (lines v).foldl (fun s e => s + 2 ^ e) 0
def corner (f : Nat × Nat) (v : Nat) : Bool := (v / 2 ^ f.1) % 2 == f.2
def faces : List (Nat × Nat) := [(0,0),(0,1),(1,0),(1,1),(2,0),(2,1)]
def faceLines (f : Nat × Nat) : List Nat := (List.range 12).filter fun e => corner f (ends.getD e (99,99)).1 && corner f (ends.getD e (99,99)).2
/-- a meaning m on line e: m = 1 is x, m = 4096 is j, m = 4097 is y -/
def on (m e : Nat) : Nat := m * 2 ^ e
def loop (m : Nat) (f : Nat × Nat) : Nat := (faceLines f).foldl (fun s e => s + on m e) 0
/-- the law of the last run, with its loops in the meaning m -/
def law (m v : Nat) : Nat := (faces.filter fun f => corner f v).foldl (fun s f => Nat.xor s (loop m f)) (place v)
def B (u v : Nat) : Bool := (List.range 12).foldl (fun s e => xor s (xor (u.testBit e && v.testBit (12 + e)) (u.testBit (12 + e) && v.testBit e))) false
def q (u : Nat) : Bool := (List.range 12).foldl (fun s e => xor s (u.testBit e || u.testBit (12 + e))) false
/-- the comparison again, faster: put the 12 answers side by side and take them by twos -/
def par (t : Nat) : Bool := let a := Nat.xor t (t / 256); let a := Nat.xor a (a / 16); let a := Nat.xor a (a / 4); (Nat.xor a (a / 2)) % 2 == 1
def B' (u v : Nat) : Bool := par (Nat.xor (Nat.land (u % 4096) (v / 4096)) (Nat.land (u / 4096) (v % 4096)))
def turn (a x : Nat) : Nat := if B' a x then Nat.xor x a else x
def turns (as : List Nat) (x : Nat) : Nat := as.foldl (fun x a => turn a x) x
def x := (List.range 12).map (on 1)
def j := (List.range 12).map (on 4096)
def y := (List.range 12).map (on 4097)
def bare := V.map place
/-- everything that firing makes from the lines' j and the places: turn by the start items until nothing new comes -/
def reach (gens : Array Nat) : IO (ByteArray × Nat) := do
  let mut seen : ByteArray := ByteArray.mkEmpty (2^24)
  for _ in [0:2^24] do seen := seen.push 0
  let mut todo : Array Nat := #[4096]; let mut n := 1
  seen := seen.set! 4096 1
  while !todo.isEmpty do
    let w := todo.back!; todo := todo.pop
    for a in gens do
      if B' a w then
        let z := Nat.xor w a
        if seen.get! z == 0 then seen := seen.set! z 1; todo := todo.push z; n := n + 1
  return (seen, n)
/-- one item at a time, in a given order of the 20; each acts once on all the others -/
def round (ord : List Nat) (s : List Nat) : List Nat := ord.foldl (fun s i => let a := s.getD i 0; s.map fun w => turn a w) s
def next (n : Nat) : Nat := (n * 1103515245 + 12345) % 2147483648
def shuffle (seed : Nat) : List Nat :=
  (((List.range 20).foldl (fun (p : Nat × List (Nat × Nat)) i => let r := next p.1; (r, (r / 65536, i) :: p.2)) (seed, [])).2.mergeSort (fun a b => a.1 ≤ b.1)).map (·.2)
/-- how many rounds bring the net back (0 = not within the limit), and whether the law came at the end of any round -/
def follow (ord : List Nat) (limit : Nat) : Nat × Bool := Id.run do
  let s0 := j ++ bare; let mut s := s0; let mut seen := false
  for k in [0:limit] do
    s := round ord s
    let p := s.drop 12
    if p == V.map (law 4096) || p == V.map (law 4097) then seen := true
    if s == s0 then return (k+1, seen)
  return (0, seen)
end Computed
open Computed in
def main : IO Unit := do
  let gens := (j ++ bare).toArray
  let (seen, n) ← reach gens
  let has := fun w => seen.get! w == 1
  IO.println s!"made: {n}; the whole start is in reach: {gens.all has}"
  IO.println s!"every place with any one loop in j: {V.all fun v => faces.all fun f => has (Nat.xor (place v) (loop 4096 f))}"
  IO.println s!"law in j: {V.all fun v => has (law 4096 v)}; law in y: {V.all fun v => has (law 4097 v)}"
  let r := (List.range 1000).map fun k => follow (shuffle (k*977+5)) 5000
  IO.println s!"mixed orders: {r.length}; came back: {(r.filter fun p => p.1 != 0).length}; law seen: {(r.filter fun p => p.2).length}"
  IO.println s!"lines first, then places: {follow (List.range 20) 5000}"
