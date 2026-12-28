import InnerAction

/-! Access model. A controller may use any finite succession of original
word operations, branch on the first transport class and ask a specified
Boolean question of the current fields. The state supplied to it is
the current endpoint alone. Branching and sensing are additional
capabilities, kept separate from the original composition laws. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React
open Joint Return Privilege Auxiliary Circuit
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000
open Circuit.Routes
variable {c : Kit} {t : Bool} {s : Send} {A : Dec}
set_option synthInstance.maxSize 4096

def Labelled (m : Machine) (x : X) (c : Kit) (view : X → E) :=
  ∀ u v, Equivalent c u v ↔ view (act m u x) = view (act m v x)

inductive Plan where
  | stop
  | write (w : Path) (tail : Plan)
  | look (branches : E → Plan)
  | ask (yes no : Plan)

def execute (m : Machine) (view : X → E) (q : X → Bool) : Plan → Move
  | .stop, y => y
  | .write w rest, y => execute m view q rest (act m w y)
  | .look b, y => execute m view q (b (view y)) y
  | .ask a b, y => if q y then execute m view q a y else execute m view q b y

def Splits (view : X → E) (q : X → Bool) :=
  ∃ y z, view y = view z ∧ q y ≠ q z

theorem congruent (r : Reuse m x) (p : Models c t s) {view : X → E}
    (lab : Labelled m x c view) {q : X → Bool} (n : ¬Splits view q) (pl : Plan) :
    ∀ y z, view y = view z →
      view (execute m view q pl y) = view (execute m view q pl z) := by
  induction pl with
  | stop => exact fun _ _ e => e
  | write w rest ih =>
    intro y z e
    apply ih
    obtain ⟨u,rfl⟩ := onto r x y
    obtain ⟨v,rfl⟩ := onto r x z
    have eq := (p _ _).mp ((lab _ _).mpr e)
    have a : Equivalent c (w ++ u) (w ++ v) := by
      rw [p,(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2,eq]
    have b := (lab _ _).mp a
    unfold act at b; rw [at_append,at_append] at b; exact b
  | look b ih =>
    intro y z e
    simp only [execute,e]
    exact ih _ y z e
  | ask a b ia ib =>
    intro y z e
    have same : q y = q z := Classical.byContradiction (fun f => n ⟨y,z,e,f⟩)
    simp only [execute,same]
    split
    · exact ia y z e
    · exact ib y z e

theorem need_sensor (r : Reuse m x) (h : Swap m i j d) (p : Models c t s)
    (b : CommonBit m x c) {view : X → E} (lab : Labelled m x c view)
    {q : X → Bool} {pl : Plan} (ok : Implements m x d (execute m view q pl)) : Splits view q := by
  obtain ⟨u,v,e,n⟩ := (different r h p b).1
  apply Classical.byContradiction
  intro no
  have a := congruent r p lab no pl _ _ ((lab u v).mp e)
  rw [run_switch ok,run_switch ok] at a
  exact n ((equiv_after _ _ _ _).mpr ((lab _ _).mpr a))

theorem calibrate (r : Reuse m x) (ok : m.Test) (k : Bool) :
    ∃ view : X → E, ∀ w, view (act m w x) = project k (home w) := by
  let word := fun y => Classical.choose (onto r x y)
  have good (y) : act m (word y) x = y := Classical.choose_spec (onto r x y)
  exact ⟨fun y => project k (home (word y)),fun w =>
    congrArg _ ((same m ok x _ w).mp (good _))⟩

theorem calibrated (r : Reuse m x) (p : Models c t s) (b : CommonBit m x c)
    (reg : m.Regular) :
    ∃ view : X → E, Labelled m x c view ∧
      ∃ k, ∀ w, view (act m w x) = project k (home w) := by
  have ok := m.regular_iff.mpr reg
  obtain ⟨k,h⟩ := (Joint.exact p ok x ((shares_iff r p).mp b).1).1.mp b
  obtain ⟨view,v⟩ := calibrate r ok k
  exact ⟨view,fun u w => by rw [v,v,h],k,v⟩

#print axioms congruent
#print axioms need_sensor
#print axioms calibrated
#print axioms calibrate
end TwistStudy.Memory.React
