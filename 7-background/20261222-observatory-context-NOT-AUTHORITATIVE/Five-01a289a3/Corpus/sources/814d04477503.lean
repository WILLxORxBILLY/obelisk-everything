import AxisWitness

/-! Remove product closure, cut invariance and even the existence of an old coincidence. At a given visible displacement, every old coincidence must have the same parity. Complete this partial function. Arbitrary completions need not preserve multiplication. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React.Formation.Handoff.Meridian
open Privilege Joint Circuit.Routes Auxiliary
set_option maxHeartbeats 12000000
set_option maxRecDepth 6000
variable {m : Return.Machine} {x : Point} {c e : Kit} {k : Bool} {A : Dec}
variable {P : Chart} {i : Fin 4} {j : Key} {b : Bool}
variable {F : Bulk} {z₀ : G} {a₀ : Fin 4} {l₀ : I}

theorem parity_unique (reg : m.Regular) (q : Quotients c e k)
    (J : Join m x A P c e) (p : FaithfulPoint m x P) {u v : Path}
    (h : EqualFeet P u) (t : EqualFeet P v) (e : visibleAt u = visibleAt v) :
    aa (home u) = aa (home v) := by
  by_cases a : aa (home u) = aa (home v)
  · exact a
  have shared : ∀ k g l, Context.visible g = Context.visible l → aa g ≠ aa l →
      project k g = project k l ∨ project (!k) g = project (!k) l := by decide +kernel
  have du := (together _ _).mp h
  have dv := (together _ _).mp t
  have eq : P u = P v := by
    apply (ext _ _ _).mpr
    rcases shared k _ _ e a with y|y
    · have f := J.radial _ _ ((q.1 _ _).mpr y)
      exact ⟨f,(Eq.symm du).trans (f.trans dv)⟩
    · have f := J.vertical _ _ ((q.2 _ _).mpr y)
      exact ⟨(Eq.trans du f).trans (Eq.symm dv),f⟩
  exact congrArg aa ((Joint.same m (m.regular_iff.mpr reg) x u v).mp ((p _ _).mp eq))

abbrev Pattern := Fin 4 → Bool
def Compatible (P : Chart) (f : Pattern) :=
  ∀ w, EqualFeet P w → f (visibleAt w) = parity w
def TotalPattern (P : Chart) (f : Pattern) :=
  ∀ w, EqualFeet P w ↔ f (visibleAt w) = parity w

theorem partial_pattern (reg : m.Regular) (q : Quotients c e k)
    (J : Join m x A P c e) (p : FaithfulPoint m x P) : ∃ f, Compatible P f := by
  classical
  refine ⟨fun j => decide (∃ w, EqualFeet P w ∧ visibleAt w = j ∧ parity w = true),?_⟩
  intro w h
  apply Bool.eq_iff_iff.mpr
  rw [decide_eq_true_eq]
  refine ⟨?_,fun a => ⟨w,h,rfl,a⟩⟩
  rintro ⟨v,l,y,a⟩
  rw [parity_home,parity_unique reg q J p h l y.symm,← parity_home]
  exact a

def moveSign (b : Bool) (g : G) := if b then gmul tt g else g
def adjust (f : Pattern) (g : G) := moveSign (f (Context.visible g)) g
def adjusted (f : Pattern) (w : Path) := spell (adjust f (home w))
def changeReading (P : Chart) (f : Pattern) : Chart := fun w => P (adjusted f w)

theorem twice_adjust (f : Pattern) (g : G) : adjust f (adjust f g) = g := by
  have step : ∀ b g, Context.visible (moveSign b g) = Context.visible g ∧
      moveSign b (moveSign b g) = g := by decide +kernel
  unfold adjust; rw [(step _ _).1,(step _ _).2]

theorem kit_adjust (f : Pattern) (k : Bool) {g l : G} (h : project k g = project k l) :
    project k (adjust f g) = project k (adjust f l) := by
  have e : Context.visible g = Context.visible l :=
    (by decide +kernel : ∀ k g l, project k g = project k l →
      Context.visible g = Context.visible l) _ _ _ h
  unfold adjust; rw [e]
  exact (by decide +kernel : ∀ k b g l, project k g = project k l →
    project k (moveSign b g) = project k (moveSign b l)) _ _ _ _ h

theorem twice_read (reg : m.Regular) (J : Join m x A P c e) (f : Pattern) (w : Path) :
    changeReading P f (adjusted f w) = P w := by
  apply J.state
  rw [Joint.same m (m.regular_iff.mpr reg),adjusted,reach,adjusted,reach,twice_adjust]

theorem adjusted_join (reg : m.Regular) (q : Quotients c e k)
    (J : Join m x A P c e) (p : FaithfulPoint m x P) (f : Pattern) :
    Join m x A (changeReading P f) c e ∧ FaithfulPoint m x (changeReading P f) ∧
      (Feet P → Feet (changeReading P f)) := by
  have faithful : FaithfulPoint m x (changeReading P f) := by
    intro u v
    rw [changeReading,changeReading,p,Joint.same m (m.regular_iff.mpr reg),
      Joint.same m (m.regular_iff.mpr reg),adjusted,adjusted,reach,reach]
    exact ⟨fun l => (twice_adjust _ _).symm.trans
      ((congrArg (adjust f) l).trans (twice_adjust _ _)),congrArg _⟩
  refine ⟨⟨fun w => J.bounds (adjusted f w),fun u v => (faithful _ _).mpr,J.first,J.second,
    ?_,?_⟩,faithful,?_⟩
  · intro u v h
    apply J.radial (adjusted f u) (adjusted f v)
    rw [q.1,adjusted,adjusted,reach,reach]
    exact kit_adjust f k ((q.1 u v).mp h)
  · intro u v h
    apply J.vertical (adjusted f u) (adjusted f v)
    rw [q.2,adjusted,adjusted,reach,reach]
    exact kit_adjust f _ ((q.2 u v).mp h)
  · intro d w
    obtain ⟨⟨u,a⟩,⟨v,b⟩⟩ := d (adjusted f w)
    exact ⟨⟨_,(twice_read reg J f u).trans a⟩,⟨_,(twice_read reg J f v).trans b⟩⟩

theorem adjusted_graph (f : Pattern) (w : Path) :
    Graph 0 (home (adjusted f w)) ↔ f (visibleAt w) = parity w := by
  rw [adjusted,reach,adjust,parity_home]
  exact (by unfold Graph; decide +kernel : ∀ b g, Graph 0 (moveSign b g) ↔
    b = decide (aa g = 1)) _ _

theorem any_run {f : Pattern} (p : TotalPattern P f) : Runs P := by
  apply one_run
  intro s b i
  rw [p,p,parity_home,parity_home]
  have aux : ∀ g l, l = gmul tt g ∨ l = gmul z (gmul tt g) →
      f (Context.visible g) ≠ decide (aa g = 1) → f (Context.visible l) = decide (aa l = 1) := by
    intro g l r
    have v : Context.visible l = Context.visible g := (by decide +kernel : ∀ g l,
      l = gmul tt g ∨ l = gmul z (gmul tt g) → Context.visible l = Context.visible g) _ _ r
    rw [v]
    exact (by decide +kernel : ∀ g l b, l = gmul tt g ∨ l = gmul z (gmul tt g) →
      b ≠ decide (aa g = 1) → b = decide (aa l = 1)) _ _ _ r
  exact aux _ _ (repeated s b i)

#print axioms parity_unique
#print axioms partial_pattern
#print axioms twice_adjust
#print axioms kit_adjust
#print axioms twice_read
#print axioms adjusted_join
#print axioms adjusted_graph
#print axioms any_run
end TwistStudy.Memory.React.Formation.Handoff.Meridian
