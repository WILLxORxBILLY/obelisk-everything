import Relay
open Contact
namespace Machine
set_option maxHeartbeats 20000000
set_option maxRecDepth 16384
def rows : List Nat := [979,949,995,947,997,981,419,453,403,451,405,421,899,901,887,499,501,807]
def graph (r : Nat) : G := vertices.map fun (i : V) =>
  if i == 3 then r else if r.testBit i.val == (g0[i.val]!).testBit 3
    then g0[i.val]! else g0[i.val]! ^^^ 8
abbrev State := Option (Bool × Nat)
def code (r : Nat) : State :=
  let j := r.testBit 9
  if r.testBit 7 then some (j, (r.testBit 1).toNat + (r.testBit 5 ^^ !j).toNat)
  else none
-- Outer none is refusal. Inner none is a permitted move to a state with no moves.
def step : State → V → Option State
  | none, _ => none
  | some (true,k), a => if a == 7 then some (some (false,k)) else none
  | some (false,k), a => if a == 8 then some (some (true,2-k))
                         else if a == 5 && k == 0 then some none else none
def test (r : Nat) : Bool :=
  let s := graph r
  vertices.all fun (a : V) =>
    let t := step (code r) a
    (vertices.all fun (b : V) => ready s a b == (b == 3 && t.isSome)) &&
    match t with
    | none => true
    | some c =>
      let y := r ^^^ (s[a.val]! ^^^ 8)
      rows.contains y && (code y == c) && update s (graph y) a
theorem closed : rows.all test = true := by decide +kernel
def admitted : State → List V → Bool
  | _, [] => true
  | x, a::w => match step x a with
    | none => false
    | some y => admitted y w
def questions : List (List V) := [[7],[8],[5],[7,5],[8,7,5],[7,8,7,5]]
def answers (c : State) := questions.map (admitted c)
theorem exact : rows.all (fun x => rows.all fun y =>
    (code x == code y) == (answers (code x) == answers (code y))) = true ∧
    (rows.map code).eraseDups.length = 7 := by decide +kernel
theorem first : (rows.take 6).all (fun r => uniqueMove (graph r) 7) = true ∧
    ((rows.take 6).map code).eraseDups.length = 3 := by decide +kernel
#print axioms closed
#print axioms exact
#print axioms first
end Machine
