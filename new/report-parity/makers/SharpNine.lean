import Triad

/-! Three meanings with three states each. Unequal inputs have meaning
    equal to the remaining meaning. Each right turn is involutive, but
    each left turn is not. The two orders give distinct outputs.
    Arguments and subscripts below are in ordinary left-to-right order. -/
namespace SharpNine
open Triad.M
set_option autoImplicit false
set_option maxRecDepth 100000
set_option maxHeartbeats 4000000

abbrev V := Fin 3 × Triad.M
abbrev Active (x y : V) := x.2 ≠ y.2
local instance forallProd {α β : Type} {p : α × β → Prop}
    [Decidable (∀ a b, p (a,b))] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ a b, p (a,b)) ⟨fun h ⟨a,b⟩ => h a b, fun h a b => h (a,b)⟩

-- The forward triples (Xᵢ,Yⱼ,Zₖ) have i+j-k = 0, 1, 2 respectively.
-- Each next line solves for the original left input at fixed right input.
def mul : V → V → V
  | (i,X),(j,Y) => (i+j,Z)
  | (k,Z),(j,Y) => (k-j,X)
  | (j,Y),(k,Z) => (k-j+1,X)
  | (i,X),(k,Z) => (k-i+1,Y)
  | (k,Z),(i,X) => (k-i+2,Y)
  | (j,Y),(i,X) => (i+j-2,Z)
  | x,_ => x

def R (c x : V) := mul x c
def L (c x : V) := if Active c x then mul c x else x

-- Inverse of the left turn, with the left actor fixed.
def undoL : V → V → V
  | (i,X),(k,Z) => (k-i,Y)
  | (i,X),(j,Y) => (j+i-1,Z)
  | (j,Y),(i,X) => (i+j-1,Z)
  | (j,Y),(k,Z) => (k-j+2,X)
  | (k,Z),(j,Y) => (k-j+2,X)
  | (k,Z),(i,X) => (k-i,Y)
  | _,w => w

theorem silent : ∀ x y, ¬ Active x y → (R y x = x ∧ L y x = x) := by decide +kernel

theorem target_and_order : ∀ x y, Active x y →
    (mul x y).2 = Triad.third x.2 y.2 ∧ Active x (mul x y) ∧
    Active y (mul x y) ∧ mul x y ≠ mul y x := by decide +kernel

theorem right_exact : ∀ c x, R c (R c x) = x ∧ (R c x ≠ x ↔ Active x c) := by
  decide +kernel

theorem recover : ∀ x y, Active x y →
    R y (mul x y) = x ∧ undoL x (mul x y) = y := by decide +kernel

theorem left_inverse : ∀ c x, undoL c (L c x) = x ∧ L c (undoL c x) = x := by
  decide +kernel

theorem left_not_involutive : ∀ c x, Active c x → L c (L c x) ≠ x := by decide +kernel

theorem no_cyclic_return : ∀ x y, Active x y → mul y (mul x y) ≠ x := by decide +kernel

/-- An arbitrary partial multiplication on active pairs. We need only that
    its output is active with each input. With z=xy, the two involutions
    successively force xz=y, yz=x, yx=z. No group or cardinality assumptions. -/
theorem both_involutions.{u} {S : Type u} (active : S → S → Prop) (op : S → S → S)
    (target : ∀ x y, active x y → active x (op x y) ∧ active y (op x y))
    (left : ∀ x y, active x y → op x (op x y) = y)
    (right : ∀ x y, active x y → op (op x y) y = x)
    (x y : S) (h : active x y) : op y x = op x y := by
  obtain ⟨hxz,hyz⟩ := target x y h
  have yz := right x (op x y) hxz
  rw [left x y h] at yz
  have yx := left y (op x y) hyz
  rwa [yz] at yx

#print axioms silent
#print axioms target_and_order
#print axioms right_exact
#print axioms recover
#print axioms left_inverse
#print axioms left_not_involutive
#print axioms no_cyclic_return
#print axioms both_involutions
end SharpNine
