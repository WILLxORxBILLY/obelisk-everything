import Std

/- Index order 00,01,10,11. Record order constant, p, q, XOR, both bits, AND. -/
namespace Four
set_option autoImplicit false
set_option maxRecDepth 10000
set_option maxHeartbeats 3000000

abbrev Row := Fin 4
abbrev Rec := Fin 6
def p (x : Row) := x.val / 2
def q (x : Row) := x.val % 2
def target (x : Row) := p x * q x
def key (r : Rec) (x : Row) : Nat :=
  match r.val with
  | 0 => 0
  | 1 => p x
  | 2 => q x
  | 3 => (p x + q x) % 2
  | 4 => 2 * p x + q x
  | _ => target x

def covers (r : Rec) : Prop :=
  ∀ x y : Row, key r x = key r y → target x = target y

theorem truth : ∀ x : Row, target x = 1 ↔ x = 3 := by decide

/-- Three possible collisions, indexed by the zero-answer row. -/
theorem opposite : ∀ (r : Rec) (x : Fin 3),
    key r x.castSucc = key r 3 ↔
    r = 0 ∨ (r = 1 ∧ x = 2) ∨ (r = 2 ∧ x = 1) ∨ (r = 3 ∧ x = 0) := by
  decide

theorem pair_criterion : ∀ r : Rec, covers r ↔
    ∀ x : Fin 3, key r x.castSucc ≠ key r 3 := by
  unfold covers
  decide

theorem exact_recovery : ∀ r : Rec, covers r ↔ r = 4 ∨ r = 5 := by
  unfold covers
  decide

/-- For every attained name enumerate both possible witnesses. -/
theorem attained_force : ∀ (r : Rec) (x : Row),
    ((∃ y, key r y = key r x ∧ target y = 0) ↔ x ≠ 3 ∨ r.val < 4) ∧
    ((∃ y, key r y = key r x ∧ target y = 1) ↔ key r x = key r 3) := by
  decide

def count (u : Nat) (x : Row) : Nat :=
  match x.val with
  | 0 => 100-u
  | 3 => u
  | _ => 50

theorem total (u : Nat) (hu : u ≤ 100) :
    count u 0 + count u 1 + count u 2 + count u 3 = 200 := by
  change 100-u+50+50+u = 200
  omega

theorem selected : count 49 0 = 51 ∧ count 49 1 = 50 ∧
    count 49 2 = 50 ∧ count 49 3 = 49 ∧
    key 3 0 = key 3 3 ∧ target 0 ≠ target 3 := by decide

/-- Restricting to the positive-mass rows asks a different question. -/
def onSupport (u : Nat) (r : Rec) : Prop :=
  ∀ x y : Row, 0 < count u x → 0 < count u y →
    key r x = key r y → target x = target y

theorem endpoints : ∀ r : Rec, onSupport 0 r ∧
    (onSupport 100 r ↔ r = 3 ∨ r = 4 ∨ r = 5) := by
  unfold onSupport
  decide

theorem interior (u : Nat) (h₀ : 0 < u) (h₁ : u < 100) (r : Rec) :
    onSupport u r ↔ covers r := by
  have h : ∀ x : Row, 0 < count u x := by
    intro x
    unfold count
    split <;> omega
  exact ⟨fun hx i j => hx i j (h i) (h j), fun hx i j _ _ => hx i j⟩

theorem affine_obstruction : ∀ a b c : Fin 2, ¬ (∀ i j : Row,
    (a.val * p i + b.val * q i + c.val) % 2 =
    (a.val * p j + b.val * q j + c.val) % 2 → target i = target j) := by
  decide

#print axioms truth
#print axioms opposite
#print axioms pair_criterion
#print axioms exact_recovery
#print axioms attained_force
#print axioms total
#print axioms selected
#print axioms endpoints
#print axioms interior
#print axioms affine_obstruction
end Four
