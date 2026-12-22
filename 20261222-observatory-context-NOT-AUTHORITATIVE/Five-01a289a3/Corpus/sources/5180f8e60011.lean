import FaceLoop

/-! Positive constructions for the unmarked test, missing cross pair
and width thresholds. The two comparison conditions are independent
of any orientation choice for a live pair. -/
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

theorem graph_cut (h : Shape P i) : Cut P := by
  intro u v
  rw [h,h,(Joint.append true (wired false) _ _).1,(Joint.append true (wired false) _ _).1]
  exact (by unfold Graph; decide +kernel : ∀ i g z, Graph i (gmul g z) → Graph i (gmul z g))
    i _ _

theorem graph_idle (h : Shape P i) : Diagonal P [] :=
  (h []).mpr ((by unfold Graph; decide : ∀ i, Graph i 0) i)

theorem model_gap (i : Fin 4) : ¬Rectangle (model i) := by
  intro p
  obtain ⟨w,l,k⟩ := p (spell 0) (spell 1)
  rw [(coord_model i).1,reach] at l
  rw [(coord_model i).2,reach] at k
  exact (by decide +kernel : ∀ g, project false g = project false 0 →
    project true g ≠ project true 1) _ l k

theorem model_feet (i : Fin 4) : Feet (model i) := by
  let w (g : E) := spell (emb i (toQ g))
  have hit (g) : left (model i) (w g) = depth g ∧ right (model i) (w g) = depth g := by
    have z : Diagonal (model i) (w g) := by
      rw [model_shape]; unfold Graph w; rw [reach,graphs.2]
    have eq : left (model i) (w g) = depth g := by
      unfold model w; rw [(coords _ _).1,reach,depth_eq]
      exact (by decide : ∀ i g, project false (emb i (toQ g)) = g) i g
    exact ⟨eq,(Eq.symm z).trans eq⟩
  apply (feet_iff _).mpr; intro u
  have x : left (model i) u = depth (project false (home u)) := congrFun (coords _ _).1 u
  have y : right (model i) u = depth (code i (home u)) := rfl
  rw [x,y]
  exact ⟨⟨_,hit _⟩,⟨_,hit _⟩⟩

theorem realizes (reg : m.Regular) (x : Point) (tab : Table A H) (i : Fin 4) :
    ∃ c e, Join m x A (model i) c e ∧ Marked (model i) c e ∧ Unmarked (model i) c e ∧
    FaithfulPoint m x (model i) ∧ Feet (model i) ∧ ¬Rectangle (model i) ∧
    FlatProduct (model i) ∧ OpenPair (model i) ∧ Levels (model i) 8 ∧ Interaction (model i) := by
  obtain ⟨c,e,j,_⟩ := model_join reg x tab i
  have g := model_shape i
  have l := (marked_iff (t := true) j tab).mpr ⟨graph_idle g,of_graph g⟩
  exact ⟨c,e,j,l,(unmarked_iff (t := true) j tab l).mpr (graph_cut g),
    exact_point (coord_model i) reg x,model_feet i,model_gap i,of_graph g,model_open i,
    levels i,model_interaction i⟩

#print axioms graph_cut
#print axioms graph_idle
#print axioms model_gap
#print axioms model_feet
#print axioms realizes
end TwistStudy.Memory.React.Formation.Handoff.Meridian
