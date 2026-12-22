import FaceWall

/-! Realize every embedding with actual rational setpoint depths.
The ordered numerical levels are a chart choice. No claim identifies
a preferred order of the eight quaternion elements. -/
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

def depth (a : E) : Rat := ((a.val : Rat)+1)/8
theorem bounds : ∀ a, 0 < depth a ∧ depth a ≤ 1 := by decide +kernel
theorem depth_eq : ∀ a b, depth a = depth b ↔ a = b := by decide +kernel

def code (i : Fin 4) (g : G) := if g = emb i (pq g) then project false g else
  flip true (project false g)
def model (i : Fin 4) := point (fun w => depth (project false (home w)))
    (fun w => depth (code i (home w)))

theorem code_eq : ∀ i g h, code i g = code i h ↔ project true g = project true h := by
  decide +kernel

theorem coord_model (i : Fin 4) : Coordinates (model i) false := by
  unfold model Coordinates
  rw [(coords _ _).1,(coords _ _).2]
  exact ⟨fun u v => depth_eq _ _,fun u v => (depth_eq _ _).trans (code_eq _ _ _)⟩

theorem model_shape (i : Fin 4) : Shape (model i) i := by
  intro u
  unfold Diagonal model
  rw [(coords _ _).1,(coords _ _).2,depth_eq]
  exact (by unfold Graph; decide +kernel : ∀ i g, project false g = code i g ↔ Graph i g) i _

theorem model_inside (i : Fin 4) : Inside (model i) := by
  unfold Inside model
  rw [(coords _ _).1,(coords _ _).2]
  exact fun u => ⟨bounds _,bounds _⟩

theorem model_open (i : Fin 4) : OpenPair (model i) := by
  refine ⟨spell tt,?_⟩
  rw [model_shape,reach]
  exact (by unfold Graph; decide +kernel : ∀ i, ¬Graph i tt) i

theorem levels (i : Fin 4) : Levels (model i) 8 := by
  let L (a : E) := spell (emb i (toQ a))
  refine ⟨L,fun a => ?_,fun a b h => ?_⟩
  · rw [(region (model_inside i) _).2.2.1,model_shape]
    unfold Graph L; rw [reach,graphs.2]
  · have t := ((coord_model i).1 _ _).mp (((ext _ _ _).mp h).1)
    unfold L at t
    have q : ∀ i a, project false (emb i (toQ a)) = a := by decide +kernel
    rwa [reach,reach,q,q] at t

theorem model_interaction (i : Fin 4) : Interaction (model i) := by
  let L (a) := spell (emb i a)
  have h (a) : Diagonal (model i) (L a) := by
    rw [model_shape]; unfold Graph L; rw [reach,graphs.2]
  refine ⟨_,_,h 1,h 2,fun e => ?_⟩
  have q := ((coord_model i).1 _ _).mp ((ext _ _ _).mp e).1
  unfold L at q
  rw [(Joint.append true (wired false) _ _).1,(Joint.append true (wired false) _ _).1,
    reach,reach,graphs.1,graphs.1] at q
  clear e h L; revert q; revert i; decide +kernel

theorem model_join (reg : m.Regular) (x : Point) (T : Table A H) (i : Fin 4) :
    ∃ c e, Join m x A (model i) c e ∧ ExactArm c (left (model i)) ∧
      ExactArm e (right (model i)) := by
  obtain ⟨c,a,p⟩ := (realizations (t := true) T).2 (wired false)
  obtain ⟨e,b,q⟩ := (realizations (t := true) T).2 (wired true)
  have k := coord_model i
  have l : ExactArm c (left (model i)) :=
    fun u v => by rw [k.1,p,quaternion_words,quaternion_words]
  have j : ExactArm e (right (model i)) :=
    fun u v => by rw [k.2,q,quaternion_words,quaternion_words]; rfl
  exact ⟨c,e,⟨model_inside _,fun u v => (exact_point k reg x u v).mpr,a,b,
    fun u v => (l u v).mpr,fun u v => (j u v).mpr⟩,l,j⟩

theorem level_le {a b : Nat} (p : Levels P a) (l : b ≤ a) : Levels P b := by
  obtain ⟨F,g,t⟩ := p
  exact ⟨fun i => F (Fin.castLE l i),fun i => g _,fun _ _ z =>
    Fin.ext (congrArg (Fin.val (n := a)) (t _ _ z))⟩

#print axioms bounds
#print axioms depth_eq
#print axioms code_eq
#print axioms coord_model
#print axioms model_shape
#print axioms model_inside
#print axioms model_open
#print axioms levels
#print axioms model_interaction
#print axioms model_join
#print axioms level_le
end TwistStudy.Memory.React.Formation.Handoff.Meridian
