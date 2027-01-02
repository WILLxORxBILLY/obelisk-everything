import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Topology.Algebra.Order.LiminfLimsup
import Mathlib.Topology.MetricSpace.Bounded
import Mathlib.Topology.Sequences
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic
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
end Rounds
