import Std
namespace Audit
inductive Case where | replay | reverse | shifted
def deficient : Case → Bool
  | .reverse => false
  | _ => true
def excluded : Case → Bool
  | .replay => true
  | _ => false
theorem rankInsufficient : ¬ ∃ f : Bool → Bool, ∀ c, f (deficient c) = excluded c := by
  rintro ⟨f,h⟩
  have h1 : f true = true := h .replay
  have h2 : f true = false := h .shifted
  exact Bool.noConfusion (h1.symm.trans h2)
theorem separated : ∀ c, (deficient c && !(match c with
    | .shifted => true
    | _ => false)) = excluded c := by
  intro c
  cases c <;> rfl
#print axioms rankInsufficient
#print axioms separated
end Audit
