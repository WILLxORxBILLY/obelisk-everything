import Imprint
namespace Record
open Imprint
set_option autoImplicit false
set_option maxRecDepth 6000
set_option maxHeartbeats 4000000

-- No permission function. All present directed edges.
def pairs := slots.flatMap fun i => slots.map fun j => (i,j)
abbrev Pair := Nat × Nat
def live (g : Nat) (p : Pair) := bit (row g p.1) p.2
def act (g : Nat) (p : Pair) := turn g p.1 p.2
def uniform (g : Nat) := slots.all fun i => deg (row g i) == deg (row g 0)
def inverseList (g : Nat) := pairs.filter fun p => live g p && uniform (act g p)
def outlier (g i : Nat) := let d := deg (row g i); d < 6 || d > 8
def test (p : Pair) : Bool :=
  let g := act seed p
  !live seed p || (!uniform g && (slots.filter (outlier g) == [p.2]) &&
    inverseList g == [p] && act g p == seed)
def line (a : Nat) := slots.all fun b => test (a,b)
theorem c0 : line 0 = true := by decide +kernel
theorem c1 : line 1 = true := by decide +kernel
theorem c2 : line 2 = true := by decide +kernel
theorem c3 : line 3 = true := by decide +kernel
theorem c4 : line 4 = true := by decide +kernel
theorem c5 : line 5 = true := by decide +kernel
theorem c6 : line 6 = true := by decide +kernel
theorem c7 : line 7 = true := by decide +kernel
theorem c8 : line 8 = true := by decide +kernel
theorem c9 : line 9 = true := by decide +kernel
theorem c10 : line 10 = true := by decide +kernel
theorem c11 : line 11 = true := by decide +kernel
theorem cert : slots.all line = true := by
  change [0,1,2,3,4,5,6,7,8,9,10,11].all line = true
  simp [c0,c1,c2,c3,c4,c5,c6,c7,c8,c9,c10,c11]
-- A concrete ordered pair of moves. Only one step towards regularity
-- in two moves, without labeling any starting table in the decoder.
def first : Pair := (0,1)
def nextMove : Pair := (1,4)
def middle := act seed first
def far := act middle nextMove
def immediate (g : Nat) (p : Pair) := live g p && !(inverseList (act g p)).isEmpty
def downhill (a : Nat) := ((slots.map fun j => (a,j)).filter (immediate far))
theorem b0 : downhill 0 = [] := by decide +kernel
theorem b1 : downhill 1 = [nextMove] := by decide +kernel
theorem b2 : downhill 2 = [] := by decide +kernel
theorem b3 : downhill 3 = [] := by decide +kernel
theorem b4 : downhill 4 = [] := by decide +kernel
theorem b5 : downhill 5 = [] := by decide +kernel
theorem b6 : downhill 6 = [] := by decide +kernel
theorem b7 : downhill 7 = [] := by decide +kernel
theorem b8 : downhill 8 = [] := by decide +kernel
theorem b9 : downhill 9 = [] := by decide +kernel
theorem b10 : downhill 10 = [] := by decide +kernel
theorem b11 : downhill 11 = [] := by decide +kernel
theorem path : slots.flatMap downhill = [nextMove] := by
  change [0,1,2,3,4,5,6,7,8,9,10,11].flatMap downhill = [nextMove]
  simp [b0,b1,b2,b3,b4,b5,b6,b7,b8,b9,b10,b11]
theorem bridge : live seed first = true ∧ live seed nextMove = false ∧
    live middle nextMove = true ∧ uniform far = false ∧ inverseList far = [] ∧
    act far nextMove = middle ∧
    inverseList middle = [first] ∧ act middle first = seed := by decide +kernel
end Record
