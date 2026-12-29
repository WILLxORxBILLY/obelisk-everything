import TwoIsForced

/-! Readings of the original bare-pair syntax. All checks on actual
derivations use TwoIsForced.Made, including the two source leaves. -/
namespace Origin
open TwoIsForced
set_option autoImplicit false

def record : Reading where
  S := Th
  m := mean
  op := Th.made
  m_op _ _ _ := rfl
  X := .x
  Y := .y
  mX := rfl
  mY := rfl

def leaves : Th → List M
  | .x => [.x]
  | .y => [.y]
  | .made u v => leaves u ++ leaves v

def cost : Th → Nat
  | .x | .y => 0
  | .made u v => cost u + cost v + 1

def depth : Th → Nat
  | .x | .y => 0
  | .made u v => max (depth u) (depth v) + 1

def l := Th.made (.made .x .y) .x
def r := Th.made .x (.made .y .x)

theorem legal : Made l ∧ Made r :=
  ⟨.fire _ _ (.fire _ _ .x .y (by decide)) .x (by decide),
   .fire _ _ .x (.fire _ _ .y .x (by decide)) (by decide)⟩

theorem twins : mean l = mean r ∧ rd l = rd r ∧ leaves l = leaves r ∧
    cost l = 2 ∧ cost r = 2 ∧ depth l = 2 ∧ depth r = 2 ∧
    signAndMade.say l = signAndMade.say r ∧ l ≠ r :=
  ⟨rfl,rfl,rfl,rfl,rfl,rfl,rfl,rfl,by intro h; cases h⟩

def second (R : Reading) (c s t : R.S) :=
  R.turn c (R.op s t) = R.op (R.turn c s) (R.turn c t)

def first (R : Reading) (c s t : R.S) :=
  R.turnFirst c (R.op s t) = R.op (R.turnFirst c s) (R.turnFirst c t)

theorem record_split :
    ¬ second record .x .x .y ∧ ¬ first record .x .y .x ∧
      ¬ record.Carries ∧ ¬ record.CarriesFirst := by
  have s : l ≠ r := twins.2.2.2.2.2.2.2.2
  exact ⟨s,Ne.symm s,fun h => s (h .x .x .y (by decide)),
    fun h => s (h .x .y .x (by decide)).symm⟩

/-- At depth at most one, equal flattened leaves imply the same tree. -/
theorem short (u v : Th) (hu : depth u ≤ 1) (hv : depth v ≤ 1)
    (same : leaves u = leaves v) : u = v := by
  have small (w : Th) (h : depth w ≤ 1) :
      w = .x ∨ w = .y ∨ w = .made .x .x ∨ w = .made .x .y ∨
      w = .made .y .x ∨ w = .made .y .y := by
    cases w with
    | x => exact .inl rfl
    | y => exact .inr (.inl rfl)
    | made a b => cases a <;> cases b <;> simp [depth] at h ⊢ <;> omega
  rcases small u hu with rfl|rfl|rfl|rfl|rfl|rfl <;>
    rcases small v hv with rfl|rfl|rfl|rfl|rfl|rfl <;> first | rfl | cases same

/-- A four-value quotient: the meaning, splitting only Y according to
which of the other two meanings is the left maker. -/
inductive Four where
  | x | y | z | y'
  deriving DecidableEq

def tag : Four → M
  | .x => .x
  | .y | .y' => .y
  | .z => .z

def four : Reading where
  S := Four
  m := tag
  op a b := match third (tag a) (tag b) with
    | .x => .x
    | .z => .z
    | .y => if tag a = .x then .y' else .y
  m_op a b _ := by cases a <;> cases b <;> rfl
  X := .x
  Y := .y
  mX := rfl
  mY := rfl

theorem minimum_example : four.say l = .y ∧ four.say r = .y' ∧
    ¬ second four .x .x .y ∧ ¬ first four .x .y .x ∧
    (∀ v : four.S, ∃ t, Made t ∧ four.say t = v) := by
  have ne : Four.y ≠ Four.y' := by decide
  refine ⟨rfl,rfl,ne,Ne.symm ne,?_⟩
  intro v
  change Four at v
  cases v
  · exact ⟨.x,.x,rfl⟩
  · exact ⟨.y,.y,rfl⟩
  · exact ⟨.made .x .y,.fire _ _ .x .y (by decide),rfl⟩
  · exact ⟨r,legal.2,rfl⟩

/-- Meaning transport itself follows without any demand on the reading.
Both left and right lifts have the same meaning on silent inputs as well. -/
def T (c s : M) := if s = c then s else third s c

theorem basic (c s t : M) (o : s ≠ t) :
    T c s ≠ T c t ∧ T c (third s t) = third (T c s) (T c t) := by
  revert o
  cases c <;> cases s <;> cases t <;> decide

theorem downstairs (R : Reading) (c s : R.S) :
    R.m (R.turn c s) = T (R.m c) (R.m s) ∧
    R.m (R.turnFirst c s) = T (R.m c) (R.m s) := by
  unfold Reading.turn Reading.turnFirst T
  split
  · exact ⟨rfl,rfl⟩
  next ne =>
    rw [R.m_op _ _ ne,R.m_op _ _ (Ne.symm ne)]
    have sym : ∀ a b, third a b = third b a := by intro a b; cases a <;> cases b <;> rfl
    exact ⟨rfl,sym _ _⟩

theorem preserves (R : Reading) (c s t : R.S) (o : R.m s ≠ R.m t) :
    R.m (R.turn c s) ≠ R.m (R.turn c t) ∧
    R.m (R.turn c (R.op s t)) = R.m (R.op (R.turn c s) (R.turn c t)) ∧
    R.m (R.turnFirst c s) ≠ R.m (R.turnFirst c t) ∧
    R.m (R.turnFirst c (R.op s t)) = R.m (R.op (R.turnFirst c s) (R.turnFirst c t)) := by
  obtain ⟨p,q⟩ := basic (R.m c) _ _ o
  have u : R.m (R.turn c s) ≠ R.m (R.turn c t) := by
    rw [(downstairs _ _ _).1,(downstairs _ _ _).1]; exact p
  have v : R.m (R.turnFirst c s) ≠ R.m (R.turnFirst c t) := by
    rw [(downstairs _ _ _).2,(downstairs _ _ _).2]; exact p
  refine ⟨u,?_,v,?_⟩
  · rw [R.m_op _ _ u,(downstairs _ _ _).1,(downstairs _ _ _).1,
        (downstairs _ _ _).1,R.m_op _ _ o]; exact q
  · rw [R.m_op _ _ v,(downstairs _ _ _).2,(downstairs _ _ _).2,
        (downstairs _ _ _).2,R.m_op _ _ o]; exact q

theorem three (R : Reading) (unique : ∀ a b, R.m a = R.m b → a = b) :
    R.Carries ∧ R.CarriesFirst :=
  ⟨fun c s t o => unique _ _ (preserves R c s t o).2.1,
   fun c s t o => unique _ _ (preserves R c s t o).2.2.2⟩

#print axioms legal
#print axioms twins
#print axioms record_split
#print axioms short
#print axioms minimum_example
#print axioms basic
#print axioms downstairs
#print axioms preserves
#print axioms three
end Origin
