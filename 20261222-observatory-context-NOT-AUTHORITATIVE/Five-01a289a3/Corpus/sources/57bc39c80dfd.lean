import DepthPort

/-! Changing only the two depth functions. All four levels are shared, every combination occurs, both arms still respond to order, and the seam admits unmarked closure. -/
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

theorem square_hit (k : Bool) (b : Good r) (i j : Fin 4) :
    ∃ w, left (squareChart k r) w = level4 i ∧ right (squareChart k r) w = level4 j := by
  obtain ⟨g,l,h⟩ := full_square k b i j
  exact ⟨spell g,by rw [(square_coords _ _ _).1,reach,l],by rw [(square_coords _ _ _).2,reach,h]⟩

theorem square_all (k : Bool) (b : Good r) :
    Feet (squareChart k r) ∧ Rectangle (squareChart k r) ∧ OpenPair (squareChart k r) := by
  refine ⟨(feet_iff _).mpr ?_,?_,?_⟩
  · intro u
    rw [(square_coords _ _ u).1,(square_coords _ _ u).2]
    exact ⟨square_hit k b _ _,square_hit k b _ _⟩
  · intro u v
    rw [(square_coords _ _ u).1,(square_coords _ _ v).2]
    exact square_hit k b _ _
  · obtain ⟨u,l,h⟩ := square_hit k b 0 1
    exact ⟨u,fun e => (by decide : (0 : Fin 4) ≠ 1) ((equal4 0 1).mp (l.symm.trans (Eq.trans e h)))⟩

theorem square_acts (k : Bool) (b : Good r) :
    OrderTest (left (squareChart k r)) ∧ OrderTest (right (squareChart k r)) := by
  refine ⟨⟨[0],[1],?_⟩,⟨[0],[1],?_⟩⟩
  · rw [(square_coords _ _ _).1,(square_coords _ _ _).1,Ne,equal4]
    unfold Good at b; revert k r; decide +kernel
  · rw [(square_coords _ _ _).2,(square_coords _ _ _).2,Ne,equal4]
    unfold Good at b; revert k r; decide +kernel

def FullRival (m : Return.Machine) (x : Point) (A : Dec) (c e : Kit) (P : Chart) :=
  Join m x A P c e ∧ Both m c e ∧ FaithfulPoint m x P ∧ Feet P ∧ Rectangle P ∧
  OpenPair P ∧ OrderTest (left P) ∧ OrderTest (right P) ∧ FlatProduct P ∧
  Unmarked P c e ∧ ∃ d, SameSeam P d

theorem rival (reg : m.Regular) (x : Point) (tab : Table A H) (q : Quotients c e k)
    (a : Joint.Legal A c) (y : Joint.Legal A e) (b : Good r) :
    FullRival m x A c e (squareChart k r) := by
  have J := square_join reg x q a y b
  obtain ⟨d,cl,g⟩ := square_closure k b
  have l := (marked_iff (t := true) J tab).mpr ⟨d,cl⟩
  obtain ⟨f,h,n⟩ := square_all k b
  obtain ⟨u,v⟩ := square_acts k b
  exact ⟨J,quotient_pair reg q,exact_square reg x k b,f,h,n,u,v,cl,
    (unmarked_iff (t := true) J tab l).mpr g,_,gate_seam k b⟩

theorem replace_depths (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (reuse : Reuse m x) (J : Join m x A P c e)
    (z : Wide P 16) (d : Feet P) (n : ¬Rectangle P) :
    ∃ k, Quotients c e k ∧ ∀ r, Good r → FullRival m x A c e (squareChart k r) := by
  obtain ⟨reg,_,_,tab,k,q⟩ := forced_data hf hz a ha reuse J z d n
  exact ⟨k,q,fun _ b => rival reg x tab q J.first J.second b⟩

#print axioms square_hit
#print axioms square_all
#print axioms square_acts
#print axioms rival
#print axioms replace_depths
end TwistStudy.Memory.React.Formation.Handoff.Meridian
