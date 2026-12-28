import Return

/-!
Appending an unread register changes which full states can return without
changing any answer, even in finite experiments that choose later questions
from earlier answers. The state includes the unread register.
-/
set_option autoImplicit false
namespace ChangeQuestion.Clock
open Return

variable {Q H C R : Type} (M : Machine Q H)

section Extension
variable (tick : Q → C → C)

def extend : Machine Q (H × C) where
  answer q s := M.answer q s.1
  step q s := (M.step q s.1, tick q s.2)

theorem project (s : H × C) (w : List Q) :
    (go (extend M tick) s w).1 = go M s.1 w := by
  induction w generalizing s with
  | nil => rfl
  | cons q w ih => exact ih ((extend M tick).step q s)

theorem answers (s : H × C) (w : List Q) (q : Q) :
    (extend M tick).answer q (go (extend M tick) s w) = M.answer q (go M s.1 w) :=
  congrArg (M.answer q) (project M tick s w)

theorem differences (s : H × C) (w : List Q) (q r : Q) :
    diff (extend M tick) (go (extend M tick) s w) q r = diff M (go M s.1 w) q r :=
  congrArg (fun t => diff M t q r) (project M tick s w)

theorem agrees (s : H × C) (w : List Q) :
    Agrees (extend M tick) M s s.1 w :=
  fun u q r _ _ => differences M tick s u q r

/-- The complete answer function includes all possible histories. -/
def profile (s : H) (w : List Q) (q : Q) := M.answer q (go M s w)

theorem profile_eq (s : H × C) :
    profile (extend M tick) s = profile M s.1 := by
  funext w q
  exact answers M tick s w q

/-- Even joint tests of arbitrarily many words at one reused starting
state see exactly the same possible complete answer functions. -/
theorem support (initial : C) (test : (List Q → Q → Bool) → Prop) :
    (∃ s, test (profile (extend M tick) s)) ↔ ∃ s, test (profile M s) := by
  constructor
  · rintro ⟨s,h⟩
    rw [profile_eq] at h
    exact ⟨s.1,h⟩
  · rintro ⟨s,h⟩
    exact ⟨(s,initial),by rw [profile_eq]; exact h⟩

/-- Leaves may record any result, including the full ordered transcript. -/
inductive Experiment (Q R : Type)
  | done (result : R)
  | ask (q : Q) (next : Bool → Experiment Q R)

def run : Experiment Q R → H → R
  | .done r, _ => r
  | .ask q next, s => run (next (M.answer q s)) (M.step q s)

theorem adaptive (e : Experiment Q R) (s : H × C) :
    run (extend M tick) e s = run M e s.1 := by
  induction e generalizing s with
  | done => rfl
  | ask q next ih => exact ih (M.answer q s.1) ((extend M tick).step q s)

theorem adaptive_support (initial : C) (e : Experiment Q R) (result : R) :
    (∃ s, run (extend M tick) e s = result) ↔ ∃ s, run M e s = result := by
  constructor
  · rintro ⟨s,h⟩
    exact ⟨s.1,(adaptive M tick e s).symm.trans h⟩
  · rintro ⟨s,h⟩
    exact ⟨(s,initial),(adaptive M tick e (s,initial)).trans h⟩

end Extension

def clock := extend M (fun _ (n : Nat) => n + 1)

theorem clock_go (s : H × Nat) (w : List Q) :
    go (clock M) s w = (go M s.1 w, s.2 + w.length) := by
  induction w generalizing s with
  | nil => rfl
  | cons q w ih =>
    rw [go, ih, go]
    apply Prod.ext
    · rfl
    · change s.2 + 1 + w.length = s.2 + (q::w).length
      simp only [List.length_cons]
      omega

theorem no_nonempty_return (s : H × Nat) (w : List Q) (ne : w ≠ []) :
    go (clock M) s w ≠ s := by
  rw [clock_go]
  intro h
  have eq : s.2 + w.length = s.2 := congrArg Prod.snd h
  exact ne (List.length_eq_zero_iff.mp (by omega))

theorem no_return [Nonempty Q] (s : H × Nat) : ¬ Returns (clock M) s := by
  obtain ⟨q⟩ := ‹Nonempty Q›
  intro back
  obtain ⟨w,h⟩ := back [q]
  exact no_nonempty_return M s ([q] ++ w) (by simp) h

/-- A single unread bit suffices to prevent return to a designated
initial layer. This extension is finite whenever the original is. -/
def flag := extend M (fun _ (_ : Bool) => true)

theorem flag_go (s : H × Bool) (q : Q) (w : List Q) :
    go (flag M) s (q :: w) = (go M s.1 (q :: w), true) := by
  induction w generalizing s q with
  | nil => rfl
  | cons r w ih => exact ih ((flag M).step q s) r

theorem flag_no_return [Nonempty Q] (s : H) : ¬ Returns (flag M) (s,false) := by
  obtain ⟨q⟩ := ‹Nonempty Q›
  intro back
  obtain ⟨w,h⟩ := back [q]
  change go (flag M) (s,false) (q::w) = (s,false) at h
  rw [flag_go] at h
  have impossible : true = false := congrArg Prod.snd h
  contradiction

theorem flag_finite (states : List H) (cover : ∀ s, s ∈ states) (t : H × Bool) :
    t ∈ states.map (fun s => (s,false)) ++ states.map (fun s => (s,true)) := by
  obtain ⟨s,b⟩ := t
  cases b
  · exact List.mem_append_left _ (List.mem_map.mpr ⟨s,cover s,rfl⟩)
  · exact List.mem_append_right _ (List.mem_map.mpr ⟨s,cover s,rfl⟩)

/-- Integer time preserves bijectivity of every individual question.
Its inverse decrements time, while every permitted question increments it. -/
def integer := extend M (fun _ (n : Int) => n + 1)

theorem integer_bijective (q : Q)
    (inj : Function.Injective (M.step q)) (onto : Function.Surjective (M.step q)) :
    Function.Injective ((integer M).step q) ∧ Function.Surjective ((integer M).step q) := by
  constructor
  · intro s t h
    have eq : s.2 + 1 = t.2 + 1 := congrArg Prod.snd h
    exact Prod.ext (inj (congrArg Prod.fst h)) (by omega)
  · rintro ⟨s,n⟩
    obtain ⟨t,ht⟩ := onto s
    exact ⟨(t,n-1),Prod.ext ht (show n - 1 + 1 = n by omega)⟩

theorem integer_go (s : H × Int) (w : List Q) :
    go (integer M) s w = (go M s.1 w, s.2 + (w.length : Int)) := by
  induction w generalizing s with
  | nil => exact Prod.ext rfl (show s.2 = s.2 + (([].length : Nat) : Int) by simp)
  | cons q w ih =>
    rw [go, ih, go]
    apply Prod.ext
    · rfl
    · change s.2 + 1 + (w.length : Int) = s.2 + ((q::w).length : Int)
      simp only [List.length_cons]
      omega

theorem integer_no_nonempty_return (s : H × Int) (w : List Q) (ne : w ≠ []) :
    go (integer M) s w ≠ s := by
  rw [integer_go]
  intro h
  have eq : s.2 + (w.length : Int) = s.2 := congrArg Prod.snd h
  exact ne (List.length_eq_zero_iff.mp (by omega))

theorem integer_no_return [Nonempty Q] (s : H × Int) : ¬ Returns (integer M) s := by
  obtain ⟨q⟩ := ‹Nonempty Q›
  intro back
  obtain ⟨w,h⟩ := back [q]
  exact integer_no_nonempty_return M s ([q] ++ w) (by simp) h

end ChangeQuestion.Clock

#print axioms ChangeQuestion.Clock.project
#print axioms ChangeQuestion.Clock.answers
#print axioms ChangeQuestion.Clock.differences
#print axioms ChangeQuestion.Clock.agrees
#print axioms ChangeQuestion.Clock.profile_eq
#print axioms ChangeQuestion.Clock.support
#print axioms ChangeQuestion.Clock.adaptive
#print axioms ChangeQuestion.Clock.adaptive_support
#print axioms ChangeQuestion.Clock.clock_go
#print axioms ChangeQuestion.Clock.no_nonempty_return
#print axioms ChangeQuestion.Clock.no_return
#print axioms ChangeQuestion.Clock.flag_go
#print axioms ChangeQuestion.Clock.flag_no_return
#print axioms ChangeQuestion.Clock.flag_finite
#print axioms ChangeQuestion.Clock.integer_bijective
#print axioms ChangeQuestion.Clock.integer_go
#print axioms ChangeQuestion.Clock.integer_no_nonempty_return
#print axioms ChangeQuestion.Clock.integer_no_return
