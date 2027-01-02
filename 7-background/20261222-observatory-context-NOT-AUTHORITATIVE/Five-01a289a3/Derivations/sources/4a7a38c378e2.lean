import DepthKits

/-! On an exact pair the common information is exactly the visible
displacement. Each allowed block has two rows and two columns. The
same selectors can also exhibit a forbidden pair in cell order. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {t : Bool} {s : Send}
variable {A : Dec} {u v w : Path}
variable {P : Chart} {f h : Depth}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
open Auxiliary
variable {s' : Send}
variable {k : Bool} {i : Fin 4}


def CanPair (P : Chart) (u v : Path) :=
  ∃ w, left P w = left P u ∧ right P w = right P v
def visibleAt (w : Path) := Context.visible (home w)

theorem same_block (k : Bool) (g h : G) :
    (∃ z, project k z = project k g ∧ project (!k) z = project (!k) h) ↔
      Context.visible g = Context.visible h := by
  revert k g h; decide +kernel

theorem pairing (z : Coordinates P k) (u v : Path) :
    CanPair P u v ↔ visibleAt u = visibleAt v := by
  rw [visibleAt,visibleAt,← same_block k]
  constructor
  · rintro ⟨w,a,b⟩
    exact ⟨home w,(z.1 _ _).mp a,(z.2 _ _).mp b⟩
  · rintro ⟨g,a,b⟩
    exact ⟨spell g,(z.1 _ _).mpr (by rw [reach,a]),(z.2 _ _).mpr (by rw [reach,b])⟩

theorem maximal_common (z : Coordinates P k) {Y : Type} (f : Path → Y) :
    (Recovers (left P) f ∧ Recovers (right P) f) ↔ Recovers visibleAt f := by
  simp only [criterion]
  constructor
  · rintro ⟨l,h⟩ u v g
    obtain ⟨w,a,b⟩ := (pairing z u v).mpr g
    exact (l _ _ a).symm.trans (h _ _ b)
  · intro h
    exact ⟨fun u v a => h _ _ ((pairing z u v).mp ⟨v,a.symm,rfl⟩),
      fun u v b => h _ _ ((pairing z u v).mp ⟨u,rfl,b⟩)⟩

theorem common_iff {Y : Type} (f : Path → Y) (a : Recovers (left P) f)
    (b : Recovers (right P) f) (h : Rectangle P) : ∀ u v, f u = f v := by
  intro u v
  obtain ⟨w,p,q⟩ := h u v
  exact (criterion.mp a w u p).symm.trans (criterion.mp b w v q)

theorem blocks_two (z : Coordinates P k) (u : Path) :
    ∃ w, left P u ≠ left P w ∧ right P u ≠ right P w ∧
      ∀ v, visibleAt v = visibleAt u ↔
        (left P v = left P u ∨ left P v = left P w) ∧
        (right P v = right P u ∨ right P v = right P w) := by
  refine ⟨spell (neg (home u)),?_⟩
  simp only [Ne,z.1,z.2,visibleAt,reach]
  have h : ∀ k g, project k g ≠ project k (neg g) ∧
      ∀ a, Context.visible a = Context.visible g ↔
        project k a = project k g ∨ project k a = project k (neg g) := by decide +kernel
  exact ⟨(h _ _).1,(h _ _).1,fun v => by rw [← (h k _).2,← (h (!k) _).2,and_self]⟩

theorem genuine_gap (z : Coordinates P k) (b : Inside P) (d : Feet P) :
    ∃ u v, Obelisk.IsCell (P u) ∧ Obelisk.IsCell (P v) ∧ left P u < right P v ∧
      Obelisk.IsCell (Obelisk.ofPair (left P u) (right P v) ()) ∧ ¬ CanPair P u v := by
  obtain ⟨u,a,l⟩ := ((feet_iff _).mp d []).1
  obtain ⟨v,y,h⟩ := ((feet_iff _).mp d [0]).1
  have e := (maximal_common z visibleAt).mpr (criterion.mpr fun _ _ t => t)
  have ne : visibleAt u ≠ visibleAt v := by
    rw [criterion.mp e.1 _ _ a,criterion.mp e.1 _ _ y]; decide
  have strict : left P u ≠ left P v := fun p => ne (criterion.mp e.1 _ _ p)
  have x : left P u = right P u := a.trans l.symm
  have w : left P v = right P v := y.trans h.symm
  have give (i j) (s : left P i = right P i) (t : left P j = right P j)
      (q : left P i < left P j) (n : visibleAt i ≠ visibleAt j) :
      Obelisk.IsCell (P i) ∧ Obelisk.IsCell (P j) ∧ left P i < right P j ∧
      Obelisk.IsCell (Obelisk.ofPair (left P i) (right P j) ()) ∧ ¬CanPair P i j := by
    rw [(region b _).1,(region b _).1,Obelisk.isCell_ofPair_iff,pairing z]
    have := b i; have := b j; grind
  by_cases q : left P u < left P v
  · exact ⟨u,v,give _ _ x w q ne⟩
  · exact ⟨v,u,give _ _ w x (by grind) ne.symm⟩

#print axioms same_block
#print axioms pairing
#print axioms maximal_common
#print axioms common_iff
#print axioms blocks_two
#print axioms genuine_gap
end TwistStudy.Memory.React.Formation.Handoff.Meridian
