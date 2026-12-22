import Std
import Obelisk.Recovery
namespace Strict
inductive Term (I : Type) where
  | input : I → Term I
  | other : Term I → Term I → Term I
  | change : Term I → Term I → Term I
variable {I X Z : Type}
def eval (p : I → X → Bool) (x : X) : Term I → Bool
  | .input i => p i x
  | .other a b => xor (eval p x a) (eval p x b)
  | .change a b => eval p x a && eval p x b
theorem zero (p : I → X → Bool) (x : X) (h : ∀ i, p i x = false) (t : Term I) :
    eval p x t = false := by
  induction t <;> simp_all [eval]
theorem compose (p : I → X → Bool) (R : X → Z)
    (h : ∀ x y, R x = R y → ∀ i, p i x = p i y) (t : Term I) :
    ∃ d : {z // ∃ x, R x = z} → Bool, ∀ x, d ⟨R x,x,rfl⟩ = eval p x t := by
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro x y e
  induction t <;> simp_all [eval, h x y e]
#print axioms zero
#print axioms compose
end Strict
