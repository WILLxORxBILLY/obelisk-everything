/-- An expression, seen from outside: a private state, what it puts on the port, and how a reply
changes it. -/
structure Expr (Out In : Type) where
  S : Type
  put : S → Out
  take : S → In → S

namespace Expr
variable {Out In : Type}

def after (e : Expr Out In) : e.S → List In → e.S
  | s, [] => s
  | s, r :: rs => after e (e.take s r) rs

/-- What it would put on the port after any replies to come. -/
def future (e : Expr Out In) (s : e.S) (rs : List In) : Out := e.put (e.after s rs)

theorem after_append (e : Expr Out In) (s : e.S) (xs ys : List In) :
    e.after s (xs ++ ys) = e.after (e.after s xs) ys := by
  induction xs generalizing s with
  | nil => rfl
  | cons r rs ih => exact ih (e.take s r)

/-- **Markovian.** Two pasts that leave the same state have the same whole future. -/
theorem present_is_enough (e : Expr Out In) (s : e.S) (h h' : List In)
    (same : e.after s h = e.after s h') : ∀ t, e.future s (h ++ t) = e.future s (h' ++ t) := by
  intro t; simp only [future, after_append, same]

/-- States with the same futures stay so after any reply. So "same futures" is itself a state. -/
theorem same_futures_step (e : Expr Out In) (a b : e.S) (h : ∀ t, e.future a t = e.future b t)
    (r : In) : ∀ t, e.future (e.take a r) t = e.future (e.take b r) t :=
  fun t => h (r :: t)

/-- It is the least state: any record that is enough for the future keeps those classes apart. -/
theorem least_state {M : Type} (e : Expr Out In) (keep : e.S → M) (read : M → List In → Out)
    (enough : ∀ s t, read (keep s) t = e.future s t) (a b : e.S) (h : keep a = keep b) :
    ∀ t, e.future a t = e.future b t := by
  intro t; rw [← enough, ← enough, h]

/-- One meeting: each takes what the other put on the port, and each changes itself. -/
def meet (e : Expr Out In) (f : Expr In Out) (p : e.S × f.S) : e.S × f.S :=
  (e.take p.1 (f.put p.2), f.take p.2 (e.put p.1))

def meets (e : Expr Out In) (f : Expr In Out) : Nat → e.S × f.S → e.S × f.S
  | 0, p => p
  | n + 1, p => meets e f n (meet e f p)

/-- **Sovereign.** Replace one side by any other expression with the same futures at the port, however
different inside. The other side goes through exactly the same states, for any number of meetings. -/
theorem inside_stays_inside (e e' : Expr Out In) (f : Expr In Out) :
    ∀ n (a : e.S) (a' : e'.S) (b : f.S), (∀ t, e.future a t = e'.future a' t) →
      (meets e f n (a, b)).2 = (meets e' f n (a', b)).2 := by
  intro n
  induction n with
  | zero => intros; rfl
  | succ n ih =>
    intro a a' b h
    have p : e.put a = e'.put a' := h []
    simp only [meets, meet, p]
    exact ih _ _ _ fun t => h (f.put b :: t)
end Expr
