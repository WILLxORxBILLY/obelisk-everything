import Obelisk.Geometry

/-!
# Stratified Geometry Hierarchy

Separates Obelisk's geometric structure into three nested typeclasses so the Lean
compiler tracks the exact minimal assumptions of every theorem:
1. `PairSpace`: ordered surface-depth pairs `(x, y)` (`x` = radial depth `1 - h`, `y` = vertical depth `r`).
2. `Meridional2D`: adds equal-arm departure `y - x` and involutive reflection `Φ` exchanging `(x, y) ↔ (y, x)`.
3. `Cone3DHost`: adds cylindrical revolution weight `r = y` (breaking `x ↔ y` symmetry off the diagonal).

Rival hosts (`FlatMeridianPt`) instantiate `Meridional2D` with uniform unit weight (`revWeight = 1`),
allowing formal dropped-hypothesis counterexamples when a claim asserts 3D cone dependence.
-/
namespace Obelisk

open Lean.Grind

/-- Layer 1: Any host whose sites map to ordered boundary-depth coordinates `(x, y)`. -/
class PairSpace (H : Type) (α : outParam Type) [CommRing α] [LE α] where
  depthX : H → α
  depthY : H → α
  Admissible : H → Prop
  admissible_ordered : ∀ p, Admissible p → depthX p ≤ depthY p

/-- Layer 2: Adds involutive partner reflection `partner` negating signed departure `depthY - depthX`. -/
class Meridional2D (H : Type) (α : outParam Type) [CommRing α] [LE α] extends PairSpace H α where
  partner : H → H
  partner_involutive : ∀ p, partner (partner p) = p
  partner_swaps_depths : ∀ p, depthX (partner p) = depthY p ∧ depthY (partner p) = depthX p

/-- Layer 3: Adds the cylindrical revolution measure factor `revWeight = depthY` (`r`). That the
partner then weighs strictly less off the diagonal is a theorem (`partner_weight_lt`), not a field. -/
class Cone3DHost (H : Type) (α : outParam Type) [CommRing α] [LE α] [LT α]
    extends Meridional2D H α where
  revWeight : H → α
  revWeight_eq_depthY : ∀ p, revWeight p = depthY p

/-- Off the diagonal the partner's ring weight `depthX` is strictly less than the site's own. -/
theorem partner_weight_lt {H α : Type} [CommRing α] [LE α] [LT α] [Cone3DHost H α] (p : H)
    (h : PairSpace.depthX (α := α) p < PairSpace.depthY p) :
    Cone3DHost.revWeight (Meridional2D.partner p) < Cone3DHost.revWeight p := by
  rw [Cone3DHost.revWeight_eq_depthY, Cone3DHost.revWeight_eq_depthY,
    (Meridional2D.partner_swaps_depths p).2]
  exact h

/-- Signed arm separation `d = y - x` available on any `PairSpace`. -/
def pairDeparture {H α : Type} [CommRing α] [LE α] [PairSpace H α] (p : H) : α :=
  PairSpace.depthY p - PairSpace.depthX p

/-- On any `Meridional2D` host (including a flat 2D square), `partner` negates `pairDeparture`
and fixes the diagonal `depthX = depthY`. -/
theorem meridional_partner_departure {H α : Type} [CommRing α] [LE α] [Meridional2D H α] (p : H) :
    pairDeparture (Meridional2D.partner p) = -pairDeparture p := by
  unfold pairDeparture
  have ⟨hx, hy⟩ := Meridional2D.partner_swaps_depths p
  rw [hx, hy]; grind

/-- On any table of pairs, an admissible site has nonnegative signed arm separation. -/
theorem pairDeparture_nonneg {H α : Type} [CommRing α] [LE α] [LT α] [Std.IsLinearOrder α]
    [Std.LawfulOrderLT α] [OrderedRing α] [PairSpace H α] (p : H)
    (hp : PairSpace.Admissible (α := α) p) : 0 ≤ pairDeparture (α := α) p := by
  have := PairSpace.admissible_ordered (α := α) p hp
  unfold pairDeparture; grind

section Instances
variable {α : Type} {Θ : Type}
  [CommRing α] [LE α] [LT α] [Std.IsLinearOrder α] [Std.LawfulOrderLT α] [OrderedRing α]

instance : PairSpace (Pt α Θ) α where
  depthX p := 1 - p.h
  depthY p := p.r
  Admissible := IsCell
  admissible_ordered p hp := by
    rw [isCell_iff_inCellDomain] at hp
    simp only [InCellDomain] at hp; grind

instance : Meridional2D (Pt α Θ) α where
  partner := swap
  partner_involutive := swap_involutive
  partner_swaps_depths p := by
    simp only [PairSpace.depthX, PairSpace.depthY, swap]; grind

instance : Cone3DHost (Pt α Θ) α where
  revWeight p := p.r
  revWeight_eq_depthY _ := rfl

end Instances

/-- Rival 2D host: planar `(x, y)` square with identical pair coordinates and `Φ` reflection,
but uniform 2D area weight `flatWeight = 1` instead of cylindrical `r = y`. -/
structure FlatMeridianPt (α : Type) where
  x : α
  y : α
  deriving DecidableEq, Repr

section FlatRival
variable {α : Type} [CommRing α] [LE α]

instance : PairSpace (FlatMeridianPt α) α where
  depthX p := p.x
  depthY p := p.y
  Admissible p := 0 ≤ p.x ∧ p.x ≤ p.y ∧ p.y ≤ 1
  admissible_ordered _ hp := hp.2.1

instance : Meridional2D (FlatMeridianPt α) α where
  partner p := ⟨p.y, p.x⟩
  partner_involutive p := by cases p; rfl
  partner_swaps_depths _ := ⟨rfl, rfl⟩

/-- Uniform planar measure factor on `FlatMeridianPt` (`dx dy` has weight `1` everywhere). -/
def flatWeight {α : Type} [CommRing α] (_ : FlatMeridianPt α) : α := 1

/-- Dropped-3D witness: on `FlatMeridianPt`, reflection preserves area weight (`1 = 1`),
unlike `Cone3DHost.partner_weight_lt`. -/
theorem flatWeight_partner_eq (p : FlatMeridianPt α) :
    flatWeight (Meridional2D.partner p) = flatWeight p := rfl

end FlatRival

end Obelisk
