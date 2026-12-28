import FaceProduct

/-! Compare the two readings without identifying their yes and no
values. Even the one-way recovery test on actual closed probes is
enough. Keep the opposite control at the same machine and decoration. -/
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
open ObeliskV6.Bridges.QuaternionBoundaries (emb)
variable {k : Bool} {i : Fin 4}

def ReadsPort (P : Chart) (d : Wiring) :=
  Recovers (fun w => Shut (expand d w)) (EqualFeet P)

theorem port_cut {d : Wiring} (h : ReadsPort P d) : Cut P := by
  intro u v a
  have l : Shut (expand d (u++v)) = Shut (expand d (v++u)) := by
    apply propext
    rw [Memory.closure,Memory.closure,compiled,compiled,(Joint.append _ _ _ _).2,
      (Joint.append _ _ _ _).2]
    exact (by decide +kernel : ∀ a b, yes (D a b) = true ↔ yes (D b a) = true) _ _
  exact (together _ _).mp (Eq.mp (criterion.mp h _ _ l) ((together _ _).mpr a))

theorem read_selection {d : Wiring} (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (p : FaithfulPoint m x P) (l : Feet P ∨ Levels P 3) (k : ReadsPort P d) :
    Excludes m ∧ Matches F twist ∧ (∀ s b d, Descends (moves m) x s b d) := by
  obtain ⟨_,tab⟩ := available F hf z₀ hz a a₀ l₀ ha
  obtain ⟨reg,w⟩ := (options_iff F hf z₀ hz a a₀ l₀ ha r).mp
    (by_cut r J tab p (port_cut k) l)
  exact ⟨(excludes_iff r).mpr reg,w,fun s b d => (key_results r s b d).2.2.1.mpr reg⟩

theorem port_iff (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) :
    (∃ P c e d, Join m x A P c e ∧ FaithfulPoint m x P ∧ Feet P ∧ ReadsPort P d) ↔
      Excludes m ∧ Matches F twist := by
  constructor
  · rintro ⟨_,_,_,_,j,p,l,k⟩
    obtain ⟨g,w,_⟩ := read_selection hf hz a ha r j p (.inl l) k
    exact ⟨g,w⟩
  · rintro ⟨g,w⟩
    have t := ((end_iff F hf z₀ hz a a₀ l₀).2 A ha).2.1.mpr w
    obtain ⟨_,_,j,_,_,p,l,_⟩ := realizes ((excludes_iff r).mp g) x t 0
    refine ⟨_,_,_,wires 0,j,p,l,criterion.mpr (fun u v eq => ?_)⟩
    exact (propext (shape_seam (model_shape 0) u)).trans
      (eq.trans (propext (shape_seam (model_shape 0) v)).symm)

theorem same_port {d : Wiring} (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (p : FaithfulPoint m x P) (l : Feet P ∨ Levels P 3) (h : SameSeam P d) :
    Excludes m ∧ Table A H ∧ Matches F twist ∧ Changes F z₀ a₀ ∧
    ¬Active false (labels d) ∧ FlatProduct P ∧ Marked P c e ∧ Unmarked P c e := by
  obtain ⟨g,t,k,y,q⟩ := seam_selection hf hz a ha r J p l h
  have b := seam_product (t := true) r J t p h q
  have m := (marked_iff (t := true) J t).mpr ⟨(relation h _).mpr rfl,b⟩
  exact ⟨g,t,k,y,q,b,m,(unmarked_iff (t := true) J t m).mpr (seam_cut h)⟩

open Return.Control in
theorem countermodels (x : Point) :
    Reuse machine x ∧ (∀ y, Reach (moves machine) y (twin y)) ∧
    ∃ A B c e c' e', Decorates zero tt 0 0 A ∧ Decorates twist tt 0 0 B ∧
      Table A D ∧ Table B H ∧ Join machine x A (grid false) c e ∧
      Join machine x B (grid true) c' e' ∧ Both machine c e ∧ Both machine c' e' ∧
      FaithfulPoint machine x (grid false) ∧ FaithfulPoint machine x (grid true) ∧
      Feet (grid false) ∧ Feet (grid true) ∧ Levels (grid true) 4 ∧
      Marked (grid true) c' e' ∧ ¬Unmarked (grid true) c' e' ∧
      (∀ d, ¬ ReadsPort (grid true) d) ∧ ¬ HasLevels machine x B 5 := by
  obtain ⟨a,b,_,_,g,h,d,t,_⟩ := wired_kits
  obtain ⟨c,e,j,l,p,u,_⟩ := silent_chart (t := false) d x
  obtain ⟨c',e',k,q,z,w,n,_,marked,no,reach⟩ := silent_chart (t := true) t x
  have r := reusable Rival.uniform_control x
  have y := (equivalences TwistStudy.controls.2.1
    (by unfold Central; decide) (by decide) h r).2.2.2 5 (by decide) (by decide)
  exact ⟨r,reach,a,b,c,e,c',e',g,h,d,t,j,k,l,q,p,z,u,w,n,marked.mpr rfl,no,
    fun _ f => cut_fails true (port_cut f),fun e =>
      ((y.mp e).1 ((x,0),false)) (reach _)⟩

#print axioms port_cut
#print axioms read_selection
#print axioms port_iff
#print axioms same_port
#print axioms countermodels
end TwistStudy.Memory.React.Formation.Handoff.Meridian
