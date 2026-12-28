/-! # One start for the shapes and for the test. Lean 4.15.0, core only. Agent-written, Dec 28, 2026.
`Short.a_cell_round_every_place` (run 19): in the endless net of two or more dimensions, six points round every place have the links `cell`. `Joint.lean` (run 23): the test on three sides. Here: the six points are six words on three sides. -/
namespace OneStart
/-- the net of a cell, as in `Short.cell`: five in a row and a sixth at the middle one -/
def cell (x y : Fin 6) : Bool := [(0,1),(1,2),(2,3),(3,4),(2,5)].contains (x.val, y.val) || [(0,1),(1,2),(2,3),(3,4),(2,5)].contains (y.val, x.val)
/-- a word on three sides: x bits, z bits (x = X, j = Z), as in `Joint.lean` -/
abbrev W := Nat × Nat
def par (n : Nat) : Bool := (List.range 3).foldl (fun s i => xor s (n.testBit i)) false
def other (a b : W) : Bool := xor (par (Nat.land a.1 b.2)) (par (Nat.land a.2 b.1))
def fuse (a b : W) : W := (Nat.xor a.1 b.1, Nat.xor a.2 b.2)
/-- x1, j1, d = xxx, j2, x2, j3 -/
def six : Fin 6 → W := fun i => [(1, 0), (0, 1), (7, 0), (0, 2), (2, 0), (0, 4)].getD i.val (0, 0)
/-- **1. The six points of a cell are the start of the three sides:** the same are other, and the same are silent. -/
theorem the_cell_is_the_start_of_the_test : ∀ a b : Fin 6, other (six a) (six b) = cell a b := by decide
def fire (a b : W) : W := if other a b then fuse a b else a
def run (p : W) (l : List W) : W := l.foldl fire p
def s (i : Fin 6) : W := six i
/-- **2. Firing makes the four words of the test from the six:** jjx, jxj, xjj. d = xxx is there from the start. -/
theorem firing_makes_the_test : run (s 0) [s 1, s 2, s 3, s 4] = (4, 3) ∧ run (s 1) [s 2, s 3, s 4, s 5, s 2, s 3] = (2, 5) ∧ run (s 0) [s 1, s 2, s 3, s 5, s 2, s 1] = (1, 6) := by decide +kernel
end OneStart
#print axioms OneStart.the_cell_is_the_start_of_the_test
#print axioms OneStart.firing_makes_the_test
