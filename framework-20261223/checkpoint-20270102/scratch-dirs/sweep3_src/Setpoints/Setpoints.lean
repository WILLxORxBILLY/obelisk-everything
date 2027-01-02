import Obelisk.Pairs
import Obelisk.ThreeOrders

/-!
Order and equality only in the rule on setpoint labels.
A candidate presentation of the static predicates, with no physical clock.
The existing ring coordinates enter solely in the translation to Obelisk.
-/
namespace OneLaw.Setpoints
open Classical

/-- Read the second entry first, retaining the lesser of the two. -/
noncomputable def step {S : Type} [LT S] (p : S × S) :=
  (p.2, if p.2 < p.1 then p.2 else p.1)

section OrderOnly
variable {S : Type} [LE S] [LT S] [Std.IsLinearOrder S] [Std.LawfulOrderLT S]

/-- No bound, arithmetic, unit or choice of spacing is needed here. -/
theorem classification (x y : S) :
    (step (x,y) = (x,y) ↔ x = y) ∧
    (step (x,y) ≠ (x,y) ∧ step (step (x,y)) = step (x,y) ↔ y < x) ∧
    (step (step (x,y)) ≠ step (x,y) ↔ x < y) ∧
    step (step (step (x,y))) = step (step (x,y)) := by
  simp only [step, Prod.mk.injEq]
  grind

omit [LE S] [Std.IsLinearOrder S] [Std.LawfulOrderLT S] in
/-- The rule commutes with every strictly order-preserving relabeling. -/
theorem relabel {T : Type} [LT T] (f : S → T)
    (preserve : ∀ x y, f x < f y ↔ x < y) (x y : S) :
    step (f x, f y) = Prod.map f f (step (x,y)) := by
  simp only [step, Prod.map, preserve]
  split <;> rfl

end OrderOnly

open Obelisk Lean.Grind

section Coordinates
variable {α Θ : Type} [CommRing α] [LE α] [LT α]
  [Std.IsLinearOrder α] [Std.LawfulOrderLT α] [OrderedRing α]

def pair (p : Pt α Θ) := (pairX p, pairY p)

omit [LE α] [Std.IsLinearOrder α] [Std.LawfulOrderLT α] [OrderedRing α] in
/-- On a fixed meridian, the step uses the existing swap or a setpoint. -/
theorem in_coordinates (p : Pt α Θ) :
    step (pair p) =
      pair (if p.r < 1 - p.h then verticalSetpoint p else swap p) := by
  simp only [pair, pairX, pairY, step]
  split <;> simp only [verticalSetpoint, swap, Prod.mk.injEq] <;> grind

/-- Below the apex plane, within the stated height and radial ranges.
The two-step test includes strict exterior sites beyond the cell cutoff. -/
theorem predicates (p : Pt α Θ) (low : 0 ≤ p.h) (high : p.h < 1) (nr : 0 ≤ p.r) :
    (OnLateralInterface p ↔ step (pair p) = pair p) ∧
    (InInterior p ↔ step (pair p) ≠ pair p ∧ step (step (pair p)) = step (pair p)) ∧
    (1 - p.h < p.r ↔ step (step (pair p)) ≠ step (pair p)) ∧
    (IsExteriorSite p ↔ step (pair p) = pair p ∨ step (step (pair p)) ≠ step (pair p)) ∧
    (IsCell p ↔ (step (pair p) = pair p ∨ step (step (pair p)) ≠ step (pair p)) ∧ p.r ≤ 1) := by
  have h := classification (pairX p) (pairY p)
  rw [isCell_iff_inCellDomain]
  simp only [pair, pairX, pairY, OnLateralInterface, InInterior, IsExteriorSite, InCellDomain] at *
  grind

/-- A is the distinguished zero pair. It too is fixed. -/
theorem reference (θ : Θ) : pair (apex (α := α) θ) = (0,0) ∧
    step (pair (apex (α := α) θ)) = (0,0) := by
  simp only [pair, pairX, pairY, apex, step, Prod.mk.injEq]
  grind

omit [LE α] [LT α] [Std.IsLinearOrder α] [Std.LawfulOrderLT α] [OrderedRing α] in
/-- The two entries retain the original setpoints, including the one that
the step alone forgets. -/
theorem original_pair (p : Pt α Θ) :
    ofPair (pair p).1 (pair p).2 p.θ = p ∧
    pair (radialSetpoint p) = ((pair p).1,(pair p).1) ∧
    pair (verticalSetpoint p) = ((pair p).2,(pair p).2) := by
  refine ⟨ofPair_pair p, ?_, ?_⟩ <;>
    simp only [pair, pairX, pairY, radialSetpoint, verticalSetpoint, Prod.mk.injEq] <;> grind

theorem off_boundary (p : Pt α Θ) (h : InStrictExterior p) :
    step (pair p) = pair (swap p) ∧ InStrictInterior (swap p) ∧
    step (step (pair p)) = pair (radialSetpoint p) ∧
    OnLateralInterface (radialSetpoint p) := by
  refine ⟨?_, (swap_exchanges_strict_domains p).2.1.mp h, ?_, ?_⟩ <;>
    simp only [pair, pairX, pairY, swap, step, radialSetpoint, Prod.mk.injEq,
      OnLateralInterface, InStrictExterior] at * <;> grind

end Coordinates

/-- The project's fixed rational example supplies a witness of a distinction
visible after one step and absent after two. -/
theorem witness :
    ∃ p q : Rat × Rat, step p ≠ step q ∧ step (step p) = step (step q) := by
  let p := pair sampleCell
  have h := classification p.1 p.2
  have e : p.1 < p.2 := by
    simp only [p, pair, pairX, pairY, sampleCell]
    grind
  exact ⟨p, step p, Ne.symm (h.2.2.1.mpr e), h.2.2.2.symm⟩

#print axioms classification
#print axioms relabel
#print axioms in_coordinates
#print axioms predicates
#print axioms reference
#print axioms original_pair
#print axioms off_boundary
#print axioms witness
end OneLaw.Setpoints
