import Return
open Return
namespace Five
-- Local coordinates on two banks. Rows on each bank happen to use this same array.
def E (i j : Fin 5) : Prop :=
  match i with
  | 0 => j = 1
  | 1 => j = 0 ∨ j = 1 ∨ j = 2
  | 2 => j ≠ 0
  | 3 => j = 1 ∨ j = 2
  | 4 => j = 2 ∨ j = 4
instance (i j : Fin 5) : Decidable (E i j) := by
  unfold E
  split <;> infer_instance
set_option maxHeartbeats 3000000
set_option synthInstance.maxSize 10000

theorem active :
  (∀ x, (∃ y, E x y) ∧ (∃ y, ¬ E x y) ∧ (∃ y, E y x) ∧ (∃ y, ¬ E y x)) ∧
  (∀ x y, x ≠ y → (∃ t, ¬ (E x t ↔ E y t)) ∧ (∃ t, ¬ (E t x ↔ E t y))) ∧
  E 3 1 ∧ ¬ E 1 3 ∧ (∀ t, E 3 t ↔ E 1 t ∧ E 2 t) := by decide

theorem five (P : Fin 5 → Prop) :
    (∀ x, P x) ↔ P 0 ∧ P 1 ∧ P 2 ∧ P 3 ∧ P 4 := by
  constructor
  · exact fun h => ⟨h 0,h 1,h 2,h 3,h 4⟩
  · rintro ⟨a,b,c,d,e⟩ x
    have h : ∀ t : Fin 5, t = 0 ∨ t = 1 ∨ t = 2 ∨ t = 3 ∨ t = 4 := by decide
    rcases h x with rfl|rfl|rfl|rfl|rfl <;> assumption

theorem returns : triple E E := by
  intro S
  simp only [common,five]
  simp [E] <;> grind
end Five
#print axioms Five.active
#print axioms Five.returns

namespace One
-- Separate types. The observed log has no second slot for reverse events.
inductive Origin where | a
inductive Destination where | b
def record : Log := ⟨Origin, Destination, Unit, fun _ => .a, fun _ => .b⟩
def noneBack (_ : Destination) (_ : Origin) : Prop := False
def allBack (_ : Destination) (_ : Origin) : Prop := True
theorem independent : record.hit Origin.a Destination.b ∧
    ¬ noneBack Destination.b Origin.a ∧ allBack Destination.b Origin.a :=
  ⟨⟨(),rfl,rfl⟩,fun h => h,trivial⟩
-- Same-direction triple can fail on unrestricted, independent tables.
def first (i j : Fin 2) := i = j
def absent (_ _ : Fin 2) : Prop := False
theorem fails : ¬ triple first absent := by
  intro h
  have g : common first (common absent (common first (fun i => i = 0))) 1 := by
    intro i p
    exact False.elim (p 0 (fun _ e => e))
  have e := (h _ 1).mp g 0 rfl
  exact (by decide : (0 : Fin 2) ≠ 1) e
end One
#print axioms One.independent
#print axioms One.fails
