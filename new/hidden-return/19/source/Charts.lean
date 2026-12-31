import Turns
import Std.Tactic.BVDecide

namespace Blueprint19
set_option autoImplicit false
set_option maxHeartbeats 8000000

def mul4 (x : W 4) : W 4 :=
  (if x.getLsbD 0 then 2 else 0) ^^^
  (if x.getLsbD 1 then 1 else 0) ^^^
  (if x.getLsbD 2 then 8 else 0) ^^^
  (if x.getLsbD 3 then 4 else 0)

def dot4 (x y : W 4) : Bool :=
  (x.getLsbD 0 && y.getLsbD 0) ^^
  (x.getLsbD 1 && y.getLsbD 1) ^^
  (x.getLsbD 2 && y.getLsbD 2) ^^
  (x.getLsbD 3 && y.getLsbD 3)

def B4 (x y : W 4) : Bool := dot4 (mul4 x) y

def mul6 (x : W 6) : W 6 :=
  (if x.getLsbD 0 then 36 else 0) ^^^
  (if x.getLsbD 1 then 20 else 0) ^^^
  (if x.getLsbD 2 then 11 else 0) ^^^
  (if x.getLsbD 3 then 4 else 0) ^^^
  (if x.getLsbD 4 then 2 else 0) ^^^
  (if x.getLsbD 5 then 1 else 0)

def dot6 (x y : W 6) : Bool :=
  (x.getLsbD 0 && y.getLsbD 0) ^^
  (x.getLsbD 1 && y.getLsbD 1) ^^
  (x.getLsbD 2 && y.getLsbD 2) ^^
  (x.getLsbD 3 && y.getLsbD 3) ^^
  (x.getLsbD 4 && y.getLsbD 4) ^^
  (x.getLsbD 5 && y.getLsbD 5)

def B6 (x y : W 6) : Bool := dot6 (mul6 x) y

def mul8 (x : W 8) : W 8 :=
  (if x.getLsbD 0 then 22 else 0) ^^^
  (if x.getLsbD 1 then 41 else 0) ^^^
  (if x.getLsbD 2 then 73 else 0) ^^^
  (if x.getLsbD 3 then 134 else 0) ^^^
  (if x.getLsbD 4 then 97 else 0) ^^^
  (if x.getLsbD 5 then 146 else 0) ^^^
  (if x.getLsbD 6 then 148 else 0) ^^^
  (if x.getLsbD 7 then 104 else 0)

def dot8 (x y : W 8) : Bool :=
  (x.getLsbD 0 && y.getLsbD 0) ^^
  (x.getLsbD 1 && y.getLsbD 1) ^^
  (x.getLsbD 2 && y.getLsbD 2) ^^
  (x.getLsbD 3 && y.getLsbD 3) ^^
  (x.getLsbD 4 && y.getLsbD 4) ^^
  (x.getLsbD 5 && y.getLsbD 5) ^^
  (x.getLsbD 6 && y.getLsbD 6) ^^
  (x.getLsbD 7 && y.getLsbD 7)

def B8 (x y : W 8) : Bool := dot8 (mul8 x) y

def D6 (x : W 6) : W 6 :=
  (if x.getLsbD 0 then 32 else 0) ^^^
  (if x.getLsbD 1 then 16 else 0) ^^^
  (if x.getLsbD 2 then 8 else 0) ^^^
  (if x.getLsbD 3 then 52 else 0) ^^^
  (if x.getLsbD 4 then 10 else 0) ^^^
  (if x.getLsbD 5 then 9 else 0)

def F6 (x : W 6) : W 4 :=
  (if x.getLsbD 0 then 1 else 0) ^^^
  (if x.getLsbD 1 then 1 else 0) ^^^
  (if x.getLsbD 2 then 2 else 0) ^^^
  (if x.getLsbD 3 then 4 else 0) ^^^
  (if x.getLsbD 4 then 8 else 0) ^^^
  (if x.getLsbD 5 then 8 else 0)

def Delta6 (x : W 6) : W 6 :=
  (if x.getLsbD 0 then 4 else 0) ^^^
  (if x.getLsbD 1 then 4 else 0) ^^^
  (if x.getLsbD 2 then 3 else 0) ^^^
  (if x.getLsbD 3 then 48 else 0) ^^^
  (if x.getLsbD 4 then 8 else 0) ^^^
  (if x.getLsbD 5 then 8 else 0)

def full (x : W 10) : W 10 :=
  (if x.getLsbD 0 then 96 else 0) ^^^
  (if x.getLsbD 1 then 80 else 0) ^^^
  (if x.getLsbD 2 then 136 else 0) ^^^
  (if x.getLsbD 3 then 308 else 0) ^^^
  (if x.getLsbD 4 then 522 else 0) ^^^
  (if x.getLsbD 5 then 521 else 0) ^^^
  (if x.getLsbD 6 then 68 else 0) ^^^
  (if x.getLsbD 7 then 131 else 0) ^^^
  (if x.getLsbD 8 then 304 else 0) ^^^
  (if x.getLsbD 9 then 651 else 0)

def graph (x : W 6) : W 10 :=
  (if x.getLsbD 0 then 96 else 0) ^^^
  (if x.getLsbD 1 then 80 else 0) ^^^
  (if x.getLsbD 2 then 136 else 0) ^^^
  (if x.getLsbD 3 then 308 else 0) ^^^
  (if x.getLsbD 4 then 522 else 0) ^^^
  (if x.getLsbD 5 then 521 else 0)

def D8 := mul8
def low (x : W 10) : W 6 := x.setWidth 6
def high (x : W 10) : W 4 := (x >>> 6).setWidth 4
def embed (x : W 6) : W 10 := x.setWidth 10
def B10 (x y : W 10) : Bool := B6 (low x) (low y) ^^ B4 (high x) (high y)

theorem form6 : Form B6 := by
  constructor <;> intros <;> unfold B6 dot6 mul6 <;> bv_decide
theorem form8 : Form B8 := by
  constructor <;> intros <;> unfold B8 dot8 mul8 <;> bv_decide
theorem form10 : Form B10 := by
  constructor <;> intros <;> unfold B10 B4 B6 dot6 dot4 mul6 mul4 high low <;> bv_decide
theorem inverse6 (x : W 6) : mul6 (D6 x) = x ∧ D6 (mul6 x) = x := by
  unfold D6 mul6
  bv_decide
theorem inverse8 (x : W 8) : mul8 (D8 x) = x ∧ D8 (mul8 x) = x := by
  unfold D8 mul8
  bv_decide
theorem graphParts (x : W 6) :
    full (embed x) = graph x ∧ low (graph x) = D6 x ∧ high (graph x) = F6 x := by
  unfold full embed graph D6 F6 low high
  bv_decide
theorem defect (x y : W 6) :
    (B6 x y ^^ B6 (D6 x) (D6 y)) = dot6 (Delta6 x) y ∧
    dot6 (Delta6 x) y = B4 (F6 x) (F6 y) := by
  unfold B6 B4 dot6 dot4 mul6 mul4 Delta6 D6 F6
  bv_decide
#print axioms form6
#print axioms form8
#print axioms form10
#print axioms inverse6
#print axioms inverse8
#print axioms graphParts
#print axioms defect
end Blueprint19
