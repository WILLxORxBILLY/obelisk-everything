import Std
namespace Primitive
abbrev Charge := Bool × Bool
def cmp (a b : Charge) := (a.1 && b.2) ^^ (a.2 && b.1)
def turn (a b : Charge) : Charge :=
  (b.1 ^^ (cmp a b && a.1), b.2 ^^ (cmp a b && a.2))
def other (a b : Charge) : Charge := (a.1 ^^ b.1,a.2 ^^ b.2)
def pin (x : Bool) : Charge := (x,false)
def prod (a b : Charge) : Charge :=
  let z := turn (true,false) (turn (false,true) b)
  other (turn a z) z
theorem product (x y : Bool) : prod (pin x) (pin y) = pin (x && y) := by
  cases x <;> cases y <;> rfl

inductive Expr
 | raw (b : Bool)
 | add (a b : Expr)
 | mul (a b : Expr)
def bit : Expr → Bool
 | .raw b => b
 | .add a b => bit a ^^ bit b
 | .mul a b => bit a && bit b
def port : Expr → Charge
 | .raw b => pin b
 | .add a b => other (port a) (port b)
 | .mul a b => prod (port a) (port b)
theorem compiler (e : Expr) : port e = pin (bit e) := by
  induction e with
  | raw b => rfl
  | add a b l r => rw [port,l,r];rfl
  | mul a b l r => rw [port,l,r,product];rfl
theorem borrow (b x t : Bool) :
    (t ^^ ((b ^^ t) && ((!x) ^^ t))) =
      ((b && !x) || (t && !x) || (b && t)) := by
  cases b <;> cases x <;> cases t <;> rfl
end Primitive
#print axioms Primitive.compiler
#print axioms Primitive.borrow
