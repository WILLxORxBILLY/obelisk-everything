/-! # A row is a line of points. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
A row of eight items s0 .. s7: each is other to the next one only. An item = 8 bits, which start items are in it. -/
namespace Points
def bit (u i : Nat) : Bool := u.testBit i
def B (u v : Nat) : Bool := (List.range 7).foldl (fun s i => xor s (xor (bit u i && bit v (i + 1)) (bit u (i + 1) && bit v i))) false
/-- nine points 0 .. 8. The item between the points a < b = the start items a, a + 1, .., b - 1. So s i is the item between i and i + 1. -/
def between (a b : Nat) : Nat := 2 ^ b - 2 ^ a
def pairs : List (Nat × Nat) := (List.range 9).flatMap fun a => (List.range 9).filterMap fun b => if Nat.blt a b then some (a, b) else none
def common (p r : Nat × Nat) : Nat := [p.1, p.2].countP fun x => x == r.1 || x == r.2
/-- **1. Two items are other just when they have one end in common.** -/
theorem other_is_a_common_end : (pairs.all fun p => pairs.all fun r => B (between p.1 p.2) (between r.1 r.2) == (common p r == 1)) = true := by decide +kernel
/-- **2. To fire is to draw the third side:** from a to b and from b to c gives from a to c -/
theorem third_side : ((List.range 9).all fun a => (List.range 9).all fun b => (List.range 9).all fun c => !(Nat.blt a b && Nat.blt b c) || (B (between a b) (between b c) && Nat.xor (between a b) (between b c) == between a c)) = true := by decide +kernel
def grow (w : List Nat) : List Nat := (w ++ w.flatMap fun u => (w.filter fun v => B u v && !w.contains (Nat.xor u v)).map fun v => Nat.xor u v).eraseDups
def start : List Nat := (List.range 8).map fun i => between i (i + 1)
def all : List Nat := pairs.map fun p => between p.1 p.2
/-- how many items are other to both ends of the row -/
def joins (w : List Nat) : Nat := (w.filter fun u => B u (between 0 1) && B u (between 7 8)).length
/-- **3. Depth 1, 2, 3: in the end each two of the nine points have a direct item,** 36 in all. The ends of the row are joined at depth 3, and not before. -/
theorem all_pairs : (grow start).length = 15 ∧ (grow (grow start)).length = 26 ∧ (grow (grow (grow start))).length = 36 ∧ all.all (grow (grow (grow start))).contains = true ∧ grow (grow (grow (grow start))) = grow (grow (grow start)) ∧
    joins start = 0 ∧ joins (grow start) = 0 ∧ joins (grow (grow start)) = 0 ∧ joins (grow (grow (grow start))) = 4 := by decide +kernel
/-- **4. If made items do not act, the ends stay apart:** nothing is new after depth 1, and with these 15 items the way from the first item of the row to the last has four links, and not less -/
def near (w : List Nat) (l : List Nat) : List Nat := w.filter fun v => l.contains v || l.any fun u => B u v
theorem small_items_keep_far : let w := grow start; let n1 := near w [between 0 1]; let n2 := near w n1; let n3 := near w n2; n3.contains (between 7 8) = false ∧ (near w n3).contains (between 7 8) = true := by decide +kernel
/-- **5. Replace one item at a time: the row is shuffled.** s1 takes on s2 and then s3. Then it is other to s0 and to s3, and silent to s2. -/
theorem shuffled : let a := Nat.xor (between 1 2) (between 2 3); let b := Nat.xor a (between 3 4)
    B (between 1 2) (between 2 3) = true ∧ B a (between 3 4) = true ∧ B b (between 0 1) = true ∧ B b (between 3 4) = true ∧ B b (between 2 3) = false := by decide +kernel
end Points
#print axioms Points.other_is_a_common_end
#print axioms Points.third_side
#print axioms Points.all_pairs
#print axioms Points.small_items_keep_far
#print axioms Points.shuffled
