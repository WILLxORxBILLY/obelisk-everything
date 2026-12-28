/-! # The 24 acts, and the net that the places see. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
The tetrahedron: places 0 to 3, edges 01 02 03 12 23 31. A profile = 12 bits: x on the six edges (low), j on the six edges (high). -/
namespace Step
def ends : List (Nat × Nat) := [(0,1),(0,2),(0,3),(1,2),(2,3),(3,1)]
def place (v : Nat) : Nat := (List.range 6).foldl (fun s e => let p := ends.getD e (9,9); if p.1 == v || p.2 == v then s + 2 ^ e else s) 0
def edge (e : Nat) : Nat := 2 ^ (6 + e)
def B (u v : Nat) : Bool := (List.range 6).foldl (fun s e => xor s (xor (u.testBit e && v.testBit (6 + e)) (u.testBit (6 + e) && v.testBit e))) false
def turn (a x : Nat) : Nat := if B a x then Nat.xor x a else x
/-- an act on the edge number e from u to w: a word, first letter first. 0 = turn by the place left, 1 = by the place reached, 2 = by the edge -/
def act (word : List Nat) (u w e x : Nat) : Nat := word.foldl (fun x l => turn (if l == 0 then place u else if l == 1 then place w else edge e) x) x
def all12 : List Nat := (List.range 12).map (2 ^ ·)
/-- what the word does to everything, on the edge 01 -/
def table (word : List Nat) : List Nat := all12.map (act word 0 1 0)
def words : List (List Nat) := [[],[0],[1],[2],[0,1],[0,2],[1,2],[2,0],[2,1],[0,1,2],[0,2,0],[0,2,1],[1,2,0],[1,2,1],[2,0,1],
  [0,1,2,0],[0,1,2,1],[0,2,0,1],[1,2,0,1],[2,0,1,2],[0,1,2,0,1],[0,2,0,1,2],[1,2,0,1,2],[0,1,2,0,1,2]]
/-- **1. The three turns make 24 different acts, and no more.** -/
theorem all_acts : (words.map table).eraseDups.length = 24 ∧ (words.all fun w => [0,1,2].all fun l => (words.map table).contains (table (w ++ [l]))) = true := by decide +kernel
/-- the step back is the same word with the two places exchanged -/
def undone (w : List Nat) : Bool := all12.all fun x => act w 1 0 0 (act w 0 1 0 x) == x
def carries (w : List Nat) : Bool := act w 0 1 0 (place 0) == place 1
/-- **2. Ten of them are undone by the step back. Four carry the place that is left to the place that is reached, and those four are among the ten.** -/
theorem ten_and_four : (words.filter undone).length = 10 ∧ words.filter carries = [[2,0,1,2],[0,2,0,1,2],[1,2,0,1,2],[0,1,2,0,1,2]] ∧ ((words.filter carries).all undone) = true := by decide +kernel
/-- **3. The other six:** two never use the edge, and four are the turn by the edge, between turns by the places -/
theorem the_other_six : (words.filter fun w => undone w && !carries w) = [[],[2],[0,1],[0,2,1],[1,2,0],[0,1,2,0,1]] := by decide +kernel
/-- **4. On the places all four that carry do the same: they exchange the two.** On every edge, both ways. -/
theorem same_on_places : ((words.filter carries).all fun w => (List.range 6).all fun e => let p := ends.getD e (9,9); [(p.1, p.2), (p.2, p.1)].all fun (u, v) =>
    (List.range 4).all fun q => act w u v e (place q) == place (if q == u then v else if q == v then u else q)) = true := by decide +kernel
/-- the first of the four is the step link by link (`Carry.step`): the turn by u + e, then by e + w -/
theorem links : (all12.all fun x => act [2,0,1,2] 0 1 0 x == turn (Nat.xor (edge 0) (place 1)) (turn (Nat.xor (place 0) (edge 0)) x)) = true := by decide +kernel
/-- a route = the places passed -/
def edgeOf (u w : Nat) : Nat := ((List.range 6).filter fun e => ends.getD e (9,9) == (u, w) || ends.getD e (9,9) == (w, u)).headD 9
def go (word : List Nat) : List Nat → Nat → Nat
  | u :: w :: t, x => go word (w :: t) (act word u w (edgeOf u w) x)
  | _, x => x
def step := [2,0,1,2]
def tri : List Nat := [0,1,2,0]
/-- **5. With a step that carries, order matters.** Round 0120 and then 0230 is not the same as the other way about, even for the places. With the edge's turn alone it is the same. -/
theorem order_matters : go step [0,1,2,0,2,3,0] (place 1) ≠ go step [0,2,3,0,1,2,0] (place 1) ∧
    (all12.all fun x => go [2] [0,1,2,0,2,3,0] x == go [2] [0,2,3,0,1,2,0] x) = true := by decide +kernel
/-- **6. A triangle once exchanges the two other places. Twice, it is nothing for the places, but not for the edges. Four times, it is nothing for everything.** -/
theorem triangle : [0,1,2,3].map (fun q => go step tri (place q)) = [place 0, place 2, place 1, place 3] ∧
    [0,1,2,3].map (fun q => go step (tri ++ tri.drop 1) (place q)) = [place 0, place 1, place 2, place 3] ∧
    (all12.all fun x => go step (tri ++ tri.drop 1) x == x) = false ∧
    (all12.all fun x => go step (tri ++ tri.drop 1 ++ tri.drop 1 ++ tri.drop 1) x == x) = true := by decide +kernel
end Step
#print axioms Step.all_acts
#print axioms Step.ten_and_four
#print axioms Step.the_other_six
#print axioms Step.same_on_places
#print axioms Step.order_matters
#print axioms Step.triangle
