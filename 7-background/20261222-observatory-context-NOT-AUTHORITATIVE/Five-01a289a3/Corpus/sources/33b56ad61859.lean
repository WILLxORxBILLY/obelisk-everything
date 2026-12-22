import AxisBands

/-! Extending a set of coincidences to a full graph on the very same machine and kits. Both old depth readings remain separately recoverable. Each old coincidence keeps its exact rational point. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j : Key} {b : Bool}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}

open ObeliskV6.Bridges.QuaternionBoundaries (emb)

def FreshIn (r : Rat) := 0 < r ∧ r ≤ 1

theorem below_list (L : List Rat) : ∃ r : Rat, FreshIn r ∧ ∀ a ∈ L, 0 < a → r < a := by
  induction L with
  | nil => exact ⟨1,by unfold FreshIn; decide,by simp⟩
  | cons a L ih =>
    obtain ⟨r,⟨p,l⟩,h⟩ := ih
    by_cases y : 0 < a ∧ a ≤ r
    · refine ⟨a/2,⟨by grind,by grind⟩,fun b e u => ?_⟩
      rcases List.mem_cons.mp e with rfl|k
      · grind
      · have := h b k u; grind
    · refine ⟨r,⟨p,l⟩,fun b e u => ?_⟩
      rcases List.mem_cons.mp e with rfl|k
      · grind
      · exact h b k u

theorem extend_levels (f : E → Rat) (keep : E → Prop) (ok : ∀ a, FreshIn (f a))
    (inj : ∀ a b, keep a → keep b → f a = f b → a = b) :
    ∃ F : E → Rat, (∀ a, FreshIn (F a)) ∧ (∀ a, keep a → F a = f a) ∧
      ∀ a b, F a = F b → a = b := by
  classical
  have aux (L : List E) : ∃ F : E → Rat, (∀ a, FreshIn (F a)) ∧
      (∀ a, keep a → F a = f a) ∧
      ∀ a b, (keep a ∨ a ∈ L) → (keep b ∨ b ∈ L) → F a = F b → a = b := by
    induction L with
    | nil => exact ⟨f,ok,fun _ _ => rfl,by simpa using inj⟩
    | cons x L ih =>
      obtain ⟨F,w,p,g⟩ := ih
      by_cases k : keep x
      · refine ⟨F,w,p,fun a b h j => g a b ?_ ?_⟩ <;> simp only [List.mem_cons] at * <;> grind
      obtain ⟨r,o,h⟩ := below_list ((List.finRange 8).map F)
      have small (a : E) : r ≠ F a := by
        have y := h (F a) (List.mem_map.mpr ⟨a,by simp,rfl⟩) (w a).1
        grind
      refine ⟨fun a => if a = x then r else F a,fun a => ?_,fun a j => ?_,?_⟩
      · simp only; split; exact o; exact w a
      · simp [show a ≠ x by grind,p a j]
      · intro a b u v
        simp only [List.mem_cons] at u v
        simp only; split <;> split <;> grind
  obtain ⟨F,w,p,h⟩ := aux (List.finRange 8)
  exact ⟨F,w,p,fun a b => h a b (.inr (by simp)) (.inr (by simp))⟩

def place (i : Fin 4) (x : E) := emb i (toQ x)
def tagAt (i : Fin 4) (k : Bool) (g : G) := if k then code i g else project false g

theorem atlas :
    (∀ i k g h, tagAt i k g = tagAt i k h ↔ project k g = project k h) ∧
    (∀ i k x, tagAt i k (place i x) = x) ∧
    (∀ i k g, tagAt i k g = tagAt i (!k) g ↔ Graph i g) ∧
    (∀ i k g, Graph i g → place i (tagAt i k g) = g) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro i k g h; cases k
    · rfl
    · exact code_eq i g h
  · decide +kernel
  · unfold Graph; decide +kernel
  · unfold Graph; decide +kernel

def paint (i : Fin 4) (k : Bool) (f : E → Rat) :=
  point (fun w => f (tagAt i k (home w))) (fun w => f (tagAt i (!k) (home w)))

def ExtendsPoints (P Q : Chart) :=
  (∀ w, EqualFeet P w → Q w = P w) ∧
  (∀ u v, left Q u = left Q v → left P u = left P v) ∧
  ∀ u v, right Q u = right Q v → right P u = right P v

theorem painted (reg : m.Regular) (x : Point) (q : Quotients c e k)
    (tab : Table A H) (l : Joint.Legal A c) (y : Joint.Legal A e)
    (i : Fin 4) (f : E → Rat) (ok : ∀ a, FreshIn (f a))
    (inj : ∀ a b, f a = f b → a = b) :
    Candidate m x A c e (paint i k f) ∧ Shape (paint i k f) i ∧ Coordinates (paint i k f) k := by
  have eq (a b : E) : f a = f b ↔ a = b := ⟨inj _ _,congrArg f⟩
  have C : Coordinates (paint i k f) k := by
    unfold Coordinates paint; rw [(coords _ _).1,(coords _ _).2]
    exact ⟨fun _ _ => (eq _ _).trans (atlas.1 _ _ _ _),fun _ _ => (eq _ _).trans (atlas.1 _ _ _ _)⟩
  have shape : Shape (paint i k f) i := by
    intro u; unfold Diagonal paint; rw [(coords _ _).1,(coords _ _).2,eq,atlas.2.2.1]
  have feet : Feet (paint i k f) := by
    rw [feet_iff]; unfold paint; rw [(coords _ _).1,(coords _ _).2]
    intro u
    refine ⟨⟨spell (place i (tagAt i k (home u))),?_⟩,
      ⟨spell (place i (tagAt i (!k) (home u))),?_⟩⟩ <;> simp only [reach,atlas.2.1,and_self]
  have J : Join m x A (paint i k f) c e := by
    refine ⟨?_,fun u v => (exact_point C reg x u v).mpr,l,y,
      fun u v h => (C.1 _ _).mpr ((q.1 u v).mp h),fun u v h => (C.2 _ _).mpr ((q.2 u v).mp h)⟩
    unfold Inside paint; rw [(coords _ _).1,(coords _ _).2]
    exact fun _ => ⟨ok _,ok _⟩
  have cl := of_graph shape
  have mr := (marked_iff (t := true) J tab).mpr ⟨graph_idle shape,cl⟩
  have um := (unmarked_iff (t := true) J tab mr).mpr (graph_cut shape)
  have diff : ∀ k, project k (home ([0]++[1])) ≠ project k (home ([1]++[0])) := by decide +kernel
  refine ⟨⟨J,exact_point C reg x,feet,cl,⟨[0],[1],?_⟩,⟨[0],[1],?_⟩,um,_,shape_seam shape⟩,shape,C⟩
  · rw [Ne,C.1]; exact diff _
  · rw [Ne,C.2]; exact diff _

theorem extend_to (reg : m.Regular) (q : Quotients c e k) (tab : Table A H)
    (J : Join m x A P c e) (p : FaithfulPoint m x P)
    (inc : ∀ w, EqualFeet P w → Graph i (home w)) :
    ∃ Q, Candidate m x A c e Q ∧ ExtendsPoints P Q ∧ Shape Q i ∧ Runs Q := by
  let path := fun a => spell (place i a)
  let keep := fun a => Diagonal P (path a)
  let f := fun a => left P (path a)
  have inject (a b) (ha : keep a) (hb : keep b) (eq : f a = f b) : a = b := by
    have same := (ext P (path a) (path b)).mpr ⟨eq,(Eq.symm ha).trans (eq.trans hb)⟩
    have v := (Joint.same m (m.regular_iff.mpr reg) x _ _).mp ((p _ _).mp same)
    unfold path at v
    rw [reach,reach] at v
    exact (atlas.2.1 i k a).symm.trans ((congrArg (tagAt i k) v).trans (atlas.2.1 i k b))
  obtain ⟨F,ofF,old,inj⟩ := extend_levels f keep (fun a => (J.bounds (path a)).1) inject
  obtain ⟨cand,shape,C⟩ := painted reg x q tab J.first J.second i F ofF inj
  refine ⟨_,cand,⟨?_,fun u v l => J.radial u v ((q.1 u v).mpr ((C.1 u v).mp l)),
    fun u v l => J.vertical u v ((q.2 u v).mpr ((C.2 u v).mp l))⟩,shape,
    run_of_sound cand.1 reg q cand.2.1 (cert_probe shape k)⟩
  intro w h
  have g := inc w h
  have d := (together P w).mp h
  have eq : P (path (tagAt i k (home w))) = P w := by
    apply J.state
    apply (Joint.same m (m.regular_iff.mpr reg) x _ _).mpr
    unfold path
    rw [reach,atlas.2.2.2 i k _ g]
  have u : keep (tagAt i k (home w)) := by
    unfold keep Diagonal left right; rw [eq]; exact d
  have y : left (paint i k F) w = left P w := by
    unfold paint; rw [(coords _ _).1]
    change F (tagAt i k (home w)) = _
    rw [old _ u]; unfold f left; rw [eq]
  exact Obelisk.pair_injective _ _ y ((Eq.symm ((shape w).mpr g)).trans (y.trans d))
    (Subsingleton.elim _ _)

#print axioms below_list
#print axioms extend_levels
#print axioms atlas
#print axioms painted
#print axioms extend_to
end TwistStudy.Memory.React.Formation.Handoff.Meridian
