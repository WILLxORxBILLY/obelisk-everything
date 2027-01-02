import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.List.Nodup
import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic
/-! # Around a ring the order of acting has one fact. Lean 4.15.0, Mathlib. Agent-written, Jan 2, 2027. (CHAIN step 470)
An order is a list in which each start thing stands once, and two orders are the same motion as in OneMotion.lean: silent neighbours may change places, and the first may act last.
1. `ring_keeps`   go round a closed way, from a thing to another one that is other to it, and so on, back to the first. Count 1 for each step to one that acts later, and -1 for each step to one that acts earlier. This number is the same for all orders that are the same motion. So it is no name.
2. `twice_is_names`  an act by u done twice, with nothing other to u in between, is 2 u: and u turns the sign of what is other to it, and does no more. So to act twice in a row is a change of names.
3. `near_in_step`  let each two that are other take turns. Then after any time two things that are d steps apart have acted equally often, up to d. So nobody has to say that each acts once in a beat. -/
open Finset
set_option linter.unusedSectionVars false
namespace RingOrder
variable {α : Type*} [DecidableEq α] (silent : α → α → Prop)
inductive Same : List α → List α → Prop
  | refl (l) : Same l l
  | symm {l m} : Same l m → Same m l
  | trans {l m n} : Same l m → Same m n → Same l n
  | swap (l₁ l₂ : List α) {a b : α} : silent a b → Same (l₁ ++ a :: b :: l₂) (l₁ ++ b :: a :: l₂)
  | rot (a : α) (l : List α) : Same (a :: l) (l ++ [a])
/-- does a act before b -/
def before : List α → α → α → Bool
  | [], _, _ => false
  | x :: l, a, b => if x = a then true else if x = b then false else before l a b
/-- a step from a to b: 1 if b acts later, -1 if b acts earlier -/
def step (l : List α) (a b : α) : ℤ := if before l a b then 1 else -1
/-- all steps of a closed way of n steps -/
def round (l : List α) {n : ℕ} [NeZero n] (w : ZMod n → α) : ℤ := ∑ i, step l (w i) (w (i + 1))
variable {silent}
theorem perm {l m : List α} (h : Same silent l m) : l.Perm m := by
  induction h with
  | refl => exact .refl _
  | symm _ ih => exact ih.symm
  | trans _ _ a b => exact a.trans b
  | swap l₁ l₂ _ => exact List.Perm.append_left _ (.swap _ _ _)
  | rot a l => exact (List.perm_append_singleton a l).symm
theorem swapped (a b u v : α) (h : ¬ (u = a ∧ v = b)) (h' : ¬ (u = b ∧ v = a)) (_uv : u ≠ v) (l₂ l₁ : List α) : before (l₁ ++ a :: b :: l₂) u v = before (l₁ ++ b :: a :: l₂) u v := by
  induction l₁ with
  | nil =>
    simp only [List.nil_append, before]
    by_cases h1 : a = u <;> by_cases h2 : b = u <;> by_cases h3 : a = v <;> by_cases h4 : b = v <;> simp_all
  | cons x l₁ ih => simp only [List.cons_append, before, List.append_eq, ih]
theorem put_last (a u v : α) (ua : u ≠ a) (va : v ≠ a) (l : List α) : before (l ++ [a]) u v = before l u v := by
  induction l with
  | nil => simp [before, ua.symm, va.symm]
  | cons x l ih => simp only [List.cons_append, before, List.append_eq, ih]
theorem last_is_late (a v : α) (va : v ≠ a) : ∀ l : List α, a ∉ l → v ∈ l → before (l ++ [a]) a v = false ∧ before (l ++ [a]) v a = true
  | [], _, h => absurd h (List.not_mem_nil _)
  | x :: l, n, h => by
    have xa : x ≠ a := fun e => n (e ▸ List.mem_cons_self _ _)
    by_cases e : x = v
    · simp [before, xa, e, va]
    · have := last_is_late a v va l (fun m => n (List.mem_cons_of_mem _ m)) ((List.mem_cons.1 h).resolve_left (Ne.symm e))
      simpa [before, xa, e] using this
theorem ring_keeps (sy : ∀ a b, silent a b → silent b a) {n : ℕ} [NeZero n] (w : ZMod n → α) (way : ∀ i, w i ≠ w (i + 1) ∧ ¬ silent (w i) (w (i + 1))) {l m : List α} (s : Same silent l m) : l.Nodup → (∀ i, w i ∈ l) → round l w = round m w := by
  induction s with
  | refl => exact fun _ _ => rfl
  | symm s ih => exact fun nd h => (ih ((perm s).nodup_iff.2 nd) fun i => (perm s).mem_iff.2 (h i)).symm
  | trans s _ a b => exact fun nd h => (a nd h).trans (b ((perm s).nodup_iff.1 nd) fun i => (perm s).mem_iff.1 (h i))
  | @swap l₁ l₂ a b ab =>
    intro _ _; refine sum_congr rfl fun i _ => ?_
    unfold step; rw [swapped a b _ _ (fun e => (way i).2 (by rw [e.1, e.2]; exact ab)) (fun e => (way i).2 (by rw [e.1, e.2]; exact sy _ _ ab)) (way i).1 l₂ l₁]
  | rot a l =>
    intro nd h
    have na : a ∉ l := (List.nodup_cons.1 nd).1
    have diff : ∀ i, step (l ++ [a]) (w i) (w (i + 1)) = step (a :: l) (w i) (w (i + 1)) + 2 * ((if w (i + 1) = a then 1 else 0) - (if w i = a then 1 else 0)) := fun i => by
      have ne := (way i).1
      by_cases e1 : w i = a
      · have e2 : w (i + 1) ≠ a := fun e => ne (e1.trans e.symm)
        have mem : w (i + 1) ∈ l := (List.mem_cons.1 (h (i + 1))).resolve_left e2
        have := (last_is_late a _ e2 l na mem).1
        simp [step, e1, e2, this, before]
      · by_cases e2 : w (i + 1) = a
        · have mem : w i ∈ l := (List.mem_cons.1 (h i)).resolve_left e1
          have := (last_is_late a _ e1 l na mem).2
          simp [step, e1, e2, this, before, Ne.symm e1]
        · simp [step, e1, e2, put_last a _ _ e1 e2 l, before, Ne.symm e1, Ne.symm e2]
    unfold round
    rw [sum_congr rfl fun i _ => diff i, sum_add_distrib, ← mul_sum, sum_sub_distrib]
    have all : ∑ i, (if w (i + 1) = a then (1 : ℤ) else 0) = ∑ i, if w i = a then (1 : ℤ) else 0 := Equiv.sum_comp (Equiv.addRight (1 : ZMod n)) fun i => if w i = a then (1 : ℤ) else 0
    rw [all, sub_self, mul_zero, add_zero]
omit [DecidableEq α] in
theorem twice_is_names {R : Type*} [Ring R] (u x : R) (uu : u * u = -1) (o : x * u = -(u * x)) : (1 + u) * (1 + u) = 2 * u ∧ u * x * (-u) = -x := by
  constructor
  · rw [show (1 + u) * (1 + u) = 1 + 2 * u + u * u by noncomm_ring, uu]; noncomm_ring
  · rw [mul_neg, mul_assoc, o, mul_neg, ← mul_assoc, uu]; noncomm_ring
/-- count u: how often u has acted. Two that are other take turns, so their counts are never more than one apart. -/
theorem near_in_step {β : Type*} (count : β → ℤ) (other : β → β → Prop) (turns : ∀ a b, other a b → |count a - count b| ≤ 1) (d : ℕ) (w : ℕ → β) (path : ∀ i < d, other (w i) (w (i + 1))) : |count (w 0) - count (w d)| ≤ d := by
  induction d with
  | zero => simp
  | succ d ih =>
    have a := ih fun i hi => path i (Nat.lt_succ_of_lt hi)
    have b := turns _ _ (path d (Nat.lt_succ_self d))
    have c := abs_sub_le (count (w 0)) (count (w d)) (count (w (d + 1)))
    push_cast; linarith
end RingOrder
#print axioms RingOrder.ring_keeps
#print axioms RingOrder.twice_is_names
#print axioms RingOrder.near_in_step
