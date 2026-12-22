import Mathlib

/-!
# Draft: nested competence preservation

The positive result is conditional.  Pure metric nonexpansiveness alone does not transfer
pointwise child tolerance bounds to an aggregate; the explicitly named strengthening below is
`aggregate_order_bound`.  It says that pointwise domination of child departures by a comparison
profile bounds the aggregate by `modulus` times that profile's aggregate.
-/

namespace Obelisk.L2Draft

universe u v

/-- A declared class of perturbations of a state space. -/
def PerturbationClass (S : Type u) := Set (S → S)

/-- Data needed to state nested competence at one parent region.  `childRegion` and
`parentRegion` retain the laminar spatial declaration; the theorem does not infer any numerical
aggregation law from laminarity. -/
structure NestedSystem where
  V : Type u
  Child : Type v
  finiteChild : Fintype Child
  childRegion : Child → Set V
  parentRegion : Set V
  children_in_parent : ∀ i, childRegion i ⊆ parentRegion
  child_laminar : ∀ i j, childRegion i ⊆ childRegion j ∨ childRegion j ⊆ childRegion i ∨
    Disjoint (childRegion i) (childRegion j)
  S : Type u
  update : S → S
  perturbations : PerturbationClass S
  childDeparture : S → Child → ℝ
  childTolerance : Child → ℝ
  parentDeparture : S → ℝ
  parentTolerance : ℝ
  aggregate : (Child → ℝ) → ℝ
  modulus : ℝ

namespace NestedSystem

/-- A child profile is viable after the selected perturbation. -/
def ChildrenViable (N : NestedSystem) (p : N.S → N.S) (s : N.S) : Prop :=
  ∀ i, N.childDeparture (p (N.update s)) i ≤ N.childTolerance i

/-- The parent departure is exactly the declared aggregation of child departures. -/
def AggregatesDeparture (N : NestedSystem) (p : N.S → N.S) (s : N.S) : Prop :=
  N.parentDeparture (p (N.update s)) = N.aggregate (N.childDeparture (p (N.update s)))

/-- Explicit strengthening needed for the preservation theorem.  It is an order-compatible,
modulus-bounded aggregation condition, not a consequence of laminarity or of a metric Lipschitz
condition alone. -/
def AggregateOrderBound (N : NestedSystem) : Prop :=
  ∀ d e : N.Child → ℝ, (∀ i, d i ≤ e i) →
    N.aggregate d ≤ N.modulus * N.aggregate e

/-- The declared parent tolerance covers the modulus-scaled aggregate of child tolerances. -/
def ToleranceCompatible (N : NestedSystem) : Prop :=
  N.modulus * N.aggregate N.childTolerance ≤ N.parentTolerance

/-- **Nested competence preservation.** For every declared perturbation, viable children preserve
parent viability when (i) the parent really aggregates their departures, (ii) aggregation has the
explicit order/modulus bound, and (iii) the declared parent tolerance covers that bound. -/
theorem nested_competence_preserved (N : NestedSystem) (p : N.S → N.S) (s : N.S)
    (_hp : N.perturbations p) (hchildren : N.ChildrenViable p s)
    (hparent : N.AggregatesDeparture p s) (haggregate : N.AggregateOrderBound)
    (htolerance : N.ToleranceCompatible) : N.parentDeparture (p (N.update s)) ≤ N.parentTolerance := by
  rw [hparent]
  exact le_trans (haggregate _ _ hchildren) htolerance

/-! ### Explicit failure with an expansive aggregation -/

/-- Two local departures, both exactly at their unit tolerance. -/
def twoUnitDeparture : Fin 2 → ℝ := fun _ => 1

/-- An expansive aggregate: it doubles the sum, so two locally bounded units give departure `4`. -/
def expansiveAggregate (d : Fin 2 → ℝ) : ℝ := 2 * (d 0 + d 1)

/-- Local bounds do not entail the parent bound under this expansive aggregation. -/
theorem expansive_two_unit_counterexample :
    (∀ i : Fin 2, twoUnitDeparture i ≤ 1) ∧
    expansiveAggregate twoUnitDeparture = 4 ∧
    ¬ expansiveAggregate twoUnitDeparture ≤ 1 := by
  norm_num [twoUnitDeparture, expansiveAggregate]


/-! ### Instantiation: weighted-sum aggregation and its gain

The schema above is only as good as an operator that satisfies it. Here is one: a weighted sum with
nonnegative weights, where the region's interface gain is the total weight. The order bound holds
with modulus `1`, and the small-gain condition `∑ w ≤ 1` keeps the parent's departure below a common
nonnegative child tolerance. The explicit gain-two example violates that tolerance.
These are finite weighted-sum inequalities, not a network ISS or multi-step recovery
theorem. This module imports neither L2.lean nor a cone or controller construction. -/

/-- Weighted-sum aggregation of a child departure profile. -/
noncomputable def wsumAggregate {n : ℕ} (w : Fin n → ℝ) (d : Fin n → ℝ) : ℝ :=
  ∑ i, w i * d i

/-- The region's interface gain: the total coupling weight. -/
noncomputable def wsumGain {n : ℕ} (w : Fin n → ℝ) : ℝ := ∑ i, w i

/-- Nonnegative weights make the weighted sum monotone in the profile. -/
theorem wsum_mono {n : ℕ} (w d e : Fin n → ℝ) (hw : ∀ i, 0 ≤ w i) (hde : ∀ i, d i ≤ e i) :
    wsumAggregate w d ≤ wsumAggregate w e := by
  unfold wsumAggregate
  exact Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_left (hde i) (hw i))

/-- **Small-gain bound.** If every child departure is at most a common nonnegative tolerance and
the total coupling weight is at most one, the parent's weighted departure is at most that
tolerance. -/
theorem wsum_small_gain {n : ℕ} (w d : Fin n → ℝ) (T : ℝ) (hw : ∀ i, 0 ≤ w i)
    (hgain : wsumGain w ≤ 1) (hT : 0 ≤ T) (hd : ∀ i, d i ≤ T) : wsumAggregate w d ≤ T := by
  have h1 : wsumAggregate w d ≤ wsumAggregate w (fun _ => T) :=
    wsum_mono w d _ hw hd
  have h2 : wsumAggregate w (fun _ => T) = wsumGain w * T := by
    unfold wsumAggregate wsumGain
    rw [Finset.sum_mul]
  rw [h2] at h1
  nlinarith [h1, hgain, hT]

/-- **The schema's order bound, discharged for weighted sums** (modulus `1`). -/
theorem wsum_order_bound {n : ℕ} (w d e : Fin n → ℝ) (hw : ∀ i, 0 ≤ w i)
    (hde : ∀ i, d i ≤ e i) : wsumAggregate w d ≤ 1 * wsumAggregate w e := by
  have := wsum_mono w d e hw hde
  linarith

/-- **Failure at gain two.** With weights summing to `2`, two children each at tolerance `1` give a
parent departure of `2`, so the parent tolerance `1` is violated. This is a counterexample
to dropping a gain restriction, not a universal necessity theorem for arbitrary dynamics. -/
theorem wsum_gain_two_fails :
    (∀ i : Fin 2, (fun _ => (1 : ℝ)) i ≤ 1) ∧
    wsumAggregate (fun _ : Fin 2 => (1 : ℝ)) (fun _ => (1 : ℝ)) = 2 ∧
    wsumGain (fun _ : Fin 2 => (1 : ℝ)) = 2 ∧
    ¬ wsumAggregate (fun _ : Fin 2 => (1 : ℝ)) (fun _ => (1 : ℝ)) ≤ 1 := by
  refine ⟨fun _ => le_rfl, ?_, ?_, ?_⟩ <;>
    norm_num [wsumAggregate, wsumGain]

end NestedSystem
end Obelisk.L2Draft
