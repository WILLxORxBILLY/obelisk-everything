import FaceAction

/-! Two meanings of closure. With a marked starting state we get exactly
product closure and the unit. Permitting contraction at any state forces
cut invariance. Within the marked case this extra condition is exact. -/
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

theorem marked_iff (J : Join m x A P c e) (tab : Table A (prod t)) :
    Marked P c e ↔ Diagonal P [] ∧ FlatProduct P := by
  constructor
  · rintro ⟨Y,T,y,a,b⟩
    have k w := (together P w).symm.trans (b w)
    refine ⟨(k []).mpr (a.1 _),fun u v l q => ?_⟩
    rw [k,a.2.1,(k v).mp q,(k u).mp l]
  · rintro ⟨idle,cl⟩
    exact ⟨Space P,carry P,startAt P [],acts J tab,
      fun w => (together P w).trans (base_fixed J tab cl idle w)⟩

theorem recut (h : Unmarked P c e) : Cut P := by
  obtain ⟨Y,T,a,b⟩ := h
  intro u v k
  obtain ⟨y,q⟩ := (b _).mp ((together _ _).mpr k)
  rw [a.2.1] at q
  exact (together _ _).mp ((b _).mpr ⟨T v y,by rw [a.2.1,q]⟩)

theorem base_free (J : Join m x A P c e) (tab : Table A (prod t)) (cl : FlatProduct P)
    (idle : Diagonal P []) (cut : Cut P) (w : Path) (y : Space P) :
    Diagonal P w ↔ carry P w y = y := by
  obtain ⟨u,rfl⟩ := represents y
  rw [stepAt]
  constructor
  · intro l
    apply Subtype.ext; funext v
    have h := congrFun (congrArg Subtype.val ((base_fixed J tab cl idle w).mp l)) (u++v)
    have t : Diagonal P ((u++v)++w) ↔ Diagonal P (u++v) := by
      simpa only [carry,startAt,completes,List.append_nil] using Iff.of_eq h
    simp only [startAt,completes,← List.append_assoc]
    rw [List.append_assoc] at t
    exact propext ⟨fun p => cut _ _ (t.mp (cut _ _ p)),fun p => cut _ _ (t.mpr (cut _ _ p))⟩
  · intro h
    have l := congrFun (congrArg Subtype.val h) (cube u)
    have q : Diagonal P (cube u ++ (w++u)) ↔ Diagonal P (cube u ++ u) := Iff.of_eq l
    have k : Diagonal P (cube u ++ u) := (strip J tab [] u).mpr idle
    have b := cut _ _ (q.mpr k)
    apply (strip J tab w u).mp
    simpa only [cube,List.append_assoc] using b

theorem unmarked_iff (J : Join m x A P c e) (tab : Table A (prod t)) (h : Marked P c e) :
    Unmarked P c e ↔ Cut P := by
  obtain ⟨idle,cl⟩ := (marked_iff J tab).mp h
  refine ⟨recut,fun a => ⟨Space P,carry P,acts J tab,fun w => ?_⟩⟩
  rw [together]
  exact ⟨fun b => ⟨_,(base_fixed J tab cl idle w).mp b⟩,
    fun ⟨y,b⟩ => (base_free J tab cl idle a w y).mpr b⟩

theorem space_bound (r : Reuse m x) (J : Join m x A P c e) :
    ∃ f : Fin 16 → Space P, ∀ y, ∃ i, f i = y := by
  let l (i : G) := Classical.choose (onto r x (Return.state i))
  refine ⟨fun i => startAt P (l i),fun y => ?_⟩
  obtain ⟨w,rfl⟩ := represents y
  obtain ⟨i,h⟩ := (by decide +kernel : ∀ a b, ∃ i, Return.state i = (a,b))
    (Joint.actual m x w).1 (Joint.actual m x w).2
  have z : Joint.actual m x (l i) = Joint.actual m x w :=
    (Classical.choose_spec (onto r x (Return.state i))).trans h
  refine ⟨i,Subtype.ext ?_⟩
  funext v
  have k : Joint.actual m x (v++l i) = Joint.actual m x (v++w) := by
    rw [at_append,at_append,z]
  simp only [startAt,completes,Diagonal,left,right,J.state _ _ k]

#print axioms marked_iff
#print axioms recut
#print axioms base_free
#print axioms unmarked_iff
#print axioms space_bound
end TwistStudy.Memory.React.Formation.Handoff.Meridian
