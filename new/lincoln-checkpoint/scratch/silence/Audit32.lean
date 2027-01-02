/-
Audit32.lean -- audit of SILENCE.md and Silence.lean (round 32). Lean 4.15.0, core only. No `sorry`. Imports Silence, First, Audit30.
A: only others make. B: silent ones make too (`Silence.Loud`).
1. `told_from_nothing`   one of its own two makers can tell what u and v make from nothing just when u and v are other. This is step 184's "really new", asked of every made thing by its own makers. It gives A.
2. `start_tells_all`     in B nothing is lost once the start's table is there: it settles every comparison, at every depth.
   `one_bit`             from one x and one y there are two tables for B: all silent, or the right one.   `the_fact_is_enough`: so "something is other to something" settles it.
3. `any_net_fits`        with more start items the makings of B are the same for every net of otherness on them. So what B leaves out is the start's net, and no more.
4. `never_equal`         in B, from one x and one y, neither and both are each one more than x and y after every step. They are never equally common.
-/
import Silence
import First
import Audit30
namespace Audit32
open OnlyThoseTwo Thing Now EveryWorld Silence
/-! ## 1. Told from nothing -/
theorem told_from_nothing {M : Type} (F : Frame M) (u v : Thing M) : (F.B (mean F (made u v)) (mean F u) = true ∨ F.B (mean F (made u v)) (mean F v) = true) ↔ F.B (mean F u) (mean F v) = true := by
  rw [(its_makers_see F u v).1, (its_makers_see F u v).2]; exact ⟨fun h => h.elim id id, .inl⟩
/-! ## 2. The start tells all -/
theorem start_tells_all {W : Type} {p : Begins.Past W} (stops : ∀ c, Acc (First.Maker p) c) {B B' : W → W → Bool} (l : Loud p B) (l' : Loud p B') (start : ∀ s t, p s = none → p t = none → B' s t = B s t) : B' = B := by
  funext c d; exact First.an_end_settles stops ⟨l.self, l.symm, l.adds⟩ B' ⟨l'.self, l'.symm, l'.adds⟩ start c d
abbrev LW := { t : Thing (Fin 4) // All [x, y] t }
def tab (s t : LW) : Bool := one.B (mean one s.1) (mean one t.1)
theorem lp_stops : ∀ c, Acc (First.Maker lp) c := by
  have : ∀ n (c : LW), depth c.1 < n → Acc (First.Maker lp) c := fun n => by
    induction n with
    | zero => exact fun _ h => absurd h (Nat.not_lt_zero _)
    | succ n ih =>
      refine fun c h => ⟨c, fun a ⟨u, v, e, m⟩ => ih a ?_⟩
      obtain ⟨c, hc⟩ := c
      cases c with
      | start _ _ => cases e
      | made s t =>
        injection e with e; injection e with e1 e2; subst e1; subst e2
        have h : max (depth s) (depth t) + 1 < n + 1 := h
        have l1 := Nat.le_max_left (depth s) (depth t); have l2 := Nat.le_max_right (depth s) (depth t)
        rcases m with rfl | rfl
        · show depth s < n; omega
        · show depth t < n; omega
  exact fun c => this _ c (Nat.lt_succ_self _)
def X : LW := ⟨x, .there (.head _)⟩
def Y : LW := ⟨y, .there (.tail _ (.head _))⟩
theorem given_xy {c : LW} (h : lp c = none) : c = X ∨ c = Y := by
  obtain ⟨c, hc⟩ := c
  cases c with
  | made _ _ => cases h
  | start m i =>
    have k : (start m i : Thing (Fin 4)) = x ∨ start m i = y := by cases hc with | there k => exact x_or_y k
    exact k.imp Subtype.ext Subtype.ext
theorem one_bit {B : LW → LW → Bool} (l : Loud lp B) : B = (fun _ _ => false) ∨ B = tab := by
  have right : Loud lp tab := a_loud_one.1
  cases h : B X Y with
  | false =>
    refine .inl (start_tells_all lp_stops (silence_hides l) l fun s t hs ht => ?_)
    rcases given_xy hs with rfl | rfl <;> rcases given_xy ht with rfl | rfl
    · exact l.self _
    · exact h
    · exact (l.symm _ _).trans h
    · exact l.self _
  | true =>
    refine .inr (start_tells_all lp_stops right l fun s t hs ht => ?_)
    rcases given_xy hs with rfl | rfl <;> rcases given_xy ht with rfl | rfl
    · exact l.self _
    · exact h
    · exact (l.symm _ _).trans h
    · exact l.self _
/-- **On the least start the fact is enough.** Given only that something is other to something, B tells who is other to whom. -/
theorem the_fact_is_enough {B : LW → LW → Bool} (l : Loud lp B) (fact : ∃ s t, B s t = true) : B = tab := by
  rcases one_bit l with h | h
  · obtain ⟨s, t, e⟩ := fact; rw [h] at e; cases e
  · exact h
/-! ## 3. Any net fits the same makings -/
/-- written-out things over any start items at all; each two make one -/
def free {I : Type} : Begins.Past (Audit30.C I) | .base _ => none | .mk u v => some (u, v)
theorem any_net_fits {I : Type} (N : I → I → Bool) (self : ∀ i, N i i = false) (symm : ∀ i j, N i j = N j i) : Loud free (Audit30.bet N) ∧ ∀ i j, Audit30.bet N (.base i) (.base j) = N i j :=
  ⟨⟨Audit30.bet_self symm self, fun a b => Audit30.bet_symm symm b a, fun c u v h d => by
    cases c with
    | base _ => cases h
    | mk s t => cases h; exact Audit30.bet_left N _ _ d, fun u v => ⟨.mk u v, rfl⟩⟩, fun _ _ => rfl⟩
/-! ## 4. The counts in B -/
/-- how many things of each kind (neither, x, y, both), one step on: the start, and one thing for each ordered two -/
def next : Nat × Nat × Nat × Nat → Nat × Nat × Nat × Nat := fun (n, a, b, k) =>
  (n * n + a * a + b * b + k * k, 1 + (n * a + a * n + b * k + k * b), 1 + (n * b + b * n + a * k + k * a), n * k + k * n + a * b + b * a)
def count : Nat → Nat × Nat × Nat × Nat | 0 => (0, 1, 1, 0) | m + 1 => next (count m)
/-- **Never equally common.** After every step neither and both are each one more than x and than y. -/
theorem never_equal : ∀ m, ∃ k, count (m + 1) = (k + 1, k, k, k + 1)
  | 0 => ⟨1, rfl⟩
  | m + 1 => by
    obtain ⟨k, h⟩ := never_equal m
    refine ⟨4 * (k * k) + 4 * k + 1, ?_⟩
    show next (count (m + 1)) = _; rw [h]
    have e : (k + 1) * (k + 1) = k * k + 2 * k + 1 := by rw [Nat.mul_succ, Nat.succ_mul]; omega
    have e1 : (k + 1) * k = k * k + k := Nat.succ_mul k k
    have e2 : k * (k + 1) = k * k + k := Nat.mul_succ k k
    simp only [next, Prod.mk.injEq]; rw [e, e1, e2]; omega
theorem counts : count 1 = (2, 1, 1, 2) ∧ count 2 = (10, 9, 9, 10) ∧ count 3 = (362, 361, 361, 362) := by decide
end Audit32
#print axioms Audit32.told_from_nothing
#print axioms Audit32.start_tells_all
#print axioms Audit32.one_bit
#print axioms Audit32.the_fact_is_enough
#print axioms Audit32.any_net_fits
#print axioms Audit32.never_equal
#print axioms Audit32.counts
