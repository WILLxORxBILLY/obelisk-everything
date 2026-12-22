import FacePositive

/-! Keep the whole state but stop requiring every projected foot to
occur. The two-level obstruction then survives unmarked closure even
with injective joint data. The diagonal is the central pair
(0,0), (2,2) of the control group. -/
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
open Return.Control
open Privilege.Rival (projectW)
local notation "rv" => Privilege.Rival.value
attribute [local instance] allW

def sparseY (b : E) : E := if b = 1 then 4 else if b = 3 then 5 else b
def sparse := sensors false lower sparseY
def centrePair (y : W) := y = (0,0) ∨ y = (2,2)

theorem sparse_diag (w : Path) : Diagonal sparse w ↔ centrePair (rv w) := by
  rw [Diagonal,sparse,sensors,(coords _ _).1,(coords _ _).2,depth_eq]
  exact (by unfold centrePair; decide : ∀ a, lower (projectW false a) = sparseY (secondW a)
    ↔ centrePair a) _

theorem sparse_faithful (x : Point) : FaithfulPoint machine x sparse := by
  intro u v
  rw [ext,sparse,sensors,(coords _ _).1,(coords _ _).2,depth_eq,depth_eq,val_eq]
  exact (by decide +kernel : ∀ a b, lower (projectW false a) = lower (projectW false b) ∧
    sparseY (secondW a) = sparseY (secondW b) ↔ a = b) _ _

theorem sparse_closed : FlatProduct sparse ∧ Cut sparse := by
  constructor
  · intro u v l k; rw [sparse_diag,val_mul]
    exact (by unfold centrePair; decide +kernel : ∀ a b, centrePair a → centrePair b →
      centrePair (WithoutRenaming.mul a b)) _ _ ((sparse_diag _).mp l) ((sparse_diag _).mp k)
  · intro u v; rw [sparse_diag,sparse_diag,val_mul,val_mul]
    exact (by unfold centrePair; decide +kernel : ∀ a b, centrePair (WithoutRenaming.mul a b) →
      centrePair (WithoutRenaming.mul b a)) _ _

theorem sparse_levels : Levels sparse 2 ∧ OpenPair sparse := by
  let L (i : Fin 2) : Path := if i = 0 then [] else [0,0,1,1]
  have inside : Inside sparse := inside_sensors _ _ _
  refine ⟨⟨L,?_,?_⟩,⟨[0],?_⟩⟩
  · intro i; rw [(region inside _).2.2.1,sparse_diag]
    unfold centrePair L; revert i; decide +kernel
  · intro i j e
    have h := (val_eq _ _ _).mp ((sparse_faithful (0,0) _ _).mp e)
    clear e; unfold L at h; revert h; revert i j; decide +kernel
  · rw [sparse_diag]; unfold centrePair; decide

theorem two_faithful (tab : Table A D) (x : Point) :
    ∃ c e, Join machine x A sparse c e ∧ Both machine c e ∧
      Marked sparse c e ∧ Unmarked sparse c e ∧ ¬ Levels sparse 3 ∧ ¬Feet sparse ∧
      FaithfulPoint machine x sparse ∧ ∀ y, Reach (moves machine) y (twin y) := by
  obtain ⟨c,e,j,q⟩ := sensor_join (t := false) tab x lower sparseY
  have J : Join machine x A sparse c e := j
  have r := reusable Rival.uniform_control x
  have l := (marked_iff (t := false) J tab).mpr
    ⟨(sparse_diag _).mpr (.inl rfl),sparse_closed.1⟩
  have p := sparse_faithful x
  have k := narrow r J tab sparse_closed.1 (test_of_faithful p) (kept p)
  exact ⟨c,e,J,q,l,(unmarked_iff (t := false) J tab l).mpr sparse_closed.2,
    fewer_three J.bounds k,fun d => fewer_sixteen k d (wide_faithful r p),
    p,fun y => (silent_swap r y).mpr failure.2⟩

#print axioms sparse_diag
#print axioms sparse_faithful
#print axioms sparse_closed
#print axioms sparse_levels
#print axioms two_faithful
end TwistStudy.Memory.React.Formation.Handoff.Meridian
