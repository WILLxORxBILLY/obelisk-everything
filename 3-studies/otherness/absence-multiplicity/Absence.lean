import Recovery
namespace Absence
set_option autoImplicit false
variable {A : Type} (B : A → A → Bool)

-- All three arguments name actual positions. No extra carrier of charges.
def gap (p q : A) (t : A) := decide (B t p ≠ B t q)
def required (p q x : A) (t : A) := decide (B t x ≠ gap B p q t)
def Missing (p q x : A) := ¬ ∃ y, ∀ t, B t y = required B p q x t
def Failure (p q : A) := {x : A // Missing B p q x}
def separates (p q x y : A) (t : A) :=
  decide (required B p q x t ≠ required B p q y t)

theorem absent_iff (p q x : A) :
    Missing B p q x ↔ ¬ ∃ y, ∀ t, gap B x y t = gap B p q t := by
  unfold Missing
  have bits (y t : A) : B t y = required B p q x t ↔ gap B x y t = gap B p q t := by
    unfold required
    generalize gap B p q t = u
    unfold gap
    cases B t x <;> cases B t y <;> cases u <;> decide
  simp only [bits]

theorem cancel (p q x y t : A) :
    separates B p q x y t = gap B x y t := by
  unfold separates required
  generalize gap B p q t = u
  unfold gap
  cases B t x <;> cases B t y <;> cases u <;> decide

theorem same_bit (p q x y t : A) :
    required B p q x t = required B p q y t ↔ B t x = B t y := by
  unfold required
  generalize gap B p q t = u
  cases B t x <;> cases B t y <;> cases u <;> decide

theorem finer_or_visible (p q x y : A) (fail : Missing B p q x)
    (ne : ∃ t, B t x ≠ B t y) :
    (∃ t, B t p = B t q ∧ B t x ≠ B t y) ∨
    ((∃ t, B t x ≠ B t y) ∧ (∀ t, B t p = B t q → B t x = B t y) ∧
      ∃ t, B t p ≠ B t q ∧ B t x = B t y) := by
  classical
  by_cases v : ∃ t, B t p = B t q ∧ B t x ≠ B t y
  · exact Or.inl v
  have sub : ∀ t, B t p = B t q → B t x = B t y := by
    intro t a
    exact Classical.byContradiction fun n => v ⟨t,a,n⟩
  refine Or.inr ⟨ne, sub, ?_⟩
  apply Classical.byContradiction
  intro no
  apply (absent_iff B p q x).mp fail
  refine ⟨y,fun t => ?_⟩
  by_cases k : B t p = B t q
  · simp [gap,k,sub t k]
  · have w : B t x ≠ B t y := fun eq => no ⟨t,k,eq⟩
    simp [gap,k,w]

def Rec {X Y Z : Type} (read : X → Y) (target : X → Z) :=
  ∃ decode : {y // ∃ x, read x = y} → Z, ∀ x, decode ⟨read x, x, rfl⟩ = target x

def goal (p q : A) (x : Failure B p q) := required B p q x.val

-- Exact minimum information in any repair of a fixed difference's failure flag.
theorem repair_iff {Y : Type} (p q : A) (read : Failure B p q → Y) :
    Rec read (goal B p q) ↔
    ∀ x y, read x = read y → ∀ t, B t x.val = B t y.val := by
  rw [Rec,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro k x y e t
    exact (same_bit B p q _ _ t).mp (congrFun (k x y e) t)
  · intro k x y e
    exact funext fun t => (same_bit B p q _ _ t).mpr (k x y e t)

theorem minimum {Y : Type} (p q : A) (read : Failure B p q → Y)
    (sep : ∀ x y, (∀ t, B t x = B t y) → x = y) :
    Rec read (goal B p q) ↔ Function.Injective read := by
  rw [repair_iff]
  constructor
  · intro k x y e
    exact Subtype.ext (sep _ _ (k x y e))
  · intro k x y e t
    rw [k e]

theorem flag (p q : A) (sep : ∀ x y, (∀ t, B t x = B t y) → x = y) :
    Rec (fun _ : Failure B p q => ()) (goal B p q) ↔
      ∀ x y, Missing B p q x → Missing B p q y → x = y := by
  rw [minimum B p q _ sep]
  constructor
  · intro k x y a b
    exact congrArg Subtype.val (k (a₁ := ⟨x,a⟩) (a₂ := ⟨y,b⟩) rfl)
  · intro k x y _
    exact Subtype.ext (k x.val y.val x.property y.property)

-- A derived split cannot separate equal profiles. Two old coordinates suffice.
theorem two_readings (p q x y : A) :
    Rec (fun t => (B t x,B t y)) (separates B p q x y) := by
  apply (Obelisk.recovery_iff_constant_on_fibres _ _).mpr
  intro a b e
  rw [cancel,cancel]
  simp only [Prod.mk.injEq] at e
  simp [gap,e.1,e.2]
end Absence
#print axioms Absence.absent_iff
#print axioms Absence.cancel
#print axioms Absence.finer_or_visible
#print axioms Absence.minimum
#print axioms Absence.flag
#print axioms Absence.two_readings
