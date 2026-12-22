import Mathlib.GroupTheory.Perm.Basic

/-! The least choice at a symmetric otherness relation.

Every edge carries a canonical reversal. The system of all directed edges
is terminal among reversible systems reporting related endpoints.
A projection to the original labels is invertible precisely when each label
has one neighbor. Unstructured labels alone do not select that neighbor
except in a two-element set.
-/

namespace Forcing.Bridges.Partners
variable {A : Type*}

def PairSet (A : Type*) : Prop := ∃ a b : A, a ≠ b ∧ ∀ x, x = a ∨ x = b

def Canonical (f : A → A) : Prop :=
  (∀ x, f x ≠ x) ∧ ∀ (σ : Equiv.Perm A) x, f (σ x) = σ (f x)

/-- A permutation fixing a can exchange any two candidates for its partner. -/
theorem pair_of_canonical [Nonempty A] {f : A → A} (h : Canonical f) : PairSet A := by
  classical
  obtain ⟨a⟩ := ‹Nonempty A›
  refine ⟨a,f a,(h.1 a).symm,fun x => ?_⟩
  by_cases e : x = a
  · exact Or.inl e
  have eq := h.2 (Equiv.swap (f a) x) a
  rw [Equiv.swap_apply_of_ne_of_ne (h.1 a).symm (Ne.symm e),Equiv.swap_apply_left] at eq
  exact Or.inr eq.symm

theorem same_other (h : PairSet A) {x y z : A} (hy : y ≠ x) (hz : z ≠ x) : y = z := by
  obtain ⟨a,b,_,all⟩ := h
  rcases all x with hx|hx <;> rcases all y with h₁|h₁ <;> rcases all z with h₂|h₂ <;>
    first | exact h₁.trans h₂.symm | exact (hy (h₁.trans hx.symm)).elim |
      exact (hz (h₂.trans hx.symm)).elim

theorem canonical_of_pair (h : PairSet A) : ∃! f : A → A, Canonical f := by
  classical
  obtain ⟨a,b,ne,all⟩ := h
  have h' : PairSet A := ⟨a,b,ne,all⟩
  let f : A → A := Equiv.swap a b
  have free (x : A) : f x ≠ x := by
    rcases all x with hx|hx
    · rw [hx]
      simpa only [f,Equiv.swap_apply_left] using ne.symm
    · rw [hx]
      simpa only [f,Equiv.swap_apply_right] using ne
  refine ⟨f,⟨free,fun σ x => same_other h' (free _) (σ.injective.ne (free x))⟩,?_⟩
  intro g hg
  exact funext (fun x => same_other h' (hg.1 x) (free x))

theorem selection_iff [Nonempty A] :
    (∃! f : A → A, Canonical f) ↔ PairSet A :=
  ⟨fun h => pair_of_canonical h.exists.choose_spec,canonical_of_pair⟩

/-- In contrast with a selected partner, one incident pair already forces
every pair of distinct labels if the relation respects all relabelings. -/
theorem unlabelled_relation {r : A → A → Prop} (irr : ∀ x, ¬r x x)
    (rename : ∀ (σ : Equiv.Perm A) x y, r x y → r (σ x) (σ y))
    (live : ∃ a b, r a b) (x y : A) : r x y ↔ x ≠ y := by
  classical
  constructor
  · rintro e rfl
    exact irr _ e
  intro xy
  obtain ⟨a,b,ab⟩ := live
  have ne : a ≠ b := fun h => irr b (h ▸ ab)
  have t := rename (Equiv.swap a x) a b ab
  have u := (Equiv.swap a x).injective.ne ne
  rw [Equiv.swap_apply_left] at t u
  have v := rename (Equiv.swap (Equiv.swap a x b) y) _ _ t
  rw [Equiv.swap_apply_of_ne_of_ne u xy,Equiv.swap_apply_left] at v
  exact v

/-- Edge labels are ordered only to distinguish the two ends.
No comparison on the original set is used. -/
abbrev Edge (r : A → A → Prop) := {p : A × A // r p.1 p.2}

variable {r : A → A → Prop}

def source (e : Edge r) : A := e.val.1

def reverse (sym : ∀ {a b}, r a b → r b a) (e : Edge r) : Edge r :=
  ⟨(e.val.2,e.val.1),sym e.property⟩

theorem edges_exist : Nonempty (Edge r) ↔ ∃ a b, r a b := by
  constructor
  · rintro ⟨e⟩
    exact ⟨_,_,e.property⟩
  · rintro ⟨a,b,h⟩
    exact ⟨⟨(a,b),h⟩⟩

theorem source_surjective : Function.Surjective (source (r := r)) ↔ ∀ x, ∃ y, r x y := by
  constructor
  · intro h x
    obtain ⟨⟨⟨a,b⟩,ab⟩,e⟩ := h x
    change a = x at e
    exact ⟨b,e ▸ ab⟩
  · intro h x
    obtain ⟨y,xy⟩ := h x
    exact ⟨⟨(x,y),xy⟩,rfl⟩

theorem source_bijective : Function.Bijective (source (r := r)) ↔ ∀ x, ∃! y, r x y := by
  constructor
  · intro h x
    obtain ⟨y,xy⟩ := source_surjective.mp h.2 x
    refine ⟨y,xy,fun z xz => ?_⟩
    have e : (⟨(x,z),xz⟩ : Edge r) = ⟨(x,y),xy⟩ := h.1 rfl
    exact congrArg (fun t : Edge r => t.val.2) e
  · intro h
    refine ⟨?_,source_surjective.mpr (fun x => (h x).exists)⟩
    rintro ⟨⟨a,b⟩,ab⟩ ⟨⟨c,d⟩,cd⟩ eq
    change a = c at eq
    subst c
    exact Subtype.ext (Prod.ext rfl ((h a).unique ab cd))

variable (sym : ∀ {a b}, r a b → r b a)

theorem edge_is_free (irr : ∀ a, ¬r a a) :
    Function.Involutive (reverse (r := r) sym) ∧ (∀ e, reverse (r := r) sym e ≠ e) ∧
      (∀ e, r (source e) (source (reverse (r := r) sym e))) := by
  refine ⟨fun _ => rfl,?_,fun e => e.property⟩
  intro e same
  have eq : e.val.2 = e.val.1 := congrArg source same
  have hit := e.property
  rw [eq] at hit
  exact irr _ hit

/-- Every reversible system reporting two related endpoints factors
uniquely through directed edges by a reversal-preserving map. -/
theorem universal {B : Type*} (J : B → B) (inv : Function.Involutive J)
    (p : B → A) (related : ∀ b, r (p b) (p (J b))) :
    ∃! f : B → Edge r, (∀ b, source (f b) = p b) ∧
      (∀ b, f (J b) = reverse (r := r) sym (f b)) := by
  let f (b : B) : Edge r := ⟨(p b,p (J b)),related b⟩
  refine ⟨f,⟨fun _ => rfl,?_⟩,?_⟩
  · intro b
    exact Subtype.ext (Prod.ext rfl (congrArg p (inv b)))
  · rintro g ⟨gp,gj⟩
    funext b
    apply Subtype.ext
    apply Prod.ext (gp b)
    change source (reverse (r := r) sym (g b)) = p (J b)
    rw [← gj,gp]

/-- Every map preserving the relation induces one map on directed edges
with the stipulated source and reversal behavior. -/
theorem change_labels {A' : Type*} {s : A' → A' → Prop}
    (sym' : ∀ {a b}, s a b → s b a) (g : A → A') (preserve : ∀ {a b}, r a b → s (g a) (g b)) :
    ∃! f : Edge r → Edge s, (∀ e, source (f e) = g (source e)) ∧
      (∀ e, f (reverse (r := r) sym e) = reverse (r := s) sym' (f e)) :=
  universal sym' (reverse (r := r) sym) (fun _ => rfl) (fun e => g (source e))
    (fun e => preserve e.property)

include sym in
/-- First projection returns an actual involutive partner on the original
carrier exactly when each label has one neighbor. -/
theorem matching_iff (irr : ∀ x, ¬r x x) :
    Function.Bijective (source (r := r)) ↔
    ∃ J : A → A, Function.Involutive J ∧ (∀ x, J x ≠ x) ∧ ∀ x y, r x y ↔ J x = y := by
  rw [source_bijective]
  constructor
  · intro u
    choose J h using fun x => (u x).exists
    refine ⟨J,fun x => (u _).unique (h _) (sym (h x)),?_,?_⟩
    · intro x e
      have hit := h x
      rw [e] at hit
      exact irr x hit
    · exact fun x y => ⟨fun rxy => (u x).unique (h x) rxy,fun eq => eq ▸ h x⟩
  · rintro ⟨J,_,_,e⟩ x
    exact ⟨J x,(e x _).mpr rfl,fun y t => ((e x y).mp t).symm⟩

end Forcing.Bridges.Partners
#print axioms Forcing.Bridges.Partners.selection_iff
#print axioms Forcing.Bridges.Partners.unlabelled_relation
#print axioms Forcing.Bridges.Partners.edge_is_free
#print axioms Forcing.Bridges.Partners.universal
#print axioms Forcing.Bridges.Partners.change_labels
#print axioms Forcing.Bridges.Partners.source_bijective
#print axioms Forcing.Bridges.Partners.matching_iff
