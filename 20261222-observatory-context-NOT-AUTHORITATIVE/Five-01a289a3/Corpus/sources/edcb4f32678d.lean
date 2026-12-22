import RegisterTable

/-! Construct the missing sign online. One parity can be read from
the current fields, or maintained separately using a second bit. -/
open ObeliskV6.Bridges.QuaternionFourClass
namespace TwistStudy.Memory.Auxiliary
open Joint Return
variable {m : Machine} {t : Bool} {s : Send} {c : Kit}
set_option maxHeartbeats 5000000

def code (t : Bool) (s : Send) := lookup t (Two.vis (s 0)) (Two.vis (s 1)) (Two.vis (s 2))
def toggle (t : Bool) (s : Send) (i : Key) (r : Bool) :=
  sign (s i) ^^ (gate (code t s) i && r)
def pairRule (t : Bool) (s : Send) : Rule (Bool × Bool) := fun i q =>
  (q.1 ^^ parity (code t s) (mark i), q.2 ^^ toggle t s i q.1)
def extra (t : Bool) (s : Send) (w : Path) :=
  sign (away t s w) ^^ adjust (code t s) (home w)

theorem track (t : Bool) (s : Send) (w : Path) :
    scan (pairRule t s) w (false,false) = (parity (code t s) (home w),extra t s w) := by
  have cert := certificate t (Two.vis (s 0)) (Two.vis (s 1)) (Two.vis (s 2))
  induction w with
  | nil =>
    simp only [scan,extra,home,away,code,cert.1.1,cert.1.2]
    rfl
  | cons i w ih =>
    have key : (if i = 0 then Two.vis (s 0) else if i = 1 then Two.vis (s 1)
        else Two.vis (s 2)) = Two.vis (s i) := by
      rcases (by decide : ∀ j : Key, j = 0 ∨ j = 1 ∨ j = 2) i with rfl|rfl|rfl <;> rfl
    rw [scan,ih]
    simp only [pairRule,toggle,extra,home,away,sign_law,visible_word t s w,
      code,(cert.2 i (home w)).1,(cert.2 i (home w)).2,key]
    exact Prod.ext rfl ((by decide : ∀ a b c d e : Bool,
      ((a ^^ b) ^^ (c ^^ d)) = ((a ^^ c ^^ e) ^^ (b ^^ d ^^ e))) _ _ _ _ _)

theorem extra_resolves (p : Models c t s) (ok : m.Test) (x : X) :
    Resolved m x c (extra t s) := by
  intro u v h eq
  have e := (same m ok x u v).mp h
  rw [p]
  apply unique
  · rw [visible_word,visible_word t s v,e]
  · rw [extra,extra,e] at eq
    exact (by decide : ∀ a b k : Bool, (a ^^ k) = (b ^^ k) → a = b) _ _ _ eq

theorem four_states (p : Models c t s) (ok : m.Test) (x : X) :
    Resolved m x c (fun w => scan (pairRule t s) w (false,false)) := by
  intro u v h e
  simp only [track] at e
  exact extra_resolves p ok x u v h (congrArg Prod.snd e)

-- A general field-dependent register, allowing arbitrary updates.
abbrev Update := Key → X → Bool → Bool
def feed (m : Machine) (x : X) (d : Update) (b : Bool) : Path → Bool
  | [] => b
  | i::w => d i (Joint.actual m x w) (feed m x d b w)

theorem read_home (ok : m.Test) (x : X) :
    ∃ read : X → G, ∀ w, read (Joint.actual m x w) = home w := by
  classical
  obtain ⟨r,h⟩ := (fibres (Joint.actual m x) home).mpr (fun u v => (same m ok x u v).mp)
  refine ⟨fun y => if hy : ∃ w, Joint.actual m x w = y then r ⟨y,hy⟩ else 0,fun w => ?_⟩
  simp only [dite_eq_left (show ∃ v, Joint.actual m x v = Joint.actual m x w from ⟨w,rfl⟩)]
  exact h w

theorem coupled (p : Models c t s) (ok : m.Test) (x : X) :
    ∃ probe : X → Bool, ∃ change : Key → Bool → Bool,
      Resolved m x c (feed m x (fun i y b => b ^^ change i (probe y)) false) := by
  obtain ⟨r,h⟩ := read_home ok x
  let d : Update := fun i y b => b ^^ toggle t s i (parity (code t s) (r y))
  refine ⟨fun y => parity (code t s) (r y),toggle t s,?_⟩
  have sim (w) : feed m x d false w = (scan (pairRule t s) w (false,false)).2 := by
    induction w with
    | nil => rfl
    | cons i w ih => simp only [feed,scan,ih,d,h,track,pairRule]
  have e : feed m x d false = extra t s := by
    funext w; rw [sim,track]
  change Resolved m x c (feed m x d false)
  rw [e]; exact extra_resolves p ok x

#print axioms track
#print axioms extra_resolves
#print axioms four_states
#print axioms read_home
#print axioms coupled
end TwistStudy.Memory.Auxiliary
