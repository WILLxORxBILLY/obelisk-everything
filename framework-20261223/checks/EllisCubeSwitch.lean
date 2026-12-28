/-! # The cube switches its law on and off. Lean 4.15.0, core only. Agent-written, Dec 27, 2026.
8 places, 12 lines, 6 faces. A profile is 24 bits: the low 12 are x (places use them), the high 12 are j. y = x + j. -/
namespace CubeSwitch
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
theorem same_comparison : ((x ++ j ++ y ++ bare).all fun u => (x ++ j ++ y ++ bare).all fun v => B u v == B' u v) = true := by decide +kernel
/-- **1. One charged turn for each place does the same round as the 24 uncharged ones,** on places, on every line's charges, so on everything -/
def three (v : Nat) : Nat := (lines v).foldl (fun s e => s + on 4096 e) 0
def pairs : List Nat := V.flatMap fun v => (lines v).flatMap fun a => ((lines v).filter fun b => decide (a < b)).map fun b => on 4096 a + on 4096 b
theorem eight_charged_turns : (V.all fun v => q (three v)) = true ∧ (V.all fun v => V.all fun w => !B (three v) (three w)) = true ∧
    (V.all fun v => turns (V.map three) (place v) == law 4096 v) = true ∧
    ((x ++ j).all fun w => turns (V.map three) w == turns pairs w) = true := by decide +kernel
/-- blocks act one after the other, round and round; each acts on all the others -/
def act1 (i : Nat) (s : List (List Nat)) : List (List Nat) :=
  (s.zip (List.range s.length)).map fun p => if p.2 == i then p.1 else p.1.map (turns (s.getD i []))
def run : Nat → Nat → List (List Nat) → List (List (List Nat))
  | 0, _, _ => []
  | n+1, i, s => s :: run n ((i+1) % s.length) (act1 i s)
def lawM (m : Nat) : List Nat := V.map (law m)
/-- what the places are: 0 bare, 1 the law in x, 2 the law in j, 3 the law in y, 9 something else -/
def tag (p : List Nat) : Nat := if p == bare then 0 else if p == lawM 1 then 1 else if p == lawM 4096 then 2 else if p == lawM 4097 then 3 else 9
/-- **2. The lines bring j. Lines, places, lines, ...: the law in y at layers 3 and 4, bare again at 7 and 8.** -/
theorem comes_and_goes : (run 17 0 [j, bare]).map (fun s => tag (s.getD 1 [])) = [0,9,9,3,3,9,9,0,0,9,9,3,3,9,9,0,0] := by decide +kernel
/-- **3. The lines bring y. Then it is the law in j.** The places may also begin. -/
theorem the_third_meaning : (run 9 0 [y, bare]).map (fun s => tag (s.getD 1 [])) = [0,9,9,2,2,9,9,0,0] ∧
    (run 9 0 [bare, j]).map (fun s => tag (s.getD 0 [])) = [0,0,9,9,3,3,9,9,0] := by decide +kernel
/-- all at the same moment: each item adds every item that is other to it -/
def together (s : List Nat) : List Nat := s.map fun w => s.foldl (fun u a => if B' a w then Nat.xor u a else u) w
def runT : Nat → List Nat → List (List Nat)
  | 0, _ => []
  | n+1, s => s :: runT n (together s)
theorem at_the_same_moment : (runT 9 (j ++ bare)).map (fun s => tag (s.drop 12)) = [0,9,3,9,0,9,3,9,0] := by decide +kernel
/-- nothing merges on the way: the 20 items stay 20 -/
theorem nothing_merges : ((runT 9 (j ++ bare)).all fun s => s.eraseDups.length == 20) = true ∧
    ((run 17 0 [j, bare]).all fun s => s.flatten.eraseDups.length == 20) = true := by decide +kernel
/-- x with loops in x is the sum of the three neighbours -/
theorem loops_in_x : (V.all fun v => law 1 v == ((V.filter fun w => ends.contains (v, w) || ends.contains (w, v)).map place).foldl Nat.xor 0) = true := by decide +kernel
/-- **4. The whole net comes back after 16 layers.** So 2 and 4 hold for all time. -/
theorem whole_cycle : (run 17 0 [j, bare]).getLast? = some [j, bare] := by decide +kernel
end CubeSwitch
#print axioms CubeSwitch.same_comparison
#print axioms CubeSwitch.eight_charged_turns
#print axioms CubeSwitch.comes_and_goes
#print axioms CubeSwitch.at_the_same_moment
#print axioms CubeSwitch.whole_cycle
#print axioms CubeSwitch.nothing_merges
