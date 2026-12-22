import Obelisk
import Mathlib.Data.Set.Basic
namespace Regrow
variable {X : Type}
-- A connected path using any symmetric edge rule.
inductive Walk (R : X → X → Prop) : X → X → Prop
  | stay (x : X) : Walk R x x
  | next {x y z} : Walk R x y → R y z → Walk R x z

def J (P Q : X → X → Prop) := Walk (fun x y => P x y ∨ Q x y)
-- Inside an old block we may follow Q and P outside that block.
def S (P Q : X → X → Prop) (x y : X) :=
  P x y ∧ Walk (fun u v => Q u v ∨ (P u v ∧ ¬ P x u)) x y

def Safe (z : X) (E P : X → X → Prop) :=
  ∀ x y, ¬ P x z → P x y → E x y

theorem preserveJoin {z : X} {E P Q : X → X → Prop} (e : Equivalence E)
    (p : Safe z E P) (q : Safe z E Q) : Safe z E (J P Q) := by
  intro x y no h
  have aux : ∀ t, J P Q x t → ¬ P t z ∧ ¬ Q t z := fun _ w =>
    ⟨fun a => no (.next w (.inl a)), fun b => no (.next w (.inr b))⟩
  induction h with
  | stay => exact e.refl _
  | next w r ih =>
    apply e.trans ih
    cases r with
    | inl a => exact p _ _ (aux _ w).1 a
    | inr b => exact q _ _ (aux _ w).2 b

theorem preserveSplit {z : X} {E P Q : X → X → Prop} (e : Equivalence E)
    (f : Equivalence P) (p : Safe z E P) (q : Safe z E Q) : Safe z E (S P Q) := by
  rintro x y no ⟨same,path⟩
  by_cases h : P x z
  · have aux : ∀ t, Walk (fun u v => Q u v ∨ (P u v ∧ ¬P x u)) x t → ¬ Q t z :=
      fun _ w b => no ⟨h,.next w (.inl b)⟩
    clear same
    induction path with
    | stay => exact e.refl _
    | next w r ih =>
      apply e.trans ih
      cases r with
      | inl a => exact q _ _ (aux _ w) a
      | inr b => exact p _ _ (fun k => b.2 (f.trans h (f.symm k))) b.1
  · exact p _ _ h same

theorem cannotRefine (P Q : X → X → Prop) (x y : X) (h : P x y) :
    J P Q x y := .next (.stay x) (.inl h)

theorem blind {Y : Type} (r : X → Y) (target : X → Bool)
    (a b : X) (h : r a = r b) (diff : target a ≠ target b) :
    ¬ ∃ d : {v // ∃ x, r x = v} → Bool, ∀ x, d ⟨r x,x,rfl⟩ = target x :=
  fun ok => diff ((Obelisk.recovery_iff_constant_on_fibres _ _).mp ok a b h)

#print axioms preserveJoin
#print axioms preserveSplit
#print axioms cannotRefine
#print axioms blind
end Regrow
