import Obelisk.Geometry

/-!
# What makes the two setpoints work?

The first target combines three results from Obelisk.Geometry and Obelisk.ImpliedBoundary.
We vary the scalar relation and the operation x ↦ 1 − x while keeping the *definitions*
of the two setpoints and the closed region. A meridian is an unchanged label throughout.
No order axioms are implicit. Locked instantiates the actual predicates. The final
section characterizes exactly what the cell and intersection results add.
-/

namespace AxiomBackend

/-- Data only. R may be any binary relation. The distinguished values need not be distinct. -/
structure Cut (α : Type) where
  R : α → α → Prop
  lo : α
  hi : α
  c : α → α

namespace Cut
variable {α : Type} (d : Cut α)

def valid (x : α) : Prop := d.R d.lo x ∧ d.R x d.hi
def closed (r h : α) : Prop := d.valid h ∧ d.R d.lo r ∧ d.R r (d.c h)
def flip (p : α × α) : α × α := (d.c p.2, d.c p.1)

/-- The tests are properties of the chosen operation and relation. -/
def inverse : Prop := ∀ x, d.c (d.c x) = x
def preserves : Prop := ∀ x, d.valid x → d.valid (d.c x)
def reflexiveOnValid : Prop := ∀ x, d.valid x → d.R x x

/-- The three observables, without assuming an ordered ring. -/
def swapTwice : Prop := ∀ p, d.flip (d.flip p) = p
def vertical : Prop := ∀ r, d.closed r (d.c r) ↔ d.valid r
def radial : Prop := ∀ h, d.closed (d.c h) h ↔ d.valid h

theorem swap_iff : d.swapTwice ↔ d.inverse := by
  constructor
  · intro h x
    exact congrArg Prod.fst (h (x, x))
  · intro h p
    exact Prod.ext (h p.1) (h p.2)

theorem vertical_iff (inv : d.inverse) :
    d.vertical ↔ d.preserves ∧ d.reflexiveOnValid := by
  constructor
  · intro v
    refine ⟨fun x hx => ((v x).mpr hx).1, ?_⟩
    intro x hx
    have e := ((v x).mpr hx).2.2
    rwa [inv x] at e
  · rintro ⟨keep, refl⟩ x
    constructor
    · intro hit
      have hx := keep _ hit.1
      rwa [inv x] at hx
    · intro hx
      exact ⟨keep _ hx, hx.1, by rw [inv x]; exact refl _ hx⟩

/-- The radial test adds no independent condition once swap and the vertical test hold. -/
theorem radial_of_swap_vertical (s : d.swapTwice) (v : d.vertical) : d.radial := by
  obtain ⟨keep, refl⟩ := (d.vertical_iff (d.swap_iff.mp s)).mp v
  intro h
  exact ⟨fun hit => hit.1, fun hh => ⟨hh, (keep h hh).1, refl _ (keep h hh)⟩⟩

theorem exact_basis :
    (d.swapTwice ∧ d.vertical ∧ d.radial) ↔
    (d.inverse ∧ d.preserves ∧ d.reflexiveOnValid) := by
  constructor
  · rintro ⟨s, v, _⟩
    have inv := d.swap_iff.mp s
    exact ⟨inv, (d.vertical_iff inv).mp v⟩
  · rintro ⟨inv, keep, refl⟩
    have s := d.swap_iff.mpr inv
    have v := (d.vertical_iff inv).mpr ⟨keep, refl⟩
    exact ⟨s, v, d.radial_of_swap_vertical s v⟩

/- Independent deletions. Each model retains the other two properties, has a
   nonempty interval, and explicitly falsifies at least one required observable. -/

def collapse : Cut Nat := ⟨(· ≤ ·), 0, 1, fun _ => 0⟩

theorem drop_inverse :
    collapse.preserves ∧ collapse.reflexiveOnValid ∧ collapse.valid 1 ∧
    ¬ collapse.inverse ∧ ¬ collapse.swapTwice := by
  have fails : ¬ collapse.inverse := fun inv => absurd (inv 1) (by decide)
  exact ⟨fun _ _ => ⟨Nat.le_refl _, Nat.zero_le _⟩, fun _ _ => Nat.le_refl _,
    ⟨Nat.zero_le _, Nat.le_refl _⟩, fails, fun s => fails (collapse.swap_iff.mp s)⟩

/-- Swap 0 and 2 while fixing 1 and all larger naturals. -/
def escape : Cut Nat := ⟨(· ≤ ·), 0, 1, fun
  | 0 => 2
  | 2 => 0
  | x => x⟩

theorem drop_preserves :
    escape.inverse ∧ escape.reflexiveOnValid ∧ escape.valid 0 ∧
    ¬ escape.preserves ∧ ¬ escape.vertical := by
  have inv : escape.inverse := by
    intro x
    match x with
    | 0 | 1 | 2 | _ + 3 => rfl
  have ok : escape.valid 0 := ⟨Nat.le_refl _, Nat.zero_le _⟩
  have fails : ¬ escape.preserves := fun keep => absurd (keep 0 ok).2 (show ¬ (2:Nat) ≤ 1 by decide)
  exact ⟨inv, fun _ _ => Nat.le_refl _, ok, fails,
    fun v => fails ((escape.vertical_iff inv).mp v).1⟩

def openInterval : Cut Nat := ⟨(· < ·), 0, 2, id⟩

theorem drop_reflexiveOnValid :
    openInterval.inverse ∧ openInterval.preserves ∧ openInterval.valid 1 ∧
    ¬ openInterval.reflexiveOnValid ∧ ¬ openInterval.radial := by
  have ok : openInterval.valid 1 := ⟨Nat.lt_succ_self _, Nat.lt_succ_self _⟩
  exact ⟨fun _ => rfl, fun _ hx => hx, ok, fun refl => Nat.lt_irrefl _ (refl 1 ok),
    fun r => Nat.lt_irrefl _ ((r 1).mpr ok).2.2⟩

/-- These tests alone do not force order reversal or the form c x = 1 − x. -/
theorem identity_passes :
    ∃ e : Cut Nat, (e.swapTwice ∧ e.vertical ∧ e.radial) ∧
      ∃ x y, e.valid x ∧ e.valid y ∧ e.R x y ∧ ¬ e.R (e.c y) (e.c x) := by
  let e : Cut Nat := ⟨(· ≤ ·), 0, 1, id⟩
  exact ⟨e, e.exact_basis.mpr ⟨fun _ => rfl, fun _ hx => hx, fun _ _ => Nat.le_refl _⟩,
    0, 1, ⟨Nat.le_refl _, Nat.zero_le _⟩, ⟨Nat.zero_le _, Nat.le_refl _⟩,
    Nat.zero_le _, by decide⟩

/- The site predicate uses a guard on h. The only property needed of the guard
   is that it implies validity. No global strict comparison is required. -/
def cell (below : α → Prop) (r h : α) : Prop :=
  (below h ∧ d.R (d.c h) r) ∧ d.closed (d.c h) h ∧ d.closed r (d.c r)

theorem cells (v : d.vertical) (a : d.radial)
    (trans : ∀ x y z, d.R x y → d.R y z → d.R x z)
    (below : α → Prop) (inside : ∀ x, below x → d.valid x) (r h : α) :
    d.cell below r h ↔ below h ∧ d.R (d.c h) r ∧ d.R r d.hi := by
  constructor
  · rintro ⟨⟨bh, le⟩, _, hit⟩
    exact ⟨bh, le, ((v r).mp hit).2⟩
  · rintro ⟨bh, le, hi⟩
    have hit := (a h).mpr (inside h bh)
    exact ⟨⟨bh, le⟩, hit, (v r).mpr ⟨trans _ _ _ hit.2.1 le, hi⟩⟩

/-- The actual cell/closed-region intersection needs no transitivity. -/
theorem boundary (v : d.vertical) (a : d.radial)
    (anti : ∀ x y, d.R x y → d.R y x → x = y)
    (below : α → Prop) (inside : ∀ x, below x → d.valid x) (r h : α) :
    (d.cell below r h ∧ d.closed r h) ↔ below h ∧ r = d.c h := by
  constructor
  · rintro ⟨⟨⟨bh, le⟩, _, _⟩, hit⟩
    exact ⟨bh, anti _ _ hit.2.2 le⟩
  · rintro ⟨bh, rfl⟩
    have hit := (a h).mpr (inside h bh)
    have valid_c := ((v h).mpr (inside h bh)).1
    exact ⟨⟨⟨bh, hit.2.2⟩, hit, (v _).mpr valid_c⟩, hit⟩

end Cut

namespace Locked
open Obelisk Lean.Grind
variable {α Θ : Type} [CommRing α] [LE α]

/-- The only arithmetic operation used in this adapter is x ↦ 1 − x. -/
def cut (α : Type) [CommRing α] [LE α] : Cut α := ⟨(· ≤ ·), 0, 1, fun x => 1 - x⟩

/-- The interface target is equivalent to the actual statements, with a meridian
    label quantified over all types. Unit gives the reverse implication even when
    a particular choice of label type has no inhabitants. -/
theorem adapter :
    ((∀ (T : Type) (p : Pt α T), swap (swap p) = p) ∧
     (∀ (T : Type) (p : Pt α T), InCone (verticalSetpoint p) ↔ (0 ≤ p.r ∧ p.r ≤ 1)) ∧
     (∀ (T : Type) (p : Pt α T), InCone (radialSetpoint p) ↔ (0 ≤ p.h ∧ p.h ≤ 1))) ↔
    ((cut α).inverse ∧ (cut α).preserves ∧ (cut α).reflexiveOnValid) := by
  refine Iff.trans ?_ (cut α).exact_basis
  constructor
  · rintro ⟨s, v, a⟩
    refine ⟨?_, ?_, ?_⟩
    · intro p
      exact congrArg (fun q : Pt α Unit => (q.r, q.h)) (s Unit ⟨p.1, (), p.2⟩)
    · intro r
      exact and_assoc.trans (v Unit ⟨r, (), r⟩)
    · intro h
      exact and_assoc.trans (a Unit ⟨h, (), h⟩)
  · rintro ⟨s, v, a⟩
    refine ⟨?_, ?_, ?_⟩
    · intro T p
      exact congrArg (fun q : α × α => (⟨q.1, p.θ, q.2⟩ : Pt α T)) (s (p.r, p.h))
    · intro T p
      exact and_assoc.symm.trans (v p.r)
    · intro T p
      exact and_assoc.symm.trans (a p.h)

theorem closed_iff (p : Pt α Θ) : (cut α).closed p.r p.h ↔ InCone p :=
  and_assoc

variable [LT α]

theorem cell_iff (p : Pt α Θ) :
    (cut α).cell (fun h => 0 ≤ h ∧ h < 1) p.r p.h ↔ IsCell p :=
  and_congr and_assoc
    (and_congr (closed_iff (radialSetpoint p)) (closed_iff (verticalSetpoint p)))

variable [Std.IsLinearOrder α] [Std.LawfulOrderLT α] [OrderedRing α]

/-- Arithmetic discharges the three obligations only at this specialization. -/
theorem instantiate :
    (cut α).inverse ∧ (cut α).preserves ∧ (cut α).reflexiveOnValid := by
  simp only [Cut.inverse, Cut.preserves, Cut.reflexiveOnValid, Cut.valid, cut]
  grind

theorem consequence (p : Pt α Θ) :
    (IsCell p ↔ InCellDomain p) ∧
    ((IsCell p ∧ InCone p) ↔ OnLateralInterface p) := by
  obtain ⟨_, v, a⟩ := (cut α).exact_basis.mpr instantiate
  let below := fun h : α => 0 ≤ h ∧ h < 1
  have ok : ∀ h, below h → (cut α).valid h := by
    simp only [below, Cut.valid, cut]
    grind
  have tr : ∀ x y z : α, x ≤ y → y ≤ z → x ≤ z := by grind
  have anti : ∀ x y : α, x ≤ y → y ≤ x → x = y := by grind
  constructor
  · exact (cell_iff p).symm.trans (((cut α).cells v a tr below ok p.r p.h).trans
      and_assoc)
  · exact (and_congr (cell_iff p).symm (closed_iff p).symm).trans
      (((cut α).boundary v a anti below ok p.r p.h).trans and_assoc)

end Locked

#print axioms Cut.exact_basis
#print axioms Cut.drop_inverse
#print axioms Cut.drop_preserves
#print axioms Cut.drop_reflexiveOnValid
#print axioms Cut.identity_passes
#print axioms Cut.cells
#print axioms Cut.boundary
#print axioms Locked.adapter
#print axioms Locked.instantiate
#print axioms Locked.consequence

namespace Cut
variable {α : Type} (d : Cut α)

/-- For a general relation, only these restricted instances of transitivity
    (using lo R c h) and antisymmetry enter. The height guard is part of the data. -/
def lower (b : α → Prop) : Prop :=
  ∀ h r, b h → d.R (d.c h) r → d.R r d.hi → d.R d.lo r
def separates (b : α → Prop) : Prop :=
  ∀ h r, b h → d.valid r → d.R (d.c h) r → d.R r (d.c h) → r = d.c h

def five (b : α → Prop) : Prop :=
  (d.swapTwice ∧ d.vertical ∧ d.radial) ∧
  (∀ r h, d.cell b r h ↔ b h ∧ d.R (d.c h) r ∧ d.R r d.hi) ∧
  (∀ r h, (d.cell b r h ∧ d.closed r h) ↔ b h ∧ r = d.c h)

theorem exact_five (b : α → Prop) (inside : ∀ h, b h → d.valid h) :
    d.five b ↔ (d.inverse ∧ d.preserves ∧ d.reflexiveOnValid) ∧
      d.lower b ∧ d.separates b := by
  constructor
  · rintro ⟨core, bounds, meet⟩
    have v := core.2.1
    refine ⟨d.exact_basis.mp core, ?_, ?_⟩
    · intro h r bh le hi
      exact ((v r).mp (((bounds r h).mpr ⟨bh, le, hi⟩).2.2)).1
    · intro h r bh vr le ge
      exact ((meet r h).mp ⟨(bounds r h).mpr ⟨bh, le, vr.2⟩, inside h bh, vr.1, ge⟩).2
  · rintro ⟨laws, lower, sep⟩
    obtain ⟨s, v, a⟩ := d.exact_basis.mpr laws
    refine ⟨⟨s, v, a⟩, ?_, ?_⟩
    · intro r h
      constructor
      · rintro ⟨⟨bh, le⟩, _, hit⟩
        exact ⟨bh, le, ((v r).mp hit).2⟩
      · rintro ⟨bh, le, hi⟩
        exact ⟨⟨bh, le⟩, (a h).mpr (inside h bh), (v r).mpr ⟨lower h r bh le hi, hi⟩⟩
    · intro r h
      constructor
      · rintro ⟨⟨⟨bh, le⟩, _, hit⟩, cl⟩
        exact ⟨bh, sep h r bh ((v r).mp hit) le cl.2.2⟩
      · rintro ⟨bh, rfl⟩
        have hit := (a h).mpr (inside h bh)
        exact ⟨⟨⟨bh, hit.2.2⟩, hit, (v _).mpr (laws.2.1 h (inside h bh))⟩, hit⟩

/-- With a partial order, the two operation laws are the entire obligation. -/
theorem ordered_five (b : α → Prop) (inside : ∀ h, b h → d.valid h)
    (refl : ∀ x, d.R x x)
    (trans : ∀ x y z, d.R x y → d.R y z → d.R x z)
    (anti : ∀ x y, d.R x y → d.R y x → x = y) :
    d.five b ↔ d.inverse ∧ d.preserves := by
  refine Iff.trans (d.exact_five b inside) ?_
  constructor
  · intro h
    exact ⟨h.1.1, h.1.2.1⟩
  · rintro ⟨inv, keep⟩
    exact ⟨⟨inv, keep, fun x _ => refl x⟩,
      fun h r bh le _ => trans _ _ r (keep h (inside h bh)).1 le,
      fun _ _ _ _ le ge => anti _ _ ge le⟩

/-- All five deletions use the same definition of the height guard. -/
def below (h : α) : Prop := d.valid h ∧ h ≠ d.hi

theorem first_three_controls :
    (collapse.lower collapse.below ∧ collapse.separates collapse.below) ∧
    (escape.lower escape.below ∧ escape.separates escape.below) ∧
    (openInterval.lower openInterval.below ∧ openInterval.separates openInterval.below) :=
  ⟨⟨fun _ _ _ _ _ => Nat.zero_le _, fun _ _ _ _ le ge => Nat.le_antisymm ge le⟩,
   ⟨fun _ _ _ _ _ => Nat.zero_le _, fun _ _ _ _ le ge => Nat.le_antisymm ge le⟩,
   ⟨fun _ _ bh le _ => Nat.lt_trans bh.1.1 le,
    fun _ _ _ _ le ge => False.elim (Nat.lt_asymm le ge)⟩⟩

/-- Remove only the comparison 0 ≤ 2 from the natural numbers. -/
def gap : Cut Nat := ⟨fun x y => x ≤ y ∧ ¬ (x = 0 ∧ y = 2), 0, 3, id⟩

theorem drop_lower :
    (gap.inverse ∧ gap.preserves ∧ gap.reflexiveOnValid) ∧ gap.separates gap.below ∧
    ¬ gap.lower gap.below ∧ ¬ gap.five gap.below := by
  have fails : ¬ gap.lower gap.below := by
    intro low
    have h : gap.below 1 := by unfold below valid gap; decide
    have e := low 1 2 h (by unfold gap; decide) (by unfold gap; decide)
    exact e.2 ⟨rfl, rfl⟩
  exact ⟨⟨fun _ => rfl, fun _ hx => hx,
      fun x _ => ⟨Nat.le_refl x, fun h => absurd (h.1.symm.trans h.2) (by decide)⟩⟩,
    fun _ _ _ _ le ge => Nat.le_antisymm ge.1 le.1, fails,
    fun h => fails (((gap.exact_five _ (fun _ bh => bh.1)).mp h).2.1)⟩

def indiscrete : Cut Nat := ⟨fun _ _ => True, 0, 3, id⟩

theorem drop_separates :
    (indiscrete.inverse ∧ indiscrete.preserves ∧ indiscrete.reflexiveOnValid) ∧
    indiscrete.lower indiscrete.below ∧ ¬ indiscrete.separates indiscrete.below ∧
    ¬ indiscrete.five indiscrete.below := by
  have fails : ¬ indiscrete.separates indiscrete.below := by
    intro sep
    have e := sep 1 2 ⟨⟨trivial, trivial⟩, by decide⟩ ⟨trivial, trivial⟩ trivial trivial
    exact absurd e (by decide)
  exact ⟨⟨fun _ => rfl, fun _ hx => hx, fun _ _ => trivial⟩, fun _ _ _ _ _ => trivial, fails,
    fun h => fails (((indiscrete.exact_five _ (fun _ bh => bh.1)).mp h).2.2)⟩

#print axioms exact_five
#print axioms ordered_five
#print axioms first_three_controls
#print axioms drop_lower
#print axioms drop_separates
end Cut
end AxiomBackend
