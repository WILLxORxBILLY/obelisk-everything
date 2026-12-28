import PortSource
import ForceDictionary
/-! Consequences of the repository's deterministic Expr interface.
All test peers below are quantified expressions, never a mandated interaction.
-/
open ObeliskUnified
namespace Boundary
variable {O I : Type}

-- A mathematical test peer. It can only return the next item of the supplied
-- finite input and remember the last received output. No source-state access.
def test (O : Type) (fallback : I) : Expr I O where
  S := List I × Option O
  put b := b.1.headD fallback
  take b o := (b.1.tail, some o)

theorem last (e : Expr O I) (i : I) (w : List I) (s : e.S) (old : Option O) :
    (e.meets (test O i) (w.length+1) (s,(w,old))).2 = ([],some (e.future s w)) := by
  induction w generalizing old s with
  | nil => rfl
  | cons x xs ih => exact ih (e.take s x) (some (e.put s))

-- Equality against all deterministic peers is exactly equality of all port
-- futures, assuming an inhabited reply type so there is a peer to test with.
theorem peers_iff (e e' : Expr O I) (i : I) (a : e.S) (a' : e'.S) :
    (∀ f : Expr I O, ∀ b : f.S, ∀ n, (e.meets f n (a,b)).2 = (e'.meets f n (a',b)).2) ↔
    ∀ w, e.future a w = e'.future a' w := by
  constructor
  · intro eq w
    have h := eq (test O i) (w,none) (w.length+1)
    rw [last, last] at h
    exact Option.some.inj (congrArg Prod.snd h)
  · exact fun h f b n => Expr.inside_stays_inside e e' f n a a' b h

-- A single current exposure suffices for all responses precisely when
-- each possible reply respects its fibres.
theorem stable_iff (e : Expr O I) :
    Covers e.put (fun x => e.future x) ↔
      ∀ r, Covers e.put (fun x => e.put (e.take x r)) := by
  constructor
  · exact fun h r x y eq => congrFun (h x y eq) [r]
  · intro h x y eq
    funext w
    induction w generalizing x y with
    | nil => exact eq
    | cons r w ih => exact ih _ _ (h r _ _ eq)

-- At a given receiving state, there is no other route to the receiver's
-- next state. This condition allows a lossy receiver as well.
theorem step_fibre (e : Expr O I) (f : Expr I O) (b : f.S) :
    Covers e.put (fun x => (e.meet f (x,b)).2) :=
  fun _ _ h => congrArg (f.take b) h

-- Existence of a response rule with a given local record, quantified over
-- cases, legal actions and correctness tests. No policy is installed.
def fits {X R A : Type} (r : X → R) (ok : X → A → Prop) (z : R) (a : A) :=
  ∀ x, r x = z → ok x a

theorem local_iff {X R A : Type} (r : X → R) (ok : X → A → Prop)
    (f : R → A) :
    (∀ x, ok x (f (r x))) ↔ (∀ z, fits r ok z (f z)) := by
  constructor
  · intro h z x e
    rw [← e]
    exact h x
  · exact fun h x => h (r x) x rfl

-- Given any feasible policy, each compatible alternative at a record is
-- realizable with unchanged choices elsewhere.
theorem possible {X R A : Type} [DecidableEq R] (r : X → R) (ok : X → A → Prop)
    (f : R → A) (good : ∀ x, ok x (f (r x))) (z : R) (a : A) :
    (∃ g : R → A, (∀ x, ok x (g (r x))) ∧ g z = a) ↔ fits r ok z a := by
  constructor
  · rintro ⟨g,h,rfl⟩
    exact (local_iff r ok g).mp h z
  · intro h
    refine ⟨fun u => if u = z then a else f u,?_,by simp⟩
    intro x
    by_cases e : r x = z
    · simpa only [e,↓reduceIte] using h x e
    · simpa only [e,↓reduceIte] using good x

#print axioms Expr.inside_stays_inside
#print axioms last
#print axioms peers_iff
#print axioms stable_iff
#print axioms step_fibre
#print axioms local_iff
#print axioms possible
end Boundary
