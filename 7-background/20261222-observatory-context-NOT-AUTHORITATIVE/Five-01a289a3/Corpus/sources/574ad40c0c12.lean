import DepthLoops

/-! Exact tests on a supplied chart. The implication from three comparisons does not need flat product closure. The converse uses it. -/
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


theorem one_of_two {T : Depth → Prop} (p : FaithfulPoint m x P)
    (a : T (left P)) (b : T (right P)) : OnOne P T := by
  obtain ⟨u,v,n⟩ := test_of_faithful p
  by_cases e : left P (u++v) = left P (v++u)
  · exact .inr ⟨⟨u,v,fun h => n ((ext _ _ _).mpr ⟨e,h⟩)⟩,b⟩
  · exact .inl ⟨⟨u,v,e⟩,a⟩

theorem shorten (h : OnOne P ReturnLoop) : OnOne P ThreeChecks := by
  rcases h with ⟨a,b⟩|⟨a,b⟩
  · exact .inl ⟨a,short_checks (rotate_loop b)⟩
  · exact .inr ⟨a,short_checks (rotate_loop b)⟩

theorem forced_data (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (z : Wide P 16) (d : Feet P) (n : ¬Rectangle P) :
    m.Regular ∧ Excludes m ∧ Matches F twist ∧ Table A H ∧ ∃ k, Quotients c e k := by
  obtain ⟨_,tab⟩ := available F hf z₀ hz a a₀ l₀ ha
  obtain ⟨reg,h⟩ := (options_iff F hf z₀ hz a a₀ l₀ ha r).mp (gap_options r J tab z d n)
  have q := ((end_iff F hf z₀ hz a a₀ l₀).2 A ha).2.1.mpr h
  exact ⟨reg,(excludes_iff r).mpr reg,h,q,forced_quotients r J q z d n⟩

theorem loops_of_gap (r : Reuse m x) (J : Join m x A P c e) (tab : Table A H)
    (p : FaithfulPoint m x P) (d : Feet P) (cl : FlatProduct P) (n : ¬Rectangle P) :
    ReturnLoop (left P) ∧ ReturnLoop (right P) := by
  obtain ⟨_,_,l,h⟩ := separated_arms (t := true) r J tab p d cl n
  obtain ⟨_,g⟩ := (realizations (t := true) tab).1 c J.first
  obtain ⟨_,y⟩ := (realizations (t := true) tab).1 e J.second
  exact ⟨realize_loop g (fun w => l w []),realize_loop y (fun w => h w [])⟩

def SharedValue (P : Chart) := ∃ f : Path → Bool,
  Recovers (left P) f ∧ Recovers (right P) f ∧ ∃ u v, f u ≠ f v

theorem shared_value (z : Coordinates P k) : SharedValue P := by
  let B (w : Path) := decide (visibleAt w = visibleAt [])
  obtain ⟨l,h⟩ := (maximal_common z B).mpr (criterion.mpr (fun u v e => by unfold B; rw [e]))
  exact ⟨B,l,h,[],[0],by unfold B visibleAt; decide⟩

theorem depth_iff (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (p : FaithfulPoint m x P) (d : Feet P) (cl : FlatProduct P) :
    (¬Rectangle P ↔ OnOne P ThreeChecks) ∧
    (¬Rectangle P ↔ OnOne P ReturnLoop) ∧
    (¬Rectangle P ↔ ReturnLoop (left P) ∧ ReturnLoop (right P)) ∧
    (¬Rectangle P ↔ SharedValue P) ∧
    (¬Rectangle P ↔ ∀ u v, CanPair P u v ↔ visibleAt u = visibleAt v) := by
  obtain ⟨_,tab⟩ := available F hf z₀ hz a a₀ l₀ ha
  have q n := (forced_data hf hz a ha r J (wide_faithful r p) d n).2.2.2.1
  have loops n := loops_of_gap r J (q n) p d cl n
  have one n := one_of_two (T := ReturnLoop) p (loops n).1 (loops n).2
  have three := from_three r J tab p d
  have coord (n : ¬Rectangle P) : ∃ k, Coordinates P k := by
    obtain ⟨i,_,b⟩ := exact_gap r J (q n) p d cl n
    exact ⟨i,b⟩
  refine ⟨⟨fun n => shorten (one n),three⟩,⟨one,fun b => three (shorten b)⟩,
    ⟨loops,fun b => three (shorten (one_of_two (T := ReturnLoop) p b.1 b.2))⟩,
    ⟨fun n => ?_,?_⟩,⟨fun n => ?_,?_⟩⟩
  · obtain ⟨_,b⟩ := coord n; exact shared_value b
  · rintro ⟨_,l,h,u,v,g⟩ rect; exact g (common_iff _ l h rect u v)
  · obtain ⟨_,b⟩ := coord n; exact pairing b
  · intro b rect
    exact (by decide : visibleAt [] ≠ visibleAt [0]) ((b _ _).mp (rect [] [0]))

#print axioms one_of_two
#print axioms shorten
#print axioms forced_data
#print axioms loops_of_gap
#print axioms shared_value
#print axioms depth_iff
end TwistStudy.Memory.React.Formation.Handoff.Meridian
