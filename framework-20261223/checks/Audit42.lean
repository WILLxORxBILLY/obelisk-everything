/-
Audit42.lean -- audit of WORLDS.md and Worlds.lean (round 42), and of step 204. Lean 4.15.0, core only. No `sorry`. Imports Worlds, OwnWays.
1. `apart_anyway`     let silent ones make too, but only within one part. Then the parts stay apart all the same. So "separate worlds stay separate" does not give "silence makes nothing"; it takes "only those two" as well, for a law that looks at the two only can not see whether they are linked.
2. `sum_fits_204`     every world of F2 with the sum, read with any set of answers (one way of being other used), meets all that step 204 asks. So, with `OwnWays.own_ways` and `two_answers`: in what hangs together, "two answers" with the sum and step 204's demands leave the same worlds.
   `ring_does_not`    and stone, paper, scissors does not meet them, though it has two answers only. So step 204 asks more than D1 does.
-/
import Worlds
import OwnWays
namespace Audit42
/-! ## 1. Silent ones within one part -/
section
open Worlds
variable {U : Type} {D : U → U → Bool} {add : U → U → U}
/-- all sums of things of S, silent to each other or not -/
inductive Sums (add : U → U → U) (S : U → Prop) : U → Prop
  | start {a : U} : S a → Sums add S a
  | made {u v : U} : Sums add S u → Sums add S v → Sums add S (add u v)
theorem apart_anyway (two : ∀ a b, D a b = D b a) (sum : ∀ u v w, D (add u v) w = xor (D u w) (D v w)) {S : U → Prop} {r r' : U} (sr' : S r') (apart : ¬ Linked D S r r') {u v : U} (hu : Sums add (Part D S r) u) (hv : Sums add (Part D S r') v) : D u v = false := by
  induction hu with
  | @start a pa =>
    induction hv with
    | @start b pb =>
      cases e : D a b with
      | false => rfl
      | true => exact (apart (join (.step pa.2 pb.1 e) (back two sr' pb.2))).elim
    | @made p q _ _ ip iq => rw [two, sum, two p, two q, ip, iq]; rfl
  | @made p q _ _ ip iq => rw [sum, ip, iq]; rfl
end
/-! ## 2. Step 204 -/
section
open OwnWays Classical
variable {U A : Type} {o a : A}
/-- one way of being other -/
noncomputable def read (o a : A) (D : U → U → Bool) (u v : U) : A := if D u v = true then a else o
/-- silence changes nothing, the same way twice is none, two different ways give none. It names no way. -/
noncomputable def rule (o : A) (s r : A) : A := if s = o then r else if r = o then s else o
theorem swap_o {p q : A} (p0 : p ≠ o) (q0 : q ≠ o) : swap p q o = o := swap_n (Ne.symm p0) (Ne.symm q0)
theorem swap_not {p q s : A} (p0 : p ≠ o) (q0 : q ≠ o) (s0 : s ≠ o) : swap p q s ≠ o := by
  by_cases h : s = p
  · rw [h, swap_l]; exact q0
  by_cases k : s = q
  · rw [k, swap_r]; exact p0
  · rw [swap_n h k]; exact s0
theorem rule_nameless (o : A) : Nameless o (rule o) := fun p q p0 q0 s r => by
  unfold rule
  by_cases s0 : s = o
  · rw [s0, swap_o p0 q0, if_pos rfl, if_pos rfl]
  · rw [if_neg (swap_not p0 q0 s0), if_neg s0]
    by_cases r0 : r = o
    · rw [r0, swap_o p0 q0, if_pos rfl, if_pos rfl]
    · rw [if_neg (swap_not p0 q0 r0), if_neg r0, swap_o p0 q0]
theorem read_yes (D : U → U → Bool) {u v : U} (h : D u v = true) : read o a D u v = a := if_pos h
theorem read_no (D : U → U → Bool) {u v : U} (h : D u v = false) : read o a D u v = o := if_neg (by rw [h]; decide)
theorem read_sum (a0 : a ≠ o) (D : U → U → Bool) {c w u v : U} (h : D c w = xor (D u w) (D v w)) : read o a D c w = rule o (read o a D u w) (read o a D v w) := by
  cases i : D u w <;> cases j : D v w <;> rw [i, j] at h
  · rw [read_no D h, read_no D i, read_no D j]; exact (if_pos rfl).symm
  · rw [read_yes D h, read_no D i, read_yes D j]; exact (if_pos rfl).symm
  · rw [read_yes D h, read_yes D i, read_no D j]; unfold rule; rw [if_neg a0, if_pos rfl]
  · rw [read_no D h, read_yes D i, read_yes D j]; unfold rule; rw [if_neg a0, if_neg a0]
theorem sum_fits_204 (a0 : a ≠ o) {D : U → U → Bool} (self : ∀ x, D x x = false) (two : ∀ x y, D x y = D y x) (makes : ∀ u v, D u v = true → ∃ c, ∀ w, D c w = xor (D u w) (D v w)) : OwnWays.World o (read o a D) := by
  intro u v uv
  have uv : D u v = true := by cases h : D u v with | true => rfl | false => exact absurd (read_no D h) uv
  obtain ⟨c, s⟩ := makes u v uv
  have cu : read o a D c u = a := read_yes D (by rw [s, self, two v u, uv]; rfl)
  have cv : read o a D c v = a := read_yes D (by rw [s, self, uv]; rfl)
  have flip : ∀ x y, read o a D x y = read o a D y x := fun x y => by unfold read; rw [two]
  refine ⟨c, rule o, rule o, fun w => read_sum a0 D (s w), fun w => ?_, rule_nameless o, rule_nameless o, fun h => a0 (cu.symm.trans h.1), fun h => a0 ((cu.symm.trans h.1).trans (read_no D (self u))), fun h => a0 ((cv.symm.trans h.2).trans (read_no D (self v)))⟩
  rw [flip w c, flip w u, flip w v]; exact read_sum a0 D (s w)
/-- each beats the next -/
def ring (x y : Fin 3) : Bool := y == x + 1
theorem ring_does_not {p q r : A} (h3 : Three o p q r) (a0 : a ≠ o) : ¬ OwnWays.World o (read o a ring) := fun W => by
  have e := both_ways h3 W 0 1
  rw [read_yes ring (by decide), read_no ring (by decide)] at e; exact a0 e
end
end Audit42
#print axioms Audit42.apart_anyway
#print axioms Audit42.sum_fits_204
#print axioms Audit42.ring_does_not
