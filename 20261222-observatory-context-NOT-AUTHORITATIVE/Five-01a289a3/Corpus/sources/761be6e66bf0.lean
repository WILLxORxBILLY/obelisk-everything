import AxisFreedom

/-! Recovering one arm from its responses. Within a visible class faithfulness separates the two signs, so either depth alone detects the order of any two words. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
set_option synthInstance.maxSize 4096
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j l : Key} {b : Bool} {u v w r : Path} {f : Depth}
variable {L R : Path → Path}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}
def axis (j : Key) := Context.visible (mark j)
def onLine (j : Key) (v : Fin 4) := v = 0 ∨ v = axis j
def sideBit (j : Key) (w : Path) := Two.chi (visibleAt w) (axis j)
def output (k : Bool) (w : Path) := project k (home w)
def changes (f : Depth) (u v : Path) := decide (f (u++v) ≠ f (v++u))

structure Reads (k : Bool) (f : Depth) : Prop where
  via : ∀ u v, output k u = output k v → f u = f v
  sign : ∀ u v, visibleAt u = visibleAt v → f u = f v → output k u = output k v

theorem vis_value (k : Bool) (u : Path) : Two.vis (output k u) = visibleAt u :=
  (by decide : ∀ k g, Two.vis (project k g) = Context.visible g) _ _

theorem vis_of_output (h : output k u = output k v) : visibleAt u = visibleAt v := by
  rw [← vis_value k u,← vis_value k v,h]

theorem reads (reg : m.Regular) (J : Join m x A P c e) (q : Quotients c e k)
    (p : FaithfulPoint m x P) : Reads k (left P) ∧ Reads (!k) (right P) := by
  have l u v (h : output k u = output k v) := J.radial u v ((q.1 _ _).mpr h)
  have y u v (h : output (!k) u = output (!k) v) := J.vertical u v ((q.2 _ _).mpr h)
  have eq u v := (p u v).trans (Joint.same m (m.regular_iff.mpr reg) x u v)
  refine ⟨⟨l,?_⟩,⟨y,?_⟩⟩
  · intro u v a t
    obtain ⟨g,m,n⟩ := (same_block k (home u) (home v)).mpr a
    have b := (eq (spell g) v).mp ((ext _ _ _).mpr ⟨(l _ _ (by unfold output; rwa [reach])).trans t,
      y _ _ (by unfold output; rwa [reach])⟩)
    rw [reach] at b; subst g; exact m.symm
  · intro u v a t
    obtain ⟨g,m,n⟩ := (same_block k (home u) (home v)).mpr a
    have b := (eq (spell g) u).mp ((ext _ _ _).mpr ⟨l _ _ (by unfold output; rwa [reach]),
      (y _ _ (by unfold output; rwa [reach])).trans t.symm⟩)
    rw [reach] at b; subst g; exact n

theorem order_response (h : Reads k f) (u v : Path) :
    changes f u v = Two.chi (visibleAt v) (visibleAt u) := by
  have p : visibleAt (u++v) = visibleAt (v++u) := by
    rw [visibleAt,visibleAt,(Joint.append true (wired false) _ _).1,
        (Joint.append true (wired false) _ _).1]
    exact (by decide +kernel : ∀ g l, Context.visible (gmul g l) = Context.visible (gmul l g)) _ _
  have a : f (u++v) = f (v++u) ↔ output k (u++v) = output k (v++u) :=
    ⟨h.sign _ _ p,h.via _ _⟩
  unfold changes
  apply Bool.eq_iff_iff.mpr
  rw [decide_eq_true_eq,Ne,a]
  unfold output visibleAt
  rw [(Joint.append true (wired false) _ _).1,(Joint.append true (wired false) _ _).1]
  exact (by decide +kernel : ∀ k g l, ¬project k (gmul g l) = project k (gmul l g) ↔
    Two.chi (Context.visible l) (Context.visible g) = true) _ _ _

theorem line_test (j : Key) (v : Fin 4) : Two.chi v (axis j) = false ↔ onLine j v := by
  revert j v; unfold onLine; decide

theorem read_line (h : Reads k f) (a : visibleAt u = axis j) :
    changes f u = sideBit j := by
  funext w; rw [order_response h,a]; rfl

#print axioms vis_value
#print axioms vis_of_output
#print axioms reads
#print axioms order_response
#print axioms line_test
#print axioms read_line
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference
