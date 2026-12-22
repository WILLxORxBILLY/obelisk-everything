import DepthCriterion

/-! Full square charts on exactly the two quaternion quotients. Each reading keeps the central sign and a binary partition of the four visible classes. The two partitions cross. -/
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


def Good (r : E) := r ≠ 0 ∧ r ≠ 2
def sgn (a : E) := a.val / 2 % 2
def rowCode (r a : E) : Fin 4 :=
  let j := if Two.vis a = Two.vis r then sgn r else 0
  let b := if Two.vis a = 0 ∨ Two.vis a = Two.vis r then 0 else 2
  ⟨((sgn a + j) % 2 + b) % 4,by omega⟩
def colCode (r a : E) : Fin 4 :=
  let i := if Two.vis r = 1 then 2 else 1
  let b := if Two.vis a = 0 ∨ Two.vis a = i then 0 else 2
  ⟨(sgn a + b) % 4,by omega⟩
def rowAt (k : Bool) (r : E) (g : G) := rowCode r (project k g)
def colAt (k : Bool) (r : E) (g : G) := colCode r (project (!k) g)
def level4 (a : Fin 4) := depth (lift4 a)
def squareChart (k : Bool) (r : E) := point (fun w => level4 (rowAt k r (home w)))
  (fun w => level4 (colAt k r (home w)))

variable {r : E}

theorem row_zero (b : Good r) (a : E) : rowCode r a = rowCode r 0 ↔ a = 0 ∨ a = r := by
  unfold Good at b; revert r a; decide +kernel

theorem full_square (k : Bool) (b : Good r) (i j : Fin 4) :
    ∃ g, rowAt k r g = i ∧ colAt k r g = j := by
  unfold Good at b; revert k r i j; decide +kernel

theorem unique_square (k : Bool) (b : Good r) (g h : G) :
    rowAt k r g = rowAt k r h ∧ colAt k r g = colAt k r h ↔ g = h := by
  unfold Good at b; revert k r g h; decide +kernel

theorem equal4 (i j : Fin 4) : level4 i = level4 j ↔ i = j := by
  unfold level4; rw [depth_eq]; revert i j; decide

theorem square_coords (k : Bool) (r : E) (w : Path) :
    left (squareChart k r) w = level4 (rowAt k r (home w)) ∧
      right (squareChart k r) w = level4 (colAt k r (home w)) :=
  ⟨congrFun (coords _ _).1 w,rfl⟩

theorem exact_square (reg : m.Regular) (x : Point) (k : Bool) (b : Good r) :
    FaithfulPoint m x (squareChart k r) := by
  intro u v
  rw [ext,squareChart,(coords _ _).1,(coords _ _).2,Joint.same m (m.regular_iff.mpr reg)]
  simp only [equal4,unique_square k b]

theorem square_join (reg : m.Regular) (x : Point) (q : Quotients c e k)
    (a : Joint.Legal A c) (y : Joint.Legal A e) (b : Good r) : Join m x A (squareChart k r) c e := by
  refine ⟨?_,fun _ _ => (exact_square reg x k b _ _).mpr,a,y,?_,?_⟩
  · unfold Inside squareChart; rw [(coords _ _).1,(coords _ _).2]
    exact fun u => ⟨bounds _,bounds _⟩
  · intro u v h
    rw [(square_coords _ _ _).1,(square_coords _ _ _).1,rowAt,rowAt,(q.1 u v).mp h]
  · intro u v h
    rw [(square_coords _ _ _).2,(square_coords _ _ _).2,colAt,colAt,(q.2 u v).mp h]

#print axioms row_zero
#print axioms full_square
#print axioms unique_square
#print axioms equal4
#print axioms square_coords
#print axioms exact_square
#print axioms square_join
end TwistStudy.Memory.React.Formation.Handoff.Meridian
