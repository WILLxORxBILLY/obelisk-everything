import DepthRival

/-! Two arbitrary comparisons of initial-depth status on one responsive field can both succeed in a full square. Their words have no length bound. -/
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


variable {r : E}

theorem spare_axis (u v w z : Path) : ∃ r, Good r ∧
    Two.vis r ≠ visibleAt (u++v) ∧ Two.vis r ≠ visibleAt (w++z) := by
  have sel : ∀ a b : Fin 4, ∃ r : E, (r ≠ 0 ∧ r ≠ 2) ∧ Two.vis r ≠ a ∧ Two.vis r ≠ b := by
    decide +kernel
  exact sel _ _

theorem skips (k : Bool) (b : Good r) (u v : Path) (n : Two.vis r ≠ visibleAt (u++v)) :
    CheckAt (left (squareChart k r)) u v := by
  have swap (g h : G) : Context.visible (gmul g h) = Context.visible (gmul h g) := by
    revert g h; decide +kernel
  have vis (g : G) : Two.vis (project k g) = Context.visible g := by revert k g; decide +kernel
  have eq (g h : G) : project k (gmul g h) = 0 ↔ project k (gmul h g) = 0 := by
    revert k g h; decide +kernel
  have idle (w : Path) (t : Two.vis r ≠ visibleAt w) :
      left (squareChart k r) w = left (squareChart k r) [] ↔ project k (home w) = 0 := by
    rw [(square_coords _ _ _).1,(square_coords _ _ _).1,equal4,rowAt,rowAt,
      show project k (home []) = 0 by cases k <;> rfl,row_zero b]
    exact or_iff_left (fun h => t (by rw [← h,vis]; rfl))
  have same : visibleAt (u++v) = visibleAt (v++u) := by
    rw [visibleAt,visibleAt,(Joint.append true (wired k) _ _).1,
      (Joint.append true (wired k) _ _).1,swap]
  rw [CheckAt,idle _ n,idle _ (by rwa [← same]),(Joint.append true (wired k) _ _).1,
    (Joint.append true (wired k) _ _).1,eq]

theorem two_insufficient (reg : m.Regular) (x : Point) (tab : Table A H) (q : Quotients c e k)
    (a : Joint.Legal A c) (y : Joint.Legal A e) (u v w z : Path) :
    ∃ P, FullRival m x A c e P ∧ CheckAt (left P) u v ∧ CheckAt (left P) w z := by
  obtain ⟨r,b,l,h⟩ := spare_axis u v w z
  exact ⟨_,rival reg x tab q a y b,skips k b _ _ l,skips k b _ _ h⟩

theorem trivial_check (f : Depth) (u v : Path) (h : (u ++ v).length ≤ 1) :
    CheckAt f u v := by
  cases u <;> cases v <;> simp [CheckAt] at *

theorem missed (reuse : Reuse m x) (tab : Table A (prod t))
    (h : FullRival m x A c e P) : ¬ThreeChecks (left P) ∧ ¬ThreeChecks (right P) := by
  obtain ⟨j,_,p,d,rect,_,l,y,_⟩ := h
  exact ⟨fun a => from_three reuse j tab p d (.inl ⟨l,a⟩) rect,
    fun a => from_three reuse j tab p d (.inr ⟨y,a⟩) rect⟩

#print axioms spare_axis
#print axioms skips
#print axioms two_insufficient
#print axioms trivial_check
#print axioms missed
end TwistStudy.Memory.React.Formation.Handoff.Meridian
