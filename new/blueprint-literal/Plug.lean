import Init

namespace Plug
set_option maxRecDepth 6000
set_option maxHeartbeats 6000000

def swap (x : Nat) := ((x &&& 85) <<< 1) ||| ((x &&& 170) >>> 1)
def hit (x y : Nat) :=
  let z := swap x &&& y
  z.testBit 0 ^^ z.testBit 1 ^^ z.testBit 2 ^^ z.testBit 3 ^^ z.testBit 4 ^^ z.testBit 5 ^^ z.testBit 6 ^^ z.testBit 7
def tr (y x : Nat) := if hit x y then y ^^^ x else y
def name (x : Nat) := 4*x+2
def letters (x i : Nat) :=
  let u := 4 * (1 <<< (i ^^^ 1))
  [u+1,name x,u+1,name x,u+2]
def test (x i : Nat) :=
  let w := letters x i
  let y := w.foldl tr 2
  y == (if x.testBit i then 2 else 1) && w.reverse.foldl tr y == 2
theorem allPins :
    ((List.range 63).all fun j => (List.range 6).all fun i => test (j+1) i) = true := by decide
theorem mixed :
    name 3 ^^^ (name 1 ^^^ name 2) = 2 ∧ 3 ^^^ name 1 = 5 ∧
    2 ^^^ name 2 = 8 ∧ hit (name 10) (name 11) ∧ hit (name 10) (name 1) := by decide
theorem peak :
    ((List.range 6).map fun i =>
      ((List.range 63).map fun j => ((letters (j+1) i).take 2).foldl tr 2).eraseDups.length)
      = [32,32,32,32,32,32] := by decide
#print axioms allPins
#print axioms mixed
#print axioms peak
end Plug
