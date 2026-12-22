import Overlap
import ObeliskV6.Bridges.FormBoundary

/-! Recover the same invariant from the actual remainder form.
No chart orientation is fixed. The given chart only needs to read the point. -/
namespace FormOverlap
open Obelisk Endpoint Overlap ObeliskV6.Bridges.FormBoundary
set_option autoImplicit false
variable {Θ : Type} {a b : Rat}

theorem contribution (θ : Θ) (ha : 0 < a) (hab : a < b) (hb : b ≤ 1)
    {x y : Rat} (hx : x = a ∨ x = b) (hy : y = a ∨ y = b)
    (u v : Rat) (read : Reads (ofPair x y θ) u v) :
    max (4 * (remainderAt (ofPair x y θ) u v).det) 0 =
      if x=b ∧ y=a then b*b - a*a else 0 := by
  rw [det_at _ _ _ read]
  simp only [ofPair]
  have h : a*a < b*b := (lt_iff_sq a b (by grind) (by grind)).mp hab
  have e : a ≠ b := by grind
  rcases hx with rfl|rfl <;> rcases hy with rfl|rfl <;>
    simp [e,Ne.symm e] <;> grind

universe t
variable {X : Type t} {H : X → X → X → Prop}

theorem on_record (θ : Θ) (ha : 0 < a) (hab : a < b) (hb : b ≤ 1)
    (hu : Used H) (f : X → Rat × Rat)
    (h : ∀ i j k, H i j k → record a b (f i) (f j) (f k))
    (i : X) (u v : Rat) (hr : Reads (ofPair (f i).1 (f i).2 θ) u v) :
    let p := ofPair (f i).1 (f i).2 θ
    (0 < (remainderAt p u v).det ↔ InStrictInterior p) ∧
    max (4 * (remainderAt p u v).det) 0 =
      if (f i).1=b ∧ (f i).2=a then b*b - a*a else 0 := by
  have bins : ((f i).1 = a ∨ (f i).1 = b) ∧ ((f i).2 = a ∨ (f i).2 = b) := by
    obtain ⟨j,k,t | t | t⟩ := hu i
    all_goals
      have m := (margins _ _ _ _ _).mp (h _ _ _ t)
      unfold once at m
      grind
  have val := contribution θ ha hab hb bins.1 bins.2 u v hr
  refine ⟨?_,val⟩
  rw [(square θ ha hab hb bins.1 bins.2).1]
  have pos : a*a < b*b := (lt_iff_sq a b (by grind) (by grind)).mp hab
  split at val <;> grind

theorem sample :
    (remainderAt sampleCell (3/4) 0).det = -5/64 ∧
    (remainderAt sampleInteriorPt (1/2) 0).det = 5/64 := by
  decide +kernel

#print axioms contribution
#print axioms on_record
#print axioms sample
end FormOverlap
