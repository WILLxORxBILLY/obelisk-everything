/-! # The cube, with a law. Lean 4.15.0, core only. Agent-written, Dec 27, 2026.
8 places, 12 edges, 6 faces. A profile is 24 bits: the low 12 are x (places use them), the high 12 are j (loops use them). -/
namespace CubeLaw
def ends : List (Nat × Nat) := [(0,1),(2,3),(4,5),(6,7), (0,2),(1,3),(4,6),(5,7), (0,4),(1,5),(2,6),(3,7)]
def place (v : Nat) : Nat := (List.range 12).foldl (fun s e => let p := ends.getD e (99,99); if p.1 = v ∨ p.2 = v then s + 2 ^ e else s) 0
/-- a face: a direction d and a side s; its corners are the places whose bit d is s; its edges join two of its corners -/
def corner (f : Nat × Nat) (v : Nat) : Bool := (v / 2 ^ f.1) % 2 == f.2
def faces : List (Nat × Nat) := [(0,0),(0,1),(1,0),(1,1),(2,0),(2,1)]
def loop (f : Nat × Nat) : Nat := (List.range 12).foldl (fun s e => let p := ends.getD e (99,99); if corner f p.1 && corner f p.2 then s + 2 ^ (12 + e) else s) 0
/-- the law's profile at v: the place, with the three loops that have a corner there -/
def law (v : Nat) : Nat := (faces.filter fun f => corner f v).foldl (fun s f => Nat.xor s (loop f)) (place v)
def B (u v : Nat) : Bool := (List.range 12).foldl (fun s e => xor s (xor (u.testBit e && v.testBit (12 + e)) (u.testBit (12 + e) && v.testBit e))) false
/-- charge of step 23: the number of edges that are not neither, by twos -/
def q (u : Nat) : Bool := (List.range 12).foldl (fun s e => xor s (u.testBit e || u.testBit (12 + e))) false
def V : List Nat := List.range 8
/-- **1. Places are charged and loops are not. The law's profiles are charged, and all are silent to each other.** -/
theorem table : (V.all fun v => q (place v) && q (law v)) = true ∧ (faces.all fun f => !q (loop f)) = true ∧
    (V.all fun v => V.all fun w => !B (law v) (law w)) = true ∧ (V.all fun v => faces.all fun f => !B (place v) (loop f)) = true := by decide +kernel
/-- **2. The eight law profiles add to nothing, as the eight places do, and no smaller sum of them does.** -/
def sums : List Nat → List Nat
  | [] => [0]
  | a :: t => let r := sums t; r ++ r.map fun x => Nat.xor a x
theorem total : (V.map law).foldl Nat.xor 0 = 0 ∧ (V.map place).foldl Nat.xor 0 = 0 ∧
    ((sums (V.map law)).filter fun x => x == 0).length = 2 ∧ ((sums (V.map place)).filter fun x => x == 0).length = 2 := by decide +kernel
/-- **3. Which loops at a place single out no edge?** The three loops at a place belong to its three pairs of edges. A choice of some of them
is left alone by every relabelling of the edges only when it is none or all. -/
theorem none_or_all : ∀ a b c : Bool, (a = b ∧ b = c) ↔ ((a, b, c) = (false, false, false) ∨ (a, b, c) = (true, true, true)) := by decide
/-- signs for the six faces, as 6 bits. The faces add to nothing, so their signs add to 0. -/
def signs : List Nat := (List.range 64).filter fun s => ((List.range 6).filter fun i => s.testBit i).length % 2 == 0
def around (s v : Nat) : Bool := ((List.range 6).filter fun i => s.testBit i && corner (faces.getD i (9,9)) v).length % 2 == 1
/-- **4. With every place even, the loops need not be: 4 of the 32 patterns are left.** One is flat. The other three are not. -/
theorem empty_can_curve : signs.length = 32 ∧ (signs.filter fun s => V.all fun v => !around s v).length = 4 := by decide +kernel
/-- **5. One sign is left over, the same at every place:** patterns with every place odd exist too, and there are as many -/
theorem one_sign_left : (signs.filter fun s => V.all fun v => around s v).length = 4 := by decide +kernel
/-- Only two places together are uncharged, so only a difference between places has a sign. With every two places alike, 8 patterns are left: the 4 and the 4. -/
theorem every_two_alike : (signs.filter fun s => V.all fun v => around s v == around s 0).length = 8 := by decide +kernel
/-- **5b. The law is one round away.** For each place and each two of its edges, turn by the two steps on them. No order is needed: these 24 are silent to each other. -/
def pairs : List Nat := V.flatMap fun v => let l := (List.range 12).filter fun e => (ends.getD e (99,99)).1 == v || (ends.getD e (99,99)).2 == v
  l.flatMap fun a => (l.filter fun b => decide (a < b)).map fun b => 2 ^ (12 + a) + 2 ^ (12 + b)
def turn (a x : Nat) : Nat := if B a x then Nat.xor x a else x
def oneRound (x : Nat) : Nat := pairs.foldl (fun x a => turn a x) x
theorem law_is_one_round : pairs.length = 24 ∧ (pairs.all fun a => pairs.all fun b => !B a b) = true ∧ (V.all fun v => oneRound (place v) == law v) = true ∧
    (V.all fun v => oneRound (law v) == place v) = true ∧ (faces.all fun f => oneRound (loop f) == loop f) = true := by decide +kernel
/-- **6. Opposite places have the same loops:** the three loops at v add to the three loops at the far corner -/
theorem far_corner : (V.all fun v => Nat.xor (law v) (place v) == Nat.xor (law (7 - v)) (place (7 - v))) = true := by decide +kernel
end CubeLaw
#print axioms CubeLaw.table
#print axioms CubeLaw.total
#print axioms CubeLaw.empty_can_curve
