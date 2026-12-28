import Obelisk
open Obelisk Lean.Grind

/-! T4a: "only at the step equal to their separation" holds for ANY profile: it is arrivalBy's indexing. -/
theorem any_profile_step (κ : Nat → Nat → Rat) (i j k s : Nat) (h : s ≠ j - i) :
    arrivalBy κ (unitCell i j) k s = 0 := by
  apply sumTo_zero
  intro x hx
  have hc : ¬ (x = i ∧ x + s = j) := by omega
  simp only [unitCell, hc, ite_false]; grind

/-! T4b: the hierarchy instances do resolve on the cone's points (non-vacuous there). -/
example (p : Pt Rat Unit) (h : 1 - p.h < p.r) : (swap p).r < p.r := partner_weight_lt p h
example (w : Rat → Rat) (s : State (Pt Rat Unit) Rat) : pooled w (toPartners s) = pooled w s :=
  pooled_blind_to_partner_relabel w s
/-! ... and the partner of an admissible off-diagonal site is never admissible. -/
example (p : Pt Rat Unit) (hp : IsCell p) (h : 1 - p.h < p.r) : ¬ IsCell (swap p) := by
  rw [isCell_iff_inCellDomain] at *; simp only [InCellDomain, swap] at *; grind

/-! T4c: Cone3DHost's [LT α] parameter is not used by its fields. -/
class Cone3DHost' (H : Type) (α : outParam Type) [CommRing α] [LE α] extends Meridional2D H α where
  revWeight : H → α
  revWeight_eq_depthY : ∀ p, revWeight p = depthY p

/-! T4d: duplicated vocabularies agree by rfl. -/
example (p : Pt Rat Unit) : PairSpace.depthX p = pairX p ∧ PairSpace.depthY p = pairY p := ⟨rfl, rfl⟩

/-! T4e: the reference cell's squared apex distance; no rational has this square, so `moment`'s
`List (Rat × Rat)` cannot hold this cell's apex distance. -/
#eval sqDistApex sampleCell
/-! check no rational n/d with small denominators: 13 is not a square, so 13/16 is not a rational square. -/

/-! T4f: apex is in neither domain (true, one line, not in the library). -/
example (θ : Unit) : ¬ InInterior (apex θ : Pt Rat Unit) ∧ ¬ IsExteriorSite (apex θ : Pt Rat Unit) := by
  simp only [InInterior, IsExteriorSite, apex]; grind

/-! T4g: pooled-blindness is symmetry of the definition: any map that swaps the two depths works,
involutive or not, partner or not. -/
example {H α : Type} [CommRing α] [LE α] [PairSpace H α] (f : H → H)
    (hf : ∀ p, PairSpace.depthX (α := α) (f p) = PairSpace.depthY p ∧ PairSpace.depthY (α := α) (f p) = PairSpace.depthX p)
    (w : α → α) (p : H) (a : α) :
    a * (w (PairSpace.depthX (f p)) + w (PairSpace.depthY (f p))) =
    a * (w (PairSpace.depthX p) + w (PairSpace.depthY p)) := by
  rw [(hf p).1, (hf p).2]; grind
