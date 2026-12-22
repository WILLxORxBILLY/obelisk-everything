import DepthCells

/-! Two different fusion quotients are forced by a missing pairing.
No interface product assumption is needed in this direction. -/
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

def Quotients (c e : Kit) (k : Bool) :=
  (∀ u v, Equivalent c u v ↔ project k (home u) = project k (home v)) ∧
  (∀ u v, Equivalent e u v ↔ project (!k) (home u) = project (!k) (home v))

theorem incompatible (J : Join m x A P c e) (tab : Table A (prod t)) (z : Wide P 16) :
    ¬ Agree c e := by
  obtain ⟨s,p⟩ := (realizations tab).1 c J.first
  intro b
  exact (by decide : ¬16 ≤ 8) (width z (away t s) fun u v l => (ext _ _ _).mpr
    ⟨J.radial _ _ ((p _ _).mpr l),J.vertical _ _ ((b _ _).mp ((p _ _).mpr l))⟩)

theorem forced_quotients (r : Reuse m x) (J : Join m x A P c e) (tab : Table A H)
    (z : Wide P 16) (d : Feet P) (n : ¬Rectangle P) : ∃ k, Quotients c e k := by
  obtain ⟨_,p⟩ := (realizations (t := true) tab).1 c J.first
  obtain ⟨_,q⟩ := (realizations (t := true) tab).1 e J.second
  obtain ⟨l,h⟩ := gap z d n
  obtain ⟨k,a⟩ := (Privilege.branch p (orders r p (five_read r p J.radial (states J).1 l))).mpr rfl
  obtain ⟨j,b⟩ := (Privilege.branch q (orders r q (five_read r q J.vertical (states J).2 h))).mpr rfl
  have diff : k ≠ j := fun g => incompatible (t := true) J tab z (fun u v => by rw [a,b,g])
  have eq := (by decide : ∀ k j : Bool, k ≠ j → j = !k) _ _ diff
  subst j
  exact ⟨_,a,b⟩

theorem quotient_pair (reg : m.Regular) (q : Quotients c e k) : Both m c e := by
  intro y u v; rw [q.1,q.2,paired,Joint.same m (m.regular_iff.mpr reg)]

theorem separated_arms (r : Reuse m x) (J : Join m x A P c e) (tab : Table A (prod t))
    (p : FaithfulPoint m x P) (d : Feet P) (cl : FlatProduct P) (n : ¬Rectangle P) :
    Wide (left P) 8 ∧ Wide (right P) 8 ∧ ExactArm c (left P) ∧ ExactArm e (right P) := by
  have l := (gap_levels J (wide_faithful r p) d).mp n
  obtain ⟨b,_,h,_⟩ := evidence r J cl tab (.inl l)
  obtain ⟨s,g⟩ := (realizations tab).1 c J.first
  have act := (sensitive g).mp ((shares_iff r g).mp b).1
  have lift (a : E) : ∃ w, Diagonal P w ∧ away t s w = a := by
    obtain ⟨w,k⟩ := onto8 act a
    obtain ⟨u,v,t⟩ := h w
    exact ⟨u,v,((g _ _).mp t).trans k⟩
  have wide : Wide (left P) 8 := by
    let L i := Classical.choose (lift i)
    have data i : Diagonal P (L i) ∧ away t s (L i) = i := Classical.choose_spec (lift i)
    refine ⟨L,fun i j k => ?_⟩
    have l := (ext P _ _).mpr ⟨k,(Eq.symm (data i).1).trans (k.trans (data j).1)⟩
    have e := ((shares_iff r g).mp b).2 _ _ ((p _ _).mp l)
    exact (data i).2.symm.trans (((g _ _).mp e).trans (data j).2)
  have y := projected wide (h := right P) (fun u => ((feet_iff _).mp d u).1)
  obtain ⟨_,q⟩ := (realizations tab).1 e J.second
  exact ⟨wide,y,complete g J.radial wide,complete q J.vertical y⟩

theorem exact_gap (r : Reuse m x) (J : Join m x A P c e) (tab : Table A H)
    (p : FaithfulPoint m x P) (d : Feet P) (cl : FlatProduct P) (n : ¬Rectangle P) :
    ∃ k, Quotients c e k ∧ Coordinates P k := by
  obtain ⟨k,a⟩ := forced_quotients r J tab (wide_faithful r p) d n
  obtain ⟨_,_,l,h⟩ := separated_arms (t := true) r J tab p d cl n
  exact ⟨k,a,fun u v => (l u v).trans (a.1 u v),fun u v => (h u v).trans (a.2 u v)⟩

#print axioms incompatible
#print axioms forced_quotients
#print axioms quotient_pair
#print axioms separated_arms
#print axioms exact_gap
end TwistStudy.Memory.React.Formation.Handoff.Meridian
