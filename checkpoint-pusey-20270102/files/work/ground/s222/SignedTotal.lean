import Mathlib.Algebra.BigOperators.Group.Finset
import Mathlib.Algebra.Module.Basic
import Mathlib.Data.Int.Defs
import Mathlib.Tactic
/-! # With a sign for the order of making, what turns of all others at one beat keep. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 222)
The idea and the first half are the Ellis session's (`Kept.lean`, in its review). om x w is a whole number, the sign: + if x is on the one side of w, - on the other. The turn by w moves all that are other to it at one beat: x becomes x + om x w • w.
1. `all_at_once`: the sum of all things turns as one thing would. So it stays just when w has as much on the one side as on the other (`balanced`).
2. New here, `nothing_else`: let f be any amount whose sum stays whenever one thing on each side of w turns. Then f (x + w) - f x - f w is one number D for all linked pairs. So f is a count, times -D, and an amount that adds up with the meanings. There is no third kind. -/
open Finset
namespace SignedTotal
variable {V : Type*} [AddCommGroup V] (om : V →+ V →+ ℤ)
theorem all_at_once {I : Type*} (s : Finset I) (x : I → V) (w : V) : ∑ i ∈ s, (x i + om (x i) w • w) = (∑ i ∈ s, x i) + om (∑ i ∈ s, x i) w • w := by
  rw [sum_add_distrib, ← sum_smul]; congr 2; rw [map_sum]; simp
theorem balanced {I : Type*} (s : Finset I) (x : I → V) (w : V) (h : ∑ i ∈ s, om (x i) w = 0) : ∑ i ∈ s, (x i + om (x i) w • w) = ∑ i ∈ s, x i := by
  rw [sum_add_distrib, ← sum_smul, h, zero_smul, add_zero]
/-- what f gains over adding up -/
def D (f : V → ℤ) (x w : V) : ℤ := f (x + w) - f x - f w
variable {om} (skew : ∀ a b, om a b = - om b a) (f : V → ℤ) (kept : ∀ w x u, om x w = 1 → om u w = -1 → f x + f u = f (x + w) + f (u - w))
include kept in
/-- the step along w is the same for all things on the one side of w -/
theorem one_step {w x y : V} (hx : om x w = 1) (hy : om y w = 1) : f (x + w) - f x = f (y + w) - f y := by
  have n : om (-x) w = -1 := by simp [hx]
  have a := kept w x (-x) hx n
  have b := kept w y (-x) hy n
  omega
include skew kept in
theorem same_turner {w x y : V} (hx : om x w = 1) (hy : om y w = 1) : D f x w = D f y w := by
  have := one_step f kept hx hy
  unfold D; omega
include skew kept in
theorem same_turned {x w v : V} (hw : om x w = 1) (hv : om x v = 1) : D f x w = D f x v := by
  have k : ∀ t u : V, om t u = 1 → ∀ s, om s u = -1 → f (s + u) - f s = f (t + u) - f t := by
    intro t u ht s hs
    have self : om u u = 0 := by have := skew u u; omega
    have q : om (s + u) u = -1 := by simp [hs, self]
    have := kept u t (s + u) ht q
    rw [add_sub_cancel_right] at this
    omega
  have hw' : om w x = -1 := by have := skew w x; omega
  have hv' : om v x = -1 := by have := skew v x; omega
  have a := k (-w) x (by simp [hw']) w hw'
  have b := k (-w) x (by simp [hw']) v hv'
  unfold D
  rw [add_comm x w, add_comm x v]
  omega
/-- pairs linked by a common thing on the same side of it -/
inductive Linked (om : V →+ V →+ ℤ) : V × V → V × V → Prop
  | here (p) : Linked om p p
  | turner {p x w y} : Linked om p (x, w) → om y w = 1 → Linked om p (y, w)
  | turned {p x w v} : Linked om p (x, w) → om x v = 1 → Linked om p (x, v)
include skew kept in
theorem nothing_else {p q : V × V} (h : Linked om p q) (hp : om p.1 p.2 = 1) : om q.1 q.2 = 1 ∧ D f p.1 p.2 = D f q.1 q.2 := by
  induction h with
  | here => exact ⟨hp, rfl⟩
  | turner _ o ih => exact ⟨o, ih.2.trans (same_turner skew f kept ih.1 o)⟩
  | turned _ o ih => exact ⟨o, ih.2.trans (same_turned skew f kept ih.1 o)⟩
/-- and all amounts of that kind are kept: a count and one that adds up -/
theorem these_are_kept (g : V →+ ℤ) (e : ℤ) (w x u : V) : (e + g x) + (e + g u) = (e + g (x + w)) + (e + g (u - w)) := by simp; ring
end SignedTotal
#print axioms SignedTotal.all_at_once
#print axioms SignedTotal.balanced
#print axioms SignedTotal.nothing_else
#print axioms SignedTotal.these_are_kept
