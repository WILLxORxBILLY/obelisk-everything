import Obelisk.Primitives
import Obelisk.Geometry
import Obelisk.ThreeOrders
import Obelisk.Apex

/-!
# Break tests: the four-state cell against the obelisk-v6 substrate

Lean core only. Imports four obelisk-v6 files UNCHANGED (`Obelisk/Primitives.lean`, SHA-256
`8a2bfb28...`, `Geometry`, `ThreeOrders`, `Apex`). Nothing here edits them. Not part of the
repository; a referee file.

Part 1  Pairs of levels with the swap are a product bilattice. No numbers: any lattice of levels.
        Belnap's four values are the two-level case.
Part 2  The same statements on the locked primitives. (An earlier draft called three of these
        "breaks". They are not. See the notes on each and Part 6.)
Part 3  Three products on the four states. Merge is not a group product; the element without
        an inverse is `both`.
Part 4  Two quadratic forms on the four states (n = 2): the one `Bridges/Exchange.lean` chose,
        and the one with the sign pattern of the `Analysis/Substrate` norm `x^2 - y^2`.
Part 5  The four states with merge, "same" and mirror are what is left of the Substrate's
        meridian plane when only "zero or not zero" is kept of each coordinate.
-/

set_option linter.unusedSectionVars false

namespace SubstrateTests

/-! ## Part 1. Pairs of levels (number-free) -/

/-- A lattice of levels: two operations and six laws. No order relation, no number. -/
structure Lat where
  P : Type
  sup : P → P → P
  inf : P → P → P
  sup_comm : ∀ a b, sup a b = sup b a
  inf_comm : ∀ a b, inf a b = inf b a
  sup_assoc : ∀ a b c, sup (sup a b) c = sup a (sup b c)
  inf_assoc : ∀ a b c, inf (inf a b) c = inf a (inf b c)
  sup_inf : ∀ a b, sup a (inf a b) = a
  inf_sup : ∀ a b, inf a (sup a b) = a

namespace Lat
variable (L : Lat)

theorem sup_idem (a : L.P) : L.sup a a = a := by
  have h := L.sup_inf a (L.sup a a)
  rw [L.inf_sup] at h
  exact h

theorem inf_idem (a : L.P) : L.inf a a = a := by
  have h := L.inf_sup a (L.inf a a)
  rw [L.sup_inf] at h
  exact h

/-- A pair of levels: first the level of the radial setpoint, second of the vertical setpoint. -/
abbrev Pair := L.P × L.P

/-- The mirror: exchange the two levels. -/
def neg (u : L.Pair) : L.Pair := (u.2, u.1)
/-- Merge: both levels go up. -/
def joinK (u v : L.Pair) : L.Pair := (L.sup u.1 v.1, L.sup u.2 v.2)
def meetK (u v : L.Pair) : L.Pair := (L.inf u.1 v.1, L.inf u.2 v.2)
/-- Across the boundary: first level up, second level down. -/
def orT (u v : L.Pair) : L.Pair := (L.sup u.1 v.1, L.inf u.2 v.2)
def andT (u v : L.Pair) : L.Pair := (L.inf u.1 v.1, L.sup u.2 v.2)

def le (a b : L.P) : Prop := L.sup a b = b
/-- Order along the boundary (both levels rise together). -/
def leK (u v : L.Pair) : Prop := L.le u.1 v.1 ∧ L.le u.2 v.2
/-- Order across the boundary (first rises, second falls). -/
def leT (u v : L.Pair) : Prop := L.le u.1 v.1 ∧ L.le v.2 u.2

theorem neg_neg (u : L.Pair) : L.neg (L.neg u) = u := rfl
theorem neg_joinK (u v : L.Pair) : L.neg (L.joinK u v) = L.joinK (L.neg u) (L.neg v) := rfl
theorem neg_meetK (u v : L.Pair) : L.neg (L.meetK u v) = L.meetK (L.neg u) (L.neg v) := rfl
/-- De Morgan: the mirror turns "or" into "and". -/
theorem neg_orT (u v : L.Pair) : L.neg (L.orT u v) = L.andT (L.neg u) (L.neg v) := rfl
theorem neg_andT (u v : L.Pair) : L.neg (L.andT u v) = L.orT (L.neg u) (L.neg v) := rfl

theorem joinK_idem (u : L.Pair) : L.joinK u u = u := by
  show (L.sup u.1 u.1, L.sup u.2 u.2) = u
  rw [L.sup_idem, L.sup_idem]

theorem joinK_comm (u v : L.Pair) : L.joinK u v = L.joinK v u := by
  show (L.sup u.1 v.1, L.sup u.2 v.2) = (L.sup v.1 u.1, L.sup v.2 u.2)
  rw [L.sup_comm u.1, L.sup_comm u.2]

theorem joinK_assoc (u v w : L.Pair) :
    L.joinK (L.joinK u v) w = L.joinK u (L.joinK v w) := by
  show (L.sup (L.sup u.1 v.1) w.1, L.sup (L.sup u.2 v.2) w.2) =
    (L.sup u.1 (L.sup v.1 w.1), L.sup u.2 (L.sup v.2 w.2))
  rw [L.sup_assoc, L.sup_assoc]

theorem orT_idem (u : L.Pair) : L.orT u u = u := by
  show (L.sup u.1 u.1, L.inf u.2 u.2) = u
  rw [L.sup_idem, L.inf_idem]

/-- The mirror keeps the order along the boundary. -/
theorem neg_preserves_leK (u v : L.Pair) : L.leK u v ↔ L.leK (L.neg u) (L.neg v) :=
  ⟨fun h => ⟨h.2, h.1⟩, fun h => ⟨h.2, h.1⟩⟩

/-- The mirror reverses the order across the boundary. -/
theorem neg_reverses_leT (u v : L.Pair) : L.leT u v ↔ L.leT (L.neg v) (L.neg u) :=
  ⟨fun h => ⟨h.2, h.1⟩, fun h => ⟨h.2, h.1⟩⟩

/-- The pairs the mirror fixes are exactly the diagonal. -/
theorem neg_fixed_iff (u : L.Pair) : L.neg u = u ↔ u.1 = u.2 := by
  constructor
  · intro h
    have h1 : u.2 = u.1 := congrArg Prod.fst h
    exact h1.symm
  · intro h
    cases u with
    | mk a b =>
      have h' : a = b := h
      subst h'
      rfl

/-- A pair is below its own mirror (across the boundary) exactly when first ≤ second. -/
theorem below_own_mirror_iff (u : L.Pair) : L.leT u (L.neg u) ↔ L.le u.1 u.2 :=
  ⟨fun h => h.1, fun h => ⟨h, h⟩⟩

end Lat

/-- Two levels. -/
def boolLat : Lat where
  P := Bool
  sup := fun a b => a || b
  inf := fun a b => a && b
  sup_comm := by intro a b; cases a <;> cases b <;> rfl
  inf_comm := by intro a b; cases a <;> cases b <;> rfl
  sup_assoc := by intro a b c; cases a <;> cases b <;> cases c <;> rfl
  inf_assoc := by intro a b c; cases a <;> cases b <;> cases c <;> rfl
  sup_inf := by intro a b; cases a <;> cases b <;> rfl
  inf_sup := by intro a b; cases a <;> cases b <;> rfl

/-- The four-state cell of the shared chat, as written there. -/
structure Val4 where
  pos : Bool
  neg : Bool
  deriving DecidableEq, Repr

namespace Val4
def neither : Val4 := ⟨false, false⟩
def is      : Val4 := ⟨true,  false⟩
def isNot   : Val4 := ⟨false, true⟩
def both    : Val4 := ⟨true,  true⟩
def negT (x : Val4) : Val4 := ⟨x.neg, x.pos⟩
def conflateK (x : Val4) : Val4 := ⟨!x.neg, !x.pos⟩
def joinK (x y : Val4) : Val4 := ⟨x.pos || y.pos, x.neg || y.neg⟩
def meetK (x y : Val4) : Val4 := ⟨x.pos && y.pos, x.neg && y.neg⟩
def orT  (x y : Val4) : Val4 := ⟨x.pos || y.pos, x.neg && y.neg⟩
def andT (x y : Val4) : Val4 := ⟨x.pos && y.pos, x.neg || y.neg⟩
end Val4

def toPair (x : Val4) : boolLat.Pair := (x.pos, x.neg)

/-- The four-state cell is the two-level case of pairs of levels, operation for operation. -/
theorem val4_is_two_level_pairs (x y : Val4) :
    toPair (Val4.negT x) = boolLat.neg (toPair x) ∧
    toPair (Val4.joinK x y) = boolLat.joinK (toPair x) (toPair y) ∧
    toPair (Val4.meetK x y) = boolLat.meetK (toPair x) (toPair y) ∧
    toPair (Val4.orT x y) = boolLat.orT (toPair x) (toPair y) ∧
    toPair (Val4.andT x y) = boolLat.andT (toPair x) (toPair y) :=
  ⟨rfl, rfl, rfl, rfl, rfl⟩

/-! ## Part 2. On the locked primitives -/

section OnPrimitives
open Obelisk Obelisk.ThreeOrders Lean.Grind

variable {α Θ : Type}
variable [CommRing α] [LE α] [LT α] [Std.IsLinearOrder α] [Std.LawfulOrderLT α] [OrderedRing α]

/-- The swap of obelisk-v6 exchanges the two setpoint levels: it is the mirror of Part 1. -/
theorem swap_is_mirror (p : Pt α Θ) : x (swap p) = y p ∧ y (swap p) = x p := by
  simp only [x, y, swap, radialSetpoint, verticalSetpoint]
  grind

/-- The three orders of `ThreeOrders.lean`, read as: compare a pair with its own mirror. -/
theorem cell_iff_below_own_mirror (p : Pt α Θ) :
    IsCell p ↔ 0 < x p ∧ y p ≤ 1 ∧ (x p ≤ y p ∧ x p ≤ y p) := by
  rw [cell_iff]
  grind

theorem interface_iff_mirror_fixed (p : Pt α Θ) :
    OnLateralInterface p ↔ 0 < x p ∧ x p ≤ 1 ∧ (x (swap p), y (swap p)) = (x p, y p) := by
  rw [interface_iff]
  have h := swap_is_mirror p
  rw [h.1, h.2]
  simp only [Prod.mk.injEq]
  grind

/-- EDGE OF THE DECLARED BODY, not a break of the duality. An axis point is in the interior field
(`Obelisk.axis_in_interior`). Its mirror image has `h = 1`, where the locked file declares no
sites. In `Analysis/Substrate` the same image is `Exterior` (eigenvalues of opposite sign). -/
theorem swap_axis_in_neither (θ : Θ) (h : α) :
    ¬ InInterior (swap (⟨0, θ, h⟩ : Pt α Θ)) ∧ ¬ IsExteriorSite (swap (⟨0, θ, h⟩ : Pt α Θ)) := by
  simp only [InInterior, IsExteriorSite, swap]
  grind

/-- A map that exchanges the apex end and the rim end of the boundary. Part 6 shows that this is
NOT the both/neither duality of the four-state cell; the results on `conf` below are facts about
this map only. -/
def conf (p : Pt α Θ) : Pt α Θ := ⟨p.h, p.θ, p.r⟩

theorem conf_involutive (p : Pt α Θ) : conf (conf p) = p := rfl

/-- The two dualities commute (Klein four-group), on the primitives. -/
theorem conf_swap_comm (p : Pt α Θ) : conf (swap p) = swap (conf p) := rfl

/-- The second duality reverses both levels: `x ↦ 1 - y`, `y ↦ 1 - x`. -/
theorem conf_levels (p : Pt α Θ) : x (conf p) = 1 - y p ∧ y (conf p) = 1 - x p := by
  simp only [x, y, conf, radialSetpoint, verticalSetpoint]
  grind

/-- It keeps the side of the boundary: the departure is unchanged. -/
theorem conf_departure (p : Pt α Θ) : departure (conf p) = departure p := by
  simp only [departure, conf]
  grind

/-- It keeps the interior field. -/
theorem conf_interior_iff (p : Pt α Θ) : InInterior (conf p) ↔ InInterior p := by
  simp only [InInterior, conf]
  grind

/-- It keeps a cell that is off the cylinder. -/
theorem conf_cell_of_lt (p : Pt α Θ) (hp : IsCell p) (hr : p.r < 1) : IsCell (conf p) := by
  have h := (isCell_iff_inCellDomain p).mp hp
  rw [isCell_iff_inCellDomain]
  simp only [InCellDomain, conf] at *
  grind

/-- (About `conf` only.) The image of a point on the cylinder is never a
cell. -/
theorem conf_wall_not_cell (p : Pt α Θ) (hr : p.r = 1) : ¬ IsCell (conf p) := by
  rw [isCell_iff_inCellDomain]
  simp only [InCellDomain, conf]
  grind

/-- Cells on the cylinder exist, so the statement above is not empty. -/
theorem wall_cell_exists : ∃ p : Pt Rat Unit, IsCell p ∧ p.r = 1 :=
  ⟨⟨1, (), 1 / 2⟩, by
    simp only [IsCell, IsExteriorSite, TwoSetpointAdmissible, InCone, radialSetpoint,
      verticalSetpoint]
    grind, rfl⟩

/-- (About `conf` only.) The rim point is on the boundary; its image is `A`, which
is not. -/
theorem conf_rim_is_apex (θ : Θ) :
    OnLateralInterface (⟨1, θ, 0⟩ : Pt α Θ) ∧
    conf (⟨1, θ, 0⟩ : Pt α Θ) = apex θ ∧
    ¬ OnLateralInterface (apex θ : Pt α Θ) := by
  refine ⟨?_, rfl, ?_⟩
  · simp only [OnLateralInterface]
    grind
  · simp only [OnLateralInterface, apex]
    grind

end OnPrimitives

/-! ## Part 3. Merge is not fusion -/

/-- A product with a unit and inverses in which every element merges with itself to itself has
one element. So the merge of the four states is not the product of any group. -/
theorem idempotent_group_is_trivial {G : Type} (op : G → G → G) (e : G) (inv : G → G)
    (assoc : ∀ a b c, op (op a b) c = op a (op b c))
    (id_l : ∀ a, op e a = a) (inv_l : ∀ a, op (inv a) a = e)
    (idem : ∀ a, op a a = a) : ∀ a, a = e := by
  intro a
  calc a = op e a := (id_l a).symm
    _ = op (op (inv a) a) a := by rw [inv_l]
    _ = op (inv a) (op a a) := assoc _ _ _
    _ = op (inv a) a := by rw [idem]
    _ = e := inv_l a

namespace Val4

/-- Group product on the rails (charges add mod 2). -/
def xorK (x y : Val4) : Val4 := ⟨xor x.pos y.pos, xor x.neg y.neg⟩

/-- "Same or not same" of two cells: both rails agree gives `is`, rails cross gives `isNot`. -/
def same (x y : Val4) : Val4 :=
  ⟨(x.pos && y.pos) || (x.neg && y.neg), (x.pos && y.neg) || (x.neg && y.pos)⟩

theorem join_idem (x : Val4) : joinK x x = x := by
  cases x with | mk p n => cases p <;> cases n <;> rfl

theorem xor_not_idem : xorK is is = neither ∧ joinK is is = is := ⟨rfl, rfl⟩

/-- Merge and the group product agree exactly when the two cells share no rail. -/
theorem join_eq_xor_iff (x y : Val4) : joinK x y = xorK x y ↔ meetK x y = neither := by
  cases x with | mk a b => cases y with | mk c d =>
    cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem same_assoc (x y z : Val4) : same (same x y) z = same x (same y z) := by
  cases x with | mk a b => cases y with | mk c d => cases z with | mk e f =>
    cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl

theorem same_comm (x y : Val4) : same x y = same y x := by
  cases x with | mk a b => cases y with | mk c d =>
    cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem same_unit (x : Val4) : same is x = x := by
  cases x with | mk a b => cases a <;> cases b <;> rfl

/-- The mirror is "same" with `isNot`. -/
theorem same_isNot (x : Val4) : same isNot x = negT x := by
  cases x with | mk a b => cases a <;> cases b <;> rfl

/-- "Same" distributes over merge. -/
theorem same_join (x y z : Val4) : same x (joinK y z) = joinK (same x y) (same x z) := by
  cases x with | mk a b => cases y with | mk c d => cases z with | mk e f =>
    cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl

theorem same_both_neither :
    same both both = both ∧ same both is = both ∧ same both isNot = both ∧
    same neither both = neither ∧ same isNot isNot = is := ⟨rfl, rfl, rfl, rfl, rfl⟩

/-- `both` has no inverse for "same": nothing sends it back to the unit `is`. -/
theorem both_not_invertible (x : Val4) : same both x ≠ is := by
  cases x with | mk a b => cases a <;> cases b <;> decide

end Val4

/-! ## Part 4. Two quadratic forms on the four states (n = 2) -/

def pts : List (Nat × Nat) := [(0, 0), (1, 0), (0, 1), (1, 1)]
def addP (v w : Nat × Nat) : Nat × Nat := ((v.1 + w.1) % 2, (v.2 + w.2) % 2)

/-- The form of `Bridges/Exchange.lean`: `q(a,b) = ab/2`, in units of 1/2. -/
def qHyp (v : Nat × Nat) : Nat := v.1 * v.2 % 2
/-- The form with the signs of the Substrate norm: `q(a,b) = (a² − b²)/4`, in units of 1/4. -/
def qDiff (v : Nat × Nat) : Nat := (v.1 * v.1 + 3 * (v.2 * v.2)) % 4
/-- Its pairing `q(v+w) − q(v) − q(w)`, in units of 1/4. -/
def bDiff (v w : Nat × Nat) : Nat := (qDiff (addP v w) + 8 - qDiff v - qDiff w) % 4

/-- Under the Exchange form the diagonal point `(1,1)` is not null (obelisk-v6 has this as
`diagonal_not_isotropic`); under the difference form it is. -/
theorem diagonal_null : qHyp (1, 1) = 1 ∧ qDiff (0, 0) = 0 ∧ qDiff (1, 1) = 0 := by decide

/-- Under the difference form the diagonal is exactly its own orthogonal: a Lagrangian subgroup. -/
theorem diagonal_is_lagrangian_diff :
    pts.filter (fun v => bDiff (1, 1) v == 0) = [(0, 0), (1, 1)] := by decide

/-- The difference pairing is non-degenerate. -/
theorem diff_nondegenerate :
    pts.filter (fun v => pts.all (fun w => bDiff v w == 0)) = [(0, 0)] := by decide

/-- The swap keeps the Exchange form and negates the difference form. -/
theorem swap_iso_or_anti :
    pts.all (fun v => qHyp (v.2, v.1) == qHyp v) = true ∧
    pts.all (fun v => (qDiff (v.2, v.1) + qDiff v) % 4 == 0) = true := by decide

/-- The two forms are different on the four states: no relabelling makes them equal. -/
theorem forms_differ :
    (pts.filter (fun v => qHyp v == 0)).length = 3 ∧
    (pts.filter (fun v => qDiff v == 0)).length = 2 ∧
    qDiff (1, 0) = 1 ∧ qDiff (0, 1) = 3 := by decide

/-- For three levels the difference form is the Exchange form in the labels
`(a + b, a − b)`: same form, different place for the boundary. -/
theorem odd_same_form :
    ((List.range 3).all fun a => (List.range 3).all fun b =>
      ((a + b) * (a + 3 - b)) % 3 == (a * a + 2 * (b * b)) % 3) = true := by decide

/-! ## Part 5. The four states are the shadow of the Substrate's meridian plane

In `Analysis/Substrate/PrimitivesBridge.lean` a point is `x·e + y·μ` with `x = 1 − h`, `y = r`,
both ≥ 0, and `μ∘μ = e`. So the product on that plane is
`(a, b)∘(c, d) = (ac + bd, ad + bc)`, and the swap is multiplication by `μ = (0, 1)`.
Here `Nat` stands for the non-negative scalars. `supp` forgets everything about a coordinate
except whether it is zero. -/

def supp (v : Nat × Nat) : Val4 := ⟨decide (0 < v.1), decide (0 < v.2)⟩
def planeAdd (v w : Nat × Nat) : Nat × Nat := (v.1 + w.1, v.2 + w.2)
def planeMul (v w : Nat × Nat) : Nat × Nat := (v.1 * w.1 + v.2 * w.2, v.1 * w.2 + v.2 * w.1)

/-- The swap is multiplication by `μ` (obelisk-v6: `meridianField_swap_eq_mul`). -/
theorem swap_is_mul_by_mu (v : Nat × Nat) : planeMul (0, 1) v = (v.2, v.1) := by
  simp [planeMul]

/-- `μ∘μ = e` (obelisk-v6: `spectral_square`). -/
theorem mu_sq : planeMul (0, 1) (0, 1) = (1, 0) := rfl

/-- Forgetting sizes turns addition into merge. -/
theorem supp_add (v w : Nat × Nat) : supp (planeAdd v w) = Val4.joinK (supp v) (supp w) := by
  obtain ⟨a, b⟩ := v
  obtain ⟨c, d⟩ := w
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp [supp, planeAdd, Val4.joinK, Nat.pos_iff_ne_zero]

/-- Forgetting sizes turns the Substrate product into "same". -/
theorem supp_mul (v w : Nat × Nat) : supp (planeMul v w) = Val4.same (supp v) (supp w) := by
  obtain ⟨a, b⟩ := v
  obtain ⟨c, d⟩ := w
  cases a <;> cases b <;> cases c <;> cases d <;>
    simp [supp, planeMul, Val4.same, Nat.pos_iff_ne_zero]

/-- Forgetting sizes turns the swap into the mirror; `e ↦ is`, `μ ↦ isNot`, `0 ↦ neither`. -/
theorem supp_dictionary (v : Nat × Nat) :
    supp (v.2, v.1) = Val4.negT (supp v) ∧
    supp (1, 0) = Val4.is ∧ supp (0, 1) = Val4.isNot ∧
    supp (0, 0) = Val4.neither ∧ supp (1, 1) = Val4.both := ⟨rfl, rfl, rfl, rfl, rfl⟩

/-! ## Part 6. The both/neither duality is "closed fields or open fields"

Rails of a pair of depths: `⟨x ≤ y, y ≤ x⟩`. The boundary `x = y` is `both`. Apply the second
duality of the four-state cell: the rails become `⟨x < y, y < x⟩`, and the boundary is `neither`.
A point off the boundary does not change. So the duality exchanges "each field owns the
boundary" with "no field owns the boundary". It is not a map of points. -/

def rails (x y : Nat) : Val4 := ⟨decide (x ≤ y), decide (y ≤ x)⟩
def strictRails (x y : Nat) : Val4 := ⟨decide (x < y), decide (y < x)⟩

theorem conflate_is_strictness (x y : Nat) : Val4.conflateK (rails x y) = strictRails x y := by
  have h1 : (!decide (y ≤ x)) = decide (x < y) := by
    by_cases h : y ≤ x
    · have h' : ¬ x < y := by omega
      simp [h, h']
    · have h' : x < y := by omega
      simp [h, h']
  have h2 : (!decide (x ≤ y)) = decide (y < x) := by
    by_cases h : x ≤ y
    · have h' : ¬ y < x := by omega
      simp [h, h']
    · have h' : y < x := by omega
      simp [h, h']
  show (⟨!decide (y ≤ x), !decide (x ≤ y)⟩ : Val4) = ⟨decide (x < y), decide (y < x)⟩
  rw [h1, h2]

theorem mirror_on_rails (x y : Nat) : Val4.negT (rails x y) = rails y x := rfl

theorem boundary_both_or_neither (x : Nat) :
    rails x x = Val4.both ∧ strictRails x x = Val4.neither := by
  simp [rails, strictRails, Val4.both, Val4.neither]

theorem off_boundary_unchanged (x y : Nat) (h : x ≠ y) : rails x y = strictRails x y := by
  simp only [rails, strictRails, Val4.mk.injEq, decide_eq_decide]
  omega

/-! ## Part 7. Checks of two statements I made in chat without a check

(a) "Merge only adds."  (b) Who owns the boundary, with obelisk-v6's own predicates. -/

/-- (a) A pair is below its merge with any other pair, in the order along the boundary. -/
theorem Lat.joinK_above (L : Lat) (u v : L.Pair) : L.leK u (L.joinK u v) := by
  constructor
  · show L.sup u.1 (L.sup u.1 v.1) = L.sup u.1 v.1
    rw [← L.sup_assoc, L.sup_idem]
  · show L.sup u.2 (L.sup u.2 v.2) = L.sup u.2 v.2
    rw [← L.sup_assoc, L.sup_idem]

section Ownership
open Obelisk Lean.Grind

variable {α Θ : Type}
variable [CommRing α] [LE α] [LT α] [Std.IsLinearOrder α] [Std.LawfulOrderLT α] [OrderedRing α]

/-- (b1) The locked file: a boundary point is a cell and is not in the interior. -/
theorem boundary_in_cells_not_interior (p : Pt α Θ) (hp : OnLateralInterface p) :
    IsCell p ∧ ¬ InInterior p := by
  rw [isCell_iff_inCellDomain]
  simp only [OnLateralInterface, InCellDomain, InInterior] at *
  grind

/-- (b2) With the strict exterior and the interior, a boundary point is in neither. -/
theorem boundary_in_neither_strict (p : Pt α Θ) (hp : OnLateralInterface p) :
    ¬ InStrictExterior p ∧ ¬ InInterior p := by
  simp only [OnLateralInterface, InStrictExterior, InInterior] at *
  grind

/-- (b3) With the cells and the closed cone, a boundary point is in both. -/
theorem boundary_in_both_closed (p : Pt α Θ) (hp : OnLateralInterface p) :
    IsCell p ∧ InCone p := by
  rw [isCell_iff_inCellDomain]
  simp only [OnLateralInterface, InCellDomain, InCone] at *
  grind

/-- (b4) The mirror image of the cell field is the off-axis interior together with the
boundary. -/
theorem swap_cell_iff (p : Pt α Θ) :
    IsCell (swap p) ↔ InStrictInterior p ∨ OnLateralInterface p := by
  rw [isCell_iff_inCellDomain]
  simp only [InCellDomain, swap, InStrictInterior, OnLateralInterface]
  grind

end Ownership

end SubstrateTests

open SubstrateTests in
#print axioms Lat.neg_orT
open SubstrateTests in
#print axioms val4_is_two_level_pairs
open SubstrateTests in
#print axioms swap_is_mirror
open SubstrateTests in
#print axioms interface_iff_mirror_fixed
open SubstrateTests in
#print axioms swap_axis_in_neither
open SubstrateTests in
#print axioms conf_interior_iff
open SubstrateTests in
#print axioms conf_cell_of_lt
open SubstrateTests in
#print axioms conf_wall_not_cell
open SubstrateTests in
#print axioms conf_rim_is_apex
open SubstrateTests in
#print axioms idempotent_group_is_trivial
open SubstrateTests in
#print axioms Val4.join_eq_xor_iff
open SubstrateTests in
#print axioms Val4.same_join
open SubstrateTests in
#print axioms Val4.both_not_invertible
open SubstrateTests in
#print axioms diagonal_is_lagrangian_diff
open SubstrateTests in
#print axioms swap_iso_or_anti
open SubstrateTests in
#print axioms supp_add
open SubstrateTests in
#print axioms supp_mul
open SubstrateTests in
#print axioms conflate_is_strictness
open SubstrateTests in
#print axioms off_boundary_unchanged
open SubstrateTests in
#print axioms Lat.joinK_above
open SubstrateTests in
#print axioms swap_cell_iff
open SubstrateTests in
#print axioms boundary_in_cells_not_interior
