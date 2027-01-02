#!/bin/bash
# Writes Kept.lean. The two long lists (rows, next) are printed by Lean from the definitions in the first part. Needs lean 4.15.0 on the PATH.
cat > kept_head.txt <<'E'
/-! # What the kept start items can see. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
The start of the net: four places and six edge charges. By step 83 they are kept. After a route, each start item has been turned; it can be compared with each kept one.
Two routes are seen as different when some such comparison differs. A profile = 12 bits: x on the edges 01 02 03 12 23 31 (low), j on them (high). -/
namespace Kept
def ends : List (Nat × Nat) := [(0,1),(0,2),(0,3),(1,2),(2,3),(3,1)]
def par (t : Nat) : Bool := (List.range 6).foldl (fun s i => xor s (t.testBit i)) false
def B (u v : Nat) : Bool := par (Nat.xor (Nat.land (u % 64) (v / 64)) (Nat.land (u / 64) (v % 64)))
def place (v : Nat) : Nat := [7, 41, 26, 52].getD v 0
def edge (e : Nat) : Nat := 2 ^ (6 + e)
def start : List Nat := [0,1,2,3].map place ++ (List.range 6).map edge
theorem places_ok : ([0,1,2,3].all fun v => (List.range 6).all fun e => (place v).testBit e == ((ends.getD e (9,9)).1 == v || (ends.getD e (9,9)).2 == v)) = true := by decide
def turn (a x : Nat) : Nat := if B a x then Nat.xor x a else x
/-- the step from u to w along the edge e: the turn by u + e, then the turn by e + w -/
def step (u w e x : Nat) : Nat := turn (Nat.xor (edge e) (place w)) (turn (Nat.xor (place u) (edge e)) x)
def moves (u : Nat) : List (Nat × Nat) := (List.range 6).filterMap fun e => let p := ends.getD e (9,9); if p.1 == u then some (e, p.2) else if p.2 == u then some (e, p.1) else none
/-- the ten comparisons of x with the kept start items, side by side: with the edge charge e it is bit e of x; with the place v it is how many j of x are at v, by twos -/
def look (x : Nat) : Nat := (List.range 6).foldl (fun n e => if x.testBit (6 + e) then Nat.xor n (64 * (2 ^ (ends.getD e (9,9)).1 + 2 ^ (ends.getD e (9,9)).2)) else n) (x % 64)
/-- `look` is the ten comparisons. Checked on the 12 single bits; both sides add up over sums. -/
theorem look_ok : ((List.range 12).all fun b => (List.range 6).all (fun e => (look (2 ^ b)).testBit e == B (2 ^ b) (edge e)) && (List.range 4).all fun v => (look (2 ^ b)).testBit (6 + v) == B (2 ^ b) (place v)) = true := by decide +kernel
/-- all 100 comparisons of the turned items with the kept ones, as one number -/
def seen (l : List Nat) : Nat := l.foldl (fun n x => 1024 * n + look x) 1
/-- for each of the 96 classes: where the route ends, and the ten start items as one route to it leaves them -/
E
cat > kept_tail.txt <<'E'
def table : List Nat := rows.map fun r => seen r.2
/-- **1. The 96 classes are all different, and the first is standing still.** -/
theorem different : rows.length = 96 ∧ table.eraseDups.length = 96 ∧ (rows.headD (9, [])) = (0, start) := by decide +kernel
/-- **2. Each step leads from class to class as listed.** So no route leads out of the 96. (What a step does to a class does not depend on the route taken as its example: two examples
differ by sums of edges that are silent to every start item, and a step leaves those alone.) -/
theorem closed : ((rows.zip next).all fun (r, n) => ((moves r.1).zip n).all fun ((e, w), k) =>
    let s := rows.getD k (9, []); s.1 == w && seen (r.2.map (step r.1 w e)) == seen s.2) = true := by decide +kernel
/-- **3. Every class is reached:** each but the first is next to an earlier one -/
theorem reached : ((List.range 96).all fun k => k == 0 || (List.range k).any fun i => (next.getD i []).contains k) = true := by decide +kernel
/-- **4. What no start item can see:** a loop of edge charges. Here the triangle 0 1 2 and the triangle 0 2 3. -/
theorem loops_unseen : ([edge 0 + edge 3 + edge 1, edge 1 + edge 4 + edge 2].all fun l => start.all fun k => !B l k) = true := by decide +kernel
/-! ## One pair. The acts made of the turns by x and by y, x and y other: 1 = the turn by x, 2 = the turn by y. A profile = (x-part, y-part) as 1, 2, 3. -/
def t (l v : Nat) : Nat := if v == 0 || v == l then v else Nat.xor v l
def go (w : List Nat) (v : Nat) : Nat := w.foldl (fun v l => t l v) v
def six : List (List Nat) := [[],[1],[2],[1,2],[2,1],[1,2,1]]
def swapped (w : List Nat) : List Nat := w.map fun l => 3 - l
/-- **5. On one pair there are six acts. Four are undone by the act back, and two of these take x to y:** one of them is a single turn, the turn by x + y -/
theorem one_pair : (six.map fun w => [1,2,3].map (go w)).eraseDups.length = 6 ∧ (six.filter fun w => [1,2,3].all fun v => go (swapped w) (go w v) == v) = [[],[1,2],[2,1],[1,2,1]] ∧
    (six.filter fun w => go w 1 == 2) = [[2,1],[1,2,1]] ∧ [1,2,3].map (go [1,2,1]) = [1,2,3].map (t 3) := by decide
end Kept
#print axioms Kept.different
#print axioms Kept.closed
#print axioms Kept.reached
#print axioms Kept.one_pair
E
{ sed 's/ := by decide.*/ := sorry/' kept_head.txt | sed '$d'; cat <<'E'
def grow : Nat → Nat → Array (Nat × List Nat) → List (List Nat) → Array (Nat × List Nat) × List (List Nat)
  | 0, _, r, n => (r, n)
  | f+1, i, r, n => if i ≥ r.size then (r, n) else
    let (u, l) := r[i]!
    let (r, row) := (moves u).foldl (fun (r, row) (e, w) => let l' := l.map (step u w e)
      match r.findIdx? fun s => s.1 == w && seen s.2 == seen l' with | some k => (r, row ++ [k]) | none => (r.push (w, l'), row ++ [r.size])) (r, [])
    grow f (i+1) r (n ++ [row])
#eval IO.println s!"def rows : List (Nat × List Nat) := {(grow 200 0 #[(0, start)] []).1.toList}"
#eval IO.println s!"def next : List (List Nat) := {(grow 200 0 #[(0, start)] []).2}"
end Kept
E
} > kept_gen.lean
lean kept_gen.lean 2>/dev/null | grep '^def ' > kept_lists.txt
{ cat kept_head.txt; sed -n 1p kept_lists.txt; echo '/-- for each class, the classes reached along its three edges -/'; sed -n 2p kept_lists.txt; cat kept_tail.txt; } > Kept.lean
rm -f kept_head.txt kept_tail.txt kept_gen.lean kept_lists.txt
