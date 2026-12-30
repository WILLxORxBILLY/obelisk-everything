import Separator

namespace Passage.Promise.Side
open Wrap Cap Independent Trace
set_option autoImplicit false
variable {X R : Type} {k l : Nat}

/-- X may itself be a subtype of legal instances. -/
theorem legal (Q : Domain k → R) (bound : ¬Big Q (l+2)) (room : l+2 ≤ 2^(k+1))
    (e : X → Domain 0) (f : X → Bool) (hw : ∀ x, Y (e x) 0 = f x) (r : Nat) :
    Good (fun a : T r X => menu (Independent.test l Q)
      (array (Independent.test l Q) (e ∘ a)))
      (fun x => f x = true) (fun x => f x = false) (l+1) := by
  intro a u valid
  have eq : u = f ∘ a := by
    funext i
    have h := valid i
    cases t : u i <;> simp [t] at h <;> exact h.symm
  rw [eq]
  exact Trace.total Q bound room e f hw a

#print axioms legal
end Passage.Promise.Side
