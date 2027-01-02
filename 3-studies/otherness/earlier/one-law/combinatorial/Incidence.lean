import Choice
import Obelisk.Pairs
import Obelisk.ThreeOrders

/-!
The domain of the label table is abstract. The map v supplies the comparison
to a meridian in the existing coordinate language, only in the bridge below.
-/
namespace ObeliskChoice

variable {B : Type} (pick : B → B → B)

def Cell (first last x y : B) : Prop :=
  x ≠ first ∧ Before pick first x ∧ Before pick x y ∧ Before pick y last

def Interior (first last x y : B) : Prop :=
  Before pick first y ∧ y ≠ x ∧ Before pick y x ∧ Before pick x last

def Lateral (first last x y : B) : Prop :=
  x ≠ first ∧ Before pick first x ∧ x = y ∧ Before pick x last

/-- The two triangles have opposite orientations and share the diagonal
when the interior is closed. This statement needs only the labels. -/
theorem reverse_interior (h : Law pick) (a b x y : B) (nx : x ≠ a) :
    (Cell pick a b x y ∧ x ≠ y ↔ Interior pick a b y x) ∧
    (Cell pick a b x y ∧ Cell pick a b y x ↔ Lateral pick a b x y) := by
  have := antisymm pick h (x := x) (y := y)
  have := refl pick h x
  simp only [Cell, Interior, Lateral]
  grind

open Classical in
/-- For any two labels in the part above the first and at or below the
last, the cell table suffices to recover which label the rule picks. -/
theorem recover (h : Law pick) (a b x y : B)
    (xa : x ≠ a) (lo : Before pick a x) (hi : Before pick y b) :
    pick x y = if Cell pick a b x y then x else y := by
  have q := pair pick h x y
  unfold Cell Before at *
  split <;> grind

open Obelisk Lean.Grind
variable {K Θ : Type} [CommRing K] [LE K] [LT K] [Std.IsLinearOrder K]
  [Std.LawfulOrderLT K] [OrderedRing K]

/-- Any matching of the comparisons, with the two indicated bounds,
gives exactly the three predicates. No spacing of intermediate labels is fixed.
This comparison also allows a chosen cutoff b below the greatest label. -/
theorem meridian (v : B → K) (a b : B) (first : v a = 0) (last : v b = 1)
    (matchOrder : ∀ x y, Before pick x y ↔ v x ≤ v y)
    (inj : ∀ x y, v x = v y → x = y) (x y : B) (θ : Θ) :
    let p := ofPair (v x) (v y) θ
    (Cell pick a b x y ↔ IsCell p) ∧
    (Lateral pick a b x y ↔ OnLateralInterface p) ∧
    (Interior pick a b x y ↔ InInterior p) ∧
    (radialSetpoint p = ofPair (v x) (v x) θ) ∧
    (verticalSetpoint p = ofPair (v y) (v y) θ) ∧
    (swap p = ofPair (v y) (v x) θ) := by
  intro p
  have xa := inj x a
  have xy := inj x y
  have yx := inj y x
  refine ⟨?_,?_,?_,(setpoints_ofPair _ _ _).1,(setpoints_ofPair _ _ _).2,?_⟩
  · rw [Cell, matchOrder, matchOrder, matchOrder, first, last]
    unfold p
    rw [isCell_ofPair_iff]
    grind
  · rw [Lateral, matchOrder, matchOrder, first, last]
    simp only [p, OnLateralInterface, ofPair]
    grind
  · rw [Interior, matchOrder, matchOrder, matchOrder, first, last]
    simp only [p, InInterior, ofPair]
    grind
  · simp only [p, swap, ofPair, Pt.mk.injEq]
    grind

omit [LE K] [LT K] [Std.IsLinearOrder K] [Std.LawfulOrderLT K] [OrderedRing K] in
/-- The apex is the diagonal at the first label. -/
theorem first_is_apex (v : B → K) (a : B) (first : v a = 0) (θ : Θ) :
    ofPair (v a) (v a) θ = apex θ := by
  simp only [ofPair, first, apex, Pt.mk.injEq]
  grind

#print axioms reverse_interior
#print axioms recover
#print axioms meridian
#print axioms first_is_apex
end ObeliskChoice
