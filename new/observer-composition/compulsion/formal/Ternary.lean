import Std
set_option autoImplicit false
namespace Ternary50
inductive Trit where
  | pos | neg | empty
  deriving DecidableEq, Repr
open Trit

-- Grade a, b, a+b for a hitting pair. Symmetric on unequal inputs only.
def offer : Trit → Trit → Trit
  | pos, neg | neg, pos => empty
  | pos, empty | empty, pos => neg
  | neg, empty | empty, neg => pos
  | _, y => y
def flip : Trit → Trit
  | pos => neg
  | neg => pos
  | empty => empty

def exchange (x y : Trit) : Trit × Trit :=
  let a := offer x y
  let b := offer a x
  (b, offer b a)

def pulse (x y : Trit) (left : Bool) : Trit × Trit :=
  let (a,b) := exchange x y
  if left then (offer empty a,b) else (a,offer empty b)

theorem inverse (x y : Trit) : offer x (offer x y) = y := by
  cases x <;> cases y <;> rfl
theorem three (x y : Trit) : exchange x y = (y,x) := by
  cases x <;> cases y <;> rfl
theorem four (x y : Trit) (left : Bool) :
    pulse x y left = if left then (flip y,x) else (y,flip x) := by
  cases x <;> cases y <;> cases left <;> rfl
theorem twice (x y : Trit) (left : Bool) :
    let z := pulse x y left
    pulse z.1 z.2 left = (flip x,flip y) := by
  cases x <;> cases y <;> cases left <;> rfl

#print axioms inverse
#print axioms three
#print axioms four
#print axioms twice
end Ternary50
