import FaceSelection

/-! Projection closure propagates exactness from one responsive arm to
the other. Both original transports are recovered up to the existing
gauge equivalence. The whole history point is then faithful. -/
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

theorem complete (p : Models c t s) (q : FromKit c f) (z : Wide f 8) : ExactArm c f := by
  obtain ⟨l,k⟩ := z
  have inj (i j : E) (a : away t s (l i) = away t s (l j)) : i = j :=
    k i j (q _ _ ((p _ _).mpr a))
  have full := onto_fin (fun i => away t s (l i)) inj
  intro u v
  refine ⟨fun a => ?_,q _ _⟩
  obtain ⟨i,m⟩ := full (away t s u)
  obtain ⟨j,n⟩ := full (away t s v)
  have e := k i j ((q _ _ ((p _ _).mpr m)).trans (a.trans (q _ _ ((p _ _).mpr n)).symm))
  subst j
  exact (p _ _).mpr (m.symm.trans n)

theorem complete_pair (J : Join m x A P c e) (tab : Table A (prod t))
    (d : Feet P) (sub : Gluable P) : Wide (left P) 8 ∧ Wide (right P) 8 ∧
    ExactArm c (left P) ∧ ExactArm e (right P) := by
  obtain ⟨_,p⟩ := (realizations tab).1 c J.first
  obtain ⟨_,q⟩ := (realizations tab).1 e J.second
  have k := (feet_iff _).mp d
  have both : Wide (left P) 8 ∧ Wide (right P) 8 := by
    rcases sub with ⟨g,o⟩|⟨g,o⟩
    · have a := full_arm p (separates p J.radial g o) o
      exact ⟨a,projected a (fun u => (k u).1)⟩
    · have b := full_arm q (separates q J.vertical g o) o
      refine ⟨projected b (fun u => ?_),b⟩
      obtain ⟨v,a,t⟩ := (k u).2
      exact ⟨v,t,a⟩
  exact ⟨both.1,both.2,complete p J.radial both.1,complete q J.vertical both.2⟩

def Coordinates (P : Chart) (k : Bool) :=
  (∀ u v, left P u = left P v ↔ project k (home u) = project k (home v)) ∧
  (∀ u v, right P u = right P v ↔ project (!k) (home u) = project (!k) (home v))

theorem paired (b : Bool) (g h : G) :
    project b g = project b h ∧ project (!b) g = project (!b) h ↔ g = h := by
  revert b g h; decide +kernel

theorem exact_point {k : Bool} (h : Coordinates P k) (reg : m.Regular) (x : Point) :
    FaithfulPoint m x P := by
  intro u v
  rw [ext,h.1,h.2,paired,Joint.same m (m.regular_iff.mpr reg) x u v]

theorem classification_of_join (hf : Blind F) (hz : Central z₀) (a : aa z₀ = 1)
    (ha : Decorates F z₀ a₀ l₀ A)
    (r : Reuse m x) (J : Join m x A P c e) (d : Feet P) (n : OpenPair P) (sub : Gluable P) :
    m.Regular ∧ Matches F twist ∧ Table A H ∧ Changes F z₀ a₀ ∧
    FaithfulPoint m x P ∧ (∃ k, Coordinates P k) ∧
    (∀ y : Full, ¬Reach (moves m) y (twin y)) := by
  obtain ⟨t,tab⟩ := available F hf z₀ hz a a₀ l₀ ha
  obtain ⟨h,b,z,op⟩ := selected r J tab d n sub
  obtain ⟨reg,tw⟩ := (options_iff F hf z₀ hz a a₀ l₀ ha r).mp op
  obtain ⟨_,eq,ch⟩ := (end_iff F hf z₀ hz a a₀ l₀).2 A ha
  have T := eq.mpr tw
  obtain ⟨_,p⟩ := (realizations (t := true) T).1 c J.first
  obtain ⟨_,q⟩ := (realizations (t := true) T).1 e J.second
  obtain ⟨k,i⟩ := (Privilege.branch p (orders r p (five_read r p J.radial (states J).1 h))).mpr rfl
  obtain ⟨j,o⟩ := (Privilege.branch q (orders r q (five_read r q J.vertical (states J).2 b))).mpr rfl
  have ne : k ≠ j := fun same => z (fun u v => by rw [i,o,same])
  have kj : j = !k := (by decide : ∀ k j : Bool, k ≠ j → j = !k) _ _ ne
  subst j
  obtain ⟨_,_,l,w⟩ := complete_pair J tab d sub
  have C : Coordinates P k :=
    ⟨fun u v => (l u v).trans (i _ _),fun u v => (w u v).trans (o _ _)⟩
  exact ⟨reg,tw,T,ch.mp T,exact_point C reg x,⟨_,C⟩,fun y a => (silent_swap r y).mp a reg⟩

#print axioms complete
#print axioms complete_pair
#print axioms paired
#print axioms exact_point
#print axioms classification_of_join
end TwistStudy.Memory.React.Formation.Handoff.Meridian
