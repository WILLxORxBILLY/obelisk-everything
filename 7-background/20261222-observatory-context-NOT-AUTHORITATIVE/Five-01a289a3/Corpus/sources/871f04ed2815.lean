import FaceCut

/-! Construct an action of the two actual fusion transports. A state
is the set of contexts completing a given word to equal setpoints.
Thus even the state space is built from the chart. -/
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

def EqualFeet (P : Chart) (w : Path) :=
  Obelisk.radialSetpoint (P w) = Obelisk.verticalSetpoint (P w)

theorem together (P : Chart) (w : Path) : EqualFeet P w ↔ Diagonal P w :=
  Obelisk.setpoints_coincide_iff _

def Action (c e : Kit) {Y : Type} (T : Path → Y → Y) :=
  (∀ y, T [] y = y) ∧ (∀ u v y, T (u++v) y = T u (T v y)) ∧
  ∀ u v, Equivalent c u v → Equivalent e u v → T u = T v

def Marked (P : Chart) (c e : Kit) :=
  ∃ (Y : Type) (T : Path → Y → Y) (base : Y), Action c e T ∧
    ∀ w, EqualFeet P w ↔ T w base = base

def Unmarked (P : Chart) (c e : Kit) :=
  ∃ (Y : Type) (T : Path → Y → Y), Action c e T ∧
    ∀ w, EqualFeet P w ↔ ∃ y, T w y = y

def completes (P : Chart) (w : Path) := fun v => Diagonal P (v++w)
def Space (P : Chart) := {f : Path → Prop // ∃ w, f = completes P w}
def startAt (P : Chart) (w : Path) : Space P := ⟨completes P w,w,rfl⟩
def carry (P : Chart) (w : Path) (y : Space P) : Space P :=
  ⟨fun v => y.val (v++w),by
    obtain ⟨u,h⟩ := y.property
    exact ⟨w++u,by rw [h]; funext v; simp only [completes,List.append_assoc]⟩⟩

theorem stepAt (w v : Path) : carry P w (startAt P v) = startAt P (w++v) := by
  apply Subtype.ext; funext a
  simp only [carry,startAt,completes,List.append_assoc]

theorem represents (y : Space P) : ∃ w, y = startAt P w := by
  obtain ⟨w,h⟩ := y.property
  exact ⟨w,Subtype.ext h⟩

theorem contextual (p : Models c t s) (u v a b : Path) (l : Equivalent c u v) :
    Equivalent c ((a++u)++b) ((a++v)++b) := by
  rw [p,(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2,
    (Joint.append _ _ _ _).2,(p _ _).mp l]

theorem acts (J : Join m x A P c e) (tab : Table A (prod t)) : Action c e (carry P) := by
  obtain ⟨_,p⟩ := (realizations tab).1 c J.first
  obtain ⟨_,q⟩ := (realizations tab).1 e J.second
  refine ⟨fun y => ?_,fun u v y => ?_,fun u v a b => ?_⟩
  · obtain ⟨w,rfl⟩ := represents y; rw [stepAt,List.nil_append]
  · obtain ⟨w,rfl⟩ := represents y; rw [stepAt,stepAt,stepAt,List.append_assoc]
  · funext y
    obtain ⟨w,rfl⟩ := represents y
    apply Subtype.ext; funext l
    exact propext (by
      change Diagonal P ((l++u)++w) ↔ Diagonal P ((l++v)++w)
      unfold Diagonal
      rw [J.radial _ _ (contextual p _ _ _ _ a),J.vertical _ _ (contextual q _ _ _ _ b)])

def cube (u : Path) := (u++u)++u

theorem fourth_id {Y : Type} {T : Path → Y → Y} (a : Action c e T)
    (p : Models c t s) (q : Models e t s') (w : Path) : T (cube w ++ w) = T [] := by
  have z (j : Send) : away t j (cube w ++ w) = away t j [] := by
    unfold cube
    rw [(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2]
    exact (by decide : ∀ t i, prod t (prod t (prod t i i) i) i = 0) t _
  exact a.2.2 _ _ ((p _ _).mpr (z s)) ((q _ _).mpr (z s'))

theorem strip (J : Join m x A P c e) (tab : Table A (prod t)) (v w : Path) :
    Diagonal P (v ++ (cube w ++ w)) ↔ Diagonal P v := by
  obtain ⟨_,p⟩ := (realizations tab).1 c J.first
  obtain ⟨_,q⟩ := (realizations tab).1 e J.second
  have h := congrFun (fourth_id (acts J tab) p q w) (startAt P [])
  rw [stepAt,List.append_nil,stepAt] at h
  have l := congrFun (congrArg Subtype.val h) v
  simpa only [startAt,completes,List.append_nil] using Iff.of_eq l

theorem base_fixed (J : Join m x A P c e) (tab : Table A (prod t))
    (cl : FlatProduct P) (idle : Diagonal P []) (w : Path) :
    Diagonal P w ↔ carry P w (startAt P []) = startAt P [] := by
  rw [stepAt,List.append_nil]
  constructor
  · intro l
    apply Subtype.ext; funext v
    simp only [startAt,completes,List.append_nil]
    apply propext
    refine ⟨fun h => ?_,fun h => cl _ _ h l⟩
    apply (strip J tab v w).mp
    simpa only [cube,List.append_assoc] using cl _ _ (cl _ _ (cl _ _ h l) l) l
  · intro h
    have a := congrFun (congrArg Subtype.val h) []
    exact Eq.mpr a idle

#print axioms together
#print axioms stepAt
#print axioms represents
#print axioms contextual
#print axioms acts
#print axioms fourth_id
#print axioms strip
#print axioms base_fixed
end TwistStudy.Memory.React.Formation.Handoff.Meridian
