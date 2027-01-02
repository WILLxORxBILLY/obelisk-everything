import Std
namespace ReturnPath

-- Intersection rank, after accounting for directions paid for before disclosure.
theorem twoBranches (z pre common i j e f t : Nat)
    (growth : t+1 ≤ z+pre) (shared : i+j ≤ z+1+common)
    (left : z ≤ i+e) (right : z ≤ j+f) :
    (t-common+1)/2 ≤ pre+max e f := by omega

theorem quotientCharge (lost surviving pre after : Nat)
    (projection : lost ≤ surviving+pre) (closure : surviving ≤ after) :
    lost ≤ pre+after := by omega

theorem splicePrice (d chosenLeft chosenRight : Nat)
    (a : chosenLeft = (d+1)/2) (b : chosenRight ≤ d-(d+1)/2) :
    max chosenLeft chosenRight ≤ (d+1)/2 := by omega

def missed (sat : Bool) : Nat := if sat then 0 else 1
theorem omission (x y z : Bool) :
    (missed x + missed y + missed z ≤ 2) ↔ (x || y || z) = true := by
  cases x <;> cases y <;> cases z <;> decide

theorem blockCancellation (a b c : Bool) :
    ((a ^^ b) ^^ (b ^^ c)) = (a ^^ c) := by
  cases a <;> cases b <;> cases c <;> decide

#print axioms twoBranches
#print axioms quotientCharge
#print axioms splicePrice
#print axioms omission
#print axioms blockCancellation
end ReturnPath

namespace ReturnPath
-- A pair of cells cannot hold opposing values. Each cell is (false,true).
def compatible (a b : Bool × Bool) : Bool :=
  !((a.1 && b.2) || (a.2 && b.1))

def size (a : Bool × Bool) : Nat := a.1.toNat + a.2.toNat

theorem agreement (i j k l m n : Bool) :
    let a := (i,j)
    let b := (k,l)
    let c := (m,n)
    (compatible a b && compatible b c && compatible a c) = true →
      size a + size b + size c ≤ 3 ∧
      (size a + size b + size c = 3 → a=b ∧ b=c ∧ size a=1) := by
  cases i <;> cases j <;> cases k <;> cases l <;> cases m <;> cases n <;> decide

#print axioms agreement
end ReturnPath
