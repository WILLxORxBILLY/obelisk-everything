import Collapse

/-!
An exchange on each of two simultaneous targets. Every anchor pair is
distinct on the entire state space, including intermediate evaluations.
The two control functions are the same fixed word of two exchanges.
-/
namespace Obelisk.Reversibility.Distinct
open Obelisk.One Function
noncomputable section

variable {P : Type} {H : Op P} {i o e : P}

def word (H : Op P) (a b c d : P) (y : P) := s H c d (s H a b y)
def update (H : Op P) (i o e : P) (f : P → P) (y : P) :=
  s H (f y) (J H i o e (f y))

def together (H : Op P) (i o e : P) (f : P → P) (v : P × P) :=
  (update H i o e f v.2 v.1, update H i o e f v.1 v.2)

theorem frozen (h : Axiom H) (i o e : P) (f : P → P) (y : P) :
    Involutive (update H i o e f y) :=
  ((axiom_iff H).mp h).twice _ _

theorem word_bijective (h : Axiom H) (a b c d : P) : Bijective (word H a b c d) := by
  have k := (axiom_iff H).mp h
  exact (show Involutive (s H c d) from k.twice c d).bijective.comp
    (show Involutive (s H a b) from k.twice a b).bijective

/-- Every fixed exchange used to evaluate the controller and J has
distinct anchors. The controlled exchange also does, for every input.
Both different starting states move in both registers to the same state. -/
theorem collision (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) :
    ∃ a b c d,
      let f := word H a b c d
      a ≠ b ∧ c ≠ d ∧ i ≠ o ∧ e ≠ s H i o e ∧
      (∀ y, f y ≠ J H i o e (f y)) ∧
      ∃ x y z, x ≠ y ∧ x ≠ z ∧ y ≠ z ∧
        together H i o e f (x,x) = (z,z) ∧ together H i o e f (y,y) = (z,z) := by
  let p := s H i o e
  let z := s H i e o
  let x := s H i o z
  let y := s H e p z
  have k := (axiom_iff H).mp h
  have room := of_triple io ie oe
  obtain ⟨_,_,pe,_,_,back,_⟩ := h.fourth i o e io ie oe
  obtain ⟨zi,ze,zo,_,_,_,zp⟩ := h.fourth i e o ie io oe.symm
  obtain ⟨_,_,xz,rx,_⟩ := h.fourth i o z io zi.symm zo.symm
  obtain ⟨_,_,yz,ry,_⟩ := h.fourth e p z pe.symm ze.symm zp.symm
  have yx : y ≠ x := by
    intro eq
    apply h.no_fixed io ie oe z
    change s H i o y = z
    rw [eq]
    exact rx
  have yo : y ≠ o := by
    intro eq
    apply zi
    exact ry.symm.trans ((congrArg (s H e p) eq).trans back)
  obtain ⟨b,yb,fy,fx⟩ := Composition.move_keeping h room yx yo
  obtain ⟨d,od,go,gy⟩ := Composition.move_keeping h room yo.symm oe
  let f := word H y b o d
  have xhit : f x = o := (congrArg (s H o d) fx).trans go
  have yhit : f y = e := (congrArg (s H o d) fy).trans gy
  obtain ⟨_,jo,je,_⟩ := h.original io ie oe
  refine ⟨y,b,o,d,yb,od,io,pe.symm,fun _ => (h.no_fixed io ie oe _).symm,
    x,y,z,yx.symm,xz,yz,?_,?_⟩
  · have first : update H i o e f x x = z := by
      unfold update
      rw [xhit,jo,k.sym o i]
      exact rx
    exact Prod.ext first first
  · have second : update H i o e f y y = z := by
      unfold update
      rw [yhit,je]
      exact ry
    exact Prod.ext second second

theorem noninjective (h : Axiom H) (io : i ≠ o) (ie : i ≠ e) (oe : o ≠ e) :
    ∃ a b c d, a ≠ b ∧ c ≠ d ∧ ¬Injective (together H i o e (word H a b c d)) := by
  obtain ⟨a,b,c,d,ab,cd,_,_,_,x,y,_,xy,_,_,u,v⟩ := collision h io ie oe
  exact ⟨a,b,c,d,ab,cd,fun inj => xy (congrArg Prod.fst (inj (u.trans v.symm)))⟩

end
end Obelisk.Reversibility.Distinct
#print axioms Obelisk.Reversibility.Distinct.frozen
#print axioms Obelisk.Reversibility.Distinct.word_bijective
#print axioms Obelisk.Reversibility.Distinct.collision
#print axioms Obelisk.Reversibility.Distinct.noninjective
