/-! # The net that the places see, when a step carries. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
A step from u to w exchanges the places u and w and leaves the others (`Step.same_on_places`, `Carry.others_stay`). A place of this net = where each of the four
places of the tetrahedron is now, as a list. The first entry is where the traveller is. -/
namespace Sheet
abbrev Seen := List Nat
def next (s : Seen) (w : Nat) : Seen := let u := s.headD 9; s.map fun q => if q == u then w else if q == w then u else q
def nbrs (s : Seen) : List Seen := ((List.range 4).filter fun w => w != s.headD 9).map (next s)
def grow (l : List Seen) : List Seen := (l ++ l.flatMap nbrs).eraseDups
def net : List Seen := grow (grow (grow (grow [[0,1,2,3]])))
/-- **1. 24 places, three edges at each, and every step can be taken back** -/
theorem twenty_four : net.length = 24 ∧ (grow net).length = 24 ∧ (net.all fun s => (nbrs s).eraseDups.length == 3 && (nbrs s).all fun t => (nbrs t).contains s) = true := by decide +kernel
def routes (s : Seen) : Nat → List (List Seen)
  | 0 => [[s]]
  | k+1 => (routes s k).flatMap fun r => ((nbrs (r.headD [])).filter fun t => some t != (r.drop 1).head?).map fun t => t :: r
/-- closed routes of k steps from s, both ways round -/
def loops (s : Seen) (k : Nat) : List (List Seen) := (routes s k).filter fun r => r.head? == some s && (r.drop 1).head? != (r.reverse.drop 1).head?
/-- **2. No loop under six edges. Three loops of six at each place, one for each pair of edges.** (Each is listed both ways round.) -/
theorem one_for_each_pair : (net.all fun s => ([3,4,5].all fun k => (loops s k).isEmpty) && (loops s 6).length == 6 &&
    (nbrs s).all fun a => (nbrs s).all fun b => a == b || ((loops s 6).filter fun r => (r.drop 1).head? == some a && (r.reverse.drop 1).head? == some b).length == 1) = true := by decide +kernel
/-- a loop as a set of places, in the order of `net` -/
def asSet (r : List Seen) : List Seen := net.filter fun s => r.contains s
def six : List (List Seen) := (net.flatMap fun s => (loops s 6).map asSet).eraseDups
/-- the twelve loops, written out: each as the numbers of its places in `net` -/
def twelve : List (List Nat) := [[0, 1, 2, 4, 6, 10], [0, 1, 3, 5, 8, 12], [0, 2, 3, 7, 9, 15], [1, 4, 5, 11, 13, 21], [2, 6, 7, 14, 16, 22], [3, 8, 9, 17, 18, 19], [4, 10, 11, 17, 19, 20], [5, 12, 13, 14, 22, 23], [6, 10, 14, 18, 19, 23], [7, 11, 15, 16, 20, 21], [8, 12, 16, 17, 20, 22], [9, 13, 15, 18, 21, 23]]
theorem twelve_ok : (six.map (fun l => (List.range 24).filter fun i => l.contains (net.getD i [])) == twelve) = true := by decide +kernel
/-- **3. A closed sheet:** 24 places, 36 edges, 12 loops of six; each place is on three of them, and each edge on two. 24 - 36 + 12 = 0. -/
theorem closed_sheet : twelve.length = 12 ∧ ((List.range 24).all fun i => (twelve.filter fun l => l.contains i).length == 3) = true ∧
    ((List.range 24).all fun i => (nbrs (net.getD i [])).all fun t => (twelve.filter fun l => l.contains i && l.contains (net.indexOf t)).length == 2) = true ∧
    24 * 3 = 36 * 2 ∧ 24 + 12 = 36 := by decide +kernel
/-- for each place, the numbers of its three loops -/
def three : List (Nat × Nat × Nat) := (List.range 24).map fun i => let l := (List.range 12).filter fun k => (twelve.getD k []).contains i; (l.getD 0 0, l.getD 1 0, l.getD 2 0)
/-- **4. Empty, and not flat.** A pattern says which of the 12 loops are odd. With every place even, 4 patterns are left: all flat, and three that are not. -/
theorem empty_patterns : ((List.range 4096).filter fun m => three.all fun (a, b, c) => !(xor (m.testBit a) (xor (m.testBit b) (m.testBit c)))).length = 4 := by decide +kernel
end Sheet
#print axioms Sheet.twenty_four
#print axioms Sheet.one_for_each_pair
#print axioms Sheet.twelve_ok
#print axioms Sheet.closed_sheet
#print axioms Sheet.empty_patterns
