import Freedom

/-! The Diagonal Separation Theorem. One deterministic, immediately
repeatable extension of all bounded observations distinguishes every
finite history. Each chosen history has its own finite recognition
trial. The extension itself never depends on the chosen history. -/
namespace ChangeQuestion.Diagonal
open Return Record
set_option autoImplicit false
variable {Q S : Type} [DecidableEq Q] (M : Machine Q S) (s : S)
variable (n : Nat) (x z : Q)

/-- The tape is stored in reverse. In chronological order the marked
patterns are r r x followed by n + 1 + length r copies of z. -/
def pattern (r : List Q) : List Q :=
  z :: (List.replicate (n+r.length) z ++ x :: (r.reverse ++ r.reverse))

/-- Parse one candidate from the length of the final run of z.
Equality with its whole pattern checks both copies and the delimiter. -/
def candidate (t : List Q) : List Q :=
  let rest := Freedom.trim z t
  (rest.tail.take (t.length-rest.length-(n+1))).reverse

def accepts (t : List Q) := decide (t = pattern n x z (candidate n z t))

/-- Tape just before the final pair of the recognition trial for u,
if the actual prior history was v. -/
def reached (u v : List Q) :=
  z :: (List.replicate (n+u.length) z ++ x :: (u.reverse ++ v.reverse))

theorem skip (d : x ≠ z) (k : Nat) (w : List Q) :
    Freedom.trim z (List.replicate k z ++ x :: w) = x :: w := by
  induction k with
  | zero => simp [Freedom.trim,d]
  | succ k ih =>
    rw [List.replicate_succ,List.cons_append]
    simpa [Freedom.trim] using ih

theorem parse (d : x ≠ z) (u v : List Q) :
    candidate n z (reached n x z u v) = u := by
  have e : Freedom.trim z (reached n x z u v) = x :: (u.reverse ++ v.reverse) := by
    rw [reached,← List.cons_append,← List.replicate_succ,skip x z d]
  have len : (reached n x z u v).length -
      (x :: (u.reverse ++ v.reverse)).length - (n+1) = u.reverse.length := by
    simp [reached]; omega
  simp only [candidate,e,len,List.tail_cons,List.take_left,List.reverse_reverse]

theorem recognizes (d : x ≠ z) (u v : List Q) :
    accepts n x z (reached n x z u v) = decide (v=u) := by
  rw [accepts,parse n x z d]
  simp [reached,pattern]

def tape : Machine Q (List Q) where
  step i h := i :: h
  answer i h :=
    if (Freedom.trim i h).length ≤ n then M.answer i (go M s h.reverse)
    else if i=x then accepts n x z (Freedom.trim i h) else false

theorem path (h w : List Q) :
    go (tape M s n x z) h w = w.reverse ++ h := by
  induction w generalizing h with
  | nil => rfl
  | cons i w ih => rw [go,ih,List.reverse_cons,List.append_assoc]; rfl

theorem repeats (r : Freedom.Repeats M) : Freedom.Repeats (tape M s n x z) := by
  intro i h
  have e : Freedom.trim i (i::h) = Freedom.trim i h := by simp [Freedom.trim]
  simp only [tape,e,List.reverse_cons,Return.append,go,r i]

theorem raw (u : List Q) (h : u.length ≤ n) (i : Q) :
    (tape M s n x z).answer i u.reverse = M.answer i (go M s u) := by
  have e := Freedom.size i u.reverse
  rw [List.length_reverse] at e
  simp [tape,Nat.le_trans e h]

theorem through (w : List Q) (h : w.length ≤ n+1) :
    Agrees M (tape M s n x z) s [] w := by
  intro u i j v e
  rw [e,List.length_append,List.length_cons,List.length_cons] at h
  have f := raw M s n x z (u ++ [i]) (by simp; omega) j
  rw [List.reverse_append,Return.append,go,go] at f
  change (tape M s n x z).answer j (i :: u.reverse) = _ at f
  rw [path,List.append_nil,diff,diff,raw _ _ _ _ _ _ (by omega)]
  exact congrArg _ f.symm

/-- Ask this word followed by x,z. The final change alone tests u. -/
def setup (u : List Q) := u ++ x :: List.replicate (n+u.length+1) z

theorem run (u v : List Q) :
    go (tape M s n x z) (go (tape M s n x z) [] v) (setup n x z u) =
      reached n x z u v := by
  simp only [path,List.append_nil,setup,List.reverse_append,List.reverse_cons,
    List.reverse_replicate,List.append_assoc,List.singleton_append]
  rw [List.replicate_succ,List.cons_append]
  rfl

theorem detector (d : x ≠ z) (u v : List Q) :
    let N := tape M s n x z
    diff N (go N (go N [] v) (setup n x z u)) x z = decide (v=u) := by
  have a : Freedom.trim x (reached n x z u v) = reached n x z u v := by
    simp [Freedom.trim,reached,Ne.symm d]
  have b : Freedom.trim z (x :: reached n x z u v) = x :: reached n x z u v := by
    simp [Freedom.trim,d]
  have l : ¬ (reached n x z u v).length ≤ n := by simp [reached]; omega
  have r : ¬ (reached n x z u v).length + 1 ≤ n := by omega
  dsimp only
  rw [run]
  simp [diff,tape,a,b,l,r,Ne.symm d,recognizes n x z d]

theorem every (d : x ≠ z) (u v : List Q) :
    let N := tape M s n x z
    Same N (go N [] u) (go N [] v) ↔ u = v := by
  dsimp only
  constructor
  · intro h
    have e := h (setup n x z u ++ [x,z]) (setup n x z u) x z [] rfl
    rw [detector M s n x z d u u,detector M s n x z d u v] at e
    simpa [eq_comm] using e
  · rintro rfl
    exact same_refl _ _

omit [DecidableEq Q] in
theorem length (u : List Q) :
    (setup n x z u ++ [x,z]).length = 2*u.length + n + 4 := by
  simp [setup]; omega

theorem live (h : List Q) : ∃ w, go (tape M s n x z) [] w = h :=
  ⟨h.reverse,by rw [path,List.append_nil,List.reverse_reverse]⟩

/-- Distinct histories stay distinct after any common suffix. -/
theorem persists (d : x ≠ z) (u v w : List Q) :
    let N := tape M s n x z
    Same N (go N [] (u ++ w)) (go N [] (v ++ w)) ↔ u = v := by
  dsimp only
  refine (every M s n x z d (u ++ w) (v ++ w)).trans ?_
  exact ⟨List.append_cancel_right,fun e => congrArg (· ++ w) e⟩

/-- The universal extension cannot return even observably to its
initial state after the first question. -/
theorem no_return (d : x ≠ z) : ¬ Back (tape M s n x z) [] := by
  intro back
  obtain ⟨v,e⟩ := back [x]
  have bad := (every M s n x z d ([x] ++ v) []).mp e
  contradiction

omit [DecidableEq Q] in
/-- The extension is chosen before any histories are named. The
existence statement works for arbitrary alphabets. The explicit tape
above uses only decidable equality on names. -/
theorem single (d : x ≠ z) (r : Freedom.Repeats M) :
    ∃ N : Machine Q (List Q),
      Freedom.Repeats N ∧
      (∀ w, w.length ≤ n+1 → Agrees M N s [] w) ∧
      (∀ u : List Q, ∃ w : List Q,
        (w ++ [x,z]).length = 2*u.length + n + 4 ∧
        ∀ v, diff N (go N (go N [] v) w) x z = true ↔ v = u) ∧
      (∀ u v, Same N (go N [] u) (go N [] v) ↔ u = v) ∧ ¬ Back N [] := by
  classical
  refine ⟨tape M s n x z,repeats M s n x z r,through M s n x z,?_,
    every M s n x z d,no_return M s n x z d⟩
  intro u
  refine ⟨setup n x z u,length n x z u,fun v => ?_⟩
  rw [detector M s n x z d u v]
  simp

end ChangeQuestion.Diagonal
#print axioms ChangeQuestion.Diagonal.skip
#print axioms ChangeQuestion.Diagonal.parse
#print axioms ChangeQuestion.Diagonal.recognizes
#print axioms ChangeQuestion.Diagonal.path
#print axioms ChangeQuestion.Diagonal.repeats
#print axioms ChangeQuestion.Diagonal.raw
#print axioms ChangeQuestion.Diagonal.through
#print axioms ChangeQuestion.Diagonal.run
#print axioms ChangeQuestion.Diagonal.detector
#print axioms ChangeQuestion.Diagonal.every
#print axioms ChangeQuestion.Diagonal.length
#print axioms ChangeQuestion.Diagonal.live
#print axioms ChangeQuestion.Diagonal.persists
#print axioms ChangeQuestion.Diagonal.no_return
#print axioms ChangeQuestion.Diagonal.single
