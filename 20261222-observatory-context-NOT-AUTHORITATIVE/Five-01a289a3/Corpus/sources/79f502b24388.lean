import SquareWitness

/-! A register sees each command and its own state. Its update need not
be reversible. The decoder may use all final register values jointly. -/
namespace TwistStudy.Memory.Auxiliary
open Joint Return
set_option maxHeartbeats 30000000
set_option maxRecDepth 10000

def apply6 {Y : Type} (f : Y → Y) (x : Y) := f (f (f (f (f (f x)))))
def composed {Y : Type} (f g : Y → Y) (x : Y) := apply6 f (apply6 g x)
def stable {Y : Type} (h : Y → Y) (x : Y) := h (h (h x)) = h (h x)
abbrev R := Fin 3
def table3 (a b c : R) (x : R) := if x = 0 then a else if x = 1 then b else c
theorem identity3 (f g : R → R) (x : R) : stable (composed f g) x := by
  have tab (h : R → R) : h = table3 (h 0) (h 1) (h 2) := by
    funext i
    rcases (by decide : ∀ i : R, i = 0 ∨ i = 1 ∨ i = 2) i with rfl|rfl|rfl <;> rfl
  rw [tab f,tab g]
  exact (by unfold stable; decide +kernel : ∀ a b c d e f x,
    stable (composed (table3 a b c) (table3 d e f)) x) _ _ _ _ _ _ _

abbrev Rule (Y : Type) := Key → Y → Y
def scan {Y : Type} (d : Rule Y) : Path → Y → Y
  | [], x => x
  | i::w, x => d i (scan d w x)

theorem append_scan {Y : Type} (d : Rule Y) (u v : Path) (x : Y) :
    scan d (u++v) x = scan d u (scan d v x) := by
  induction u with
  | nil => rfl
  | cons i u ih => simp only [List.cons_append,scan,ih]

theorem fold_loop {Y : Type} (d : Rule Y) (u v : Path) (x : Y) :
    scan d (loopWord u v) x = composed (scan d u) (scan d v) x := by
  simp only [loopWord,six,twice,append_scan,composed,apply6]

theorem small {Y : Type} (enc : Y → R) (inj : ∀ a b, enc a = enc b → a = b)
    (d : Rule Y) (x : Y) (u v : Path) :
    let w := loopWord u v
    scan d (w++twice w) x = scan d (twice w) x := by
  classical
  let dec (r : R) := if h : ∃ y, enc y = r then Classical.choose h else x
  have left (a : Y) : dec (enc a) = a := by
    have h : ∃ y, enc y = enc a := ⟨a,rfl⟩
    simp only [dec,dite_eq_left h]
    exact inj _ _ (Classical.choose_spec h)
  let e : Rule R := fun i r => enc (d i (dec r))
  have sim (w : Path) : scan e w (enc x) = enc (scan d w x) := by
    induction w with
    | nil => rfl
    | cons i w ih => simp only [scan,ih,e,left]
  intro w
  apply inj
  rw [← sim,← sim]
  simp only [w,twice,append_scan,fold_loop]
  exact identity3 _ _ _

def Resolved {Y : Type} (m : Machine) (x : X) (c : Kit) (read : Path → Y) :=
  ∀ u v, Joint.actual m x u = Joint.actual m x v → read u = read v → Equivalent c u v
def Sufficient (m : Machine) (x : X) (c : Kit) :=
  ∀ u v, Joint.actual m x u = Joint.actual m x v → Equivalent c u v

variable {m : Machine} {t : Bool} {s : Send} {c : Kit}
theorem collision (p : Models c t s) (a : Sensitive c) (bad : ¬ SameLaw c)
    (ok : m.Test) (x : X) :
    ∃ u v, Joint.actual m x u = Joint.actual m x v ∧ ¬ Equivalent c u v ∧
      ∀ (Y : Type) (enc : Y → R), (∀ i j, enc i = enc j → i = j) →
        ∀ (d : Rule Y) y, scan d u y = scan d v y := by
  obtain ⟨l,r,zero,sign⟩ := loop_exists p a bad
  let w := loopWord l r
  refine ⟨w++twice w,twice w,(same m ok x _ _).mpr ?_,?_,fun _ e i d y => small e i d y l r⟩
  · rw [(Joint.append t s _ _).1,show home w = 0 from zero,(unitG _).1]
  · rw [p,twice,(Joint.append _ _ _ _).2,(Joint.append _ _ _ _).2,
        show away t s w = 2 from sign]
    exact (unitE t _).2.2.1

theorem sufficient_iff (p : Models c t s) (a : Sensitive c) (ok : m.Test) (x : X) :
    Sufficient m x c ↔ SameLaw c := by
  constructor
  · intro h
    apply Classical.byContradiction; intro bad
    obtain ⟨u,v,e,d,_⟩ := collision p a bad ok x
    exact d (h u v e)
  · rintro ⟨k,eq⟩ u v e
    exact (eq u v).mpr (congrArg _ ((same m ok x u v).mp e))

-- Arbitrarily many independent components, arbitrary initialization.
theorem bank {I : Type} {Y : I → Type} (enc : ∀ i, Y i → R)
    (inj : ∀ i a b, enc i a = enc i b → a = b) (d : ∀ i, Rule (Y i)) (y : ∀ i, Y i)
    (p : Models c t s) (a : Sensitive c) (ok : m.Test) (x : X) :
    Resolved m x c (fun w i => scan (d i) w (y i)) ↔ Sufficient m x c := by
  constructor
  · intro h
    apply (sufficient_iff p a ok x).mpr
    apply Classical.byContradiction; intro bad
    obtain ⟨u,v,e,n,k⟩ := collision p a bad ok x
    exact n (h u v e (funext fun i => k _ (enc i) (inj i) (d i) (y i)))
  · exact fun h u v e _ => h u v e

#print axioms identity3
#print axioms small
#print axioms collision
#print axioms sufficient_iff
#print axioms bank
end TwistStudy.Memory.Auxiliary
