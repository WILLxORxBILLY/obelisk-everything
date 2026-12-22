import DepthFixed

/-! Two objectives on the very same feasible set. Less seam memory selects the incomplete pairing. Smaller individual depth alphabets select the full square. Neither objective is part of Join. -/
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


def Candidate (m : Return.Machine) (x : Point) (A : Dec) (c e : Kit) (P : Chart) :=
  Join m x A P c e ∧ FaithfulPoint m x P ∧ Feet P ∧ FlatProduct P ∧
  OrderTest (left P) ∧ OrderTest (right P) ∧ Unmarked P c e ∧ ∃ d, SameSeam P d

def Best {Y : Type} (m : Return.Machine) (x : Point) (A : Dec) (c e : Kit)
    (read : Chart → Path → Y) (P : Chart) :=
  ∀ Q, Candidate m x A c e Q → ∀ n, FitsIn (read Q) n → FitsIn (read P) n

theorem direct_candidate (reg : m.Regular) (x : Point) (tab : Table A H)
    (q : Quotients c e k) (a : Joint.Legal A c) (b : Joint.Legal A e) :
    Candidate m x A c e (direct k) := by
  have J := direct_join reg x q a b
  have g := direct_shape k
  have cl := of_graph g
  have l := (marked_iff (t := true) J tab).mpr ⟨graph_idle g,cl⟩
  have ok := (unmarked_iff (t := true) J tab l).mpr (graph_cut g)
  refine ⟨J,exact_point (direct_coords k) reg x,direct_feet k,cl,⟨[0],[1],?_⟩,
    ⟨[0],[1],?_⟩,ok,_,shape_seam g⟩
  · rw [Ne,(direct_coords k).1]; exact (by decide +kernel : ∀ b, project b (home ([0]++[1])) ≠ project b (home ([1]++[0]))) _
  · rw [Ne,(direct_coords k).2]; exact (by decide +kernel : ∀ b, project b (home ([0]++[1])) ≠ project b (home ([1]++[0]))) _

theorem full_candidate (h : FullRival m x A c e P) :
    Candidate m x A c e P ∧ Rectangle P := by
  obtain ⟨j,_,p,d,n,_,l,y,cl,u,g⟩ := h
  exact ⟨⟨j,p,d,cl,l,y,u,g⟩,n⟩

theorem competitors (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (p : FaithfulPoint m x P) (l : OrderTest (left P)) (y : OrderTest (right P)) :
    (∃ Q, Candidate m x A c e Q ∧ Rectangle Q) ∧
    (∃ Q, Candidate m x A c e Q ∧ ¬Rectangle Q) := by
  obtain ⟨reg,_,tab,k,q⟩ := responsive_data hf hz a ha r J p l y
  exact ⟨⟨_,full_candidate (rival reg x tab q J.first J.second (r := 1)
    (by unfold Good; decide))⟩,
    ⟨_,direct_candidate reg x tab q J.first J.second,direct_gap k⟩⟩

theorem optima (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (h : Candidate m x A c e P) :
    (Best m x A c e completes P ↔ ¬Rectangle P) ∧
    (Best m x A c e left P ↔ Rectangle P) ∧
    (Best m x A c e right P ↔ Rectangle P) := by
  obtain ⟨j,p,d,cl,l,y,_⟩ := h
  obtain ⟨⟨Q,b,g⟩,⟨R,v,w⟩⟩ := competitors hf hz a ha r j p l y
  obtain ⟨_,tab⟩ := available F hf z₀ hz a a₀ l₀ ha
  have cc (U : Chart) (u : Candidate m x A c e U) :=
    cost_cases r u.1 tab u.2.1 u.2.2.1 u.2.2.2.1
  have sq := ((cc Q b).resolve_right (fun e => e.1 g)).2
  have gp := ((cc R v).resolve_left (fun e => w e.1)).2
  have lower U (u : Candidate m x A c e U) (n : Nat) :
      (FitsIn (completes U) n → 2 ≤ n) ∧
      (FitsIn (left U) n → 4 ≤ n) ∧ (FitsIn (right U) n → 4 ≤ n) := by
    rcases cc U u with ⟨_,a,b,c,_⟩|⟨_,a,b,c,_⟩ <;>
      simp only [size_iff a,size_iff b,size_iff c] <;> omega
  have C := cost_cases r j tab p d cl
  have full (a : Rectangle P) := (C.resolve_right (fun e => e.1 a)).2
  have gap (a : ¬Rectangle P) := (C.resolve_left (fun e => a e.1)).2
  refine ⟨⟨fun f t => ?_,fun n U u k z => (size_iff (gap n).2.2.1 k).mpr ((lower U u k).1 z)⟩,
    ⟨fun f => ?_,fun t U u k z => (size_iff (full t).1 k).mpr ((lower U u k).2.1 z)⟩,
    ⟨fun f => ?_,fun t U u k z => (size_iff (full t).2.1 k).mpr ((lower U u k).2.2 z)⟩⟩
  · exact (by decide : ¬4 ≤ 2) (fits_bound (full t).2.2.1.1 (f R v 2 gp.2.2.1.2))
  · exact Classical.byContradiction fun n =>
      (by decide : ¬8 ≤ 4) (fits_bound (gap n).1.1 (f Q b 4 sq.1.2))
  · exact Classical.byContradiction fun n =>
      (by decide : ¬8 ≤ 4) (fits_bound (gap n).2.1.1 (f Q b 4 sq.2.1.2))

#print axioms direct_candidate
#print axioms full_candidate
#print axioms competitors
#print axioms optima
end TwistStudy.Memory.React.Formation.Handoff.Meridian
