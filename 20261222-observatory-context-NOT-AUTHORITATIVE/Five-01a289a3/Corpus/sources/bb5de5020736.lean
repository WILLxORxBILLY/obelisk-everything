import DepthOperation

/-! Fix the entire return machine, preparation, bulk decoration and both legal kits. If each field detects some order, no assumption about the image of the chart is needed to construct both competitors. -/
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


theorem responsive_data (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (p : FaithfulPoint m x P) (l : OrderTest (left P)) (y : OrderTest (right P)) :
    m.Regular ∧ Matches F twist ∧ Table A H ∧ ∃ k, Quotients c e k := by
  obtain ⟨t,tab⟩ := available F hf z₀ hz a a₀ l₀ ha
  obtain ⟨_,g⟩ := (realizations tab).1 c J.first
  obtain ⟨_,h⟩ := (realizations tab).1 e J.second
  have z := wide_faithful r p
  have u := shared r g J.radial (states J).1 ⟨[],l⟩
  have v := shared r h J.vertical (states J).2 ⟨[],y⟩
  have opt : Options m x A := by
    apply Classical.byContradiction; intro no
    exact incompatible J tab z (fun i j =>
      ⟨fun e => Classical.byContradiction fun n => no ⟨_,_,J.first,J.second,u,v,i,j,e,n⟩,
       fun e => Classical.byContradiction fun n => no ⟨_,_,J.second,J.first,v,u,i,j,e,n⟩⟩)
  obtain ⟨reg,w⟩ := (options_iff F hf z₀ hz a a₀ l₀ ha r).mp opt
  have T := ((end_iff F hf z₀ hz a a₀ l₀).2 A ha).2.1.mpr w
  obtain ⟨_,b⟩ := (realizations (t := true) T).1 c J.first
  obtain ⟨_,d⟩ := (realizations (t := true) T).1 e J.second
  obtain ⟨i,L⟩ := (Privilege.branch b (orders r b u)).mpr rfl
  obtain ⟨j,R⟩ := (Privilege.branch d (orders r d v)).mpr rfl
  have n : i ≠ j := fun s => incompatible J tab z (fun a b => by rw [L,R,s])
  have q := (by decide : ∀ i j : Bool, i ≠ j → j = !i) _ _ n
  subst j; exact ⟨reg,w,T,i,L,R⟩

def direct (k : Bool) := point (fun w => depth (project k (home w)))
  (fun w => depth (project (!k) (home w)))

theorem direct_coords (k : Bool) : Coordinates (direct k) k := by
  unfold Coordinates direct
  rw [(coords _ _).1,(coords _ _).2]
  exact ⟨fun u v => depth_eq _ _,fun u v => depth_eq _ _⟩

theorem direct_shape (k : Bool) : Shape (direct k) 0 := by
  intro u
  rw [Diagonal,direct,(coords _ _).1,(coords _ _).2,depth_eq]
  exact (by unfold Graph; decide +kernel : ∀ k g,
    project k g = project (!k) g ↔ Graph 0 g) _ _

theorem direct_feet (k : Bool) : Feet (direct k) := by
  have hit (a : E) : ∃ w, left (direct k) w = depth a ∧ right (direct k) w = depth a := by
    refine ⟨spell (Joint.sec a),?_⟩
    rw [direct,(coords _ _).1,(coords _ _).2,reach,depth_eq,depth_eq]
    exact (by decide +kernel : ∀ k a, project k (Joint.sec a) = a ∧ project (!k) (Joint.sec a) = a) _ _
  apply (feet_iff _).mpr
  intro w
  have l : left (direct k) w = depth (project k (home w)) := congrFun (coords _ _).1 w
  have h : right (direct k) w = depth (project (!k) (home w)) := rfl
  rw [l,h]; exact ⟨hit _,hit _⟩

theorem direct_gap (k : Bool) : ¬Rectangle (direct k) :=
  fun rect => (by decide : visibleAt [] ≠ visibleAt [0])
    ((pairing (direct_coords k) [] [0]).mp (rect [] [0]))

theorem direct_join (reg : m.Regular) (x : Point) (q : Quotients c e k)
    (a : Joint.Legal A c) (b : Joint.Legal A e) : Join m x A (direct k) c e := by
  have z := direct_coords k
  refine ⟨?_,fun u v => (exact_point z reg x u v).mpr,a,b,
    fun u v h => (z.1 _ _).mpr ((q.1 u v).mp h),
    fun u v h => (z.2 _ _).mpr ((q.2 u v).mp h)⟩
  unfold Inside direct; rw [(coords _ _).1,(coords _ _).2]
  exact fun _ => ⟨bounds _,bounds _⟩

#print axioms responsive_data
#print axioms direct_coords
#print axioms direct_shape
#print axioms direct_feet
#print axioms direct_gap
#print axioms direct_join
end TwistStudy.Memory.React.Formation.Handoff.Meridian
