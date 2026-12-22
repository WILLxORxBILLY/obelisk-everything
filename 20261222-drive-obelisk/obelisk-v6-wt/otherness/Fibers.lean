import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.FieldTheory.Finiteness

/-!
# Counting distinct represented outputs in one fiber

The map d generates labels from assignments and p reads those labels.
A represented output is a label in the range of d. Different assignments
yielding the same label count once. Over a finite field, a nonempty fiber
has cardinality q raised to the difference of the two kernel dimensions.
No graph, probability law or surjectivity assumption is used.
-/

namespace Otherness

open LinearMap Module

variable {K V E Y : Type*} [Field K]
  [AddCommGroup V] [Module K V] [AddCommGroup E] [Module K E]
  [AddCommGroup Y] [Module K Y]
  (d : V →ₗ[K] E) (p : E →ₗ[K] Y)

/-- Translate by the negative of a chosen represented label. The inverse
adds the label back. This is an equivalence of sets, with no dimensions needed. -/
def fiberEquiv (v : V) :
    {x : E // x ∈ range d ∧ p x = p (d v)} ≃ ↥(range d ⊓ ker p) where
  toFun x := ⟨x.val - d v, (range d).sub_mem x.property.1 (mem_range_self d v),
    mem_ker.mpr (by rw [map_sub, x.property.2, sub_self])⟩
  invFun z := ⟨z.val + d v, (range d).add_mem z.property.1 (mem_range_self d v),
    by rw [map_add, mem_ker.mp z.property.2, zero_add]⟩
  left_inv x := Subtype.ext (sub_add_cancel x.val (d v))
  right_inv z := Subtype.ext (add_sub_cancel_right z.val (d v))

/-- The image of d restricted to assignments with zero reading. -/
theorem restrictedRange :
    range (d.comp (ker (p.comp d)).subtype) = range d ⊓ ker p := by
  rw [range_comp, Submodule.range_subtype, ker_comp, Submodule.map_comap_eq]

/-- Rank-nullity for that restriction. Its kernel accounts for duplicate labels. -/
theorem fiberDimensionAdd [FiniteDimensional K V] :
    finrank K ↥(range d ⊓ ker p) + finrank K (ker d) =
      finrank K (ker (p.comp d)) := by
  let s := ker (p.comp d)
  have rank := (d.comp s.subtype).finrank_range_add_finrank_ker
  have kernel : (ker (d.comp s.subtype)).map s.subtype = ker d := by
    rw [ker_comp, Submodule.map_comap_eq, Submodule.range_subtype,
      inf_eq_right.mpr (ker_le_ker_comp d p)]
  rw [restrictedRange d p, ← Submodule.finrank_map_subtype_eq s, kernel] at rank
  exact rank

theorem fiberDimension [FiniteDimensional K V] :
    finrank K ↥(range d ⊓ ker p) =
      finrank K (ker (p.comp d)) - finrank K (ker d) := by
  rw [← fiberDimensionAdd d p, Nat.add_sub_cancel]

/-- For any attainable reading y. Only the source must be finite-dimensional. -/
theorem fiberCard [FiniteDimensional K V] [Fintype K] {y : Y}
    (hy : y ∈ range (p.comp d)) :
    Nat.card {x : E // x ∈ range d ∧ p x = y} =
      Fintype.card K ^ (finrank K (ker (p.comp d)) - finrank K (ker d)) := by
  obtain ⟨v, rfl⟩ := hy
  have : Module.Finite K ↥(range d ⊓ ker p) := by
    rw [← restrictedRange d p]
    infer_instance
  refine (Nat.card_congr (fiberEquiv d p v)).trans ?_
  rw [Module.natCard_eq_pow_finrank (K := K), Nat.card_eq_fintype_card, fiberDimension]

#print axioms fiberEquiv
#print axioms restrictedRange
#print axioms fiberDimensionAdd
#print axioms fiberDimension
#print axioms fiberCard

end Otherness
