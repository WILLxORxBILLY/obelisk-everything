import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Piecewise
import Mathlib.Data.Fintype.Basic
open Finset
namespace Parity
variable {X G : Type} [Fintype X] [AddCommGroup G]
-- Arbitrary relabeling. A single changed value of a permutation.
theorem oneDefect (perm : X ≃ X) (f : X → X) (z : X)
    (agree : ∀ x, x ≠ z → f x = perm x)
    (label : X → G) :
    (∑ x, label (f x)) + label (perm z) = (∑ x, label x) + label (f z) := by
  classical
  have p : (∑ x, label (perm x)) = ∑ x, label x := by
    apply sum_bij (fun i _ => perm i)
    · simp
    · exact fun _ _ _ _ h => perm.injective h
    · exact fun b _ => ⟨perm.symm b,mem_univ _,perm.apply_symm_apply b⟩
    · intros; rfl
  have e : (∑ x ∈ univ.erase z, label (f x)) =
      ∑ x ∈ univ.erase z, label (perm x) := by
    exact sum_congr rfl (fun x hx => congrArg label (agree x (mem_erase.mp hx).1))
  rw [← p,← sum_erase_add _ _ (mem_univ z),← sum_erase_add univ (fun x => label (perm x)) (mem_univ z),e,add_right_comm]
theorem asymmetric (perm : X ≃ X) (f : X → X) (z : X)
    (agree : ∀ x, x ≠ z → f x = perm x) (diff : f z ≠ perm z)
    (label : X → G) (inj : Function.Injective label) :
    (∑ x, label (f x)) ≠ ∑ x, label x := by
  intro e
  have h := oneDefect perm f z agree label
  rw [e] at h
  exact diff (inj (add_left_cancel h).symm)
#print axioms oneDefect
#print axioms asymmetric
end Parity
