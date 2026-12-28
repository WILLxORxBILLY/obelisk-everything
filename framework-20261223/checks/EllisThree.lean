/-! # Three charge planes. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
A profile on r planes = r digits in base 4: 0 neither, 1 x, 2 j, 3 y = x + j. Charged = not neither on an odd number of planes (steps 23 and 66). -/
namespace Three
def dig (u i : Nat) : Nat := u / 4 ^ i % 4
def B (r u v : Nat) : Bool := (List.range r).foldl (fun s i => xor s (dig u i != 0 && dig v i != 0 && dig u i != dig v i)) false
def q (r u : Nat) : Bool := (List.range r).foldl (fun s i => xor s (dig u i != 0)) false
def charged (r : Nat) : List Nat := (List.range (4 ^ r)).filter (q r)
/-- **1. On one plane and on two, no charged item joins two places:** if u and w are charged, different and silent to each other, no charged e is other to both. -/
theorem no_step_on_two : ([1, 2].all fun r => (charged r).all fun u => (charged r).all fun w => u == w || B r u w || (charged r).all fun e => !(B r u e && B r w e)) = true := by decide +kernel
/-- **2. On three planes one does:** x·· and ·x· are joined by jjx -/
theorem a_step_on_three : q 3 1 = true ∧ q 3 4 = true ∧ B 3 1 4 = false ∧ q 3 26 = true ∧ B 3 1 26 = true ∧ B 3 4 26 = true := by decide
/-- the four places: xxx, x··, ·x·, ··x -/
def places : List Nat := [21, 1, 4, 16]
def all36 : List Nat := [1, 2, 3, 4, 8, 12, 16, 21, 22, 23, 25, 26, 27, 29, 30, 31, 32, 37, 38, 39, 41, 42, 43, 45, 46, 47, 48, 53, 54, 55, 57, 58, 59, 61, 62, 63]
theorem all36_ok : charged 3 = all36 := by decide +kernel
/-- **3. Four places, and no fifth:** they are charged, silent to each other and add to nothing; the charged items silent to all of them are these four; and what is silent to all four is one of 8 sums. -/
theorem four_places : (places.all fun p => q 3 p && places.all fun r => !B 3 p r) = true ∧ places.foldl Nat.xor 0 = 0 ∧
    (all36.filter fun x => places.all fun p => !B 3 x p) = [1, 4, 16, 21] ∧ ((List.range 64).filter fun x => places.all fun p => !B 3 x p).length = 8 := by decide +kernel
/-- **4. Any three charged items that are silent to each other have exactly one more.** -/
theorem always_four : (all36.all fun a => (all36.filter fun b => Nat.blt a b && !B 3 a b).all fun b => (all36.filter fun c => Nat.blt b c && !B 3 a c && !B 3 b c).all fun c =>
    Nat.xor a (Nat.xor b c) == 0 || (q 3 (Nat.xor a (Nat.xor b c)) && !B 3 a (Nat.xor a (Nat.xor b c)) && !B 3 b (Nat.xor a (Nat.xor b c)))) = true := by decide +kernel
/-- which places an item is other to -/
def sees (e : Nat) : List Bool := places.map (B 3 e)
/-- **5. Each pair of places is joined, by four charged edges.** 4 charged items see no place, 8 see all, and 24 see exactly two: four for each of the six pairs. No item sees one or three. -/
theorem pairs_are_joined : ([[true,true,false,false],[true,false,true,false],[true,false,false,true],[false,true,true,false],[false,true,false,true],[false,false,true,true]].all fun t => (all36.filter fun e => sees e == t).length == 4) = true ∧
    (all36.filter fun e => (sees e).all id).length = 8 ∧ (all36.filter fun e => (sees e).all not).length = 4 := by decide +kernel
/-- **6. Firing makes all 36** from x and j on each plane and the one joint item xxx: each later item in this list is an earlier one fired with a start item -/
def start : List Nat := [1, 2, 4, 8, 16, 32, 21]
def order : List Nat := [1, 2, 4, 8, 16, 32, 21, 3, 23, 12, 29, 48, 53, 22, 31, 55, 25, 61, 37, 30, 54, 27, 63, 39, 57, 45, 26, 62, 38, 59, 47, 42, 41, 58, 46, 43]
theorem all_made : order.take 7 = start ∧ order.length = 36 ∧ (all36.all order.contains) = true ∧
    ((List.range 29).all fun k => let x := order.getD (k + 7) 0; start.any fun a => B 3 a x && (order.take (k + 7)).contains (Nat.xor x a)) = true := by decide +kernel
/-- an edge for each pair 01 02 03 12 13 23, charged, such that edges that meet are silent to each other -/
def forms (t : List Bool) : List Nat := all36.filter fun e => sees e == t
def sil (e : Nat) (l : List Nat) : Bool := l.all fun f => !B 3 e f
def choices : List (List Nat) :=
  (forms [true,true,false,false]).flatMap fun a => ((forms [true,false,true,false]).filter (sil · [a])).flatMap fun b => ((forms [true,false,false,true]).filter (sil · [a, b])).flatMap fun c =>
  ((forms [false,true,true,false]).filter (sil · [a, b])).flatMap fun d => ((forms [false,true,false,true]).filter (sil · [a, c, d])).flatMap fun e => ((forms [false,false,true,true]).filter (sil · [b, c, d, e])).map fun f => [a, b, c, d, e, f]
def round (s : List Nat) (l : List Nat) : Nat := l.foldl (fun x k => Nat.xor x (s.getD k 0)) 0
/-- **7. There are 16 such choices, and in every one each triangle adds up to the place opposite.** Opposite edges are other to each other. -/
theorem loops_are_places : choices.length = 16 ∧ (choices.all fun s => [[3,4,5],[1,2,5],[0,2,4],[0,1,3]].map (round s) == places) = true ∧
    (choices.all fun s => [(0,5),(1,4),(2,3)].all fun (i, k) => B 3 (s.getD i 0) (s.getD k 0)) = true := by decide +kernel
/-- **8. The 16 are one, up to the turns by the places themselves.** -/
def turn (a x : Nat) : Nat := if B 3 a x then Nat.xor x a else x
def turned (m : Nat) (s : List Nat) : List Nat := s.map fun e => (List.range 4).foldl (fun e v => if m.testBit v then turn (places.getD v 0) e else e) e
theorem sixteen_are_one : (((List.range 16).map fun m => turned m [2, 8, 32, 26, 38, 41]).all choices.contains) = true ∧ ((List.range 16).map fun m => turned m [2, 8, 32, 26, 38, 41]).eraseDups.length = 16 := by decide +kernel
/-- **9. Each place is the sum of its three loops:** the law of `ELLIS-net.md` -/
theorem the_law : (choices.all fun s => (List.range 4).all fun v =>
    let t := [[3,4,5],[1,2,5],[0,2,4],[0,1,3]]; places.getD v 0 == ((List.range 4).filter (· != v)).foldl (fun x k => Nat.xor x (round s (t.getD k []))) 0) = true := by decide +kernel
end Three
#print axioms Three.no_step_on_two
#print axioms Three.always_four
#print axioms Three.pairs_are_joined
#print axioms Three.all_made
#print axioms Three.loops_are_places
#print axioms Three.sixteen_are_one
#print axioms Three.the_law
