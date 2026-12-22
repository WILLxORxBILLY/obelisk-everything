import ObeliskCore_NumberFree

/-!
# Positional_Layers0to2  (Tier 3, working file, not part of any floor)

Lean 4.36.0, core only (`Init`), plus ONE import: the locked number-free floor
`ObeliskCore_NumberFree.lean`, unchanged. Every statement below is about the floor's own
`Cell4` and `Levels`. Nothing here edits the floor. Build with `sh check.sh` in this folder.

No numbers. No distance. No probability. No measure. No `sorry`. `propext` at most.

  Layer 0  The logic of one reply. The cell is Belnap's four values. The floor has the
           information order, its join, the mirror and a product. It does NOT have the
           information meet, the truth order, or conflation. They are defined here and
           the two-order structure is checked.
  Layer 1  Order as the only geometry. `rails` is a cell-valued reading of a pair.
           Reflexivity is the unit law. Transitivity is the triangle law. Antisymmetry is
           "`both` means the same place". The plane of pairs, the mirror, the two setpoints.
  Layer 2  Topology with no metric. Up-open and down-open sets of one order. The two rails
           are the two specialization orders. Interior, closure, and where the two fields
           and the boundary sit.

Three things are DEFINITIONS chosen here, not results: `plane` (the orientation of the plane
of pairs, first coordinate up and second coordinate down), `UpOpen` as "open", and the name
`exteriorField` for the pairs whose forward rail holds.
-/

namespace Positional
open ObeliskCore

local macro "bash1" x:ident : tactic =>
  `(tactic| (obtain ⟨a, b⟩ := $x:ident
             cases a <;> cases b <;> decide))

local macro "bash2" x:ident y:ident : tactic =>
  `(tactic| (obtain ⟨a, b⟩ := $x:ident
             obtain ⟨c, d⟩ := $y:ident
             cases a <;> cases b <;> cases c <;> cases d <;> decide))

local macro "bash3" x:ident y:ident z:ident : tactic =>
  `(tactic| (obtain ⟨a, b⟩ := $x:ident
             obtain ⟨c, d⟩ := $y:ident
             obtain ⟨e, f⟩ := $z:ident
             cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> decide))

/-! ### Two small facts about yes/no answers -/

theorem and_true_iff {a b : Bool} : (a && b) = true ↔ a = true ∧ b = true := by
  cases a <;> cases b <;> decide

theorem bool_ext {a b : Bool} (h₁ : a = true → b = true) (h₂ : b = true → a = true) : a = b := by
  cases a with
  | false =>
    cases b with
    | false => rfl
    | true => exact h₂ rfl
  | true => exact (h₁ rfl).symm

/-! ## Layer 0. The logic of one reply -/

namespace Cell

/-- CONSENSUS. The meet of the information order: keep a rail only when both have it.
The floor does not define this. -/
def meetK (x y : Cell4) : Cell4 := ⟨x.pos && y.pos, x.neg && y.neg⟩

/-- CONFLATION. Exchanges `neither` and `both`, fixes the two units. Not in the floor. -/
def conflate (x : Cell4) : Cell4 := ⟨!x.neg, !x.pos⟩

/-- Truth join: more `is`, less `isNot`. Not in the floor. -/
def orT (x y : Cell4) : Cell4 := ⟨x.pos || y.pos, x.neg && y.neg⟩

/-- Truth meet. Not in the floor. -/
def andT (x y : Cell4) : Cell4 := ⟨x.pos && y.pos, x.neg || y.neg⟩

/-- The truth order. Not in the floor. -/
def leT (x y : Cell4) : Prop := orT x y = y
instance (x y : Cell4) : Decidable (leT x y) := inferInstanceAs (Decidable (orT x y = y))

/-! ### The two orders, rail by rail -/

/-- The floor's order of merge is the information order: each rail may only switch on. -/
theorem le_iff_rails (x y : Cell4) :
    Cell4.le x y ↔ (x.pos = true → y.pos = true) ∧ (x.neg = true → y.neg = true) := by
  bash2 x y

/-- The truth order: the `is` rail may switch on, the `isNot` rail may switch off. -/
theorem leT_iff_rails (x y : Cell4) :
    leT x y ↔ (x.pos = true → y.pos = true) ∧ (y.neg = true → x.neg = true) := by
  bash2 x y

/-- The floor's merge is the least upper bound in the information order. -/
theorem add_lub (x y z : Cell4) :
    Cell4.le (Cell4.add x y) z ↔ Cell4.le x z ∧ Cell4.le y z := by bash3 x y z

/-- Consensus is the greatest lower bound in the information order. -/
theorem meetK_glb (x y z : Cell4) :
    Cell4.le z (meetK x y) ↔ Cell4.le z x ∧ Cell4.le z y := by bash3 x y z

theorem leT_refl (x : Cell4) : leT x x := by bash1 x

theorem leT_trans (x y z : Cell4) (h₁ : leT x y) (h₂ : leT y z) : leT x z := by
  revert h₁ h₂
  bash3 x y z

theorem leT_antisymm (x y : Cell4) (h₁ : leT x y) (h₂ : leT y x) : x = y := by
  revert h₁ h₂
  bash2 x y

theorem orT_lub (x y z : Cell4) : leT (orT x y) z ↔ leT x z ∧ leT y z := by bash3 x y z

theorem andT_glb (x y z : Cell4) : leT z (andT x y) ↔ leT z x ∧ leT z y := by bash3 x y z

/-! ### The two orders respect each other (the four values are an interlaced bilattice) -/

theorem add_mono_leT (x y z : Cell4) (h : leT x y) : leT (Cell4.add x z) (Cell4.add y z) := by
  revert h
  bash3 x y z

theorem meetK_mono_leT (x y z : Cell4) (h : leT x y) : leT (meetK x z) (meetK y z) := by
  revert h
  bash3 x y z

theorem orT_mono_le (x y z : Cell4) (h : Cell4.le x y) : Cell4.le (orT x z) (orT y z) := by
  revert h
  bash3 x y z

theorem andT_mono_le (x y z : Cell4) (h : Cell4.le x y) : Cell4.le (andT x z) (andT y z) := by
  revert h
  bash3 x y z

theorem meetK_add_distrib (x y z : Cell4) :
    meetK x (Cell4.add y z) = Cell4.add (meetK x y) (meetK x z) := by bash3 x y z

theorem andT_orT_distrib (x y z : Cell4) :
    andT x (orT y z) = orT (andT x y) (andT x z) := by bash3 x y z

/-! ### The mirror and the conflation -/

/-- The floor's mirror keeps the information order. -/
theorem mirror_le_iff (x y : Cell4) :
    Cell4.le (Cell4.mirror x) (Cell4.mirror y) ↔ Cell4.le x y := by bash2 x y

/-- The floor's mirror REVERSES the truth order. It is Belnap's negation. -/
theorem mirror_leT_iff (x y : Cell4) :
    leT (Cell4.mirror x) (Cell4.mirror y) ↔ leT y x := by bash2 x y

theorem conflate_conflate (x : Cell4) : conflate (conflate x) = x := by bash1 x

/-- Conflation reverses the information order and keeps the truth order. -/
theorem conflate_le_iff (x y : Cell4) :
    Cell4.le (conflate x) (conflate y) ↔ Cell4.le y x := by bash2 x y

theorem conflate_leT_iff (x y : Cell4) : leT (conflate x) (conflate y) ↔ leT x y := by
  bash2 x y

theorem mirror_conflate_comm (x : Cell4) :
    Cell4.mirror (conflate x) = conflate (Cell4.mirror x) := by bash1 x

/-- The mirror fixes exactly `neither` and `both`. -/
theorem mirror_fixed_iff (x : Cell4) :
    Cell4.mirror x = x ↔ x = Cell4.neither ∨ x = Cell4.both := by bash1 x

/-- Conflation fixes exactly the two units. -/
theorem conflate_fixed_iff (x : Cell4) : conflate x = x ↔ Cell4.Pure x := by bash1 x

/-- Conflation exchanges `both` and `neither`. Read on a cut: closed fields (the boundary is in
both) against open fields (the boundary is in neither). -/
theorem conflate_both_iff (x : Cell4) : conflate x = Cell4.both ↔ x = Cell4.neither := by
  bash1 x

theorem conflate_neither_iff (x : Cell4) : conflate x = Cell4.neither ↔ x = Cell4.both := by
  bash1 x

/-! ### The truth order is an orientation -/

/-- Information does not rank the two units. -/
theorem units_unranked_by_information :
    ¬ Cell4.le Cell4.is Cell4.isNot ∧ ¬ Cell4.le Cell4.isNot Cell4.is := by decide

/-- Truth ranks them. -/
theorem units_ranked_by_truth : leT Cell4.isNot Cell4.is ∧ ¬ leT Cell4.is Cell4.isNot := by
  decide

/-- NO JUDGE WITHOUT AN ORIENTATION. Any relation on the cell that the mirror respects, and in
which two different values are never each below the other, leaves `is` and `isNot` unranked.
So ranking the two units is the same act as breaking the mirror. -/
theorem mirror_invariant_cannot_rank_units (R : Cell4 → Cell4 → Prop)
    (hinv : ∀ x y, R (Cell4.mirror x) (Cell4.mirror y) ↔ R x y)
    (hanti : ∀ x y, R x y → R y x → x = y) :
    ¬ R Cell4.is Cell4.isNot ∧ ¬ R Cell4.isNot Cell4.is := by
  have e : R Cell4.is Cell4.isNot ↔ R Cell4.isNot Cell4.is := hinv Cell4.isNot Cell4.is
  have ne : Cell4.is ≠ Cell4.isNot := by decide
  exact ⟨fun h => ne (hanti _ _ h (e.mp h)), fun h => ne (hanti _ _ (e.mpr h) h)⟩

/-! ### The floor's product is not one of Belnap's connectives -/

/-- Belnap's "if and only if", built from the truth operations and the mirror. -/
def iffT (x y : Cell4) : Cell4 := orT (andT x y) (andT (Cell4.mirror x) (Cell4.mirror y))

/-- The floor's product and Belnap's biconditional agree everywhere except on the one pair
`neither`, `both`. There the product says `neither` and the biconditional says `isNot`. -/
theorem mul_eq_iffT_iff (x y : Cell4) :
    Cell4.mul x y = iffT x y ↔
      ¬ ((x = Cell4.neither ∧ y = Cell4.both) ∨ (x = Cell4.both ∧ y = Cell4.neither)) := by
  bash2 x y

/-- "Not empty": some rail is on. -/
def some (x : Cell4) : Bool := x.pos || x.neg

/-- WHAT THE PRODUCT ASKS. Rail one: do `x` and `y` share a rail. Rail two: do `x` and the
mirror of `y` share a rail. So the product is built from consensus, the mirror and
"not empty". -/
theorem mul_eq_overlap (x y : Cell4) :
    Cell4.mul x y = ⟨some (meetK x y), some (meetK x (Cell4.mirror y))⟩ := by bash2 x y

end Cell

/-! ## Layer 1. Order as the only geometry -/

/-- The first extra axiom. -/
def Trans (Λ : Levels) : Prop :=
  ∀ x y z, Λ.le x y = true → Λ.le y z = true → Λ.le x z = true

/-- The second. -/
def Antisymm (Λ : Levels) : Prop := ∀ x y, Λ.le x y = true → Λ.le y x = true → x = y

/-- A chain: any two levels compare. -/
def Total (Λ : Levels) : Prop := ∀ x y, Λ.le x y = true ∨ Λ.le y x = true

/-- UNIT LAW. This is all that reflexivity says. In the floor: `Levels.rails_diag`. -/
theorem unit_law (Λ : Levels) (x : Λ.P) : Cell4.le Cell4.both (Λ.rails x x) := by
  rw [Λ.rails_diag]
  exact Cell4.le_refl _

/-- TRIANGLE LAW. Transitivity is exactly: the consensus of two readings along a path is below
the direct reading. The consensus is the operation the floor lacks. -/
theorem triangle_iff_trans (Λ : Levels) :
    Trans Λ ↔
      ∀ x y z, Cell4.le (Cell.meetK (Λ.rails x y) (Λ.rails y z)) (Λ.rails x z) := by
  constructor
  · intro ht x y z
    rw [Cell.le_iff_rails]
    constructor
    · intro h
      have h' : (Λ.le x y && Λ.le y z) = true := h
      exact ht x y z (and_true_iff.mp h').1 (and_true_iff.mp h').2
    · intro h
      have h' : (Λ.le y x && Λ.le z y) = true := h
      exact ht z y x (and_true_iff.mp h').2 (and_true_iff.mp h').1
  · intro h x y z hxy hyz
    have h1 := ((Cell.le_iff_rails _ _).mp (h x y z)).1
    have h2 : (Λ.le x y && Λ.le y z) = true := and_true_iff.mpr ⟨hxy, hyz⟩
    exact h1 h2

/-- From a reading `both`, the two comparisons. -/
theorem both_le (Λ : Levels) {x y : Λ.P} (h : Λ.rails x y = Cell4.both) :
    Λ.le x y = true ∧ Λ.le y x = true :=
  ⟨congrArg Cell4.pos h, congrArg Cell4.neg h⟩

/-- Antisymmetry is exactly: `both` is read only on the diagonal. -/
theorem antisymm_iff_both_same (Λ : Levels) :
    Antisymm Λ ↔ ∀ x y, Λ.rails x y = Cell4.both → x = y := by
  constructor
  · intro ha x y h
    exact ha x y (both_le Λ h).1 (both_le Λ h).2
  · intro h x y hxy hyx
    apply h x y
    show (⟨Λ.le x y, Λ.le y x⟩ : Cell4) = ⟨true, true⟩
    rw [hxy, hyx]

/-- With antisymmetry, `both` means the same place, and only that. -/
theorem rails_both_iff (Λ : Levels) (ha : Antisymm Λ) (x y : Λ.P) :
    Λ.rails x y = Cell4.both ↔ x = y := by
  constructor
  · exact (antisymm_iff_both_same Λ).mp ha x y
  · intro h
    subst h
    exact Λ.rails_diag x

/-- A chain is exactly an order in which `neither` is never read. -/
theorem total_iff_never_neither (Λ : Levels) :
    Total Λ ↔ ∀ x y, Λ.rails x y ≠ Cell4.neither := by
  constructor
  · intro ht x y h
    have hn := (Λ.rails_neither_iff x y).mp h
    cases ht x y with
    | inl h1 => rw [hn.1] at h1; cases h1
    | inr h1 => rw [hn.2] at h1; cases h1
  · intro h x y
    cases hxy : Λ.le x y with
    | true => exact Or.inl rfl
    | false =>
      cases hyx : Λ.le y x with
      | true => exact Or.inr rfl
      | false => exact False.elim (h x y ((Λ.rails_neither_iff x y).mpr ⟨hxy, hyx⟩))

/-- SAME PLACE WITHOUT ANTISYMMETRY. If two levels read `both`, every third level reads the
same against each of them. Uses transitivity only. -/
theorem both_indiscernible (Λ : Levels) (ht : Trans Λ) {x y : Λ.P}
    (h : Λ.rails x y = Cell4.both) (z : Λ.P) : Λ.rails x z = Λ.rails y z := by
  obtain ⟨hxy, hyx⟩ := both_le Λ h
  have e1 : Λ.le x z = Λ.le y z := bool_ext (fun h1 => ht y x z hyx h1) (fun h1 => ht x y z hxy h1)
  have e2 : Λ.le z x = Λ.le z y := bool_ext (fun h1 => ht z x y h1 hxy) (fun h1 => ht z y x h1 hyx)
  show (⟨Λ.le x z, Λ.le z x⟩ : Cell4) = ⟨Λ.le y z, Λ.le z y⟩
  rw [e1, e2]

/-- One line of the composition table: strictly below, then strictly below, is strictly below. -/
theorem is_then_is (Λ : Levels) (ht : Trans Λ) {x y z : Λ.P}
    (h₁ : Λ.rails x y = Cell4.is) (h₂ : Λ.rails y z = Cell4.is) : Λ.rails x z = Cell4.is := by
  have hxy : Λ.le x y = true := congrArg Cell4.pos h₁
  have hyx : Λ.le y x = false := congrArg Cell4.neg h₁
  have hyz : Λ.le y z = true := congrArg Cell4.pos h₂
  have hxz : Λ.le x z = true := ht x y z hxy hyz
  have hzx : Λ.le z x = false := by
    cases h : Λ.le z x with
    | false => rfl
    | true =>
      have := ht y z x hyz h
      rw [hyx] at this
      cases this
  show (⟨Λ.le x z, Λ.le z x⟩ : Cell4) = ⟨true, false⟩
  rw [hxz, hzx]

/-- Down then up is not constrained by the triangle law: in the fork it reads `neither`. -/
theorem down_then_up_can_be_neither :
    forkLevels.rails .l .bot = Cell4.isNot ∧ forkLevels.rails .bot .r = Cell4.is ∧
      forkLevels.rails .l .r = Cell4.neither := ⟨rfl, rfl, rfl⟩

/-! ### A cell-valued reading with a mirror law is the same data as a yes/no comparison -/

/-- Build levels from a reading `d` that reads `both` on the diagonal. -/
def ofReading {P : Type} (d : P → P → Cell4) (hr : ∀ x, d x x = Cell4.both) : Levels where
  P := P
  le := fun x y => (d x y).pos
  refl := by
    intro a
    rw [hr]
    rfl

/-- If exchanging the two arguments is the mirror, the reading IS `rails`. -/
theorem ofReading_rails {P : Type} (d : P → P → Cell4) (hr : ∀ x, d x x = Cell4.both)
    (hd : ∀ x y, d y x = Cell4.mirror (d x y)) (x y : P) :
    (ofReading d hr).rails x y = d x y := by
  have h := hd x y
  rw [Cell4.mirror_rails] at h
  show (⟨(d x y).pos, (d y x).pos⟩ : Cell4) = d x y
  rw [h]

/-! ### The plane of pairs, the mirror, and the two setpoints -/

/-- The plane of pairs of levels. CHOSEN orientation: up in the first level, down in the
second. -/
def plane (Λ : Levels) : Levels where
  P := Λ.P × Λ.P
  le := fun p q => Λ.le p.1 q.1 && Λ.le q.2 p.2
  refl := by
    intro p
    show (Λ.le p.1 p.1 && Λ.le p.2 p.2) = true
    rw [Λ.refl, Λ.refl]
    rfl

/-- The mirror of the plane: exchange the two levels. -/
def swap {α : Type} (p : α × α) : α × α := (p.2, p.1)

/-- The two setpoints of a pair: the diagonal point at its first level, and at its second. -/
def setX {α : Type} (p : α × α) : α × α := (p.1, p.1)
def setY {α : Type} (p : α × α) : α × α := (p.2, p.2)

theorem plane_le (Λ : Levels) (p q : Λ.P × Λ.P) :
    (plane Λ).le p q = true ↔ Λ.le p.1 q.1 = true ∧ Λ.le q.2 p.2 = true :=
  and_true_iff

theorem plane_trans (Λ : Levels) (ht : Trans Λ) : Trans (plane Λ) := by
  intro p q r h₁ h₂
  have a := (plane_le Λ p q).mp h₁
  have b := (plane_le Λ q r).mp h₂
  exact (plane_le Λ p r).mpr ⟨ht _ _ _ a.1 b.1, ht _ _ _ b.2 a.2⟩

/-- The mirror reverses the order of the plane. -/
theorem swap_reverses (Λ : Levels) (p q : Λ.P × Λ.P) :
    (plane Λ).le (swap p) (swap q) = (plane Λ).le q p := by
  show (Λ.le p.2 q.2 && Λ.le q.1 p.1) = (Λ.le q.1 p.1 && Λ.le p.2 q.2)
  cases Λ.le p.2 q.2 <;> cases Λ.le q.1 p.1 <;> rfl

theorem swap_swap {α : Type} (p : α × α) : swap (swap p) = p := rfl

/-- A PROBE IS A COMPARISON WITH THE MIRROR IMAGE. The cell of a pair of levels is the reading,
in the plane, of the pair against its own mirror image. -/
theorem probe_is_mirror_comparison (Λ : Levels) (p : Λ.P × Λ.P) :
    (plane Λ).rails p (swap p) = Λ.rails p.1 p.2 := by
  show (⟨Λ.le p.1 p.2 && Λ.le p.1 p.2, Λ.le p.2 p.1 && Λ.le p.2 p.1⟩ : Cell4) =
    ⟨Λ.le p.1 p.2, Λ.le p.2 p.1⟩
  rw [Bool.and_self, Bool.and_self]

/-- The same cell is read against either setpoint. Three probes, one answer. -/
theorem probe_is_setpoint_comparison (Λ : Levels) (p : Λ.P × Λ.P) :
    (plane Λ).rails p (setX p) = Λ.rails p.1 p.2 ∧
      (plane Λ).rails p (setY p) = Λ.rails p.1 p.2 := by
  constructor
  · show (⟨Λ.le p.1 p.1 && Λ.le p.1 p.2, Λ.le p.1 p.1 && Λ.le p.2 p.1⟩ : Cell4) =
      ⟨Λ.le p.1 p.2, Λ.le p.2 p.1⟩
    rw [Λ.refl, Bool.true_and, Bool.true_and]
  · show (⟨Λ.le p.1 p.2 && Λ.le p.2 p.2, Λ.le p.2 p.1 && Λ.le p.2 p.2⟩ : Cell4) =
      ⟨Λ.le p.1 p.2, Λ.le p.2 p.1⟩
    rw [Λ.refl, Bool.and_true, Bool.and_true]

/-- REST. A pair is its own mirror image exactly when its two levels are one level. -/
theorem swap_fixed_iff {α : Type} (p : α × α) : swap p = p ↔ p.1 = p.2 := by
  obtain ⟨x, y⟩ := p
  constructor
  · intro h
    exact (congrArg Prod.fst h).symm
  · intro h
    have h' : x = y := h
    subst h'
    rfl

/-- The pairs whose forward rail holds. NAMED the exterior field here (boundary included). -/
def exteriorField (Λ : Levels) (p : Λ.P × Λ.P) : Prop := Λ.le p.1 p.2 = true

/-- The pairs whose backward rail holds (boundary included). -/
def interiorField (Λ : Levels) (p : Λ.P × Λ.P) : Prop := Λ.le p.2 p.1 = true

/-- A pair is in the exterior field exactly when it is below its own mirror image. -/
theorem exterior_iff_below_mirror (Λ : Levels) (p : Λ.P × Λ.P) :
    (plane Λ).le p (swap p) = true ↔ exteriorField Λ p := by
  constructor
  · intro h
    exact ((plane_le Λ p (swap p)).mp h).1
  · intro h
    exact (plane_le Λ p (swap p)).mpr ⟨h, h⟩

/-- An exterior pair is below both of its setpoints. -/
theorem exterior_below_setpoints (Λ : Levels) (p : Λ.P × Λ.P) (h : exteriorField Λ p) :
    (plane Λ).le p (setX p) = true ∧ (plane Λ).le p (setY p) = true :=
  ⟨(plane_le Λ p (setX p)).mpr ⟨Λ.refl _, h⟩, (plane_le Λ p (setY p)).mpr ⟨h, Λ.refl _⟩⟩

/-- THE BOUNDARY IS THE TOP OF THE EXTERIOR FIELD. An exterior pair that is above a diagonal
point is also below it. -/
theorem boundary_maximal_in_exterior (Λ : Levels) (ht : Trans Λ) (a : Λ.P) (q : Λ.P × Λ.P)
    (hq : exteriorField Λ q) (h : (plane Λ).le (a, a) q = true) :
    (plane Λ).le q (a, a) = true := by
  have h' := (plane_le Λ (a, a) q).mp h
  exact (plane_le Λ q (a, a)).mpr ⟨ht _ _ _ hq h'.2, ht _ _ _ h'.1 hq⟩

/-- On the boundary the plane order sees only sameness: two diagonal points compare in the
plane exactly when their levels read `both`. -/
theorem diagonal_le_iff (Λ : Levels) (a b : Λ.P) :
    (plane Λ).le (a, a) (b, b) = true ↔ Λ.rails a b = Cell4.both := by
  constructor
  · intro h
    have h' := (plane_le Λ (a, a) (b, b)).mp h
    show (⟨Λ.le a b, Λ.le b a⟩ : Cell4) = ⟨true, true⟩
    rw [h'.1, h'.2]
  · intro h
    exact (plane_le Λ (a, a) (b, b)).mpr (both_le Λ h)

/-! ## Layer 2. Topology with no metric -/

/-- Open upward: once true, true at everything above. -/
def UpOpen (Λ : Levels) (U : Λ.P → Prop) : Prop := ∀ x y, Λ.le x y = true → U x → U y

/-- Open downward: once true, true at everything below. -/
def DownOpen (Λ : Levels) (U : Λ.P → Prop) : Prop := ∀ x y, Λ.le x y = true → U y → U x

/-- The same levels with the comparison turned round. -/
def op (Λ : Levels) : Levels where
  P := Λ.P
  le := fun x y => Λ.le y x
  refl := Λ.refl

theorem upOpen_univ (Λ : Levels) : UpOpen Λ (fun _ => True) := fun _ _ _ _ => trivial

theorem upOpen_empty (Λ : Levels) : UpOpen Λ (fun _ => False) := fun _ _ _ h => h

theorem upOpen_inter (Λ : Levels) {U V : Λ.P → Prop} (hU : UpOpen Λ U) (hV : UpOpen Λ V) :
    UpOpen Λ (fun x => U x ∧ V x) := fun x y h hx => ⟨hU x y h hx.1, hV x y h hx.2⟩

/-- Any union of open sets is open. -/
theorem upOpen_iUnion (Λ : Levels) {ι : Type} (F : ι → Λ.P → Prop)
    (hF : ∀ i, UpOpen Λ (F i)) : UpOpen Λ (fun x => ∃ i, F i x) :=
  fun x y h ⟨i, hx⟩ => ⟨i, hF i x y h hx⟩

/-- ANY intersection of open sets is open. This is what makes the space an Alexandrov space:
there is a smallest open set around each point. -/
theorem upOpen_iInter (Λ : Levels) {ι : Type} (F : ι → Λ.P → Prop)
    (hF : ∀ i, UpOpen Λ (F i)) : UpOpen Λ (fun x => ∀ i, F i x) :=
  fun x y h hx i => hF i x y h (hx i)

/-- The complement of an up-open set is down-open. Closed for one rail is open for the other. -/
theorem upOpen_compl (Λ : Levels) {U : Λ.P → Prop} (hU : UpOpen Λ U) :
    DownOpen Λ (fun x => ¬ U x) := fun x y h hy hx => hy (hU x y h hx)

theorem downOpen_compl (Λ : Levels) {U : Λ.P → Prop} (hU : DownOpen Λ U) :
    UpOpen Λ (fun x => ¬ U x) := fun x y h hx hy => hx (hU x y h hy)

/-- Turning the comparison round exchanges the two topologies. -/
theorem upOpen_op (Λ : Levels) (U : Λ.P → Prop) : UpOpen (op Λ) U ↔ DownOpen Λ U :=
  ⟨fun h x y hxy hy => h y x hxy hy, fun h x y hyx hx => h y x hyx hx⟩

/-- And it is the mirror on the cell. -/
theorem rails_op (Λ : Levels) (x y : Λ.P) :
    (op Λ).rails x y = Cell4.mirror (Λ.rails x y) := by
  rw [Cell4.mirror_rails]
  rfl

/-- The levels above `a`. -/
def up (Λ : Levels) (a : Λ.P) : Λ.P → Prop := fun y => Λ.le a y = true

/-- The levels below `a`. -/
def down (Λ : Levels) (a : Λ.P) : Λ.P → Prop := fun y => Λ.le y a = true

theorem up_upOpen (Λ : Levels) (ht : Trans Λ) (a : Λ.P) : UpOpen Λ (up Λ a) :=
  fun x y h hx => ht a x y hx h

theorem down_downOpen (Λ : Levels) (ht : Trans Λ) (a : Λ.P) : DownOpen Λ (down Λ a) :=
  fun x y h hy => ht x y a h hy

/-- `up a` is the smallest up-open set that holds at `a`. -/
theorem up_smallest (Λ : Levels) (a : Λ.P) {U : Λ.P → Prop} (hU : UpOpen Λ U) (ha : U a) :
    ∀ y, up Λ a y → U y := fun y hy => hU a y hy ha

/-- THE FORWARD RAIL IS A SPECIALIZATION ORDER. `x` is below `y` exactly when `y` has every
up-open property that `x` has. -/
theorem le_iff_upOpen (Λ : Levels) (ht : Trans Λ) (x y : Λ.P) :
    Λ.le x y = true ↔ ∀ U, UpOpen Λ U → U x → U y :=
  ⟨fun h _ hU hx => hU x y h hx, fun h => h (up Λ x) (up_upOpen Λ ht x) (Λ.refl x)⟩

/-- THE BACKWARD RAIL IS THE OTHER ONE. -/
theorem ge_iff_downOpen (Λ : Levels) (ht : Trans Λ) (x y : Λ.P) :
    Λ.le y x = true ↔ ∀ U, DownOpen Λ U → U x → U y :=
  ⟨fun h _ hU hx => hU y x h hx, fun h => h (down Λ x) (down_downOpen Λ ht x) (Λ.refl x)⟩

/-- ONE TOPOLOGY IS ONE RAIL. The cell of a pair is the pair of answers of two topologies. -/
theorem rails_two_topologies (Λ : Levels) (ht : Trans Λ) (x y : Λ.P) :
    ((Λ.rails x y).pos = true ↔ ∀ U, UpOpen Λ U → U x → U y) ∧
    ((Λ.rails x y).neg = true ↔ ∀ U, DownOpen Λ U → U x → U y) :=
  ⟨le_iff_upOpen Λ ht x y, ge_iff_downOpen Λ ht x y⟩

/-- NO TOPOLOGY WITHOUT TRANSITIVITY. If the comparison is "inherits every property of some
family of sets", whatever the family, then it is transitive. -/
theorem specialization_is_transitive (Λ : Levels) (O : (Λ.P → Prop) → Prop)
    (h : ∀ x y, Λ.le x y = true ↔ ∀ U, O U → U x → U y) : Trans Λ :=
  fun x y z hxy hyz =>
    (h x z).mpr (fun U hU hx => (h y z).mp hyz U hU ((h x y).mp hxy U hU hx))

/-- Two levels that no up-open set tells apart are exactly two levels that read `both`. -/
theorem indiscernible_iff_both (Λ : Levels) (ht : Trans Λ) (x y : Λ.P) :
    (∀ U, UpOpen Λ U → (U x ↔ U y)) ↔ Λ.rails x y = Cell4.both := by
  constructor
  · intro h
    have hxy : Λ.le x y = true := (le_iff_upOpen Λ ht x y).mpr (fun U hU hx => (h U hU).mp hx)
    have hyx : Λ.le y x = true := (le_iff_upOpen Λ ht y x).mpr (fun U hU hy => (h U hU).mpr hy)
    show (⟨Λ.le x y, Λ.le y x⟩ : Cell4) = ⟨true, true⟩
    rw [hxy, hyx]
  · intro h U hU
    exact ⟨hU x y (both_le Λ h).1, hU y x (both_le Λ h).2⟩

/-! ### Interior and closure -/

/-- The interior of a set: the points all of whose upper levels are in it. -/
def interior (Λ : Levels) (S : Λ.P → Prop) : Λ.P → Prop :=
  fun x => ∀ y, Λ.le x y = true → S y

/-- The closure of a set: the points below some point of it. -/
def closure (Λ : Levels) (S : Λ.P → Prop) : Λ.P → Prop :=
  fun x => ∃ y, Λ.le x y = true ∧ S y

theorem interior_sub (Λ : Levels) (S : Λ.P → Prop) (x : Λ.P) (h : interior Λ S x) : S x :=
  h x (Λ.refl x)

theorem interior_upOpen (Λ : Levels) (ht : Trans Λ) (S : Λ.P → Prop) :
    UpOpen Λ (interior Λ S) := fun x y h hx z hz => hx z (ht x y z h hz)

theorem interior_largest (Λ : Levels) (S : Λ.P → Prop) {U : Λ.P → Prop} (hU : UpOpen Λ U)
    (hsub : ∀ x, U x → S x) (x : Λ.P) (hx : U x) : interior Λ S x :=
  fun y hy => hsub y (hU x y hy hx)

theorem sub_closure (Λ : Levels) (S : Λ.P → Prop) (x : Λ.P) (h : S x) : closure Λ S x :=
  ⟨x, Λ.refl x, h⟩

theorem closure_downOpen (Λ : Levels) (ht : Trans Λ) (S : Λ.P → Prop) :
    DownOpen Λ (closure Λ S) := fun x y h ⟨z, hz, hS⟩ => ⟨z, ht x y z h hz, hS⟩

theorem closure_smallest (Λ : Levels) (S : Λ.P → Prop) {C : Λ.P → Prop} (hC : DownOpen Λ C)
    (hsub : ∀ x, S x → C x) (x : Λ.P) (hx : closure Λ S x) : C x := by
  obtain ⟨y, hy, hS⟩ := hx
  exact hC x y hy (hsub y hS)

/-- The closure of one point is everything below it. -/
theorem closure_point (Λ : Levels) (a x : Λ.P) :
    closure Λ (fun y => y = a) x ↔ Λ.le x a = true := by
  constructor
  · intro ⟨y, hy, he⟩
    rw [he] at hy
    exact hy
  · intro h
    exact ⟨a, h, rfl⟩

/-- THE FOUR VALUES AS TWO MEMBERSHIPS. Against a reference level `a`: the forward rail says
"in the closure of `a`", the backward rail says "in the smallest open set around `a`". -/
theorem four_values_two_memberships (Λ : Levels) (a x : Λ.P) :
    ((Λ.rails x a).pos = true ↔ closure Λ (fun y => y = a) x) ∧
    ((Λ.rails x a).neg = true ↔ up Λ a x) :=
  ⟨(closure_point Λ a x).symm, Iff.rfl⟩

/-! ### What a chain cannot do, and what a bottom point does -/

/-- On a chain, two inhabited open sets always overlap. Two separate open regions need a fork. -/
theorem chain_opens_overlap (Λ : Levels) (htot : Total Λ) {U V : Λ.P → Prop}
    (hU : UpOpen Λ U) (hV : UpOpen Λ V) {x y : Λ.P} (hx : U x) (hy : V y) :
    ∃ z, U z ∧ V z := by
  cases htot x y with
  | inl h => exact ⟨y, hU x y h hx, hy⟩
  | inr h => exact ⟨x, hx, hV y x h hy⟩

def atL : Fork → Prop
  | .l => True
  | _ => False

def atR : Fork → Prop
  | .r => True
  | _ => False

/-- In the fork, the two tips are separated by open sets. -/
theorem fork_separates :
    UpOpen forkLevels atL ∧ UpOpen forkLevels atR ∧ atL .l ∧ atR .r ∧
      ∀ z, ¬ (atL z ∧ atR z) := by
  refine ⟨?_, ?_, trivial, trivial, ?_⟩
  · intro x y h hx
    cases x <;> cases y <;> first | exact hx | trivial | cases h
  · intro x y h hx
    cases x <;> cases y <;> first | exact hx | trivial | cases h
  · intro z hz
    cases z
    · exact hz.1
    · exact hz.2
    · exact hz.1

/-- THE APEX IS THE CLOSED POINT. In a cone, every inhabited closed set contains the bottom
point. -/
theorem apex_in_every_closed (Λ : ConeLevels) {C : Λ.P → Prop} (hC : DownOpen Λ.toLevels C)
    {x : Λ.P} (hx : C x) : C Λ.pt := hC Λ.pt x (Λ.bot x) hx

/-- And the only open set around the bottom point is everything. -/
theorem apex_only_nbhd (Λ : ConeLevels) {U : Λ.P → Prop} (hU : UpOpen Λ.toLevels U)
    (h : U Λ.pt) (x : Λ.P) : U x := hU Λ.pt x (Λ.bot x) h

/-! ### Where the two fields and the boundary sit -/

/-- ORIENTATION AGAIN. With transitivity, `rails` rises in the TRUTH order when the first level
goes down and the second goes up. -/
theorem rails_monotone_truth (Λ : Levels) (ht : Trans Λ) {x x' y y' : Λ.P}
    (hx : Λ.le x' x = true) (hy : Λ.le y y' = true) :
    Cell.leT (Λ.rails x y) (Λ.rails x' y') := by
  rw [Cell.leT_iff_rails]
  constructor
  · intro h
    have h' : Λ.le x y = true := h
    exact ht _ _ _ (ht _ _ _ hx h') hy
  · intro h
    have h' : Λ.le y' x' = true := h
    exact ht _ _ _ (ht _ _ _ hy h') hx

/-- The exterior field (boundary included) is closed in the plane. -/
theorem exteriorField_closed (Λ : Levels) (ht : Trans Λ) :
    DownOpen (plane Λ) (exteriorField Λ) := by
  intro p q h hq
  have h' := (plane_le Λ p q).mp h
  exact ht _ _ _ (ht _ _ _ h'.1 hq) h'.2

/-- The interior field (boundary included) is open in the plane. -/
theorem interiorField_open (Λ : Levels) (ht : Trans Λ) :
    UpOpen (plane Λ) (interiorField Λ) := by
  intro p q h hp
  have h' := (plane_le Λ p q).mp h
  exact ht _ _ _ (ht _ _ _ h'.2 hp) h'.1

/-- The strict interior, the complement of the exterior field, is open. -/
theorem strictInterior_open (Λ : Levels) (ht : Trans Λ) :
    UpOpen (plane Λ) (fun p => ¬ exteriorField Λ p) :=
  downOpen_compl (plane Λ) (exteriorField_closed Λ ht)

/-- The mirror exchanges the two fields. -/
theorem swap_exchanges_fields (Λ : Levels) (p : Λ.P × Λ.P) :
    exteriorField Λ (swap p) ↔ interiorField Λ p := Iff.rfl

/-- NO OPEN SET SEPARATES AN EXTERIOR PAIR FROM ITS MIRROR IMAGE. Every up-open fact that
holds at an exterior pair holds at its mirror image too. -/
theorem open_facts_cross_the_boundary (Λ : Levels) {U : Λ.P × Λ.P → Prop}
    (hU : UpOpen (plane Λ) U) (p : Λ.P × Λ.P) (hp : exteriorField Λ p) (h : U p) :
    U (swap p) :=
  hU p (swap p) ((exterior_iff_below_mirror Λ p).mpr hp) h

/-- THE FRONTIER OF THE STRICT INTERIOR IS THE WHOLE STRICT EXTERIOR, not only the diagonal.
Every strictly exterior pair is in the closure of the strict interior. -/
theorem strict_exterior_in_closure_of_strict_interior (Λ : Levels) (p : Λ.P × Λ.P)
    (hp : exteriorField Λ p) (hs : Λ.le p.2 p.1 = false) :
    closure (plane Λ) (fun q => ¬ exteriorField Λ q) p := by
  refine ⟨swap p, (exterior_iff_below_mirror Λ p).mpr hp, ?_⟩
  intro h
  have h' : Λ.le p.2 p.1 = true := h
  rw [hs] at h'
  cases h'

end Positional

/-! ## Axioms of the headline results -/

#print axioms Positional.Cell.le_iff_rails
#print axioms Positional.Cell.meetK_glb
#print axioms Positional.Cell.mirror_leT_iff
#print axioms Positional.Cell.mirror_invariant_cannot_rank_units
#print axioms Positional.Cell.mul_eq_iffT_iff
#print axioms Positional.Cell.mul_eq_overlap
#print axioms Positional.triangle_iff_trans
#print axioms Positional.antisymm_iff_both_same
#print axioms Positional.total_iff_never_neither
#print axioms Positional.both_indiscernible
#print axioms Positional.ofReading_rails
#print axioms Positional.probe_is_mirror_comparison
#print axioms Positional.probe_is_setpoint_comparison
#print axioms Positional.boundary_maximal_in_exterior
#print axioms Positional.rails_two_topologies
#print axioms Positional.specialization_is_transitive
#print axioms Positional.indiscernible_iff_both
#print axioms Positional.four_values_two_memberships
#print axioms Positional.chain_opens_overlap
#print axioms Positional.fork_separates
#print axioms Positional.apex_in_every_closed
#print axioms Positional.rails_monotone_truth
#print axioms Positional.exteriorField_closed
#print axioms Positional.open_facts_cross_the_boundary
#print axioms Positional.strict_exterior_in_closure_of_strict_interior
