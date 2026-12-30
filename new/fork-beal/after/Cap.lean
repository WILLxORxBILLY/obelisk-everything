import Wrap
import Mathlib.Data.Fintype.EquivFin

/- The promise is on actual ordered CNFs. The class of permitted finite
   observations is a parameter. Its required closure is explicit. -/
namespace Passage.Promise
open Wrap
namespace Cap
set_option autoImplicit false

abbrev Alphabet (a : Nat) := Word (a+1)
abbrev Family := ∀ (a : Nat) (R : Type), (Domain a → R) → Prop
variable {A : Family} {a b n t : Nat} {R : Type}

def bundle (a : Nat) (Q : Domain b → R) (x : Domain a)
    (h : Alphabet a → Alphabet b) := Q (pull h x)

def Closed (A : Family) :=
  ∀ a b (R : Type) [Fintype R] (Q : Domain b → R), A b R Q → A a _ (bundle a Q)

/-- One common record admitting every listed word. -/
def Has (Q : Domain a → R) (w : Fin n → Alphabet a) : Prop :=
  ∃ r, ∀ i, ∃ x, Q x = r ∧ Y x = w i

def Big (Q : Domain a → R) (n : Nat) : Prop :=
  ∃ w : Fin n ↪ Alphabet a, Has Q w

def Hidden (A : Family) (a n : Nat) : Prop :=
  ∀ (R : Type) [Fintype R] (Q : Domain a → R), A a R Q → Big Q n

def Prescribed (A : Family) (b n : Nat) : Prop :=
  ∀ (R : Type) [Fintype R] (Q : Domain b → R), A b R Q →
    ∀ w : Fin n → Alphabet b, Has Q w

theorem transfer (Q : Domain b → R) (many : Big (bundle a Q) n)
    (w : Fin n → Alphabet b) : Has Q w := by
  classical
  obtain ⟨v,r,g⟩ := many
  let h : Alphabet a → Alphabet b := Function.extend v w (fun _ _ => false)
  have eq (i) : h (v i) = w i := Function.Injective.extend_apply v.injective w _ i
  refine ⟨r h,fun i => ?_⟩
  obtain ⟨x,hx,e⟩ := g i
  exact ⟨pull h x,congrFun hx h,(transport h x).trans ((congrArg h e).trans (eq i))⟩

/-- Every surviving number at any length forces every prescribed list
    of that length in every question panel at every prefix width. -/
theorem prescribed (closed : Closed A) (many : Hidden A a n) (b : Nat) :
    Prescribed A b n := by
  intro R _ Q m
  exact transfer Q (many _ _ (closed a b R Q m))

theorem fits (b : Nat) : Fintype.card (Alphabet b) = 2^(b+1) := by
  simp [Alphabet,Word]

theorem atWidth (p : Prescribed A b n) (fitsN : n ≤ 2^(b+1)) : Hidden A b n := by
  obtain ⟨v⟩ := Function.Embedding.nonempty_of_card_le
    (show Fintype.card (Fin n) ≤ Fintype.card (Alphabet b) by rw [Fintype.card_fin,fits]; exact fitsN)
  intro R _ Q m
  exact ⟨v,p R Q m v⟩

def Ever (A : Family) (n : Nat) := ∃ a, Hidden A a n

def Constant (A : Family) := ∀ a, A a Unit (fun _ => ())

theorem profile (closed : Closed A) (base : Constant A) :
    Hidden A a n ↔ n ≤ 2^(a+1) ∧ Ever A n := by
  constructor
  · intro h
    obtain ⟨v,_⟩ := h Unit _ (base a)
    have e := Fintype.card_le_of_injective _ v.injective
    rw [Fintype.card_fin,fits] at e
    exact ⟨e,a,h⟩
  · rintro ⟨e,b,h⟩
    exact atWidth (prescribed closed h a) e

theorem downward (e : Ever A n) (h : t ≤ n) : Ever A t := by
  obtain ⟨a,hid⟩ := e
  refine ⟨a,?_⟩
  intro R _ Q ok
  obtain ⟨v,r,words⟩ := hid R Q ok
  let i : Fin t ↪ Fin n := ⟨Fin.castLE h,Fin.castLE_injective h⟩
  exact ⟨i.trans v,r,fun j => words (i j)⟩

theorem cube_iff (closed : Closed A) (a : Nat) :
    (∀ (R : Type) [Fintype R] (Q : Domain a → R), A a R Q → Full Q Y) ↔
      Ever A (2^(a+1)) := by
  classical
  let e : Fin (2^(a+1)) ≃ Alphabet a :=
    Fintype.equivOfCardEq (by rw [Fintype.card_fin,fits])
  constructor
  · intro h
    refine ⟨a,?_⟩
    intro R _ Q ok
    obtain ⟨r,g⟩ := h R Q ok
    exact ⟨e.toEmbedding,r,fun i => g (e i)⟩
  · intro h R _ Q ok
    obtain ⟨b,p⟩ := h
    obtain ⟨r,g⟩ := prescribed closed p a R Q ok e
    refine ⟨r,fun y => ?_⟩
    simpa using g (e.symm y)

#print axioms transfer
#print axioms prescribed
#print axioms profile
#print axioms downward
#print axioms cube_iff
end Cap
end Passage.Promise
