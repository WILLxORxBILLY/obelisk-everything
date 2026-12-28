import Obelisk.DiminishingReturns

/-!
# Finite sandwich for the interior share

For a finite set `S` of expression places, every singleton interior share is bounded above by the
joint share, and the joint share is bounded both by `1` and by the sum of the singleton shares.

`iotaE_finset_sandwich` includes the empty-set convention: its lower clause is vacuous when
`S = ∅`, while its upper clause specializes to `iotaE ∅ ≤ min 1 0` (with `iotaE_empty = 0`).
`iotaE_finset_sandwich_nonempty` states the requested largest-singleton form explicitly when
`S` is nonempty.

No drawing rule, empirical placement, dynamics, joint-angle relation, or formula specialization
is selected here.
-/

namespace Obelisk.Interior

open MeasureTheory Real Obelisk

noncomputable section

/-- The joint interior share of a finite set is at most the sum of its singleton shares. -/
theorem iotaE_finset_le_sum (S : Finset Point) :
    iotaE (↑S : Set Point) ≤ ∑ p ∈ S, iotaE {p} := by
  unfold iotaE
  rw [← Finset.sum_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  unfold irv
  calc
    (volume (cone \ exprInterior (↑S : Set Point))).toReal ≤
        (∑ p ∈ S, volume (cone \ exprInterior {p})).toReal :=
      ENNReal.toReal_mono
        (ENNReal.sum_ne_top.mpr fun p _ => carved_finite {p})
        (irv_le_sum S)
    _ = ∑ p ∈ S, (volume (cone \ exprInterior {p})).toReal :=
      ENNReal.toReal_sum fun p _ => carved_finite {p}

/-- **Finite sandwich, including the empty-set convention.** Every singleton share in `S` is at
most its joint share; that joint share is at most both `1` and the sum of the singleton shares. -/
theorem iotaE_finset_sandwich (S : Finset Point) :
    (∀ p ∈ S, iotaE {p} ≤ iotaE (↑S : Set Point)) ∧
      iotaE (↑S : Set Point) ≤ min 1 (∑ p ∈ S, iotaE {p}) := by
  constructor
  · intro p hp
    exact iotaE_mono (Set.singleton_subset_iff.mpr (by simpa using hp))
  · exact le_min (iotaE_mem _).2 (iotaE_finset_le_sum S)

/-- **Finite sandwich, nonempty largest-singleton form.** -/
theorem iotaE_finset_sandwich_nonempty (S : Finset Point) (hS : S.Nonempty) :
    S.sup' hS (fun p => iotaE {p}) ≤ iotaE (↑S : Set Point) ∧
      iotaE (↑S : Set Point) ≤ min 1 (∑ p ∈ S, iotaE {p}) := by
  constructor
  · exact (Finset.sup'_le_iff hS _).mpr (iotaE_finset_sandwich S).1
  · exact (iotaE_finset_sandwich S).2

end

end Obelisk.Interior
