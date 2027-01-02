import TwoPivots
import Tangent
/- At any arity one can discard any moving-site equation and all
third-order and origin equations simultaneously. -/
noncomputable section
set_option autoImplicit false
namespace Radial
variable {d : ℕ}

theorem determined (eps : ℕ → Bool) (j : Site d) (f g : Series d) (seed : f 0 = g 0)
    (eq : ∀ i, i ≠ j → ∀ m, L eps 0 i f m = L eps 0 i g m) : f = g := by
  apply sub_eq_zero.mp
  apply oneOmission eps j _ (by simp [seed])
  intro i ne m _
  have a := lin eps 0 i 1 (-1) f g m
  simp [eq i ne,← sub_eq_add_neg] at a
  exact a

def complete (eps : ℕ → Bool) (f : Series d) : Prop :=
  (∀ i, A eps 0 i f = 0) ∧ nullTwo eps f = 0 ∧ nullThree eps f = 0 ∧
  ∀ i, (action eps 0).scaledH i f = 0

theorem fullSystem (eps : ℕ → Bool) (start : eps 0 = false) (legal : separated eps d) :
    ∃! f : Series d, f 0 = 1 ∧ complete eps f := by
  obtain ⟨f,⟨a,b⟩,u⟩ := formalColumn eps start legal
  have c := origin eps start legal _ b
  exact ⟨f,⟨a,b,c.1,c.2,allThird eps start legal _ b⟩,fun y h => u y ⟨h.1,h.2.1⟩⟩

theorem recoverAll (eps : ℕ → Bool) (start : eps 0 = false) (legal : separated eps d)
    (j : Site d) (f : Series d) (seed : f 0 = 1) :
    (∀ i, i ≠ j → A eps 0 i f = 0) ↔ complete eps f := by
  refine ⟨fun h => ?_,fun h i _ => h.1 i⟩
  obtain ⟨g,⟨a,b⟩,_⟩ := fullSystem eps start legal
  suffices e : f = g by rw [e]; exact b
  apply determined eps j f g (seed.trans a.symm)
  intro i ne m
  have x := congrFun (h i ne) m
  have y := congrFun (b.1 i) m
  simp only [A,legalAction eps start legal,Pi.zero_apply] at x y
  linear_combination (x-y)/10

#print axioms determined
#print axioms fullSystem
#print axioms recoverAll
end Radial
namespace CombLine
open Radial Fibers
theorem full {d : ℕ} (a : Ch d) : complete (bits a) (regular a) := by
  have h := allSites a
  exact ⟨h.1,h.2.1,h.2.2,allThird _ (start a) (legal a) _ h.1⟩
#print axioms full
end CombLine
