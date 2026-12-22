import RefRepair

/-! The weakest local test considered here asks for one attained value on either arm where the arm can decide a single order question. The tested word must itself be a noncentral coincidence. -/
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
def Settled (f : Depth) (g : Path → Bool) := ∃ u, ∀ v, f v = f u → g v = g u
def Predicts (f : Depth) := ∃ u, ∀ v, f v = f u → nextRecord f v = nextRecord f u

def OneDepth (P : Chart) := ∃ f, (f = left P ∨ f = right P) ∧ Predicts f
def OneOrder (P : Chart) := ∃ f u, (f = left P ∨ f = right P) ∧
  EqualFeet P u ∧ visibleAt u ≠ 0 ∧ Settled f (changes f u)

theorem graph_local (shape : Shape P i) (C : Coordinates P k) (D : Data P k) :
    OneDepth P ∧ OneOrder P := by
  obtain ⟨a,d,v⟩ := all_axes shape 0
  have s : ∀ u w, left P u = left P w → nextRecord (left P) u = nextRecord (left P) w :=
    fun u w t => (step_equiv D.first u w).mpr ((C.1 u w).mp t)
  refine ⟨⟨_,.inl rfl,[],fun w t => s _ _ t⟩,left P,a,.inl rfl,d,?_,[],?_⟩
  · rw [v]; decide
  · intro w t
    rw [order_response D.first,order_response D.first,
      vis_of_output (k := k) ((C.1 w []).mp t)]

theorem band_local (D : Data P k) (B : Band P j b) (h : FeetAt P L R)
    (rect : Rectangle P) : ¬OneDepth P ∧ ¬OneOrder P := by
  obtain ⟨s,t,n,m,_,fold⟩ := grid_rank D h B rect
  have both (f : Depth) (a : f = left P ∨ f = right P) (w) :
      ∃ v, f v = f w ∧ sideBit j v ≠ sideBit j w ∧ nextRecord f v ≠ nextRecord f w := by
    rcases a with rfl|rfl
    · exact everywhere D (legs h).1 D.first B n (fun u => (fold u).1) _
    · exact everywhere D (legs h).2 D.second B m (fun u => (fold u).2) _
  constructor
  · rintro ⟨f,a,w,p⟩
    obtain ⟨v,e,_,d⟩ := both f a w
    exact d (p v e)
  · rintro ⟨f,u,a,g,z,w,p⟩
    have v : visibleAt u = axis j := by
      rcases (B _).mp ((together P _).mp g) with x|x
      · exact False.elim (z x.1)
      · exact x.1
    have e : changes f u = sideBit j := by
      rcases a with rfl|rfl
      · exact read_line D.first v
      · exact read_line D.second v
    obtain ⟨l,t,d,_⟩ := both f a w
    rw [e] at p
    exact d (p l t)

theorem local_iff (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (u : Candidate m x A c e P) :
    (OneReference P c e ↔ OneOrder P) ∧ (OneReference P c e ↔ OneDepth P) := by
  obtain ⟨reg,_,T,k,q,_,eq,_,_,grid⟩ := axis_criterion hf hz a ha r u
  obtain ⟨J,p,d,cl,_,_,um,_⟩ := u
  have iff := eq.symm.trans grid
  rcases six_or_four hf hz a ha r J p d cl (recut um) with
    ⟨rect,_,j,b,B,_⟩|⟨gap,_,_,i,g⟩
  · obtain ⟨L,R,h⟩ := selections d
    have no : ¬OneReference P c e := fun y => iff.mp y rect
    have bad := band_local (observed reg J q p) B h rect
    exact ⟨iff_of_false no bad.2,iff_of_false no bad.1⟩
  · obtain ⟨_,v,C⟩ := exact_gap r J T p d cl gap
    have good := graph_local g C (observed reg J v p)
    exact ⟨iff_of_true (iff.mpr gap) good.2,iff_of_true (iff.mpr gap) good.1⟩

#print axioms graph_local
#print axioms band_local
#print axioms local_iff
end TwistStudy.Memory.React.Formation.Handoff.Meridian.Reference
