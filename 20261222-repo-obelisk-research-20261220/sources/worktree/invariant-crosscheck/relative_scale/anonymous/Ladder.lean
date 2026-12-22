import Obelisk
import Panel
namespace AnonymousScale
open Obelisk.One PortPairs PortChoice Second Blind FixedTests Classical PortGap
noncomputable section
variable {V : Type} {G : Graph V} {x a b c d : V}

theorem rev (r : View G) (e : G a b) : G b a := by
  obtain ⟨_,_,_,_,_,_,g,_⟩ := r.property
  exact (g _ _).mpr ((PortChoice.reverse _ _).mp ((g _ _).mp e))

theorem independent (r : View G) (u : G x a) (v : G x b) : ¬ G a b := by
  obtain ⟨_,_,h,m,_,f,g,_⟩ := r.property
  exact fun e => no_triangle h m ((g _ _).mp u) ⟨f b,(g _ _).mp e,(g _ _).mp v⟩

theorem local_fix (r : View G) (u : G x a) (v : G x b) :
    spin r a b = b ↔ a = b :=
  ((mirror r a).2.2 b).trans (or_iff_left (independent r u v))

theorem within (r : View G) (u : G x a) (v : G x b) : G x (spin r a b) := by
  have t := ((mirror r a).1 x b).mpr v
  rwa [((mirror r a).2.2 x).mpr (.inr (rev r u))] at t

-- Ground truth in a hidden presentation, never a parameter to the graph rule.
def changeBy (r : View G) (a b t : V) := spin r b (spin r a t)
def sameChange (r : View G) (x a b c d : V) :=
  ∀ t, G x t → changeBy r a b t = changeBy r c d t

theorem compose (r : View G) (a b c t : V) :
    changeBy r b c (changeBy r a b t) = changeBy r a c t := by
  simp only [changeBy,invol]

theorem return_test (r : View G) (u : G x a) (v : G x b) :
    changeBy r a b a = a ↔ a = b := by
  rw [changeBy,self,local_fix r v u,eq_comm]

theorem single (r : View G) (u : G x a) (v : G x b) (w : G x c) :
    changeBy r a b a = changeBy r b c a ↔ spin r b a = c := by
  rw [changeBy,self,changeBy,eq_comm,local_fix r w (within r v u),eq_comm]

theorem consecutive (r : View G) (u : G x a) (v : G x b) (w : G x c) :
    sameChange r x a b b c ↔ spin r b a = c := by
  refine ⟨fun e => (single r u v w).mp (e a u),?_⟩
  rintro rfl t _
  rw [changeBy,changeBy,reflection,invol]

theorem unique_next (r : View G) (u : G x a) (v : G x b) :
    ∃! c, G x c ∧ sameChange r x a b b c :=
  ⟨_,⟨within r v u,(consecutive r u v (within r v u)).mpr rfl⟩,
    fun _ t => ((consecutive r u v t.1).mp t.2).symm⟩

-- Retain only comparisons in which the input path has a unique intermediate.
def stepTable (r : View G) (x a b c : V) :=
  G x a ∧ G x b ∧ G x c ∧ uniquePath G b a ∧ sameChange r x a b b c

theorem one_row (r : View G) (u : G x a) (v : G x b) (p : uniquePath G b a) :
    stepTable r x a b c ↔ spin r b a = c := by
  refine ⟨fun t => (consecutive r u v t.2.2.1).mp t.2.2.2.2,?_⟩
  rintro rfl
  exact ⟨u,v,within r v u,p,(consecutive r u v (within r v u)).mpr rfl⟩

theorem inject (G : Graph V) : Function.Injective (stepTable (G := G)) := by
  intro r s eq
  apply almost_exact r s
  intro b
  apply narrow_transfer r (mirror s b)
  apply Set.finite_empty.subset
  rintro a ⟨p,bad⟩
  obtain ⟨x,⟨bx,xa⟩,_⟩ := p.2
  have xb := rev r bx
  have e := (one_row r xa xb p).mpr rfl
  rw [eq] at e
  exact (bad ((one_row s xa xb p).mp e)).elim

theorem disagreement (r s : View G) (d : r ≠ s) :
    ∃ b, (loss G b (spin s b) (spin r b)).Infinite := by
  by_contra no
  apply d
  apply almost_exact
  exact fun b => narrow_transfer r (mirror s b) (not_not.mp (fun h => no ⟨b,h⟩))

end
end AnonymousScale
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Obelisk.One.Axiom.fourth
#print axioms AnonymousScale.rev
#print axioms AnonymousScale.independent
#print axioms AnonymousScale.local_fix
#print axioms AnonymousScale.within
#print axioms AnonymousScale.compose
#print axioms AnonymousScale.return_test
#print axioms AnonymousScale.single
#print axioms AnonymousScale.consecutive
#print axioms AnonymousScale.unique_next
#print axioms AnonymousScale.one_row
#print axioms AnonymousScale.inject
#print axioms AnonymousScale.disagreement
