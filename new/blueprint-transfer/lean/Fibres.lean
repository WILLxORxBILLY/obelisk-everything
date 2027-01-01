import Census

namespace Transfer
open Eight
set_option maxRecDepth 60000
set_option maxHeartbeats 20000000

abbrev Tail := Route × Bool
abbrev Node := Nat × List Tail

-- An active node records the current grade and the signed *remaining*
-- words in lexicographic order.  All its words have the same length.
-- A refusal consumes a symbol without changing the visible grade.
def trim (i : Nat) (xs : List Tail) : List Tail :=
  xs.filterMap fun (w,s) => match w with
  | [] => none
  | a::u => if a == i then some (u,s) else none

def nextGrade (x i : Nat) : Nat := if i == 4 then x else x ^^^ (axis i).toNat

def children (v : Node) : List Node := [0,1,2,3,4].filterMap fun i =>
  let ys := trim i v.2
  if ys.isEmpty then none else some (nextGrade v.1 i,ys)

def levels (xs : List Node) : Nat → List (List Node)
  | 0 => [xs]
  | k+1 => xs :: levels (xs.flatMap children) k

def population := levels [(128, routes.map fun w => (issue w,inversion w))] 9

def counts (all : List (List Node)) : List Nat :=
  let same := all.map List.eraseDups
  [all.flatten.length, same.flatten.length,
    (same.flatten.map (fun r => (children r).length)).sum,
    (same.flatten.map (fun r => (!(trim 4 r.2).isEmpty).toNat)).sum,
    (same.flatten.map (fun r => (all.flatten.count r))).foldl max 0]

def gradeSummary (all : List Node) : List Nat :=
  let gs := all.map Prod.fst
  [gs.eraseDups.length,gs.count 128,(gs.eraseDups.map gs.count).foldl max 0]

theorem census :
   population.map List.length = [1,2,6,10,24,24,32,44,44,44] ∧
   population.map (fun level => level.eraseDups.length) = [1,2,6,10,18,18,14,10,4,2] ∧
   counts population = [231,85,116,18,28] ∧
   gradeSummary population.flatten = [10,59,59] ∧
   gradeSummary (population.map List.eraseDups).flatten = [10,15,15] := by
  decide +kernel
end Transfer
#print axioms Transfer.census
