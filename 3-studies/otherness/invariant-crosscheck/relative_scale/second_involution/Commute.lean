import Action

namespace Second
open Obelisk.One PortPairs PortChoice Blind Classical
noncomputable section
variable {V : Type} {G : Graph V}

def uniform (r s : View G) := ∀ x y, reflect r x s = reflect r y s
def atPoint (r s : View G) (x y p : V) :=
  spin r x (spin s y p) = spin s y (spin r x p)

theorem transfer (r s : View G) (x y p : V) (h : cell G x y) :
    atPoint r s x y p ↔ spin (reflect r x s) y p = spin s y p := by
  have e := ((mirror r x).2.2 y).mpr h
  rw [acts_on,e,atPoint]
  constructor
  · intro u
    rw [← u,invol]
  intro u
  have t := congrArg (spin r x) u
  rw [invol] at t
  exact t.symm

theorem common (r s : View G) (a : uniform r s) (b : uniform s r)
    (x y p : V) (g : G x y) : atPoint r s x x p ↔ atPoint r s y y p := by
  have rev : G y x := by
    obtain ⟨_,_,_,_,_,_,f,_⟩ := r.property
    exact (f y x).mpr ((PortChoice.reverse _ _).mp ((f x y).mp g))
  have symm (i j) : atPoint r s i j p ↔ atPoint s r j i p := eq_comm
  rw [symm x x,transfer s r _ _ _ (.inl rfl),b x y,← transfer s r _ _ _ (.inr rev),
    ← symm x y,transfer r s _ _ _ (.inr g),a x y,← transfer r s _ _ _ (.inl rfl)]

theorem propagate (r s : View G) (a : uniform r s) (b : uniform s r) (x p : V) :
    atPoint r s x x p := by
  have eq := rigid_coloring r (fun y => atPoint r s y y p)
    (fun i j g => propext (common r s a b i j p g)) x p
  change atPoint r s x x p = atPoint r s p p p at eq
  rw [eq]; simp only [atPoint,self]

theorem recognizes {r s : View G} (z : ∀ x, reflect r x s = s) : r = s := by
  apply faithful
  have k : Certifies G s.val (spin r) := fun x =>
    ⟨(cert r x).1,(cert r x).2.1,congrArg Subtype.val (z x)⟩
  exact (canonical_turns s.property).unique k (cert s)

theorem uniform_iff (r s : View G) : uniform r s ∧ uniform s r ↔ r = s := by
  constructor
  · rintro ⟨a,b⟩
    apply recognizes
    intro x
    apply faithful
    funext y
    apply Equiv.ext
    intro p
    rw [a x y]
    exact (transfer _ _ _ _ _ (.inl rfl)).mp (propagate _ _ a b y p)
  rintro rfl
  have u : uniform r r := fun x y => (own r x).trans (own r y).symm
  exact ⟨u,u⟩

theorem change_on_edge {r s : View G} (d : r ≠ s) :
    ∃ x y, G x y ∧ (reflect r x s ≠ reflect r y s ∨ reflect s x r ≠ reflect s y r) := by
  by_contra no
  push Not at no
  exact d ((uniform_iff r s).mp
    ⟨rigid_coloring r (fun x => reflect r x s) (fun x y g => (no x y g).1),
     rigid_coloring s (fun x => reflect s x r) (fun x y g => (no x y g).2)⟩)
end
end Second
-- AUDIT
#print axioms Second.transfer
#print axioms Second.common
#print axioms Second.propagate
#print axioms Second.recognizes
#print axioms Second.uniform_iff
#print axioms Second.change_on_edge
