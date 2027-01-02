import ObeliskCore_NumberFree
import FourState_Tests
import NumberFree_BreakTests
import OperadicSymTFT_Tests
import CapsuleRuntime_Consolidation
import Positional_Layers0to2
import BoundaryProbe

/-!
# Invariants_Composed  (Tier 3, working file, not part of any floor)

Lean 4.36.0, core only (`Init`). This file adds no new mathematics. It does two jobs.

JOB 1. ONE ROOM. It loads every number-free file of obelisk-v4 into one environment, all
unchanged:

  the floor                 `ObeliskCore_NumberFree.lean`
  its two test files        `FourState_Tests.lean`, `NumberFree_BreakTests.lean`
  the two capsule suites    `OperadicSymTFT_Tests.lean`, `CapsuleRuntime_Consolidation.lean`
  the two positional files  `Positional_Layers0to2.lean`, `BoundaryProbe.lean`

That they load together shows no two of them clash. The four separate copies of the
four-value cell are then joined to the floor's cell by explicit maps, and each operation is
shown to be the floor's operation (§A). The doubled sectors, the pointed orders and the ledger
of the other files are joined the same way (§B, §C, §D).

JOB 2. FOUR PRIMITIVES, each as one theorem assembled from results that are already checked
in the files above (§E). Each is stated for the one structure of the theory: an order with a
yes/no comparison, read through the four-value cell.

  A probe                         `primitive_probe`
  A polarized boundary            `primitive_polarized_boundary`
  A pointed order with a mirror   `primitive_pointed_order`
  One-way moves                   `primitive_one_way`
  (and how sectors combine        `primitive_fusion`)

JOB 3. THE INVARIANTS of the floor (ledger Column A), each as one theorem built from the same
checked results, with no numbers (§F).

  1. No clock and no single score   `invariant_no_clock_no_score`
  2. (EMPTY)
  3. A one-way ledger               `invariant_one_way_ledger`
  4. Three motions                  `invariant_three_motions`
  5. The cone, and flat labels      `invariant_cone_and_flat_labels`

ITEM 2 IS EMPTY ON PURPOSE. On 2026-12-09 the owner ripped up item 2 ("two-sided screens and
stateful units", with units wired to one another). It is to be started fresh. Nothing in §E
or §F uses a unit, a screen, a diagram or wiring. The floor file still contains that
material; this file does not use it.

Not joined here, on purpose: the v1 floor and its referee and candidate files (they use whole
numbers), and `v6-link/` (it is compiled against obelisk-v6 and uses its ordered ring).
The grouping, and the choice of which results stand under each heading, are made in this
file. The results themselves are not new.
-/

namespace Positional
open ObeliskCore

/-! ## §A. One cell. Four other copies of it, joined to the floor's. -/

/-- The cell of `FourState_Tests.lean`, as the floor's cell. -/
def ofVal (v : Val4) : Cell4 := ⟨v.pos, v.neg⟩
def toVal (c : Cell4) : Val4 := ⟨c.pos, c.neg⟩

theorem ofVal_toVal (c : Cell4) : ofVal (toVal c) = c := rfl
theorem toVal_ofVal (v : Val4) : toVal (ofVal v) = v := rfl

theorem ofVal_joinK (x y : Val4) : ofVal (Val4.joinK x y) = Cell4.add (ofVal x) (ofVal y) := rfl
theorem ofVal_meetK (x y : Val4) : ofVal (Val4.meetK x y) = Cell.meetK (ofVal x) (ofVal y) := rfl
theorem ofVal_orT (x y : Val4) : ofVal (Val4.orT x y) = Cell.orT (ofVal x) (ofVal y) := rfl
theorem ofVal_andT (x y : Val4) : ofVal (Val4.andT x y) = Cell.andT (ofVal x) (ofVal y) := rfl
theorem ofVal_conflateK (x : Val4) : ofVal (Val4.conflateK x) = Cell.conflate (ofVal x) := rfl

theorem ofVal_negT (x : Val4) : ofVal (Val4.negT x) = Cell4.mirror (ofVal x) := by
  rw [Cell4.mirror_rails]
  rfl

/-- Its order of refinement is the floor's order of merge. -/
theorem refinesK_iff (x y : Val4) : Val4.RefinesK x y ↔ Cell4.le (ofVal x) (ofVal y) := by
  constructor
  · intro h
    show Cell4.add (ofVal x) (ofVal y) = ofVal y
    rw [← ofVal_joinK]
    exact congrArg ofVal h
  · intro h
    have h' : ofVal (Val4.joinK x y) = ofVal y := h
    have := congrArg toVal h'
    rw [toVal_ofVal, toVal_ofVal] at this
    exact this

/-- The cell of `OperadicSymTFT_Tests.lean`, as the floor's cell. -/
def ofOp (v : OperadicSymTFT.Val4) : Cell4 := ⟨v.pos, v.neg⟩

theorem ofOp_merge (x y : OperadicSymTFT.Val4) :
    ofOp (OperadicSymTFT.Val4.merge x y) = Cell4.add (ofOp x) (ofOp y) := rfl
theorem ofOp_mul (x y : OperadicSymTFT.Val4) :
    ofOp (OperadicSymTFT.Val4.mul x y) = Cell4.mul (ofOp x) (ofOp y) := rfl
theorem ofOp_meetK (x y : OperadicSymTFT.Val4) :
    ofOp (OperadicSymTFT.Val4.meetK x y) = Cell.meetK (ofOp x) (ofOp y) := rfl

theorem ofOp_swapFields (x : OperadicSymTFT.Val4) :
    ofOp (OperadicSymTFT.Val4.swapFields x) = Cell4.mirror (ofOp x) := by
  rw [Cell4.mirror_rails]
  rfl

/-- Its "spin one half" test is the twist of the boundary probe. -/
theorem ofOp_spinHalf (x : OperadicSymTFT.Val4) :
    OperadicSymTFT.Val4.spinHalf x = Sector.spin (ofOp x) := rfl

/-- The cell of `CapsuleRuntime_Consolidation.lean`, as the floor's cell. -/
def ofCap (v : CapsuleRuntime.Val4) : Cell4 := ⟨v.pos, v.neg⟩

theorem ofCap_joinK (x y : CapsuleRuntime.Val4) :
    ofCap (CapsuleRuntime.Val4.joinK x y) = Cell4.add (ofCap x) (ofCap y) := rfl
theorem ofCap_mulP (x y : CapsuleRuntime.Val4) :
    ofCap (CapsuleRuntime.Val4.mulP x y) = Cell4.mul (ofCap x) (ofCap y) := rfl
theorem ofCap_meetK (x y : CapsuleRuntime.Val4) :
    ofCap (CapsuleRuntime.Val4.meetK x y) = Cell.meetK (ofCap x) (ofCap y) := rfl

theorem ofCap_negT (x : CapsuleRuntime.Val4) :
    ofCap (CapsuleRuntime.Val4.negT x) = Cell4.mirror (ofCap x) := by
  rw [Cell4.mirror_rails]
  rfl

/-- Its "clash" test is the twist, and its "pure" test is "exactly one charge". -/
theorem ofCap_isClash (x : CapsuleRuntime.Val4) :
    CapsuleRuntime.Val4.isClash x = Sector.spin (ofCap x) := rfl

theorem ofCap_isPurePolarized (x : CapsuleRuntime.Val4) :
    CapsuleRuntime.Val4.isPurePolarized x = Sector.odd (ofCap x) := by
  obtain ⟨a, b⟩ := x
  cases a <;> cases b <;> rfl

/-! ## §B. Sectors. The single copy sits inside the doubled one. -/

/-- A sector of the boundary probe, placed in the first copy of the doubled sectors. -/
def emb (c : Cell4) : OperadicSymTFT.Sector := ⟨c.pos, c.neg, false, false⟩

/-- Fusion is the same fusion. -/
theorem emb_fuse (x y : Cell4) :
    emb (Sector.fuse x y) = OperadicSymTFT.Sector.fuse (emb x) (emb y) := by
  obtain ⟨a, b⟩ := x
  obtain ⟨c, d⟩ := y
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem emb_neither : emb Cell4.neither = OperadicSymTFT.Sector.vacuum := rfl

/-- "Braids trivially" there is "the probe says no" here. -/
theorem emb_braidsTrivially (x y : Cell4) :
    OperadicSymTFT.Sector.braidsTrivially (emb x) (emb y) = !Sector.link x y := by
  obtain ⟨a, b⟩ := x
  obtain ⟨c, d⟩ := y
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

/-- "Is a boson" there is "has no twist" here. -/
theorem emb_isBoson (x : Cell4) : OperadicSymTFT.Sector.isBoson (emb x) = !Sector.spin x := by
  obtain ⟨a, b⟩ := x
  cases a <;> cases b <;> rfl

/-- TWO MIRRORS, TWO MODELS. The doubled sectors' mirror exchanges the two copies. The single
copy's mirror exchanges the two charges. They are different maps. -/
theorem two_mirrors_differ :
    emb (Cell4.mirror Cell4.is) ≠ OperadicSymTFT.Sector.swapFields (emb Cell4.is) := by decide

/-- The same placement into the capsule suite's doubled sectors. -/
def embCap (c : Cell4) : CapsuleRuntime.Sector := ⟨c.pos, c.neg, false, false⟩

theorem embCap_fuse (x y : Cell4) :
    embCap (Sector.fuse x y) = CapsuleRuntime.Sector.fuse (embCap x) (embCap y) := by
  obtain ⟨a, b⟩ := x
  obtain ⟨c, d⟩ := y
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

/-! ## §C. Orders. The floor's cone is the break tests' pointed order. -/

/-- A cone of the floor, as a pointed order of `NumberFree_BreakTests.lean`. -/
def toBreakLevels (Λ : ConeLevels) : BreakTests.Levels where
  P := Λ.P
  le := fun x y => Λ.le x y = true
  refl := Λ.refl
  trans := fun h₁ h₂ => Λ.trans h₁ h₂
  antisymm := fun h₁ h₂ => Λ.antisymm h₁ h₂
  pt := Λ.pt

theorem break_ext_iff (Λ : ConeLevels) (p : Λ.P × Λ.P) :
    BreakTests.Ext (toBreakLevels Λ) p ↔ Ext Λ p := Iff.rfl

theorem break_cone_iff (Λ : ConeLevels) (p : Λ.P × Λ.P) :
    BreakTests.Cone (toBreakLevels Λ) p ↔ Cone Λ p := Iff.rfl

theorem break_interior_iff (Λ : ConeLevels) (p : Λ.P × Λ.P) :
    BreakTests.Interior (toBreakLevels Λ) p ↔ StrictInt Λ p :=
  ⟨fun h => ⟨h.1, fun e => h.2 e.symm⟩, fun h => ⟨h.1, fun e => h.2 e.symm⟩⟩

/-- A break-test result, carried to every cone of the floor: closing a strict step lands in
the strict interior. -/
theorem return_is_interior (Λ : ConeLevels) (x y : Λ.P) (h : Ext Λ (x, y)) (hne : x ≠ y) :
    StrictInt Λ (y, x) ∧ ¬ Ext Λ (y, x) := by
  have r := BreakTests.return_is_interior (toBreakLevels Λ) x y ((break_ext_iff Λ (x, y)).mpr h) hne
  exact ⟨(break_interior_iff Λ (y, x)).mp r.1, fun he => r.2 ((break_ext_iff Λ (y, x)).mpr he)⟩

/-- Levels of the floor with antisymmetry, as levels of `FourState_Tests.lean`. -/
def toPairLevels (Λ : Levels) (ha : Antisymm Λ) : PairsAreFourState.Levels where
  P := Λ.P
  le := fun x y => Λ.le x y = true
  refl := Λ.refl
  antisymm := fun h₁ h₂ => ha _ _ h₁ h₂

/-- Its "both rails hold" is the floor's reading `both`. -/
theorem pair_rails_iff_both (Λ : Levels) (ha : Antisymm Λ) (x y : Λ.P) :
    (PairsAreFourState.railPos (toPairLevels Λ ha) (x, y) ∧
      PairsAreFourState.railNeg (toPairLevels Λ ha) (x, y)) ↔ Λ.rails x y = Cell4.both := by
  rw [rails_both_iff Λ ha]
  exact PairsAreFourState.both_iff_interface (toPairLevels Λ ha) x y

/-! ## §D. The ledger. The break tests' ledger is the floor's ledger. -/

def ofBreakStatus : BreakTests.Status → Status
  | .M => .M
  | .J => .J
  | .C => .C
  | .S => .S

theorem quiet_agrees (a b : BreakTests.Status) :
    BreakTests.Quiet a b ↔ Quiet (ofBreakStatus a) (ofBreakStatus b) := by
  constructor
  · intro h
    cases h
    · exact .engage
    · exact .burn
    · exact .relax
  · intro h
    cases a <;> cases b <;> first | exact .engage | exact .burn | exact .relax | cases h

/-! ## §E. The primitives -/

/-- A PROBE.
A pair of places is read by two yes/no answers. Exchanging the pair is the mirror. The
reading is the pair against its own mirror image. A probe gets back the two answers and
nothing else, and the two answers are the readings of the two boundaries. -/
theorem primitive_probe (Λ : Levels) (x y : Λ.P) (c : Cell4) :
    Λ.rails y x = Cell4.mirror (Λ.rails x y) ∧
    (plane Λ).rails (x, y) (swap (x, y)) = Λ.rails x y ∧
    (⟨Sector.link c Cell4.isNot, Sector.link c Cell4.is⟩ : Cell4) = c ∧
    (⟨Sector.absorbsIsNot.reads c, Sector.absorbsIs.reads c⟩ : Cell4) = c :=
  ⟨Λ.rails_swap x y, probe_is_mirror_comparison Λ (x, y), Sector.probe_reads_sector c,
    Sector.sector_is_two_readings c⟩

/-- A POLARIZED BOUNDARY.
There are exactly two boundaries and the mirror exchanges them. The mirror fixes exactly
`neither` and `both`. Those two are exactly the channels of the defect with itself. A level
read against itself is `both`, which is one of those channels. -/
theorem primitive_polarized_boundary (Λ : Levels) (x : Λ.P) (s : Bool) (S : Sector.Sub)
    (c : Cell4) :
    ((S.Closed ∧ S.Blind ∧ S.Full ∧ S.Untwisted) ↔
      S = Sector.absorbsIs ∨ S = Sector.absorbsIsNot) ∧
    Sector.absorbsIs.mirror = Sector.absorbsIsNot ∧
    (Cell4.mirror c = c ↔ c = Cell4.neither ∨ c = Cell4.both) ∧
    (Sector.chan (.tw s) (.tw s) (.sec c) = true ↔ Cell4.mirror c = c) ∧
    Λ.rails x x = Cell4.both ∧
    Sector.chan (.tw s) (.tw s) (.sec (Λ.rails x x)) = true :=
  ⟨Sector.gapped_iff S, Sector.mirror_exchanges_boundaries.1, Cell.mirror_fixed_iff c,
    Sector.defect_squared s c, Λ.rails_diag x, (boundary_reads_defect_channel Λ x s).1⟩

/-- HOW SECTORS COMBINE.
Fusion is associative, also with the defects in the table. A sector fused with itself is
empty. The mirror respects fusion. -/
theorem primitive_fusion (a b c x : Sector.Obj) (u v : Cell4) :
    ((∃ d, Sector.chan a b d = true ∧ Sector.chan d c x = true) ↔
      (∃ d, Sector.chan b c d = true ∧ Sector.chan a d x = true)) ∧
    Sector.fuse u u = Cell4.neither ∧
    Cell4.mirror (Sector.fuse u v) = Sector.fuse (Cell4.mirror u) (Cell4.mirror v) :=
  ⟨Sector.chan_assoc a b c x, Sector.fuse_self u, Sector.mirror_fuse u v⟩

/-- A POINTED ORDER WITH A MIRROR.
One bottom point, and it is the only pair of the cone in neither field. The mirror exchanges
the two fields. Readings along a path obey the triangle law. `both` is read only at the
same place. The bottom point is in every closed set that holds anything. -/
theorem primitive_pointed_order (Λ : ConeLevels) (p : Λ.P × Λ.P) :
    ((Cone Λ p ∧ ¬ Ext Λ p ∧ ¬ StrictInt Λ p) ↔ p = (Λ.pt, Λ.pt)) ∧
    (exteriorField Λ.toLevels (swap p) ↔ interiorField Λ.toLevels p) ∧
    (∀ x y z, Cell4.le (Cell.meetK (Λ.toLevels.rails x y) (Λ.toLevels.rails y z))
      (Λ.toLevels.rails x z)) ∧
    (∀ x y, Λ.toLevels.rails x y = Cell4.both ↔ x = y) ∧
    (∀ C : Λ.P → Prop, DownOpen Λ.toLevels C → ∀ x, C x → C Λ.pt) :=
  ⟨apex_unique Λ p, swap_exchanges_fields Λ.toLevels p,
    (triangle_iff_trans Λ.toLevels).mp (fun _ _ _ h₁ h₂ => Λ.trans h₁ h₂),
    rails_both_iff Λ.toLevels (fun _ _ h₁ h₂ => Λ.antisymm h₁ h₂),
    fun _ hC _ hx => apex_in_every_closed Λ hC hx⟩

/-- ONE-WAY MOVES.
A finite ledger cannot move for ever. Every obligation can reach slack. A mismatch never
becomes a constraint. A reading that only rises can change at most twice. -/
theorem primitive_one_way (a : Status) :
    WellFounded (fun l' l => LStep l l') ∧
    QStar a .S ∧
    (∀ s, QStar .M s → s = .M ∨ s = .J ∨ s = .S) ∧
    (∀ w x y z : Cell4, (Cell4.le w x ∧ w ≠ x) → (Cell4.le x y ∧ x ≠ y) →
      (Cell4.le y z ∧ y ≠ z) → False) :=
  ⟨finite_ledger_wellFounded, all_reach_slack a, fun _ h => mismatch_future h,
    fun w x y z => Cell4.no_four_chain w x y z⟩

/-! ## §F. The invariants of the floor. Item 2 is empty on purpose. -/

/-- INVARIANT 1. NO CLOCK AND NO SINGLE SCORE.
Some pairs of places do not compare, so there is no one line to rank on. No order that the
mirror respects ranks `is` against `isNot`. -/
theorem invariant_no_clock_no_score (R : Cell4 → Cell4 → Prop)
    (hinv : ∀ x y, R (Cell4.mirror x) (Cell4.mirror y) ↔ R x y)
    (hanti : ∀ x y, R x y → R y x → x = y) :
    forkLevels.rails Fork.l Fork.r = Cell4.neither ∧
    (¬ R Cell4.is Cell4.isNot ∧ ¬ R Cell4.isNot Cell4.is) :=
  ⟨fork_reads_all_four.1, Cell.mirror_invariant_cannot_rank_units R hinv hanti⟩

/-- INVARIANT 3. A ONE-WAY LEDGER.
A finite ledger cannot move for ever. Every obligation can reach slack. A mismatch never
becomes a constraint, and a constraint only relaxes. -/
theorem invariant_one_way_ledger (a : Status) :
    WellFounded (fun l' l => LStep l l') ∧
    QStar a .S ∧
    (∀ s, QStar .M s → s = .M ∨ s = .J ∨ s = .S) ∧
    (∀ s, QStar .C s → s = .C ∨ s = .S) :=
  ⟨finite_ledger_wellFounded, all_reach_slack a, fun _ h => mismatch_future h,
    fun _ h => constraint_future h⟩

/-- INVARIANT 4. THREE MOTIONS.
A run that settles does not escape. A run that circulates does not escape. A run that comes
back and also settles agrees already. A reading that only rises can change at most twice. -/
theorem invariant_three_motions {St : Type} (T : St → St) (agree : St → Prop) (s : St) :
    (Settles T agree s → ¬ Escapes T agree s) ∧
    (Circulates T s → ¬ Escapes T agree s) ∧
    (Returns T s → Settles T agree s → agree s) ∧
    (∀ w x y z : Cell4, (Cell4.le w x ∧ w ≠ x) → (Cell4.le x y ∧ x ≠ y) →
      (Cell4.le y z ∧ y ≠ z) → False) :=
  ⟨settle_not_escape, circulate_not_escape, circulate_and_settle_force_agreement,
    fun w x y z => Cell4.no_four_chain w x y z⟩

/-- INVARIANT 5. THE CONE, AND FLAT LABELS.
One bottom point, the only pair of the cone in neither field. The mirror exchanges the two
fields. A level against itself reads `both`. Labels on edges that agree round every detour
are exactly the labels that come from one hidden value at each place. Mirror the boundary and
the test line together, and the probe replies the same. -/
theorem invariant_cone_and_flat_labels (Λ : ConeLevels) (p : Λ.P × Λ.P)
    {V : Type} (α : V → V → Cell4) (v₀ : V) (hp : ∀ u v, Cell4.Pure (α u v)) (c t : Cell4) :
    ((Cone Λ p ∧ ¬ Ext Λ p ∧ ¬ StrictInt Λ p) ↔ p = (Λ.pt, Λ.pt)) ∧
    (exteriorField Λ.toLevels (swap p) ↔ interiorField Λ.toLevels p) ∧
    Λ.toLevels.rails p.1 p.1 = Cell4.both ∧
    (Flat α ↔ Potential α) ∧
    Sector.link (Cell4.mirror c) (Cell4.mirror t) = Sector.link c t :=
  ⟨apex_unique Λ p, swap_exchanges_fields Λ.toLevels p, Λ.toLevels.rails_diag p.1,
    potential_iff_flat α v₀ hp, Sector.link_mirror c t⟩

end Positional

/-! ## Axioms of the primitives and the invariants -/

#print axioms Positional.primitive_probe
#print axioms Positional.primitive_polarized_boundary
#print axioms Positional.primitive_fusion
#print axioms Positional.primitive_pointed_order
#print axioms Positional.primitive_one_way
#print axioms Positional.invariant_no_clock_no_score
#print axioms Positional.invariant_one_way_ledger
#print axioms Positional.invariant_three_motions
#print axioms Positional.invariant_cone_and_flat_labels
