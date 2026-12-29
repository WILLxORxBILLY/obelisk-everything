import SelfRead
open ObeliskUnified Preservation
namespace Persistence

-- F22: an expression's old observable future is retained under a fixed
-- reply iff the residuals on every possible other branch, including the
-- present emission, can all be read from that one residual.
section
variable {O I : Type} (e : Expr O I)
def residual (r : I) (x : e.S) := e.future (e.take x r)
theorem residual_iff (r : I) :
    Covers (residual e r) e.future ↔
    Covers (residual e r) e.put ∧ ∀ t, Covers (residual e r) (residual e t) := by
  constructor
  · intro ok
    exact ⟨fun x y eq => congrFun (ok x y eq) [],
      fun t x y eq => funext fun w => congrFun (ok x y eq) (t::w)⟩
  · rintro ⟨front,later⟩ x y eq
    funext w
    cases w with
    | nil => exact front x y eq
    | cons t w => exact congrFun (later t x y eq) w

-- If every individual branch is unrestricted as to the common input,
-- one successful distinguishing continuation suffices for some branch.
theorem live_branch (x y : e.S) (h : e.future x ≠ e.future y) (same : e.put x = e.put y) :
    ∃ t, residual e t x ≠ residual e t y := by
  apply Classical.byContradiction
  intro bad
  apply h
  funext w
  cases w with
  | nil => exact same
  | cons t w =>
    have k : residual e t x = residual e t y :=
      Classical.byContradiction (fun ne => bad ⟨t,ne⟩)
    exact congrFun k w
end

-- Here the same deterministic successor is being tested at each count.
-- No firing law is assumed by the language. The hypotheses describe
-- when this result applies, and the carrier must be the complete state.
section
variable {X : Type} (F : X → X)
def atN (x : X) : Nat → X
  | 0 => x
  | n+1 => F (atN x n)
theorem plus (x : X) (n m : Nat) : atN F x (n+m) = atN F (atN F x n) m := by
  induction m with
  | zero => rfl
  | succ m ih => exact congrArg F ih

def catches (x y : X) := ∃ n, atN F y n = atN F x n
theorem preserve (x : X) (n : Nat) : Covers (fun y => atN F y n) (catches F x) := by
  have part (y z : X) (e : atN F y n = atN F z n) (h : catches F x y) : catches F x z := by
    obtain ⟨k,r⟩ := h
    refine ⟨n+k,?_⟩
    calc
      _ = atN F y (n+k) := by rw [plus,plus,e]
      _ = atN F x (n+k) := by rw [Nat.add_comm,plus,plus,r]
  exact fun y z e => propext ⟨part y z e,part z y e.symm⟩

theorem sharp (x : X) :
    (∀ n, F (atN F x n) ≠ atN F x n) ↔
    ∃ q : X → Prop, q x ≠ q (F x) ∧ ∀ n, Covers (fun y => atN F y n) q := by
  have shift (n : Nat) : atN F (F x) n = F (atN F x n) := by
    induction n with
    | zero => rfl
    | succ n ih => exact congrArg F ih
  constructor
  · intro active
    refine ⟨catches F x,?_,preserve F x⟩
    intro e
    have yes : catches F x x := ⟨0,rfl⟩
    obtain ⟨n,h⟩ := (e ▸ yes : catches F x (F x))
    exact active n ((shift n).symm.trans h)
  · rintro ⟨q,d,ok⟩ n e
    exact d (ok n x (F x) (e.symm.trans (shift n).symm))

-- Pooling depths without a time label makes adjacent points confusable.
-- This compares one more meeting at x with the empty suffix at F x.
theorem mixed {Y : Type} (q : X → Y)
    (ok : Covers (fun p : X × Nat => atN F p.1 p.2) (fun p => q p.1)) (x : X) :
    q x = q (F x) := ok (x,1) (F x,0) rfl
end

-- Apply the result to every deterministic choice of the existing L/R/C
-- calls as a function of the complete positive pair. Neither direction,
-- acceptance nor another meeting is built into positivity.
section
open OwnFuture SelfAction ObeliskDictionary ObeliskBridge
variable {n : Nat} (D : Fin n → Fin n → Bool)
variable (sym : ∀ i j, D i j = D j i) (diag : ∀ i, D i i = false)
abbrev Live := {w : P n × P n // pairD D w.1 w.2 = true}
variable (pick : Live D → Op)
def step (w : Live D) : Live D :=
  ⟨act D (pick w) w.val,(bridge D sym diag (pick w) w.val.1 w.val w.property).1⟩
theorem always_changes (w : Live D) : step D sym diag pick w ≠ w := by
  have h := w.property
  intro bad
  have e : act D (pick w) w.val = w.val := congrArg Subtype.val bad
  obtain ⟨a,b,c,r,s⟩ := active D sym diag h
  cases he : pick w <;> rw [he] at e
  case L =>
    have k : turnProfile D w.val.2 w.val.1 = w.val.1 := by
      exact congrArg Prod.fst e
    rw [← s,k,pairD_self D sym diag] at a
    contradiction
  case R =>
    have k : turnProfile D w.val.1 w.val.2 = w.val.2 := by
      exact congrArg Prod.snd e
    rw [← r,k,pairD_self D sym diag] at b
    contradiction
  case C =>
    have k : w.val.1 = w.val.2 := by
      exact congrArg Prod.snd e
    rw [k,pairD_self D sym diag] at h
    contradiction

theorem some_question (w : Live D) :
    ∃ q : Live D → Prop, q w ≠ q (step D sym diag pick w) ∧
      ∀ k, Covers (fun z => atN (step D sym diag pick) z k) q :=
  (sharp _ w).mp (fun _ => always_changes D sym diag pick _)
end

#print axioms residual_iff
#print axioms live_branch
#print axioms plus
#print axioms preserve
#print axioms sharp
#print axioms mixed
#print axioms always_changes
#print axioms some_question
end Persistence
