import ObeliskCore_NumberFree
import Positional_Layers0to2

/-!
# BoundaryProbe  (Tier 3, working file, not part of any floor)

Lean 4.36.0, core only (`Init`), plus two imports: the number-free floor, unchanged, and
`Positional_Layers0to2.lean`. Build with `sh check.sh` in this folder.

THE PRIMITIVE. Probing the boundary is a charge test.

  §1  Sectors. The four cell values read as two charges, one per rail.
      Fusion: how two sectors combine. Fusion cancels: a sector fused with itself is empty.
  §2  The probe. A yes/no reply of one sector to one test line. The mirror respects it.
      Two test lines read a sector exactly, and nothing else about it.
  §3  Gapped boundaries. Sets of sectors that a boundary can absorb. There are exactly two,
      the mirror exchanges them, and each one reads one rail. A third set is absorbed only
      with a twist; it is exactly the set the mirror fixes.
  §4  The defect. The boundary itself is NOT a sector. Fusion with it is a relation, not a
      function. Defect with defect has exactly two channels: the two sectors the mirror
      fixes. Associativity of the whole table is checked.
  §5  Composition with the order geometry. The sector of a pair of levels is its `rails`.
      The two fields are the two boundary readings. A level against itself reads a channel
      of the defect squared.

No numbers. No distance. No probability. No measure. No `sorry`. `propext` at most.

CHOSEN here, not derived (the dictionary):
* `neither` is the empty sector, `is` carries the first charge, `isNot` the second, `both`
  carries the two together. The first rail is the first charge.
* `fuse`, `link` and `spin` are DEFINITIONS. They are the two-level case of the forms that
  obelisk-v6 `Bridges/Exchange.lean` states with numbers. This file is not compiled against
  obelisk-v6; that link is a reading.
* The two defect objects and the table `chan` are a DEFINITION. What is checked about the
  table is that it is commutative, has a unit, and is associative as a relation.
Physical names (gauge theory, anyon, duality defect, symmetry field theory) are readings of
this finite algebra. No theorem here is a statement of physics.

REMOVED 2026-12-09, on the owner's word: a former §6 that built a probe out of the floor's
units and wiring. Nothing in this file uses a unit, a screen or wiring.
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

/-- "For every cell" can be decided by looking at the four cells. -/
instance decForallCell (p : Cell4 → Prop) [DecidablePred p] : Decidable (∀ c, p c) :=
  decidable_of_iff (p Cell4.neither ∧ p Cell4.is ∧ p Cell4.isNot ∧ p Cell4.both)
    ⟨fun h c => by
        obtain ⟨a, b⟩ := c
        cases a <;> cases b
        · exact h.1
        · exact h.2.2.1
        · exact h.2.1
        · exact h.2.2.2,
     fun h => ⟨h _, h _, h _, h _⟩⟩

namespace Sector

/-! ## §1. Sectors and fusion -/

/-- Exclusive or: exactly one of the two. -/
def x2 (a b : Bool) : Bool := Bool.xor a b

/-- FUSION. Combine two sectors, rail by rail, and two of the same charge cancel. -/
def fuse (x y : Cell4) : Cell4 := ⟨x2 x.pos y.pos, x2 x.neg y.neg⟩

/-- A sector with exactly one charge. -/
def odd (x : Cell4) : Bool := x2 x.pos x.neg

theorem fuse_assoc (x y z : Cell4) : fuse (fuse x y) z = fuse x (fuse y z) := by bash3 x y z
theorem fuse_comm (x y : Cell4) : fuse x y = fuse y x := by bash2 x y
theorem fuse_neither (x : Cell4) : fuse Cell4.neither x = x := by bash1 x

/-- CANCELLATION. Every sector is its own opposite. -/
theorem fuse_self (x : Cell4) : fuse x x = Cell4.neither := by bash1 x

/-- The two charges together are `both`. -/
theorem fuse_is_isNot : fuse Cell4.is Cell4.isNot = Cell4.both := rfl

theorem fuse_eq_neither_iff (x y : Cell4) : fuse x y = Cell4.neither ↔ x = y := by bash2 x y

/-- The mirror respects fusion. -/
theorem mirror_fuse (x y : Cell4) :
    Cell4.mirror (fuse x y) = fuse (Cell4.mirror x) (Cell4.mirror y) := by bash2 x y

/-- A sector with one charge, fused with its mirror image, is `both`. -/
theorem fuse_mirror_of_pure (x : Cell4) (h : Cell4.Pure x) :
    fuse x (Cell4.mirror x) = Cell4.both := by
  revert h
  bash1 x

/-- A sector the mirror fixes, fused with its mirror image, is empty. -/
theorem fuse_mirror_of_fixed (x : Cell4) (h : Cell4.mirror x = x) :
    fuse x (Cell4.mirror x) = Cell4.neither := by
  revert h
  bash1 x

/-- `odd` says exactly: this sector is one of the two units. -/
theorem odd_iff_pure (x : Cell4) : odd x = true ↔ Cell4.Pure x := by bash1 x

/-- Not `odd` says exactly: the mirror fixes this sector. -/
theorem not_odd_iff_fixed (x : Cell4) : odd x = false ↔ Cell4.mirror x = x := by bash1 x

/-! ### Fusion against the floor's merge

The floor's merge never cancels. Fusion does. They differ by exactly the shared part. -/

/-- Merge is fusion, corrected by what the two have in common. -/
theorem add_eq_fuse_fuse_meetK (x y : Cell4) :
    Cell4.add x y = fuse (fuse x y) (Cell.meetK x y) := by bash2 x y

/-- Merge and fusion agree exactly when the two share no rail. -/
theorem add_eq_fuse_iff (x y : Cell4) :
    Cell4.add x y = fuse x y ↔ Cell.meetK x y = Cell4.neither := by bash2 x y

/-- Fusion is below merge in the information order: fusion only removes. -/
theorem fuse_le_add (x y : Cell4) : Cell4.le (fuse x y) (Cell4.add x y) := by bash2 x y

/-! ## §2. The probe -/

/-- THE PROBE. The yes/no reply of sector `x` to test line `t`: yes when the first charge of
one meets the second charge of the other, an odd number of times. -/
def link (x t : Cell4) : Bool := x2 (x.pos && t.neg) (x.neg && t.pos)

/-- The twist of a sector: yes exactly when it carries the two charges together. -/
def spin (x : Cell4) : Bool := x.pos && x.neg

theorem link_comm (x t : Cell4) : link x t = link t x := by bash2 x t

/-- No sector sees itself. -/
theorem link_self (x : Cell4) : link x x = false := by bash1 x

theorem link_neither (t : Cell4) : link Cell4.neither t = false := by bash1 t

/-- The reply to a fused sector is the two replies combined. -/
theorem link_fuse (x y t : Cell4) : link (fuse x y) t = x2 (link x t) (link y t) := by
  bash3 x y t

/-- The mirror respects the probe: mirror the boundary and the test line, same reply. -/
theorem link_mirror (x t : Cell4) : link (Cell4.mirror x) (Cell4.mirror t) = link x t := by
  bash2 x t

/-- Mirroring the test line is the same as mirroring the sector. -/
theorem link_mirror_left (x t : Cell4) : link (Cell4.mirror x) t = link x (Cell4.mirror t) := by
  bash2 x t

theorem spin_mirror (x : Cell4) : spin (Cell4.mirror x) = spin x := by bash1 x

/-- Only `both` has a twist. -/
theorem spin_iff_both (x : Cell4) : spin x = true ↔ x = Cell4.both := by bash1 x

/-- The probe is what the twist does to a fusion: twist of the whole, against the two twists. -/
theorem link_eq_spin (x y : Cell4) : link x y = x2 (spin (fuse x y)) (x2 (spin x) (spin y)) := by
  bash2 x y

/-- A PROBE READS THE SECTOR. Test with `isNot`, then with `is`: the two replies are the two
rails. -/
theorem probe_reads_sector (x : Cell4) : (⟨link x Cell4.isNot, link x Cell4.is⟩ : Cell4) = x := by
  bash1 x

/-- NOTHING IS HIDDEN FROM THE PROBE. A sector that every test line misses is empty. -/
theorem link_nondegenerate (x : Cell4) (h : ∀ t, link x t = false) : x = Cell4.neither := by
  have h1 := h Cell4.isNot
  have h2 := h Cell4.is
  revert h1 h2
  bash1 x

/-- ONLY THE SECTOR COMES BACK. Two sectors are the same exactly when every probe replies the
same. -/
theorem same_sector_iff_same_replies (x y : Cell4) : x = y ↔ ∀ t, link x t = link y t := by
  constructor
  · intro h t
    rw [h]
  · intro h
    have h1 := h Cell4.isNot
    have h2 := h Cell4.is
    revert h1 h2
    bash2 x y

/-- Two different sectors are told apart by one of the two test lines. -/
theorem probes_separate (x y : Cell4) (h : x ≠ y) :
    link x Cell4.isNot ≠ link y Cell4.isNot ∨ link x Cell4.is ≠ link y Cell4.is := by
  revert h
  bash2 x y

/-! ## §3. Gapped boundaries -/

/-- A set of sectors: one yes/no per sector. -/
structure Sub where
  onNeither : Bool
  onIs : Bool
  onIsNot : Bool
  onBoth : Bool
  deriving DecidableEq

/-- Membership. -/
def Sub.mem (S : Sub) (c : Cell4) : Bool :=
  match c with
  | ⟨false, false⟩ => S.onNeither
  | ⟨true, false⟩ => S.onIs
  | ⟨false, true⟩ => S.onIsNot
  | ⟨true, true⟩ => S.onBoth

/-- Closed: holds the empty sector, and the fusion of any two of its members. -/
def Sub.Closed (S : Sub) : Prop :=
  S.mem Cell4.neither = true ∧
    ∀ x y, S.mem x = true → S.mem y = true → S.mem (fuse x y) = true

/-- Mutually blind: no member replies to another. -/
def Sub.Blind (S : Sub) : Prop := ∀ x y, S.mem x = true → S.mem y = true → link x y = false

/-- Full: anything that no member replies to is already a member. -/
def Sub.Full (S : Sub) : Prop :=
  ∀ z, (∀ x, S.mem x = true → link x z = false) → S.mem z = true

/-- Untwisted: no member has a twist. -/
def Sub.Untwisted (S : Sub) : Prop := ∀ x, S.mem x = true → spin x = false

instance (S : Sub) : Decidable S.Closed :=
  inferInstanceAs (Decidable (S.mem Cell4.neither = true ∧
    ∀ x y, S.mem x = true → S.mem y = true → S.mem (fuse x y) = true))
instance (S : Sub) : Decidable S.Blind :=
  inferInstanceAs (Decidable (∀ x y, S.mem x = true → S.mem y = true → link x y = false))
instance (S : Sub) : Decidable S.Full :=
  inferInstanceAs (Decidable (∀ z, (∀ x, S.mem x = true → link x z = false) → S.mem z = true))
instance (S : Sub) : Decidable S.Untwisted :=
  inferInstanceAs (Decidable (∀ x, S.mem x = true → spin x = false))

/-- The boundary that absorbs the first charge: `neither` and `is`. -/
def absorbsIs : Sub := ⟨true, true, false, false⟩

/-- The boundary that absorbs the second charge: `neither` and `isNot`. -/
def absorbsIsNot : Sub := ⟨true, false, true, false⟩

/-- The set the mirror fixes: `neither` and `both`. -/
def fixedSet : Sub := ⟨true, false, false, true⟩

/-- The mirror image of a set of sectors. -/
def Sub.mirror (S : Sub) : Sub := ⟨S.onNeither, S.onIsNot, S.onIs, S.onBoth⟩

theorem Sub.mem_mirror (S : Sub) (c : Cell4) : S.mirror.mem c = S.mem (Cell4.mirror c) := by
  obtain ⟨n, i, u, b⟩ := S
  obtain ⟨p, q⟩ := c
  cases p <;> cases q <;> rfl

/-- THREE AND ONLY THREE. The sets that are closed, mutually blind and full. -/
theorem selfDual_iff (S : Sub) :
    (S.Closed ∧ S.Blind ∧ S.Full) ↔ S = absorbsIs ∨ S = absorbsIsNot ∨ S = fixedSet := by
  obtain ⟨n, i, u, b⟩ := S
  cases n <;> cases i <;> cases u <;> cases b <;> decide

/-- TWO AND ONLY TWO. Ask also for no twist, and the set the mirror fixes drops out. -/
theorem gapped_iff (S : Sub) :
    (S.Closed ∧ S.Blind ∧ S.Full ∧ S.Untwisted) ↔ S = absorbsIs ∨ S = absorbsIsNot := by
  obtain ⟨n, i, u, b⟩ := S
  cases n <;> cases i <;> cases u <;> cases b <;> decide

/-- The third set fails only by its twist. -/
theorem fixedSet_twisted :
    fixedSet.Closed ∧ fixedSet.Blind ∧ fixedSet.Full ∧ ¬ fixedSet.Untwisted := by decide

/-- The mirror exchanges the two boundaries and keeps the third set. -/
theorem mirror_exchanges_boundaries :
    absorbsIs.mirror = absorbsIsNot ∧ absorbsIsNot.mirror = absorbsIs ∧
      fixedSet.mirror = fixedSet := ⟨rfl, rfl, rfl⟩

/-- A set is its own mirror image exactly when it treats `is` and `isNot` alike. Of the three
sets above, only the fixed set is. -/
theorem only_fixedSet_is_mirror_symmetric (S : Sub)
    (h : S = absorbsIs ∨ S = absorbsIsNot ∨ S = fixedSet) : S.mirror = S ↔ S = fixedSet := by
  obtain ⟨n, i, u, b⟩ := S
  revert h
  cases n <;> cases i <;> cases u <;> cases b <;> decide

/-- The fixed set is the set of sectors the mirror fixes. -/
theorem mem_fixedSet_iff (c : Cell4) : fixedSet.mem c = true ↔ Cell4.mirror c = c := by
  bash1 c

/-- WHAT A BOUNDARY READS. What is left of a sector at a boundary: yes when the boundary does
not absorb it. -/
def Sub.reads (S : Sub) (c : Cell4) : Bool := !S.mem c

/-- The boundary that absorbs `isNot` reads the first rail. -/
theorem reads_absorbsIsNot (c : Cell4) : absorbsIsNot.reads c = c.pos := by bash1 c

/-- The boundary that absorbs `is` reads the second rail. -/
theorem reads_absorbsIs (c : Cell4) : absorbsIs.reads c = c.neg := by bash1 c

/-- The fixed set reads "exactly one charge". -/
theorem reads_fixedSet (c : Cell4) : fixedSet.reads c = odd c := by bash1 c

/-- A SECTOR IS THE PAIR OF ITS TWO BOUNDARY READINGS. One boundary per rail. -/
theorem sector_is_two_readings (c : Cell4) :
    (⟨absorbsIsNot.reads c, absorbsIs.reads c⟩ : Cell4) = c := by bash1 c

/-- Each of the three readings turns fusion into "exactly one of the two". -/
theorem reads_fuse (S : Sub) (h : S = absorbsIs ∨ S = absorbsIsNot ∨ S = fixedSet)
    (x y : Cell4) : S.reads (fuse x y) = x2 (S.reads x) (S.reads y) := by
  cases h with
  | inl h => subst h; bash2 x y
  | inr h =>
    cases h with
    | inl h => subst h; bash2 x y
    | inr h => subst h; bash2 x y

/-! ## §4. The defect -/

/-- The things that can be fused: a sector, or one of two defects. The defects are the
boundary itself, not a value read at it. -/
inductive Obj where
  | sec (c : Cell4)
  | tw (s : Bool)
  deriving DecidableEq

/-- THE FUSION TABLE, as a relation. `chan a b c` says: `c` is a possible result of fusing
`a` with `b`.
* sector with sector: the one result is their fusion.
* sector with defect: a defect. A sector with exactly one charge changes which defect.
* defect with defect: every sector whose "exactly one charge" matches "the two defects
  differ". -/
def chan : Obj → Obj → Obj → Bool
  | .sec a, .sec b, .sec c => decide (c = fuse a b)
  | .sec a, .tw s, .tw t => decide (t = x2 s (odd a))
  | .tw s, .sec a, .tw t => decide (t = x2 s (odd a))
  | .tw s, .tw t, .sec c => decide (odd c = x2 s t)
  | _, _, _ => false

/-- "Some object", checked on all six. -/
def anyObj (p : Obj → Bool) : Bool :=
  p (.sec ⟨false, false⟩) || p (.sec ⟨true, false⟩) || p (.sec ⟨false, true⟩) ||
    p (.sec ⟨true, true⟩) || p (.tw false) || p (.tw true)

local macro "obj1" x:ident : tactic =>
  `(tactic| rcases $x:ident with ⟨(_ | _), (_ | _)⟩ | (_ | _))

theorem anyObj_iff (p : Obj → Bool) : anyObj p = true ↔ ∃ d, p d = true := by
  constructor
  · intro h
    unfold anyObj at h
    cases h1 : p (.sec ⟨false, false⟩) with
    | true => exact ⟨_, h1⟩
    | false =>
      cases h2 : p (.sec ⟨true, false⟩) with
      | true => exact ⟨_, h2⟩
      | false =>
        cases h3 : p (.sec ⟨false, true⟩) with
        | true => exact ⟨_, h3⟩
        | false =>
          cases h4 : p (.sec ⟨true, true⟩) with
          | true => exact ⟨_, h4⟩
          | false =>
            cases h5 : p (.tw false) with
            | true => exact ⟨_, h5⟩
            | false =>
              cases h6 : p (.tw true) with
              | true => exact ⟨_, h6⟩
              | false =>
                rw [h1, h2, h3, h4, h5, h6] at h
                cases h
  · intro ⟨d, hd⟩
    unfold anyObj
    obj1 d <;> rw [hd] <;> simp only [Bool.true_or, Bool.or_true]

/-- Sector with sector: one channel, their fusion. -/
theorem chan_sectors (a b c : Cell4) : chan (.sec a) (.sec b) (.sec c) = true ↔ c = fuse a b := by
  bash3 a b c

/-- The empty sector is the unit of the table. -/
theorem chan_unit (a b : Obj) : chan (.sec Cell4.neither) a b = true ↔ b = a := by
  obj1 a <;> obj1 b <;> decide

/-- The table does not care about order. -/
theorem chan_comm (a b c : Obj) : chan a b c = chan b a c := by
  obj1 a <;> obj1 b <;> obj1 c <;> rfl

/-- THE DEFECT SQUARED. A defect fused with itself has exactly the channels the mirror fixes:
`neither` and `both`. Two channels, both open. -/
theorem defect_squared (s : Bool) (c : Cell4) :
    chan (.tw s) (.tw s) (.sec c) = true ↔ Cell4.mirror c = c := by
  cases s <;> bash1 c

theorem defect_squared_channels (s : Bool) (c : Cell4) :
    chan (.tw s) (.tw s) (.sec c) = true ↔ c = Cell4.neither ∨ c = Cell4.both := by
  cases s <;> bash1 c

/-- The two defects fused with each other have exactly the channels `is` and `isNot`. -/
theorem defect_cross (s : Bool) (c : Cell4) :
    chan (.tw s) (.tw (!s)) (.sec c) = true ↔ Cell4.Pure c := by
  cases s <;> bash1 c

/-- Two defects never fuse to a defect. -/
theorem defect_defect_is_sector (s t u : Bool) : chan (.tw s) (.tw t) (.tw u) = false := rfl

/-- A sector the mirror fixes leaves the defect as it is. A sector with one charge turns it
into the other defect. -/
theorem sector_on_defect (a : Cell4) (s t : Bool) :
    chan (.sec a) (.tw s) (.tw t) = true ↔ t = x2 s (odd a) := by
  cases s <;> cases t <;> bash1 a

/-- THE DEFECT HAS NO INVERSE. Nothing fuses with a defect to give only the empty sector. -/
theorem defect_not_invertible (s : Bool) (y : Obj)
    (h : ∀ z, chan (.tw s) y z = true ↔ z = .sec Cell4.neither) : False := by
  have hb := h (.sec Cell4.both)
  have hn := h (.sec Cell4.neither)
  cases s <;> obj1 y <;> revert hb hn <;> decide

/-- Every sector has an inverse: itself. -/
theorem sector_invertible (a : Cell4) (z : Obj) :
    chan (.sec a) (.sec a) z = true ↔ z = .sec Cell4.neither := by
  obj1 z <;> bash1 a

/-- ASSOCIATIVITY, as a relation. Fusing `a` with `b` and then with `c` can give `x` exactly
when fusing `a` with the result of `b` and `c` can. All 1296 cases. -/
theorem chan_assoc_bool (a b c x : Obj) :
    anyObj (fun d => chan a b d && chan d c x) = anyObj (fun d => chan b c d && chan a d x) := by
  obj1 a <;> obj1 b <;> obj1 c <;> obj1 x <;> rfl

theorem chan_assoc (a b c x : Obj) :
    (∃ d, chan a b d = true ∧ chan d c x = true) ↔
      (∃ d, chan b c d = true ∧ chan a d x = true) := by
  constructor
  · intro ⟨d, h1, h2⟩
    have h : anyObj (fun d => chan a b d && chan d c x) = true :=
      (anyObj_iff _).mpr ⟨d, and_true_iff.mpr ⟨h1, h2⟩⟩
    rw [chan_assoc_bool] at h
    obtain ⟨d', hd'⟩ := (anyObj_iff _).mp h
    exact ⟨d', and_true_iff.mp hd'⟩
  · intro ⟨d, h1, h2⟩
    have h : anyObj (fun d => chan b c d && chan a d x) = true :=
      (anyObj_iff _).mpr ⟨d, and_true_iff.mpr ⟨h1, h2⟩⟩
    rw [← chan_assoc_bool] at h
    obtain ⟨d', hd'⟩ := (anyObj_iff _).mp h
    exact ⟨d', and_true_iff.mp hd'⟩

/-- THE MIRROR RESPECTS THE WHOLE TABLE. It acts on sectors and leaves each defect alone. -/
def Obj.mirror : Obj → Obj
  | .sec c => .sec (Cell4.mirror c)
  | .tw s => .tw s

theorem chan_mirror (a b c : Obj) : chan a.mirror b.mirror c.mirror = chan a b c := by
  obj1 a <;> obj1 b <;> obj1 c <;> rfl

end Sector

/-! ## §5. Composition with the order geometry -/

open Sector

/-- The sector of a pair of levels is its `rails`. The exterior field is the reading of one
boundary; the interior field is the reading of the other. -/
theorem fields_are_boundary_readings (Λ : Levels) (p : Λ.P × Λ.P) :
    (exteriorField Λ p ↔ absorbsIsNot.reads (Λ.rails p.1 p.2) = true) ∧
    (interiorField Λ p ↔ absorbsIs.reads (Λ.rails p.1 p.2) = true) := by
  constructor
  · rw [reads_absorbsIsNot]
    exact Iff.rfl
  · rw [reads_absorbsIs]
    exact Iff.rfl

/-- The mirror image of a pair carries the mirror sector. In the floor: `Levels.rails_swap`. -/
theorem sector_of_mirror_image (Λ : Levels) (p : Λ.P × Λ.P) :
    Λ.rails (swap p).1 (swap p).2 = Cell4.mirror (Λ.rails p.1 p.2) :=
  Λ.rails_swap p.1 p.2

/-- A pair that is its own mirror image carries a sector the mirror fixes. -/
theorem rest_carries_fixed_sector (Λ : Levels) (p : Λ.P × Λ.P) (h : swap p = p) :
    Cell4.mirror (Λ.rails p.1 p.2) = Λ.rails p.1 p.2 := by
  have e := sector_of_mirror_image Λ p
  rw [h] at e
  exact e.symm

/-- THE BOUNDARY READS A CHANNEL OF THE DEFECT SQUARED. A level against itself reads `both`
with closed fields and `neither` with strict fields. Each is a channel of defect with
defect, and those are the only two channels. -/
theorem boundary_reads_defect_channel (Λ : Levels) (x : Λ.P) (s : Bool) :
    chan (.tw s) (.tw s) (.sec (Λ.rails x x)) = true ∧
      chan (.tw s) (.tw s) (.sec (Cell.conflate (Λ.rails x x))) = true := by
  rw [Λ.rails_diag]
  cases s <;> decide

/-- The reading of any pair is a channel of defect with defect exactly when it is `both` or
`neither`: the two levels read as one, or they do not compare. -/
theorem defect_channel_iff (Λ : Levels) (x y : Λ.P) (s : Bool) :
    chan (.tw s) (.tw s) (.sec (Λ.rails x y)) = true ↔
      Λ.rails x y = Cell4.both ∨ Λ.rails x y = Cell4.neither := by
  rw [defect_squared_channels]
  exact Or.comm

/-- ON A CHAIN, with antisymmetry: a pair reads a channel of the defect squared exactly when
it is on the boundary. -/
theorem chain_defect_channel_iff_boundary (Λ : Levels) (htot : Total Λ) (ha : Antisymm Λ)
    (x y : Λ.P) (s : Bool) :
    chan (.tw s) (.tw s) (.sec (Λ.rails x y)) = true ↔ x = y := by
  rw [defect_channel_iff]
  constructor
  · intro h
    cases h with
    | inl h => exact (rails_both_iff Λ ha x y).mp h
    | inr h => exact False.elim ((total_iff_never_neither Λ).mp htot x y h)
  · intro h
    exact Or.inl ((rails_both_iff Λ ha x y).mpr h)

/-- OFF THE BOUNDARY, on a chain with antisymmetry: a pair reads a channel of the two
different defects, which is a sector with exactly one charge. -/
theorem chain_cross_channel_iff_off_boundary (Λ : Levels) (htot : Total Λ) (ha : Antisymm Λ)
    (x y : Λ.P) (s : Bool) :
    chan (.tw s) (.tw (!s)) (.sec (Λ.rails x y)) = true ↔ x ≠ y := by
  rw [defect_cross]
  constructor
  · intro hp hxy
    have hb := (rails_both_iff Λ ha x y).mpr hxy
    rw [hb] at hp
    revert hp
    decide
  · intro hne
    have hnb : Λ.rails x y ≠ Cell4.both := fun h => hne ((rails_both_iff Λ ha x y).mp h)
    have hnn : Λ.rails x y ≠ Cell4.neither := (total_iff_never_neither Λ).mp htot x y
    revert hnb hnn
    generalize Λ.rails x y = c
    bash1 c

/-- A pair with a side, taken together with its mirror image, fuses to `both`. -/
theorem pair_with_mirror_image_fuses_to_both (Λ : Levels) (p : Λ.P × Λ.P)
    (h : Cell4.Pure (Λ.rails p.1 p.2)) :
    fuse (Λ.rails p.1 p.2) (Λ.rails (swap p).1 (swap p).2) = Cell4.both := by
  rw [sector_of_mirror_image]
  exact fuse_mirror_of_pure _ h

end Positional

/-! ## Axioms of the headline results -/

#print axioms Positional.Sector.fuse_self
#print axioms Positional.Sector.add_eq_fuse_fuse_meetK
#print axioms Positional.Sector.link_fuse
#print axioms Positional.Sector.link_mirror
#print axioms Positional.Sector.link_eq_spin
#print axioms Positional.Sector.probe_reads_sector
#print axioms Positional.Sector.same_sector_iff_same_replies
#print axioms Positional.Sector.selfDual_iff
#print axioms Positional.Sector.gapped_iff
#print axioms Positional.Sector.mirror_exchanges_boundaries
#print axioms Positional.Sector.sector_is_two_readings
#print axioms Positional.Sector.reads_fuse
#print axioms Positional.Sector.defect_squared
#print axioms Positional.Sector.defect_cross
#print axioms Positional.Sector.defect_not_invertible
#print axioms Positional.Sector.chan_assoc
#print axioms Positional.Sector.chan_mirror
#print axioms Positional.fields_are_boundary_readings
#print axioms Positional.boundary_reads_defect_channel
#print axioms Positional.chain_defect_channel_iff_boundary
#print axioms Positional.chain_cross_channel_iff_off_boundary
