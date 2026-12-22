import DepthReference

/-! A single field's return to its initial foot can be tested by closing a serial relation. No marked state, inverse, finiteness or group operation on the test space is required. -/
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


def ReturnLoop (f : Depth) := ∃ Y : Type, ∃ R : Path → Y → Y → Prop,
  (∀ u v a b, R (u ++ v) a b ↔ ∃ z, R u a z ∧ R v z b) ∧
  ∀ w, f w = f [] ↔ ∃ z, R w z z

theorem rotate_loop (a : ReturnLoop f) : AllChecks f := by
  obtain ⟨Y,R,g,k⟩ := a
  have dir (u v) (l : f (u++v) = f []) : f (v++u) = f [] := by
    obtain ⟨y,h⟩ := (k _).mp l
    obtain ⟨z,r,s⟩ := (g _ _ _ _).mp h
    exact (k _).mpr ⟨z,(g _ _ _ _).mpr ⟨y,s,r⟩⟩
  exact fun u v => ⟨dir u v,dir v u⟩

theorem realize_loop (p : Models c t s) (h : AtOrigin c f) : ReturnLoop f := by
  refine ⟨E,fun w a b => prod t a (away t s w) = b,fun u v a b => ?_,fun w => ?_⟩
  · dsimp only
    rw [(Joint.append _ _ _ _).2,← Memory.assoc]
    exact ⟨fun e => ⟨_,rfl,e⟩,fun ⟨_,e,j⟩ => e.symm ▸ j⟩
  · rw [h,p,away]
    exact (by decide +kernel : ∀ t a, a = 0 ↔ ∃ z, prod t z a = z) t _

theorem short_checks (ck : AllChecks f) : ThreeChecks f :=
  ⟨ck _ _,ck _ _,ck _ _⟩

theorem at_origin (r : Reuse m x) (p : FaithfulPoint m x P) (d : Feet P)
    (arm : f = left P ∨ f = right P)
    (joint : ∀ u v, f u = f v → h u = h v → P u = P v)
    (model : Models c t s) (a : FromKit c f) (b : ByClass t s' h)
    (read : ReadsState m x f) (o : OrderTest f) (ck : ThreeChecks f) :
    AtOrigin c f ∧ ¬Rectangle P := by
  have bit := shared r model a read ⟨[],o⟩
  obtain ⟨sens,z⟩ := (shares_iff r model).mp bit
  have act := (sensitive model).mp sens
  have l := by_class model a
  have e := sign_seen (wide_faithful r p) act
    (fun u v k => (model _ _).mp (z _ _ ((p u v).mp k))) l b joint
  have origin := singleton model (orders r model bit) l e ck
  refine ⟨origin,fun rect => ?_⟩
  obtain ⟨L,same,diff⟩ := three_columns r p d rect arm
  exact fibre_limit act model z L (fun i => (model _ _).mp ((origin _).mp (same i))) diff

def OnOne (P : Chart) (T : Depth → Prop) :=
  (OrderTest (left P) ∧ T (left P)) ∨ (OrderTest (right P) ∧ T (right P))

theorem from_three (r : Reuse m x) (J : Join m x A P c e) (tab : Table A (prod t))
    (p : FaithfulPoint m x P) (d : Feet P) (ck : OnOne P ThreeChecks) : ¬Rectangle P := by
  obtain ⟨_,g⟩ := (realizations tab).1 c J.first
  obtain ⟨_,l⟩ := (realizations tab).1 e J.second
  rcases ck with ⟨o,q⟩|⟨o,q⟩
  · exact (at_origin r p d (.inl rfl) (fun _ _ a b => (ext _ _ _).mpr ⟨a,b⟩)
      g J.radial (by_class l J.vertical) (states J).1 o q).2
  · exact (at_origin r p d (.inr rfl) (fun _ _ b a => (ext _ _ _).mpr ⟨a,b⟩)
      l J.vertical (by_class g J.radial) (states J).2 o q).2

#print axioms rotate_loop
#print axioms realize_loop
#print axioms short_checks
#print axioms at_origin
#print axioms from_three
end TwistStudy.Memory.React.Formation.Handoff.Meridian
