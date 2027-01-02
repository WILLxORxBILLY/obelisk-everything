/-!
# Tests of the four-state substrate against the floor (Lean 4.36.0, `Init` only)
-/

/-! ## A. The four-valued block from the shared chat, run as written -/

structure Val4 where
  pos : Bool -- Witness rail for "is"
  neg : Bool -- Witness rail for "is not"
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

def RefinesK (x y : Val4) : Prop := joinK x y = y

-- REPAIR (not in the shared chat): without this instance, `decide` cannot run on `RefinesK`
-- and the shared `negT_monotonic` does not compile.
instance (x y : Val4) : Decidable (RefinesK x y) :=
  inferInstanceAs (Decidable (joinK x y = y))

theorem klein_comm (x : Val4) : negT (conflateK x) = conflateK (negT x) := by
  cases x with | mk p n => cases p <;> cases n <;> decide

theorem negT_monotonic (x y : Val4) :
    RefinesK x y → RefinesK (negT x) (negT y) := by
  cases x with | mk px nx =>
  cases y with | mk py ny =>
  cases px <;> cases nx <;> cases py <;> cases ny <;> decide

/-- Checked here, claimed in the chat: the merge is idempotent, so it cannot count. -/
theorem join_idempotent (x : Val4) : joinK x x = x := by
  cases x with | mk p n => cases p <;> cases n <;> decide

/-- Checked here, claimed in the chat: the second flip reverses the merge order. -/
theorem conflate_reverses (x y : Val4) :
    RefinesK x y → RefinesK (conflateK y) (conflateK x) := by
  cases x with | mk px nx =>
  cases y with | mk py ny =>
  cases px <;> cases nx <;> cases py <;> cases ny <;> decide

/-- `both` is the top of the merge order: a one-way street with a sink. -/
theorem both_is_top (x : Val4) : RefinesK x both := by
  cases x with | mk p n => cases p <;> cases n <;> decide

end Val4

/-! ## B. The four states are already in the order of levels -/

namespace PairsAreFourState

structure Levels where
  P : Type
  le : P → P → Prop
  refl : ∀ x, le x x
  antisymm : ∀ {x y}, le x y → le y x → x = y

/-- Two rails for a pair of levels: "first is at most second", "second is at most first". -/
def railPos (Λ : Levels) (p : Λ.P × Λ.P) : Prop := Λ.le p.1 p.2
def railNeg (Λ : Levels) (p : Λ.P × Λ.P) : Prop := Λ.le p.2 p.1

def swap {α : Type} (p : α × α) : α × α := (p.2, p.1)

/-- The mirror is exactly the flip of the two rails. -/
theorem mirror_flips_rails (Λ : Levels) (p : Λ.P × Λ.P) :
    railPos Λ (swap p) = railNeg Λ p ∧ railNeg Λ (swap p) = railPos Λ p :=
  ⟨rfl, rfl⟩

/-- "Is both" is exactly the interface: both rails hold iff the two levels are the same. -/
theorem both_iff_interface (Λ : Levels) (x y : Λ.P) :
    (railPos Λ (x, y) ∧ railNeg Λ (x, y)) ↔ x = y :=
  ⟨fun h => Λ.antisymm h.1 h.2, fun h => by subst h; exact ⟨Λ.refl x, Λ.refl x⟩⟩

/-- So the mirror fixes the interface, as the flip fixes "both". -/
theorem mirror_fixes_both (Λ : Levels) (x y : Λ.P)
    (h : railPos Λ (x, y) ∧ railNeg Λ (x, y)) : swap (x, y) = (x, y) := by
  have e := (both_iff_interface Λ x y).mp h
  subst e; rfl

inductive Fork where
  | bot | l | r

def Fork.le : Fork → Fork → Prop
  | .bot, _ => True
  | .l, .l => True
  | .r, .r => True
  | _, _ => False

def forkLevels : Levels where
  P := Fork
  le := Fork.le
  refl := by intro x; cases x <;> simp [Fork.le]
  antisymm := by intro x y h1 h2; cases x <;> cases y <;> simp [Fork.le] at *

/-- "Is neither" is real: for a forked pair, neither rail holds. The mirror keeps it so. -/
theorem forked_pair_is_neither :
    ¬ railPos forkLevels (.l, .r) ∧ ¬ railNeg forkLevels (.l, .r) ∧
    ¬ railPos forkLevels (swap (.l, .r)) ∧ ¬ railNeg forkLevels (swap (.l, .r)) :=
  ⟨fun h => h, fun h => h, fun h => h, fun h => h⟩

end PairsAreFourState

#print axioms Val4.klein_comm
#print axioms Val4.negT_monotonic
#print axioms Val4.join_idempotent
#print axioms Val4.conflate_reverses
#print axioms Val4.both_is_top
#print axioms PairsAreFourState.mirror_flips_rails
#print axioms PairsAreFourState.both_iff_interface
#print axioms PairsAreFourState.mirror_fixes_both
#print axioms PairsAreFourState.forked_pair_is_neither
