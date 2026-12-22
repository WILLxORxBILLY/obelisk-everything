import Terms
import Four

set_option autoImplicit false
namespace Occurrence
open Recursive

variable {A : Type}

/-- Represent a supplied bit by silence or by its assigned term. -/
def select (x : Bool) (s : Term A) : Term A :=
  if x then s else .diff s s

def coincidence (D : A → A → Bool) (a b : A) (x y : Bool) : Bool :=
  pair D (select x (.atom a)) (select y (.atom b))

theorem coincidence_eq (D : A → A → Bool) (a b : A) (x y : Bool) :
    coincidence D a b x y = (x && y && D a b) := by
  cases x <;> cases y <;>
    simp [coincidence, select, left, right, base]

/-- One comparison of two terms, read relative to the fixed positive edge. -/
def joinReading (D : A → A → Bool) (a b : A) (x y : Bool) : Bool :=
  xor (D a b) (coincidence D a b (!x) (!y))

theorem join_reading_eq {D : A → A → Bool} {a b : A} (positive : D a b = true)
    (x y : Bool) : joinReading D a b x y = (x || y) := by
  rw [joinReading, coincidence_eq, positive]
  cases x <;> cases y <;> rfl

theorem original_witness_join (x y : Bool) :
    joinReading Four.D 4 39 x y = (x || y) :=
  join_reading_eq Four.actual.1 x y

/-- Without term comparisons, even arbitrary nesting and constants give only
    affine functions of the two supplied answer bits. -/
inductive AnswerFormula
  | first | second | constant (b : Bool) | different (p q : AnswerFormula)

def AnswerFormula.eval (x y : Bool) : AnswerFormula → Bool
  | .first => x
  | .second => y
  | .constant b => b
  | .different p q => xor (p.eval x y) (q.eval x y)

theorem AnswerFormula.affine (p : AnswerFormula) :
    ∃ c a b : Bool, ∀ x y, p.eval x y = xor c (xor (a && x) (b && y)) := by
  induction p with
  | first => exact ⟨false, true, false, by decide⟩
  | second => exact ⟨false, false, true, by decide⟩
  | constant b => exact ⟨b, false, false, by intro x y; simp [AnswerFormula.eval]⟩
  | different p q ip iq =>
    obtain ⟨c,a,b,h⟩ := ip
    obtain ⟨d,e,f,k⟩ := iq
    refine ⟨xor c d, xor a e, xor b f, ?_⟩
    intro x y
    simp only [AnswerFormula.eval,h,k]
    cases c <;> cases a <;> cases b <;> cases d <;> cases e <;> cases f <;>
      cases x <;> cases y <;> rfl

theorem no_answer_formula_for_join :
    ¬ ∃ p : AnswerFormula, ∀ x y, p.eval x y = (x || y) := by
  rintro ⟨p,h⟩
  obtain ⟨c,a,b,k⟩ := p.affine
  have bad : ∀ c a b : Bool, ¬ ∀ x y, xor c (xor (a && x) (b && y)) = (x || y) := by
    decide
  exact bad c a b (fun x y => (k x y).symm.trans (h x y))

def EmptyUnit (f : Bool → Bool → Bool) : Prop :=
  (∀ x, f false x = x) ∧ (∀ x, f x false = x)

/-- The unit fixes three entries. Only the two-positive case remains. -/
theorem unit_classification {f : Bool → Bool → Bool} (unit : EmptyUnit f) :
    f = xor ∨ f = Bool.or := by
  cases e : f true true with
  | false =>
    left
    funext x y
    cases x <;> cases y <;> first | exact unit.1 _ | exact unit.2 _ | exact e
  | true =>
    right
    funext x y
    cases x <;> cases y <;> first | exact unit.1 _ | exact unit.2 _ | exact e

theorem both_laws :
    EmptyUnit xor ∧ EmptyUnit Bool.or ∧
    (∀ x y, xor x y = xor y x) ∧ (∀ x y, (x || y) = (y || x)) ∧
    (∀ x y z, xor (xor x y) z = xor x (xor y z)) ∧
    (∀ x y z, ((x || y) || z) = (x || (y || z))) := by
  unfold EmptyUnit
  decide

theorem persistence_iff {f : Bool → Bool → Bool} (unit : EmptyUnit f) :
    (∀ x, f x true = true) ↔ f = Bool.or := by
  rcases unit_classification unit with rfl | rfl
  · constructor
    · intro h
      exact Bool.noConfusion (h true)
    · intro h
      exact Bool.noConfusion (congrFun (congrFun h true) true)
  · simp

theorem reversibility_iff {f : Bool → Bool → Bool} (unit : EmptyUnit f) :
    (∀ x y, f x true = f y true → x = y) ↔ f = xor := by
  rcases unit_classification unit with rfl | rfl
  · constructor
    · intro _
      rfl
    · intro _
      decide
  · constructor
    · intro h
      exact Bool.noConfusion (h false true rfl)
    · intro h
      exact Bool.noConfusion (congrFun (congrFun h true) true)

#print axioms original_witness_join
#print axioms no_answer_formula_for_join
#print axioms unit_classification
#print axioms both_laws
#print axioms persistence_iff
#print axioms reversibility_iff
end Occurrence
