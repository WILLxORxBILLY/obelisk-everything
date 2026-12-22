import Endpoints

/-!
J lists the joins that are retained together. Neither the inequality relation
nor its truth table is taken to supply a choice of J.
-/
set_option autoImplicit false
namespace Linked
open Endpoint
variable {V A : Type} {D : V → V → Prop} {J : V → V → V → Prop}

def Paths (D : V → V → Prop) (J : V → V → V → Prop) : Prop :=
  ∀ x y z, J x y z → D x y ∧ D y z

def Witness (J : V → V → V → Prop) (f : V → A) : Prop :=
  ∃ x y z, J x y z ∧ f x ≠ f y ∧ f y ≠ f z ∧ f x ≠ f z

def ends (J : V → V → V → Prop) (x z : V) : Prop := ∃ y, J x y z
def merge (J : V → V → V → Prop) : V → Quot (ends J) := Quot.mk (ends J)

def contracted (D : V → V → Prop) (J : V → V → V → Prop)
    (u v : Quot (ends J)) : Prop :=
  ∃ x y, D x y ∧ u = merge J x ∧ v = merge J y

theorem equal_ends (paths : Paths D J) {f : V → A} (p : Proper D f)
    (none : ¬ Witness J f) : ∀ x z, ends J x z → f x = f z := by
  rintro x z ⟨y,e⟩
  obtain ⟨a,b⟩ := paths _ _ _ e
  by_contra ne
  exact none ⟨x,y,z,e,p _ _ a,p _ _ b,ne⟩

theorem avoid (paths : Paths D J) (A : Type) :
    (∃ f : V → A, Proper D f ∧ ¬ Witness J f) ↔
    (∃ g : Quot (ends J) → A, Proper (contracted D J) g) := by
  constructor
  · rintro ⟨f,p,none⟩
    refine ⟨Quot.lift f (equal_ends paths p none), ?_⟩
    rintro _ _ ⟨x,y,e,rfl,rfl⟩
    exact p x y e
  · rintro ⟨g,p⟩
    refine ⟨fun x => g (merge J x),fun x y e => p _ _ ⟨x,y,e,rfl,rfl⟩,?_⟩
    rintro ⟨x,y,z,e,_,_,ne⟩
    exact ne (congrArg g (Quot.sound (show ends J x z from ⟨y,e⟩)))

/-- With no alphabet bound, a forced third is exactly an inequality
whose endpoints are identified by the joins under the no-third hypothesis. -/
theorem unlimited (paths : Paths D J) :
    (∀ (A : Type) (f : V → A), Proper D f → Witness J f) ↔
    ∃ x y, D x y ∧ merge J x = merge J y := by
  constructor
  · intro all
    by_contra no
    have p : Proper D (merge J) := fun x y e h => no ⟨x,y,e,h⟩
    obtain ⟨x,y,z,e,_,_,ne⟩ := all _ _ p
    exact ne (Quot.sound (show ends J x z from ⟨y,e⟩))
  · rintro ⟨x,y,e,same⟩ A f p
    by_contra none
    let g := Quot.lift f (equal_ends paths p none)
    exact p x y e (congrArg g same)

def Fits (D : V → V → Prop) (k : ℕ) := ∃ f : V → Fin (2^k), Proper D f
def Forced (D : V → V → Prop) (J : V → V → V → Prop) (k : ℕ) :=
  Fits D k ∧ ∀ f : V → Fin (2^k), Proper D f → Witness J f

theorem two_tests (paths : Paths D J) (k : ℕ) :
    Forced D J k ↔ Fits D k ∧ ¬ Fits (contracted D J) k := by
  constructor
  · rintro ⟨feasible,all⟩
    refine ⟨feasible,?_⟩
    intro g
    obtain ⟨f,p,none⟩ := (avoid paths _).mpr g
    exact none (all f p)
  · rintro ⟨feasible,no⟩
    refine ⟨feasible,?_⟩
    intro f p
    by_contra none
    exact no ((avoid paths _).mp ⟨f,p,none⟩)

open scoped Classical in
noncomputable def depth (ex : ∃ k, Fits D k) : ℕ := Nat.find ex

theorem fits_iff (ex : ∃ i, Fits D i) (k : ℕ) :
    Fits D k ↔ depth ex ≤ k := by
  classical
  constructor
  · exact Nat.find_min' ex
  · intro le
    obtain ⟨f,p⟩ := Nat.find_spec ex
    have h : 2 ^ depth ex ≤ 2 ^ k := Nat.pow_le_pow_right (by decide) le
    exact ⟨fun x => Fin.castLE h (f x),fun x y e => (Fin.castLE_injective h).ne (p x y e)⟩

theorem interval (paths : Paths D J) (g : ∃ i, Fits D i)
    (q : ∃ i, Fits (contracted D J) i) (k : ℕ) :
    Forced D J k ↔ depth g ≤ k ∧ k < depth q := by
  rw [two_tests paths, fits_iff g, fits_iff q, Nat.not_le]

theorem no_upper (paths : Paths D J) (g : ∃ i, Fits D i)
    (q : ¬ ∃ i, Fits (contracted D J) i) (k : ℕ) :
    Forced D J k ↔ depth g ≤ k := by
  rw [two_tests paths, fits_iff g, and_iff_left (fun e => q ⟨k,e⟩)]

end Linked
#print axioms Linked.avoid
#print axioms Linked.unlimited
#print axioms Linked.two_tests
#print axioms Linked.interval
#print axioms Linked.no_upper
