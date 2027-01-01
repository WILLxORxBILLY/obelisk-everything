import Std
namespace Rewire

-- On one mask endpoint, distribute the change of direction across
-- an arbitrary number of other terms whose directions sum to u.
def splice (h f z u rest : Bool) :=
  (h && f && (z ^^ u)) ^^ (rest ^^ (h && f && u))

theorem keep (h f z u rest : Bool) :
    splice h f z u rest = ((h && f && z) ^^ rest) := by
  cases h <;> cases f <;> cases z <;> cases u <;> cases rest <;> decide

-- Pointwise on any two subsets of an incomplete disjoint indicator bank.
-- An unused key contributes false to both subset evaluations.
theorem meet (active a b : Bool) :
    ((active && a) && (active && b)) = (active && (a && b)) := by
  cases active <;> cases a <;> cases b <;> decide

-- One new product buys the direct representation.
theorem spend (a b u v : Bool) :
    (((a ^^ v) && (b ^^ u)) ^^ (a && b) ^^ (u && v)) =
    ((a && u) ^^ (b && v)) := by
  cases a <;> cases b <;> cases u <;> cases v <;> decide

-- A failure of the earlier vocabulary persists in all its subsets.
variable {X : Type} (edge : X → X → X → Prop)
inductive Reach (allow start : X → Prop) : X → Prop
| seed {x} : start x → Reach allow start x
| take {x y z} : edge x y z → allow z → Reach allow start x →
    Reach allow start y → Reach allow start z

theorem sound {A S K : X → Prop}
    (base : ∀ x, S x → K x)
    (step : ∀ x y z, edge x y z → A z → K x → K y → K z)
    {t} (r : Reach edge A S t) : K t := by
  induction r with
  | seed h => exact base _ h
  | take e a _ _ i j => exact step _ _ _ e a i j

theorem obstruction {A B S : X → Prop} (sub : ∀ x, B x → A x)
    {t} (h : ¬Reach edge A S t) : ¬Reach edge B S t := by
  intro small
  apply h
  exact sound edge (fun _ p => .seed p)
    (fun _ _ z e a i j => .take e (sub z a) i j) small
end Rewire
#print axioms Rewire.keep
#print axioms Rewire.meet
#print axioms Rewire.spend
#print axioms Rewire.sound
#print axioms Rewire.obstruction
