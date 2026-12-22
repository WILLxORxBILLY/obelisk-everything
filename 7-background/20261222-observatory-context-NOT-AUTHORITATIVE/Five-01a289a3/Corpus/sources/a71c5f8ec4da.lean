import FaceInterface

/-! A measured interface and the four wall subgroups. Even if distinct
transport classes share a depth, actual membership on the interface
determines a character graph. The half turn is for the resulting
embedding and is invariant modulo one under a change of bulk gauge. -/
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

open ObeliskV6.Bridges.QuaternionBoundaries (chi)

theorem graph_from_kit (reg : m.Regular) (J : Join m x A P c e)
    (d : CoversFace P c) (p : FlatProduct P) (n : OpenPair P) (q : SameLaw c) :
    ∃ i, Shape P i := by
  obtain ⟨k,h⟩ := q
  have sat (u) : On P (home u) ↔ Diagonal P u := by
    have l := J.state _ _ ((Joint.same m (m.regular_iff.mpr reg) x _ _).mpr (reach (home u)))
    unfold On Diagonal left right
    rw [l]
  apply graph_from k sat _ _ n
  · intro g z a b
    have l := (sat _).mpr (p _ _ a b)
    rwa [(Joint.append true (wired false) _ _).1,reach,reach] at l
  · intro a
    obtain ⟨v,l,t⟩ := d (spell (Joint.sec a))
    rw [h,reach,section_law.2.1] at t
    exact ⟨_,(sat _).mpr l,t⟩

theorem measured (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1) (ha : Decorates F z₀ a₀ l₀ A)
    (r : Reuse m x) (J : Join m x A P c e) (cl : FlatProduct P) (n : OpenPair P) (test : Test P) :
    m.Regular ∧ Matches F twist ∧ Table A H ∧ Changes F z₀ a₀ ∧
    Feet P ∧ Reading m x A c ∧ Reading m x A e ∧
    (∀ y u v, Joint.actual m y u = Joint.actual m y v ↔ Equivalent c u v ∧ Equivalent e u v) ∧
    (∃ i, Shape P i) ∧ ∀ y : Full, ¬Reach (moves m) y (twin y) := by
  obtain ⟨_,tab⟩ := available F hf z₀ hz a a₀ l₀ ha
  obtain ⟨l,q,b,h⟩ := evidence r J cl tab test
  obtain ⟨w,g⟩ := n
  obtain ⟨v,d,t⟩ := b w
  have diff : Separate c e := ⟨v,w,t,fun k =>
    g ((J.radial _ _ t).symm.trans (Eq.trans d (J.vertical _ _ k)))⟩
  obtain ⟨reg,_,_,_,_,_,law,_,pair,table,tw,z⟩ :=
    forces F hf z₀ hz a a₀ l₀ ha r J.first J.second l q diff
  exact ⟨reg,tw,table,z,forced_feet J b h,⟨J.first,l⟩,⟨J.second,q⟩,pair,
    graph_from_kit reg J b cl ⟨w,g⟩ law,fun y k => (silent_swap r y).mp k reg⟩

theorem parity_from_face (b : Inside P) (a : Shape P i) (u : Path) :
    parity u = (decide (chi i (pq (home u)) = 1) ^^
      !(decide (left P u = right P u))) ∧
    (Obelisk.OnLateralInterface (P u) ↔ aa (home u) = chi i (pq (home u))) := by
  have k : (left P u = right P u) ↔ Graph i (home u) := a u
  rw [parity_home,(region b u).2.2.1,show Diagonal P u ↔ Graph i (home u) from a u]
  have l := (by unfold Graph; decide +kernel : ∀ i g,
    (decide (aa g = 1) = (decide (chi i (pq g) = 1) ^^ !(decide (g = emb i (pq g))))) ∧
      (Graph i g ↔ aa g = chi i (pq g))) i (home u)
  have t : decide (left P u = right P u) = decide (home u = emb i (pq (home u))) :=
    decide_eq_decide.mpr k
  rw [t]; exact l

def HalfTurn (F : Bulk) (g : G) (i : Fin 4) := ∃ m : Int, wall F g i = 1/2 + m

theorem actual_wall (tw : Matches F twist) (i : Fin 4) :
    HalfTurn F tt i ∧ HalfTurn F (U tt) i := by
  have h (g) (z : Central g) (a : aa g = 1) : HalfTurn F g i := by
    obtain ⟨k,l⟩ := wall_mod_one F twist tw g z i
    rw [signed g z i,a,ite_eq_left rfl] at l
    refine ⟨k+1,?_⟩
    push_cast
    grind
  exact ⟨h _ (by unfold Central; decide +kernel) rfl,h _ (by unfold Central; decide +kernel) rfl⟩

#print axioms graph_from_kit
#print axioms measured
#print axioms parity_from_face
#print axioms actual_wall
end TwistStudy.Memory.React.Formation.Handoff.Meridian
