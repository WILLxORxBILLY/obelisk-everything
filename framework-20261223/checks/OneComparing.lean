/-
OneComparing.lean -- what one comparing reads, if the turns before it are counted. Lean 4.15.0 core only. No `sorry`. Imports PaidStep.
Agent-written, Dec 31, 2026 (Maldacena session). Step 228, for Billy's point 2 (one bill).
`turns F l x`: x turned by the things of the list l, one after the other (all fixed things).
1. `adjoint`, `turns_adjoint`: a turn can be moved to the other side of a comparing; a list of turns goes over reversed.
2. `k_products`: x against x turned by k fixed things is a sum of k products of two plain questions.
3. `one_comparing`: two things made from x by k fixed turns in all, compared, read a sum of k products of two plain questions. So one comparing reads nothing of degree more than two, and the register's count for it is at most k.
Every world of the list (any Frame world). The sharper bound, at most k/2 products, is a rank argument in the step, and computed there for four answers.
-/
import PaidStep
namespace OneComparing
open WhatComesOut PaidStep
variable {U : Type} {E : U → U → Bool}
theorem turns_append (F : Frame E) (l l' : List U) (x : U) : turns F (l ++ l') x = turns F l' (turns F l x) := by
  induction l generalizing x with
  | nil => rfl
  | cons u l ih => exact ih (turn F u x)
/-- a turn goes over to the other side of a comparing -/
theorem adjoint (F : Frame E) (u w y : U) : E (turn F u w) y = E w (turn F u y) := by
  have back : E (turn F u w) (turn F u (turn F u y)) = E (turn F u w) y := by
    rw [F.sym (turn F u w), F.sym (turn F u w) y]; exact turn_twice F u y (turn F u w)
  rw [← back, turn_keeps F]
theorem turns_adjoint (F : Frame E) (l : List U) (w y : U) : E (turns F l w) y = E w (turns F l.reverse y) := by
  induction l generalizing w y with
  | nil => rfl
  | cons u l ih =>
    show E (turns F l (turn F u w)) y = _
    rw [ih, adjoint F, List.reverse_cons, turns_append]; rfl
/-- the sum of the products of two lists of questions, taken in pairs -/
def psum (E : U → U → Bool) : List U → List U → U → Bool
  | c :: cs, a :: as, x => xor (E c x && E a x) (psum E cs as x)
  | _, _, _ => false
theorem psum_snoc (cs as : List U) (c a x : U) (h : cs.length = as.length) : psum E (cs ++ [c]) (as ++ [a]) x = xor (psum E cs as x) (E c x && E a x) := by
  induction cs generalizing as with
  | nil => cases as with
    | nil => show xor (E c x && E a x) false = xor false _; cases (E c x && E a x) <;> rfl
    | cons _ _ => cases h
  | cons c' cs ih => cases as with
    | nil => cases h
    | cons a' as =>
      show xor _ (psum E (cs ++ [c]) (as ++ [a]) x) = xor (xor _ (psum E cs as x)) _
      rw [ih as (by simpa using h)]; cases (E c' x && E a' x) <;> cases psum E cs as x <;> cases (E c x && E a x) <;> rfl
theorem k_products_rev (F : Frame E) (l : List U) : ∃ cs : List U, cs.length = l.reverse.length ∧ ∀ x, E (turns F l.reverse x) x = psum E cs l.reverse x := by
  induction l with
  | nil => exact ⟨[], rfl, fun x => F.self x⟩
  | cons u l ih =>
    obtain ⟨cs, hl, h⟩ := ih
    obtain ⟨b, hb⟩ := once F l.reverse u
    rw [List.reverse_cons]
    refine ⟨cs ++ [b], by simp [hl], fun x => ?_⟩
    rw [turns_append, psum_snoc cs l.reverse b u x hl, ← h x, ← hb x]
    show E (turn F u (turns F l.reverse x)) x = _
    rw [turn_is F, F.sym u (turns F l.reverse x)]
/-- **x against x turned by k fixed things is a sum of k products.** -/
theorem k_products (F : Frame E) (l : List U) : ∃ cs : List U, cs.length = l.length ∧ ∀ x, E (turns F l x) x = psum E cs l x := by
  have := k_products_rev F l.reverse; rwa [List.reverse_reverse] at this
/-- **One comparing of two things made from x by k fixed turns reads a sum of k products.** -/
theorem one_comparing (F : Frame E) (l1 l2 : List U) : ∃ cs as : List U, cs.length = as.length ∧ as.length = l1.length + l2.length ∧
    ∀ x, E (turns F l1 x) (turns F l2 x) = psum E cs as x := by
  obtain ⟨cs, hl, h⟩ := k_products F (l2 ++ l1.reverse)
  refine ⟨cs, l2 ++ l1.reverse, hl, by simp [Nat.add_comm], fun x => ?_⟩
  rw [turns_adjoint F, ← turns_append, F.sym, h]
#print axioms k_products
#print axioms one_comparing
end OneComparing
