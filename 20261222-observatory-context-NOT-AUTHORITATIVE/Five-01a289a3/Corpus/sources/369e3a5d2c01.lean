import HistoryAccess

/-! Any single Boolean sensor that separates even one previously
identified pair suffices, with a calibrated reading. Move the current
pair to that pair by a common prefix, query once, undo the prefix in
both branches, and use only the original commands. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.React
open Joint Return Privilege Auxiliary Circuit
variable {m : Machine} {x y z : X} {d u v : Path} {i j k : Key}
set_option maxHeartbeats 6000000
open Circuit.Routes
variable {c : Kit} {t : Bool} {s : Send} {A : Dec}
set_option synthInstance.maxSize 4096

variable {view : X → E} {q : X → Bool} {mode : Bool}

def other (mode : Bool) : G := if mode then 12 else 8

theorem translate (k : Bool) (a b g : G) (e : project k a = project k b) (ne : a ≠ b) :
    gmul (gmul a (rev (Joint.sec (project k g)))) g = if aa g = 1 then b else a := by
  have eq : gmul a (other k) = b :=
    (by decide +kernel : ∀ k a b, project k a = project k b → a ≠ b → gmul a (other k) = b)
      _ _ _ e ne
  have base : gmul (rev (Joint.sec (project k g))) g = if aa g = 1 then other k else 0 :=
    (by decide +kernel : ∀ k g, gmul (rev (Joint.sec (project k g))) g =
      if aa g = 1 then other k else 0) _ _
  rw [gmul_assoc,base]
  split
  · exact eq
  · exact (unitG _).2.1

theorem choose_probe (r : Reuse m x) (ok : m.Test)
    (cal : ∀ w, view (act m w x) = project mode (home w)) (sep : Splits view q) :
    ∃ probe : E → Path, ∃ yes : Bool, ∀ w, let y := act m w x
      q (act m (probe (view y)) y) = yes ↔ aa (home w) = 1 := by
  obtain ⟨u,v,e,n⟩ := sep
  obtain ⟨a,rfl⟩ := onto r x u
  obtain ⟨b,rfl⟩ := onto r x v
  rw [cal,cal] at e
  have ne : home a ≠ home b := fun eq => n (congrArg q ((same m ok x a b).mpr eq))
  let probe := fun label => spell (gmul (home a) (rev (Joint.sec label)))
  refine ⟨probe,q (act m b x),fun w => ?_⟩
  dsimp only
  have move : act m (probe (view (act m w x))) (act m w x) =
      if aa (home w) = 1 then act m b x else act m a x := by
    rw [cal]
    have t : home (probe (project mode (home w)) ++ w) =
        if aa (home w) = 1 then home b else home a := by
      rw [(Joint.append false (wired false) _ _).1]
      unfold probe; rw [reach,translate _ _ _ _ e ne]
    unfold act
    rw [← at_append]
    split at t <;> rename_i h
    · rw [ite_eq_left h]; exact (same m ok x _ _).mpr t
    · rw [ite_eq_right h]; exact (same m ok x _ _).mpr t
  rw [move]
  split <;> grind

def single (d : Path) (probe undo : E → Path) (yes : Bool) : Plan :=
  .look fun e => .write (probe e)
    (.ask (.write (undo e) (if yes then .write d .stop else .stop))
          (.write (undo e) (if yes then .stop else .write d .stop)))

theorem once (r : Reuse m x) (h : Swap m i j d) (reg : m.Regular)
    (cal : ∀ w, view (act m w x) = project mode (home w)) (sep : Splits view q) :
    ∃ probe undo yes, (∀ e y, act m (undo e) (act m (probe e) y) = y) ∧
      Implements m x d (execute m view q (single d probe undo yes)) := by
  have ok := m.regular_iff.mpr reg
  obtain ⟨probe,yes,test⟩ := choose_probe r ok cal sep
  let undo := fun e => Classical.choose (inverse r (probe e))
  have back (e) : ∀ y, act m (undo e) (act m (probe e) y) = y :=
    (Classical.choose_spec (inverse r (probe e))).1
  obtain ⟨f,impl⟩ := (switch_iff r h).mpr reg
  refine ⟨probe,undo,yes,back,?_⟩
  suffices e : execute m view q (single d probe undo yes) = f by rw [e]; exact impl
  funext y
  have run : execute m view q (single d probe undo yes) y =
      if q (act m (probe (view y)) y) = yes then act m d y else y := by
    unfold single
    cases yes <;> simp only [execute,back] <;> cases q (act m (probe (view y)) y) <;> rfl
  rw [run]
  obtain ⟨w,rfl⟩ := onto r x y
  rw [run_switch impl]
  split
  · rename_i yesBit
    have e := (test w).mp yesBit
    unfold act; rw [← at_append]
    apply (same m ok x _ _).mpr
    rw [(Joint.append false (wired false) _ _).1,label ok h,action ok h,shear,ite_eq_left e]
  · rename_i noBit
    have e := mt (test w).mpr noBit
    apply (same m ok x _ _).mpr
    rw [action ok h,shear,ite_eq_right e]

theorem access_iff (r : Reuse m x) (h : Swap m i j d) (p : Models c t s)
    (b : CommonBit m x c) (lab : Labelled m x c view)
    (cal : ∀ w, view (act m w x) = project mode (home w)) (reg : m.Regular) :
    (∃ pl, Implements m x d (execute m view q pl)) ↔ Splits view q := by
  constructor
  · rintro ⟨pl,z⟩
    exact need_sensor r h p b lab z
  · intro sep
    obtain ⟨a,u,l,_,work⟩ := once r h reg cal sep
    exact ⟨_,work⟩

#print axioms translate
#print axioms choose_probe
#print axioms once
#print axioms access_iff
end TwistStudy.Memory.React
