
/-! ## 60. The price column against the in-place principle. A word is free when it can overwrite one input without
    erasing; `turn` and `braid` can, as their price 0 says. `produce` cannot, and it is not affine even with one input
    fixed, so its price 0 (DICTIONARY.md row 14) does not fit the rule that a nonaffine step pays a `change`. -/
namespace PriceCheck
open Comparison
variable {V : Type} (C : Comparison V)
/-- `turn` in place: (a, x) ↦ (a, T_a x) erases nothing. -/
theorem turn_in_place (a x a' x' : V) (h : (a, C.T a x) = (a', C.T a' x')) : a = a' ∧ x = x' := by
  simp only [Prod.mk.injEq] at h
  obtain ⟨rfl, e⟩ := h
  exact ⟨rfl, by have := congrArg (C.T a) e; rwa [C.T_invol, C.T_invol] at this⟩
/-- `braid`: (a, x) ↦ (T_a x, a) erases nothing. -/
theorem braid_in_place (a x a' x' : V) (h : (C.T a x, a) = (C.T a' x', a')) : a = a' ∧ x = x' := by
  simp only [Prod.mk.injEq] at h
  obtain ⟨e, rfl⟩ := h
  exact ⟨rfl, by have := congrArg (C.T a) e; rwa [C.T_invol, C.T_invol] at this⟩
end PriceCheck
namespace PriceCheck2
/-- The two-port space of the record's example: compare = [[0, 1], [1, 0]]. -/
def B2 (x y : Bool × Bool) : Bool := xor (x.1 && y.2) (x.2 && y.1)
def prod2 (x y : Bool × Bool) : Bool × Bool := if B2 x y then (xor x.1 y.1, xor x.2 y.2) else (false, false)
/-- `produce` cannot overwrite its second input: with x fixed, two different y give the same value. -/
theorem produce_not_in_place : ∃ x y y', prod2 x y = prod2 x y' ∧ y ≠ y' :=
  ⟨(true, false), (false, false), (true, false), by decide, by decide⟩
/-- And with x = (1, 0) fixed it is not affine in y: no 2 × 2 matrix and constant give it. -/
theorem produce_not_affine : ¬ ∃ m11 m12 m21 m22 c1 c2 : Bool, ∀ y1 y2 : Bool,
    prod2 (true, false) (y1, y2) = (xor (xor (m11 && y1) (m12 && y2)) c1, xor (xor (m21 && y1) (m22 && y2)) c2) := by
  decide
end PriceCheck2
