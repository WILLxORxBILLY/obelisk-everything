import CellOffers
import JunctionSquare

/-! The join assigns the two feet and cell to three distinct quaternion
graphs, with one decoration per graph. A leg is available precisely at
full overlap. A composite need not be full. -/
namespace Contact
open Obelisk Leg ObeliskV6.Bridges.CosetLoops

structure Patch where
  i : Graph
  j : Graph
  k : Graph
  ij : i ≠ j
  jk : j ≠ k
  ik : i ≠ k
  a : Fin 8
  b : Fin 8
  c : Fin 8

variable (p : Patch) (t : Fin 2) (w : Window)

def edge : Leg → Prop
  | lower => Full (overlap p.i p.j t (p.b-p.a))
  | upper => Full (overlap p.j p.k t (p.c-p.b))
  | direct => Full (overlap p.i p.k t (p.c-p.a))

def Covers := edge p t lower ∧ edge p t upper
def Local := ∃ L R, HasFeet w L R ∧ Safe w (edge p t) L R

theorem shortcut (h : Covers p t) : edge p t direct ↔ t = 0 := by
  have f := (full_iff _ _ p.ij _ _).mp h.1
  have g := (full_iff _ _ p.jk _ _).mp h.2
  rw [edge, full_iff _ _ p.ik]
  omega

theorem select (h : Covers p t) : Local p t w ↔ t = 1 := by
  rw [Local,criterion,shortcut p t h]
  omega

/-- Exact cover by local offers, with modes chosen jointly. A mode may
be partial and the two offers may have different codomains of values. -/
def Realizes {M : Type} (L R : M → Offer) :=
  ∀ e, edge p t e → ∀ u v,
    (∃ m, L m (X w e) u ∧ R m (Y w e) v) ↔
    ends (X w e) u ∧ ends (Y w e) v ∧ IsCell (ofPair u v ())

theorem modes {M : Type} [Nonempty M] (h : Covers p t) :
    (∃ L R : M → Offer, Realizes p t w L R) ↔ (t = 1 ∨ ∃ x y : M, x ≠ y) := by
  classical
  constructor
  · rintro ⟨L,R,r⟩
    apply Or.symm
    apply Classical.or_iff_not_imp_left.mpr
    intro n
    have eq : ∀ x y : M, x = y := fun x y => Classical.byContradiction fun z => n ⟨x,y,z⟩
    obtain ⟨m⟩ := ‹Nonempty M›
    apply (select p t w h).mp
    have one (e : Leg) (a : edge p t e) (u v : Rat) :
        (L m (X w e) u ∧ R m (Y w e) v) ↔
        ends (X w e) u ∧ ends (Y w e) v ∧ IsCell (ofPair u v ()) := by
      rw [← r e a u v]
      exact ⟨fun z => ⟨m,z⟩,by rintro ⟨j,k⟩; rwa [eq j m] at k⟩
    have f := available w
    exact ⟨L m,R m,⟨(one lower h.1 w.a w.a).mpr
      ⟨f.1.1,f.1.2,(sites w).2.1⟩,(one upper h.2 w.b w.b).mpr
      ⟨f.2.1,f.2.2,(sites w).2.2.1⟩⟩,fun e a u v l s => ((one e a u v).mp ⟨l,s⟩).2.2⟩
  · rintro (a | ⟨x,y,ne⟩)
    · obtain ⟨m⟩ := ‹Nonempty M›
      have n : ¬ edge p t direct := fun d => by have := (shortcut p t h).mp d; omega
      refine ⟨fun _ => ends,fun _ => ends,?_⟩
      intro e u r s
      constructor
      · rintro ⟨_,l,k⟩
        exact ⟨l,k,(corners w e r s l k).mpr (by grind)⟩
      · exact fun z => ⟨m,z.1,z.2.1⟩
    · let bit := fun m : M => decide (m = x)
      refine ⟨fun m => first (bit m),fun m => second (bit m),?_⟩
      intro e _ r s
      rw [← two w e r s]
      constructor
      · exact fun ⟨m,l⟩ => ⟨bit m,l⟩
      · rintro ⟨b,l⟩
        cases b
        · exact ⟨y,by simpa [bit,Ne.symm ne] using l⟩
        · exact ⟨x,by simpa [bit] using l⟩

def demo (t : Fin 2) : Patch :=
  ⟨0,1,2,by decide,by decide,by decide,0,if t = 0 then 0 else 2,0⟩

theorem both : Covers (demo t) t := by
  unfold Covers
  simp only [edge, full_iff _ _ (demo t).ij,full_iff _ _ (demo t).jk]
  revert t
  decide

theorem fixed_labels (h : edge p t lower) (u : Fin 2) (k : edge p u lower) : t = u := by
  have f := (full_iff _ _ p.ij _ _).mp h
  have g := (full_iff _ _ p.ij _ _).mp k
  omega

def lifts := Junction.Exchanges (Junction.pairFace p.i p.j p.k t p.a p.b p.c)

theorem consequence (h : Covers p t) :
    (∃ q, lifts p t q) ∧ ∀ q, lifts p t q →
       (Local p t w ↔ Junction.readSquare q = 8) ∧
       (¬ Local p t w ↔ Junction.readSquare q = 0) := by
  obtain ⟨q,r⟩ := Junction.productExchange p.ij p.jk p.ik
    (t:=t) (l:=p.a) (m:=p.b) (r:=p.c) h.1 h.2
  refine ⟨q,fun v hv => ?_⟩
  rw [select p t w h,r v hv]
  omega

end Contact
#print axioms Contact.shortcut
#print axioms Contact.select
#print axioms Contact.modes
#print axioms Contact.both
#print axioms Contact.fixed_labels
#print axioms Contact.consequence
