/-! The 32 route classes from place 0 are the edge sets whose odd-degree places are none or {0, w}. Lean 4.15.0 core. -/
def ends : List (Nat × Nat) := [(0,1),(0,2),(0,3),(1,2),(2,3),(3,1)]
def deg (n v : Nat) : Nat := ((List.range 6).filter fun e => n.testBit e && ((ends.getD e (9,9)).1 == v || (ends.getD e (9,9)).2 == v)).length
def boundary (n : Nat) : List Nat := [0,1,2,3].filter fun v => deg n v % 2 == 1
theorem thirty_two : ((List.range 64).filter fun n => boundary n == [] || (boundary n).length == 2 && (boundary n).contains 0).length = 32 ∧
    ((List.range 64).filter fun n => boundary n == []).length = 8 := by decide
#print axioms thirty_two
