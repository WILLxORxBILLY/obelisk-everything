import Axiom

/-! Finite expressions in the exchange only. Constants are prepared labels.
X indexes the free variables. Repeating an index is allowed. -/
namespace Obelisk.Execution
open Obelisk.One

inductive Term (P X : Type) where
  | var (x : X)
  | fixed (p : P)
  | op (a b c : Term P X)

variable {P X Y : Type}

noncomputable def eval (H : Op P) : Term P X → (X → P) → P
  | .var x, v => v x
  | .fixed p, _ => p
  | .op a b c, v => s H (eval H a v) (eval H b v) (eval H c v)

def subst (g : X → Term P Y) : Term P X → Term P Y
  | .var x => g x
  | .fixed p => .fixed p
  | .op a b c => .op (subst g a) (subst g b) (subst g c)

theorem eval_subst (H : Op P) (g : X → Term P Y) (t : Term P X) (v : Y → P) :
    eval H (subst g t) v = eval H t (fun x => eval H (g x) v) := by
  induction t with
  | var => rfl
  | fixed => rfl
  | op _ _ _ a b c => simp only [subst,eval,a,b,c]

/-- An elementary scratch bound, in addition to the output and three
reusable registers. A separate balanced schedule gives a tighter bound. -/
def slots : Term P X → ℕ
  | .var _ | .fixed _ => 0
  | .op a b c => 2 + max (slots a) (max (slots b) (slots c))

end Obelisk.Execution
#print axioms Obelisk.Execution.eval_subst
