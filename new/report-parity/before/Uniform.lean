import Future
namespace Uniform
open Recursive Recursive.Term
set_option autoImplicit false

structure Table (A : Type) where
  D : A → A → Bool
  sym : Sym D
  diag : Diag D
  hit : ∃ a b, D a b = true

variable {A I J : Type} {D : Table A}
structure Ext (D : Table A) (I : Type) where
  test : A ⊕ I → A ⊕ I → Bool
  sym : Sym test
  diag : Diag test
  old : ∀ a b, test (.inl a) (.inl b) = D.D a b

def add (D : Table A) (p : I → A → Bool) : Ext D I where
  test
    | .inl a, .inl b => D.D a b
    | .inl a, .inr j => p j a
    | .inr i, .inl b => p i b
    | .inr _, .inr _ => false
  sym := by
    intro a b
    cases a <;> cases b <;> first | rfl | apply D.sym
  diag := by
    intro a
    cases a <;> first | rfl | apply D.diag
  old := by intros; rfl

def col (E : Ext D I) (z : A ⊕ I) : A → Bool := fun a => E.test (.inl a) z
def one (D : Table A) (p : A → Bool) := add D (fun _ : Unit => p)
def bank (D : Table A) := add D (fun p : A → Bool => p)
def empty (D : Table A) := add D (fun _ : Empty => fun _ => false)

def lift (f : I → J) : A ⊕ I → A ⊕ J
  | .inl a => .inl a
  | .inr i => .inr (f i)

abbrev Family (D : Table A) := ∀ (I : Type), Ext D I → A ⊕ I → Bool
def Fits (F : Family D) :=
  ∀ I (E : Ext D I), ∃ t : Term (A ⊕ I), ∀ z, F I E z = pair E.test t (atom z)
def Coherent (F : Family D) :=
  ∀ (I J : Type) (E : Ext D I) (G : Ext D J) (f : I → J), Function.Injective f →
    (∀ x y, G.test (lift f x) (lift f y) = E.test x y) →
    ∀ x, F J G (lift f x) = F I E x
def Formula (F : Family D) (t : Term A) :=
  ∀ I (E : Ext D I) z, F I E z = read (col E z) t

theorem base (F : Family D) (h : Coherent F) (E : Ext D I) (a : A) :
    F I E (.inl a) = F Empty (empty D) (.inl a) := by
  apply h Empty I (empty D) E Empty.elim (by intro i; cases i) _ (.inl a)
  intro u v
  cases u with
  | inr i => cases i
  | inl a =>
    cases v with
    | inr i => cases i
    | inl b => exact E.old a b

theorem fresh (F : Family D) (h : Coherent F) (E : Ext D I) (i : I) :
    F I E (.inr i) = F Unit (one D (col E (.inr i))) (.inr ()) := by
  apply h Unit I (one D (col E (.inr i))) E (fun _ => i)
    (by intro a b _; exact Subsingleton.elim _ _) _ (.inr ())
  intro u v
  cases u with
  | inl a =>
    cases v with
    | inl b => exact E.old a b
    | inr => rfl
  | inr =>
    cases v with
    | inl b => exact E.sym _ _
    | inr => exact E.diag _

def response (F : Family D) (p : A → Bool) := F Unit (one D p) (.inr ())

/-- Cloning an old name forces agreement even on the original probes. -/
theorem clone (F : Family D) (fits : Fits F) (h : Coherent F)
    (E : Ext D I) (a : A) : F I E (.inl a) = response F (col E (.inl a)) := by
  let G := one D (col E (.inl a))
  have equal : (fun z => G.test z (.inl a)) = (fun z => G.test z (.inr ())) := by
    funext z
    cases z with
    | inl b => exact (E.old b a).symm
    | inr => exact (E.old a a).trans (D.diag a)
  obtain ⟨t,k⟩ := fits Unit G
  rw [base F h E a,← base F h G a]
  change F Unit G (.inl a) = F Unit G (.inr ())
  rw [k,k]
  exact congrArg (fun p => read p t) equal

theorem local_answer (F : Family D) (fits : Fits F) (h : Coherent F)
    (E : Ext D I) (z : A ⊕ I) : F I E z = response F (col E z) := by
  cases z with
  | inl a => exact clone F fits h E a
  | inr i => exact fresh F h E i

def strip (a : A) : Term (A ⊕ I) → Term A
  | atom (.inl b) => atom b
  | atom (.inr _) => diff (atom a) (atom a)
  | diff u v => diff (strip a u) (strip a v)

theorem strip_read (p : I → A → Bool) (a : A) (t : Term (A ⊕ I)) (i : I) :
    pair (add D p).test t (atom (.inr i)) = read (p i) (strip a t) := by
  induction t with
  | atom z =>
    cases z with
    | inl => rfl
    | inr =>
      change false = xor (p i a) (p i a)
      cases p i a <;> rfl
  | diff s t u v => rw [left,u,v]; rfl

def rename (f : A → I) : Term A → Term I
  | atom a => atom (f a)
  | diff u v => diff (rename f u) (rename f v)

theorem lifted (E : Ext D I) (t : Term A) (z : A ⊕ I) :
    pair E.test (rename Sum.inl t) (atom z) = read (col E z) t := by
  induction t with
  | atom => rfl
  | diff s t u v => rw [rename,left,u,v]; rfl

/-- A single old expression suffices simultaneously on all extensions,
even with infinitely many old or new names. -/
theorem uniform (F : Family D) : Fits F ∧ Coherent F ↔ ∃ t, Formula F t := by
  constructor
  · rintro ⟨fit,h⟩
    obtain ⟨a,_,_⟩ := D.hit
    obtain ⟨t,k⟩ := fit _ (bank D)
    refine ⟨strip a t,?_⟩
    intro I E z
    let p := col E z
    have b : F _ (bank D) (.inr p) = response F p := fresh F h (bank D) p
    rw [local_answer F fit h E z,← b,k]
    exact strip_read (D := D) (fun d => d) a t p
  · rintro ⟨t,f⟩
    constructor
    · intro I E
      exact ⟨rename Sum.inl t,fun z => (f I E z).trans (lifted E t z).symm⟩
    · intro I J E G i _ k z
      rw [f,f]
      exact congrArg (fun p => read p t) (show col G (lift i z) = col E z from
        funext fun a => k (.inl a) z)

theorem unique_response (F : Family D) {s t : Term A} (u : Formula F s) (v : Formula F t)
    (p : A → Bool) : read p s = read p t :=
  (u Unit (one D p) (.inr ())).symm.trans (v Unit (one D p) (.inr ()))

#print axioms base
#print axioms fresh
#print axioms clone
#print axioms local_answer
#print axioms strip_read
#print axioms lifted
#print axioms uniform
#print axioms unique_response
end Uniform
