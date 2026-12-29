import Ten

namespace Weights
open FiveSpace
set_option autoImplicit false

-- Every linear functional on five bits, indexed by its basis values.
def dot (c x : Nat) := weight (times (code c) (code x))

def affWeight (c : Nat) (b : Bool) :=
  (Ten.edges.filter fun x => dot c x ^^ b).length

def pairs := Ten.edges.flatMap fun x =>
  (Ten.edges.filter fun y => B (code x) (code y)).map fun y => (x,y)

def touched (c : Nat) :=
  (pairs.filter fun p => dot c p.1 || dot c p.2).length

set_option maxRecDepth 8000
set_option maxHeartbeats 5000000

theorem affine :
    ((List.range 32).all fun c => (c == 0 || decide (5 ≤ affWeight c false)) &&
      decide (5 ≤ affWeight c true)) = true ∧ affWeight 1 false = 5 :=
  by decide +kernel

theorem incidence :
    pairs.length = 120 ∧
    ((List.range 32).all fun c => c == 0 || decide (60 ≤ touched c)) = true ∧
      touched 1 = 60 := by decide +kernel

theorem masks :
    (((List.range 32).flatMap fun a =>
      (List.range 32).map fun b => B (code a) (code b)).filter id).length = 480 :=
  by decide +kernel

def indicator (x : Nat) := x.testBit 0 && !(weight (code (x >>> 1)))

theorem missing :
    (Ten.edges.filter indicator) = [1] ∧
    (Ten.initial.all fun z => !indicator z.1 && !indicator z.2 &&
      !(z.1.testBit 0 && weight (code z.2)) &&
      !(z.2.testBit 0 && weight (code z.1))) = true := by decide +kernel

/-- If the quadratic term in a fibre is present, choosing a polar
pair partitions it into four-point cosets with an odd number of discrepancies. -/
theorem odd {V : Type} [Add V] (q : V → Bool) (p : V → V → Bool)
    (polar : ∀ x y, q (x+y) = (q x ^^ q y ^^ p x y))
    (add : ∀ a b y, p (a+b) y = (p a y ^^ p b y))
    {u v : V} (active : p u v = true) (x : V) :
    (q x ^^ q (x+u) ^^ q (x+v) ^^ q (x+u+v)) = true := by
  rw [polar (x+u) v,add,active,polar x v,polar x u]
  cases q x <;> cases q u <;> cases q v <;> cases p x u <;> cases p x v <;> rfl

#print axioms affine
#print axioms incidence
#print axioms masks
#print axioms missing
#print axioms odd
end Weights
