/-! # Which charges the lines bring. Lean 4.15.0, core only. Agent-written, Dec 27, 2026.
8 places, 12 lines, 6 faces. A profile is 24 bits: the low 12 are x (places use them), the high 12 are j. y = x + j. -/
namespace CubeStarts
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
def turn (a x : Nat) : Nat := if B a x then Nat.xor x a else x
def turns (as : List Nat) (x : Nat) : Nat := as.foldl (fun x a => turn a x) x
def x := (List.range 12).map (on 1)
def j := (List.range 12).map (on 4096)
def y := (List.range 12).map (on 4097)
def bare := V.map place
/-- the comparison again, faster: put the 12 answers side by side and take them by twos -/
def par (t : Nat) : Bool := let a := Nat.xor t (t / 256); let a := Nat.xor a (a / 16); let a := Nat.xor a (a / 4); (Nat.xor a (a / 2)) % 2 == 1
def B' (u v : Nat) : Bool := par (Nat.xor (Nat.land (u % 4096) (v / 4096)) (Nat.land (u / 4096) (v % 4096)))
theorem same_comparison : ((x ++ j ++ y ++ bare).all fun u => (x ++ j ++ y ++ bare).all fun v => B u v == B' u v) = true := by decide +kernel
def step (as : List Nat) (w : Nat) : Nat := as.foldl (fun w a => if B' a w then Nat.xor w a else w) w
/-- blocks act one after the other, round and round; each acts on all the others -/
def act1 (i : Nat) (s : List (List Nat)) : List (List Nat) :=
  (s.zip (List.range s.length)).map fun p => if p.2 == i then p.1 else p.1.map (step (s.getD i []))
def lawM (m : Nat) : List Nat := V.map (law m)
/-- what the places are: 0 bare, 1 the law in x, 2 the law in j, 3 the law in y, 9 something else -/
def tag (p : List Nat) : Nat := if p == bare then 0 else if p == lawM 1 then 1 else if p == lawM 4096 then 2 else if p == lawM 4097 then 3 else 9
/-- after n layers: the net, and the tags the places have met on the way -/
def go : Nat → Nat → List (List Nat) → List Nat → List (List Nat) × List Nat
  | 0, _, s, seen => (s, seen)
  | n+1, i, s, seen => let t := act1 i s; let g := tag (t.getLastD []); go n ((i+1) % s.length) t (if seen.contains g then seen else seen ++ [g])
/-- **1. The lines bring x and j. Then the law with loops in j or y never comes,** in either order: 36 layers bring the whole net back.
Tag 1 is the place with loops in x, which is only the sum of its three neighbours (`CubeSwitch.loops_in_x`). -/
theorem x_then_j_never : go 36 0 [x, j, bare] [0] = ([x, j, bare], [0,9,1]) := by decide +kernel
theorem j_then_x_never : go 36 0 [j, x, bare] [0] = ([j, x, bare], [0,9,1]) := by decide +kernel
/-- **2. The lines bring j and y. Then it comes in both, one after the other.** -/
theorem j_and_y : go 36 0 [j, y, bare] [0] = ([j, y, bare], [0,9,2,1,3]) := by decide +kernel
/-- **3. The lines bring all three. Then the order decides:** never when x acts between j and y -/
theorem x_between_never : go 8 0 [j, x, y, bare] [0] = ([j, x, y, bare], [0,9]) ∧ go 8 0 [y, x, j, bare] [0] = ([y, x, j, bare], [0,9]) := by decide +kernel
/-- and it does come when x acts next to the places -/
theorem x_beside_the_places : (go 32 0 [j, y, x, bare] [0] = ([j, y, x, bare], [0,9,2]) ∧ go 32 0 [x, y, j, bare] [0] = ([x, y, j, bare], [0,9,2])) ∧
    (go 32 0 [x, j, y, bare] [0] = ([x, j, y, bare], [0,9,3]) ∧ go 32 0 [y, j, x, bare] [0] = ([y, j, x, bare], [0,9,3])) := by decide +kernel
end CubeStarts
#print axioms CubeStarts.same_comparison
#print axioms CubeStarts.x_then_j_never
#print axioms CubeStarts.j_then_x_never
#print axioms CubeStarts.x_between_never
#print axioms CubeStarts.x_beside_the_places
