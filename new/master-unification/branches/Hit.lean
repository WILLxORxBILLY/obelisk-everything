import Std
set_option autoImplicit false

/- The five-tooth placement. Leaves 0–4, then spines 0–4.
   Boolean coordinates use little-endian masks. -/
namespace Hit

def bit (x i : Nat) : Bool := x.testBit i
def fixedTurn (i y : Nat) : Bool × Nat :=
  let h := if i < 5 then bit y (5+i)
           else bit y (i-5) ^^ (if i > 5 then bit y (i-1) else false) ^^ bit y (i+1)
  (h, if h then y ^^^ (1 <<< i) else y)

def localWord : List Nat := [7,9,4,8,3,7,8,9,4,8,3,7,8,9]
def walk (w : List Nat) (y : Nat) : List Bool × Nat :=
  match w with
  | [] => ([], y)
  | i :: is =>
    let (h,z) := fixedTurn i y
    let r := walk is z
    (h :: r.1, r.2)

def effect (x : Nat) : Nat := if bit x 0 && bit x 2 then x ^^^ 24 else x
def start (x : Nat) : Nat := if bit x 0 then 32 ^^^ x else 32
def panel (x : Nat) : List Bool :=
  let u := bit x 0
  [u, u && bit x 2, u && bit x 4, u && bit x 3]

-- Independent control on the forward fourteen fixed calls inside U.
def pass (x : Nat) := walk localWord (start x)
def check (x : Nat) : Bool :=
  let (h,z) := pass x
  let w := bit x 0 :: h
  z == start (effect x) &&
    [w[0]!,w[1]!,w[2]!,w[4]! ^^ w[1]! ^^ w[2]!] == panel x &&
    walk localWord.reverse z == (h.reverse, start x)

set_option maxRecDepth 8000 in
set_option maxHeartbeats 1000000 in
theorem checked : (List.range 32).all check = true := by decide

theorem sizes : ((List.range 32).map panel).eraseDups.length = 9 := by decide
theorem emptyCount : ((List.range 32).filter (fun x => panel x == panel 0)).length = 16 := by decide

#print axioms checked
#print axioms sizes
#print axioms emptyCount
end Hit
