import Std
set_option autoImplicit false
namespace Foundations

variable {X Y Z A : Type}

def Recovers (r : X → Y) (q : X → Z) : Prop :=
  ∃ d : {y // ∃ x, r x = y} → Z, ∀ x, d ⟨r x, x, rfl⟩ = q x

theorem factor (r : X → Y) (q : X → Z) :
    Recovers r q ↔ ∀ x y, r x = r y → q x = q y := by
  constructor
  · rintro ⟨d,h⟩ x y e
    rw [← h x, ← h y]
    exact congrArg d (Subtype.ext e)
  · intro h
    refine ⟨fun y => q (Classical.choose y.property), ?_⟩
    exact fun x => h _ x (Classical.choose_spec (show ∃ y, r y = r x from ⟨x,rfl⟩))

def run (step : A → X → X) (x : X) : List A → X
  | [] => x
  | a :: w => run step (step a x) w

def future (step : A → X → X) (v : X → Y) (x : X) :=
  fun w => v (run step x w)

theorem shift (step : A → X → X) (v : X → Y) (a : A) (x : X) :
    future step v (step a x) = fun w => future step v x (a :: w) := rfl

theorem minimal (step : A → X → X) (v : X → Y) (r : X → Z)
    (out : Recovers r v) (up : ∀ a, Recovers r (fun x => r (step a x))) :
    Recovers r (future step v) := by
  apply (factor _ _).mpr
  intro x y same
  funext w
  induction w generalizing x y with
  | nil => exact (factor _ _).mp out x y same
  | cons a w ih => exact ih _ _ ((factor _ _).mp (up a) x y same)

abbrev Bit (X : Type) := X → Bool

def parity (q : Bit X) : List X → Bool
  | [] => false
  | x :: l => q x ^^ parity q l

def Silent (W : Bit X → Prop) (l : List X) : Prop :=
  ∀ q, W q → parity q l = false

theorem pair (W : Bit X → Prop) (x y : X) :
    Silent W [x,y] ↔ ∀ q, W q → q x = q y := by
  have h (a b : Bool) : (a ^^ (b ^^ false)) = false ↔ a = b := by
    cases a <;> cases b <;> decide
  simp only [Silent,parity,h]

theorem transport (f : X → Y) (q : Bit Y) (l : List X) :
    parity q (l.map f) = parity (fun x => q (f x)) l := by
  induction l with
  | nil => rfl
  | cons x l ih => simp only [List.map_cons,parity,ih]

theorem distribute (p q : Bit X) (l : List X) :
    parity (fun x => p x ^^ q x) l = (parity p l ^^ parity q l) := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    simp only [parity,ih]
    cases p x <;> cases q x <;> cases parity p l <;> cases parity q l <;> rfl

inductive Span (W : Bit X → Prop) : Bit X → Prop
| given {q} : W q → Span W q
| sum {a b} : Span W a → Span W b → Span W (fun x => a x ^^ b x)

theorem span_silent (W : Bit X → Prop) (l : List X) :
    Silent (Span W) l ↔ Silent W l := by
  constructor
  · exact fun h q w => h q (.given w)
  · intro h q w
    induction w with
    | given u => exact h _ u
    | sum _ _ i j => rw [distribute,i,j]; rfl

def extend (W : Bit X → Prop) (a b : Bit X) :=
  Span (fun q => W q ∨ q = fun x => a x && b x)

theorem paid (W : Bit X → Prop) (a b : Bit X) (l : List X) :
    Silent (extend W a b) l ↔ Silent W l ∧ parity (fun x => a x && b x) l = false := by
  rw [extend,span_silent]
  constructor
  · exact fun h => ⟨fun q w => h q (.inl w), h _ (.inr rfl)⟩
  · rintro ⟨h,p⟩ q (w | rfl)
    · exact h q w
    · exact p

abbrev Charge := Bool × Bool
def chi (p q : Charge) := (p.1 && q.2) ^^ (p.2 && q.1)
def code (a b c : Bool) : Charge := (a ^^ b, a ^^ c)
def fourth (a b c : Bool) := a ^^ b ^^ c

theorem four (a b c d e f : Bool) :
    ((a && d) ^^ (b && e) ^^ (c && f) ^^ (fourth a b c && fourth d e f)) =
    chi (code a b c) (code d e f) := by
  cases a <;> cases b <;> cases c <;> cases d <;> cases e <;> cases f <;> rfl

theorem live : ∀ p q : Charge,
    chi p q = true ↔ p ≠ (false,false) ∧ q ≠ (false,false) ∧ p ≠ q := by
  rintro ⟨a,b⟩ ⟨c,d⟩
  cases a <;> cases b <;> cases c <;> cases d <;> decide

theorem quotient : ∀ a b c d e f : Bool,
    code a b c = code d e f ↔
      (a = d ∧ b = e ∧ c = f) ∨ (a = !d ∧ b = !e ∧ c = !f) := by decide

def nonlinear (g : Bool → Bool → Bool) :=
  g false false ^^ g true false ^^ g false true ^^ g true true

theorem binary (g : Bool → Bool → Bool) (x y : Bool) :
    g x y = (g false false ^^ ((g true false ^^ g false false) && x) ^^
      ((g false true ^^ g false false) && y) ^^ (nonlinear g && x && y)) := by
  unfold nonlinear
  cases x <;> cases y <;> cases g false false <;> cases g false true <;>
    cases g true false <;> cases g true true <;> rfl

def act (p : Charge) (s : Bool × Bool) :=
  (s.1 ^^ p.1, s.2 ^^ (s.1 && p.2))

theorem order (p q : Charge) (s : Bool × Bool) :
    (act p (act q s)).1 = (act q (act p s)).1 ∧
    ((act p (act q s)).2 ^^ (act q (act p s)).2) = chi p q := by
  obtain ⟨a,b⟩ := p
  obtain ⟨c,d⟩ := q
  obtain ⟨i,j⟩ := s
  cases a <;> cases b <;> cases c <;> cases d <;> cases i <;> cases j <;> decide

#print axioms binary
#print axioms order
#print axioms factor
#print axioms shift
#print axioms minimal
#print axioms pair
#print axioms transport
#print axioms distribute
#print axioms span_silent
#print axioms paid
#print axioms four
#print axioms live
#print axioms quotient
end Foundations
