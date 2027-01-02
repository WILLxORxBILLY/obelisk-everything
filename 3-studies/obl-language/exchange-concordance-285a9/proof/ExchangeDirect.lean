import Std
namespace Direct
inductive Hue where | a | b | c deriving DecidableEq, Repr
open Hue
def predH : Hue → Hue | a => c | b => a | c => b
def step (x y : Hue) : Hue := if x = y then x else predH y
def next (p : Hue × Hue) := (step p.1 p.2, step p.2 p.1)
def left (p : Hue × Hue) := (step p.1 p.2,p.2)
def right (p : Hue × Hue) := (p.1,step p.2 p.1)
def bits : Hue → Bool × Bool | a => (false,false) | b => (true,false) | c => (false,true)
def move (x y : Hue) : Bool :=
 Bool.xor (Bool.xor (bits x).1 (bits y).2) ((bits x).2 && (bits y).1)
def out (y : Hue) := ((bits y).2, !(Bool.xor (bits y).1 (bits y).2))
def flip : Hue → Hue | a => b | b => a | c => c
def tick : Nat → Hue × Hue → Hue × Hue | 0,p => p | n+1,p => next (tick n p)
theorem affine (x y : Hue) (h : x ≠ y) :
 bits (step x y) = out y ∧ (move x y = true ↔ step x y ≠ x) := by
 cases x <;> cases y <;> first | exact (h rfl).elim | decide
theorem enabled (x y : Hue) (h : x ≠ y) :
 let p := (x,y)
 (next p).1 ≠ (next p).2 ∧
 ((left p = p ∧ right p = next p) ∨ (right p = p ∧ left p = next p)) ∧ next p ≠ p := by
 cases x <;> cases y <;> first | exact (h rfl).elim | decide
theorem primitive (x y : Hue) (h : x ≠ y) :
 let p := (x,y)
 tick 6 p = p ∧ tick 3 p = (y,x) ∧ tick 1 p ≠ p ∧ tick 2 p ≠ p ∧
 tick 3 p ≠ p ∧ tick 4 p ≠ p ∧ tick 5 p ≠ p := by
 cases x <;> cases y <;> first | exact (h rfl).elim | decide
theorem handed (x y : Hue) (h : x ≠ y) : move (flip x) (flip y) = !(move x y) := by
 cases x <;> cases y <;> first | exact (h rfl).elim | decide
theorem must_distinguish {M : Type} (enc : Hue → M) (dec : Hue → M → Hue)
 (good : ∀ x y, x ≠ y → dec x (enc y) = step x y) : ∀ u v, enc u = enc v → u = v := by
 have separate : ∀ x u v, x ≠ u → x ≠ v → enc u = enc v → step x u = step x v := by
  intro x u v hu hv e
  rw [← good x u hu, ← good x v hv, e]
 intro u v e
 cases u <;> cases v <;> first
 | rfl
 | exact absurd (separate a _ _ (by decide) (by decide) e) (by decide)
 | exact absurd (separate b _ _ (by decide) (by decide) e) (by decide)
 | exact absurd (separate c _ _ (by decide) (by decide) e) (by decide)
#print axioms affine
#print axioms enabled
#print axioms primitive
#print axioms handed
#print axioms must_distinguish
end Direct
