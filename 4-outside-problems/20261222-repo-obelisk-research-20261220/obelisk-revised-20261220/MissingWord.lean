import Mathlib.Algebra.BigOperators.Group.Finset.Basic
namespace MissingWord
open Finset
variable {V : Type} [DecidableEq V] [AddCommGroup V]
-- L and R are the two sets of output words and U is the complete alphabet.
theorem parity (L R U : Finset V) (p w : V)
    (meet : L ∩ R = {p}) (join : L ∪ R = U.erase w) (hw : w ∈ U)
    (total : ∑ x ∈ U, x = 0) (left : ∑ x ∈ L, x = 0)
    (right : ∑ x ∈ R, x = 0) : False := by
  have eq : (∑ x ∈ L ∪ R, x) + (∑ x ∈ L ∩ R, x) = (∑ x ∈ L, x) + ∑ x ∈ R, x := sum_union_inter
  rw [meet, join, sum_singleton, left, right, add_zero] at eq
  have ew : (∑ x ∈ U.erase w, x) + w = 0 :=
    (sum_erase_add _ (fun x : V => x) hw).trans total
  have same : p = w := add_left_cancel (eq.trans ew.symm)
  have h : p ∈ L ∩ R := by simp [meet]
  have u : p ∈ L ∪ R := mem_union_left _ (mem_inter.mp h).1
  rw [join,same] at u
  exact notMem_erase w U u
#print axioms parity
end MissingWord
