import Obelisk.Hierarchy
import Obelisk.Pairs

/-!
# What is ruled out

Each theorem names the weakest layer of `Hierarchy.lean` it needs. A proposal that falls under one
of these is closed without running it.

On any host with a partner map (`Meridional2D`), flat or round:
* `pooled_blind_to_partner_relabel`, `pooled_blind_to_partner_transfer`: the reading that pools
  both endpoints cannot see anything moved between a site and its partner.

On the round cone (`Cone3DHost`) against the flat slice:
* `cone_partner_weight`, `cone_pair_weight`: the partner's ring weight is the other depth, so a
  site and its partner together weigh `x + y`. This is the weight of the single-table rival.
* `flat_pair_weight`: on the flat slice the same pair weighs the same everywhere.
* `cone_pair_weights_differ` against `flatWeight_partner_eq`: off the diagonal the two partners
  weigh differently on the round cone and equally on the flat slice.

On the coordinates alone:
* `relabel_preserves`: nothing in the geometry picks a direction around the axis.
* `inside_stays_inside`, `swap_breaks_time_order`: the causal reading of the cone.
* `endpoint_totals_cannot_predict`: equal endpoint totals, different arrival records.
* `moment_shrink`, `contraction_fixes_only_apex`, `moment_zero_at_apex`: shrinking toward the tip,
  for finite weighted samples.

Not yet in v5 Lean (they need integrals or operator theory; the page links their v3 proofs):
the mirror copy changing total squared strength, opposite interior gradients, and the negative
mode of the shelved operator.
-/
namespace Obelisk

open Lean.Grind

/-! ## The pooled reading and the partner map -/

section Pooled
variable {H α : Type} [CommRing α] [LE α] [Meridional2D H α]

/-- A finite state on a host: entries (site, amount). -/
abbrev State (H α : Type) := List (H × α)

/-- The reading that pools both endpoints, tested against a function `w` of depth:
`Σ amount · (w (radial depth) + w (vertical depth))`. Taking `w` to be the indicator of a bin
gives the pooled total in that bin. -/
def pooled (w : α → α) (s : State H α) : α :=
  s.foldr (fun e acc => e.2 * (w (PairSpace.depthX e.1) + w (PairSpace.depthY e.1)) + acc) 0

/-- Move every entry to its partner site. -/
def toPartners (s : State H α) : State H α := s.map (fun e => (Meridional2D.partner e.1, e.2))

/-- The pooled reading of a state is the pooled reading of its mirror image. -/
theorem pooled_blind_to_partner_relabel (w : α → α) (s : State H α) :
    pooled w (toPartners s) = pooled w s := by
  induction s with
  | nil => rfl
  | cons e t ih =>
    have ⟨hx, hy⟩ := Meridional2D.partner_swaps_depths (α := α) e.1
    simp only [pooled, toPartners, List.map, List.foldr] at ih ⊢
    rw [ih, hx, hy]; grind

/-- Mirroring a state twice returns it. -/
theorem toPartners_toPartners (s : State H α) : toPartners (toPartners s) = s := by
  induction s with
  | nil => rfl
  | cons e t ih =>
    simp only [toPartners, List.map] at ih ⊢
    rw [ih, Meridional2D.partner_involutive]

/-- Moving an amount `a` from a site to its partner leaves the pooled reading unchanged, for
every test function, whatever the two sites weigh. -/
theorem pooled_blind_to_partner_transfer (w : α → α) (s : State H α) (p : H) (a : α) :
    pooled w ((p, -a) :: (Meridional2D.partner p, a) :: s) = pooled w s := by
  have ⟨hx, hy⟩ := Meridional2D.partner_swaps_depths (α := α) p
  simp only [pooled, List.foldr]
  rw [hx, hy]; grind

end Pooled

/-! ## What the round cone adds to the partner map -/

section ConeWeight
variable {H α : Type} [CommRing α] [LE α] [LT α] [Cone3DHost H α]

/-- The partner of a site carries the ring weight of the other depth. -/
theorem cone_partner_weight (p : H) :
    Cone3DHost.revWeight (Meridional2D.partner p) = PairSpace.depthX (α := α) p := by
  rw [Cone3DHost.revWeight_eq_depthY]
  exact (Meridional2D.partner_swaps_depths p).2

/-- A site and its partner together weigh `x + y`. A single field on one table of pairs with this
weight is therefore a rival to two fields exchanging across the mirror. -/
theorem cone_pair_weight (p : H) :
    Cone3DHost.revWeight p + Cone3DHost.revWeight (Meridional2D.partner p)
      = PairSpace.depthX (α := α) p + PairSpace.depthY p := by
  rw [cone_partner_weight, Cone3DHost.revWeight_eq_depthY]; grind

end ConeWeight

/-- Off the diagonal a site and its partner have different ring weights. The flat slice has no
such difference (`flatWeight_partner_eq`). -/
theorem cone_pair_weights_differ {H α : Type} [CommRing α] [LE α] [LT α] [Std.IsLinearOrder α]
    [Std.LawfulOrderLT α] [Cone3DHost H α] (p : H)
    (h : PairSpace.depthX (α := α) p < PairSpace.depthY p) :
    Cone3DHost.revWeight (Meridional2D.partner p) ≠ (Cone3DHost.revWeight p : α) := by
  have := partner_weight_lt p h
  grind

/-- On the flat slice a site and its partner weigh the same everywhere. -/
theorem flat_pair_weight {α : Type} [CommRing α] [LE α] (p : FlatMeridianPt α) :
    flatWeight p + flatWeight (Meridional2D.partner p) = (2 : α) := by
  simp only [flatWeight]; grind

/-! ## Coordinates alone -/

section Relabel
variable {α : Type} {Θ : Type} [CommRing α] [LE α] [LT α]

/-- Apply a map of the angle to a point. A half-turn is one such map with no fixed angle. -/
def relabel (τ : Θ → Θ) (p : Pt α Θ) : Pt α Θ := ⟨p.r, τ p.θ, p.h⟩

/-- Every definition of the geometry is unchanged by any map of the angle, so none of them can
single out an angle. -/
theorem relabel_preserves (τ : Θ → Θ) (p : Pt α Θ) :
    (IsCell (relabel τ p) ↔ IsCell p) ∧
    radialSetpoint (relabel τ p) = relabel τ (radialSetpoint p) ∧
    verticalSetpoint (relabel τ p) = relabel τ (verticalSetpoint p) ∧
    swap (relabel τ p) = relabel τ (swap p) ∧
    departure (relabel τ p) = departure p ∧
    sqDistApex (relabel τ p) = sqDistApex p :=
  ⟨Iff.rfl, rfl, rfl, rfl, rfl, rfl⟩

end Relabel

section Causal
variable {α : Type}
  [CommRing α] [LE α] [LT α] [Std.IsLinearOrder α] [Std.LawfulOrderLT α] [OrderedRing α]

/-- Read depth below the apex as time, `t = 1 - h`, with speed at most one. A signal that starts
inside the cone (`r < t`) and has moved no farther than the elapsed time allows is still inside. -/
theorem inside_stays_inside (r t r' t' : α) (hin : r < t) (hspeed : r' ≤ r + (t' - t)) :
    r' < t' := by grind

end Causal

/-- The mirror does not respect that time order: two events at one radius and successive times are
sent to two events at one time. -/
theorem swap_breaks_time_order :
    ∃ p q : Pt Rat Unit, p.r = q.r ∧ pairX p < pairX q ∧ pairX (swap p) = pairX (swap q) :=
  ⟨⟨1 / 2, (), 3 / 4⟩, ⟨1 / 2, (), 1 / 4⟩, by simp only [pairX, swap]; grind⟩

/-- If one snapshot is shared by two preparations whose later records differ, no rule can compute
the later record from the snapshot. -/
theorem snapshot_cannot_predict {S A B : Type} (snap : S → A) (later : S → B) (u v : S)
    (hsame : snap u = snap v) (hdiff : later u ≠ later v) :
    ¬ ∃ f : A → B, ∀ s, f (snap s) = later s := by
  intro ⟨f, hf⟩
  exact hdiff (by rw [← hf u, ← hf v, hsame])

/-- The page's table is such a pair: both endpoint totals agree at every bin, and the mass with
coincident endpoints differs. No rule computes it from the two totals. -/
theorem endpoint_totals_cannot_predict :
    ¬ ∃ f : (Nat → Rat) × (Nat → Rat) → Rat,
      ∀ s : Table, f (radialTotal s, verticalTotal s) = coincidentMass s := by
  apply snapshot_cannot_predict (fun s : Table => (radialTotal s, verticalTotal s))
    coincidentMass prepI prepII
  · have h := table_same_totals
    have h1 : radialTotal prepI = radialTotal prepII := funext fun k => (h k).1
    have h2 : verticalTotal prepI = verticalTotal prepII := funext fun k => (h k).2
    rw [h1, h2]
  · have h := table_coincident_mass
    rw [h.1, h.2]; grind

/-- First moment `Σ mass · apex distance` of a finite sample of (mass, apex distance). -/
def moment (s : List (Rat × Rat)) : Rat := s.foldr (fun e acc => e.1 * e.2 + acc) 0

/-- Shrink every apex distance by the factor `c`. -/
def shrink (c : Rat) (s : List (Rat × Rat)) : List (Rat × Rat) := s.map (fun e => (e.1, c * e.2))

/-- Shrinking toward the tip by `c` multiplies the first moment by `c`. -/
theorem moment_shrink (c : Rat) (s : List (Rat × Rat)) : moment (shrink c s) = c * moment s := by
  induction s with
  | nil => simp only [moment, shrink, List.map, List.foldr]; grind
  | cons e t ih =>
    simp only [moment, shrink, List.map, List.foldr] at ih ⊢
    rw [ih]; grind

/-- A finite sample whose first moment is unchanged by shrinking toward the tip with `c < 1` has
first moment zero. With nonnegative masses and distances that puts all its mass at the apex
(`moment_zero_at_apex`). -/
theorem contraction_fixes_only_apex (c : Rat) (hc : c < 1) (s : List (Rat × Rat))
    (h : moment (shrink c s) = moment s) : moment s = 0 := by
  rw [moment_shrink] at h; grind

/-- With nonnegative masses and distances, zero first moment means every sample point has zero
mass or sits at the apex. -/
theorem moment_zero_at_apex (s : List (Rat × Rat)) (hpos : ∀ e ∈ s, 0 ≤ e.1 ∧ 0 ≤ e.2)
    (h : moment s = 0) : ∀ e ∈ s, e.1 * e.2 = 0 := by
  induction s with
  | nil => intro e he; cases he
  | cons a t ih =>
    have hnn : ∀ u : List (Rat × Rat), (∀ e ∈ u, 0 ≤ e.1 ∧ 0 ≤ e.2) → 0 ≤ moment u := by
      intro u hu
      induction u with
      | nil => simp only [moment, List.foldr]; grind
      | cons b v ihv =>
        have h1 := Rat.mul_nonneg (hu b (List.mem_cons_self ..)).1 (hu b (List.mem_cons_self ..)).2
        have h2 := ihv (fun e he => hu e (List.mem_cons_of_mem _ he))
        simp only [moment, List.foldr] at h2 ⊢; grind
    have ha := Rat.mul_nonneg (hpos a (List.mem_cons_self ..)).1 (hpos a (List.mem_cons_self ..)).2
    have ht := hnn t (fun e he => hpos e (List.mem_cons_of_mem _ he))
    simp only [moment, List.foldr] at h ht
    intro e he
    cases he with
    | head => grind
    | tail _ hmem =>
      exact ih (fun e he => hpos e (List.mem_cons_of_mem _ he)) (by simp only [moment]; grind) e hmem

end Obelisk
