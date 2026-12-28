import Triad

/-! The oriented triples satisfy i+j+k = 0 in forward order and 1
    in reverse order, modulo three. Both equations are cyclic. -/
namespace CyclicNine
open Triad.M
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

abbrev V := Fin 3 × Triad.M
abbrev Active (x y : V) := x.2 ≠ y.2
local instance forallProd {α β : Type} {p : α × β → Prop}
    [Decidable (∀ a b, p (a,b))] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ a b, p (a,b)) ⟨fun h ⟨a,b⟩ => h a b, fun h a b => h (a,b)⟩

def offset (i j : Triad.M) : Fin 3 := if Triad.cycle i = j then 0 else 1
def mul (x y : V) : V :=
  if Active x y then (offset x.2 y.2 - x.1 - y.1, Triad.third x.2 y.2) else x

def R (c x : V) := mul x c
def L (c x : V) := if Active c x then mul c x else x
def rot (x : V) : V := (x.1, Triad.cycle x.2)
def go (c x : V) : Nat → V
  | 0 => x
  | n+1 => R c (go c x n)

theorem silent : ∀ x y, ¬ Active x y → (R y x = x ∧ L y x = x) := by decide +kernel

theorem target_and_order : ∀ x y, Active x y →
    (mul x y).2 = Triad.third x.2 y.2 ∧ Active x (mul x y) ∧
    Active y (mul x y) ∧ mul x y ≠ mul y x := by decide +kernel

theorem cyclic_return : ∀ x y, Active x y →
    mul y (mul x y) = x ∧ mul (mul x y) x = y := by decide +kernel

theorem turns_inverse : ∀ c x, R c (L c x) = x ∧ L c (R c x) = x := by decide +kernel

theorem symmetry : ∀ x y, mul (rot x) (rot y) = rot (mul x y) ∧
    rot (rot (rot x)) = x ∧ (rot x).2 ≠ x.2 := by decide +kernel

theorem twice : ∀ c x, Active x c →
    R c (R c x) = ((if Triad.cycle x.2 = c.2 then x.1+1 else x.1-1), x.2) := by
  decide +kernel

theorem order_six : ∀ c x, Active x c →
    go c x 6 = x ∧ go c x 1 ≠ x ∧ go c x 2 ≠ x ∧
    go c x 3 ≠ x ∧ go c x 4 ≠ x ∧ go c x 5 ≠ x := by decide +kernel

-- Each right actor fails transport on a pair with three distinct meanings.
theorem transport_fails : ∀ c : V,
    let x : V := (0, Triad.cycle c.2)
    let y : V := (1-c.1, Triad.cycle (Triad.cycle c.2))
    Active x y ∧ Active c x ∧ Active c y ∧
    R c (mul x y) ≠ mul (R c x) (R c y) := by decide +kernel

theorem sample : R (1,Z) (mul (0,X) (0,Y)) = (0,Z) ∧
    mul (R (1,Z) (0,X)) (R (1,Z) (0,Y)) = (2,Z) := by decide +kernel

#print axioms silent
#print axioms target_and_order
#print axioms cyclic_return
#print axioms turns_inverse
#print axioms symmetry
#print axioms twice
#print axioms order_six
#print axioms transport_fails
#print axioms sample
end CyclicNine
