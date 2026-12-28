import FaceThreshold

/-! Only the vanishing of departure is retained on moving the cut.
The actual depth may change. Three lateral points force at least one
such change in a faithful chart, since the centre has only two values
in an order-sensitive transport quotient. -/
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

def Cut (P : Chart) := ∀ u v, Diagonal P (u ++ v) → Diagonal P (v ++ u)
def Motion (P : Chart) := ∃ u v, Diagonal P (u ++ v) ∧ Diagonal P (v ++ u) ∧
  P (u ++ v) ≠ P (v ++ u)

theorem stationary (r : Reuse m x) (z : FaithfulPoint m x P)
    (p : Models c t s) (a : CommonBit m x c)
    (fixed : ∀ u v, Diagonal P (u++v) → P (u++v) = P (v++u)) (l : Diagonal P w) :
    away t s w = 0 ∨ away t s w = 2 := by
  obtain ⟨sens,suf⟩ := (shares_iff r p).mp a
  have central (i : E) : prod t i (away t s w) = prod t (away t s w) i := by
    obtain ⟨u,e⟩ := onto8 ((sensitive p).mp sens) i
    obtain ⟨y,g⟩ := wordOn m u (Joint.actual m x w)
    obtain ⟨v,b⟩ := onto r x y
    have same : Joint.actual m x (u++v) = Joint.actual m x w := by
      rw [at_append,show Joint.actual m x v = y from b]; exact g
    have f := (z _ _).mpr same
    have dia : Diagonal P (u++v) := by unfold Diagonal left right; rw [f]; exact l
    have h := (z _ _).mp (fixed _ _ dia)
    have uv := (p _ _).mp (suf _ _ same)
    have vu := (p _ _).mp (suf _ _ h)
    rw [(Joint.append _ _ _ _).2,e] at uv
    rw [(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2,e] at vu
    rw [← uv]
    exact (by decide +kernel : ∀ t i j, prod t i j = prod t j i →
      prod t i (prod t i j) = prod t (prod t i j) i) _ _ _ vu
  exact (by decide : ∀ t i, prod t 1 i = prod t i 1 → prod t 4 i = prod t i 4 →
    i = 0 ∨ i = 2) _ _ (central 1) (central 4)

theorem small_face (r : Reuse m x) (z : FaithfulPoint m x P)
    (p : Models c t s) (a : CommonBit m x c) (q : FromKit c f)
    (fixed : ∀ u v, Diagonal P (u++v) → P (u++v) = P (v++u))
    (side : ∀ w, Diagonal P w → left P w = f w) : Narrow (left P) (right P) := by
  obtain ⟨u,d⟩ := onto8 ((sensitive p).mp ((shares_iff r p).mp a).1) 2
  refine ⟨f [],f u,fun w e => ?_⟩
  rw [side w e]
  rcases stationary r z p a fixed e with h|h
  · exact .inl (q _ _ ((p _ _).mpr h))
  · exact .inr (q _ _ ((p _ _).mpr (h.trans d.symm)))

theorem motion (r : Reuse m x) (J : Join m x A P c e) (tab : Table A (prod t))
    (z : FaithfulPoint m x P) (cut : Cut P) (n : ¬Narrow (left P) (right P)) : Motion P := by
  apply Classical.byContradiction; intro no
  have fixed (u v) (l : Diagonal P (u++v)) : P (u++v) = P (v++u) :=
    Classical.byContradiction fun a => no ⟨u,v,l,cut _ _ l,a⟩
  obtain ⟨u,v,h⟩ := test_of_faithful z
  apply n
  by_cases a : left P (u++v) = left P (v++u)
  · obtain ⟨_,p⟩ := (realizations tab).1 e J.second
    have b : right P (u++v) ≠ right P (v++u) := fun l => h ((ext _ _ _).mpr ⟨a,l⟩)
    exact small_face r z p (shared r p J.vertical (states J).2 ⟨[],u,v,b⟩)
      J.vertical fixed (fun _ l => l)
  · obtain ⟨_,p⟩ := (realizations tab).1 c J.first
    exact small_face r z p (shared r p J.radial (states J).1 ⟨[],u,v,a⟩)
      J.radial fixed (fun _ _ => rfl)

theorem cut_options (r : Reuse m x) (J : Join m x A P c e) (tab : Table A (prod t))
    (z : FaithfulPoint m x P) (mo : Motion P) : Options m x A := by
  obtain ⟨u,v,l,k,ne⟩ := mo
  obtain ⟨s,p⟩ := (realizations tab).1 c J.first
  obtain ⟨_,q⟩ := (realizations tab).1 e J.second
  have ll : left P (u++v) ≠ left P (v++u) :=
    fun a => ne ((ext _ _ _).mpr ⟨a,(Eq.symm l).trans (a.trans k)⟩)
  have rr : right P (u++v) ≠ right P (v++u) :=
    fun a => ll (Eq.trans l (a.trans (Eq.symm k)))
  refine ⟨c,e,J.first,J.second,shared r p J.radial (states J).1 ⟨[],u,v,ll⟩,
    shared r q J.vertical (states J).2 ⟨[],u,v,rr⟩,?_⟩
  apply Classical.byContradiction
  intro no
  apply (by decide : ¬16 ≤ 8)
  apply width (wide_faithful r z) (away t s)
  intro i j eq
  have a := (p i j).mpr eq
  exact (ext _ _ _).mpr ⟨J.radial _ _ a,J.vertical _ _
    (Classical.byContradiction fun t => no ⟨i,j,a,t⟩)⟩

#print axioms stationary
#print axioms small_face
#print axioms motion
#print axioms cut_options
end TwistStudy.Memory.React.Formation.Handoff.Meridian
