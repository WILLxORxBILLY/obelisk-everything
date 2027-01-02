import Std
set_option autoImplicit false

namespace Transport50
/- Tree gauges have identified the fibres. The relations allowed by Solve
   are inverse traversal, reflexivity and filling a tested oriented triangle.
   Edges are abstract. No group of scalars or cardinal bound on X. -/
variable {E X : Type}
structure Bank (E X : Type) where
  step : E → X → X
  back : E → E
  undo : ∀ e x, step (back e) (step e x) = x
  flat : E → E → E → Prop
  fill : ∀ {e f g}, flat e f g → ∀ x, step f (step e x) = step g x
  tree : E → Prop
  unit : ∀ {e}, tree e → ∀ x, step e x = x

variable (B : Bank E X)

inductive Clear : E → Prop where
  | base (e) : B.tree e → Clear e
  | rev (e) : Clear e → Clear (B.back e)
  | two (a b c) : B.flat a b c → Clear a → Clear b → Clear c

theorem clear_id (e) (h : Clear B e) : ∀ x, B.step e x = x := by
  induction h with
  | base _ h => exact B.unit h
  | rev a _ ih =>
    intro x
    have k := B.undo a x
    rwa [ih] at k
  | two a b c h _ _ i j =>
    intro x
    rw [← B.fill h, i, j]

inductive Linked : E → E → Prop where
  | same (e) : Linked e e
  | left (a b c) : B.flat a b c → Clear B a → Linked b c
  | right (a b c) : B.flat a b c → Clear B b → Linked a c
  | symm {a b} : Linked a b → Linked b a
  | chain {a b c} : Linked a b → Linked b c → Linked a c

theorem linked_eq {a b} (h : Linked B a b) : ∀ x, B.step a x = B.step b x := by
  induction h with
  | same => intro; rfl
  | left a b c h i =>
    intro x
    rw [← B.fill h, clear_id B a i]
  | right a b c h i =>
    intro x
    rw [← B.fill h, clear_id B b i]
  | symm _ ih => exact fun x => (ih x).symm
  | chain _ _ i j => exact fun x => (i x).trans (j x)

variable (g : E)
theorem square (h : Linked B (B.back g) g) (x : X) :
    B.step g (B.step g x) = x := by
  rw [← linked_eq B h (B.step g x), B.undo]

def run : List E → X → X
  | [], x => x
  | e :: w, x => run w (B.step e x)

def bit (c : E → Bool) : List E → Bool
  | [] => false
  | e :: w => c e ^^ bit c w

theorem transport (c : E → Bool)
    (p : ∀ e, c e = false → Clear B e)
    (q : ∀ e, c e = true → Linked B e g)
    (h : Linked B (B.back g) g) (w : List E) :
    ∀ x, run B w x = if bit c w then B.step g x else x := by
  induction w with
  | nil => intro; rfl
  | cons e w ih =>
    intro x
    rw [run, ih, bit]
    cases he : c e with
    | false => rw [clear_id B e (p e he)]; simp
    | true =>
      rw [linked_eq B (q e he)]
      cases bit c w <;> simp [square B g h]

theorem two_returns (a b : X → X) (x : X)
    (hyp : (a x = x ∨ a x = B.step g x) ∧ (b x = x ∨ b x = B.step g x))
    (diff : a x ≠ b x) : B.step g x ≠ x := by
  intro h
  apply diff
  rw [h] at hyp
  exact (hyp.1.elim id id).trans (hyp.2.elim id id).symm

#print axioms clear_id
#print axioms linked_eq
#print axioms square
#print axioms transport
#print axioms two_returns
end Transport50
