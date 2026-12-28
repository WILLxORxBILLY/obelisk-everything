import BoundaryLaw
#print axioms Obelisk.recovery_iff_constant_on_fibres
#print axioms Native.rigid
#print axioms Capacity.least
#print axioms Capacity.witness
#print axioms RationalPorts.sentence

namespace RefFrame
open Obelisk.One
noncomputable section
variable {P : Type} {H : Op P}
def preserves (H : Op P) (f : P → P) :=
  ∀ a b x, f (s H a b x) = s H (f a) (f b) (f x)
def Aut (H : Op P) := {e : P ≃ P // preserves H e}
def identity (H : Op P) : Aut H := ⟨Equiv.refl _,fun _ _ _ => rfl⟩
def join (e f : Aut H) : Aut H :=
  ⟨e.val.trans f.val,by intro a b x;simp only [Equiv.trans_apply];rw [e.property,f.property]⟩
def inverse (e : Aut H) : Aut H :=
  ⟨e.val.symm,by intro a b x;apply e.val.injective;rw [Equiv.apply_symm_apply,e.property]
                 simp⟩
def exchange (h : Axiom H) (a b : P) : Aut H :=
  let L := (axiom_iff H).mp h
  ⟨⟨s H a b,s H a b,L.twice a b,L.twice a b⟩,L.carry a b⟩
theorem ext {e f : Aut H} (k : ∀ x, e.val x = f.val x) : e = f :=
  Subtype.ext (Equiv.ext k)
def rigid (H : Op P) (A : Set P) := ∀ e : Aut H, (∀ x ∈ A, e.val x = x) → ∀ x, e.val x = x
def observe (A : Set P) (e : Aut H) := fun x : A => e.val x.val
theorem base (A : Set P) :
    Return.solve (observe (H:=H) A) id ↔ rigid H A := by
  rw [Return.solve,Obelisk.recovery_iff_constant_on_fibres]
  constructor
  · intro t e k x
    have u : e = identity H := t e (identity H) (funext fun x => k _ x.property)
    rw [u];rfl
  · intro t e f h
    apply ext;intro x
    have g : ∀ y ∈ A, (join e (inverse f)).val y = y := by
      intro y m
      exact f.val.symm_apply_eq.mpr (congrFun h ⟨y,m⟩)
    exact f.val.symm_apply_eq.mp (t _ g x)
theorem pairFails (h : Axiom H) (m : Room P) {a b : P} (ab : a ≠ b) :
    ¬rigid H {a,b} := by
  intro k
  have f := ((axiom_iff H).mp h).fixed m a b ab
  obtain ⟨c,u,v⟩ := m a b ab
  have d := k (exchange h a b) (fun x e => (f x).mpr e) c
  exact (not_or.mpr ⟨u.symm,v.symm⟩) ((f c).mp d)
end
end RefFrame
