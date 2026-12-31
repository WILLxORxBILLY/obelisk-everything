import Std
/- Literals are candidate identifications. Rows and transitivity are
   binary Horn rules, unary rules use the same antecedent twice. -/
namespace Principal
set_option autoImplicit false
variable {P : Type}
structure Theory (P : Type) where
  base : P → Prop
  rule : P → P → P → Prop
abbrev Bank (P : Type) := P → Prop
def sub (A B : Bank P) := ∀ p, A p → B p
variable (T : Theory P)
def Closed (A : Bank P) : Prop :=
  sub T.base A ∧ ∀ p q r, T.rule p q r → A p → A q → A r
inductive C (p : P) : P → Prop
  | seed : C p p
  | base {x : P} : T.base x → C p x
  | app {x y z : P} : T.rule x y z → C p x → C p y → C p z

theorem closed (p : P) : Closed T (C T p) :=
  ⟨fun _ h => .base h, fun _ _ _ h a b => .app h a b⟩
theorem bound {A : Bank P} (a : Closed T A) {p : P} (hp : A p) : sub (C T p) A := by
  intro z e
  induction e with
  | seed => exact hp
  | base h => exact a.1 _ h
  | app h _ _ x y => exact a.2 _ _ _ h x y
def K (D : Bank P) (p : P) := sub (C T p) D
def safe (D A : Bank P) := Closed T A ∧ sub A D
def greatest (D A : Bank P) :=
  safe T D A ∧ ∀ B, safe T D B → sub B A
theorem covers {D A : Bank P} (h : safe T D A) : sub A (K T D) :=
  fun _ a q c => h.2 q (bound T h.1 a q c)
theorem universal {D A : Bank P} (h : greatest T D A) : sub (K T D) A :=
  fun p k => h.2 _ ⟨closed T p,k⟩ p .seed
theorem exact_criterion (D : Bank P) :
    (∃ A, greatest T D A) ↔ Closed T (K T D) := by
  constructor
  · rintro ⟨A,h⟩
    exact ⟨fun p t => covers T h.1 p (h.1.1.1 p t),
      fun p q r t a b => covers T h.1 r
        (h.1.1.2 p q r t (universal T h p a) (universal T h q b))⟩
  · intro k
    exact ⟨_,⟨k,fun p a => a p .seed⟩,fun _ h => covers T h⟩

def join (M : Bank P → Prop) (p q z : P) :=
  ∀ D, M D → sub (C T p) D → sub (C T q) D → D z

theorem uniform (M : Bank P → Prop) :
    (∀ D, M D → (∃ A, safe T D A) → ∃ A, greatest T D A) ↔
    ∀ p q r, T.rule p q r → sub (C T r) (join T M p q) := by
  constructor
  · intro all p q r row z rz D m cp cq
    have k := (exact_criterion T D).mp (all D m ⟨_,closed T p,cp⟩)
    exact k.2 p q r row cp cq z rz
  · rintro h D m ⟨A,a⟩
    apply (exact_criterion T D).mpr
    exact ⟨fun p t => covers T a p (a.1.1 p t),
      fun p q r row cp cq z rz => h p q r row z rz D m cp cq⟩

theorem arbitrary (p q z : P) :
    join T (fun _ => True) p q z ↔ C T p z ∨ C T q z := by
  constructor
  · exact fun h => h (fun t => C T p t ∨ C T q t) trivial
      (fun _ a => .inl a) (fun _ a => .inr a)
  · intro h D _ a b
    exact h.elim (a z) (b z)

theorem unique {D A : Bank P} (h : safe T D A) (small : ∀ B, safe T D B → sub A B) :
    (∀ B, safe T D B → B = A) ↔ sub (K T D) A := by
  constructor
  · intro all
    exact universal T ⟨h, fun B b => by rw [all B b]; exact fun _ x => x⟩
  · intro b B s
    funext p
    exact propext ⟨fun a => b _ (covers T s p a),small _ s p⟩
end Principal

namespace Marker
set_option autoImplicit false
variable {V A : Type}
def move [DecidableEq A] (m y a : A) := if a = m then y else if a = y then m else a
def Good (E : V → V → Prop) (m : A) (c : V → A) :=
  (∀ x, c x ≠ m) ∧ (∀ x y, E x y → c x ≠ c y)
def Acts (E : V → V → Prop) (m : A) (c : V → A) (f : V → A → A) :=
  (∀ y, f y m = c y) ∧ (∀ y, f y (c y) = m) ∧
    (∀ x y, E x y → f y (c x) = c x) ∧ (∀ y a, f y (f y a) = a)
theorem exact_color [DecidableEq A] (E : V → V → Prop) (m : A) (c : V → A) :
    Good E m c ↔ (∀ x, c x ≠ m) ∧ ∃ f, Acts E m c f := by
  constructor
  · intro h
    refine ⟨h.1, fun y => move m (c y), ?_, ?_, ?_, ?_⟩
    · intro y; simp [move]
    · intro y; simp [move,h.1 y]
    · intro x y e; simp [move,h.1 x,h.2 x y e]
    · intro y a
      by_cases am : a = m
      · simp [am,move,h.1 y]
      by_cases ay : a = c y
      · simp [ay,move,h.1 y]
      simp [move,am,ay]
  · rintro ⟨d,f,h⟩
    refine ⟨d,?_⟩
    intro x y e eq
    exact d x ((h.2.2.1 x y e).symm.trans ((congrArg (f y) eq).trans (h.2.1 y)))
end Marker
#print axioms Principal.closed
#print axioms Principal.bound
#print axioms Principal.covers
#print axioms Principal.universal
#print axioms Principal.exact_criterion
#print axioms Principal.uniform
#print axioms Principal.arbitrary
#print axioms Principal.unique
#print axioms Marker.exact_color
