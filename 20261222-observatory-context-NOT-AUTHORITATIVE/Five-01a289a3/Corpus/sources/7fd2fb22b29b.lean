import FaceRival

/-! Two levels are possible even when the setpoint equality has a
closed, unmarked fusion realization. This chart is lossy. All three
repeats and an order comparison are retained. -/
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

def xsmall (a : E) : E := if a.val < 4 then a else if a.val < 6 then 1 else 3
def ysmall (b : E) : E := if b = 2 then 2 else 0
def smallChart := sensors false xsmall ysmall
def sameSmall (y : W) := xsmall (projectW false y) = ysmall (secondW y)

theorem diagonal_small (w : Path) : Diagonal smallChart w ↔ sameSmall (rv w) := by
  rw [Diagonal,smallChart,sensors,(coords _ _).1,(coords _ _).2,depth_eq]; rfl

theorem small_closed : FlatProduct smallChart ∧ Cut smallChart := by
  constructor
  · intro u v l k; rw [diagonal_small,val_mul]
    exact (by unfold sameSmall; decide +kernel : ∀ a b, sameSmall a → sameSmall b →
      sameSmall (WithoutRenaming.mul a b)) _ _ ((diagonal_small _).mp l) ((diagonal_small _).mp k)
  · intro u v; rw [diagonal_small,diagonal_small,val_mul,val_mul]
    exact (by unfold sameSmall; decide +kernel : ∀ a b, sameSmall (WithoutRenaming.mul a b) →
      sameSmall (WithoutRenaming.mul b a)) _ _

theorem small_test : OrderTest smallChart ∧ Keeps smallChart ∧ Levels smallChart 2 ∧
    OpenPair smallChart := by
  have inside : Inside smallChart := inside_sensors _ _ _
  let L (i : Fin 2) : Path := if i = 0 then [] else [0,0,1,1]
  refine ⟨⟨[0],[1],?_⟩,?_,⟨L,?_,?_⟩,⟨[0],?_⟩⟩
  · rw [Ne,ext,smallChart,sensors,(coords _ _).1,(coords _ _).2]; decide +kernel
  · simp only [Keeps,Ne,ext,smallChart,sensors,(coords _ _).1,(coords _ _).2]
    decide +kernel
  · intro i; rw [(region inside _).2.2.1,diagonal_small]
    unfold sameSmall L; revert i; decide +kernel
  · simp only [ext,smallChart,sensors,(coords _ _).1,(coords _ _).2]
    unfold L; decide +kernel
  · rw [diagonal_small]; unfold sameSmall; decide

theorem two_possible (tab : Table A D) (x : Point) :
    ∃ c e, Join machine x A smallChart c e ∧ Both machine c e ∧
      Marked smallChart c e ∧ Unmarked smallChart c e ∧ ¬ Levels smallChart 3 ∧
      ¬FaithfulPoint machine x smallChart ∧ ∀ y, Reach (moves machine) y (twin y) := by
  obtain ⟨c,e,j,q⟩ := sensor_join (t := false) tab x xsmall ysmall
  have J : Join machine x A smallChart c e := j
  have r := reusable Rival.uniform_control x
  have l := (marked_iff (t := false) J tab).mpr
    ⟨(diagonal_small _).mpr rfl,small_closed.1⟩
  have no : ¬FaithfulPoint machine x smallChart := by
    intro y
    have eq : smallChart [1] = smallChart [0] := by
      rw [ext,smallChart,sensors,(coords _ _).1,(coords _ _).2]; decide +kernel
    have h := (val_eq _ _ _).mp ((y _ _).mp eq)
    revert h; decide
  exact ⟨c,e,J,q,l,(unmarked_iff (t := false) J tab l).mpr small_closed.2,
    fewer_three J.bounds (narrow r J tab small_closed.1 small_test.1 small_test.2.1),
    no,fun y => (silent_swap r y).mpr failure.2⟩

#print axioms diagonal_small
#print axioms small_closed
#print axioms small_test
#print axioms two_possible
end TwistStudy.Memory.React.Formation.Handoff.Meridian
