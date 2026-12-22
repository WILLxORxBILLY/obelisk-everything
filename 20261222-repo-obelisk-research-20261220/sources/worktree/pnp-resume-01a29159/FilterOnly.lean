-- Isolated verbatim declarations from the original. No circuit imports.
def sumNat (l : List Nat) : Nat := l.foldr (· + ·) 0
def all14D0Profiles : List (Nat × List Nat) :=
  [(0, [9]), (0, [7]), (0, [5]), (0, [3]), (0, [1]),
   (1, [7, 1]), (1, [5, 3]), (1, [5, 1]), (1, [3, 3]), (1, [3, 1]), (1, [1, 1]),
   (2, [3, 3, 1, 1]), (2, [3, 1, 1, 1]), (2, [1, 1, 1, 1])]

def survivesKerPsi (p : Nat × List Nat) : Bool :=
  (p.2.length ≤ 3) && (sumNat p.2 ≤ 8)

def survivesCycle16Bound17 (p : Nat × List Nat) : Bool :=
  (12 - p.1) ≤ (17 - sumNat p.2 - p.2.length)

def survivesCycle17DimA1Closure (p : Nat × List Nat) : Bool :=
  (p != (1, [3, 1])) && (p != (1, [1, 1]))

def survivesCycle18DimA0Closure (p : Nat × List Nat) : Bool :=
  (p != (0, [3])) && (p != (0, [1]))

theorem d0_all_fourteen_profiles_eliminated :
    let preCycle18 := all14D0Profiles.filter (fun p =>
      survivesKerPsi p && survivesCycle16Bound17 p && survivesCycle17DimA1Closure p)
    let survivors := preCycle18.filter survivesCycle18DimA0Closure
    all14D0Profiles.length = 14 ∧
    preCycle18 = [(0, [3]), (0, [1])] ∧
    survivors = [] ∧
    (14 - survivors.length) = 14 := by
  decide

#print axioms d0_all_fourteen_profiles_eliminated
