import FaceLimit

/-! Class selection below the threshold for excluding silent exchange.
No bound on the size of the individual depth alphabets is required. -/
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

theorem below (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (cl : FlatProduct P) (q : OrderTest P) (k : Keeps P) (b : ¬Narrow (left P) (right P)) :
    Matches F twist ∧ Table A H ∧ Changes F z₀ a₀ := by
  obtain ⟨t,h⟩ := available F hf z₀ hz a a₀ l₀ ha
  cases t with
  | false => exact False.elim (b (narrow r J h cl q k))
  | true =>
    obtain ⟨_,g,l⟩ := (end_iff F hf z₀ hz a a₀ l₀).2 A ha
    exact ⟨g.mp h,h,l.mp h⟩

theorem three_levels (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (cl : FlatProduct P) (q : OrderTest P) (k : Keeps P) (b : Levels P 3) :
    Matches F twist ∧ Table A H ∧ Changes F z₀ a₀ :=
  below hf hz a ha r J cl q k (fun n => fewer_three J.bounds n b)

theorem projected_class (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A) (r : Reuse m x) (J : Join m x A P c e)
    (cl : FlatProduct P) (p : FaithfulPoint m x P) (d : Feet P) :
    Matches F twist ∧ Table A H ∧ Changes F z₀ a₀ :=
  below hf hz a ha r J cl (test_of_faithful p) (kept p)
    (fun n => fewer_sixteen n d (wide_faithful r p))

#print axioms below
#print axioms three_levels
#print axioms projected_class
end TwistStudy.Memory.React.Formation.Handoff.Meridian
