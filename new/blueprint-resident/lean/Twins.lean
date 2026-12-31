import Positive
import Reuse

namespace Resident.Twins
set_option autoImplicit false
set_option maxHeartbeats 24000000
set_option maxRecDepth 30000

/-- Ambient bit masks in increasing coordinate order. -/
def mapRows (rows : List Nat) (v : Nat) : Nat :=
  match rows with
  | [] => 0
  | x::xs => (if v.testBit 0 then x else 0) ^^^ mapRows xs (v >>> 1)
def dot (r : List Nat) (v w : Nat) : Bool :=
  match r with
  | [] => false
  | _::xs => ((v.testBit 0) && (w.testBit 0)) ^^ dot xs (v >>> 1) (w >>> 1)
def B (G : List Nat) (v w : Nat) := dot G (mapRows G v) w
def T (G : List Nat) (v w : Nat) := if B G v w then w ^^^ v else w
def applyRows (G : List Nat) (v x y : Nat) := T G v (T G x (T G v y))
def sum (s : List Nat) (f : Nat → Nat) := s.foldr (fun v s => f v ^^^ s) 0
def raw (G F : List Nat) (x y : Nat) := sum F (fun v => applyRows G v x y ^^^ y)
def K (G F : List Nat) (x : Nat) := sum F (fun v => T G v x ^^^ x)
def product (G F : List Nat) (x y : Nat) :=
  sum F (fun v => if B G v x && B G v y then v else 0)
def guards (G D F : List Nat) (p t h : Nat) : Bool :=
  (mapRows D p == h) && B G p h && B G p t &&
  F.all (fun v => B G v t &&
    F.all (fun w => B G (mapRows D v) w == (v == w)))
def contacts (G F : List Nat) :=
  (F.map fun i => (F.filter fun j => B G i j).length).sum / 2
def P2 := [2,1]
def F2 := [1,2]
def E6 := [1,2,4,8,16,32]
def U6 := [14,13,11,7,16,32]
def E8 := [1,2,4,8,16,32,64,128]
def U8 := [14,13,11,7,16,32,64,128]
def G6 := [36,20,11,4,2,1]
def D6 := [32,16,8,52,10,9]
def G8 := [22,41,73,134,97,146,148,104]

theorem graphs :
    contacts G6 E6 = 5 ∧ contacts G6 U6 = 9 ∧
    contacts G8 E8 = 12 ∧ contacts G8 U8 = 20 := by decide +kernel

theorem calibration : guards P2 P2 F2 1 3 2 &&
    guards G6 D6 E6 16 15 10 && guards G6 D6 U6 16 15 10 &&
    guards G8 G8 E8 16 255 97 && guards G8 G8 U8 16 255 97 := by decide +kernel

theorem six :
    raw G6 E6 16 32 = 0 ∧ raw G6 U6 16 32 = 12 ∧
    product G6 E6 16 32 = 0 ∧ product G6 U6 16 32 = 12 ∧
    B G6 1 12 = true := by decide +kernel

theorem eight :
    raw G8 E8 16 32 = 97 ∧ raw G8 U8 16 32 = 109 ∧
    product G8 E8 16 32 = 0 ∧ product G8 U8 16 32 = 12 ∧
    B G8 64 12 = true := by decide +kernel

def check (G D F : List Nat) (x y : Nat) :=
  let val := product G F x y
  product G F x x == K G F x && product G F x (mapRows D val) == val &&
    F.all (fun v => applyRows G v x (applyRows G v x y) == y)

theorem concrete :
    check P2 P2 F2 1 3 &&
    check G6 D6 E6 16 32 && check G6 D6 U6 16 32 &&
    check G8 G8 E8 16 32 && check G8 G8 U8 16 32 := by decide +kernel

#print axioms graphs
#print axioms calibration
#print axioms six
#print axioms eight
#print axioms concrete
end Resident.Twins
