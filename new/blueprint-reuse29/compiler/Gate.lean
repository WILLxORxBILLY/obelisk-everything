import Std
namespace Retained

-- Physical ordinal 0,1,2 has threshold bits 00,10,11.
abbrev T := Fin 3
def x (j : T) : Bool := decide (j.val ≥ 1)
def y (j : T) : Bool := decide (j.val ≥ 2)
def diag (b : Bool) : T := if b then 2 else 0
def both (a b : Bool) : T := if b then 2 else if a then 1 else 0
def encode (u v : T) := (xor (x u) (x v)) && (xor (y u) (y v))

theorem order : ∀ j : T, y j = true → x j = true := by decide

theorem image : ∀ a b : Bool, ∀ j : T, (x j = a ∧ y j = b) ↔
  ((b = true → a = true) ∧ j = both a b) := by decide

theorem wire : ∀ u v : T, encode u v = true ↔
  u = diag (x u) ∧ v = diag (!(x u)) := by decide

theorem pair : ∀ b, encode (diag b) (diag (!b)) = true ∧
  x (diag b) = b ∧ y (diag b) = b := by decide

def guard (u v c : Bool) (p q r : T) : Bool :=
  (!(xor (x p) u)) && (!(xor (y p) c)) &&
  (!(xor (x q) v)) && (!(xor (y q) c)) &&
  (xor (x r) (xor u c)) && (!(xor (y r) (xor v c)))

set_option maxRecDepth 8000 in
set_option maxHeartbeats 4000000 in
theorem uniqueExtension : ∀ u v c : Bool, ∀ p q r : T, guard u v c p q r = true ↔
    c = (u && v) ∧ p = both u c ∧ q = both v c ∧
    r = both (!(xor u c)) (xor v c) := by decide

-- Appending the gate to a previously realized history preserves it by projection.
def Extend {H : Type} (old : H → Prop) (u v : H → Bool) (h : H) (c : Bool) (p q r : T) :=
  old h ∧ guard (u h) (v h) c p q r = true

theorem append {H : Type} (old : H → Prop) (u v : H → Bool) (h : H) (c : Bool) (p q r : T) :
    Extend old u v h c p q r ↔
      old h ∧ c = (u h && v h) ∧ p = both (u h) c ∧ q = both (v h) c ∧
      r = both (!(xor (u h) c)) (xor (v h) c) := by
  rw [Extend, uniqueExtension]

#print axioms order
#print axioms image
#print axioms wire
#print axioms pair
#print axioms uniqueExtension
#print axioms append
end Retained
