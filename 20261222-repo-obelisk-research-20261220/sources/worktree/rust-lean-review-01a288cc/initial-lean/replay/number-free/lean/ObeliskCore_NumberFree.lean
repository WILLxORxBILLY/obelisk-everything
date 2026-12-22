/-!
# ObeliskCore_NumberFree

Lean 4.36.0, core only (`Init`). One object: the four-state cell. Everything below is built on it.

  §1  The cell: the Boolean group rig on two elements. Merge, product, mirror, units, absorber.
  §2  Forget sizes: the homomorphism from pairs of sizes onto the cell.
  §3  A cut read through an order, then a pointed cone.
  §4  Units and diagrams: screens, lenses, isomorphism, wiring, rewrites.
  §5  The cell on the wires: gates, paths, two parallel paths compared at a cut.
  §6  The one-way ledger, and flat labels on a graph of vertices.
  §7  Motion: reachability, the three motions, and the cut reading along a run.
  §7b Traced feedback. An unguarded fixed-point guess is broken before the guard is defined.
  §8  Readout (NOT a primitive): whole numbers are one model of §2.

What the file does NOT claim.
* §2 is stated for any `Sizes`: a zero, a one, a sum and a product in which a sum is zero only
  when both parts are zero, and a product is zero only when one factor is zero. The non-negative
  part of an ordered ring has these properties (known mathematics, not proved here). The link to
  obelisk-v6's real-number meridian plane is by reading `PrimitivesBridge.lean`; it is NOT compiled
  against obelisk-v6.
* §6 terminates for a FINITE ledger (a list). Without finiteness it does not terminate; that
  counter-model is in `NumberFree_BreakTests.lean` (`perpetual_quiet_run`).
* §7 takes "the cut reading only rises" as a hypothesis (`Monotone`). It is not derived.
* The trace in §7b is defined only when both directions on the traced cut ignore their own
  input at the same tick. The break test records why that guard is there.

No `Int` and no `Nat` before §8. No `sorry`. No `Classical.choice`. No `Quot.sound`. The audit
allows `propext` and nothing else. The headline results are printed at the end.

Three things are DEFINITIONS chosen here, not results: `birth` (what a probe hands to the
ledger), the units `gate` and `latch`, and the domain `below`.
-/

local macro "cell1" x:ident : tactic =>
  `(tactic| (obtain ⟨a, b⟩ := $x:ident
             cases a <;> cases b <;> first | rfl | decide))

local macro "cell2" x:ident y:ident : tactic =>
  `(tactic| (obtain ⟨a, b⟩ := $x:ident
             obtain ⟨c, d⟩ := $y:ident
             cases a <;> cases b <;> cases c <;> cases d <;> first | rfl | decide))

local macro "cell3" x:ident y:ident z:ident : tactic =>
  `(tactic| (obtain ⟨a, b⟩ := $x:ident
             obtain ⟨c, d⟩ := $y:ident
             obtain ⟨e, f⟩ := $z:ident
             cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
               first | rfl | decide))

local macro "cell4" x:ident y:ident z:ident w:ident : tactic =>
  `(tactic| (obtain ⟨a, b⟩ := $x:ident
             obtain ⟨c, d⟩ := $y:ident
             obtain ⟨e, f⟩ := $z:ident
             obtain ⟨g, h⟩ := $w:ident
             cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;>
               cases g <;> cases h <;> first | rfl | decide))

namespace ObeliskCore

/-! ## §1. The cell -/

/-- The four-state cell: two rails. -/
structure Cell4 where
  pos : Bool
  neg : Bool
  deriving DecidableEq, Repr

namespace Cell4

/-- `0`. -/
def neither : Cell4 := ⟨false, false⟩
/-- `1`. -/
def is : Cell4 := ⟨true, false⟩
/-- `u`, with `u·u = 1`. -/
def isNot : Cell4 := ⟨false, true⟩
/-- `1 + u`. -/
def both : Cell4 := ⟨true, true⟩

/-- Merge. -/
def add (x y : Cell4) : Cell4 := ⟨x.pos || y.pos, x.neg || y.neg⟩

/-- Polarity product. -/
def mul (x y : Cell4) : Cell4 :=
  ⟨(x.pos && y.pos) || (x.neg && y.neg), (x.pos && y.neg) || (x.neg && y.pos)⟩

/-- The mirror: multiply by `u`. -/
def mirror (x : Cell4) : Cell4 := mul isNot x

/-- A unit of the product: `is` or `isNot`. -/
def Pure (x : Cell4) : Prop := x = is ∨ x = isNot
instance (x : Cell4) : Decidable (Pure x) := inferInstanceAs (Decidable (x = is ∨ x = isNot))

/-- The order of merge: `x` is below `y` when merging `x` into `y` changes nothing. -/
def le (x y : Cell4) : Prop := add x y = y
instance (x y : Cell4) : Decidable (le x y) := inferInstanceAs (Decidable (add x y = y))

/-! ### The rig laws -/

theorem add_assoc (x y z : Cell4) : add (add x y) z = add x (add y z) := by cell3 x y z
theorem add_comm (x y : Cell4) : add x y = add y x := by cell2 x y
theorem add_idem (x : Cell4) : add x x = x := by cell1 x
theorem zero_add (x : Cell4) : add neither x = x := by cell1 x
theorem mul_assoc (x y z : Cell4) : mul (mul x y) z = mul x (mul y z) := by cell3 x y z
theorem mul_comm (x y : Cell4) : mul x y = mul y x := by cell2 x y
theorem one_mul (x : Cell4) : mul is x = x := by cell1 x
theorem zero_mul (x : Cell4) : mul neither x = neither := by cell1 x
theorem mul_add (x y z : Cell4) : mul x (add y z) = add (mul x y) (mul x z) := by cell3 x y z
theorem both_eq : both = add is isNot := rfl

/-- A merge is zero only when both parts are zero. -/
theorem add_eq_zero_iff (x y : Cell4) : add x y = neither ↔ x = neither ∧ y = neither := by
  cell2 x y

/-- A product is zero only when one factor is zero. -/
theorem mul_eq_zero_iff (x y : Cell4) : mul x y = neither ↔ x = neither ∨ y = neither := by
  cell2 x y

/-! ### Units and the absorber -/

/-- `u·u = 1`. -/
theorem u_mul_u : mul isNot isNot = is := rfl

/-- THE WAY BACK. The mirror undoes itself. No group is brought in from outside. -/
theorem mirror_mirror (x : Cell4) : mirror (mirror x) = x := by cell1 x

theorem mirror_rails (x : Cell4) : mirror x = ⟨x.neg, x.pos⟩ := by cell1 x

/-- The invertible elements are exactly `is` and `isNot`. -/
theorem invertible_iff (x : Cell4) : (∃ y, mul x y = is) ↔ Pure x := by
  constructor
  · intro ⟨y, h⟩
    revert h
    cell2 x y
  · intro h
    cases h with
    | inl h => exact ⟨is, by rw [h]; rfl⟩
    | inr h => exact ⟨isNot, by rw [h]; rfl⟩

/-- Each unit is its own inverse. -/
theorem pure_self_inverse (x : Cell4) (h : Pure x) : mul x x = is := by
  revert h
  cell1 x

theorem pure_mul (x y : Cell4) (hx : Pure x) (hy : Pure y) : Pure (mul x y) := by
  revert hx hy
  cell2 x y

theorem pure_mul_cancel (g c : Cell4) (hg : Pure g) : mul g (mul g c) = c := by
  revert hg
  cell2 g c

/-- `both` absorbs every non-zero element. -/
theorem both_absorbs (x : Cell4) (h : x ≠ neither) : mul both x = both := by
  revert h
  cell1 x

/-- `both` has no inverse. -/
theorem both_not_invertible : ¬ ∃ y, mul both y = is := by
  intro ⟨y, h⟩
  revert h
  cell1 y

/-- A unit moves `both` to `both` and nothing else to `both`. -/
theorem pure_mul_both_iff (g y : Cell4) (hg : Pure g) : mul g y = both ↔ y = both := by
  revert hg
  cell2 g y

theorem pure_mul_pure_iff (g y : Cell4) (hg : Pure g) : Pure (mul g y) ↔ Pure y := by
  revert hg
  cell2 g y

/-! ### Order of merge -/

theorem le_refl (x : Cell4) : le x x := add_idem x

theorem le_trans (x y z : Cell4) (h₁ : le x y) (h₂ : le y z) : le x z := by
  revert h₁ h₂
  cell3 x y z

theorem le_antisymm (x y : Cell4) (h₁ : le x y) (h₂ : le y x) : x = y := by
  revert h₁ h₂
  cell2 x y

/-- Merge only adds. -/
theorem le_add_left (x y : Cell4) : le x (add x y) := by cell2 x y

theorem le_add (a b c : Cell4) (ha : le a c) (hb : le b c) : le (add a b) c := by
  revert ha hb
  cell3 a b c

theorem le_mul_mono (g x c : Cell4) (h : le x c) : le (mul g x) (mul g c) := by
  revert h
  cell3 g x c

/-- Nothing is above `both`. -/
theorem both_top (x : Cell4) (h : le both x) : x = both := by
  revert h
  cell1 x

/-- TENSION STAYS. Merging anything into `both` gives `both`. -/
theorem both_add (x : Cell4) : add both x = both := by cell1 x

/-- The order has no chain of four different elements. So a reading that only rises can change
at most twice. This replaces a numeric bound. -/
theorem no_four_chain (a b c d : Cell4)
    (h₁ : le a b ∧ a ≠ b) (h₂ : le b c ∧ b ≠ c) (h₃ : le c d ∧ c ≠ d) : False := by
  revert h₁ h₂ h₃
  cell4 a b c d

/-! ### Two elements merged -/

/-- LIVE TENSION. A non-zero element merged with its own mirror is `both`. -/
theorem tension (x : Cell4) (h : x ≠ neither) : add x (mirror x) = both := by
  revert h
  cell1 x

/-- Two pure elements, carried by the same pure `x`: the merge is pure exactly when they are
equal, and is `both` exactly when they differ. -/
theorem pure_merge (a b x : Cell4) (ha : Pure a) (hb : Pure b) (hx : Pure x) :
    (Pure (add (mul a x) (mul b x)) ↔ a = b) ∧ (add (mul a x) (mul b x) = both ↔ a ≠ b) := by
  revert ha hb hx
  cell3 a b x

theorem pure_merge_arrives (a b x : Cell4) (ha : Pure a) (hb : Pure b) (hx : Pure x) :
    add (mul a x) (mul b x) ≠ neither := by
  revert ha hb hx
  cell3 a b x

/-- A flip shared by both sides passes through the merge. -/
theorem flip_through (a b g x : Cell4) :
    add (mul a (mul g x)) (mul b (mul g x)) = mul g (add (mul a x) (mul b x)) := by
  cell4 a b g x

/-- A flip on one side only gives `both`. -/
theorem one_sided (a x : Cell4) (ha : Pure a) (hx : x ≠ neither) :
    add (mul a x) (mul (mul a isNot) x) = both := by
  revert ha hx
  cell2 a x

end Cell4

/-! ## §2. Forget sizes -/

/-- Sizes: what is needed of non-negative quantities, and no more. A sum is zero only when both
parts are zero. A product is zero only when one factor is zero. -/
structure Sizes where
  R : Type
  zero : R
  one : R
  add : R → R → R
  mul : R → R → R
  isZero : R → Bool
  isZero_zero : isZero zero = true
  isZero_one : isZero one = false
  isZero_add : ∀ a b, isZero (add a b) = (isZero a && isZero b)
  isZero_mul : ∀ a b, isZero (mul a b) = (isZero a || isZero b)
  zero_add : ∀ a, add zero a = a
  one_mul : ∀ a, mul one a = a
  zero_mul : ∀ a, mul zero a = zero

namespace Sizes
variable (S : Sizes)

/-- A point of the plane: a size along the unit and a size along the mirror unit. -/
abbrev Plane := S.R × S.R

def pAdd (v w : S.Plane) : S.Plane := (S.add v.1 w.1, S.add v.2 w.2)

/-- The product of the plane, with (mirror unit)·(mirror unit) = unit. -/
def pMul (v w : S.Plane) : S.Plane :=
  (S.add (S.mul v.1 w.1) (S.mul v.2 w.2), S.add (S.mul v.1 w.2) (S.mul v.2 w.1))

/-- Forget sizes: keep only "zero or not zero" of each coordinate. -/
def supp (v : S.Plane) : Cell4 := ⟨!S.isZero v.1, !S.isZero v.2⟩

/-- Sum goes to merge. -/
theorem supp_add (v w : S.Plane) : S.supp (S.pAdd v w) = Cell4.add (S.supp v) (S.supp w) := by
  show (⟨!S.isZero (S.add v.1 w.1), !S.isZero (S.add v.2 w.2)⟩ : Cell4) =
    ⟨!S.isZero v.1 || !S.isZero w.1, !S.isZero v.2 || !S.isZero w.2⟩
  rw [S.isZero_add, S.isZero_add]
  cases S.isZero v.1 <;> cases S.isZero v.2 <;> cases S.isZero w.1 <;> cases S.isZero w.2 <;> rfl

/-- Product goes to product. -/
theorem supp_mul (v w : S.Plane) : S.supp (S.pMul v w) = Cell4.mul (S.supp v) (S.supp w) := by
  show (⟨!S.isZero (S.add (S.mul v.1 w.1) (S.mul v.2 w.2)),
         !S.isZero (S.add (S.mul v.1 w.2) (S.mul v.2 w.1))⟩ : Cell4) =
    ⟨(!S.isZero v.1 && !S.isZero w.1) || (!S.isZero v.2 && !S.isZero w.2),
     (!S.isZero v.1 && !S.isZero w.2) || (!S.isZero v.2 && !S.isZero w.1)⟩
  rw [S.isZero_add, S.isZero_add, S.isZero_mul, S.isZero_mul, S.isZero_mul, S.isZero_mul]
  cases S.isZero v.1 <;> cases S.isZero v.2 <;> cases S.isZero w.1 <;> cases S.isZero w.2 <;> rfl

/-- Zero, the unit and the mirror unit go to `neither`, `is` and `isNot`. -/
theorem supp_consts :
    S.supp (S.zero, S.zero) = Cell4.neither ∧ S.supp (S.one, S.zero) = Cell4.is ∧
    S.supp (S.zero, S.one) = Cell4.isNot ∧ S.supp (S.one, S.one) = Cell4.both := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;>
    (show (⟨!S.isZero _, !S.isZero _⟩ : Cell4) = _) <;>
    simp only [S.isZero_zero, S.isZero_one] <;> rfl

/-- Every cell is the shadow of a point: the map is onto. -/
theorem supp_onto (c : Cell4) : ∃ v : S.Plane, S.supp v = c := by
  have h := S.supp_consts
  obtain ⟨p, n⟩ := c
  cases p <;> cases n
  · exact ⟨_, h.1⟩
  · exact ⟨_, h.2.2.1⟩
  · exact ⟨_, h.2.1⟩
  · exact ⟨_, h.2.2.2⟩

/-- In the plane, exchanging the two coordinates is multiplication by the mirror unit. -/
theorem swap_is_mul (v : S.Plane) : S.pMul (S.zero, S.one) v = (v.2, v.1) := by
  show (S.add (S.mul S.zero v.1) (S.mul S.one v.2), S.add (S.mul S.zero v.2) (S.mul S.one v.1)) =
    (v.2, v.1)
  rw [S.zero_mul, S.zero_mul, S.one_mul, S.one_mul, S.zero_add, S.zero_add]

/-- Its shadow is the mirror of the cell. -/
theorem supp_swap (v : S.Plane) : S.supp (v.2, v.1) = Cell4.mirror (S.supp v) := by
  rw [Cell4.mirror_rails]
  rfl

end Sizes

/-- The hypotheses of `Sizes` are not empty: two sizes, "nothing" and "something". -/
def boolSizes : Sizes where
  R := Bool
  zero := false
  one := true
  add := fun a b => a || b
  mul := fun a b => a && b
  isZero := fun a => !a
  isZero_zero := rfl
  isZero_one := rfl
  isZero_add := by intro a b; cases a <;> cases b <;> rfl
  isZero_mul := by intro a b; cases a <;> cases b <;> rfl
  zero_add := by intro a; rfl
  one_mul := by intro a; rfl
  zero_mul := by intro a; rfl

/-! ## §3. A cut read through an order -/

/-- Levels with a comparison that answers yes or no. Nothing else is assumed here. -/
structure Levels where
  P : Type
  le : P → P → Bool
  refl : ∀ a, le a a = true

namespace Levels
variable (Λ : Levels)

/-- The cell of a pair of levels: one rail per direction of comparison. -/
def rails (x y : Λ.P) : Cell4 := ⟨Λ.le x y, Λ.le y x⟩

/-- Exchanging the two levels is the mirror. -/
theorem rails_swap (x y : Λ.P) : Λ.rails y x = Cell4.mirror (Λ.rails x y) := by
  rw [Cell4.mirror_rails]
  rfl

/-- Equal levels read `both`: the boundary. -/
theorem rails_diag (x : Λ.P) : Λ.rails x x = Cell4.both := by
  show (⟨Λ.le x x, Λ.le x x⟩ : Cell4) = ⟨true, true⟩
  rw [Λ.refl]

/-- A pair reads `neither` exactly when the two levels cannot be compared. -/
theorem rails_neither_iff (x y : Λ.P) :
    Λ.rails x y = Cell4.neither ↔ Λ.le x y = false ∧ Λ.le y x = false := by
  show (⟨Λ.le x y, Λ.le y x⟩ : Cell4) = ⟨false, false⟩ ↔ _
  constructor
  · intro h
    exact ⟨congrArg Cell4.pos h, congrArg Cell4.neg h⟩
  · intro h
    rw [h.1, h.2]

end Levels

/-- Three levels, two of which cannot be compared. -/
inductive Fork where
  | bot | l | r

def forkLevels : Levels where
  P := Fork
  le := fun a b => match a, b with
    | .bot, _ => true
    | .l, .l => true
    | .r, .r => true
    | _, _ => false
  refl := by intro a; cases a <;> rfl

/-- All four states occur. -/
theorem fork_reads_all_four :
    forkLevels.rails .l .r = Cell4.neither ∧ forkLevels.rails .bot .l = Cell4.is ∧
    forkLevels.rails .l .bot = Cell4.isNot ∧ forkLevels.rails .l .l = Cell4.both :=
  ⟨rfl, rfl, rfl, rfl⟩

/-! ### A pointed cone

`Levels` only says the comparison is reflexive. A cone adds transitivity, antisymmetry, and a
bottom point. Sameness of levels is then decided by the two rails. No `Classical.choice`. -/

structure ConeLevels extends Levels where
  trans : ∀ {x y z : P}, le x y = true → le y z = true → le x z = true
  antisymm : ∀ {x y : P}, le x y = true → le y x = true → x = y
  pt : P
  bot : ∀ x : P, le pt x = true

/-- The same two rails as §3, read off the cone. -/
def ConeLevels.rails (Λ : ConeLevels) (x y : Λ.P) : Cell4 := ⟨Λ.le x y, Λ.le y x⟩

/-- Deciding `x = y` by the two rails. Both true means equal, by antisymmetry. -/
def ConeLevels.decideEq (Λ : ConeLevels) (x y : Λ.P) : Decidable (x = y) :=
  match hxy : Λ.le x y, hyx : Λ.le y x with
  | true, true => isTrue (Λ.antisymm hxy hyx)
  | true, false => isFalse (fun heq => by
      subst heq
      rw [Λ.refl x] at hyx
      cases hyx)
  | false, true => isFalse (fun heq => by
      subst heq
      rw [Λ.refl x] at hxy
      cases hxy)
  | false, false => isFalse (fun heq => by
      subst heq
      rw [Λ.refl x] at hxy
      cases hxy)

instance (Λ : ConeLevels) : DecidableEq Λ.P := Λ.decideEq

/-- On the cone: the backward rail holds. -/
def Cone (Λ : ConeLevels) (p : Λ.P × Λ.P) : Prop :=
  (Λ.rails p.1 p.2).neg = true

/-- Exterior: the forward rail holds, and the start is not the bottom point. -/
def Ext (Λ : ConeLevels) (p : Λ.P × Λ.P) : Prop :=
  p.1 ≠ Λ.pt ∧ (Λ.rails p.1 p.2).pos = true

/-- Strict interior: the backward rail holds, and the two levels differ. -/
def StrictInt (Λ : ConeLevels) (p : Λ.P × Λ.P) : Prop :=
  (Λ.rails p.1 p.2).neg = true ∧ p.1 ≠ p.2

/-- The boundary `Γ₀`: both rails hold, and the pair is not the bottom point. -/
def Boundary (Λ : ConeLevels) (p : Λ.P × Λ.P) : Prop :=
  Λ.rails p.1 p.2 = Cell4.both ∧ p.1 ≠ Λ.pt

/-- On `Γ₀` the two levels are the same level. -/
theorem boundary_same_level (Λ : ConeLevels) {p : Λ.P × Λ.P} (h : Boundary Λ p) :
    p.1 = p.2 := by
  have hpos : Λ.le p.1 p.2 = true := congrArg Cell4.pos h.1
  have hneg : Λ.le p.2 p.1 = true := congrArg Cell4.neg h.1
  exact Λ.antisymm hpos hneg

/-- APEX. On the cone, `(pt, pt)` is the only pair in neither exterior nor strict interior. -/
theorem apex_unique (Λ : ConeLevels) (p : Λ.P × Λ.P) :
    (Cone Λ p ∧ ¬ Ext Λ p ∧ ¬ StrictInt Λ p) ↔ p = (Λ.pt, Λ.pt) := by
  obtain ⟨x, y⟩ := p
  constructor
  · intro ⟨hc, hne, hni⟩
    have hxy : x = y :=
      match Λ.decideEq x y with
      | isTrue h => h
      | isFalse h => False.elim (hni ⟨hc, h⟩)
    subst hxy
    have hpt : x = Λ.pt :=
      match Λ.decideEq x Λ.pt with
      | isTrue h => h
      | isFalse h => False.elim (hne ⟨h, Λ.refl x⟩)
    subst hpt
    rfl
  · intro h
    have hx : x = Λ.pt := congrArg Prod.fst h
    have hy : y = Λ.pt := congrArg Prod.snd h
    subst hx
    subst hy
    refine ⟨?_, ?_, ?_⟩
    · change Λ.le Λ.pt Λ.pt = true
      exact Λ.refl _
    · intro he
      exact he.1 rfl
    · intro hi
      exact hi.2 rfl

/-- The fork of §3 is a cone, with bottom `bot`. `l` and `r` stay incomparable. -/
def forkCone : ConeLevels where
  P := Fork
  le := forkLevels.le
  refl := forkLevels.refl
  trans := by
    intro x y z h1 h2
    cases x <;> cases y <;> cases z <;> simp [forkLevels] at h1 h2 ⊢
  antisymm := by
    intro x y h1 h2
    cases x <;> cases y <;> simp [forkLevels] at h1 h2 ⊢
  pt := .bot
  bot := by
    intro x
    cases x <;> rfl

/-- The two fields do not cover a fork. `(l, r)` is off the cone, in neither field, and it
is not the apex. Uniqueness in `apex_unique` uses the cone. -/
theorem fork_pair_off_the_cone :
    ¬ Cone forkCone (.l, .r) ∧ ¬ Ext forkCone (.l, .r) ∧ ¬ StrictInt forkCone (.l, .r) ∧
      ((Fork.l, Fork.r) : Fork × Fork) ≠ (forkCone.pt, forkCone.pt) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro h
    cases h
  · intro h
    cases h.2
  · intro h
    cases h.1
  · intro h
    have : Fork.l = Fork.bot := congrArg Prod.fst h
    cases this

/-! ## §4. Units and diagrams -/

/-- A cut with two directions: what goes forward (`A`) and what comes back (`R`). -/
structure Screen where
  A : Type
  R : Type

def Screen.tensor (X Y : Screen) : Screen := ⟨X.A × Y.A, X.R × Y.R⟩
infixr:70 " ⊗ₛ " => Screen.tensor

/-- What is allowed on a cut, in each direction. -/
structure Dom (X : Screen) where
  validA : X.A → Prop
  validR : X.R → Prop

def Dom.tensor {X Y : Screen} (dX : Dom X) (dY : Dom Y) : Dom (X ⊗ₛ Y) where
  validA := fun p => dX.validA p.1 ∧ dY.validA p.2
  validR := fun p => dX.validR p.1 ∧ dY.validR p.2

/-- A unit: a hidden state between two cuts. -/
structure Lens (X Y : Screen) where
  S : Type
  act : S → X.A → Y.A
  upd : S → X.A → Y.R → X.R × S

namespace Lens

def id (X : Screen) : Lens X X where
  S := Unit
  act := fun _ x => x
  upd := fun _ _ r => (r, ())

/-- Wire two units in series. The state is the pair of the two states. -/
def comp {X K Y : Screen} (e₂ : Lens K Y) (e₁ : Lens X K) : Lens X Y where
  S := e₁.S × e₂.S
  act := fun s x => e₂.act s.2 (e₁.act s.1 x)
  upd := fun s x yr =>
    ((e₁.upd s.1 x (e₂.upd s.2 (e₁.act s.1 x) yr).1).1,
     ((e₁.upd s.1 x (e₂.upd s.2 (e₁.act s.1 x) yr).1).2, (e₂.upd s.2 (e₁.act s.1 x) yr).2))

/-- Place two units side by side. -/
def tensor {X₁ Y₁ X₂ Y₂ : Screen} (e₁ : Lens X₁ Y₁) (e₂ : Lens X₂ Y₂) :
    Lens (X₁ ⊗ₛ X₂) (Y₁ ⊗ₛ Y₂) where
  S := e₁.S × e₂.S
  act := fun s x => (e₁.act s.1 x.1, e₂.act s.2 x.2)
  upd := fun s x r =>
    (((e₁.upd s.1 x.1 r.1).1, (e₂.upd s.2 x.2 r.2).1),
     ((e₁.upd s.1 x.1 r.1).2, (e₂.upd s.2 x.2 r.2).2))

/-- Swap the two sides of a tensor cut. -/
def braid (X Y : Screen) : Lens (X ⊗ₛ Y) (Y ⊗ₛ X) where
  S := Unit
  act := fun _ p => (p.2, p.1)
  upd := fun _ _ r => ((r.2, r.1), ())

/-- Reassociate a triple tensor cut, toward the right. -/
def assocR (X Y Z : Screen) : Lens ((X ⊗ₛ Y) ⊗ₛ Z) (X ⊗ₛ (Y ⊗ₛ Z)) where
  S := Unit
  act := fun _ p => (p.1.1, (p.1.2, p.2))
  upd := fun _ _ r => (((r.1, r.2.1), r.2.2), ())

/-- Wire `e₁` and `e₂` along the shared cut `K`, and leave the other cuts open. -/
def wireK {X₁ Y₁ K X₂ Y₂ : Screen}
    (e₁ : Lens X₁ (Y₁ ⊗ₛ K)) (e₂ : Lens (K ⊗ₛ X₂) Y₂) :
    Lens (X₁ ⊗ₛ X₂) (Y₁ ⊗ₛ Y₂) :=
  comp (tensor (id Y₁) e₂) (comp (assocR Y₁ K X₂) (tensor e₁ (id X₂)))

/-- Place an exterior unit and an interior unit so that `K` is still open on both ends.
The forward `K` value is the exterior's forward value. The backward `K` reply is the
interior's backward reply. -/
def juxtapose {X Y K : Screen} (ext : Lens X K) (int : Lens K Y) :
    Lens (X ⊗ₛ K) (Y ⊗ₛ K) :=
  comp (braid K Y) (tensor ext int)

/-- A bijection of states that commutes with forward and backward behaviour. -/
structure Iso {X Y : Screen} (e₁ e₂ : Lens X Y) where
  toFun : e₁.S → e₂.S
  invFun : e₂.S → e₁.S
  leftInv : ∀ s, invFun (toFun s) = s
  rightInv : ∀ s, toFun (invFun s) = s
  act_eq : ∀ s x, e₂.act (toFun s) x = e₁.act s x
  upd_out : ∀ s x r, (e₂.upd (toFun s) x r).1 = (e₁.upd s x r).1
  upd_st : ∀ s x r, (e₂.upd (toFun s) x r).2 = toFun (e₁.upd s x r).2

def Iso.refl {X Y : Screen} (e : Lens X Y) : Iso e e where
  toFun := fun s => s
  invFun := fun s => s
  leftInv := fun _ => rfl
  rightInv := fun _ => rfl
  act_eq := fun _ _ => rfl
  upd_out := fun _ _ _ => rfl
  upd_st := fun _ _ _ => rfl

def Iso.symm {X Y : Screen} {e₁ e₂ : Lens X Y} (h : Iso e₁ e₂) : Iso e₂ e₁ where
  toFun := h.invFun
  invFun := h.toFun
  leftInv := h.rightInv
  rightInv := h.leftInv
  act_eq := fun s x => by
    have h1 := h.act_eq (h.invFun s) x
    rw [h.rightInv s] at h1
    exact h1.symm
  upd_out := fun s x r => by
    have h1 := h.upd_out (h.invFun s) x r
    rw [h.rightInv s] at h1
    exact h1.symm
  upd_st := fun s x r => by
    have h1 := h.upd_st (h.invFun s) x r
    rw [h.rightInv s] at h1
    have h2 := congrArg h.invFun h1
    rw [h.leftInv] at h2
    exact h2.symm

def Iso.trans {X Y : Screen} {e₁ e₂ e₃ : Lens X Y} (h₁ : Iso e₁ e₂) (h₂ : Iso e₂ e₃) :
    Iso e₁ e₃ where
  toFun := fun s => h₂.toFun (h₁.toFun s)
  invFun := fun s => h₁.invFun (h₂.invFun s)
  leftInv := fun s => by rw [h₂.leftInv, h₁.leftInv]
  rightInv := fun s => by rw [h₁.rightInv, h₂.rightInv]
  act_eq := fun s x => by rw [h₂.act_eq, h₁.act_eq]
  upd_out := fun s x r => by rw [h₂.upd_out, h₁.upd_out]
  upd_st := fun s x r => by rw [h₂.upd_st, h₁.upd_st]

/-- `e` wired after a bare identity is the same unit. -/
def comp_id_right {X Y : Screen} (e : Lens X Y) : Iso (comp e (id X)) e where
  toFun := fun s => s.2
  invFun := fun s => ((), s)
  leftInv := fun ⟨(), _⟩ => rfl
  rightInv := fun _ => rfl
  act_eq := fun _ _ => rfl
  upd_out := fun _ _ _ => rfl
  upd_st := fun _ _ _ => rfl

/-- A bare identity wired after `e` is the same unit. -/
def comp_id_left {X Y : Screen} (e : Lens X Y) : Iso (comp (id Y) e) e where
  toFun := fun s => s.1
  invFun := fun s => (s, ())
  leftInv := fun ⟨_, ()⟩ => rfl
  rightInv := fun _ => rfl
  act_eq := fun _ _ => rfl
  upd_out := fun _ _ _ => rfl
  upd_st := fun _ _ _ => rfl

/-- Serial wiring associates. -/
def comp_assoc {W X Y Z : Screen} (e₃ : Lens Y Z) (e₂ : Lens X Y) (e₁ : Lens W X) :
    Iso (comp (comp e₃ e₂) e₁) (comp e₃ (comp e₂ e₁)) where
  toFun := fun ⟨s₁, ⟨s₂, s₃⟩⟩ => ⟨⟨s₁, s₂⟩, s₃⟩
  invFun := fun ⟨⟨s₁, s₂⟩, s₃⟩ => ⟨s₁, ⟨s₂, s₃⟩⟩
  leftInv := fun ⟨_, ⟨_, _⟩⟩ => rfl
  rightInv := fun ⟨⟨_, _⟩, _⟩ => rfl
  act_eq := fun _ _ => rfl
  upd_out := fun _ _ _ => rfl
  upd_st := fun _ _ _ => rfl

/-- Wiring two serial pairs side by side, or wiring two side-by-side pairs in series.
The two orders compile to the same behaviour. -/
def interchange_law {X₁ K₁ Y₁ X₂ K₂ Y₂ : Screen}
    (f₂ : Lens K₁ Y₁) (f₁ : Lens X₁ K₁) (g₂ : Lens K₂ Y₂) (g₁ : Lens X₂ K₂) :
    Iso (tensor (comp f₂ f₁) (comp g₂ g₁)) (comp (tensor f₂ g₂) (tensor f₁ g₁)) where
  toFun := fun ⟨⟨sf₁, sf₂⟩, ⟨sg₁, sg₂⟩⟩ => ⟨⟨sf₁, sg₁⟩, ⟨sf₂, sg₂⟩⟩
  invFun := fun ⟨⟨sf₁, sg₁⟩, ⟨sf₂, sg₂⟩⟩ => ⟨⟨sf₁, sf₂⟩, ⟨sg₁, sg₂⟩⟩
  leftInv := fun ⟨⟨_, _⟩, ⟨_, _⟩⟩ => rfl
  rightInv := fun ⟨⟨_, _⟩, ⟨_, _⟩⟩ => rfl
  act_eq := fun _ _ => rfl
  upd_out := fun _ _ _ => rfl
  upd_st := fun _ _ _ => rfl

/-- Swapping twice is a bare wire. -/
def braid_involutive (X Y : Screen) :
    Iso (comp (braid Y X) (braid X Y)) (id (X ⊗ₛ Y)) where
  toFun := fun _ => ()
  invFun := fun _ => ((), ())
  leftInv := fun ⟨(), ()⟩ => rfl
  rightInv := fun () => rfl
  act_eq := fun _ ⟨_, _⟩ => rfl
  upd_out := fun _ _ ⟨_, _⟩ => rfl
  upd_st := fun _ _ _ => rfl

/-- Isomorphism respects serial wiring. -/
def isoSeq {X K Y : Screen} {e₁ e₁' : Lens X K} {e₂ e₂' : Lens K Y}
    (h₁ : Iso e₁ e₁') (h₂ : Iso e₂ e₂') : Iso (comp e₂ e₁) (comp e₂' e₁') where
  toFun := fun s => (h₁.toFun s.1, h₂.toFun s.2)
  invFun := fun s => (h₁.invFun s.1, h₂.invFun s.2)
  leftInv := fun ⟨a, b⟩ => by
    show (h₁.invFun (h₁.toFun a), h₂.invFun (h₂.toFun b)) = (a, b)
    rw [h₁.leftInv, h₂.leftInv]
  rightInv := fun ⟨a, b⟩ => by
    show (h₁.toFun (h₁.invFun a), h₂.toFun (h₂.invFun b)) = (a, b)
    rw [h₁.rightInv, h₂.rightInv]
  act_eq := fun s x => by
    show e₂'.act (h₂.toFun s.2) (e₁'.act (h₁.toFun s.1) x) = e₂.act s.2 (e₁.act s.1 x)
    rw [h₁.act_eq, h₂.act_eq]
  upd_out := fun s x r => by
    show (e₁'.upd (h₁.toFun s.1) x
        (e₂'.upd (h₂.toFun s.2) (e₁'.act (h₁.toFun s.1) x) r).1).1 =
      (e₁.upd s.1 x (e₂.upd s.2 (e₁.act s.1 x) r).1).1
    rw [h₁.act_eq, h₂.upd_out, h₁.upd_out]
  upd_st := fun s x r => by
    show ((e₁'.upd (h₁.toFun s.1) x
          (e₂'.upd (h₂.toFun s.2) (e₁'.act (h₁.toFun s.1) x) r).1).2,
        (e₂'.upd (h₂.toFun s.2) (e₁'.act (h₁.toFun s.1) x) r).2) =
      (h₁.toFun (e₁.upd s.1 x (e₂.upd s.2 (e₁.act s.1 x) r).1).2,
        h₂.toFun (e₂.upd s.2 (e₁.act s.1 x) r).2)
    rw [h₁.act_eq, h₂.upd_out, h₁.upd_st, h₂.upd_st]

/-- Isomorphism respects side-by-side wiring. -/
def isoPar {X₁ Y₁ X₂ Y₂ : Screen} {e₁ e₁' : Lens X₁ Y₁} {e₂ e₂' : Lens X₂ Y₂}
    (h₁ : Iso e₁ e₁') (h₂ : Iso e₂ e₂') : Iso (tensor e₁ e₂) (tensor e₁' e₂') where
  toFun := fun s => (h₁.toFun s.1, h₂.toFun s.2)
  invFun := fun s => (h₁.invFun s.1, h₂.invFun s.2)
  leftInv := fun ⟨a, b⟩ => by
    show (h₁.invFun (h₁.toFun a), h₂.invFun (h₂.toFun b)) = (a, b)
    rw [h₁.leftInv, h₂.leftInv]
  rightInv := fun ⟨a, b⟩ => by
    show (h₁.toFun (h₁.invFun a), h₂.toFun (h₂.invFun b)) = (a, b)
    rw [h₁.rightInv, h₂.rightInv]
  act_eq := fun s x => by
    show (e₁'.act (h₁.toFun s.1) x.1, e₂'.act (h₂.toFun s.2) x.2) =
      (e₁.act s.1 x.1, e₂.act s.2 x.2)
    rw [h₁.act_eq, h₂.act_eq]
  upd_out := fun s x r => by
    show ((e₁'.upd (h₁.toFun s.1) x.1 r.1).1, (e₂'.upd (h₂.toFun s.2) x.2 r.2).1) =
      ((e₁.upd s.1 x.1 r.1).1, (e₂.upd s.2 x.2 r.2).1)
    rw [h₁.upd_out, h₂.upd_out]
  upd_st := fun s x r => by
    show ((e₁'.upd (h₁.toFun s.1) x.1 r.1).2, (e₂'.upd (h₂.toFun s.2) x.2 r.2).2) =
      (h₁.toFun (e₁.upd s.1 x.1 r.1).2, h₂.toFun (e₂.upd s.2 x.2 r.2).2)
    rw [h₁.upd_st, h₂.upd_st]

end Lens

/-- A unit keeps the two cuts inside their domains, as long as its state satisfies `inv`. -/
structure Preserves {X Y : Screen} (e : Lens X Y) (inv : e.S → Prop)
    (dX : Dom X) (dY : Dom Y) : Prop where
  act_closed : ∀ s x, inv s → dX.validA x → dY.validA (e.act s x)
  upd_closed : ∀ s x yr, inv s → dX.validA x → dY.validR yr →
    dX.validR (e.upd s x yr).1 ∧ inv (e.upd s x yr).2

theorem preserves_comp {X K Y : Screen} {e₁ : Lens X K} {e₂ : Lens K Y}
    {inv₁ : e₁.S → Prop} {inv₂ : e₂.S → Prop} {dX : Dom X} {dK : Dom K} {dY : Dom Y}
    (h₁ : Preserves e₁ inv₁ dX dK) (h₂ : Preserves e₂ inv₂ dK dY) :
    Preserves (Lens.comp e₂ e₁) (fun s => inv₁ s.1 ∧ inv₂ s.2) dX dY where
  act_closed := fun s x hi hx =>
    h₂.act_closed s.2 (e₁.act s.1 x) hi.2 (h₁.act_closed s.1 x hi.1 hx)
  upd_closed := fun s x yr hi hx hyr =>
    have hka := h₁.act_closed s.1 x hi.1 hx
    have hu₂ := h₂.upd_closed s.2 (e₁.act s.1 x) yr hi.2 hka hyr
    have hu₁ := h₁.upd_closed s.1 x (e₂.upd s.2 (e₁.act s.1 x) yr).1 hi.1 hx hu₂.1
    ⟨hu₁.1, hu₁.2, hu₂.2⟩

theorem preserves_tensor {X₁ Y₁ X₂ Y₂ : Screen} {e₁ : Lens X₁ Y₁} {e₂ : Lens X₂ Y₂}
    {inv₁ : e₁.S → Prop} {inv₂ : e₂.S → Prop}
    {dX₁ : Dom X₁} {dY₁ : Dom Y₁} {dX₂ : Dom X₂} {dY₂ : Dom Y₂}
    (h₁ : Preserves e₁ inv₁ dX₁ dY₁) (h₂ : Preserves e₂ inv₂ dX₂ dY₂) :
    Preserves (Lens.tensor e₁ e₂) (fun s => inv₁ s.1 ∧ inv₂ s.2)
      (dX₁.tensor dX₂) (dY₁.tensor dY₂) where
  act_closed := fun s x hi hx =>
    ⟨h₁.act_closed s.1 x.1 hi.1 hx.1, h₂.act_closed s.2 x.2 hi.2 hx.2⟩
  upd_closed := fun s x r hi hx hr =>
    have u₁ := h₁.upd_closed s.1 x.1 r.1 hi.1 hx.1 hr.1
    have u₂ := h₂.upd_closed s.2 x.2 r.2 hi.2 hx.2 hr.2
    ⟨⟨u₁.1, u₂.1⟩, u₁.2, u₂.2⟩

theorem preserves_id {X : Screen} (dX : Dom X) :
    Preserves (Lens.id X) (fun _ => True) dX dX where
  act_closed := fun _ _ _ hx => hx
  upd_closed := fun _ _ _ _ _ hyr => ⟨hyr, trivial⟩

theorem preserves_assocR {X Y Z : Screen} (dX : Dom X) (dY : Dom Y) (dZ : Dom Z) :
    Preserves (Lens.assocR X Y Z) (fun _ => True)
      ((dX.tensor dY).tensor dZ) (dX.tensor (dY.tensor dZ)) where
  act_closed := fun _ _ _ h => ⟨h.1.1, ⟨h.1.2, h.2⟩⟩
  upd_closed := fun _ _ _ _ _ h => ⟨⟨⟨h.1, h.2.1⟩, h.2.2⟩, trivial⟩

/-- A POINTED certificate: the invariant must hold at a named state. `False` cannot serve. -/
def Certified {X Y : Screen} (e : Lens X Y) (s₀ : e.S) (dX : Dom X) (dY : Dom Y) : Prop :=
  ∃ inv : e.S → Prop, inv s₀ ∧ Preserves e inv dX dY

theorem certified_seq {X K Y : Screen} {e₁ : Lens X K} {e₂ : Lens K Y} {s₁ : e₁.S} {s₂ : e₂.S}
    {dX : Dom X} {dK : Dom K} {dY : Dom Y}
    (h₁ : Certified e₁ s₁ dX dK) (h₂ : Certified e₂ s₂ dK dY) :
    Certified (Lens.comp e₂ e₁) (s₁, s₂) dX dY := by
  obtain ⟨i₁, hi₁, p₁⟩ := h₁
  obtain ⟨i₂, hi₂, p₂⟩ := h₂
  exact ⟨_, ⟨hi₁, hi₂⟩, preserves_comp p₁ p₂⟩

theorem certified_par {X₁ Y₁ X₂ Y₂ : Screen} {e₁ : Lens X₁ Y₁} {e₂ : Lens X₂ Y₂}
    {s₁ : e₁.S} {s₂ : e₂.S} {dX₁ : Dom X₁} {dY₁ : Dom Y₁} {dX₂ : Dom X₂} {dY₂ : Dom Y₂}
    (h₁ : Certified e₁ s₁ dX₁ dY₁) (h₂ : Certified e₂ s₂ dX₂ dY₂) :
    Certified (Lens.tensor e₁ e₂) (s₁, s₂) (dX₁.tensor dX₂) (dY₁.tensor dY₂) := by
  obtain ⟨i₁, hi₁, p₁⟩ := h₁
  obtain ⟨i₂, hi₂, p₂⟩ := h₂
  exact ⟨_, ⟨hi₁, hi₂⟩, preserves_tensor p₁ p₂⟩

/-- What a certificate means along a run of valid inputs. Every write and every reply stays
inside the domains. -/
def SafeFor {X Y : Screen} (e : Lens X Y) (dX : Dom X) (dY : Dom Y) :
    e.S → List (X.A × Y.R) → Prop
  | _, [] => True
  | s, (x, yr) :: rest =>
      dX.validA x → dY.validR yr →
        dY.validA (e.act s x) ∧ dX.validR (e.upd s x yr).1 ∧
          SafeFor e dX dY (e.upd s x yr).2 rest

theorem certified_safe {X Y : Screen} {e : Lens X Y} {s₀ : e.S}
    {dX : Dom X} {dY : Dom Y} (h : Certified e s₀ dX dY) :
    ∀ tr, SafeFor e dX dY s₀ tr := by
  obtain ⟨inv, h0, p⟩ := h
  intro tr
  induction tr generalizing s₀ with
  | nil => exact trivial
  | cons hd rest ih =>
    obtain ⟨x, yr⟩ := hd
    intro hx hyr
    have hu := p.upd_closed s₀ x yr h0 hx hyr
    exact ⟨p.act_closed s₀ x h0 hx, hu.1, ih hu.2⟩

/-- A pointed certificate survives `wireK`. The state names both units and the bare wires. -/
theorem certified_wireK {X₁ Y₁ K X₂ Y₂ : Screen}
    {e₁ : Lens X₁ (Y₁ ⊗ₛ K)} {e₂ : Lens (K ⊗ₛ X₂) Y₂} {s₁ : e₁.S} {s₂ : e₂.S}
    {dX₁ : Dom X₁} {dY₁ : Dom Y₁} {dK : Dom K} {dX₂ : Dom X₂} {dY₂ : Dom Y₂}
    (h₁ : Certified e₁ s₁ dX₁ (dY₁.tensor dK))
    (h₂ : Certified e₂ s₂ (dK.tensor dX₂) dY₂) :
    Certified (Lens.wireK e₁ e₂) (((s₁, ()), ()), ((), s₂))
      (dX₁.tensor dX₂) (dY₁.tensor dY₂) := by
  obtain ⟨i₁, hi₁, p₁⟩ := h₁
  obtain ⟨i₂, hi₂, p₂⟩ := h₂
  have h_bot := preserves_tensor p₁ (preserves_id dX₂)
  have h_mid := preserves_comp h_bot (preserves_assocR dY₁ dK dX₂)
  have h_top := preserves_tensor (preserves_id dY₁) p₂
  exact ⟨_, ⟨⟨⟨hi₁, trivial⟩, trivial⟩, ⟨trivial, hi₂⟩⟩, preserves_comp h_mid h_top⟩

/-- One unit, with its two cuts. -/
structure Atom where
  X : Screen
  Y : Screen
  e : Lens X Y

/-- Syntax: a wiring diagram. Atoms are the units. `idn`, `braid` and `assocR` are bare wires. -/
inductive Diagram : Screen → Screen → Type 1 where
  | atom {X Y : Screen} (e : Lens X Y) : Diagram X Y
  | idn (X : Screen) : Diagram X X
  | braid (X Y : Screen) : Diagram (X ⊗ₛ Y) (Y ⊗ₛ X)
  | assocR (X Y Z : Screen) : Diagram ((X ⊗ₛ Y) ⊗ₛ Z) (X ⊗ₛ (Y ⊗ₛ Z))
  | seq {X K Y : Screen} (d₂ : Diagram K Y) (d₁ : Diagram X K) : Diagram X Y
  | par {X₁ Y₁ X₂ Y₂ : Screen} (d₁ : Diagram X₁ Y₁) (d₂ : Diagram X₂ Y₂) :
      Diagram (X₁ ⊗ₛ X₂) (Y₁ ⊗ₛ Y₂)

/-- Semantics: a diagram is one unit. -/
def Diagram.compile : {X Y : Screen} → Diagram X Y → Lens X Y
  | _, _, .atom e => e
  | _, _, .idn X => Lens.id X
  | _, _, .braid X Y => Lens.braid X Y
  | _, _, .assocR X Y Z => Lens.assocR X Y Z
  | _, _, .seq d₂ d₁ => Lens.comp d₂.compile d₁.compile
  | _, _, .par d₁ d₂ => Lens.tensor d₁.compile d₂.compile

/-- The units of a diagram, as a list. Bare wires contribute nothing. No counting. -/
def Diagram.atoms : {X Y : Screen} → Diagram X Y → List Atom
  | X, Y, .atom e => [⟨X, Y, e⟩]
  | _, _, .idn _ => []
  | _, _, .braid _ _ => []
  | _, _, .assocR _ _ _ => []
  | _, _, .seq d₂ d₁ => d₁.atoms ++ d₂.atoms
  | _, _, .par d₁ d₂ => d₁.atoms ++ d₂.atoms

/-- TWO STAY TWO. Wiring two units gives a diagram whose units are those two, and a compiled
state that is the pair of their two states. -/
theorem two_stay_two {X K Y : Screen} (e₂ : Lens K Y) (e₁ : Lens X K) :
    (Diagram.seq (.atom e₂) (.atom e₁)).atoms = [⟨X, K, e₁⟩, ⟨K, Y, e₂⟩] ∧
    (Diagram.seq (.atom e₂) (.atom e₁)).compile.S = (e₁.S × e₂.S) :=
  ⟨rfl, rfl⟩

/-- Same units, possibly reordered. Built from reflexivity, block swap, append, and pasting.
No quotient and no `Classical.choice`. -/
inductive AtomPerm : List Atom → List Atom → Prop where
  | refl {l : List Atom} : AtomPerm l l
  | trans {l₁ l₂ l₃ : List Atom} : AtomPerm l₁ l₂ → AtomPerm l₂ l₃ → AtomPerm l₁ l₃
  | append {a a' b b' : List Atom} : AtomPerm a a' → AtomPerm b b' → AtomPerm (a ++ b) (a' ++ b')
  | swap {a b : List Atom} : AtomPerm (a ++ b) (b ++ a)

theorem AtomPerm.of_eq {l l' : List Atom} (h : l = l') : AtomPerm l l' := by
  cases h
  exact .refl

/-- Swap the middle two blocks. This is the atom order of interchange. -/
theorem atomPerm_mid_swap (a b c d : List Atom) :
    AtomPerm ((a ++ b) ++ (c ++ d)) ((a ++ c) ++ (b ++ d)) := by
  have h₁ : (a ++ b) ++ (c ++ d) = a ++ ((b ++ c) ++ d) := by
    rw [List.append_assoc a b (c ++ d), ← List.append_assoc b c d]
  have h₂ : a ++ ((c ++ b) ++ d) = (a ++ c) ++ (b ++ d) := by
    rw [List.append_assoc c b d, ← List.append_assoc a c (b ++ d)]
  have h₃ : AtomPerm (a ++ ((b ++ c) ++ d)) (a ++ ((c ++ b) ++ d)) :=
    AtomPerm.append .refl (AtomPerm.append .swap .refl)
  exact .trans (.of_eq h₁) (.trans h₃ (.of_eq h₂))

/-- A cons cell is not equal to its own tail. Used to tell two atoms from one, with no `Nat`. -/
theorem cons_ne_tail {α : Type u} (a b : α) (l : List α) : (a :: b :: l) ≠ (b :: l) := by
  intro h
  injection h with _ ht
  cases ht

/-- Structural rewrites: unit laws, associativity, interchange, and rewriting in context. -/
inductive Rewrite : {X Y : Screen} → Diagram X Y → Diagram X Y → Prop where
  | unitR {X Y : Screen} (d : Diagram X Y) : Rewrite (.seq d (.idn X)) d
  | unitL {X Y : Screen} (d : Diagram X Y) : Rewrite (.seq (.idn Y) d) d
  | assoc {W X Y Z : Screen} (d₃ : Diagram Y Z) (d₂ : Diagram X Y) (d₁ : Diagram W X) :
      Rewrite (.seq (.seq d₃ d₂) d₁) (.seq d₃ (.seq d₂ d₁))
  | interchange {X₁ K₁ Y₁ X₂ K₂ Y₂ : Screen}
      (f₂ : Diagram K₁ Y₁) (f₁ : Diagram X₁ K₁) (g₂ : Diagram K₂ Y₂) (g₁ : Diagram X₂ K₂) :
      Rewrite (.par (.seq f₂ f₁) (.seq g₂ g₁)) (.seq (.par f₂ g₂) (.par f₁ g₁))
  | seqL {X K Y : Screen} {d₂ d₂' : Diagram K Y} (d₁ : Diagram X K) (h : Rewrite d₂ d₂') :
      Rewrite (.seq d₂ d₁) (.seq d₂' d₁)
  | seqR {X K Y : Screen} {d₁ d₁' : Diagram X K} (d₂ : Diagram K Y) (h : Rewrite d₁ d₁') :
      Rewrite (.seq d₂ d₁) (.seq d₂ d₁')
  | parL {X₁ Y₁ X₂ Y₂ : Screen} {d₁ d₁' : Diagram X₁ Y₁} (d₂ : Diagram X₂ Y₂)
      (h : Rewrite d₁ d₁') : Rewrite (.par d₁ d₂) (.par d₁' d₂)
  | parR {X₁ Y₁ X₂ Y₂ : Screen} {d₂ d₂' : Diagram X₂ Y₂} (d₁ : Diagram X₁ Y₁)
      (h : Rewrite d₂ d₂') : Rewrite (.par d₁ d₂) (.par d₁ d₂')

/-- A rewrite keeps the units, up to order. It does not create, delete, or merge one. -/
theorem Rewrite.atoms_perm {X Y : Screen} {d d' : Diagram X Y} (h : Rewrite d d') :
    AtomPerm d.atoms d'.atoms := by
  induction h with
  | unitR d =>
    simp only [Diagram.atoms, List.nil_append]
    exact .refl
  | unitL d =>
    simp only [Diagram.atoms, List.append_nil]
    exact .refl
  | assoc d₃ d₂ d₁ =>
    exact .of_eq (List.append_assoc d₁.atoms d₂.atoms d₃.atoms).symm
  | interchange f₂ f₁ g₂ g₁ =>
    exact atomPerm_mid_swap f₁.atoms f₂.atoms g₁.atoms g₂.atoms
  | seqL _ _ ih =>
    exact AtomPerm.append .refl ih
  | seqR _ _ ih =>
    exact AtomPerm.append ih .refl
  | parL _ _ ih =>
    exact AtomPerm.append ih .refl
  | parR _ _ ih =>
    exact AtomPerm.append .refl ih

/-- Every rewrite preserves compiled behaviour, up to `Lens.Iso`. -/
theorem Rewrite.compile_iso {X Y : Screen} {d d' : Diagram X Y} (h : Rewrite d d') :
    Nonempty (Lens.Iso d.compile d'.compile) := by
  induction h with
  | unitR d => exact ⟨Lens.comp_id_right d.compile⟩
  | unitL d => exact ⟨Lens.comp_id_left d.compile⟩
  | assoc d₃ d₂ d₁ => exact ⟨Lens.comp_assoc d₃.compile d₂.compile d₁.compile⟩
  | interchange f₂ f₁ g₂ g₁ =>
    exact ⟨Lens.interchange_law f₂.compile f₁.compile g₂.compile g₁.compile⟩
  | seqL _ _ ih => exact ih.elim (fun i => ⟨Lens.isoSeq (Lens.Iso.refl _) i⟩)
  | seqR _ _ ih => exact ih.elim (fun i => ⟨Lens.isoSeq i (Lens.Iso.refl _)⟩)
  | parL _ _ ih => exact ih.elim (fun i => ⟨Lens.isoPar i (Lens.Iso.refl _)⟩)
  | parR _ _ ih => exact ih.elim (fun i => ⟨Lens.isoPar (Lens.Iso.refl _) i⟩)

/-- W10. `Lens.Iso` collapses a unit wired to an identity lens. The diagram that still
names that identity as an atom keeps both atoms. -/
theorem w10_contrast {X Y : Screen} (e : Lens X Y) :
    Nonempty (Lens.Iso (Lens.comp e (Lens.id X)) e) ∧
      (Diagram.seq (.atom e) (.atom (Lens.id X))).atoms ≠ (Diagram.atom e).atoms := by
  refine ⟨⟨Lens.comp_id_right e⟩, ?_⟩
  intro h
  simp only [Diagram.atoms] at h
  exact cons_ne_tail (α := Atom) ⟨X, X, Lens.id X⟩ ⟨X, Y, e⟩ [] h

/-! ### Scale paths on the cone

An up cell is an exterior step. A down cell is a strict-interior step. `HasDown` is a
proposition, not a count. -/

inductive ScaleCell (Λ : ConeLevels) (Γ : Λ.P → Screen) : Λ.P → Λ.P → Type 1 where
  | up {x k : Λ.P} (h : Ext Λ (x, k)) (e : Lens (Γ x) (Γ k)) : ScaleCell Λ Γ x k
  | down {x k : Λ.P} (h : StrictInt Λ (x, k)) (e : Lens (Γ x) (Γ k)) : ScaleCell Λ Γ x k

def ScaleCell.lens {Λ : ConeLevels} {Γ : Λ.P → Screen} {x y : Λ.P} :
    ScaleCell Λ Γ x y → Lens (Γ x) (Γ y)
  | .up _ e => e
  | .down _ e => e

inductive ScalePath (Λ : ConeLevels) (Γ : Λ.P → Screen) : Λ.P → Λ.P → Type 1 where
  | nil (x : Λ.P) : ScalePath Λ Γ x x
  | cons {x k y : Λ.P} (c : ScaleCell Λ Γ x k) (p : ScalePath Λ Γ k y) : ScalePath Λ Γ x y

def ScalePath.compile {Λ : ConeLevels} {Γ : Λ.P → Screen} :
    {x y : Λ.P} → ScalePath Λ Γ x y → Lens (Γ x) (Γ y)
  | _, _, .nil x => Lens.id (Γ x)
  | _, _, .cons c p => Lens.comp p.compile c.lens

/-- The path contains a strict-interior cell. -/
def HasDown {Λ : ConeLevels} {Γ : Λ.P → Screen} :
    {x y : Λ.P} → ScalePath Λ Γ x y → Prop
  | _, _, .nil _ => False
  | _, _, .cons (.down _ _) _ => True
  | _, _, .cons (.up _ _) p => HasDown p

/-- Deciding `HasDown` by walking the path. The decision is the path, not a choice. -/
def HasDown.decide {Λ : ConeLevels} {Γ : Λ.P → Screen} {x y : Λ.P}
    (p : ScalePath Λ Γ x y) : Decidable (HasDown p) :=
  match p with
  | .nil _ => isFalse (fun h => h)
  | .cons (.down _ _) _ => isTrue trivial
  | .cons (.up _ _) p => HasDown.decide p

/-- Some up cell climbs strictly: the backward rail is off. -/
def Climbs {Λ : ConeLevels} {Γ : Λ.P → Screen} :
    {x y : Λ.P} → ScalePath Λ Γ x y → Prop
  | _, _, .nil _ => False
  | _, _, .cons (.up (x := x) (k := k) _ _) p => Λ.le k x = false ∨ Climbs p
  | _, _, .cons (.down _ _) p => Climbs p

theorem up_only_le {Λ : ConeLevels} {Γ : Λ.P → Screen} {x y : Λ.P}
    (p : ScalePath Λ Γ x y) (hn : ¬ HasDown p) : Λ.le x y = true := by
  induction p with
  | nil x => exact Λ.refl x
  | cons c tail ih =>
    cases c with
    | down _ _ => exact False.elim (hn trivial)
    | up h _ => exact Λ.trans h.2 (ih (fun hd => hn hd))

theorem up_only_ne {Λ : ConeLevels} {Γ : Λ.P → Screen} :
    {x y : Λ.P} → (p : ScalePath Λ Γ x y) → ¬ HasDown p → Climbs p → x ≠ y
  | _, _, .nil _, _, hc => False.elim hc
  | _, _, .cons (.down _ _) _, hn, _ => False.elim (hn trivial)
  | x, y, .cons (.up (k := k) h _) tail, hn, hc => by
    have hn' : ¬ HasDown tail := fun hd => hn hd
    have hle : Λ.le x k = true := h.2
    cases hc with
    | inl hstrict =>
      intro heq
      have ht : Λ.le k y = true := up_only_le tail hn'
      have hback : Λ.le k x = true := by
        rw [← heq] at ht
        exact ht
      rw [hback] at hstrict
      cases hstrict
    | inr htail =>
      intro heq
      have hk : k ≠ y := up_only_ne tail hn' htail
      have ht : Λ.le k y = true := up_only_le tail hn'
      have hback : Λ.le k x = true := by
        rw [← heq] at ht
        exact ht
      exact hk ((Λ.antisymm hle hback).symm.trans heq)

/-- A closed path that climbs strictly has a strict-interior cell. -/
theorem scale_loop_needs_interior_cell {Λ : ConeLevels} {Γ : Λ.P → Screen} {x : Λ.P}
    (p : ScalePath Λ Γ x x) (hc : Climbs p) : HasDown p :=
  match HasDown.decide p with
  | isTrue h => h
  | isFalse hn => False.elim ((up_only_ne p hn hc) rfl)

/-- An up-only step has no interior cell. Its compiled unit still carries the reply back. -/
theorem up_only_path_still_replies {Λ : ConeLevels} {Γ : Λ.P → Screen} {x k : Λ.P}
    (h : Ext Λ (x, k)) (e : Lens (Γ x) (Γ k)) :
    ¬ HasDown (ScalePath.cons (.up h e) (.nil k)) ∧
      ∀ (s : e.S) (a : (Γ x).A) (r : (Γ k).R),
        ((ScalePath.cons (.up h e) (.nil k)).compile.upd (s, ()) a r).1 = (e.upd s a r).1 :=
  ⟨fun hd => hd, fun _ _ _ => rfl⟩

/-! ## §5. The cell on the wires -/

/-- A cut that carries one cell in each direction. -/
def cellCut : Screen := ⟨Cell4, Cell4⟩

/-- A unit with no state that multiplies by `g` in both directions. -/
def gate (g : Cell4) : Lens cellCut cellCut where
  S := Unit
  act := fun _ x => Cell4.mul g x
  upd := fun _ _ r => (Cell4.mul g r, ())

/-- A unit with a state: it merges into its state everything that passes. -/
def latch : Lens cellCut cellCut where
  S := Cell4
  act := fun s x => Cell4.add s x
  upd := fun s x r => (Cell4.add s r, Cell4.add s (Cell4.add x r))

/-- The domain "nothing above `c`". -/
def below (c : Cell4) : Dom cellCut where
  validA := fun x => Cell4.le x c
  validR := fun r => Cell4.le r c

/-- A pure gate is certified: it carries "below `c`" to "below `g·c`", and back. -/
theorem gate_certified (g c : Cell4) (hg : Cell4.Pure g) :
    Certified (gate g) () (below c) (below (Cell4.mul g c)) :=
  ⟨fun _ => True, trivial,
    { act_closed := fun _ x _ hx => Cell4.le_mul_mono g x c hx
      upd_closed := fun _ _ r _ _ hr => by
        have h := Cell4.le_mul_mono g r (Cell4.mul g c) hr
        rw [Cell4.pure_mul_cancel g c hg] at h
        exact ⟨h, trivial⟩ }⟩

/-- The latch is certified at every state below `c`. -/
theorem latch_certified (c s₀ : Cell4) (h : Cell4.le s₀ c) :
    Certified latch s₀ (below c) (below c) :=
  ⟨fun s => Cell4.le s c, h,
    { act_closed := fun s x hs hx => Cell4.le_add s x c hs hx
      upd_closed := fun s x r hs hx hr =>
        ⟨Cell4.le_add s r c hs hr, Cell4.le_add s _ c hs (Cell4.le_add x r c hx hr)⟩ }⟩

/-- THE CERTIFICATE IS NOT EMPTY. The same latch, started at the opposite state, has no
certificate for the same domain. -/
theorem latch_not_certified : ¬ Certified latch Cell4.isNot (below Cell4.is) (below Cell4.is) := by
  intro ⟨inv, h0, p⟩
  have hv : Cell4.le Cell4.neither Cell4.is := by decide
  have h : Cell4.le (Cell4.add Cell4.isNot Cell4.neither) Cell4.is :=
    p.act_closed Cell4.isNot Cell4.neither h0 hv
  revert h
  decide

/-- Diagram, compile and certificate together: a mirror gate wired into a latch. -/
theorem mirror_then_latch_certified :
    Certified (Diagram.seq (.atom latch) (.atom (gate Cell4.isNot))).compile ((), Cell4.neither)
      (below Cell4.is) (below Cell4.isNot) :=
  certified_seq (gate_certified Cell4.isNot Cell4.is (.inr rfl))
    (latch_certified Cell4.isNot Cell4.neither (by decide))

/-- A path: a list of gate labels, first gate first. -/
def pathDiagram : List Cell4 → Diagram cellCut cellCut
  | [] => .idn cellCut
  | g :: p => .seq (pathDiagram p) (.atom (gate g))

/-- What a path does in total: the product of its labels. -/
def hol : List Cell4 → Cell4
  | [] => Cell4.is
  | g :: p => Cell4.mul (hol p) g

/-- The compiled path multiplies by the product of its labels, at every state. -/
theorem path_act : ∀ (p : List Cell4) (s : (pathDiagram p).compile.S) (x : Cell4),
    (pathDiagram p).compile.act s x = Cell4.mul (hol p) x
  | [], _, x => (Cell4.one_mul x).symm
  | g :: p, s, x => by
    show (pathDiagram p).compile.act s.2 (Cell4.mul g x) = Cell4.mul (Cell4.mul (hol p) g) x
    rw [path_act p s.2 (Cell4.mul g x), Cell4.mul_assoc]

/-- The units of a path are its gates, one for one, in order. -/
theorem path_atoms : ∀ p : List Cell4,
    (pathDiagram p).atoms = p.map (fun g => (⟨cellCut, cellCut, gate g⟩ : Atom))
  | [] => rfl
  | g :: p => by
    show [(⟨cellCut, cellCut, gate g⟩ : Atom)] ++ (pathDiagram p).atoms = _
    rw [path_atoms p]
    rfl

/-- A path all of whose labels are units. -/
def PurePath : List Cell4 → Prop
  | [] => True
  | g :: p => Cell4.Pure g ∧ PurePath p

theorem hol_pure : ∀ p : List Cell4, PurePath p → Cell4.Pure (hol p)
  | [], _ => .inl rfl
  | _ :: p, h => Cell4.pure_mul _ _ (hol_pure p h.2) h.1

/-- Two parallel paths from one input, merged at the far cut. -/
def compare (p q : List Cell4) (x : Cell4) : Cell4 :=
  Cell4.add (Cell4.mul (hol p) x) (Cell4.mul (hol q) x)

/-- `compare` is what the diagram does: put the two paths side by side, feed both the same
input, and merge the two outputs. -/
theorem compare_is_par (p q : List Cell4)
    (s : (Diagram.par (pathDiagram p) (pathDiagram q)).compile.S) (x : Cell4) :
    Cell4.add ((Diagram.par (pathDiagram p) (pathDiagram q)).compile.act s (x, x)).1
      ((Diagram.par (pathDiagram p) (pathDiagram q)).compile.act s (x, x)).2 = compare p q x := by
  show Cell4.add ((pathDiagram p).compile.act s.1 x) ((pathDiagram q).compile.act s.2 x) = _
  rw [path_act, path_act]
  rfl

/-- AGREE. Two pure paths merge to a unit exactly when their products are equal. -/
theorem compare_agree_iff (p q : List Cell4) (x : Cell4)
    (hp : PurePath p) (hq : PurePath q) (hx : Cell4.Pure x) :
    Cell4.Pure (compare p q x) ↔ hol p = hol q :=
  (Cell4.pure_merge _ _ x (hol_pure p hp) (hol_pure q hq) hx).1

/-- CONFLICT. Two pure paths merge to `both` exactly when their products differ. -/
theorem compare_conflict_iff (p q : List Cell4) (x : Cell4)
    (hp : PurePath p) (hq : PurePath q) (hx : Cell4.Pure x) :
    compare p q x = Cell4.both ↔ hol p ≠ hol q :=
  (Cell4.pure_merge _ _ x (hol_pure p hp) (hol_pure q hq) hx).2

/-- A flip of the shared input passes through the comparison. -/
theorem compare_flip (p q : List Cell4) (g x : Cell4) :
    compare p q (Cell4.mul g x) = Cell4.mul g (compare p q x) :=
  Cell4.flip_through (hol p) (hol q) g x

/-- COMMON-MODE BLINDNESS. A pure flip shared by both paths changes neither verdict. -/
theorem shared_flip_blind (p q : List Cell4) (g x : Cell4) (hg : Cell4.Pure g) :
    (compare p q (Cell4.mul g x) = Cell4.both ↔ compare p q x = Cell4.both) ∧
    (Cell4.Pure (compare p q (Cell4.mul g x)) ↔ Cell4.Pure (compare p q x)) := by
  rw [compare_flip]
  exact ⟨Cell4.pure_mul_both_iff g _ hg, Cell4.pure_mul_pure_iff g _ hg⟩

/-- ONE-SIDED FLIP. A pure path, compared with itself plus one extra mirror, gives `both`. -/
theorem one_sided_flip_is_tension (p : List Cell4) (x : Cell4)
    (hp : PurePath p) (hx : x ≠ Cell4.neither) :
    compare p (Cell4.isNot :: p) x = Cell4.both :=
  Cell4.one_sided (hol p) x (hol_pure p hp) hx

/-! ## §6. The one-way ledger -/

/-- The status of one arrived obligation. -/
inductive Status where
  | M | J | C | S
  deriving DecidableEq

/-- The quiet moves of one obligation: M → J → S and C → S. There is no move into C. -/
inductive Quiet : Status → Status → Prop where
  | engage : Quiet .M .J
  | burn   : Quiet .J .S
  | relax  : Quiet .C .S

/-- One obligation cannot move for ever. -/
theorem quiet_wellFounded : WellFounded (fun b a : Status => Quiet a b) := by
  have hS : Acc (fun b a : Status => Quiet a b) .S := ⟨_, fun y h => by cases h⟩
  have hJ : Acc (fun b a : Status => Quiet a b) .J := ⟨_, fun y h => by cases h; exact hS⟩
  have hC : Acc (fun b a : Status => Quiet a b) .C := ⟨_, fun y h => by cases h; exact hS⟩
  have hM : Acc (fun b a : Status => Quiet a b) .M := ⟨_, fun y h => by cases h; exact hJ⟩
  exact ⟨fun a => by cases a <;> assumption⟩

/-- A FINITE ledger: a list of statuses. One entry moves at a time. -/
inductive LStep : List Status → List Status → Prop where
  | here {a b : Status} (l : List Status) : Quiet a b → LStep (a :: l) (b :: l)
  | there (a : Status) {l l' : List Status} : LStep l l' → LStep (a :: l) (a :: l')

theorem acc_cons {a : Status} (ha : Acc (fun b a : Status => Quiet a b) a) :
    ∀ {l : List Status}, Acc (fun l' l => LStep l l') l →
      Acc (fun l' l => LStep l l') (a :: l) := by
  induction ha with
  | intro a _ iha =>
    intro l hl
    induction hl with
    | intro l hl' ihl =>
      constructor
      intro y hy
      cases hy with
      | here _ hq => exact iha _ hq (Acc.intro l hl')
      | there _ hs => exact ihl _ hs

/-- EXPLICIT HYPOTHESIS: finiteness. A finite ledger with no fresh arrival cannot move for
ever. -/
theorem finite_ledger_wellFounded : WellFounded (fun l' l => LStep l l') := by
  constructor
  intro l
  induction l with
  | nil => exact ⟨_, fun y h => by cases h⟩
  | cons a l ih => exact acc_cons (quiet_wellFounded.apply a) ih

/-- One step of one obligation: arrive (as C or as M), or make a quiet move. -/
inductive OStep : Option Status → Option Status → Prop where
  | pass : OStep none (some .C)
  | fail : OStep none (some .M)
  | quiet {a b : Status} : Quiet a b → OStep (some a) (some b)

/-- One move of a ledger over any type of obligations: one obligation steps, the rest stay. -/
def Move {O : Type} (cfg : O → Option Status) (o : O) (cfg' : O → Option Status) : Prop :=
  OStep (cfg o) (cfg' o) ∧ ∀ o', cfg' o' = cfg o' ∨ o' = o

theorem ostep_inv {x y : Option Status} (h : OStep x y) :
    (x = none ∧ (y = some .C ∨ y = some .M)) ∨ (∃ a b, x = some a ∧ y = some b ∧ Quiet a b) := by
  cases h with
  | pass => exact .inl ⟨rfl, .inl rfl⟩
  | fail => exact .inl ⟨rfl, .inr rfl⟩
  | quiet q => exact .inr ⟨_, _, rfl, rfl, q⟩

/-- Second Law: a spent obligation stays spent. -/
theorem slack_is_a_trap {O : Type} {cfg cfg' : O → Option Status} {o o₁ : O}
    (h : Move cfg o cfg') (hs : cfg o₁ = some .S) : cfg' o₁ = some .S := by
  cases h.2 o₁ with
  | inl same => rw [same]; exact hs
  | inr eq =>
    subst eq
    cases ostep_inv h.1 with
    | inl h1 => rw [hs] at h1; cases h1.1
    | inr h1 =>
      obtain ⟨a, b, ha, _, q⟩ := h1
      have e : some a = some Status.S := ha.symm.trans hs
      cases e
      cases q

/-- First Law: an arrived obligation never disappears. -/
theorem arrived_stays_arrived {O : Type} {cfg cfg' : O → Option Status} {o o₁ : O}
    (h : Move cfg o cfg') (ha : cfg o₁ ≠ none) : cfg' o₁ ≠ none := by
  cases h.2 o₁ with
  | inl same => rw [same]; exact ha
  | inr eq =>
    subst eq
    intro hn
    cases ostep_inv h.1 with
    | inl h1 => exact ha h1.1
    | inr h1 =>
      obtain ⟨a, b, _, hb, _⟩ := h1
      rw [hn] at hb
      cases hb

/-- A constraint is either old or freshly arrived. -/
theorem constraint_only_from_fresh {O : Type} {cfg cfg' : O → Option Status} {o o₁ : O}
    (h : Move cfg o cfg') (hc : cfg' o₁ = some .C) : cfg o₁ = some .C ∨ cfg o₁ = none := by
  cases h.2 o₁ with
  | inl same => left; rw [← same]; exact hc
  | inr eq =>
    subst eq
    cases ostep_inv h.1 with
    | inl h1 => exact .inr h1.1
    | inr h1 =>
      obtain ⟨a, b, _, hb, q⟩ := h1
      have e : some b = some Status.C := hb.symm.trans hc
      cases e
      cases q

/-- LESSON KEPT. Mismatch and flux never become constraint, in any ledger move. -/
theorem mismatch_buys_nothing {O : Type} {cfg cfg' : O → Option Status} {o o₁ : O}
    (h : Move cfg o cfg') (hm : cfg o₁ = some .M ∨ cfg o₁ = some .J) : cfg' o₁ ≠ some .C := by
  intro hc
  cases constraint_only_from_fresh h hc with
  | inl h1 => cases hm with
    | inl h2 => rw [h1] at h2; cases h2
    | inr h2 => rw [h1] at h2; cases h2
  | inr h1 => cases hm with
    | inl h2 => rw [h1] at h2; cases h2
    | inr h2 => rw [h1] at h2; cases h2

/-- Any number of quiet moves of one obligation. -/
inductive QStar : Status → Status → Prop where
  | refl (a : Status) : QStar a a
  | step {a b c : Status} : Quiet a b → QStar b c → QStar a c

/-- From M the only futures are M, J and S. -/
theorem mismatch_future {s : Status} (h : QStar .M s) : s = .M ∨ s = .J ∨ s = .S := by
  cases h with
  | refl => exact .inl rfl
  | step q h1 =>
    cases q
    cases h1 with
    | refl => exact .inr (.inl rfl)
    | step q2 h2 =>
      cases q2
      cases h2 with
      | refl => exact .inr (.inr rfl)
      | step q3 _ => cases q3

/-- From C the only futures are C and S. -/
theorem constraint_future {s : Status} (h : QStar .C s) : s = .C ∨ s = .S := by
  cases h with
  | refl => exact .inl rfl
  | step q h1 =>
    cases q
    cases h1 with
    | refl => exact .inr rfl
    | step q2 _ => cases q2

/-- Every status can reach S. -/
theorem all_reach_slack (a : Status) : QStar a .S := by
  cases a
  · exact .step .engage (.step .burn (.refl _))
  · exact .step .burn (.refl _)
  · exact .step .relax (.refl _)
  · exact .refl _

/-! ### What a probe at a cut hands to the ledger -/

/-- A fresh probe reads the cell at a cut. `neither`: nothing arrives. A unit: a constraint
arrives. `both`: a mismatch arrives. -/
def birth (c : Cell4) : Option Status :=
  match c with
  | ⟨false, false⟩ => none
  | ⟨true, true⟩ => some .M
  | ⟨true, false⟩ => some .C
  | ⟨false, true⟩ => some .C

theorem birth_M_iff (c : Cell4) : birth c = some .M ↔ c = Cell4.both := by cell1 c
theorem birth_C_iff (c : Cell4) : birth c = some .C ↔ Cell4.Pure c := by cell1 c
theorem birth_none_iff (c : Cell4) : birth c = none ↔ c = Cell4.neither := by cell1 c

/-- Whatever a probe delivers is a legal arrival of the ledger. -/
theorem birth_is_arrival (c : Cell4) (h : c ≠ Cell4.neither) : OStep none (birth c) := by
  obtain ⟨p, n⟩ := c
  cases p <;> cases n
  · exact absurd rfl h
  · exact .pass
  · exact .pass
  · exact .fail

/-- The ledger cannot see a pure flip of the cell. -/
theorem birth_blind (g c : Cell4) (hg : Cell4.Pure g) : birth (Cell4.mul g c) = birth c := by
  revert hg
  cell2 g c

/-- TENSION TO LEDGER. A mismatch arrives exactly when the two pure paths differ. -/
theorem probe_conflict_iff (p q : List Cell4) (x : Cell4)
    (hp : PurePath p) (hq : PurePath q) (hx : Cell4.Pure x) :
    birth (compare p q x) = some .M ↔ hol p ≠ hol q :=
  (birth_M_iff _).trans (compare_conflict_iff p q x hp hq hx)

/-- A constraint arrives exactly when the two pure paths agree. -/
theorem probe_agree_iff (p q : List Cell4) (x : Cell4)
    (hp : PurePath p) (hq : PurePath q) (hx : Cell4.Pure x) :
    birth (compare p q x) = some .C ↔ hol p = hol q :=
  (birth_C_iff _).trans (compare_agree_iff p q x hp hq hx)

/-- A probe of two pure paths with a pure input always delivers an obligation. -/
theorem probe_arrives (p q : List Cell4) (x : Cell4)
    (hp : PurePath p) (hq : PurePath q) (hx : Cell4.Pure x) :
    birth (compare p q x) ≠ none := by
  intro h
  exact Cell4.pure_merge_arrives _ _ x (hol_pure p hp) (hol_pure q hq) hx ((birth_none_iff _).mp h)

/-- A flip shared by both paths delivers the same obligation. -/
theorem probe_blind_to_shared_flip (p q : List Cell4) (g x : Cell4) (hg : Cell4.Pure g) :
    birth (compare p q (Cell4.mul g x)) = birth (compare p q x) := by
  rw [compare_flip]
  exact birth_blind g _ hg

/-- NO LOOPHOLE. An obligation born from `both` never becomes a constraint. Its only futures
are M, J and S. -/
theorem tension_never_becomes_constraint {c : Cell4} {s₀ s : Status}
    (hb : birth c = some s₀) (hc : c = Cell4.both) (h : QStar s₀ s) : s ≠ .C := by
  subst hc
  have e : s₀ = .M := by
    have h' : some Status.M = some s₀ := hb
    cases h'
    rfl
  subst e
  intro hs
  cases mismatch_future h with
  | inl h1 => rw [h1] at hs; cases hs
  | inr h1 =>
    cases h1 with
    | inl h2 => rw [h2] at hs; cases hs
    | inr h2 => rw [h2] at hs; cases hs

/-! ### Flat labels on a graph

Edge labels are pure cells. Flat means every one-stop detour agrees with the direct edge.
Because a pure cell is its own inverse, a potential is a pure value at each vertex, and the
edge is the product of the two values. The two-element group is commutative, so the old
"2×2 charge is not zero" does not live here. -/

/-- Every one-stop detour agrees with the direct edge. -/
def Flat {V : Type} (α : V → V → Cell4) : Prop :=
  ∀ x k y, Cell4.mul (α x k) (α k y) = α x y

/-- A pure value at each vertex whose pairwise products are the edges. -/
def Potential {V : Type} (α : V → V → Cell4) : Prop :=
  ∃ φ : V → Cell4, (∀ v, Cell4.Pure (φ v)) ∧ ∀ x y, α x y = Cell4.mul (φ x) (φ y)

theorem potential_implies_flat {V : Type} (φ : V → Cell4) (hφ : ∀ v, Cell4.Pure (φ v))
    (x k y : V) :
    Cell4.mul (Cell4.mul (φ x) (φ k)) (Cell4.mul (φ k) (φ y)) = Cell4.mul (φ x) (φ y) := by
  rw [Cell4.mul_assoc (φ x) (φ k) (Cell4.mul (φ k) (φ y)),
    ← Cell4.mul_assoc (φ k) (φ k) (φ y), Cell4.pure_self_inverse (φ k) (hφ k),
    Cell4.one_mul]

theorem flat_implies_potential {V : Type} (α : V → V → Cell4) (v₀ : V)
    (hp : ∀ u v, Cell4.Pure (α u v)) (hf : Flat α) :
    ∃ φ : V → Cell4, (∀ v, Cell4.Pure (φ v)) ∧ ∀ x y, α x y = Cell4.mul (φ x) (φ y) := by
  refine ⟨fun v => α v₀ v, fun v => hp _ _, fun x y => ?_⟩
  have h := hf v₀ x y
  have h2 := congrArg (fun z => Cell4.mul (α v₀ x) z) h
  rw [Cell4.pure_mul_cancel (α v₀ x) (α x y) (hp v₀ x)] at h2
  exact h2

/-- Flat labels are exactly the pure potentials. The basepoint is used to build `φ`. -/
theorem potential_iff_flat {V : Type} (α : V → V → Cell4) (v₀ : V)
    (hp : ∀ u v, Cell4.Pure (α u v)) :
    Flat α ↔ Potential α := by
  constructor
  · intro hf
    exact flat_implies_potential α v₀ hp hf
  · intro ⟨φ, hφ, hα⟩
    intro x k y
    rw [hα x k, hα k y, hα x y]
    exact potential_implies_flat φ hφ x k y

/-- A pure gauge `φ v ↦ g * φ v` leaves every edge product unchanged. -/
theorem pure_gauge_invariant {V : Type} (g : Cell4) (hg : Cell4.Pure g) (φ : V → Cell4)
    (x y : V) :
    Cell4.mul (Cell4.mul g (φ x)) (Cell4.mul g (φ y)) = Cell4.mul (φ x) (φ y) := by
  rw [Cell4.mul_assoc g (φ x) (Cell4.mul g (φ y)),
    ← Cell4.mul_assoc (φ x) g (φ y), Cell4.mul_comm (φ x) g,
    Cell4.mul_assoc g (φ x) (φ y), ← Cell4.mul_assoc g g (Cell4.mul (φ x) (φ y)),
    Cell4.pure_self_inverse g hg, Cell4.one_mul]

/-- The gate list of a vertex path `x → ks → y`. The direct edge is the empty list. -/
def pathGates {V : Type} (α : V → V → Cell4) (x : V) : List V → V → List Cell4
  | [], y => [α x y]
  | k :: ks, y => α x k :: pathGates α k ks y

theorem pathGates_pure {V : Type} (α : V → V → Cell4) (hp : ∀ u v, Cell4.Pure (α u v))
    (x : V) (ks : List V) (y : V) : PurePath (pathGates α x ks y) := by
  induction ks generalizing x with
  | nil => exact ⟨hp x y, trivial⟩
  | cons k ks ih => exact ⟨hp x k, ih k⟩

theorem hol_flat {V : Type} (α : V → V → Cell4)
    (hf : Flat α) (x : V) (ks : List V) (y : V) :
    hol (pathGates α x ks y) = α x y := by
  induction ks generalizing x with
  | nil =>
    show Cell4.mul (hol []) (α x y) = α x y
    rw [hol, Cell4.one_mul]
  | cons k ks ih =>
    rw [pathGates, hol, ih k, Cell4.mul_comm, hf x k y]

/-- FLAT, COMPARE, BIRTH. For pure edge labels these three say the same thing.
Flat labels. No two paths that share their ends compare to `both`. No such comparison
is born as mismatch. -/
theorem flat_compare_birth {V : Type} (α : V → V → Cell4)
    (hp : ∀ u v, Cell4.Pure (α u v)) :
    (Flat α ↔ ∀ x ks₁ ks₂ y,
        compare (pathGates α x ks₁ y) (pathGates α x ks₂ y) Cell4.is ≠ Cell4.both) ∧
    ((∀ x ks₁ ks₂ y,
        compare (pathGates α x ks₁ y) (pathGates α x ks₂ y) Cell4.is ≠ Cell4.both) ↔
      ∀ x ks₁ ks₂ y,
        birth (compare (pathGates α x ks₁ y) (pathGates α x ks₂ y) Cell4.is) ≠ some Status.M) := by
  constructor
  · constructor
    · intro hf x ks₁ ks₂ y hboth
      have hc := compare_conflict_iff (pathGates α x ks₁ y) (pathGates α x ks₂ y) Cell4.is
        (pathGates_pure α hp x ks₁ y) (pathGates_pure α hp x ks₂ y) (.inl rfl)
      rw [hol_flat α hf x ks₁ y, hol_flat α hf x ks₂ y] at hc
      exact (hc.mp hboth) rfl
    · intro hagree
      intro x k y
      have hne := hagree x [] [k] y
      have hc := compare_conflict_iff (pathGates α x [] y) (pathGates α x [k] y) Cell4.is
        (pathGates_pure α hp x [] y) (pathGates_pure α hp x [k] y) (.inl rfl)
      have heq : hol (pathGates α x [] y) = hol (pathGates α x [k] y) := by
        by_cases hq : hol (pathGates α x [] y) = hol (pathGates α x [k] y)
        · exact hq
        · exact False.elim (hne (hc.mpr hq))
      have hleft : hol (pathGates α x [] y) = α x y := by
        show Cell4.mul (hol []) (α x y) = α x y
        rw [hol, Cell4.one_mul]
      have hright : hol (pathGates α x [k] y) = Cell4.mul (α k y) (α x k) := by
        show Cell4.mul (hol [α k y]) (α x k) = _
        rw [show hol [α k y] = α k y from by
          show Cell4.mul (hol []) (α k y) = α k y
          rw [hol, Cell4.one_mul]]
      rw [hleft, hright] at heq
      exact (Cell4.mul_comm (α x k) (α k y)).trans heq.symm
  · constructor
    · intro h x ks₁ ks₂ y hb
      exact h x ks₁ ks₂ y ((birth_M_iff _).mp hb)
    · intro h x ks₁ ks₂ y hc
      exact h x ks₁ ks₂ y ((birth_M_iff _).mpr hc)

/-! ## §7. Motion -/

/-- `t` is reached from `s` by repeating `T`. -/
inductive Reach {St : Type} (T : St → St) : St → St → Prop where
  | refl (s : St) : Reach T s s
  | step {s t : St} : Reach T (T s) t → Reach T s t

theorem reach_trans {St : Type} {T : St → St} {a b c : St}
    (h₁ : Reach T a b) (h₂ : Reach T b c) : Reach T a c := by
  induction h₁ with
  | refl _ => exact h₂
  | step _ ih => exact .step (ih h₂)

theorem reach_tail {St : Type} {T : St → St} {a b : St} (h : Reach T a b) :
    Reach T a (T b) := by
  induction h with
  | refl s => exact .step (.refl _)
  | step _ ih => exact .step ih

theorem reach_cases {St : Type} {T : St → St} {a b : St} (h : Reach T a b) :
    a = b ∨ Reach T (T a) b := by
  cases h with
  | refl => left; rfl
  | step h' => right; exact h'

def Returns {St : Type} (T : St → St) (s : St) : Prop := Reach T (T s) s

/-- CIRCULATE: moves, and comes back. -/
def Circulates {St : Type} (T : St → St) (s : St) : Prop := T s ≠ s ∧ Returns T s

/-- SETTLE: reaches a state from which `agree` holds for ever. -/
def Settles {St : Type} (T : St → St) (agree : St → Prop) (s : St) : Prop :=
  ∃ t, Reach T s t ∧ ∀ u, Reach T t u → agree u

/-- ESCAPE: never agrees and never comes back. -/
def Escapes {St : Type} (T : St → St) (agree : St → Prop) (s : St) : Prop :=
  ∀ t, Reach T s t → ¬ agree t ∧ ¬ Returns T t

theorem returns_next {St : Type} {T : St → St} {s : St} (h : Returns T s) :
    Returns T (T s) := by
  cases reach_cases h with
  | inl e =>
    show Reach T (T (T s)) (T s)
    have e2 : T (T s) = T s := congrArg T e
    rw [e2]; exact .refl _
  | inr h2 => exact reach_tail h2

theorem reach_back {St : Type} {T : St → St} {s t : St} (h : Reach T s t) :
    Returns T s → Reach T t s := by
  induction h with
  | refl s => intro _; exact .refl s
  | step _ ih =>
    intro hret
    exact reach_trans (ih (returns_next hret)) hret

/-- An orbit that returns and also settles agrees already at its start. -/
theorem circulate_and_settle_force_agreement {St : Type} {T : St → St} {agree : St → Prop}
    {s : St} (hc : Returns T s) (hs : Settles T agree s) : agree s := by
  obtain ⟨t, hst, hall⟩ := hs
  exact hall s (reach_back hst hc)

theorem settle_not_escape {St : Type} {T : St → St} {agree : St → Prop} {s : St}
    (hs : Settles T agree s) : ¬ Escapes T agree s := by
  intro he
  obtain ⟨t, hst, hall⟩ := hs
  exact (he t hst).1 (hall t (.refl t))

theorem circulate_not_escape {St : Type} {T : St → St} {agree : St → Prop} {s : St}
    (hc : Circulates T s) : ¬ Escapes T agree s :=
  fun he => (he s (.refl s)).2 hc.2

theorem agree_spreads {St : Type} {T : St → St} {agree : St → Prop}
    (stable : ∀ s, agree s → agree (T s)) {s u : St} (h : Reach T s u) :
    agree s → agree u := by
  induction h with
  | refl _ => exact id
  | step _ ih => exact fun ha => ih (stable _ ha)

/-- EXPLICIT HYPOTHESES: agreement is decidable and stable, and disagreeing steps cannot go on
for ever. Then every start settles. No score is used. -/
theorem descent_settles {St : Type} {T : St → St} {agree : St → Prop}
    [DecidablePred agree] (stable : ∀ s, agree s → agree (T s))
    (wf : WellFounded (fun b a : St => ¬ agree a ∧ b = T a)) (s : St) :
    Settles T agree s := by
  induction s using wf.induction with
  | _ s ih =>
    by_cases h : agree s
    · exact ⟨s, .refl s, fun u hu => agree_spreads stable hu h⟩
    · obtain ⟨t, hr, hall⟩ := ih (T s) ⟨h, rfl⟩
      exact ⟨t, .step hr, hall⟩

/-- LESSON KEPT. The inner state of a unit CAN return. Only ledger statuses are one-way. -/
theorem unit_states_can_return : Circulates (fun b : Bool => !b) true :=
  ⟨by decide, .step (.refl true)⟩

/-! ### The cut reading along a run -/

/-- EXPLICIT HYPOTHESIS: the cell read at the cut only rises along a step. -/
def Monotone {St : Type} (T : St → St) (cut : St → Cell4) : Prop :=
  ∀ s, Cell4.le (cut s) (cut (T s))

theorem cut_rises {St : Type} {T : St → St} {cut : St → Cell4} (hm : Monotone T cut)
    {s t : St} (h : Reach T s t) : Cell4.le (cut s) (cut t) := by
  induction h with
  | refl s => exact Cell4.le_refl _
  | step _ ih => exact Cell4.le_trans _ _ _ (hm _) ih

/-- TENSION PERSISTS. Once the cut reads `both`, it reads `both` at every later state. -/
theorem tension_persists {St : Type} {T : St → St} {cut : St → Cell4} (hm : Monotone T cut)
    {s t : St} (h : Reach T s t) (hs : cut s = Cell4.both) : cut t = Cell4.both := by
  have hle := cut_rises hm h
  rw [hs] at hle
  exact Cell4.both_top _ hle

/-- So a run in tension never settles into "no tension". -/
theorem tension_blocks_agreement {St : Type} {T : St → St} {cut : St → Cell4}
    (hm : Monotone T cut) {s : St} (hs : cut s = Cell4.both) :
    ¬ Settles T (fun u => cut u ≠ Cell4.both) s := by
  intro ⟨t, hst, hall⟩
  exact hall t (.refl t) (tension_persists hm hst hs)

/-- A LOOP CANNOT ACCUMULATE. Along an orbit that returns, the cut reading never changes. -/
theorem circulate_keeps_cut {St : Type} {T : St → St} {cut : St → Cell4} (hm : Monotone T cut)
    {s t : St} (hc : Returns T s) (h : Reach T s t) : cut t = cut s :=
  Cell4.le_antisymm _ _ (cut_rises hm (reach_back h hc)) (cut_rises hm h)

/-- THE BOUND, WITHOUT A NUMBER. The cut reading cannot change three times along one run. -/
theorem cut_changes_at_most_twice {St : Type} {T : St → St} {cut : St → Cell4}
    (hm : Monotone T cut) {s a b c : St}
    (h₁ : Reach T s a) (h₂ : Reach T a b) (h₃ : Reach T b c)
    (n₁ : cut s ≠ cut a) (n₂ : cut a ≠ cut b) (n₃ : cut b ≠ cut c) : False :=
  Cell4.no_four_chain _ _ _ _ ⟨cut_rises hm h₁, n₁⟩ ⟨cut_rises hm h₂, n₂⟩ ⟨cut_rises hm h₃, n₃⟩

/-- The hypothesis is not empty, and a rise into tension happens: a unit that merges `isNot`
into its state at every step, read by its own state. -/
theorem riser_example :
    Monotone (fun s : Cell4 => Cell4.add s Cell4.isNot) (fun s => s) ∧
    Reach (fun s : Cell4 => Cell4.add s Cell4.isNot) Cell4.is Cell4.both ∧
    Cell4.add Cell4.both Cell4.isNot = Cell4.both :=
  ⟨fun s => Cell4.le_add_left s Cell4.isNot, .step (.refl Cell4.both), rfl⟩

/-- Circulation with a constant reading exists. -/
theorem circulate_example :
    Monotone (fun b : Bool => !b) (fun _ => Cell4.is) ∧ Circulates (fun b : Bool => !b) true :=
  ⟨fun _ => Cell4.le_refl _, unit_states_can_return⟩

/-! ## §7b. Traced feedback

A lens `(X ⊗ K) → (Y ⊗ K)` carries `K` in both directions: `K.A` forward in `act`, `K.R`
backward in `upd`. Closing the cut asks for a fixed point in each direction.

The forward guess, tested below: if the forward map on a `Cell4` cut is monotone, iteration
from `neither` reaches the least fixed point in three steps. `no_four_chain` is the bound.

The backward guess fails. Monotonicity of `act` says nothing about `upd`. There is a lens
whose forward map is constant, hence monotone, and whose backward map has no fixed point. -/

/-- Three iterations from `neither`. -/
def iter3 (f : Cell4 → Cell4) : Cell4 :=
  f (f (f Cell4.neither))

theorem iter3_fixed (f : Cell4 → Cell4)
    (hm : ∀ a b, Cell4.le a b → Cell4.le (f a) (f b)) :
    f (iter3 f) = iter3 f := by
  unfold iter3
  have s01 : Cell4.le Cell4.neither (f Cell4.neither) := Cell4.zero_add _
  have s12 : Cell4.le (f Cell4.neither) (f (f Cell4.neither)) := hm _ _ s01
  have s23 : Cell4.le (f (f Cell4.neither)) (f (f (f Cell4.neither))) := hm _ _ s12
  by_cases h01 : Cell4.neither = f Cell4.neither
  · rw [← h01, ← h01, ← h01]
    exact h01.symm
  · by_cases h12 : f Cell4.neither = f (f Cell4.neither)
    · rw [← h12, ← h12]
      exact h12.symm
    · have h23 : f (f Cell4.neither) = f (f (f Cell4.neither)) := by
        by_cases h23 : f (f Cell4.neither) = f (f (f Cell4.neither))
        · exact h23
        · exact False.elim (Cell4.no_four_chain Cell4.neither (f Cell4.neither)
            (f (f Cell4.neither)) (f (f (f Cell4.neither)))
            ⟨s01, h01⟩ ⟨s12, h12⟩ ⟨s23, h23⟩)
      exact congrArg f h23.symm

theorem iter3_least (f : Cell4 → Cell4)
    (hm : ∀ a b, Cell4.le a b → Cell4.le (f a) (f b))
    (z : Cell4) (hz : f z = z) : Cell4.le (iter3 f) z := by
  have h0 : Cell4.le Cell4.neither z := Cell4.zero_add z
  have h1 : Cell4.le (f Cell4.neither) z := by
    have h := hm _ _ h0
    rwa [hz] at h
  have h2 : Cell4.le (f (f Cell4.neither)) z := by
    have h := hm _ _ h1
    rwa [hz] at h
  have h3 : Cell4.le (f (f (f Cell4.neither))) z := by
    have h := hm _ _ h2
    rwa [hz] at h
  exact h3

/-- FORWARD HALF. A monotone self-map of the cell, started at `neither`, is at its least
fixed point after three steps. -/
theorem forward_monotone_settles (f : Cell4 → Cell4)
    (hm : ∀ a b, Cell4.le a b → Cell4.le (f a) (f b)) :
    f (iter3 f) = iter3 f ∧ ∀ z, f z = z → Cell4.le (iter3 f) z :=
  ⟨iter3_fixed f hm, fun z hz => iter3_least f hm z hz⟩

/-- Sends every cell to a different cell. `neither ↦ is ↦ isNot ↦ is`, and `both ↦ isNot`. -/
def oscillate (c : Cell4) : Cell4 := ⟨!c.pos, c.pos⟩

theorem oscillate_no_fix (c : Cell4) : oscillate c ≠ c := by
  cases c with
  | mk p n => cases p <;> cases n <;> intro h <;> cases h

theorem oscillate_not_monotone :
    ¬ ∀ a b, Cell4.le a b → Cell4.le (oscillate a) (oscillate b) := by
  intro h
  have hle : Cell4.le Cell4.neither Cell4.is := Cell4.zero_add _
  have hbad := h _ _ hle
  cases hbad

/-- A lens on two cell cuts. Forward output is constant, so the forward map is monotone.
Backward output on the traced cut is `oscillate`, which has no fixed point. -/
def openLoop : Lens (cellCut ⊗ₛ cellCut) (cellCut ⊗ₛ cellCut) where
  S := Unit
  act := fun _ _ => (Cell4.neither, Cell4.neither)
  upd := fun _ _ reply => ((Cell4.neither, oscillate reply.2), ())

theorem openLoop_forward_monotone (s : Unit) (_x : Cell4) :
    ∀ a b, Cell4.le a b →
      Cell4.le (openLoop.act s (x, a)).2 (openLoop.act s (x, b)).2 :=
  fun _ _ _ => Cell4.le_refl _

theorem backward_rail_misses_fixed_point (s : Unit) (x yr : Cell4) :
    ¬ ∃ kr, (openLoop.upd s (x, Cell4.neither) (yr, kr)).1.2 = kr := by
  intro ⟨kr, h⟩
  exact oscillate_no_fix kr h

/-! ### The guard

Both directions on `K` are named by a function that does not read the same-tick input on `K`.
`outK` ignores the forward `K` input. `backK` ignores the backward `K` input.
The data are functions, not a proposition, so closing the loop does not use choice. -/

structure GuardedOn {X Y : Screen} (K : Screen) (e : Lens (X ⊗ₛ K) (Y ⊗ₛ K)) where
  outK : e.S → X.A → K.A
  backK : e.S → X.A → K.A → Y.R → K.R
  act_out : ∀ s x k, (e.act s (x, k)).2 = outK s x
  upd_back : ∀ s x k yr kr, ((e.upd s (x, k) (yr, kr)).1).2 = backK s x k yr

/-- Juxtaposing any exterior unit with any interior unit is guarded.
The screens are arbitrary. Nothing here is `Unit`. -/
def juxtaposeGuard {X Y K : Screen} (ext : Lens X K) (int : Lens K Y) :
    GuardedOn K (Lens.juxtapose ext int) where
  outK := fun s x => ext.act s.1.1 x
  backK := fun s _ k yr => (int.upd s.1.2 k yr).1
  act_out := fun _ _ _ => rfl
  upd_back := fun _ _ _ _ _ => rfl

/-- Close the guarded cut. The new unit has the same state. -/
def Lens.traceK {X Y K : Screen} (e : Lens (X ⊗ₛ K) (Y ⊗ₛ K)) (g : GuardedOn K e) :
    Lens X Y where
  S := e.S
  act := fun s x => (e.act s (x, g.outK s x)).1
  upd := fun s x yr =>
    let k := g.outK s x
    let kr := g.backK s x k yr
    let u := e.upd s (x, k) (yr, kr)
    (u.1.1, u.2)

/-- Transport a guard across a lens isomorphism. -/
def GuardedOn.transport {X Y K : Screen} {e e' : Lens (X ⊗ₛ K) (Y ⊗ₛ K)}
    (h : Lens.Iso e e') (g : GuardedOn K e) : GuardedOn K e' where
  outK := fun s' x => g.outK (h.invFun s') x
  backK := fun s' x k yr => g.backK (h.invFun s') x k yr
  act_out := fun s' x k => by
    have h1 : e'.act s' (x, k) = e.act (h.invFun s') (x, k) :=
      (congrArg (fun t => e'.act t (x, k)) (h.rightInv s').symm).trans
        (h.act_eq (h.invFun s') (x, k))
    exact (congrArg Prod.snd h1).trans (g.act_out (h.invFun s') x k)
  upd_back := fun s' x k yr kr => by
    have h1 : (e'.upd s' (x, k) (yr, kr)).1 = (e.upd (h.invFun s') (x, k) (yr, kr)).1 :=
      (congrArg (fun t => (e'.upd t (x, k) (yr, kr)).1) (h.rightInv s').symm).trans
        (h.upd_out (h.invFun s') (x, k) (yr, kr))
    exact (congrArg Prod.snd h1).trans (g.upd_back (h.invFun s') x k yr kr)

/-- Congruence: isomorphic guarded units stay isomorphic after closing the cut. -/
def Lens.isoTraceK {X Y K : Screen} {e e' : Lens (X ⊗ₛ K) (Y ⊗ₛ K)}
    (h : Lens.Iso e e') (g : GuardedOn K e) :
    Lens.Iso (Lens.traceK e g) (Lens.traceK e' (g.transport h)) where
  toFun := h.toFun
  invFun := h.invFun
  leftInv := h.leftInv
  rightInv := h.rightInv
  act_eq := fun s x => by
    have h1 : e'.act (h.toFun s) (x, g.outK (h.invFun (h.toFun s)) x) =
        e.act s (x, g.outK s x) :=
      (congrArg (fun t => e'.act (h.toFun s) (x, g.outK t x)) (h.leftInv s)).trans
        (h.act_eq s (x, g.outK s x))
    exact congrArg Prod.fst h1
  upd_out := fun s x yr => by
    have h1 : (e'.upd (h.toFun s) (x, g.outK (h.invFun (h.toFun s)) x)
        (yr, g.backK (h.invFun (h.toFun s)) x (g.outK (h.invFun (h.toFun s)) x) yr)).1 =
        (e.upd s (x, g.outK s x) (yr, g.backK s x (g.outK s x) yr)).1 :=
      (congrArg (fun t => (e'.upd (h.toFun s) (x, g.outK t x)
          (yr, g.backK t x (g.outK t x) yr)).1) (h.leftInv s)).trans
        (h.upd_out s (x, g.outK s x) (yr, g.backK s x (g.outK s x) yr))
    exact congrArg Prod.fst h1
  upd_st := fun s x yr =>
    (congrArg (fun t => (e'.upd (h.toFun s) (x, g.outK t x)
        (yr, g.backK t x (g.outK t x) yr)).2) (h.leftInv s)).trans
      (h.upd_st s (x, g.outK s x) (yr, g.backK s x (g.outK s x) yr))

/-- Syntax with cyclic feedback loops, indexed by its compiled unit so `trace` carries its
guard without erasing the inner diagram's atoms. -/
inductive TracedDiagram : {X Y : Screen} → Lens X Y → Type 1 where
  | ofDiagram {X Y : Screen} (d : Diagram X Y) : TracedDiagram d.compile
  | seq {X K Y : Screen} {e₂ : Lens K Y} {e₁ : Lens X K}
      (d₂ : TracedDiagram e₂) (d₁ : TracedDiagram e₁) :
      TracedDiagram (Lens.comp e₂ e₁)
  | par {X₁ Y₁ X₂ Y₂ : Screen} {e₁ : Lens X₁ Y₁} {e₂ : Lens X₂ Y₂}
      (d₁ : TracedDiagram e₁) (d₂ : TracedDiagram e₂) :
      TracedDiagram (Lens.tensor e₁ e₂)
  | trace {X Y K : Screen} {e : Lens (X ⊗ₛ K) (Y ⊗ₛ K)}
      (d : TracedDiagram e) (g : GuardedOn K e) :
      TracedDiagram (Lens.traceK e g)

/-- The units of a traced diagram, as a list. Closing a feedback loop keeps every unit separate. -/
def TracedDiagram.atoms : {X Y : Screen} → {e : Lens X Y} → TracedDiagram e → List Atom
  | _, _, _, .ofDiagram d => d.atoms
  | _, _, _, .seq d₂ d₁ => d₁.atoms ++ d₂.atoms
  | _, _, _, .par d₁ d₂ => d₁.atoms ++ d₂.atoms
  | _, _, _, .trace d _ => d.atoms

theorem TracedDiagram.trace_atoms {X Y K : Screen} {e : Lens (X ⊗ₛ K) (Y ⊗ₛ K)}
    (d : TracedDiagram e) (g : GuardedOn K e) :
    (TracedDiagram.trace d g).atoms = d.atoms :=
  rfl

/-- Diagram for juxtaposing two units across `K` with a bare braid wire. -/
def Diagram.juxtapose {X Y K : Screen} (ext : Lens X K) (int : Lens K Y) :
    Diagram (X ⊗ₛ K) (Y ⊗ₛ K) :=
  .seq (.braid K Y) (.par (.atom ext) (.atom int))

theorem Diagram.juxtapose_compile {X Y K : Screen} (ext : Lens X K) (int : Lens K Y) :
    (Diagram.juxtapose ext int).compile = Lens.juxtapose ext int :=
  rfl

/-- TWO STAY TWO UNDER FEEDBACK. Closing the cyclic loop between an exterior unit and an
interior unit keeps both units distinct in the diagram's atom list, rather than collapsing
them into one opaque atom. -/
theorem two_stay_two_under_trace {X Y K : Screen} (ext : Lens X K) (int : Lens K Y) :
    (TracedDiagram.trace (.ofDiagram (Diagram.juxtapose ext int))
      (juxtaposeGuard ext int)).atoms = [⟨X, K, ext⟩, ⟨K, Y, int⟩] :=
  rfl

/-- Rewriting an acyclic diagram under a trace preserves its atom list up to permutation and
preserves compiled behaviour up to `Lens.Iso`. -/
theorem trace_rewrite_sound {X Y K : Screen} {d d' : Diagram (X ⊗ₛ K) (Y ⊗ₛ K)}
    (h : Rewrite d d') (g : GuardedOn K d.compile) :
    AtomPerm (TracedDiagram.trace (.ofDiagram d) g).atoms d'.atoms ∧
    ∃ iso : Lens.Iso d.compile d'.compile,
      Nonempty (Lens.Iso (Lens.traceK d.compile g) (Lens.traceK d'.compile (g.transport iso))) := by
  obtain ⟨iso⟩ := h.compile_iso
  exact ⟨h.atoms_perm, iso, ⟨Lens.isoTraceK iso g⟩⟩

/-- Tracing the juxtaposition is the serial composite, on the nose. -/
theorem trace_juxtapose_upd {X Y K : Screen} (ext : Lens X K) (int : Lens K Y)
    (s : ext.S × int.S) (x : X.A) (yr : Y.R) :
    ((Lens.traceK (Lens.juxtapose ext int) (juxtaposeGuard ext int)).upd ((s, ())) x yr).2.1
      = ((Lens.comp int ext).upd s x yr).2 :=
  rfl

/-- A bare forward wire. The outer screen is one point, so the only forward input is `()`. -/
def unitScreen : Screen := ⟨Unit, Unit⟩

def exteriorMoore {P E : Type} (port : E → P) (add : E → E → E) (ext : E → E) :
    Lens unitScreen ⟨P, E⟩ where
  S := E
  act := fun s _ => port s
  upd := fun s _ r => ((), add (ext s) r)

def interiorMoore {P E I : Type} (back : I → E) (inside : I → P → I) :
    Lens ⟨P, E⟩ unitScreen where
  S := I
  act := fun _ _ => ()
  upd := fun u p _ => (back u, inside u p)

def setpointCoupledTick {E I P : Type} (port : E → P) (add : E → E → E)
    (ext : E → E) (back : I → E) (inside : I → P → I) (s : E × I) : E × I :=
  (add (ext s.1) (back s.2), inside s.2 (port s.1))

/-- The traced Moore pair is the coupled tick. Definitional. -/
theorem trace_moore_is_setpoint {E I P : Type}
    (port : E → P) (add : E → E → E) (ext : E → E) (back : I → E) (inside : I → P → I)
    (s : E × I) :
    ((Lens.traceK
        (Lens.juxtapose (exteriorMoore port add ext) (interiorMoore back inside))
        (juxtaposeGuard (exteriorMoore port add ext) (interiorMoore back inside))).upd
      ((s, ())) () ()).2.1
      = setpointCoupledTick port add ext back inside s :=
  rfl

/-- One step of two closed composites, kept side by side. No counter. -/
def pairedStep {K : Screen}
    (e : Lens unitScreen K) (e' : Lens unitScreen K) (env : Lens K unitScreen)
    (p : (e.S × env.S) × (e'.S × env.S)) : (e.S × env.S) × (e'.S × env.S) :=
  (((Lens.comp env e).upd p.1 () ()).2, ((Lens.comp env e').upd p.2 () ()).2)

theorem trace_step_is_comp {K : Screen} (e : Lens unitScreen K) (env : Lens K unitScreen)
    (s : e.S) (u : env.S) :
    ((Lens.traceK (Lens.juxtapose e env) (juxtaposeGuard e env)).upd ((s, u), ()) () ()).2.1
      = ((Lens.comp env e).upd (s, u) () ()).2 :=
  rfl

/-- SCREEN. If two exteriors agree on the cut and stay in step under the same reply, then
every joint future of the two closed runs keeps that agreement, and the interior states match.
`pairedStep` is the state step of `traceK` on each juxtaposition, by `trace_step_is_comp`. -/
theorem markov_blanket_screen_factorization {K : Screen}
    (e e' : Lens unitScreen K) (env : Lens K unitScreen)
    (R : e.S → e'.S → Prop)
    (h_act : ∀ s s', R s s' → e.act s () = e'.act s' ())
    (h_upd : ∀ s s' kr, R s s' → R (e.upd s () kr).2 (e'.upd s' () kr).2) :
    ∀ {p q : (e.S × env.S) × (e'.S × env.S)},
      R p.1.1 p.2.1 → p.1.2 = p.2.2 →
      Reach (pairedStep e e' env) p q →
      R q.1.1 q.2.1 ∧ q.1.2 = q.2.2 ∧ e.act q.1.1 () = e'.act q.2.1 ()
  | _, _, hR, hu, .refl _ => ⟨hR, hu, h_act _ _ hR⟩
  | p, _, hR, hu, .step hpre => by
    have hact : e.act p.1.1 () = e'.act p.2.1 () := h_act _ _ hR
    have hR' : R (pairedStep e e' env p).1.1 (pairedStep e e' env p).2.1 := by
      unfold pairedStep
      show R (e.upd p.1.1 () (env.upd p.1.2 (e.act p.1.1 ()) ()).1).2
          (e'.upd p.2.1 () (env.upd p.2.2 (e'.act p.2.1 ()) ()).1).2
      rw [hact, hu]
      exact h_upd _ _ _ hR
    have hu' : (pairedStep e e' env p).1.2 = (pairedStep e e' env p).2.2 := by
      unfold pairedStep
      show (env.upd p.1.2 (e.act p.1.1 ()) ()).2 = (env.upd p.2.2 (e'.act p.2.1 ()) ()).2
      rw [hact, hu]
    exact markov_blanket_screen_factorization e e' env R h_act h_upd
      (p := pairedStep e e' env p) hR' hu' hpre

theorem certified_traceK {X Y K : Screen} {e : Lens (X ⊗ₛ K) (Y ⊗ₛ K)} {s₀ : e.S}
    {dX : Dom X} {dY : Dom Y} {dK : Dom K}
    (g : GuardedOn K e)
    (h : Certified e s₀ (dX.tensor dK) (dY.tensor dK))
    (hA : ∃ a, dK.validA a) (hR : ∃ r, dK.validR r) :
    Certified (Lens.traceK e g) s₀ dX dY := by
  obtain ⟨inv, h0, p⟩ := h
  obtain ⟨ka, hka⟩ := hA
  obtain ⟨kr0, hkr0⟩ := hR
  refine ⟨inv, h0, ?_, ?_⟩
  · intro s x hi hx
    have hka' : dK.validA (g.outK s x) := by
      have hact := p.act_closed s (x, ka) hi ⟨hx, hka⟩
      dsimp [Dom.tensor] at hact
      rw [g.act_out s x ka] at hact
      exact hact.2
    have hact := p.act_closed s (x, g.outK s x) hi ⟨hx, hka'⟩
    dsimp [Dom.tensor, Lens.traceK] at hact ⊢
    exact hact.1
  · intro s x yr hi hx hyr
    have hka' : dK.validA (g.outK s x) := by
      have hact := p.act_closed s (x, ka) hi ⟨hx, hka⟩
      dsimp [Dom.tensor] at hact
      rw [g.act_out s x ka] at hact
      exact hact.2
    have hkr' : dK.validR (g.backK s x (g.outK s x) yr) := by
      have hu := p.upd_closed s (x, g.outK s x) (yr, kr0) hi ⟨hx, hka'⟩ ⟨hyr, hkr0⟩
      dsimp [Dom.tensor] at hu
      rw [g.upd_back s x (g.outK s x) yr kr0] at hu
      exact hu.1.2
    have hu := p.upd_closed s (x, g.outK s x)
      (yr, g.backK s x (g.outK s x) yr) hi ⟨hx, hka'⟩ ⟨hyr, hkr'⟩
    dsimp [Dom.tensor, Lens.traceK] at hu ⊢
    exact ⟨hu.1.1, hu.2⟩

/-! ### Loop-closing order, vanishing, superposing, yanking -/

/-- Simultaneous guards for both factors of a tensor cut: `out₁` and `out₂` each depend only on
`(s, x)` (parallel independent Moore cuts, not a same-tick cascade where `out₂` reads `k₁`). -/
structure PairGuard {X Y : Screen} (K₁ K₂ : Screen)
    (e : Lens (X ⊗ₛ (K₁ ⊗ₛ K₂)) (Y ⊗ₛ (K₁ ⊗ₛ K₂))) where
  out₁ : e.S → X.A → K₁.A
  out₂ : e.S → X.A → K₂.A
  back₁ : e.S → X.A → K₁.A → K₂.A → Y.R → K₁.R
  back₂ : e.S → X.A → K₁.A → K₂.A → Y.R → K₂.R
  act_out : ∀ s x k₁ k₂, (e.act s (x, (k₁, k₂))).2 = (out₁ s x, out₂ s x)
  upd_back : ∀ s x k₁ k₂ yr kr₁ kr₂,
    ((e.upd s (x, (k₁, k₂)) (yr, (kr₁, kr₂))).1).2 =
      (back₁ s x k₁ k₂ yr, back₂ s x k₁ k₂ yr)

def traceBoth {X Y K₁ K₂ : Screen}
    (e : Lens (X ⊗ₛ (K₁ ⊗ₛ K₂)) (Y ⊗ₛ (K₁ ⊗ₛ K₂))) (g : PairGuard K₁ K₂ e) : Lens X Y where
  S := e.S
  act s x := (e.act s (x, (g.out₁ s x, g.out₂ s x))).1
  upd s x yr :=
    let k₁ := g.out₁ s x
    let k₂ := g.out₂ s x
    let r₁ := g.back₁ s x k₁ k₂ yr
    let r₂ := g.back₂ s x k₁ k₂ yr
    let u := e.upd s (x, (k₁, k₂)) (yr, (r₁, r₂))
    (u.1.1, u.2)

/-- Close `K₂` and leave `K₁` open. -/
def traceK₂ {X Y K₁ K₂ : Screen}
    (e : Lens (X ⊗ₛ (K₁ ⊗ₛ K₂)) (Y ⊗ₛ (K₁ ⊗ₛ K₂))) (g : PairGuard K₁ K₂ e) :
    Lens (X ⊗ₛ K₁) (Y ⊗ₛ K₁) where
  S := e.S
  act s xk :=
    let yk := e.act s (xk.1, (xk.2, g.out₂ s xk.1))
    (yk.1, yk.2.1)
  upd s xk yr :=
    let k₂ := g.out₂ s xk.1
    let r₂ := g.back₂ s xk.1 xk.2 k₂ yr.1
    let u := e.upd s (xk.1, (xk.2, k₂)) (yr.1, (yr.2, r₂))
    ((u.1.1, u.1.2.1), u.2)

def traceK₂Guard {X Y K₁ K₂ : Screen}
    (e : Lens (X ⊗ₛ (K₁ ⊗ₛ K₂)) (Y ⊗ₛ (K₁ ⊗ₛ K₂))) (g : PairGuard K₁ K₂ e) :
    GuardedOn K₁ (traceK₂ e g) where
  outK s x := g.out₁ s x
  backK s x k₁ yr := g.back₁ s x k₁ (g.out₂ s x) yr
  act_out s x k₁ := by
    show (e.act s (x, (k₁, g.out₂ s x))).2.1 = g.out₁ s x
    rw [g.act_out s x k₁ (g.out₂ s x)]
  upd_back s x k₁ yr kr₁ := by
    show (e.upd s (x, (k₁, g.out₂ s x))
        (yr, (kr₁, g.back₂ s x k₁ (g.out₂ s x) yr))).1.2.1
      = g.back₁ s x k₁ (g.out₂ s x) yr
    rw [g.upd_back s x k₁ (g.out₂ s x) yr kr₁ (g.back₂ s x k₁ (g.out₂ s x) yr)]

/-- Close `K₁` and leave `K₂` open. -/
def traceK₁ {X Y K₁ K₂ : Screen}
    (e : Lens (X ⊗ₛ (K₁ ⊗ₛ K₂)) (Y ⊗ₛ (K₁ ⊗ₛ K₂))) (g : PairGuard K₁ K₂ e) :
    Lens (X ⊗ₛ K₂) (Y ⊗ₛ K₂) where
  S := e.S
  act s xk :=
    let yk := e.act s (xk.1, (g.out₁ s xk.1, xk.2))
    (yk.1, yk.2.2)
  upd s xk yr :=
    let k₁ := g.out₁ s xk.1
    let r₁ := g.back₁ s xk.1 k₁ xk.2 yr.1
    let u := e.upd s (xk.1, (k₁, xk.2)) (yr.1, (r₁, yr.2))
    ((u.1.1, u.1.2.2), u.2)

def traceK₁Guard {X Y K₁ K₂ : Screen}
    (e : Lens (X ⊗ₛ (K₁ ⊗ₛ K₂)) (Y ⊗ₛ (K₁ ⊗ₛ K₂))) (g : PairGuard K₁ K₂ e) :
    GuardedOn K₂ (traceK₁ e g) where
  outK s x := g.out₂ s x
  backK s x k₂ yr := g.back₂ s x (g.out₁ s x) k₂ yr
  act_out s x k₂ := by
    show (e.act s (x, (g.out₁ s x, k₂))).2.2 = g.out₂ s x
    rw [g.act_out s x (g.out₁ s x) k₂]
  upd_back s x k₂ yr kr₂ := by
    show (e.upd s (x, (g.out₁ s x, k₂))
        (yr, (g.back₁ s x (g.out₁ s x) k₂ yr, kr₂))).1.2.2
      = g.back₂ s x (g.out₁ s x) k₂ yr
    rw [g.upd_back s x (g.out₁ s x) k₂ yr (g.back₁ s x (g.out₁ s x) k₂ yr) kr₂]

/-- BEKIĆ. Closing `K₂` and then `K₁` is the same unit as closing `K₁ ⊗ K₂` at once. -/
def bekic_k2_then_k1 {X Y K₁ K₂ : Screen}
    (e : Lens (X ⊗ₛ (K₁ ⊗ₛ K₂)) (Y ⊗ₛ (K₁ ⊗ₛ K₂))) (g : PairGuard K₁ K₂ e) :
    Lens.Iso (Lens.traceK (traceK₂ e g) (traceK₂Guard e g)) (traceBoth e g) :=
  Lens.Iso.refl _

/-- Closing `K₁` and then `K₂` is the same unit as closing both at once. -/
def bekic_k1_then_k2 {X Y K₁ K₂ : Screen}
    (e : Lens (X ⊗ₛ (K₁ ⊗ₛ K₂)) (Y ⊗ₛ (K₁ ⊗ₛ K₂))) (g : PairGuard K₁ K₂ e) :
    Lens.Iso (Lens.traceK (traceK₁ e g) (traceK₁Guard e g)) (traceBoth e g) :=
  Lens.Iso.refl _

/-- Loop-closing order does not change the compiled unit. -/
def loop_closing_order {X Y K₁ K₂ : Screen}
    (e : Lens (X ⊗ₛ (K₁ ⊗ₛ K₂)) (Y ⊗ₛ (K₁ ⊗ₛ K₂))) (g : PairGuard K₁ K₂ e) :
    Lens.Iso (Lens.traceK (traceK₂ e g) (traceK₂Guard e g))
      (Lens.traceK (traceK₁ e g) (traceK₁Guard e g)) :=
  Lens.Iso.trans (bekic_k2_then_k1 e g) (Lens.Iso.symm (bekic_k1_then_k2 e g))

def braidGuard (K : Screen) : GuardedOn K (Lens.braid K K) where
  outK := fun _ x => x
  backK := fun _ _ _ yr => yr
  act_out := fun _ _ _ => rfl
  upd_back := fun _ _ _ _ _ => rfl

/-- YANKING. Tracing the swap of a cut with itself is the bare wire. -/
def yanking (K : Screen) :
    Lens.Iso (Lens.traceK (Lens.braid K K) (braidGuard K)) (Lens.id K) where
  toFun := fun _ => ()
  invFun := fun _ => ()
  leftInv := fun _ => rfl
  rightInv := fun _ => rfl
  act_eq := fun _ _ => rfl
  upd_out := fun _ _ _ => rfl
  upd_st := fun _ _ _ => rfl

def padUnit {X Y : Screen} (e : Lens X Y) : Lens (X ⊗ₛ unitScreen) (Y ⊗ₛ unitScreen) :=
  Lens.tensor e (Lens.id unitScreen)

def padGuard {X Y : Screen} (e : Lens X Y) : GuardedOn unitScreen (padUnit e) where
  outK := fun _ _ => ()
  backK := fun _ _ _ _ => ()
  act_out := fun _ _ _ => rfl
  upd_back := fun _ _ _ _ _ => rfl

/-- VANISHING. Tracing a bare unit wire off the side of `e` gives `e` back. -/
def vanishing_unit {X Y : Screen} (e : Lens X Y) :
    Lens.Iso (Lens.traceK (padUnit e) (padGuard e)) e where
  toFun := fun s => s.1
  invFun := fun s => (s, ())
  leftInv := fun ⟨_, ()⟩ => rfl
  rightInv := fun _ => rfl
  act_eq := fun _ _ => rfl
  upd_out := fun _ _ _ => rfl
  upd_st := fun _ _ _ => rfl

/-- Run `e` on `(X, K)` and `f` on `A`, with `K` still the traced cut. -/
def superpose {X Y A B K : Screen} (e : Lens (X ⊗ₛ K) (Y ⊗ₛ K)) (f : Lens A B) :
    Lens ((X ⊗ₛ A) ⊗ₛ K) ((Y ⊗ₛ B) ⊗ₛ K) where
  S := e.S × f.S
  act := fun s p =>
    let yk := e.act s.1 (p.1.1, p.2)
    ((yk.1, f.act s.2 p.1.2), yk.2)
  upd := fun s p r =>
    let ue := e.upd s.1 (p.1.1, p.2) (r.1.1, r.2)
    let uf := f.upd s.2 p.1.2 r.1.2
    (((ue.1.1, uf.1), ue.1.2), (ue.2, uf.2))

def superposeGuard {X Y A B K : Screen} {e : Lens (X ⊗ₛ K) (Y ⊗ₛ K)}
    (g : GuardedOn K e) (f : Lens A B) : GuardedOn K (superpose e f) where
  outK := fun s p => g.outK s.1 p.1
  backK := fun s p k yr => g.backK s.1 p.1 k yr.1
  act_out := fun s p k => g.act_out s.1 p.1 k
  upd_back := fun s p k yr kr => g.upd_back s.1 p.1 k yr.1 kr

/-- SUPERPOSING. Tracing `e` beside `f` is the trace of `e`, beside `f`. -/
def superposing {X Y A B K : Screen} (e : Lens (X ⊗ₛ K) (Y ⊗ₛ K)) (g : GuardedOn K e)
    (f : Lens A B) :
    Lens.Iso (Lens.traceK (superpose e f) (superposeGuard g f))
      (Lens.tensor (Lens.traceK e g) f) :=
  Lens.Iso.refl _

/-! ## §8. Readout (NOT a primitive) -/

/-- Whole numbers are one model of `Sizes`. Nothing above depends on this. -/
def natSizes : Sizes where
  R := Nat
  zero := 0
  one := 1
  add := fun a b => a + b
  mul := fun a b => a * b
  isZero := fun n => match n with
    | 0 => true
    | _ + 1 => false
  isZero_zero := rfl
  isZero_one := rfl
  isZero_add := by
    intro a b
    cases b with
    | zero => cases a <;> rfl
    | succ b => cases a <;> rfl
  isZero_mul := by
    intro a b
    cases b with
    | zero => cases a <;> rfl
    | succ b =>
      cases a with
      | zero =>
        show (match 0 * (b + 1) with | 0 => true | _ + 1 => false) = true
        rw [Nat.zero_mul]
      | succ a => rfl
  zero_add := Nat.zero_add
  one_mul := Nat.one_mul
  zero_mul := Nat.zero_mul

end ObeliskCore

/-! ## Axioms of the headline results -/
open ObeliskCore in
#print axioms Cell4.invertible_iff
open ObeliskCore in
#print axioms Cell4.mirror_mirror
open ObeliskCore in
#print axioms Cell4.no_four_chain
open ObeliskCore in
#print axioms Sizes.supp_mul
open ObeliskCore in
#print axioms two_stay_two
open ObeliskCore in
#print axioms Rewrite.atoms_perm
open ObeliskCore in
#print axioms Rewrite.compile_iso
open ObeliskCore in
#print axioms w10_contrast
open ObeliskCore in
#print axioms certified_safe
open ObeliskCore in
#print axioms certified_wireK
open ObeliskCore in
#print axioms apex_unique
open ObeliskCore in
#print axioms scale_loop_needs_interior_cell
open ObeliskCore in
#print axioms up_only_path_still_replies
open ObeliskCore in
#print axioms potential_iff_flat
open ObeliskCore in
#print axioms flat_compare_birth
open ObeliskCore in
#print axioms forward_monotone_settles
open ObeliskCore in
#print axioms backward_rail_misses_fixed_point
open ObeliskCore in
#print axioms two_stay_two_under_trace
open ObeliskCore in
#print axioms trace_rewrite_sound
open ObeliskCore in
#print axioms trace_moore_is_setpoint
open ObeliskCore in
#print axioms markov_blanket_screen_factorization
open ObeliskCore in
#print axioms certified_traceK
open ObeliskCore in
#print axioms loop_closing_order
open ObeliskCore in
#print axioms yanking
open ObeliskCore in
#print axioms vanishing_unit
open ObeliskCore in
#print axioms superposing
open ObeliskCore in
#print axioms latch_not_certified
open ObeliskCore in
#print axioms mirror_then_latch_certified
open ObeliskCore in
#print axioms path_act
open ObeliskCore in
#print axioms compare_conflict_iff
open ObeliskCore in
#print axioms shared_flip_blind
open ObeliskCore in
#print axioms one_sided_flip_is_tension
open ObeliskCore in
#print axioms probe_conflict_iff
open ObeliskCore in
#print axioms tension_never_becomes_constraint
open ObeliskCore in
#print axioms finite_ledger_wellFounded
open ObeliskCore in
#print axioms tension_persists
open ObeliskCore in
#print axioms circulate_keeps_cut
open ObeliskCore in
#print axioms cut_changes_at_most_twice
open ObeliskCore in
#print axioms descent_settles
