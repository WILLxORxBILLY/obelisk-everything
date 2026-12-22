import Obelisk
open Obelisk Lean.Grind

/-! T1a: every Meridional2D host is a Cone3DHost, with revWeight forced. -/
def cone3DOfMirror (H α : Type) [CommRing α] [LE α] [LT α] [Meridional2D H α] : Cone3DHost H α :=
  { revWeight := PairSpace.depthY, revWeight_eq_depthY := fun _ => rfl }

/-! T1b: the "flat rival" itself is a Cone3DHost; the cone theorems hold of it. -/
instance flatIsCone3D : Cone3DHost (FlatMeridianPt Rat) Rat where
  revWeight p := p.y
  revWeight_eq_depthY _ := rfl

example (p : FlatMeridianPt Rat) (h : p.x < p.y) :
    Cone3DHost.revWeight (Meridional2D.partner p) < (Cone3DHost.revWeight p : Rat) :=
  partner_weight_lt p h

example (p : FlatMeridianPt Rat) (h : p.x < p.y) :
    Cone3DHost.revWeight (Meridional2D.partner p) ≠ (Cone3DHost.revWeight p : Rat) :=
  cone_pair_weights_differ p h

example (p : FlatMeridianPt Rat) :
    Cone3DHost.revWeight p + Cone3DHost.revWeight (Meridional2D.partner p) = p.x + p.y :=
  cone_pair_weight p

/-! T1c: partner_weight_lt is its own hypothesis after unfolding the field. -/
example {H α : Type} [CommRing α] [LE α] [LT α] [Cone3DHost H α] (p : H)
    (h : PairSpace.depthX (α := α) p < PairSpace.depthY p) :
    PairSpace.depthY (Meridional2D.partner p) < PairSpace.depthY (α := α) p := by
  rw [(Meridional2D.partner_swaps_depths p).2]; exact h

/-! T1d: a two-point set is a "Cone3DHost". -/
instance : PairSpace Bool Rat where
  depthX b := if b then 0 else 1
  depthY b := if b then 1 else 0
  Admissible b := b = true
  admissible_ordered b hb := by subst hb; decide
instance : Meridional2D Bool Rat where
  partner := not
  partner_involutive b := by cases b <;> rfl
  partner_swaps_depths b := by cases b <;> exact ⟨rfl, rfl⟩
instance : Cone3DHost Bool Rat where
  revWeight b := if b then 1 else 0
  revWeight_eq_depthY _ := rfl
example : Cone3DHost.revWeight (Meridional2D.partner true) ≠ (Cone3DHost.revWeight true : Rat) :=
  cone_pair_weights_differ true (by decide)

/-! T1e: one-point host, all layers. -/
instance : PairSpace Unit Rat where
  depthX _ := 0
  depthY _ := 0
  Admissible _ := True
  admissible_ordered _ _ := by decide
instance : Meridional2D Unit Rat where
  partner := id
  partner_involutive _ := rfl
  partner_swaps_depths _ := ⟨rfl, rfl⟩
instance : Cone3DHost Unit Rat where
  revWeight _ := 0
  revWeight_eq_depthY _ := rfl
example (w : Rat → Rat) (s : State Unit Rat) : pooled w (toPartners s) = pooled w s :=
  pooled_blind_to_partner_relabel w s

/-! T1f: "fixes the diagonal" (doc of meridional_partner_departure) is false pointwise on the class. -/
structure Two where b : Bool deriving DecidableEq
instance : PairSpace Two Rat where
  depthX _ := 0
  depthY _ := 0
  Admissible _ := True
  admissible_ordered _ _ := by decide
instance : Meridional2D Two Rat where
  partner t := ⟨!t.b⟩
  partner_involutive t := by cases t with | mk b => cases b <;> rfl
  partner_swaps_depths _ := ⟨rfl, rfl⟩
example : ∃ t : Two, PairSpace.depthX (α := Rat) t = PairSpace.depthY t ∧ Meridional2D.partner (α := Rat) t ≠ t :=
  ⟨⟨true⟩, rfl, by decide⟩

/-! T1g: the flat weight is a free-standing constant; the same constant exists on the cone's own points,
and its "partner invariance" needs nothing about partner. -/
example (f : FlatMeridianPt Rat → FlatMeridianPt Rat) (p : FlatMeridianPt Rat) :
    flatWeight (f p) = flatWeight p := rfl

/-! T1h: flat admissibility differs from the cone's at x = 0. -/
example : PairSpace.Admissible (α := Rat) (⟨0, 0⟩ : FlatMeridianPt Rat) := by
  show (0:Rat) ≤ 0 ∧ (0:Rat) ≤ 0 ∧ (0:Rat) ≤ 1
  decide
example : ¬ IsCell (ofPair (0:Rat) 0 ()) := by
  rw [isCell_ofPair_iff]; decide
