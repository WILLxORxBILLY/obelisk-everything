import Return

/-! No fixed finite observation horizon can guarantee even a return of
future disagreements if arbitrary additional states are allowed. A timer
delivers every old answer through the last tested position, then freezes
that last answer forever. Immediate repeatability is preserved. -/
namespace ChangeQuestion.Horizon
open Return
set_option autoImplicit false

variable {Q S : Type}

abbrev State (S : Type) := S × Nat × Bool
def start (s : S) (n : Nat) : State S := (s,n,false)

variable (M : Machine Q S)

def lift : Machine Q (State S) where
  answer
    | _, (_,0,b) => b
    | q, (s,_+1,_) => M.answer q s
  step
    | _, (s,0,b) => (s,0,b)
    | q, (s,n+1,_) => (M.step q s,n,M.answer q s)

theorem repeatable (h : ∀ q s, M.answer q (M.step q s) = M.answer q s) :
    ∀ q t, (lift M).answer q ((lift M).step q t) = (lift M).answer q t := by
  rintro q ⟨s,_|n,b⟩
  · rfl
  cases n with
  | zero => rfl
  | succ => exact h q s

/-- Every individual answer at every position through the horizon agrees. -/
theorem before (t : State S) (u : List Q) (h : u.length < t.2.1) (q : Q) :
    (lift M).answer q (go (lift M) t u) = M.answer q (go M t.1 u) := by
  induction u generalizing t with
  | nil =>
    obtain ⟨s,_|n,b⟩ := t
    · simp at h
    rfl
  | cons i u ih =>
    obtain ⟨s,_|n,b⟩ := t
    · simp at h
    exact ih (M.step i s,n,M.answer i s) (Nat.lt_of_succ_lt_succ h)

def transcript {T : Type} (A : Machine Q T) (t : T) : List Q → List Bool
  | [] => []
  | q::w => A.answer q t :: transcript A (A.step q t) w

theorem answers (t : State S) (w : List Q) (h : w.length ≤ t.2.1) :
    transcript (lift M) t w = transcript M t.1 w := by
  induction w generalizing t with
  | nil => rfl
  | cons q w ih =>
    obtain ⟨s,_|n,b⟩ := t
    · simp at h
    exact congrArg (List.cons (M.answer q s))
      (ih (M.step q s,n,M.answer q s) (Nat.le_of_succ_le_succ h))

theorem pair_before (t : State S) (u : List Q) (h : u.length + 2 ≤ t.2.1) (q r : Q) :
    diff (lift M) (go (lift M) t u) q r = diff M (go M t.1 u) q r := by
  have second := before M t (u ++ [q]) (by simp; omega) r
  rw [Return.append,Return.append,go,go,go,go] at second
  unfold diff
  rw [before M t u (by omega) q,second]

theorem same (s : S) (n : Nat) (w : List Q) (h : w.length ≤ n) :
    transcript (lift M) (start s n) w = transcript M s w ∧
    Agrees (lift M) M (start s n) s w := by
  refine ⟨answers M (start s n) w h,?_⟩
  intro u q r v e
  subst w
  simp only [List.length_append,List.length_cons] at h
  exact pair_before M (start s n) u (show u.length + 2 ≤ n by omega) q r

private theorem tick (t : State S) (q : Q) :
    ((lift M).step q t).2.1 = t.2.1 - 1 := by
  obtain ⟨s,_|n,b⟩ := t <;> rfl

theorem remaining (t : State S) (w : List Q) :
    (go (lift M) t w).2.1 = t.2.1 - w.length := by
  induction w generalizing t with
  | nil => rfl
  | cons q w ih =>
    rw [go,ih,tick,List.length_cons]
    omega

private theorem frozen (t : State S) (h : t.2.1 = 0) (q r : Q) :
    diff (lift M) t q r = false := by
  obtain ⟨s,n,b⟩ := t
  change n = 0 at h
  subst n
  cases b <;> rfl

/-- At or after the horizon, every possible future comparison is zero. -/
theorem silent (s : S) (n : Nat) (w : List Q) (h : n ≤ w.length)
    (v : List Q) (q r : Q) :
    diff (lift M) (go (lift M) (start s n) (w ++ v)) q r = false := by
  apply frozen
  rw [remaining,List.length_append]
  exact Nat.sub_eq_zero_of_le (show n ≤ w.length + v.length by omega)

/-- The same two-question test defeats every proposed restoring suffix. -/
theorem separated (s : S) (q r : Q) (yes : diff M s q r = true)
    (n : Nat) (hn : 2 ≤ n) (w : List Q) (hw : n ≤ w.length) (v : List Q) :
    ¬ Agrees (lift M) (lift M) (go (lift M) (start s n) (w ++ v)) (start s n) [q,r] := by
  intro fit
  have e := fit [] q r [] rfl
  have beforePair : diff (lift M) (start s n) q r = true :=
    (pair_before M (start s n) [] hn q r).trans yes
  simp only [go] at e
  rw [silent M s n w hw v q r,beforePair] at e
  contradiction

def ObservableReturn {T : Type} (A : Machine Q T) (s : T) : Prop :=
  ∀ w, ∃ v, ∀ future, Agrees A A (go A s (w ++ v)) s future

theorem no_observable_return (s : S) (q r : Q) (yes : diff M s q r = true)
    (n : Nat) (hn : 2 ≤ n) : ¬ ObservableReturn (lift M) (start s n) := by
  intro back
  obtain ⟨v,hv⟩ := back (List.replicate n q)
  exact separated M s q r yes n hn _ (by simp) v (hv [q,r])

end ChangeQuestion.Horizon
#print axioms ChangeQuestion.Horizon.repeatable
#print axioms ChangeQuestion.Horizon.before
#print axioms ChangeQuestion.Horizon.answers
#print axioms ChangeQuestion.Horizon.pair_before
#print axioms ChangeQuestion.Horizon.same
#print axioms ChangeQuestion.Horizon.remaining
#print axioms ChangeQuestion.Horizon.silent
#print axioms ChangeQuestion.Horizon.separated
#print axioms ChangeQuestion.Horizon.no_observable_return
