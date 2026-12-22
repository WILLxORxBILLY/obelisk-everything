import Activation
set_option autoImplicit false
noncomputable section
namespace OddResponse
open Otherness.Return Privilege Simulation Activation

def obs (f : Code → Bool) (p : Code) : Bool :=
  f p && !(f (advance p true))

theorem allTables (f : Code → Bool) :
    (obs f (0,0) = false) ∧
    ((obs f (0,1) ^^ obs f (1,0) ^^ obs f (1,1)) = true ↔
      ¬ (f (0,1) = f (1,0) ∧ f (1,0) = f (1,1))) := by
  have tri : ∀ i j k : Bool,
      (((i && !j) ^^ (j && !k) ^^ (k && !i)) = true ↔ ¬(i=j ∧ j=k)) := by decide
  have o : advance (0,0) true = (0,0) := by decide
  have a : advance (0,1) true = (1,0) := by decide
  have b : advance (1,0) true = (1,1) := by decide
  have c : advance (1,1) true = (0,1) := by decide
  unfold obs
  rw [o,a,b,c]
  exact ⟨by cases f (0,0) <;> decide,tri _ _ _⟩

variable {V : Type} [AddCommGroup V] [Module F V]
variable {B : LinearMap.BilinForm F V} {x y : V}

def round (B : LinearMap.BilinForm F V) (r : V) (f : Code → Bool) (s : V × V) :=
  act B s (f (readings B r s))

theorem right (a : B.IsAlt) (h : B x y = 1) (c : Bool) :
    (act B (x,y) c).2 = if c then x else y := by
  cases c
  · rfl
  · simp only [act,ite_true,(freshStep a h).1]

theorem actual (a : B.IsAlt) (h : B x y = 1) (r : V) (f : Code → Bool) :
    B x (round B r f (round B r f (x,y))).2 = 0 ↔
    obs f (readings B r (x,y)) = true := by
  unfold round obs
  cases k : f (readings B r (x,y)) with
  | false =>
    have l : act B (x,y) false = (x+y,y) := Prod.ext (hit h) rfl
    have m : B (x+y) y = 1 := by rw [map_add,LinearMap.add_apply,h,a.self_eq_zero,add_zero]
    rw [l,right a m]
    split <;> simp [map_add,h,a.self_eq_zero]
  | true =>
    have e := (bridge a h r true).2
    have l : act B (x,y) true = (x+y,x) := (freshStep a h).1
    rw [e,l,right a (freshStep a h).2]
    cases f (advance (readings B r (x,y)) true) <;> simp [map_add,h,a.self_eq_zero]

#print axioms actual
#print axioms allTables
end OddResponse
