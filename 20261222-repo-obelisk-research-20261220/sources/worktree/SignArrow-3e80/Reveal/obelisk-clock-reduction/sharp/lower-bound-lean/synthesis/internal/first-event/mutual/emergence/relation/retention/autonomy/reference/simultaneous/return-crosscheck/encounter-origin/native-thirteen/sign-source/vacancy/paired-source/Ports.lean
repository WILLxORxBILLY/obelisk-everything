import Fiber
import Concrete
namespace Paired
open Vacancy BoundaryFoundation FirstVisit Obelisk.One
set_option autoImplicit false
set_option maxHeartbeats 2600000
set_option maxRecDepth 16000
noncomputable section
open Classical
variable {P : Type} {H : Op P}
-- Three selected roles give the fourth port by the exchange itself.
def quartet (H : Op P) (o a x : P) (i : L) : P :=
  match i.val with
  | 0 => o
  | 1 => a
  | 2 => s H o a x
  | _ => x
def mate (H : Op P) (o a x z : P) := s H x (s H o a x) (s H o a z)
theorem portMatching (h : Axiom H) (o a x : P) (oa : o≠a) (ox : o≠x) (ax : a≠x) :
    Function.Injective (quartet H o a x) ∧
    ∀ i : L, mate H o a x (quartet H o a x i)=quartet H o a x (original i) := by
  obtain ⟨yo,ya,yx,k,d,j,_⟩ := h.fourth o a x oa ox ax
  have l := (axiom_iff _).mp h
  have f := l.fixed (of_triple oa ox ax) o a oa
  have g := l.fixed (of_triple oa ox ax) x (s H o a x) yx.symm
  have four : ∀ i : L, i=0 ∨ i=1 ∨ i=2 ∨ i=3 := by decide
  constructor
  · intro i v e
    rcases four i with rfl|rfl|rfl|rfl <;> rcases four v with rfl|rfl|rfl|rfl <;>
      first | rfl | simp [quartet,oa,oa.symm,ox,ox.symm,ax,ax.symm,yo,yo.symm,ya,ya.symm,yx,yx.symm] at e
  · intro i
    rcases four i with rfl|rfl|rfl|rfl
    · change s H x (s H o a x) (s H o a o)=a
      rw [(f _).mpr (.inl rfl),d]
    · change s H x (s H o a x) (s H o a a)=o
      rw [(f _).mpr (.inr rfl),j]
    · change s H x (s H o a x) (s H o a (s H o a x))=x
      rw [k,(g _).mpr (.inl rfl)]
    · exact (g _).mpr (.inr rfl)

def portCompare (H : Op P) (o a x : P) (i : L) (b : Bool) :=
  decide (mate H o a x (quartet H o a x i) ≠ quartet H o a x (incoming b))
def onPorts (H : Op P) (o a x : P) (w : W) :=
  (w.foldl (fun z c => (walk z.1 c,z.2 || portCompare H o a x z.1 c)) ((0 : L),false)).2

theorem onTriple (h : Axiom H) (o a x : P) (oa : o≠a) (ox : o≠x) (ax : a≠x) :
    onPorts H o a x=record ∧ ExactPair (onPorts H o a x) A BAB ∧
    Doubles (onPorts H o a x) ∧ Admissible (onPorts H o a x) := by
  obtain ⟨e,k⟩ := portMatching h o a x oa ox ax
  have r : portCompare H o a x = fun i b => original i != incoming b := by
    funext i b
    apply Bool.eq_iff_iff.mpr
    rw [portCompare,decide_eq_true_iff,k,bne_iff_ne,ne_eq,ne_eq,e.eq_iff]
  have q : onPorts H o a x=record := by
    funext w
    rw [onPorts,r]
    rfl
  rw [q]
  exact ⟨rfl,exchange.1,exchange.2.1,exchange.2.2.1⟩

-- Here the guarded axiom has an actual model, including the three distinct roles.
theorem inhabited :
    ∃ (H : Op PortPairs.Line.Pt) (o a x : PortPairs.Line.Pt), Axiom H ∧
       o≠a ∧ o≠x ∧ a≠x ∧ ExactPair (onPorts H o a x) A BAB ∧
       Admissible (onPorts H o a x) ∧ ¬ OneSource (onPorts H o a x) := by
  have e : (some (0 : ℚ))≠some 1 := by simp
  obtain ⟨_,p,_,q⟩ := onTriple PortPairs.Line.rational_model none (some 0) (some 1)
    (by simp) (by simp) e
  exact ⟨PortPairs.Line.table,none,some 0,some 1,PortPairs.Line.rational_model,
    by simp,by simp,e,p,q,p.2.2.2⟩

-- With only two names the ternary term language cannot furnish such a frame.
theorem terms (h : Axiom H) (o a : P) (oa : o≠a) (t : Seed.Term) :
    Seed.eval H o a t=o ∨ Seed.eval H o a t=a := Seed.closed h oa t
end
end Paired
