import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Topology.Algebra.Order.LiminfLimsup
import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Topology.Sequences
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Topology.Algebra.InfiniteSum.NatInt
import Mathlib.Tactic
/-! # In rounds the mix evens out from every start, except on one pair and its copies

Agent-written, Dec 30, 2026 (Maldacena session). Lean 4.15.0, Mathlib. Step 162. Step 148 (the Pusey session's) proved this near even and left the way there
to computed runs. Here it is proved from every finite start.
The process: `run`. In a round every ordered pair of others there is has been done once, and things stay. So the numbers after a round are the start and one new
thing for each ordered pair of others there were before. K = what can be made from the start (`Made`). It must hang together (`Joined`).
1. `Within.round`: call a kind and one other to it a pair. The worst pair, the one with the greatest ratio of numbers, never gets worse in a round. `any_lot`:
   nor in a lot of any size.
2. `Top.before`, `no_standstill`: if after 12 rounds the worst pair were as bad as before, silence would carry over among the others of a kind.
3. `five_steps`: if silence breaks anywhere in K (`Breaks`: a silent to b, b to c, a other to c), it breaks among the others of every kind.
4. `rounds_even_out`, `shares`: so, if silence breaks somewhere, the ratio of any two kinds of K goes to 1, and each share to 1/|K|.
5. `one_pair_swings`: where silence carries over (one pair with copies, step 148) this fails. From one x and one y, x + y is at least twice as common as x after
   each odd round, and at most half as common after each even one.
6. `any_beat` (step 168): the same as 4 for any run in which each beat makes the numbers g times what a round would, up to parts that add up to a finite sum. -/
open Finset Filter Topology
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
namespace Rounds
variable {M : Type*} [AddCommGroup M] [Fintype M] [DecidableEq M]
/-- a comparison: symmetric, silent to itself, additive, and twice a meaning is nothing -/
structure Frame (M : Type*) [AddCommGroup M] where
  B : M → M → ZMod 2
  add : ∀ a m n, B a (m + n) = B a m + B a n
  self : ∀ a, B a a = 0
  symm : ∀ a b, B a b = B b a
  two : ∀ m : M, m + m = 0
variable (F : Frame M)
/-- one round: every ordered pair of others is done -/
def Q (x : M → ℝ) (m : M) : ℝ := ∑ n, if F.B m n = 1 then x n * x (m + n) else 0
variable {F}
theorem bit : ∀ a : ZMod 2, a = 0 ∨ a = 1 := by decide
theorem no1 {a : ZMod 2} (h : a = 0) (k : a = 1) : False := by rw [h] at k; exact absurd k (by decide)
theorem back (F : Frame M) (m n : M) : m + (m + n) = n := by rw [← add_assoc, F.two, zero_add]
theorem back' (F : Frame M) (m n : M) : m + n + n = m := by rw [add_assoc, F.two, add_zero]
theorem B_add' (F : Frame M) (a b m : M) : F.B (a + b) m = F.B a m + F.B b m := by rw [F.symm, F.add, F.symm m a, F.symm m b]
theorem o11 : (1 : ZMod 2) + 1 = 0 := by decide
theorem flip (F : Frame M) (f : M → ℝ) (m : M) : ∑ n, f n = ∑ n, f (m + n) :=
  (Function.Involutive.bijective (f := fun n => m + n) (fun n => back F m n)).sum_comp f |>.symm
/-- of the two makers of m, one is silent to s and one is other to it -/
theorem half {s m : M} (h : F.B s m = 1) (x : M → ℝ) : Q F x m = 2 * ∑ n, if F.B m n = 1 ∧ F.B s n = 0 then x n * x (m + n) else 0 := by
  have e : ∑ n, (if F.B m n = 1 ∧ F.B s n = 1 then x n * x (m + n) else 0) = ∑ n, if F.B m n = 1 ∧ F.B s n = 0 then x n * x (m + n) else 0 := by
    rw [flip F _ m]; refine sum_congr rfl fun n _ => ?_
    have a : (F.B m (m + n) = 1 ∧ F.B s (m + n) = 1) ↔ (F.B m n = 1 ∧ F.B s n = 0) := by
      rw [F.add, F.self, zero_add, F.add, h]; rcases bit (F.B s n) with k | k <;> rw [k] <;> simp
    simp only [a, back F]; split_ifs <;> ring
  rw [two_mul]; nth_rewrite 1 [← e]; rw [← sum_add_distrib]; unfold Q; refine sum_congr rfl fun n _ => ?_
  by_cases b : F.B m n = 1
  · by_cases k : F.B s n = 1
    · simp [b, k]
    · have k' : F.B s n = 0 := (bit _).resolve_right k
      simp [b, k']
  · simp [b]
/-- the kinds: K is shut, the numbers are above 0 on K and 0 off it -/
structure On (F : Frame M) (K : Finset M) (x : M → ℝ) : Prop where
  pos : ∀ m ∈ K, 0 < x m
  off : ∀ m, m ∉ K → x m = 0
def Shut (F : Frame M) (K : Finset M) : Prop := ∀ a ∈ K, ∀ b ∈ K, F.B a b = 1 → a + b ∈ K
/-- no kind is more than κ times as common as one that is other to it -/
def Within (F : Frame M) (K : Finset M) (κ : ℝ) (x : M → ℝ) : Prop := ∀ m ∈ K, ∀ n ∈ K, F.B m n = 1 → x m ≤ κ * x n
variable {K : Finset M} {x : M → ℝ} {κ : ℝ}
theorem On.nn (o : On F K x) (m : M) : 0 ≤ x m := by by_cases h : m ∈ K; exacts [(o.pos m h).le, (o.off m h).ge]
/-- what one round does to the pair h, l: a sum of parts, none below 0 -/
theorem gap {h l : M} (hl : F.B h l = 1) (x : M → ℝ) (κ : ℝ) : κ * Q F x l - Q F x h = 2 * ∑ n, if F.B h n = 1 ∧ F.B l n = 1 then x n * (κ * x (l + n) - x (h + n)) else 0 := by
  have s1 : F.B (h + l) h = 1 := by rw [B_add' F, F.self, zero_add, F.symm]; exact hl
  have s2 : F.B (h + l) l = 1 := by rw [B_add' F, F.self, add_zero]; exact hl
  rw [half s1, half s2, mul_left_comm, ← mul_sub, mul_sum, ← sum_sub_distrib]; congr 1; refine sum_congr rfl fun n _ => ?_
  have a : (F.B l n = 1 ∧ F.B (h + l) n = 0) ↔ (F.B h n = 1 ∧ F.B l n = 1) := by
    rw [B_add' F]; rcases bit (F.B h n) with u | u <;> rcases bit (F.B l n) with v | v <;> rw [u, v] <;> simp [o11]
  have b : (F.B h n = 1 ∧ F.B (h + l) n = 0) ↔ (F.B h n = 1 ∧ F.B l n = 1) := by
    rw [B_add' F]; rcases bit (F.B h n) with u | u <;> rcases bit (F.B l n) with v | v <;> rw [u, v] <;> simp [o11]
  simp only [a, b]; split_ifs <;> ring
theorem part_nonneg (sh : Shut F K) (o : On F K x) (w : Within F K κ x) (k0 : 0 ≤ κ) {h l : M} (hK : h ∈ K) (lK : l ∈ K) (hl : F.B h l = 1) (n : M) :
    0 ≤ if F.B h n = 1 ∧ F.B l n = 1 then x n * (κ * x (l + n) - x (h + n)) else 0 := by
  split_ifs with c
  · by_cases nK : n ∈ K
    · refine mul_nonneg (o.nn n) (sub_nonneg.2 (w _ (sh h hK n nK c.1) _ (sh l lK n nK c.2) ?_))
      rw [B_add' F, F.add, F.add, F.self, hl, c.1, F.symm n l, c.2, add_zero]; decide
    · rw [o.off n nK, zero_mul]
  · exact le_rfl
theorem On.round (sh : Shut F K) (o : On F K x) (link : ∀ m ∈ K, ∃ n ∈ K, F.B m n = 1) : On F K (Q F x) := by
  refine ⟨fun m hm => ?_, fun m hm => sum_eq_zero fun n _ => ?_⟩
  · obtain ⟨n, hn, h⟩ := link m hm
    have t := single_le_sum (f := fun n => if F.B m n = 1 then x n * x (m + n) else 0) (fun n _ => by dsimp only; split_ifs; exacts [mul_nonneg (o.nn _) (o.nn _), le_rfl]) (mem_univ n)
    have t : (if F.B m n = 1 then x n * x (m + n) else 0) ≤ Q F x m := t
    rw [if_pos h] at t; exact lt_of_lt_of_le (mul_pos (o.pos n hn) (o.pos _ (sh m hm n hn h))) t
  · split_ifs with h
    · by_cases a : n ∈ K
      · by_cases b : m + n ∈ K
        · exact absurd (by have := sh _ b n a (by rw [B_add' F, F.self, add_zero]; exact h); rwa [back' F] at this) hm
        · rw [o.off _ b, mul_zero]
      · rw [o.off n a, zero_mul]
    · rfl
/-- **The worst pair never gets worse.** -/
theorem Within.round (sh : Shut F K) (o : On F K x) (k0 : 0 ≤ κ) (w : Within F K κ x) : Within F K κ (Q F x) := by
  intro h hK l lK hl
  have := gap hl x κ
  have : 0 ≤ κ * Q F x l - Q F x h := by rw [this]; exact mul_nonneg zero_le_two (sum_nonneg fun n _ => part_nonneg sh o w k0 hK lK hl n)
  linarith
/-- h is κ times as common as l, which is other to it -/
def Top (F : Frame M) (K : Finset M) (κ : ℝ) (x : M → ℝ) (h l : M) : Prop := h ∈ K ∧ l ∈ K ∧ F.B h l = 1 ∧ x h = κ * x l
/-- If a pair is as bad as can be after the round, every part was 0 before it. -/
theorem Top.parts (sh : Shut F K) (o : On F K x) (k0 : 0 ≤ κ) (w : Within F K κ x) {h l : M} (t : Top F K κ (Q F x) h l) {n : M} (nK : n ∈ K) (hn : F.B h n = 1) (ln : F.B l n = 1) :
    x (h + n) = κ * x (l + n) := by
  obtain ⟨hK, lK, hl, e⟩ := t
  have g := gap hl x κ; rw [← e, sub_self] at g
  have z : ∑ n, (if F.B h n = 1 ∧ F.B l n = 1 then x n * (κ * x (l + n) - x (h + n)) else 0) = 0 := by linarith
  have := (sum_eq_zero_iff_of_nonneg fun n _ => part_nonneg sh o w k0 hK lK hl n).1 z n (mem_univ n)
  rw [if_pos ⟨hn, ln⟩] at this
  rcases mul_eq_zero.1 this with q | q
  · exact absurd q (o.pos n nK).ne'
  · linarith
/-- **One round back.** Then every kind r other to h and silent to l was κ times as common as h. (So was l itself.) -/
theorem Top.before (sh : Shut F K) (o : On F K x) (k0 : 0 < κ) (w : Within F K κ x) {h l : M} (t : Top F K κ (Q F x) h l) {r : M} (rK : r ∈ K) (rh : F.B r h = 1) (rl : F.B r l = 0) :
    Top F K κ x r h := by
  have ⟨hK, lK, hl, _⟩ := t
  have hs : h + l ∈ K := sh h hK l lK hl
  -- h and l have changed places
  have e1 : x l = κ * x h := by
    have := t.parts sh o k0.le w hs (by rw [F.add, F.self, zero_add]; exact hl) (by rw [F.add, F.self, add_zero, F.symm]; exact hl)
    rwa [back F, show l + (h + l) = h by rw [add_comm h l]; exact back F l h] at this
  have nK : h + r ∈ K := sh h hK r rK (by rw [F.symm]; exact rh)
  have e2 := t.parts sh o k0.le w nK (by rw [F.add, F.self, zero_add, F.symm]; exact rh) (by rw [F.add, F.symm l h, hl, F.symm l r, rl, add_zero])
  rw [back F] at e2
  have lnK : l + (h + r) ∈ K := sh l lK _ nK (by rw [F.add, F.symm l h, hl, F.symm l r, rl, add_zero])
  have b1 := w r rK h hK rh
  have b2 := w l lK _ lnK (by rw [F.add, F.self, zero_add, F.add, F.symm l h, hl, F.symm l r, rl, add_zero])
  refine ⟨rK, hK, rh, le_antisymm b1 ?_⟩
  have : x h ≤ x (l + (h + r)) := by rw [e1] at b2; exact le_of_mul_le_mul_left b2 k0
  rw [e2]; exact mul_le_mul_of_nonneg_left this k0.le
/-- l and r are linked by a chain of j silent steps among the others of h -/
def Steps (F : Frame M) (K : Finset M) (h l : M) : ℕ → M → Prop
  | 0, r => r = l
  | j + 1, r => ∃ q, Steps F K h l j q ∧ r ∈ K ∧ F.B r h = 1 ∧ F.B r q = 0
/-- the turn by w: what is other to w gets w added -/
def turn (F : Frame M) (w m : M) : M := if F.B w m = 1 then m + w else m
theorem turn_one {a m : M} (h : F.B a m = 1) : turn F a m = m + a := if_pos h
theorem turn_zero {a m : M} (h : F.B a m = 0) : turn F a m = m := if_neg fun k => no1 h k
theorem turn_turn (F : Frame M) (a m : M) : turn F a (turn F a m) = m := by
  rcases bit (F.B a m) with h | h
  · rw [turn_zero h, turn_zero h]
  · rw [turn_one h, turn_one (by rw [F.add, h, F.self, add_zero]), add_assoc, F.two, add_zero]
theorem turn_B (F : Frame M) (a m n : M) : F.B (turn F a m) (turn F a n) = F.B m n := by
  rcases bit (F.B a m) with h | h <;> rcases bit (F.B a n) with k | k
  · rw [turn_zero h, turn_zero k]
  · rw [turn_zero h, turn_one k, F.add, F.symm m a, h, add_zero]
  · rw [turn_one h, turn_zero k, B_add' F, k, add_zero]
  · rw [turn_one h, turn_one k, B_add' F, F.add, F.add, F.self, k, F.symm m a, h, add_zero, add_assoc, o11, add_zero]
theorem turn_in (sh : Shut F K) {a m : M} (ha : a ∈ K) (hm : m ∈ K) : turn F a m ∈ K := by
  rcases bit (F.B a m) with h | h
  · rw [turn_zero h]; exact hm
  · rw [turn_one h]; exact sh m hm a ha (by rw [F.symm]; exact h)
theorem move (F : Frame M) {m m' : M} (h : F.B m m' = 1) : turn F (m + m') m = m' := by
  rw [turn_one (by rw [B_add' F, F.self, zero_add, F.symm]; exact h), back F]
/-- the others of u in K -/
def oth (F : Frame M) (K : Finset M) (u : M) : Finset M := K.filter fun n => F.B u n = 1
theorem mem_oth {u n : M} : n ∈ oth F K u ↔ n ∈ K ∧ F.B u n = 1 := mem_filter
theorem count_le (sh : Shut F K) {u v : M} (uK : u ∈ K) (vK : v ∈ K) (h : F.B u v = 1) : (oth F K u).card ≤ (oth F K v).card := by
  have wK := sh u uK v vK h
  refine card_le_card_of_injOn (turn F (u + v)) (fun n hn => ?_) (fun a _ b _ e => by rw [← turn_turn F (u + v) a, e, turn_turn])
  have hn := mem_oth.1 (mem_coe.1 hn)
  refine mem_coe.2 (mem_oth.2 ⟨turn_in sh wK hn.1, ?_⟩)
  have := turn_B F (u + v) u n; rw [move F h] at this; rw [this]; exact hn.2
theorem count_eq (sh : Shut F K) {u v : M} (uK : u ∈ K) (vK : v ∈ K) (h : F.B u v = 1) : (oth F K u).card = (oth F K v).card :=
  le_antisymm (count_le sh uK vK h) (count_le sh vK uK (by rw [F.symm]; exact h))
theorem Q_oth (o : On F K x) (m : M) : Q F x m = ∑ n ∈ oth F K m, x n * x (m + n) := by
  unfold Q oth; rw [sum_filter, ← sum_subset (subset_univ K) fun n _ hn => by rw [o.off n hn]; simp]
theorem run_on (sh : Shut F K) (link : ∀ m ∈ K, ∃ n ∈ K, F.B m n = 1) (o : On F K x) : ∀ j, On F K ((Q F)^[j] x)
  | 0 => o
  | j + 1 => by rw [Function.iterate_succ_apply']; exact (run_on sh link o j).round sh link
theorem run_within (sh : Shut F K) (link : ∀ m ∈ K, ∃ n ∈ K, F.B m n = 1) (o : On F K x) (k0 : 0 ≤ κ) (w : Within F K κ x) : ∀ j, Within F K κ ((Q F)^[j] x)
  | 0 => w
  | j + 1 => by rw [Function.iterate_succ_apply']; exact (run_within sh link o k0 w j).round sh (run_on sh link o j) k0
/-- Two rounds back, h is on top again, over all that a silent step reaches. -/
theorem Top.two_back (sh : Shut F K) (link : ∀ m ∈ K, ∃ n ∈ K, F.B m n = 1) (o : On F K x) (k0 : 0 < κ) (w : Within F K κ x) {h l r : M} (t : Top F K κ (Q F (Q F x)) h l) (rK : r ∈ K) (rh : F.B r h = 1) (rl : F.B r l = 0) :
    Top F K κ (Q F x) r h ∧ Top F K κ x h r := by
  have a := t.before sh (o.round sh link) k0 (w.round sh o k0.le) rK rh rl
  exact ⟨a, a.before sh o k0 w t.1 (by rw [F.symm]; exact rh) (F.self h)⟩
theorem Top.many_back (sh : Shut F K) (link : ∀ m ∈ K, ∃ n ∈ K, F.B m n = 1) (o : On F K x) (k0 : 0 < κ) (w : Within F K κ x) {h l : M} : ∀ (j i : ℕ), Top F K κ ((Q F)^[i + 2 * j] x) h l →
    ∀ r, Steps F K h l j r → Top F K κ ((Q F)^[i] x) h r
  | 0, i, t, r, s => by have : r = l := s; rw [this]; exact t
  | j + 1, i, t, r, ⟨q, s, rK, rh, rq⟩ => by
    have t' : Top F K κ ((Q F)^[(i + 2) + 2 * j] x) h l := by rw [show i + 2 + 2 * j = i + 2 * (j + 1) by ring]; exact t
    have := Top.many_back sh link o k0 w j (i + 2) t' q s
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply'] at this
    exact (this.two_back sh link (run_on sh link o i) k0 (run_within sh link o k0.le w i) rK rh rq).2
/-- **No standstill.** If the others of each kind hang together by silence, no pair can be as bad after 2 J + 2 rounds as the worst was before. -/
theorem no_standstill (sh : Shut F K) (link : ∀ m ∈ K, ∃ n ∈ K, F.B m n = 1) {J : ℕ} (mixed : ∀ h ∈ K, ∀ l ∈ K, F.B l h = 1 → ∀ r ∈ K, F.B r h = 1 → Steps F K h l J r)
    (o : On F K x) (k1 : 1 < κ) (w : Within F K κ x) : ∀ h l, ¬ Top F K κ ((Q F)^[2 + 2 * J] x) h l := by
  intro h l t
  have k0 : 0 < κ := by linarith
  have ⟨hK, lK, hl, _⟩ := t
  have lh : F.B l h = 1 := by rw [F.symm]; exact hl
  set y := x with hy
  have t2 : ∀ r ∈ K, F.B r h = 1 → Top F K κ (Q F (Q F y)) h r := fun r rK rh => t.many_back sh link o k0 w J 2 r (mixed h hK l lK lh r rK rh)
  have o1 := o.round sh link; have w1 := w.round sh o k0.le
  have both : ∀ r ∈ K, F.B r h = 1 → Top F K κ (Q F y) r h ∧ Top F K κ y h r := fun r rK rh => (t2 r rK rh).two_back sh link o k0 w rK rh (F.self r)
  -- a kind silent to h, but linked to one of its others, is as common as h, in both rounds
  have hi : ∀ q ∈ K, F.B q h = 0 → ∀ r ∈ K, F.B r h = 1 → F.B q r = 1 → y q = y h ∧ Q F y q = Q F y h := by
    intro q qK qh r rK rh qr
    have rq : F.B r q = 1 := by rw [F.symm]; exact qr
    have nK : r + q ∈ K := sh r rK q qK rq
    have nh : F.B (r + q) h = 1 := by rw [B_add' F, rh, qh, add_zero]
    have hn : F.B h (r + q) = 1 := by rw [F.symm]; exact nh
    have rn : F.B r (r + q) = 1 := by rw [F.add, F.self, zero_add]; exact rq
    have hnK : h + (r + q) ∈ K := sh h hK _ nK hn
    have hnh : F.B (h + (r + q)) h = 1 := by rw [B_add' F, F.self, zero_add]; exact nh
    constructor
    · have e := (both r rK rh).1.parts sh o k0.le w nK rn hn
      rw [back F] at e; rw [e]; exact ((both _ hnK hnh).2.2.2.2).symm
    · have e := (t2 r rK rh).parts sh o1 k0.le w1 nK hn rn
      rw [back F, (both _ hnK hnh).1.2.2.2] at e; exact (mul_left_cancel₀ k0.ne' e).symm
  have yh := o.pos h hK
  -- so such a kind is other to nothing that is silent to h
  have only : ∀ q ∈ K, F.B q h = 0 → ∀ r ∈ K, F.B r h = 1 → F.B q r = 1 → ∀ n ∈ K, F.B q n = 1 → F.B n h = 1 := by
    intro q qK qh r rK rh qr n nK qn
    by_contra c; have nh : F.B n h = 0 := (bit _).resolve_right c
    have v0 : 0 < y h / κ := div_pos yh k0
    have vh : y h / κ < y h := div_lt_self yh k1
    set v : ℝ := y h / κ with hv
    have low : ∀ r ∈ K, F.B r h = 1 → y r = v := fun r rK rh => by have := (both r rK rh).2.2.2.2; rw [hv, this]; field_simp
    have made_h : Q F y h = (oth F K q).card * (v * v) := by
      rw [Q_oth o, count_eq sh qK rK qr, count_eq sh rK hK rh, ← nsmul_eq_mul, ← sum_const]
      refine sum_congr rfl fun n hn => ?_
      have ⟨nK, hn⟩ := mem_oth.1 hn
      rw [low n nK (by rw [F.symm]; exact hn), low _ (sh h hK n nK hn) (by rw [B_add' F, F.self, zero_add, F.symm]; exact hn)]
    -- a kind silent to h that is other to q is as common as h
    have up : ∀ n ∈ K, F.B q n = 1 → F.B n h = 0 → y n = y h := by
      intro n nK qn nh
      rcases bit (F.B n r) with z | z
      · exact (hi n nK nh (r + q) (sh r rK q qK (by rw [F.symm]; exact qr)) (by rw [B_add' F, rh, qh, add_zero]) (by rw [F.add, z, zero_add, F.symm]; exact qn)).1
      · exact (hi n nK nh r rK rh z).1
    have more : (oth F K q).card * (v * v) < Q F y q := by
      rw [Q_oth o, ← nsmul_eq_mul, ← sum_const]
      have hq : ∀ n ∈ K, F.B q n = 1 → (q + n ∈ K ∧ F.B q (q + n) = 1 ∧ F.B (q + n) h = F.B n h) := fun n nK qn => ⟨sh q qK n nK qn, by rw [F.add, F.self, zero_add]; exact qn, by rw [B_add' F, qh, zero_add]⟩
      refine sum_lt_sum (fun n hn => ?_) ⟨n, mem_oth.2 ⟨nK, qn⟩, ?_⟩
      · have ⟨nK, qn⟩ := mem_oth.1 hn
        obtain ⟨a, b, c⟩ := hq n nK qn
        rcases bit (F.B n h) with z | z
        · rw [up n nK qn z, up _ a b (c.trans z)]; exact mul_le_mul vh.le vh.le v0.le yh.le
        · rw [low n nK z, low _ a (c.trans z)]
      · obtain ⟨a, b, c⟩ := hq n nK qn
        rw [up n nK qn nh, up _ a b (c.trans nh)]; exact mul_lt_mul'' vh vh v0.le v0.le
    rw [← made_h, (hi q qK qh r rK rh qr).2] at more; exact lt_irrefl _ more
  -- so silence carries over among the others of h
  have over : ∀ a ∈ K, ∀ b ∈ K, ∀ c ∈ K, F.B a h = 1 → F.B b h = 1 → F.B c h = 1 → F.B a b = 0 → F.B b c = 0 → F.B a c = 0 := by
    intro a aK b bK c cK ah bh ch ab bc
    by_contra n; have ac : F.B a c = 1 := (bit _).resolve_left n
    have qK := sh a aK c cK ac
    have qh : F.B (a + c) h = 0 := by rw [B_add' F, ah, ch, o11]
    have qa : F.B (a + c) a = 1 := by rw [B_add' F, F.self, zero_add, F.symm]; exact ac
    have sub : oth F K (a + c) ⊆ oth F K h := fun n hn => mem_oth.2 ⟨(mem_oth.1 hn).1, by rw [F.symm]; exact only _ qK qh a aK ah qa n (mem_oth.1 hn).1 (mem_oth.1 hn).2⟩
    have e := eq_of_subset_of_card_le sub (by rw [count_eq sh qK aK qa, count_eq sh aK hK ah])
    have : b ∈ oth F K (a + c) := by rw [e]; exact mem_oth.2 ⟨bK, by rw [F.symm]; exact bh⟩
    have := (mem_oth.1 this).2; rw [B_add' F, ab, F.symm c b, bc] at this; exact no1 (add_zero 0) this
  have all : ∀ j r, Steps F K h l j r → r ∈ K ∧ F.B r h = 1 ∧ F.B l r = 0 := by
    intro j; induction j with
    | zero => intro r s; have : r = l := s; rw [this]; exact ⟨lK, lh, F.self l⟩
    | succ j ih =>
      rintro r ⟨q, s, rK, rh, rq⟩
      obtain ⟨qK, qh, lq⟩ := ih q s
      exact ⟨rK, rh, over l lK q qK r rK lh qh rh lq (by rw [F.symm]; exact rq)⟩
  have hlK : h + l ∈ K := sh h hK l lK hl
  exact no1 (all J _ (mixed h hK l lK lh _ hlK (by rw [B_add' F, F.self, zero_add]; exact lh))).2.2 (by rw [F.add, F.self, add_zero]; exact lh)

/-- K hangs together -/
def Joined (F : Frame M) (K : Finset M) : Prop := ∀ a ∈ K, ∀ b ∈ K, Relation.ReflTransGen (fun a b => a ∈ K ∧ b ∈ K ∧ F.B a b = 1) a b
/-- somewhere silence does not carry over: a is silent to b and b to c, but a is other to c. (Else K is one pair with copies: step 148.) -/
def Breaks (F : Frame M) (K : Finset M) : Prop := ∃ a ∈ K, ∃ b ∈ K, ∃ c ∈ K, F.B a b = 0 ∧ F.B b c = 0 ∧ F.B a c = 1
/-- the same, among the others of h -/
def BreaksAt (F : Frame M) (K : Finset M) (h : M) : Prop := ∃ a ∈ K, ∃ b ∈ K, ∃ c ∈ K, F.B a h = 1 ∧ F.B b h = 1 ∧ F.B c h = 1 ∧ F.B a b = 0 ∧ F.B b c = 0 ∧ F.B a c = 1
theorem breaks_somewhere (sh : Shut F K) (jo : Joined F K) (br : Breaks F K) : ∃ h ∈ K, BreaksAt F K h := by
  obtain ⟨a, aK, b, bK, c, cK, ab, bc, ac⟩ := br
  by_contra none
  have none : ∀ h ∈ K, ¬ BreaksAt F K h := fun h hK b => none ⟨h, hK, b⟩
  have : ∀ m, Relation.ReflTransGen (fun a b => a ∈ K ∧ b ∈ K ∧ F.B a b = 1) a m → F.B m a = 1 ∨ F.B m c = 1 := by
    intro m p; induction p with
    | refl => exact Or.inr ac
    | @tail u w _ e ih =>
      obtain ⟨uK, wK, uw⟩ := e
      by_contra n; rw [not_or] at n
      have wa := (bit _).resolve_right n.1; have wc := (bit _).resolve_right n.2
      have aw : F.B a w = 0 := by rw [F.symm]; exact wa
      rcases bit (F.B u a) with ua | ua
      · have uc := ih.resolve_left fun h => no1 ua h
        exact none (u + c) (sh u uK c cK uc) ⟨a, aK, w, wK, c, cK, by rw [F.add, F.symm a u, ua, ac, zero_add], by rw [F.add, F.symm w u, uw, wc, add_zero],
          by rw [F.add, F.self, F.symm c u, uc, add_zero], aw, wc, ac⟩
      · rcases bit (F.B u c) with uc | uc
        · exact none (u + a) (sh u uK a aK ua) ⟨a, aK, w, wK, c, cK, by rw [F.add, F.self, F.symm a u, ua, add_zero], by rw [F.add, F.symm w u, uw, wa, add_zero],
            by rw [F.add, F.symm c u, uc, F.symm c a, ac, zero_add], aw, wc, ac⟩
        · exact none u uK ⟨a, aK, w, wK, c, cK, by rw [F.symm]; exact ua, by rw [F.symm]; exact uw, by rw [F.symm]; exact uc, aw, wc, ac⟩
  rcases this b (jo a aK b bK) with h | h
  · rw [F.symm, ab] at h; exact no1 rfl h
  · rw [bc] at h; exact no1 rfl h
theorem breaks_everywhere (sh : Shut F K) (jo : Joined F K) (br : Breaks F K) : ∀ h ∈ K, BreaksAt F K h := by
  obtain ⟨h0, h0K, b0⟩ := breaks_somewhere sh jo br
  intro h hK
  have p := jo h0 h0K h hK
  induction p with
  | refl => exact b0
  | @tail u w _ e ih =>
    obtain ⟨uK, wK, uw⟩ := e
    obtain ⟨a, aK, b, bK, c, cK, au, bu, cu, ab, bc, ac⟩ := ih uK
    have k := sh u uK w wK uw
    have t : ∀ m, F.B (turn F (u + w) m) w = F.B m u := fun m => by have := turn_B F (u + w) m u; rwa [move F uw] at this
    exact ⟨_, turn_in sh k aK, _, turn_in sh k bK, _, turn_in sh k cK, (t a).trans au, (t b).trans bu, (t c).trans cu, (turn_B F _ _ _).trans ab, (turn_B F _ _ _).trans bc, (turn_B F _ _ _).trans ac⟩
/-- Then the others of each kind hang together by silence, in five steps. -/
theorem five_steps (sh : Shut F K) (jo : Joined F K) (br : Breaks F K) : ∀ h ∈ K, ∀ l ∈ K, F.B l h = 1 → ∀ r ∈ K, F.B r h = 1 → Steps F K h l 5 r := by
  intro h hK l lK lh r rK rh
  obtain ⟨a, aK, b, bK, c, cK, ah, bh, ch, ab, bc, ac⟩ := breaks_everywhere sh jo br h hK
  have ha : F.B h a = 1 := by rw [F.symm]; exact ah
  have pK := sh h hK a aK ha
  have ph : F.B (h + a) h = 1 := by rw [B_add' F, F.self, zero_add]; exact ah
  have ba : F.B b a = 0 := by rw [F.symm]; exact ab
  have cb : F.B c b = 0 := by rw [F.symm]; exact bc
  -- what is other to h is silent to a or to h + a
  have two : ∀ m, F.B m h = 1 → F.B m a = 0 ∨ F.B m (h + a) = 0 := fun m mh => by
    rcases bit (F.B m a) with z | z
    · exact Or.inl z
    · exact Or.inr (by rw [F.add, mh, z, o11])
  have cp : F.B c (h + a) = 0 := (two c ch).resolve_left fun z => no1 z (by rw [F.symm]; exact ac)
  have pc : F.B (h + a) c = 0 := by rw [F.symm]; exact cp
  have sy : ∀ {u v}, F.B u v = 0 → F.B v u = 0 := fun h => by rw [F.symm]; exact h
  rcases two l lh with z | z <;> rcases two r rh with w | w
  · exact ⟨a, ⟨a, ⟨a, ⟨a, ⟨l, rfl, aK, ah, sy z⟩, aK, ah, F.self a⟩, aK, ah, F.self a⟩, aK, ah, F.self a⟩, rK, rh, w⟩
  · exact ⟨h + a, ⟨c, ⟨b, ⟨a, ⟨l, rfl, aK, ah, sy z⟩, bK, bh, ba⟩, cK, ch, cb⟩, pK, ph, pc⟩, rK, rh, w⟩
  · exact ⟨a, ⟨b, ⟨c, ⟨h + a, ⟨l, rfl, pK, ph, sy z⟩, cK, ch, cp⟩, bK, bh, bc⟩, aK, ah, ab⟩, rK, rh, w⟩
  · exact ⟨h + a, ⟨h + a, ⟨h + a, ⟨h + a, ⟨l, rfl, pK, ph, sy z⟩, pK, ph, F.self _⟩, pK, ph, F.self _⟩, pK, ph, F.self _⟩, rK, rh, w⟩
theorem linked (jo : Joined F K) (br : Breaks F K) : ∀ m ∈ K, ∃ n ∈ K, F.B m n = 1 := by
  obtain ⟨a, aK, b, bK, c, cK, ab, bc, ac⟩ := br
  intro m mK
  rcases Relation.ReflTransGen.cases_head (jo m mK a aK) with h | ⟨n, h, _⟩
  · rw [h]; exact ⟨c, cK, ac⟩
  · exact ⟨n, h.2.1, h.2.2⟩
/-- **No standstill**, for every frame that is not one pair with copies: after 12 rounds the worst pair is strictly better. -/
theorem twelve_rounds (sh : Shut F K) (jo : Joined F K) (br : Breaks F K) (o : On F K x) (k1 : 1 < κ) (w : Within F K κ x) : ∀ h ∈ K, ∀ l ∈ K, F.B h l = 1 → (Q F)^[12] x h < κ * (Q F)^[12] x l :=
  fun h hK l lK hl => lt_of_le_of_ne (run_within sh (linked jo br) o (by linarith) w 12 h hK l lK hl) fun e => no_standstill (J := 5) sh (linked jo br) (five_steps sh jo br) o k1 w h l ⟨hK, lK, hl, e⟩

/-- the numbers after t rounds: the start, and one new thing for each ordered pair of others there were before -/
def run (F : Frame M) (s : M → ℕ) : ℕ → M → ℕ
  | 0 => s
  | t + 1 => fun m => s m + ∑ n, if F.B m n = 1 then run F s t n * run F s t (m + n) else 0
/-- K is what can be made from the start s: shut, with the start in it, and the least such -/
structure Made (F : Frame M) (s : M → ℕ) (K : Finset M) : Prop where
  shut : Shut F K
  start : ∀ m, s m ≠ 0 → m ∈ K
  least : ∀ P : Finset M, Shut F P → (∀ m, s m ≠ 0 → m ∈ P) → K ⊆ P
variable {s : M → ℕ}
/-- the numbers as reals -/
def X (F : Frame M) (s : M → ℕ) (t : ℕ) (m : M) : ℝ := (run F s t m : ℝ)
theorem X_succ (t : ℕ) (m : M) : X F s (t + 1) m = s m + Q F (X F s t) m := by
  unfold X Q; simp only [run]; push_cast; congr 1
theorem run_off (md : Made F s K) : ∀ t m, m ∉ K → run F s t m = 0
  | 0, m, h => by by_contra c; exact h (md.start m c)
  | t + 1, m, h => by
    show s m + _ = 0
    have e : s m = 0 := by by_contra c; exact h (md.start m c)
    rw [e, zero_add]
    refine sum_eq_zero fun n _ => ?_
    split_ifs with b
    · by_cases a : n ∈ K
      · by_cases c : m + n ∈ K
        · exact absurd (by have := md.shut _ c n a (by rw [B_add' F, F.self, add_zero]; exact b); rwa [back' F] at this) h
        · rw [run_off md t _ c, mul_zero]
      · rw [run_off md t n a, zero_mul]
    · rfl
theorem run_mono : ∀ t m, run F s t m ≤ run F s (t + 1) m
  | 0, m => Nat.le_add_right _ _
  | t + 1, m => by
    show s m + _ ≤ s m + _
    refine Nat.add_le_add_left (sum_le_sum fun n _ => ?_) _
    split_ifs
    · exact Nat.mul_le_mul (run_mono t n) (run_mono t _)
    · exact le_rfl
theorem run_mono' {t t' : ℕ} (h : t ≤ t') (m : M) : run F s t m ≤ run F s t' m := monotone_nat_of_le_succ (f := fun t => run F s t m) (fun t => run_mono t m) h
/-- all that can be made is there after finitely many rounds -/
theorem all_there (md : Made F s K) : ∃ T, ∀ m ∈ K, 0 < run F s T m := by
  classical
  have : K ⊆ univ.filter fun m => ∃ t, 0 < run F s t m := by
    refine md.least _ (fun a ha b hb h => ?_) fun m h => mem_filter.2 ⟨mem_univ _, 0, Nat.pos_of_ne_zero h⟩
    obtain ⟨t, ht⟩ := (mem_filter.1 ha).2; obtain ⟨u, hu⟩ := (mem_filter.1 hb).2
    refine mem_filter.2 ⟨mem_univ _, max t u + 1, ?_⟩
    show 0 < s (a + b) + _
    refine Nat.add_pos_right _ (sum_pos' (fun _ _ => Nat.zero_le _) ⟨a, mem_univ _, ?_⟩)
    rw [if_pos (by rw [B_add' F, F.self, zero_add, F.symm]; exact h), show a + b + a = b by rw [add_comm a b]; exact back' F b a]
    exact Nat.mul_pos (lt_of_lt_of_le ht (run_mono' (le_max_left _ _) _)) (lt_of_lt_of_le hu (run_mono' (le_max_right _ _) _))
  have f : ∀ m ∈ K, ∃ t, 0 < run F s t m := fun m h => (mem_filter.1 (this h)).2
  choose! g hg using f
  exact ⟨K.sup g, fun m h => lt_of_lt_of_le (hg m h) (run_mono' (le_sup h) m)⟩
/-- with a head start C -/
def Slack (F : Frame M) (K : Finset M) (C κ : ℝ) (x : M → ℝ) : Prop := ∀ m ∈ K, ∀ n ∈ K, F.B m n = 1 → x m + C ≤ κ * x n
theorem Slack.within {C : ℝ} (c0 : 0 ≤ C) (h : Slack F K C κ x) : Within F K κ x := fun m hm n hn b => by have := h m hm n hn b; linarith
/-- A head start as large as the start itself is never lost. -/
theorem Slack.next (sh : Shut F K) (o : On F K x) (one : ∀ m ∈ K, 1 ≤ x m) {C : ℝ} (c0 : 0 ≤ C) (k0 : 0 ≤ κ) {s : M → ℝ} (s0 : ∀ m, 0 ≤ s m) (sC : ∀ m, s m ≤ C) (h : Slack F K C κ x) :
    Slack F K C κ fun m => s m + Q F x m := by
  intro a aK b bK ab
  have g := gap ab x κ
  have cK := sh a aK b bK ab
  have t := single_le_sum (f := fun n => if F.B a n = 1 ∧ F.B b n = 1 then x n * (κ * x (b + n) - x (a + n)) else 0) (fun n _ => part_nonneg sh o (h.within c0) k0 aK bK ab n) (mem_univ (a + b))
  have t : (if F.B a (a + b) = 1 ∧ F.B b (a + b) = 1 then x (a + b) * (κ * x (b + (a + b)) - x (a + (a + b))) else 0) ≤ _ := t
  rw [if_pos ⟨by rw [F.add, F.self, zero_add]; exact ab, by rw [F.add, F.self, add_zero, F.symm]; exact ab⟩, back F, show b + (a + b) = a by rw [add_comm a b]; exact back F b a] at t
  have u := h b bK a aK (by rw [F.symm]; exact ab)
  have v : C ≤ x (a + b) * (κ * x a - x b) := by nlinarith [one _ cK]
  have w := mul_nonneg k0 (s0 b)
  show s a + Q F x a + C ≤ κ * (s b + Q F x b)
  linarith [sC a]
theorem X_on (md : Made F s K) {T : ℕ} (all : ∀ m ∈ K, 0 < run F s T m) {t : ℕ} (h : T ≤ t) : On F K (X F s t) :=
  ⟨fun m hm => Nat.cast_pos.2 (lt_of_lt_of_le (all m hm) (run_mono' h m)), fun m hm => by unfold X; rw [run_off md t m hm]; exact Nat.cast_zero⟩
theorem X_one {T : ℕ} (all : ∀ m ∈ K, 0 < run F s T m) {t : ℕ} (h : T ≤ t) : ∀ m ∈ K, 1 ≤ X F s t m := fun m hm => by
  have := lt_of_lt_of_le (all m hm) (run_mono' h m); unfold X; exact_mod_cast this
/-- the numbers grow without end -/
theorem X_grow (md : Made F s K) (link : ∀ m ∈ K, ∃ n ∈ K, F.B m n = 1) {T : ℕ} (all : ∀ m ∈ K, 0 < run F s T m) : ∀ j : ℕ, ∀ m ∈ K, (j : ℝ) + 1 ≤ X F s (T + j) m
  | 0, m, hm => by have := X_one (F := F) all (le_refl T) m hm; simpa using this
  | j + 1, m, hm => by
    obtain ⟨n, nK, h⟩ := link m hm
    have o := X_on md all (Nat.le_add_right T j)
    have a := X_grow md link all j n nK
    have b := X_grow md link all j _ (md.shut m hm n nK h)
    have t := single_le_sum (f := fun k => if F.B m k = 1 ∧ F.B n k = 0 then X F s (T + j) k * X F s (T + j) (m + k) else 0) (fun k _ => by dsimp only; split_ifs; exacts [mul_nonneg (o.nn _) (o.nn _), le_rfl]) (mem_univ n)
    have t : (if F.B m n = 1 ∧ F.B n n = 0 then X F s (T + j) n * X F s (T + j) (m + n) else 0) ≤ _ := t
    rw [if_pos ⟨h, F.self n⟩] at t
    rw [← add_assoc, X_succ, half (by rw [F.symm]; exact h : F.B n m = 1)]
    have s0 : (0 : ℝ) ≤ s m := Nat.cast_nonneg _
    have j0 : (0 : ℝ) ≤ j := Nat.cast_nonneg _
    push_cast; nlinarith
theorem Q_scale (x : M → ℝ) (c : ℝ) (m : M) : Q F (fun m => x m / c) m = Q F x m / c ^ 2 := by
  unfold Q; rw [sum_div]; refine sum_congr rfl fun n _ => ?_
  split_ifs
  · rw [div_mul_div_comm, sq]
  · rw [zero_div]
theorem Q_cont : Continuous (Q F) := continuous_pi fun m => continuous_finset_sum _ fun n _ => by
  by_cases h : F.B m n = 1
  · simp only [if_pos h]; exact (continuous_apply n).mul (continuous_apply (m + n))
  · simp only [if_neg h]; exact continuous_const
/-- **The worst pair becomes as good as one likes.** -/
theorem as_near (md : Made F s K) (jo : Joined F K) (br : Breaks F K) (k1 : 1 < κ) : ∃ T, ∀ t, T ≤ t → Within F K κ (X F s t) := by
  have sh := md.shut
  have link := linked jo br
  obtain ⟨T, all⟩ := all_there md
  let C : ℝ := ∑ m, (s m : ℝ)
  have s0 : ∀ m, (0 : ℝ) ≤ s m := fun m => Nat.cast_nonneg _
  have c0 : 0 ≤ C := sum_nonneg fun m _ => s0 m
  have sC : ∀ m, (s m : ℝ) ≤ C := fun m => single_le_sum (f := fun m => (s m : ℝ)) (fun m _ => s0 m) (mem_univ m)
  have keep : ∀ κ, 0 ≤ κ → ∀ t, T ≤ t → Slack F K C κ (X F s t) → ∀ j, Slack F K C κ (X F s (t + j)) := by
    intro κ k0 t ht h j; induction j with
    | zero => exact h
    | succ j ih =>
      have := ih.next sh (X_on md all (by omega)) (X_one all (by omega)) c0 k0 s0 sC
      have e : X F s (t + (j + 1)) = fun m => s m + Q F (X F s (t + j)) m := by funext m; rw [← add_assoc, X_succ]
      rw [e]; exact this
  obtain ⟨m0, m0K, br'⟩ : ∃ m0 ∈ K, True := let ⟨a, h, _⟩ := br; ⟨a, h, trivial⟩
  obtain ⟨n0, n0K, e0⟩ := link m0 m0K
  let A : Set ℝ := {κ | 0 ≤ κ ∧ ∃ t, T ≤ t ∧ Slack F K C κ (X F s t)}
  have low : ∀ κ ∈ A, 1 ≤ κ := by
    rintro κ ⟨_, t, ht, h⟩
    have a := h m0 m0K n0 n0K e0; have b := h n0 n0K m0 m0K (by rw [F.symm]; exact e0)
    have p := X_one (F := F) all ht m0 m0K; have q := X_one (F := F) all ht n0 n0K
    by_contra c; push_neg at c; nlinarith
  -- some bound holds from T on
  let κ0 : ℝ := ∑ m, X F s T m + C
  have oT := X_on md all (le_refl T)
  have k00 : 0 ≤ κ0 := add_nonneg (sum_nonneg fun m _ => oT.nn m) c0
  have h0 : Slack F K C κ0 (X F s T) := fun m _ n nK _ => by
    have a := single_le_sum (f := fun m => X F s T m) (fun m _ => oT.nn m) (mem_univ m)
    have a : X F s T m ≤ ∑ m, X F s T m := a
    have b := X_one (F := F) all (le_refl T) n nK
    have : κ0 * 1 ≤ κ0 * X F s T n := mul_le_mul_of_nonneg_left b k00
    show X F s T m + C ≤ _; have e : κ0 = ∑ m, X F s T m + C := rfl
    linarith
  have ne : A.Nonempty := ⟨κ0, k00, T, le_rfl, h0⟩
  have bd : BddBelow A := ⟨1, low⟩
  have L1 : 1 ≤ sInf A := le_csInf ne low
  -- it is enough that the best bound is 1
  suffices sInf A = 1 by
    obtain ⟨κ', ⟨k0, t, ht, h⟩, lt⟩ := exists_lt_of_csInf_lt ne (by rw [this]; exact k1)
    refine ⟨t, fun u hu m hm n hn b => ?_⟩
    have := (keep κ' k0 t ht h (u - t)).within c0 m hm n hn b
    rw [Nat.add_sub_cancel' hu] at this
    exact this.trans (mul_le_mul_of_nonneg_right lt.le ((X_on md all (ht.trans hu)).nn n))
  by_contra L
  have L1 : 1 < sInf A := lt_of_le_of_ne L1 (Ne.symm L)
  set l := sInf A with hl
  -- numbers measured against m0 stay in a box
  have box : ∀ a b, Relation.ReflTransGen (fun a b => a ∈ K ∧ b ∈ K ∧ F.B a b = 1) a b → ∃ D : ℝ, 0 < D ∧ ∀ j, X F s (T + j) a ≤ D * X F s (T + j) b := by
    intro a b p; induction p with
    | refl => exact ⟨1, one_pos, fun j => by rw [one_mul]⟩
    | @tail u w _ e ih =>
      obtain ⟨D, D0, h⟩ := ih
      refine ⟨D * (κ0 + 1), mul_pos D0 (by linarith), fun j => (h j).trans ?_⟩
      have a := (keep κ0 k00 T le_rfl h0 j).within c0 u e.1 w e.2.1 e.2.2
      have b := (X_on md all (Nat.le_add_right T j)).nn w
      rw [mul_assoc]; exact mul_le_mul_of_nonneg_left (by linarith) D0.le
  have up : ∀ m, ∃ D : ℝ, 0 < D ∧ ∀ j, X F s (T + j) m ≤ D * X F s (T + j) m0 := fun m => by
    by_cases h : m ∈ K
    · exact box m m0 (jo m h m0 m0K)
    · exact ⟨1, one_pos, fun j => by rw [(X_on md all (Nat.le_add_right T j)).off m h, one_mul]; exact (X_on md all (Nat.le_add_right T j)).nn m0⟩
  choose D D0 hD using up
  let lam : ℕ → ℝ := fun j => X F s (T + j) m0
  have lam1 : ∀ j : ℕ, (j : ℝ) + 1 ≤ lam j := fun j => X_grow md link all j m0 m0K
  have lam0 : ∀ j, 0 < lam j := fun j => lt_of_lt_of_le (by positivity) (lam1 j)
  let y : ℕ → M → ℝ := fun j m => X F s (T + j) m / lam j
  have cp : IsCompact (Set.univ.pi fun m => Set.Icc (0 : ℝ) (D m)) := isCompact_univ_pi fun m => isCompact_Icc
  obtain ⟨z, _, φ, mono, lim⟩ := cp.tendsto_subseq (x := y) fun j => Set.mem_univ_pi.2 fun m =>
    ⟨div_nonneg ((X_on md all (Nat.le_add_right T j)).nn m) (lam0 j).le, (div_le_iff₀ (lam0 j)).2 (hD m j)⟩
  have limm : ∀ m, Tendsto (fun k => X F s (T + φ k) m / lam (φ k)) atTop (𝓝 (z m)) := fun m => (tendsto_pi_nhds.1 lim) m
  have oz : On F K z := by
    refine ⟨fun m hm => ?_, fun m hm => ?_⟩
    · obtain ⟨E, E0, hE⟩ := box m0 m (jo m0 m0K m hm)
      refine lt_of_lt_of_le (inv_pos.2 E0) (ge_of_tendsto' (limm m) fun k => ?_)
      rw [le_div_iff₀ (lam0 _), inv_mul_le_iff₀ E0]; exact hE _
    · refine tendsto_nhds_unique (limm m) ?_
      have : (fun k => X F s (T + φ k) m / lam (φ k)) = fun _ => 0 := by funext k; rw [(X_on md all (Nat.le_add_right T _)).off m hm, zero_div]
      rw [this]; exact tendsto_const_nhds
  have wz : Within F K l z := by
    intro m hm n hn b
    refine le_of_forall_pos_le_add fun ε e => ?_
    have zn := oz.pos n hn
    obtain ⟨κ', ⟨k0, t, ht, h⟩, lt⟩ := exists_lt_of_csInf_lt ne (show sInf A < l + ε / z n by rw [← hl]; linarith [div_pos e zn])
    have : z m ≤ κ' * z n := by
      refine le_of_tendsto_of_tendsto (limm m) ((limm n).const_mul κ') ?_
      filter_upwards [eventually_ge_atTop t] with k hk
      have a : t ≤ T + φ k := by have := mono.id_le k; simp only [id] at this; omega
      have := (keep κ' k0 t ht h (T + φ k - t)).within c0 m hm n hn b
      rw [Nat.add_sub_cancel' a] at this
      rw [← mul_div_assoc]; exact div_le_div_of_nonneg_right this (lam0 _).le
    have q : κ' * z n ≤ (l + ε / z n) * z n := mul_le_mul_of_nonneg_right lt.le zn.le
    have : (l + ε / z n) * z n = l * z n + ε := by field_simp
    linarith
  -- after twelve more rounds the limit is strictly better than l
  have better := twelve_rounds sh jo br oz L1 wz
  have ev : ∀ᶠ κ' in 𝓝[<] l, ∀ h ∈ K, ∀ q ∈ K, F.B h q = 1 → (Q F)^[12] z h < κ' * (Q F)^[12] z q := by
    refine (eventually_all_finset K).2 fun h hK => (eventually_all_finset K).2 fun q qK => ?_
    by_cases b : F.B h q = 1
    · have : Tendsto (fun κ' => κ' * (Q F)^[12] z q) (𝓝[<] l) (𝓝 (l * (Q F)^[12] z q)) := (tendsto_id.mul_const _).mono_left nhdsWithin_le_nhds
      exact (this.eventually (lt_mem_nhds (better h hK q qK b))).mono fun _ x _ => x
    · exact Eventually.of_forall fun _ x => absurd x b
  obtain ⟨κ', hκ, lt, k0⟩ := (ev.and ((eventually_mem_nhdsWithin : ∀ᶠ a in 𝓝[<] l, a ∈ Set.Iio l).and ((lt_mem_nhds (by linarith : (0 : ℝ) < l)).filter_mono nhdsWithin_le_nhds : ∀ᶠ a in 𝓝[<] l, 0 < a))).exists
  have lamk : ∀ k : ℕ, (k : ℝ) ≤ lam (φ k) := fun k => by
    have a := lam1 (φ k); have b := mono.id_le k; simp only [id] at b
    have : (k : ℝ) ≤ φ k := by exact_mod_cast b
    linarith
  have lamT : Tendsto (fun k => lam (φ k)) atTop atTop := tendsto_atTop_mono lamk tendsto_natCast_atTop_atTop
  have small : ∀ (c : ℝ) (j : ℕ), Tendsto (fun k => c / lam (φ k) ^ 2 ^ j) atTop (𝓝 0) := fun c j => tendsto_const_nhds.div_atTop ((tendsto_pow_atTop (by positivity)).comp lamT)
  have along : ∀ j, Tendsto (fun k => fun m => X F s (T + φ k + j) m / lam (φ k) ^ 2 ^ j) atTop (𝓝 ((Q F)^[j] z)) := by
    intro j; induction j with
    | zero => refine tendsto_pi_nhds.2 fun m => ?_; simpa using limm m
    | succ j ih =>
      rw [Function.iterate_succ_apply']
      refine tendsto_pi_nhds.2 fun m => ?_
      have a := ((tendsto_pi_nhds.1 ((Q_cont (F := F)).continuousAt.tendsto.comp ih)) m).const_add 0
      have b := (small (s m) (j + 1)).add ((tendsto_pi_nhds.1 ((Q_cont (F := F)).continuousAt.tendsto.comp ih)) m)
      rw [zero_add] at b
      refine b.congr fun k => ?_
      show (s m : ℝ) / _ + Q F (fun m => X F s (T + φ k + j) m / lam (φ k) ^ 2 ^ j) m = X F s (T + φ k + (j + 1)) m / _
      rw [Q_scale, ← pow_mul, ← pow_succ, ← add_div, ← add_assoc, X_succ]
  have fin : ∀ᶠ k in atTop, ∀ h ∈ K, ∀ q ∈ K, F.B h q = 1 → X F s (T + φ k + 12) h + C ≤ κ' * X F s (T + φ k + 12) q := by
    refine (eventually_all_finset K).2 fun h hK => (eventually_all_finset K).2 fun q qK => ?_
    by_cases b : F.B h q = 1
    · have a := ((tendsto_pi_nhds.1 (along 12)) h).add (small C 12)
      have c := ((tendsto_pi_nhds.1 (along 12)) q).const_mul κ'
      rw [add_zero] at a
      refine (a.eventually_lt c (hκ h hK q qK b)).mono fun k hk _ => ?_
      rw [← add_div, ← mul_div_assoc] at hk
      exact ((div_lt_div_iff_of_pos_right (pow_pos (lam0 _) _)).1 hk).le
    · exact Eventually.of_forall fun _ x => absurd x b
  obtain ⟨k, hk⟩ := fin.exists
  have : κ' ∈ A := ⟨k0.le, _, by omega, hk⟩
  exact absurd (csInf_le bd this) (not_le.2 lt)
/-- **In rounds every frame evens out, from every start, unless it is one pair with copies.** -/
theorem rounds_even_out (md : Made F s K) (jo : Joined F K) (br : Breaks F K) : ∀ m ∈ K, ∀ n ∈ K, Tendsto (fun t => X F s t m / X F s t n) atTop (𝓝 1) := by
  obtain ⟨T, all⟩ := all_there md
  have pos : ∀ m ∈ K, ∀ᶠ t in atTop, 0 < X F s t m := fun m hm => (eventually_ge_atTop T).mono fun t ht => (X_on md all ht).pos m hm
  have near : ∀ m ∈ K, ∀ n ∈ K, F.B m n = 1 → ∀ κ : ℝ, 1 < κ → ∀ᶠ t in atTop, X F s t m ≤ κ * X F s t n := fun m hm n hn b κ k => by
    obtain ⟨U, h⟩ := as_near md jo br k; exact (eventually_ge_atTop U).mono fun t ht => h t ht m hm n hn b
  have one : ∀ m ∈ K, ∀ n ∈ K, F.B m n = 1 → Tendsto (fun t => X F s t m / X F s t n) atTop (𝓝 1) := by
    intro m hm n hn b
    refine tendsto_order.2 ⟨fun a ha => ?_, fun c hc => ?_⟩
    · rcases le_or_lt a 0 with h | h
      · filter_upwards [pos m hm, pos n hn] with t p q; exact lt_of_le_of_lt h (div_pos p q)
      · filter_upwards [pos m hm, pos n hn, near n hn m hm (by rw [F.symm]; exact b) (2 / (1 + a)) (by rw [lt_div_iff₀ (by linarith)]; linarith)] with t p q r
        rw [div_mul_eq_mul_div, le_div_iff₀ (by linarith)] at r
        rw [lt_div_iff₀ q]; nlinarith
    · filter_upwards [pos n hn, near m hm n hn b ((1 + c) / 2) (by linarith)] with t q r
      rw [div_lt_iff₀ q]; nlinarith
  intro m hm n hn
  have p := jo m hm n hn
  induction p with
  | refl => exact tendsto_const_nhds.congr' ((pos m hm).mono fun t p => (div_self p.ne').symm)
  | @tail u w _ e ih =>
    have := (ih e.1).mul (one u e.1 w e.2.1 e.2.2)
    rw [one_mul] at this
    exact this.congr' ((pos u e.1).mono fun t p => div_mul_div_cancel₀ p.ne')
/-- so each kind has the share 1/|K| in the end -/
theorem shares (md : Made F s K) (jo : Joined F K) (br : Breaks F K) : ∀ m ∈ K, Tendsto (fun t => X F s t m / ∑ n ∈ K, X F s t n) atTop (𝓝 (1 / K.card)) := by
  intro m hm
  have a := tendsto_finset_sum K fun n hn => rounds_even_out md jo br n hn m hm
  rw [sum_const, nsmul_eq_mul, mul_one] at a
  have c : (K.card : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (card_ne_zero_of_mem hm)
  refine (a.inv₀ c).congr (fun t => ?_) |>.trans (by rw [one_div])
  rw [← sum_div, inv_div]

/-- **Any lot.** Keep α of each thing and do the part θ of what is ready, any α and θ not below 0: the worst pair does not get worse. -/
theorem any_lot (sh : Shut F K) (o : On F K x) (k0 : 0 ≤ κ) (w : Within F K κ x) {α θ : ℝ} (a : 0 ≤ α) (t : 0 ≤ θ) : Within F K κ fun m => α * x m + θ * Q F x m := fun m hm n hn b => by
  have p := mul_le_mul_of_nonneg_left (w m hm n hn b) a
  have q := mul_le_mul_of_nonneg_left (w.round sh o k0 m hm n hn b) t
  show α * x m + θ * Q F x m ≤ κ * (α * x n + θ * Q F x n); linarith
/-- one pair, as numbers by two -/
def pair : Frame (ZMod 2 × ZMod 2) where
  B m n := m.1 * n.2 + m.2 * n.1
  add a m n := by simp only [Prod.fst_add, Prod.snd_add]; ring
  self := by decide
  symm a b := by ring
  two := by decide
/-- one x and one y -/
def oneEach : ZMod 2 × ZMod 2 → ℕ := fun m => if m = (1, 0) ∨ m = (0, 1) then 1 else 0
theorem pair_rounds (t : ℕ) : run pair oneEach (t + 1) (1, 0) = 1 + 2 * (run pair oneEach t (0, 1) * run pair oneEach t (1, 1)) ∧
    run pair oneEach (t + 1) (0, 1) = 1 + 2 * (run pair oneEach t (1, 0) * run pair oneEach t (1, 1)) ∧ run pair oneEach (t + 1) (1, 1) = 2 * (run pair oneEach t (1, 0) * run pair oneEach t (0, 1)) := by
  have u : (univ : Finset (ZMod 2 × ZMod 2)) = {(0, 0), (1, 0), (0, 1), (1, 1)} := by decide
  -- one round, for any numbers r
  have go : ∀ r : ZMod 2 × ZMod 2 → ℕ, ∀ m, (∑ n, if pair.B m n = 1 then r n * r (m + n) else 0) = (if pair.B m (0, 0) = 1 then r (0, 0) * r (m + (0, 0)) else 0) + ((if pair.B m (1, 0) = 1 then r (1, 0) * r (m + (1, 0)) else 0) +
      ((if pair.B m (0, 1) = 1 then r (0, 1) * r (m + (0, 1)) else 0) + (if pair.B m (1, 1) = 1 then r (1, 1) * r (m + (1, 1)) else 0))) := fun r m => by
    rw [u, sum_insert (by decide), sum_insert (by decide), sum_insert (by decide), sum_singleton]
  have s1 : oneEach (1, 0) = 1 := by decide
  have s2 : oneEach (0, 1) = 1 := by decide
  have s3 : oneEach (1, 1) = 0 := by decide
  refine ⟨?_, ?_, ?_⟩
  · show oneEach (1, 0) + _ = _
    rw [go, s1, if_neg (by decide), if_neg (by decide), if_pos (by decide), if_pos (by decide), show ((1, 0) + (0, 1) : ZMod 2 × ZMod 2) = (1, 1) by decide, show ((1, 0) + (1, 1) : ZMod 2 × ZMod 2) = (0, 1) by decide]; ring
  · show oneEach (0, 1) + _ = _
    rw [go, s2, if_neg (by decide), if_pos (by decide), if_neg (by decide), if_pos (by decide), show ((0, 1) + (1, 0) : ZMod 2 × ZMod 2) = (1, 1) by decide, show ((0, 1) + (1, 1) : ZMod 2 × ZMod 2) = (1, 0) by decide]; ring
  · show oneEach (1, 1) + _ = _
    rw [go, s3, if_neg (by decide), if_pos (by decide), if_pos (by decide), if_neg (by decide), show ((1, 1) + (1, 0) : ZMod 2 × ZMod 2) = (0, 1) by decide, show ((1, 1) + (0, 1) : ZMod 2 × ZMod 2) = (1, 0) by decide]; ring
/-- **One pair never settles.** From one x and one y, x + y is at least twice as common as x after rounds 1, 3, 5, ... and at most half as common after rounds 2, 4, 6, ... -/
theorem one_pair_swings (t : ℕ) : 2 * run pair oneEach (2 * t + 1) (1, 0) ≤ run pair oneEach (2 * t + 1) (1, 1) ∧ 2 * run pair oneEach (2 * t + 2) (1, 1) ≤ run pair oneEach (2 * t + 2) (1, 0) := by
  have same : ∀ t, run pair oneEach t (1, 0) = run pair oneEach t (0, 1) := by
    intro t; induction t with
    | zero => decide
    | succ t ih => rw [(pair_rounds t).1, (pair_rounds t).2.1, ih]
  -- x + y ahead, then behind with one to spare
  have fall : ∀ t, 2 * run pair oneEach t (1, 0) ≤ run pair oneEach t (1, 1) → 2 * run pair oneEach (t + 1) (1, 1) + 1 ≤ run pair oneEach (t + 1) (1, 0) := fun t h => by
    rw [(pair_rounds t).1, (pair_rounds t).2.2, ← same]; nlinarith [Nat.zero_le (run pair oneEach t (1, 0))]
  have rise : ∀ t, 2 * run pair oneEach t (1, 1) + 1 ≤ run pair oneEach t (1, 0) → 2 * run pair oneEach (t + 1) (1, 0) ≤ run pair oneEach (t + 1) (1, 1) := fun t h => by
    rw [(pair_rounds t).1, (pair_rounds t).2.2, ← same]
    have := Nat.mul_le_mul_left (run pair oneEach t (1, 0)) h
    nlinarith
  have odd : ∀ t, 2 * run pair oneEach (2 * t + 1) (1, 0) ≤ run pair oneEach (2 * t + 1) (1, 1) := by
    intro t; induction t with
    | zero => rw [(pair_rounds 0).1, (pair_rounds 0).2.2]; decide
    | succ t ih => exact rise _ (fall _ ih)
  exact ⟨odd t, (Nat.le_succ _).trans (fall _ (odd t))⟩
/-! ## 6. Any beat (step 168) -/
/-- if every bound above 1 holds in the end between others, all ratios go to 1 -/
theorem to_one {x : ℕ → M → ℝ} (ok : ∀ t, On F K (x t)) (jo : Joined F K) (nr : ∀ κ : ℝ, 1 < κ → ∃ T, ∀ t, T ≤ t → Within F K κ (x t)) : ∀ m ∈ K, ∀ n ∈ K, Tendsto (fun t => x t m / x t n) atTop (𝓝 1) := by
  have near : ∀ m ∈ K, ∀ n ∈ K, F.B m n = 1 → ∀ κ : ℝ, 1 < κ → ∀ᶠ t in atTop, x t m ≤ κ * x t n := fun m hm n hn b κ k => by
    obtain ⟨U, h⟩ := nr κ k; exact (eventually_ge_atTop U).mono fun t ht => h t ht m hm n hn b
  have one : ∀ m ∈ K, ∀ n ∈ K, F.B m n = 1 → Tendsto (fun t => x t m / x t n) atTop (𝓝 1) := by
    intro m hm n hn b
    refine tendsto_order.2 ⟨fun a ha => ?_, fun c hc => ?_⟩
    · rcases le_or_lt a 0 with h | h
      · exact Eventually.of_forall fun t => lt_of_le_of_lt h (div_pos ((ok t).pos m hm) ((ok t).pos n hn))
      · filter_upwards [near n hn m hm (by rw [F.symm]; exact b) (2 / (1 + a)) (by rw [lt_div_iff₀ (by linarith)]; linarith)] with t r
        have q := (ok t).pos n hn
        rw [div_mul_eq_mul_div, le_div_iff₀ (by linarith)] at r
        rw [lt_div_iff₀ q]; nlinarith
    · filter_upwards [near m hm n hn b ((1 + c) / 2) (by linarith)] with t r
      have q := (ok t).pos n hn
      rw [div_lt_iff₀ q]; nlinarith
  intro m hm n hn
  have p := jo m hm n hn
  induction p with
  | refl => exact tendsto_const_nhds.congr fun t => (div_self ((ok t).pos m hm).ne').symm
  | @tail u w _ e ih =>
    have := (ih e.1).mul (one u e.1 w e.2.1 e.2.2)
    rw [one_mul] at this
    exact this.congr fun t => div_mul_div_cancel₀ ((ok t).pos u e.1).ne'
/-- A run of beats. In beat t the numbers become g t times what a round would make of them, up to a part δ t. The g may be any numbers above 0; the δ add up to a finite sum.
What is kept from before, the start, and luck all go into δ. -/
structure Beats (F : Frame M) (K : Finset M) (x : ℕ → M → ℝ) (g δ : ℕ → ℝ) : Prop where
  ok : ∀ t, On F K (x t)
  up : ∀ t, 0 < g t
  small : ∀ t, 0 ≤ δ t ∧ δ t ≤ 1 / 2
  near : ∀ t m, |x (t + 1) m - g t * Q F (x t) m| ≤ δ t * (g t * Q F (x t) m)
  sum : Summable δ
set_option maxHeartbeats 2000000 in
/-- **In any beat that treats all ready ones alike, every frame evens out, unless it is one pair with copies.** -/
theorem any_beat (sh : Shut F K) (jo : Joined F K) (br : Breaks F K) {x : ℕ → M → ℝ} {g δ : ℕ → ℝ} (bt : Beats F K x g δ) : ∀ m ∈ K, ∀ n ∈ K, Tendsto (fun t => x t m / x t n) atTop (𝓝 1) := by
  refine to_one bt.ok jo fun κ k1 => ?_
  have link := linked jo br
  let E : ℕ → ℝ := fun t => ∑' i, 4 * δ (i + t)
  have s4 : Summable fun i => 4 * δ i := bt.sum.mul_left 4
  have E0 : ∀ t, 0 ≤ E t := fun t => tsum_nonneg fun i => by linarith [(bt.small (i + t)).1]
  have Es : ∀ t, E t = 4 * δ t + E (t + 1) := fun t => by
    have a := tsum_eq_zero_add ((summable_nat_add_iff t).2 s4)
    show ∑' i, 4 * δ (i + t) = 4 * δ t + ∑' i, 4 * δ (i + (t + 1))
    rw [a, zero_add]; congr 1; exact tsum_congr fun i => by rw [add_right_comm, add_assoc]
  have El : Tendsto E atTop (𝓝 0) := tendsto_sum_nat_add fun i => 4 * δ i
  have ex1 : ∀ t, Real.exp (-E t) ≤ 1 := fun t => Real.exp_le_one_iff.2 (by linarith [E0 t])
  have step : ∀ κ, 0 ≤ κ → ∀ t, Within F K (κ * Real.exp (-E t)) (x t) → Within F K (κ * Real.exp (-E (t + 1))) (x (t + 1)) := by
    intro κ k0 t w m hm n hn b
    have a := (w.round sh (bt.ok t) (mul_nonneg k0 (Real.exp_pos _).le)) m hm n hn b
    have p := abs_le.1 (bt.near t m); have q := abs_le.1 (bt.near t n)
    have g0 := bt.up t; obtain ⟨d0, d1⟩ := bt.small t
    have qn : 0 ≤ g t * Q F (x t) n := mul_nonneg g0.le (((bt.ok t).round sh link).nn n)
    have e : Real.exp (-E (t + 1)) = Real.exp (-E t) * Real.exp (4 * δ t) := by rw [← Real.exp_add, Es t]; congr 1; ring
    have f : 1 + δ t ≤ Real.exp (4 * δ t) * (1 - δ t) := by nlinarith [Real.add_one_le_exp (4 * δ t)]
    have c0 : 0 ≤ κ * Real.exp (-E t) := mul_nonneg k0 (Real.exp_pos _).le
    have h1 : x (t + 1) m ≤ (1 + δ t) * (g t * Q F (x t) m) := by linarith [p.2]
    have h2 : g t * Q F (x t) m ≤ κ * Real.exp (-E t) * (g t * Q F (x t) n) := by have := mul_le_mul_of_nonneg_left a g0.le; linarith
    have h3 : (1 - δ t) * (g t * Q F (x t) n) ≤ x (t + 1) n := by linarith [q.1]
    calc x (t + 1) m ≤ (1 + δ t) * (κ * Real.exp (-E t) * (g t * Q F (x t) n)) := h1.trans (mul_le_mul_of_nonneg_left h2 (by linarith))
      _ ≤ Real.exp (4 * δ t) * (1 - δ t) * (κ * Real.exp (-E t) * (g t * Q F (x t) n)) := mul_le_mul_of_nonneg_right f (mul_nonneg c0 qn)
      _ = κ * Real.exp (-E (t + 1)) * ((1 - δ t) * (g t * Q F (x t) n)) := by rw [e]; ring
      _ ≤ κ * Real.exp (-E (t + 1)) * x (t + 1) n := mul_le_mul_of_nonneg_left h3 (mul_nonneg k0 (Real.exp_pos _).le)
  have keep : ∀ κ, 0 ≤ κ → ∀ t, Within F K (κ * Real.exp (-E t)) (x t) → ∀ j, Within F K (κ * Real.exp (-E (t + j))) (x (t + j)) := by
    intro κ k0 t w j; induction j with
    | zero => exact w
    | succ j ih => exact step κ k0 (t + j) ih
  have plain : ∀ κ, 0 ≤ κ → ∀ t, Within F K (κ * Real.exp (-E t)) (x t) → Within F K κ (x t) := fun κ k0 t w m hm n hn b =>
    (w m hm n hn b).trans (mul_le_mul_of_nonneg_right (mul_le_of_le_one_right k0 (ex1 t)) ((bt.ok t).nn n))
  obtain ⟨m0, m0K, br'⟩ : ∃ m0 ∈ K, True := let ⟨a, h, _⟩ := br; ⟨a, h, trivial⟩
  obtain ⟨n0, n0K, e0⟩ := link m0 m0K
  let A : Set ℝ := {κ | 0 ≤ κ ∧ ∃ t, Within F K (κ * Real.exp (-E t)) (x t)}
  have low : ∀ κ ∈ A, 1 ≤ κ := by
    rintro κ ⟨k0, t, w⟩
    have w := plain κ k0 t w
    have a := w m0 m0K n0 n0K e0; have b := w n0 n0K m0 m0K (by rw [F.symm]; exact e0)
    have p := (bt.ok t).pos m0 m0K; have q := (bt.ok t).pos n0 n0K
    by_contra c; push_neg at c; nlinarith
  let D : ℝ := ∑ p ∈ K ×ˢ K, x 0 p.1 / x 0 p.2
  have D0 : 0 ≤ D := sum_nonneg fun p _ => div_nonneg ((bt.ok 0).nn _) ((bt.ok 0).nn _)
  let κ0 : ℝ := D * Real.exp (E 0)
  have k00 : 0 ≤ κ0 := mul_nonneg D0 (Real.exp_pos _).le
  have h0 : Within F K (κ0 * Real.exp (-E 0)) (x 0) := fun m hm n hn _ => by
    have a := single_le_sum (f := fun p : M × M => x 0 p.1 / x 0 p.2) (fun p _ => div_nonneg ((bt.ok 0).nn _) ((bt.ok 0).nn _)) (mem_product.2 ⟨hm, hn⟩ : (m, n) ∈ K ×ˢ K)
    have a : x 0 m / x 0 n ≤ D := a
    rw [show κ0 * Real.exp (-E 0) = D by show D * Real.exp (E 0) * Real.exp (-E 0) = D; rw [mul_assoc, ← Real.exp_add, add_neg_cancel, Real.exp_zero, mul_one]]
    exact (div_le_iff₀ ((bt.ok 0).pos n hn)).1 a
  have ne : A.Nonempty := ⟨κ0, k00, 0, h0⟩
  have bd : BddBelow A := ⟨1, low⟩
  have L1 : 1 ≤ sInf A := le_csInf ne low
  suffices sInf A = 1 by
    obtain ⟨κ', ⟨k0, t, h⟩, lt⟩ := exists_lt_of_csInf_lt ne (by rw [this]; exact k1)
    refine ⟨t, fun u hu m hm n hn b => ?_⟩
    have := plain κ' k0 _ (keep κ' k0 t h (u - t)) m hm n hn b
    rw [Nat.add_sub_cancel' hu] at this
    exact this.trans (mul_le_mul_of_nonneg_right lt.le ((bt.ok u).nn n))
  by_contra L
  have L1 : 1 < sInf A := lt_of_le_of_ne L1 (Ne.symm L)
  set l := sInf A with hl
  have all : ∀ j, Within F K κ0 (x j) := fun j => by have := plain κ0 k00 _ (keep κ0 k00 0 h0 j); rwa [zero_add] at this
  have box : ∀ a b, Relation.ReflTransGen (fun a b => a ∈ K ∧ b ∈ K ∧ F.B a b = 1) a b → ∃ D : ℝ, 0 < D ∧ ∀ j, x j a ≤ D * x j b := by
    intro a b p; induction p with
    | refl => exact ⟨1, one_pos, fun j => by rw [one_mul]⟩
    | @tail u w _ e ih =>
      obtain ⟨D, D0, h⟩ := ih
      refine ⟨D * (κ0 + 1), mul_pos D0 (by linarith), fun j => (h j).trans ?_⟩
      have a := all j u e.1 w e.2.1 e.2.2
      have b := (bt.ok j).nn w
      rw [mul_assoc]; exact mul_le_mul_of_nonneg_left (by linarith) D0.le
  have up : ∀ m, ∃ D : ℝ, 0 < D ∧ ∀ j, x j m ≤ D * x j m0 := fun m => by
    by_cases h : m ∈ K
    · exact box m m0 (jo m h m0 m0K)
    · exact ⟨1, one_pos, fun j => by rw [(bt.ok j).off m h, one_mul]; exact (bt.ok j).nn m0⟩
  choose C C0 hC using up
  have lam0 : ∀ j, 0 < x j m0 := fun j => (bt.ok j).pos m0 m0K
  have cp : IsCompact (Set.univ.pi fun m => Set.Icc (0 : ℝ) (C m)) := isCompact_univ_pi fun m => isCompact_Icc
  obtain ⟨z, _, φ, mono, lim⟩ := cp.tendsto_subseq (x := fun j m => x j m / x j m0) fun j => Set.mem_univ_pi.2 fun m =>
    ⟨div_nonneg ((bt.ok j).nn m) (lam0 j).le, (div_le_iff₀ (lam0 j)).2 (hC m j)⟩
  have limm : ∀ m, Tendsto (fun k => x (φ k) m / x (φ k) m0) atTop (𝓝 (z m)) := fun m => (tendsto_pi_nhds.1 lim) m
  have oz : On F K z := by
    refine ⟨fun m hm => ?_, fun m hm => ?_⟩
    · obtain ⟨E, E0, hE⟩ := box m0 m (jo m0 m0K m hm)
      refine lt_of_lt_of_le (inv_pos.2 E0) (ge_of_tendsto' (limm m) fun k => ?_)
      rw [le_div_iff₀ (lam0 _), inv_mul_le_iff₀ E0]; exact hE _
    · refine tendsto_nhds_unique (limm m) ?_
      have : (fun k => x (φ k) m / x (φ k) m0) = fun _ => 0 := by funext k; rw [(bt.ok _).off m hm, zero_div]
      rw [this]; exact tendsto_const_nhds
  have wz : Within F K l z := by
    intro m hm n hn b
    refine le_of_forall_pos_le_add fun ε e => ?_
    have zn := oz.pos n hn
    obtain ⟨κ', ⟨k0, t, h⟩, lt⟩ := exists_lt_of_csInf_lt ne (show sInf A < l + ε / z n by rw [← hl]; linarith [div_pos e zn])
    have : z m ≤ κ' * z n := by
      refine le_of_tendsto_of_tendsto (limm m) ((limm n).const_mul κ') ?_
      filter_upwards [eventually_ge_atTop t] with k hk
      have a : t ≤ φ k := hk.trans (mono.id_le k)
      have := plain κ' k0 _ (keep κ' k0 t h (φ k - t)) m hm n hn b
      rw [Nat.add_sub_cancel' a] at this
      rw [← mul_div_assoc]; exact div_le_div_of_nonneg_right this (lam0 _).le
    have q : κ' * z n ≤ (l + ε / z n) * z n := mul_le_mul_of_nonneg_right lt.le zn.le
    have : (l + ε / z n) * z n = l * z n + ε := by field_simp
    linarith
  have better := twelve_rounds sh jo br oz L1 wz
  have ev : ∀ᶠ κ' in 𝓝[<] l, ∀ h ∈ K, ∀ q ∈ K, F.B h q = 1 → (Q F)^[12] z h < κ' * (Q F)^[12] z q := by
    refine (eventually_all_finset K).2 fun h hK => (eventually_all_finset K).2 fun q qK => ?_
    by_cases b : F.B h q = 1
    · have : Tendsto (fun κ' => κ' * (Q F)^[12] z q) (𝓝[<] l) (𝓝 (l * (Q F)^[12] z q)) := (tendsto_id.mul_const _).mono_left nhdsWithin_le_nhds
      exact (this.eventually (lt_mem_nhds (better h hK q qK b))).mono fun _ x _ => x
    · exact Eventually.of_forall fun _ x => absurd x b
  obtain ⟨κ', hκ, lt, k0⟩ := (ev.and ((eventually_mem_nhdsWithin : ∀ᶠ a in 𝓝[<] l, a ∈ Set.Iio l).and ((lt_mem_nhds (by linarith : (0 : ℝ) < l)).filter_mono nhdsWithin_le_nhds : ∀ᶠ a in 𝓝[<] l, 0 < a))).exists
  -- the scale of the numbers j beats after φ k
  let σ : ℕ → ℕ → ℝ := fun k j => Nat.rec (x (φ k) m0) (fun j s => g (φ k + j) * s ^ 2) j
  have σs : ∀ k j, σ k (j + 1) = g (φ k + j) * σ k j ^ 2 := fun k j => rfl
  have σ0 : ∀ k j, 0 < σ k j := fun k j => by
    induction j with
    | zero => exact lam0 _
    | succ j ih => rw [σs]; exact mul_pos (bt.up _) (pow_pos ih 2)
  have late : ∀ j, Tendsto (fun k => φ k + j) atTop atTop := fun j => tendsto_atTop_mono (fun k => (mono.id_le k).trans (Nat.le_add_right (φ k) j)) tendsto_id
  have along : ∀ j, Tendsto (fun k => fun m => x (φ k + j) m / σ k j) atTop (𝓝 ((Q F)^[j] z)) := by
    intro j; induction j with
    | zero => exact tendsto_pi_nhds.2 fun m => limm m
    | succ j ih =>
      rw [Function.iterate_succ_apply']
      refine tendsto_pi_nhds.2 fun m => ?_
      have a := (tendsto_pi_nhds.1 ((Q_cont (F := F)).continuousAt.tendsto.comp ih)) m
      have d := (bt.sum.tendsto_atTop_zero.comp (late j)).mul a
      rw [zero_mul] at d
      have gap0 : Tendsto (fun k => x (φ k + (j + 1)) m / σ k (j + 1) - Q F (fun m => x (φ k + j) m / σ k j) m) atTop (𝓝 0) := by
        refine squeeze_zero_norm (fun k => ?_) d
        have g0 := bt.up (φ k + j); have s0 := σ0 k j; have s1 : 0 < g (φ k + j) * σ k j ^ 2 := mul_pos g0 (pow_pos s0 2)
        show |x (φ k + (j + 1)) m / σ k (j + 1) - Q F (fun m => x (φ k + j) m / σ k j) m| ≤ δ (φ k + j) * Q F (fun m => x (φ k + j) m / σ k j) m
        have e : Q F (fun m => x (φ k + j) m / σ k j) m = g (φ k + j) * Q F (x (φ k + j)) m / (g (φ k + j) * σ k j ^ 2) := by
          rw [Q_scale, mul_div_mul_left _ _ g0.ne']
        rw [e, σs, ← sub_div, abs_div, abs_of_pos s1, ← mul_div_assoc]
        exact div_le_div_of_nonneg_right (bt.near (φ k + j) m) s1.le
      have := gap0.add a
      rw [zero_add] at this
      refine this.congr fun k => ?_
      show _ - _ + Q F (fun m => x (φ k + j) m / σ k j) m = _; ring
  have exl : Tendsto (fun k => Real.exp (-E (φ k + 12))) atTop (𝓝 1) := by
    have := (Real.continuous_exp.tendsto _).comp ((El.comp (late 12)).neg)
    rwa [neg_zero, Real.exp_zero] at this
  have fin : ∀ᶠ k in atTop, ∀ h ∈ K, ∀ q ∈ K, F.B h q = 1 → x (φ k + 12) h ≤ κ' * Real.exp (-E (φ k + 12)) * x (φ k + 12) q := by
    refine (eventually_all_finset K).2 fun h hK => (eventually_all_finset K).2 fun q qK => ?_
    by_cases b : F.B h q = 1
    · have a := (tendsto_pi_nhds.1 (along 12)) h
      have c := (exl.const_mul κ').mul ((tendsto_pi_nhds.1 (along 12)) q)
      rw [mul_one] at c
      refine (a.eventually_lt c (hκ h hK q qK b)).mono fun k hk _ => ?_
      rw [← mul_div_assoc] at hk
      exact ((div_lt_div_iff_of_pos_right (σ0 k 12)).1 hk).le
    · exact Eventually.of_forall fun _ x => absurd x b
  obtain ⟨k, hk⟩ := fin.exists
  have : κ' ∈ A := ⟨k0.le, _, hk⟩
  exact absurd (csInf_le bd this) (not_le.2 lt)
end Rounds
#print axioms Rounds.Within.round
#print axioms Rounds.any_lot
#print axioms Rounds.no_standstill
#print axioms Rounds.five_steps
#print axioms Rounds.rounds_even_out
#print axioms Rounds.shares
#print axioms Rounds.one_pair_swings
#print axioms Rounds.any_beat
