/-! # One model where areas add and the least area wins: the one-hub case

Agent-written, Dec 26, 2026. Lean 4.15.0 core only, by kernel evaluation (`decide +kernel`).

Four boundary vertices, one inner vertex (the hub), a ring edge between neighbours and a spoke from each
boundary vertex to the hub. A loop state is a choice of the four ring edges; the loop rule then fixes
the spokes. Each line has two cells at each end (four equal counts, 2 bits). The hub merges the line
ends it holds with a perfect joint: nothing for 0 lines, a pair for 2, and |x, y, x+y, x+ωy⟩ over GF(4)
for 4. Spoke `i` owns cells `2i, 2i+1`. All of this is word states, so entropy is a count
(Fattal et al. 2004). Ring lines are separate pieces, so they add (`Glue.ent_two`). -/
namespace Joint
abbrev W := Nat × Nat
def par (n : Nat) : Bool := (List.range 8).foldl (fun b i => b ^^ n.testBit i) false
def B (a b : W) : Bool := par (a.1 &&& b.2) ^^ par (a.2 &&& b.1)
def mul (a b : W) : W := (a.1 ^^^ b.1, a.2 ^^^ b.2)
def span : List W → List W
  | [] => [(0, 0)]
  | g :: gs => let s := span gs; s ++ s.map (mul g)

/-- the ring edges present; edge `i` joins boundary vertices `i` and `i+1` -/
def ring (c i : Nat) : Bool := c.testBit (i % 4)
/-- the loop rule at boundary vertex `i` fixes its spoke -/
def spoke (c i : Nat) : Bool := ring c (i + 3) ^^ ring c i
def active (c : Nat) : List Nat := (List.range 4).filter (spoke c)
/-- the hub also obeys the loop rule: 0, 2 or 4 spokes -/
theorem hub_even : ((List.range 16).all fun c => (active c).length % 2 == 0) = true := by decide +kernel

/-- words of the joint, written on the cells of the spokes that are present -/
def joint (c : Nat) : List W :=
  match active c with
  | [i, j] => [(4 ^ i + 4 ^ j, 0), (2 * (4 ^ i + 4 ^ j), 0), (0, 4 ^ i + 4 ^ j), (0, 2 * (4 ^ i + 4 ^ j))]
  | [_, _, _, _] => [(81, 0), (162, 0), (148, 0), (232, 0), (0, 21), (0, 42), (0, 73), (0, 142)]
  | _ => []

theorem joints_are_records : ((List.range 16).all fun c => (joint c).length == 2 * (active c).length &&
    (joint c).all fun a => (joint c).all fun b => !B a b) = true := by decide +kernel

/-- the listed words are independent: only the empty product gives the empty word -/
theorem joints_independent : ((List.range 16).all fun c =>
    ((span (joint c)).filter (· == (0, 0))).length == 1) = true := by decide +kernel

/-- cells of the spokes in region `A` (a mask of boundary vertices) -/
def cells (A : Nat) : Nat := ((List.range 4).filter A.testBit).foldl (fun m i => m ||| (3 * 4 ^ i)) 0
def linesIn (c A : Nat) : Nat := ((active c).filter A.testBit).length
/-- entropy of region `A` through the hub: cells present minus words that live on `A` -/
def hubS (c A : Nat) : Nat :=
  2 * linesIn c A - ((span (joint c)).filter fun w => ((w.1 ||| w.2) &&& (255 ^^^ cells A)) == 0).length.log2
def ringCross (c A : Nat) : Nat :=
  ((List.range 4).filter fun i => ring c i && (A.testBit i != A.testBit ((i + 1) % 4))).length
/-- lines crossed when the hub is put on A's side, and when it is put on the other side -/
def cutHubIn (c A : Nat) : Nat := ringCross c A + linesIn c (15 ^^^ A)
def cutHubOut (c A : Nat) : Nat := ringCross c A + linesIn c A

/-- **Areas add, and the least area wins.** For all 16 loop states and all 16 regions, the entropy is 2
bits times the least number of lines that any surface must cross. -/
theorem least_area : ((List.range 16).all fun c => (List.range 16).all fun A =>
    2 * ringCross c A + hubS c A == 2 * min (cutHubIn c A) (cutHubOut c A)) = true := by decide +kernel

/-- **The least surface moves with the state.** Region {0, 2}. In loop state 3 (ring edges 0 and 1) the
least surface puts the hub on the region's side. In loop state 6 (ring edges 1 and 2) it puts the hub on
the other side. Both states are in the even family below. -/
theorem surface_moves : cutHubIn 3 5 < cutHubOut 3 5 ∧ cutHubOut 6 5 < cutHubIn 6 5 := by decide +kernel

/-- **The least area is an AND.** Region {0, 1}, crossing ring edges empty. Only A can read edge 0 (`i`),
only the other side can read edge 2 (`j`). The least number of lines is 2 when both are present and 0
otherwise: the crossing of two private questions. -/
theorem least_is_and : ([false, true].all fun i => [false, true].all fun j =>
    (let c := (if i then 1 else 0) + (if j then 4 else 0);
     min (cutHubIn c 3) (cutHubOut c 3) == if i && j then 2 else 0)) = true := by decide +kernel

/-- **The even family has no private questions.** If the number of ring edges present is even, then any
three ring edges give the fourth. Two neighbouring vertices touch three, so both sides of every cut into
pairs can read all four, and with them the least area. -/
theorem even_family_readable : ((List.range 16).all fun c =>
    ((ring c 0 ^^ ring c 1 ^^ ring c 2 ^^ ring c 3) == true) ||
    (List.range 4).all fun i => ring c i == (ring c (i+1) ^^ ring c (i+2) ^^ ring c (i+3))) = true := by
  decide +kernel

/-- **Equal sizes.** Whole-number counts 4 on 1 row, 2 on 4 rows, 1 on 16 rows (0, 2, 4 spokes) all have
size 16, so no loop state is favoured. A line with only two equal counts cannot do this: 1 and 2 are not
both squares. -/
theorem equal_sizes : 4 * 4 * 1 = 16 ∧ 2 * 2 * 4 = 16 ∧ 1 * 1 * 16 = 16 ∧
    ((List.range 100).all fun a => (List.range 100).all fun b => a == 0 || a * a != 2 * (b * b)) = true := by
  decide +kernel
end Joint
#print axioms Joint.joints_are_records
#print axioms Joint.joints_independent
#print axioms Joint.least_area
#print axioms Joint.surface_moves
#print axioms Joint.least_is_and
#print axioms Joint.even_family_readable
#print axioms Joint.equal_sizes
