import FaceRectangle

/-! The same sixteen-state control reads both decorated tables. One
kit takes the noncommutative quotient, the other takes the cyclic
coordinate. Their joint kernel is exactly the state equality. -/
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
local instance allW (p : W → Prop) [DecidablePred p] : Decidable (∀ x, p x) :=
  decidable_of_iff (∀ i j, p (i,j)) ⟨fun h x => h x.1 x.2, fun h i j => h (i,j)⟩

def lift4 (a : Fin 4) : E := ⟨a.val,by omega⟩
def lower (a : E) : E := ⟨a.val%4,by omega⟩
def secondW (w : W) := lift4 w.2
def sendB : Send := fun i => if i = 0 then 0 else 1

theorem val_eq (x : Point) (u v : Path) :
    Joint.actual machine x u = Joint.actual machine x v ↔ rv u = rv v := by
  constructor
  · intro h
    have l := congrArg Return.Control.pack (Rival.uniform_control _ _ _ h (0,0))
    rw [Rival.eval,Rival.eval,show Return.Control.pack (0,0) = WithoutRenaming.e from rfl,
      (WithoutRenaming.group.2 _).2.1,(WithoutRenaming.group.2 _).2.1] at l
    exact l
  · intro h
    have z : ∀ a b, Return.Control.unpack (Return.Control.pack (a,b)) = (a,b) := by decide
    have a : Return.Control.pack (Joint.actual machine x u) = Return.Control.pack (Joint.actual machine x v) := by
      rw [Rival.eval,Rival.eval,h]
    exact (z _ _).symm.trans ((congrArg Return.Control.unpack a).trans (z _ _))

theorem val_all (y : W) : ∃ w, rv w = y := by
  obtain ⟨w,h⟩ := onto (reusable Rival.uniform_control (0,0)) (0,0) (Return.Control.unpack y)
  have l := congrArg Return.Control.pack h
  unfold act at l
  rw [Rival.eval,show Return.Control.pack (0,0) = WithoutRenaming.e from rfl,(WithoutRenaming.group.2 _).2.1] at l
  exact ⟨w,l.trans ((by decide : ∀ v : W, Return.Control.pack (Return.Control.unpack v) = v) _)⟩

theorem val_mul (u v : Path) :
    rv (u++v) = WithoutRenaming.mul (rv u) (rv v) := by
  induction u with
  | nil => exact (WithoutRenaming.group.2 _).1.symm
  | cons i u h => rw [List.cons_append,Rival.value,h,Rival.value,WithoutRenaming.group.1]

theorem val_second (t : Bool) (w : Path) : secondW (rv w) = away t sendB w := by
  induction w with
  | nil => rfl
  | cons i w ih =>
    rw [Rival.value,away,← ih]
    exact (by decide +kernel : ∀ t i y, secondW (WithoutRenaming.mul (Rival.op i) y) =
      prod t (sendB i) (secondW y)) _ _ _

def sensors (t : Bool) (f g : E → E) :=
  point (fun w => depth (f (projectW t (rv w)))) (fun w => depth (g (secondW (rv w))))

theorem inside_sensors (t : Bool) (f g : E → E) : Inside (sensors t f g) := by
  unfold Inside sensors; rw [(coords _ _).1,(coords _ _).2]; exact fun _ => ⟨bounds _,bounds _⟩

theorem sensor_join (tab : Table A (prod t)) (x : Point) (f g : E → E) :
    ∃ c e, Join machine x A (sensors t f g) c e ∧
      ∀ y u v, Joint.actual machine y u = Joint.actual machine y v ↔
        Equivalent c u v ∧ Equivalent e u v := by
  obtain ⟨c,l,p⟩ := (realizations tab).2 (wired false)
  obtain ⟨e,k,q⟩ := (realizations tab).2 sendB
  refine ⟨c,e,⟨inside_sensors _ _ _,?_,l,k,?_,?_⟩,?_⟩
  · intro u v h; simp only [sensors,point]; rw [(val_eq x u v).mp h]
  · intro u v h; rw [sensors,(coords _ _).1,Rival.both,Rival.both,(p _ _).mp h]
  · intro u v h; rw [sensors,(coords _ _).2,val_second t,val_second t,(q _ _).mp h]
  · intro y u v
    rw [val_eq,p,q,← Rival.both,← Rival.both,← val_second,← val_second]
    exact (by decide +kernel : ∀ t a b, a = b ↔ projectW t a = projectW t b ∧
      secondW a = secondW b) t _ _

def grid (t : Bool) := sensors t lower id
def axis (t : Bool) (a : W) := lower (projectW t a)

theorem grid_coords (t : Bool) (u : Path) : left (grid t) u = depth (axis t (rv u)) ∧
    right (grid t) u = depth (secondW (rv u)) := by
  rw [grid,sensors,(coords _ _).1,(coords _ _).2]; exact ⟨rfl,rfl⟩

theorem grid_faithful (x : Point) (t : Bool) : FaithfulPoint machine x (grid t) := by
  intro u v
  rw [ext,(grid_coords t u).1,(grid_coords t v).1,(grid_coords t u).2,(grid_coords t v).2,
    depth_eq,depth_eq,val_eq]
  exact (by decide +kernel : ∀ t a b, axis t a = axis t b ∧
    secondW a = secondW b ↔ a = b) t _ _

#print axioms val_eq
#print axioms val_all
#print axioms val_mul
#print axioms val_second
#print axioms inside_sensors
#print axioms sensor_join
#print axioms grid_coords
#print axioms grid_faithful
end TwistStudy.Memory.React.Formation.Handoff.Meridian
