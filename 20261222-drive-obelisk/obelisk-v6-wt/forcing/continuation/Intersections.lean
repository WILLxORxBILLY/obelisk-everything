import Mathlib.Algebra.Group.Prod

namespace Obelisk.Continuation

/-- Three comparisons on the same set, plus a distinguished empty history. -/
structure Tests (X : Type*) where
  empty : X
  one : X → X → Prop
  two : X → X → Prop
  cross : X → X → Prop

namespace Tests
variable {X : Type*} (T : Tests X)

/-- A formula in the language of comparisons. The witnesses can be read
off by intersecting two classes at each step. -/
def component (x y z : X) : Prop :=
  ∃ u v w p, T.one u y ∧ T.two u T.empty ∧
    T.one v T.empty ∧ T.cross v u ∧ T.one w x ∧ T.two w v ∧
    T.two p T.empty ∧ T.cross p w ∧ T.one p z

def swap : Tests X := ⟨T.empty, T.two, T.one, T.cross⟩
def combine (x y z : X) := T.component x y z ∧ T.swap.component x y z

variable {A : Type*} [AddCommGroup A]
structure Realizes (e : X ≃ A × A) : Prop where
  base : e T.empty = (0,0)
  fst : ∀ x y, T.one x y ↔ (e x).1 = (e y).1
  snd : ∀ x y, T.two x y ↔ (e x).2 = (e y).2
  sum : ∀ x y, T.cross x y ↔ (e x).1 + (e x).2 = (e y).1 + (e y).2

variable {T} {e : X ≃ A × A} (h : T.Realizes e)
include h

theorem component_iff (x y z : X) :
    T.component x y z ↔ (e z).1 = (e x).1 + (e y).1 := by
  simp only [component,h.fst,h.snd,h.sum,h.base]
  constructor
  · rintro ⟨u,v,w,p,hu,hu',hv,hv',hw,hw',hp,hp',hz⟩
    rw [hu,hu',hv,zero_add,add_zero] at hv'
    rw [hp,add_zero,hw,hw',hv'] at hp'
    exact hz.symm.trans hp'
  · intro hz
    refine ⟨e.symm ((e y).1,0),e.symm (0,(e y).1),e.symm ((e x).1,(e y).1),
      e.symm ((e z).1,0),?_⟩
    simp [hz]

theorem reconstructed (x y z : X) : T.combine x y z ↔ e z = e x + e y := by
  let f := e.trans (Equiv.prodComm A A)
  have hs : T.swap.Realizes f := by
    refine ⟨by simp [f,swap,h.base], h.snd, h.fst, ?_⟩
    intro u v
    change T.cross u v ↔ (e u).2 + (e u).1 = (e v).2 + (e v).1
    rw [h.sum,add_comm (e u).2,add_comm (e v).2]
  rw [combine,component_iff h,component_iff hs,Prod.ext_iff]
  rfl

theorem unique_output (x y : X) : ∃! z, T.combine x y z := by
  refine ⟨e.symm (e x + e y), (reconstructed h _ _ _).mpr (e.apply_symm_apply _), ?_⟩
  intro z hz
  exact e.injective (((reconstructed h _ _ _).mp hz).trans (e.apply_symm_apply _).symm)

end Tests

/-- The combinatorial test on a normalized Latin square. -/
theorem commute_rows {X : Type*} (m : X → X → X) (o : X)
    (right : ∀ x, m x o = x)
    (rows : ∀ x y z, m x (m y z) = m y (m x z)) :
    (∀ x y, m x y = m y x) ∧ (∀ x y z, m (m x y) z = m x (m y z)) := by
  have c (x y : X) : m x y = m y x := by simpa only [right] using rows x y o
  exact ⟨c, fun x y z => by rw [c (m x y) z,rows z x y,c z y]⟩
end Obelisk.Continuation
#print axioms Obelisk.Continuation.Tests.reconstructed
#print axioms Obelisk.Continuation.Tests.unique_output
#print axioms Obelisk.Continuation.commute_rows
