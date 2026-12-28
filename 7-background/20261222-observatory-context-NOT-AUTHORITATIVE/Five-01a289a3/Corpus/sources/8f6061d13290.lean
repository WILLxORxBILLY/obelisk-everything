import FaceGrid

/-! In particular the quaternion table has a marked four-level
realization with every persistent state visible and both projections
attained. Moving the cut in AB destroys equality of the setpoints. -/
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

def mixGrid (t : Bool) (a b : Fin 4) : W :=
  (a + (if t ∧ 2 ≤ b.val then 2 else 0),b)

theorem all_grid (t : Bool) (a b : Fin 4) : ∃ w,
    left (grid t) w = depth (lift4 a) ∧ right (grid t) w = depth (lift4 b) := by
  obtain ⟨w,h⟩ := val_all (mixGrid t a b)
  refine ⟨w,?_⟩
  rw [(grid_coords t w).1,(grid_coords t w).2,h,depth_eq,depth_eq]
  exact (by decide +kernel : ∀ t a b, axis t (mixGrid t a b) = lift4 a ∧
    secondW (mixGrid t a b) = lift4 b) _ _ _

theorem grid_range (t : Bool) (w : Path) : ∃ a b,
    left (grid t) w = depth (lift4 a) ∧ right (grid t) w = depth (lift4 b) := by
  refine ⟨⟨(projectW t (rv w)).val%4,by omega⟩,(rv w).2,?_⟩
  exact grid_coords _ _

theorem whole_grid (t : Bool) : Feet (grid t) ∧ Rectangle (grid t) ∧ Levels (grid t) 4 ∧
    ¬Levels (grid t) 5 ∧ OpenPair (grid t) := by
  have d (a b : Fin 4) : depth (lift4 a) = depth (lift4 b) → a = b := fun h =>
    Fin.ext (congrArg (Fin.val (n := 8)) ((depth_eq _ _).mp h))
  have j i := Classical.choose_spec (all_grid t i i)
  refine ⟨(feet_iff _).mpr ?_,?_,⟨fun i => Classical.choose (all_grid t i i),?_,?_⟩,?_,?_⟩
  · intro u
    obtain ⟨a,b,l,k⟩ := grid_range t u
    rw [l,k]; exact ⟨all_grid t a a,all_grid t b b⟩
  · intro u v
    obtain ⟨a,_,l,_⟩ := grid_range t u
    obtain ⟨_,b,_,k⟩ := grid_range t v
    rw [l,k]; exact all_grid t a b
  · intro i
    exact (region (inside_sensors _ _ _) _).2.2.1.mpr ((j i).1.trans (j i).2.symm)
  · intro a b e; exact d a b ((j a).1.symm.trans (((ext _ _ _).mp e).1.trans (j b).1))
  · intro h; apply (by decide : ¬5 ≤ 4)
    apply width (wide_levels (show Inside (grid t) from inside_sensors _ _ _) h).2 (fun w => (rv w).2)
    intro u v eq
    rw [(grid_coords t u).2,(grid_coords t v).2,secondW,secondW,eq]
  · obtain ⟨u,l,k⟩ := all_grid t 0 1
    exact ⟨u,fun h => (by decide : (0 : Fin 4) ≠ 1) (d _ _ (l.symm.trans (Eq.trans h k)))⟩

theorem diagonal_grid (t : Bool) (w : Path) :
    Diagonal (grid t) w ↔ axis t (rv w) = secondW (rv w) := by
  rw [Diagonal,(grid_coords t w).1,(grid_coords t w).2,depth_eq]

theorem cut_fails (t : Bool) : ¬Cut (grid t) := by
  intro h
  have k := h [0] [1] ((diagonal_grid _ _).mpr (by cases t <;> decide))
  rw [diagonal_grid] at k
  cases t <;> revert k <;> decide

theorem product_grid (t : Bool) : FlatProduct (grid t) ↔ t = true := by
  cases t
  · refine ⟨fun h => ?_,fun e => by cases e⟩
    have l : Diagonal (grid false) [2] := (diagonal_grid _ _).mpr rfl
    have k := (diagonal_grid _ _).mp (h _ _ l l)
    revert k; decide
  · refine ⟨fun _ => rfl,fun _ u v l k => ?_⟩
    rw [diagonal_grid,val_mul]
    exact (by decide +kernel : ∀ a b, axis true a = secondW a → axis true b = secondW b →
      axis true (WithoutRenaming.mul a b) = secondW (WithoutRenaming.mul a b))
        _ _ ((diagonal_grid _ _).mp l) ((diagonal_grid _ _).mp k)

def Both (m : Return.Machine) (c e : Kit) :=
  ∀ y u v, Joint.actual m y u = Joint.actual m y v ↔ Equivalent c u v ∧ Equivalent e u v

theorem silent_chart (tab : Table A (prod t)) (x : Point) :
    ∃ c e, Join machine x A (grid t) c e ∧ Both machine c e ∧ FaithfulPoint machine x (grid t) ∧
      Feet (grid t) ∧ Levels (grid t) 4 ∧ OpenPair (grid t) ∧ (Marked (grid t) c e ↔ t = true) ∧
      ¬Unmarked (grid t) c e ∧ ∀ y, Reach (moves machine) y (twin y) := by
  obtain ⟨c,e,j,q⟩ := sensor_join tab x lower id
  obtain ⟨d,_,l,_,o⟩ := whole_grid t
  refine ⟨c,e,j,q,grid_faithful x t,d,l,o,?_,fun h => cut_fails t (recut h),
    fun y => (silent_swap (reusable Rival.uniform_control x) y).mpr failure.2⟩
  have idle : Diagonal (grid t) [] := (diagonal_grid _ _).mpr (by cases t <;> rfl)
  rw [marked_iff (show Join machine x A (grid t) c e from j) tab,and_iff_right idle,product_grid]

#print axioms all_grid
#print axioms grid_range
#print axioms whole_grid
#print axioms diagonal_grid
#print axioms cut_fails
#print axioms product_grid
#print axioms silent_chart
end TwistStudy.Memory.React.Formation.Handoff.Meridian
