/- Import the actual Claude meet and turn definitions.
   bc00ef2adb48d228e5a8ef9c153ffd9eeef6ac7d, obl-20261223/checks/Obl.lean -/
import Obl

namespace Coupled
open Obl

/-- Given the already chosen monitor state S and a put value, an exact
    deterministic transition exists iff the requested next state factors
    through those two observations on attained pre-meeting pairs. -/
theorem local_update_iff {D S P : Type} (live : D → S → Prop)
    (put : D → P) (want : D → S → S) :
    (∃ take : S → P → S, ∀ d s, live d s → take s (put d) = want d s) ↔
    ∀ d e s, live d s → live e s → put d = put e → want d s = want e s := by
  constructor
  · rintro ⟨take, h⟩ d e s hd he eq
    rw [← h d s hd, ← h e s he, eq]
  · intro h
    classical
    refine ⟨fun s p => if hp : ∃ d, live d s ∧ put d = p then
                  want (Classical.choose hp) s else s, ?_⟩
    intro d s hd
    have hp : ∃ a, live a s ∧ put a = put d := ⟨d,hd,rfl⟩
    simp only [dite_eq_left hp]
    exact h _ _ _ (Classical.choose_spec hp).1 hd (Classical.choose_spec hp).2

variable (S : Space) (a b : S.V)
def step (x : S.V) : S.V := S.turn b (S.turn a x)
def anyHit (x : S.V) : Bool := S.B a x || S.B b (S.turn a x)
def firstTwo (x : S.V) : Bool × Bool := (S.B a x, S.B a (step S a b x))
def side (I : Type) : Expr Bool I where
  S := S.V
  put := anyHit S a b
  take := fun x _ => step S a b x

theorem undo (x : S.V) : S.turn a (S.turn b (step S a b x)) = x := by
  simp only [step, S.turn_turn]

theorem hit_invariant (pos : S.B a b = true) (x : S.V) :
    anyHit S a b (step S a b x) = anyHit S a b x := by
  have act : ∀ y, S.B b (S.turn a y) = (S.B b y ^^ S.B a y) := by
    intro y
    rw [S.symm, S.B_turn, S.symm y b, pos]
    simp
  have second : S.B b (step S a b x) = (S.B b x ^^ S.B a x) := by
    rw [step, S.symm, S.B_turn, S.silent, S.symm (S.turn a x), act]
    simp
  have first : S.B a (step S a b x) = S.B b x := by
    rw [step, S.symm, S.B_turn, act, S.symm b a, pos, S.B_turn, S.silent, S.symm x a]
    cases S.B a x <;> cases S.B b x <;> rfl
  simp only [anyHit, act, first, second]
  cases S.B a x <;> cases S.B b x <;> rfl

theorem visible {I : Type} (pos : S.B a b = true) (x : S.V) (h : List I) :
    (side S a b I).future x h = anyHit S a b x := by
  induction h generalizing x with
  | nil => rfl
  | cons i h ih => exact (ih (step S a b x)).trans (hit_invariant S a b pos x)

/-- Synchronous meetings, reversible donor, and an honest report of whether
    either turn hit. No attached receiver can recover the effective-first-turn
    word from these meetings. In particular its XX veto and X permit conflict. -/
theorem sync_collision {I : Type} (pos : S.B a b = true)
    (f : Expr I Bool) (z : f.S) :
    firstTwo S a b (S.add a b) = (true,true) ∧
    firstTwo S a b b = (true,false) ∧
    ∀ n, (Expr.meets (side S a b I) f n (S.add a b,z)).2 =
         (Expr.meets (side S a b I) f n (b,z)).2 := by
  have first : ∀ x, S.B a (step S a b x) = S.B b x := by
    intro x
    rw [step, S.symm, S.B_turn, S.symm b a, pos, S.symm b (S.turn a x),
        S.B_turn a x b, pos, S.B_turn, S.silent, S.symm x a, S.symm x b]
    cases S.B a x <;> cases S.B b x <;> rfl
  have plus : S.B a (S.add a b) = true := by rw [S.linear', S.silent, pos]; rfl
  refine ⟨?_, ?_, ?_⟩
  · rw [firstTwo, first, plus, S.linear', S.silent, S.symm b a, pos]; rfl
  · rw [firstTwo, first, pos, S.silent]
  · intro n
    apply Expr.inside_stays_inside
    intro h
    rw [visible S a b pos _ h, visible S a b pos _ h]
    simp [anyHit, plus, pos]

#print axioms local_update_iff
#print axioms undo
#print axioms hit_invariant
#print axioms visible
#print axioms sync_collision
end Coupled
