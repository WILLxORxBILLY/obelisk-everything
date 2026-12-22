import DepthDichotomy

/-! One fixed continuation that carries some unequal pair to equal feet. Its output need only be determined by the present coincidence bit. Equivalently one correction works on every mismatch. -/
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


def OneCorrection (P : Chart) :=
  ∃ u, ∀ w, ¬Diagonal P w → Diagonal P (u++w)

def OneStep (P : Chart) := ∃ u, ¬Diagonal P u ∧
  Recovers (flag P) (fun w => flag P (u++w))

theorem has_off (r : Reuse m x) (J : Join m x A P c e)
    (tab : Table A (prod t)) (p : FaithfulPoint m x P) : OpenPair P := by
  apply Classical.byContradiction; intro no
  obtain ⟨s,q⟩ := (realizations tab).1 c J.first
  have y u : left P u = right P u := Classical.byContradiction fun n => no ⟨u,n⟩
  apply (by decide : ¬16 ≤ 8)
  apply width (wide_faithful r p) (away t s)
  intro u v h
  have z := J.radial _ _ ((q _ _).mpr h)
  exact (ext _ _ _).mpr ⟨z,by rw [← y,← y,z]⟩

theorem flag_at (P : Chart) (w : Path) : flag P w = true ↔ Diagonal P w :=
  decide_eq_true_iff

theorem one_step (r : Reuse m x) (J : Join m x A P c e) (tab : Table A (prod t))
    (p : FaithfulPoint m x P) (d : Feet P) (cl : FlatProduct P) :
    (¬Rectangle P ↔ OneStep P) ∧ (¬Rectangle P ↔ OneCorrection P) := by
  have a (n : ¬Rectangle P) : OneStep P := by
    obtain ⟨u,b⟩ := has_off r J tab p
    refine ⟨u,b,criterion.mpr fun w v e => ?_⟩
    have k := criterion.mp ((flag_iff r J tab p d cl).mp n) _ _ e
    exact decide_eq_decide.mpr (Iff.of_eq (congrFun k u))
  have b (h : OneStep P) : OneCorrection P := by
    obtain ⟨u,n,y⟩ := h
    have k : Diagonal P (u++cube u) := by
      simpa only [List.nil_append,cube,List.append_assoc] using
        (strip J tab [] u).mpr (idle_of_feet J tab d cl)
    have g : ¬Diagonal P (cube u) := by
      intro h
      have e := (base_fixed J tab cl (idle_of_feet J tab d cl) _).mp h
      rw [stepAt,List.append_nil] at e
      have l := congrFun (congrArg Subtype.val e) u
      apply n
      simpa only [List.append_nil] using (show Diagonal P (u++[]) from Eq.mp l k)
    refine ⟨u,fun w l => ?_⟩
    have z : flag P (cube u) = flag P w := decide_eq_decide.mpr (iff_of_false g l)
    exact (flag_at _ _).mp ((criterion.mp y _ _ z).symm.trans ((flag_at _ _).mpr k))
  have c (h : OneCorrection P) : ¬Rectangle P := by
    obtain ⟨u,g⟩ := h
    apply (budget r J tab p d cl).2.1.mpr
    refine ⟨fun i => if i = 0 then [] else u,fun w => ?_⟩
    by_cases e : Diagonal P w
    · exact ⟨0,e⟩
    · exact ⟨1,g w e⟩
  exact ⟨⟨a,fun k => c (b k)⟩,⟨fun n => b (a n),c⟩⟩

theorem operation_result (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (p : FaithfulPoint m x P) (d : Feet P) (cl : FlatProduct P)
    (op : OneStep P ∨ OnOne P ThreeChecks ∨ FitsIn (completes P) 3) :
    ¬Rectangle P ∧ Cost P 8 2 ∧ Excludes m ∧ Matches F twist ∧ Changes F z₀ a₀ ∧
    (∀ u v, CanPair P u v ↔ visibleAt u = visibleAt v) ∧
    ∃ u v, Obelisk.IsCell (P u) ∧ Obelisk.IsCell (P v) ∧ left P u < right P v ∧
      Obelisk.IsCell (Obelisk.ofPair (left P u) (right P v) ()) ∧ ¬ CanPair P u v := by
  obtain ⟨_,tab⟩ := available F hf z₀ hz a a₀ l₀ ha
  have n : ¬Rectangle P := by
    rcases op with h|h|h
    · exact (one_step r J tab p d cl).1.mpr h
    · exact from_three r J tab p d h
    · exact (budget r J tab p d cl).1.mpr h
  obtain ⟨_,e,w,q,_⟩ := forced_data hf hz a ha r J (wide_faithful r p) d n
  obtain ⟨_,_,h⟩ := exact_gap r J q p d cl n
  have z := ((end_iff F hf z₀ hz a a₀ l₀).2 A ha).2.2.mp q
  exact ⟨n,((cost_cases r J tab p d cl).resolve_left (fun b => n b.1)).2,
    e,w,z,pairing h,genuine_gap h J.bounds d⟩

#print axioms has_off
#print axioms flag_at
#print axioms one_step
#print axioms operation_result
end TwistStudy.Memory.React.Formation.Handoff.Meridian
