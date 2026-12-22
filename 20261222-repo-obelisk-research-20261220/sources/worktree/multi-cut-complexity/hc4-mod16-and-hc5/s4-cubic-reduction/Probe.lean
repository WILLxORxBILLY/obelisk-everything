import Obelisk
import Mathlib.LinearAlgebra.Basis.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.BigOperators.Finsupp.Basic
open Finset
open scoped BigOperators
#print axioms Obelisk.recovery_iff_constant_on_fibres

namespace FrameObstruction
variable {ι V : Type*} [Fintype ι] [DecidableEq ι]
  [AddCommGroup V] [Module (ZMod 2) V]

omit [DecidableEq ι] in
/-- Omitting even one vector from the sum of a basis changes the sum. -/
theorem basis_sum_ne (b : Module.Basis ι (ZMod 2) V) (S : Finset ι)
    (j : ι) (hj : j ∉ S) :
    (∑ i ∈ S, b i) ≠ ∑ i, b i := by
  intro h
  have h' := congrArg (fun v => b.repr v j) h
  simp only [map_sum, Module.Basis.repr_self] at h'
  simp only [Finset.sum_apply'] at h'
  have hr : (∑ c, (Finsupp.single c (1 : ZMod 2)) j) = 1 := by
    simp
  rw [hr] at h'
  have hz : (∑ c ∈ S, (Finsupp.single c (1 : ZMod 2)) j) = 0 := by
    apply Finset.sum_eq_zero
    intro i hi
    have hij : i ≠ j := fun e => hj (e ▸ hi)
    simp [hij]
  rw [hz] at h'
  exact zero_ne_one h'

#print axioms basis_sum_ne
end FrameObstruction

namespace CubicIdentity
/-- The cubic tensor of the three nonzero points of a binary two-plane. -/
theorem six_mixed (a b c d e f : Bool) :
    ((a && b && c) ^^ (d && e && f) ^^
      ((a ^^ d) && (b ^^ e) && (c ^^ f))) =
    ((a && b && f) ^^ (a && e && c) ^^ (d && b && c) ^^
      (a && e && f) ^^ (d && b && f) ^^ (d && e && c)) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide +kernel

#print axioms six_mixed
end CubicIdentity
