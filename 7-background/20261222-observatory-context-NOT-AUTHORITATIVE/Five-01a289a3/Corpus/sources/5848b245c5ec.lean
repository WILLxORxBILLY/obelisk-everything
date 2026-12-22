import FaceCertificate

/-! An admissible cell and a point in the full two-field chart
have different domains. Keep their recombination questions separate. -/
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


def CellProduct (P : Chart) := ∀ u v, Obelisk.IsCell (P u) → Obelisk.IsCell (P v) →
  ∃ w, Obelisk.IsCell (P w) ∧ left P w = left P u ∧ right P w = right P v

theorem crosses (b : Inside P) (d : Feet P) (u v : Path)
    (l : left P v < left P u) : ¬CellProduct P := by
  obtain ⟨a,x,y⟩ := ((feet_iff _).mp d u).1
  obtain ⟨z,s,t⟩ := ((feet_iff _).mp d v).1
  intro h
  obtain ⟨w,k,a₁,a₂⟩ := h a z ((region b _).1.mpr (by rw [x,y]; grind))
    ((region b _).1.mpr (by rw [s,t]; grind))
  have e := (region b w).1.mp k
  rw [a₁,x,a₂,t] at e
  grind

theorem cells_iff (b : Inside P) (d : Feet P) :
    CellProduct P ↔ ∀ u v, P u = P v := by
  constructor
  · intro h
    have same (u v) : left P u = left P v := by
      have n := fun k => crosses b d u v k h
      have m := fun k => crosses b d v u k h
      grind
    have eq u : right P u = left P [] := by
      obtain ⟨v,x,_⟩ := ((feet_iff _).mp d u).2
      exact x.symm.trans (same _ _)
    exact fun u v => (ext _ _ _).mpr ⟨same _ _,(eq _).trans (eq _).symm⟩
  · intro h u v l _
    exact ⟨u,l,rfl,((ext _ _ _).mp (h u v)).2⟩

theorem product_bound (a : FromState m x P) (d : Rectangle P)
    {n l : Nat} (u : Wide (left P) n) (v : Wide (right P) l) : n*l ≤ 16 := by
  obtain ⟨U,g⟩ := u
  obtain ⟨V,h⟩ := v
  by_cases z : l = 0
  · simp [z]
  have pos : 0 < l := by omega
  let i (r : Fin (n*l)) : Fin n := ⟨r.val/l,(Nat.div_lt_iff_lt_mul pos).mpr r.isLt⟩
  let j (r : Fin (n*l)) : Fin l := ⟨r.val%l,Nat.mod_lt _ pos⟩
  let W r := Classical.choose (d (U (i r)) (V (j r)))
  have data r := Classical.choose_spec (d (U (i r)) (V (j r)))
  have big : Wide P (n*l) := by
    refine ⟨W,fun p q e => ?_⟩
    obtain ⟨s,t⟩ := (ext _ _ _).mp e
    have y := congrArg (Fin.val (n := n)) (g _ _ ((data p).1.symm.trans (s.trans (data q).1)))
    have f := congrArg (Fin.val (n := l)) (h _ _ ((data p).2.symm.trans (t.trans (data q).2)))
    change p.val/l = q.val/l at y
    change p.val%l = q.val%l at f
    apply Fin.ext
    rw [← Nat.mod_add_div p.val l,f,y,Nat.mod_add_div]
  exact width big (fun w => Handoff.index (Joint.actual m x w))
    (fun u v eq => a _ _ (inj_index _ _ eq))

theorem five_gap (a : FromState m x P) (l : Wide (left P) 5) (b : Wide (right P) 5) :
    ¬Rectangle P := fun d => (by decide : ¬5*5 ≤ 16) (product_bound a d l b)

theorem gap_levels (J : Join m x A P c e) (p : Wide P 16) (d : Feet P) :
    ¬Rectangle P ↔ Levels P 5 := by
  constructor
  · intro n
    obtain ⟨L,y⟩ := (gap p d n).1
    have l i := ((feet_iff _).mp d (L i)).1
    have h i := Classical.choose_spec (l i)
    exact ⟨fun i => Classical.choose (l i),
      fun i => (region J.bounds _).2.2.1.mpr ((h i).1.trans (h i).2.symm),
      fun i j eq => y _ _ ((h i).1.symm.trans (((ext _ _ _).mp eq).1.trans (h j).1))⟩
  · intro h
    exact five_gap J.state (wide_levels J.bounds h).1 (wide_levels J.bounds h).2

#print axioms crosses
#print axioms cells_iff
#print axioms product_bound
#print axioms five_gap
#print axioms gap_levels
end TwistStudy.Memory.React.Formation.Handoff.Meridian
