import Std
namespace Panel
abbrev Charge := Bool × Bool
def cmp (a b : Charge) := (a.1 && b.2) ^^ (a.2 && b.1)
def turn (a b : Charge) : Charge :=
  (b.1 ^^ (cmp a b && a.1), b.2 ^^ (cmp a b && a.2))

theorem read (x t y : Bool) :
    turn (x,false) (t,y) = (t ^^ (x && y), y) := by
  cases x <;> cases t <;> cases y <;> rfl

theorem undo (x t y : Bool) :
    turn (x,false) (turn (x,false) (t,y)) = (t,y) := by
  cases x <;> cases t <;> cases y <;> rfl

theorem select (x t u : Bool) :
    cmp (false,true) (turn (x,false) (t,t ^^ u)) =
    (if x then u else t) := by
  cases x <;> cases t <;> cases u <;> rfl

theorem reciprocal (x y z : Bool) :
    ((x ^^ (y ^^ z)) ^^ (y ^^ z)) = x := by
  cases x <;> cases y <;> cases z <;> rfl
end Panel
#print axioms Panel.read
#print axioms Panel.undo
#print axioms Panel.select
#print axioms Panel.reciprocal
