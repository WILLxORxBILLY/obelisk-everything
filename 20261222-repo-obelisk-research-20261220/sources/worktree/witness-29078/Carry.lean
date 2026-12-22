import Std
namespace Carry
abbrev State (Edge : Type) := Edge → Bool
def applyMask {E : Type} (s u : State E) : State E := fun e => s e ^^ u e
theorem difference {E : Type} (s t u : State E) :
    applyMask (applyMask s u) (applyMask t u) = applyMask s t := by
  funext e
  change ((s e ^^ u e) ^^ (t e ^^ u e)) = (s e ^^ t e)
  cases s e <;> cases t e <;> cases u e <;> decide
theorem twoLaps {E : Type} (s u : State E) :
    applyMask (applyMask s u) u = s := by
  funext e
  change ((s e ^^ u e) ^^ u e) = s e
  cases s e <;> cases u e <;> decide
abbrev Code := Bool × Bool × Bool
def next (c : Code) : Code :=
  let (x,y,z) := c
  let j := x && y
  (x ^^ y ^^ z ^^ j, true ^^ x ^^ z ^^ j, true ^^ y ^^ j)
def G : Code := (true,true,true)
def E : Code := (false,false,true)
def F : Code := (true,false,true)
def H : Code := (false,true,true)
def I : Code := (false,false,false)
theorem succession : next G = E ∧ next E = F ∧ next F = H ∧ next H = I ∧ next I = H := by decide
theorem erased (α : Type) (w : Code → α)
    (inj : ∀ x y, w (next x) = w (next y) → w x = w y) : w F = w I := by
  apply inj
  rfl
#print axioms difference
#print axioms twoLaps
#print axioms succession
#print axioms erased
end Carry
