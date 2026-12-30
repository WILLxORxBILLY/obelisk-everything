import Mathlib.Analysis.PSeries
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic
/-! # Can an outside clock time the acts? Lean 4.15.0, Mathlib. Agent-written, Dec 30, 2026. (CHAIN step 150)
Let each ready comparison wait for some time of an outside clock before it is done, and let the wait look at the two things only: not at what else is there, and not at how long it has waited.
1. `waits`: let S t be the chance to wait longer than t. If how long it has waited does not matter, S (s + t) = S s · S t, then either nothing waits at all, or S t = exp (−λ t).
   So no moment is favoured, and no two comparisons share a beat.
2. `ready_many`: in every finite frame, after enough acts, whatever they are, at least N √N / C comparisons are ready, where N is how many things there are.
3. `clock_runs_out`: so along every run the sum of 1 / (how many are ready) is finite. With k ready ones and equal rates λ the next act comes after 1 / (λ k) on the mean. So all the acts of a run
   that never ends come within a finite time, on the mean. -/
open Finset
namespace OutsideClock
set_option linter.unusedSectionVars false
/-! ## 1. A wait that does not know how long it has waited -/
section Waits
variable {S : ℝ → ℝ} (mul : ∀ s t, 0 ≤ s → 0 ≤ t → S (s + t) = S s * S t) (down : ∀ s t, 0 ≤ s → s ≤ t → S t ≤ S s) (nn : ∀ t, 0 ≤ t → 0 ≤ S t) (start : S 0 = 1)
include mul start in
theorem pow_wait (t : ℝ) (t0 : 0 ≤ t) (n : ℕ) : S (n * t) = S t ^ n := by
  induction n with
  | zero => simp [start]
  | succ n ih => rw [pow_succ, ← ih, ← mul _ _ (by positivity) t0]; congr 1; push_cast; ring
include mul down nn start in
/-- **1.** Nothing waits, or the wait is exponential. -/
theorem waits : (∀ t, 0 < t → S t = 0) ∨ ∃ l : ℝ, 0 ≤ l ∧ ∀ t, 0 ≤ t → S t = Real.exp (-(l * t)) := by
  rcases (nn 1 zero_le_one).eq_or_lt with z | p
  · left; intro t t0
    obtain ⟨n, hn⟩ := exists_nat_gt (1 / t)
    have n0 : (0 : ℝ) < n := lt_trans (by positivity) hn
    have a := pow_wait mul start (1 / n) (by positivity) n
    rw [mul_one_div_cancel n0.ne', ← z] at a
    have b : S (1 / n) = 0 := pow_eq_zero_iff (by exact_mod_cast n0.ne') |>.1 a.symm
    have c : 1 / (n : ℝ) ≤ t := by rw [div_le_iff₀ n0]; rw [div_lt_iff₀ t0] at hn; linarith
    exact le_antisymm (b ▸ down _ _ (by positivity) c) (nn t t0.le)
  · right
    have pos : ∀ t, 0 ≤ t → 0 < S t := fun t t0 => by
      obtain ⟨n, hn⟩ := exists_nat_ge t
      have a := pow_wait mul start 1 zero_le_one n; rw [mul_one] at a
      exact lt_of_lt_of_le (a ▸ pow_pos p n) (down t n t0 hn)
    have le1 : ∀ t, 0 ≤ t → S t ≤ 1 := fun t t0 => start ▸ down 0 t le_rfl t0
    let L : ℝ → ℝ := fun t => -Real.log (S t)
    have L0 : 0 ≤ L 1 := neg_nonneg.2 (Real.log_nonpos (nn 1 zero_le_one) (le1 1 zero_le_one))
    have Lmul : ∀ t, 0 ≤ t → ∀ n : ℕ, L (n * t) = n * L t := fun t t0 n => by
      show -Real.log _ = n * -Real.log _; rw [pow_wait mul start t t0 n, Real.log_pow]; ring
    have Lup : ∀ s t, 0 ≤ s → s ≤ t → L s ≤ L t := fun s t s0 h => neg_le_neg (Real.log_le_log (pos t (s0.trans h)) (down s t s0 h))
    refine ⟨L 1, L0, fun t t0 => ?_⟩
    have key : L t = L 1 * t := by
      -- between ⌊n t⌋ and ⌊n t⌋ + 1
      have near : ∀ n : ℕ, 0 < n → |L t - L 1 * t| ≤ L 1 / n := by
        intro n n0
        have n0' : (0 : ℝ) < n := by exact_mod_cast n0
        have nt : 0 ≤ (n : ℝ) * t := by positivity
        have f1 := Nat.floor_le nt; have f2 := (Nat.lt_floor_add_one ((n : ℝ) * t)).le
        have a := Lup _ _ (Nat.cast_nonneg _) f1
        have b := Lup _ (((⌊(n : ℝ) * t⌋₊ + 1 : ℕ) : ℝ)) nt (by push_cast; exact f2)
        have c1 := Lmul 1 zero_le_one ⌊(n : ℝ) * t⌋₊; have c2 := Lmul 1 zero_le_one (⌊(n : ℝ) * t⌋₊ + 1)
        rw [mul_one] at c1 c2; rw [c1, Lmul t t0] at a; rw [c2, Lmul t t0] at b; push_cast at b
        rw [abs_le, le_div_iff₀ n0', ← neg_div, div_le_iff₀ n0']
        constructor <;> nlinarith
      by_contra q
      have d : 0 < |L t - L 1 * t| := abs_pos.2 (sub_ne_zero.2 q)
      obtain ⟨n, hn⟩ := exists_nat_gt (L 1 / |L t - L 1 * t|)
      have n0 : (0 : ℝ) < n := lt_of_le_of_lt (div_nonneg L0 d.le) hn
      have := near n (by exact_mod_cast n0)
      rw [le_div_iff₀ n0] at this; rw [div_lt_iff₀ d] at hn; linarith
    rw [← key]; show S t = Real.exp (- -Real.log (S t)); rw [neg_neg, Real.exp_log (pos t t0)]
end Waits
/-! ## 2. How many are ready -/
structure Frame (V : Type) where
  add : V → V → V
  other : V → V → Bool
  comm : ∀ p r, add p r = add r p
  symm : ∀ p r, other p r = other r p
  line : ∀ p r, other p r = true → other p (add p r) = true
variable {V : Type} [DecidableEq V] [Fintype V] (F : Frame V)
inductive Item (V : Type) | start (m : V) (j : ℕ) | made (u v : Item V)
deriving DecidableEq
open Item
def mean : Item V → V | start m _ => m | made u v => F.add (mean u) (mean v)
def isMade : Item V → Bool | start _ _ => false | made _ _ => true
abbrev Rec (V : Type) := Finset (Item V)
def pairs (R : Rec V) : Finset (Item V × Item V) := (R ×ˢ R).filter fun p => F.other (mean F p.1) (mean F p.2) = true
def ready (R : Rec V) : Finset (Item V × Item V) := (pairs F R).filter fun p => made p.1 p.2 ∉ R
/-- s start items, and every made thing is made of two others that are there -/
structure Good (s : ℕ) (R : Rec V) : Prop where
  starts : (R.filter fun i => isMade i = false).card ≤ s
  closed : ∀ u v, made u v ∈ R → u ∈ R ∧ v ∈ R ∧ F.other (mean F u) (mean F v) = true
variable {F} {s : ℕ} {R : Rec V}
theorem mem_pairs {p : Item V × Item V} : p ∈ pairs F R ↔ (p.1 ∈ R ∧ p.2 ∈ R) ∧ F.other (mean F p.1) (mean F p.2) = true := by unfold pairs; rw [mem_filter, mem_product]
theorem Good.act (g : Good F s R) {p : Item V × Item V} (hp : p ∈ ready F R) : Good F s (insert (made p.1 p.2) R) := by
  obtain ⟨⟨h1, h2⟩, h3⟩ := mem_pairs.1 (mem_filter.1 hp).1
  refine ⟨?_, fun u v h => ?_⟩
  · rw [filter_insert, if_neg (by simp [isMade])]; exact g.starts
  · rcases mem_insert.1 h with h | h
    · injection h with e1 e2; rw [e1, e2]; exact ⟨mem_insert_of_mem h1, mem_insert_of_mem h2, h3⟩
    · obtain ⟨a, b, c⟩ := g.closed u v h; exact ⟨mem_insert_of_mem a, mem_insert_of_mem b, c⟩
/-- all pairs of others are ready or done, and each done one is a thing -/
theorem pairs_le (R : Rec V) : (pairs F R).card ≤ (ready F R).card + R.card := by
  rw [← filter_card_add_filter_neg_card_eq_card (s := pairs F R) fun p => made p.1 p.2 ∉ R]
  have k : ((pairs F R).filter fun p => ¬(made p.1 p.2 ∉ R)).card ≤ R.card := by
    refine card_le_card_of_injOn (fun p : Item V × Item V => made p.1 p.2) (fun p hp => not_not.1 (mem_filter.1 hp).2) fun p _ q _ h => ?_
    injection h with h1 h2; exact Prod.ext h1 h2
  exact Nat.add_le_add_left k _
/-- the things with meaning m, and those other to m -/
def at' (F : Frame V) (R : Rec V) (m : V) : Rec V := R.filter fun i => mean F i = m
def off (F : Frame V) (R : Rec V) (m : V) : Rec V := R.filter fun i => F.other (mean F i) m = true
/-- a kind can be common only if many are other to it: it was made of them -/
theorem made_of_others (g : Good F s R) (m : V) : (at' F R m).card ≤ s + (off F R m).card ^ 2 := by
  rw [← filter_card_add_filter_neg_card_eq_card (s := at' F R m) fun i => isMade i = false]
  refine Nat.add_le_add ((card_le_card fun i hi => ?_).trans g.starts) ?_
  · obtain ⟨h1, h2⟩ := mem_filter.1 hi; exact mem_filter.2 ⟨(mem_filter.1 h1).1, h2⟩
  · rw [sq, ← card_product]
    refine card_le_card_of_surjOn (fun p => made p.1 p.2) fun i hi => ?_
    obtain ⟨h1, h2⟩ := mem_filter.1 (mem_coe.1 hi); obtain ⟨h3, h4⟩ := mem_filter.1 h1
    cases i with
    | start => exact absurd rfl h2
    | made u v =>
      obtain ⟨a, b, c⟩ := g.closed u v h3
      have h4' : F.add (mean F u) (mean F v) = m := h4
      refine ⟨(u, v), mem_coe.2 (mem_product.2 ⟨mem_filter.2 ⟨a, ?_⟩, mem_filter.2 ⟨b, ?_⟩⟩), rfl⟩
      · rw [← h4']; exact F.line _ _ c
      · rw [← h4', F.comm]; exact F.line _ _ (by rw [F.symm]; exact c)
theorem at_off (m : V) : (at' F R m).card * (off F R m).card ≤ (pairs F R).card := by
  rw [← card_product]; refine card_le_card fun p hp => ?_
  obtain ⟨h1, h2⟩ := mem_product.1 hp; obtain ⟨a, b⟩ := mem_filter.1 h1; obtain ⟨c, d⟩ := mem_filter.1 h2
  exact mem_pairs.2 ⟨⟨a, c⟩, by rw [b, F.symm]; exact d⟩
/-- some kind holds at least the mean number -/
theorem a_common_kind (F : Frame V) (R : Rec V) (h : 0 < R.card) : ∃ m, R.card ≤ Fintype.card V * (at' F R m).card := by
  by_contra q; push_neg at q
  have e : ∑ m, (at' F R m).card = R.card := (card_eq_sum_card_fiberwise (f := mean F) (t := univ) fun _ _ => mem_univ _).symm
  obtain ⟨i, _⟩ := card_pos.1 h
  have : ∑ m : V, Fintype.card V * (at' F R m).card < ∑ _m : V, R.card := sum_lt_sum_of_nonempty ⟨mean F i, mem_univ _⟩ fun m _ => q m
  rw [← mul_sum, e, sum_const, card_univ, smul_eq_mul] at this; exact lt_irrefl _ this
/-- **2. Many are ready,** whatever the acts were: with M meanings and N things, N large, at least N √N / (2 M √(2M)). -/
theorem ready_many (g : Good F s R) (big : 2 * Fintype.card V * s ≤ R.card) (big' : (2 * Fintype.card V * Real.sqrt (2 * Fintype.card V)) ^ 2 ≤ R.card) (pos : 0 < R.card) :
    (R.card : ℝ) * Real.sqrt R.card ≤ 2 * Fintype.card V * Real.sqrt (2 * Fintype.card V) * (ready F R).card := by
  obtain ⟨m, hm⟩ := a_common_kind F R pos
  have M0 : (0 : ℝ) < Fintype.card V := by
    have : 0 < Fintype.card V := Nat.pos_of_ne_zero fun z => by rw [z, zero_mul] at hm; omega
    exact_mod_cast this
  set M : ℝ := ((Fintype.card V : ℕ) : ℝ) with hM
  set N : ℝ := ((R.card : ℕ) : ℝ) with hN
  have N0 : 0 < N := by rw [hN]; exact_mod_cast pos
  have a1 : N ≤ M * (at' F R m).card := by rw [hN, hM]; exact_mod_cast hm
  have a2 : ((at' F R m).card : ℝ) ≤ s + ((off F R m).card : ℝ) ^ 2 := by exact_mod_cast made_of_others g m
  have a3 : ((at' F R m).card : ℝ) * (off F R m).card ≤ (ready F R).card + N := by rw [hN]; exact_mod_cast (at_off m).trans (pairs_le R)
  have b1 : 2 * M * s ≤ N := by rw [hN, hM]; exact_mod_cast big
  set k : ℝ := (((at' F R m).card : ℕ) : ℝ)
  set q : ℝ := (((off F R m).card : ℕ) : ℝ) with hq
  set t : ℝ := (((ready F R).card : ℕ) : ℝ)
  have q0 : 0 ≤ q := Nat.cast_nonneg _
  set w := Real.sqrt (2 * M) with hw
  have w0 : 0 < w := Real.sqrt_pos.2 (by linarith)
  have w2 : w ^ 2 = 2 * M := Real.sq_sqrt (by linarith)
  set r := Real.sqrt N with hr
  have r0 : 0 < r := Real.sqrt_pos.2 N0
  have r2 : r ^ 2 = N := Real.sq_sqrt N0.le
  -- w q ≥ r
  have c1 : r ≤ w * q := by
    have : r ^ 2 ≤ (w * q) ^ 2 := by rw [r2, mul_pow, w2]; nlinarith
    exact le_of_sq_le_sq this (by positivity) |> fun h => h
  have c2 : N * r ≤ M * w * (t + N) := by
    calc N * r ≤ (M * k) * (w * q) := mul_le_mul a1 c1 r0.le (by nlinarith)
      _ = M * w * (k * q) := by ring
      _ ≤ _ := mul_le_mul_of_nonneg_left a3 (by positivity)
  have c3 : 2 * M * w ≤ r := by
    have : (2 * M * w) ^ 2 ≤ r ^ 2 := by rw [r2]; exact big'
    exact le_of_sq_le_sq this r0.le |> fun h => h
  nlinarith [mul_le_mul_of_nonneg_left c3 N0.le]
/-- a run: any start, and at every act any ready comparison -/
structure Run (F : Frame V) (R : ℕ → Rec V) : Prop where
  start : ∀ i ∈ R 0, isMade i = false
  act : ∀ n, ∃ p ∈ ready F (R n), R (n + 1) = insert (made p.1 p.2) (R n)
theorem Run.good {R : ℕ → Rec V} (r : Run F R) : ∀ n, Good F (R 0).card (R n) ∧ (R n).card = (R 0).card + n
  | 0 => ⟨⟨card_le_card (filter_subset _ _), fun u v h => by have := r.start _ h; exact Bool.noConfusion this⟩, rfl⟩
  | n + 1 => by
    obtain ⟨g, c⟩ := r.good n; obtain ⟨p, hp, e⟩ := r.act n
    rw [e]; exact ⟨g.act hp, by rw [card_insert_of_not_mem (mem_filter.1 hp).2, c]; ring⟩
/-- **3. The clock runs out.** Every finite frame, every start, every run that never ends, whatever is picked: the sum of the mean waits is finite. -/
theorem clock_runs_out {R : ℕ → Rec V} (r : Run F R) : Summable fun n => 1 / ((ready F (R n)).card : ℝ) := by
  set M : ℝ := ((Fintype.card V : ℕ) : ℝ) with hM
  set C : ℝ := 2 * M * Real.sqrt (2 * M) with hC
  have base : Summable fun n : ℕ => C * (1 / (n : ℝ) ^ (3 / 2 : ℝ)) := (Real.summable_one_div_nat_rpow.2 (by norm_num)).mul_left C
  obtain ⟨A, hA⟩ := exists_nat_ge (C ^ 2)
  refine Summable.of_norm_bounded_eventually_nat _ base ?_
  filter_upwards [Filter.eventually_ge_atTop (2 * Fintype.card V * (R 0).card + A + 1)] with n hn
  obtain ⟨g, c⟩ := r.good n
  have nc : n ≤ (R n).card := by rw [c]; omega
  have n1 : (1 : ℝ) ≤ n := by exact_mod_cast (by omega : 1 ≤ n)
  have big' : C ^ 2 ≤ (R n).card := hA.trans (by exact_mod_cast (by omega : A ≤ (R n).card))
  have h := ready_many g (by omega) big' (by omega)
  have M0 : 0 ≤ M := Nat.cast_nonneg _
  have C0 : 0 ≤ C := by positivity
  have nn : (n : ℝ) ≤ (R n).card := by exact_mod_cast nc
  have p : (n : ℝ) ^ (3 / 2 : ℝ) = n * Real.sqrt n := by
    rw [show (3 / 2 : ℝ) = 1 + 1 / 2 by norm_num, Real.rpow_add (by linarith), Real.rpow_one, Real.sqrt_eq_rpow]
  have low : (n : ℝ) * Real.sqrt n ≤ C * (ready F (R n)).card := (mul_le_mul nn (Real.sqrt_le_sqrt nn) (Real.sqrt_nonneg _) (by linarith)).trans h
  have l0 : 0 < (n : ℝ) * Real.sqrt n := mul_pos (by linarith) (Real.sqrt_pos.2 (by linarith))
  have k0 : (0 : ℝ) < (ready F (R n)).card := by
    rcases (Nat.cast_nonneg (α := ℝ) (ready F (R n)).card).eq_or_lt with z | z
    · rw [← z, mul_zero] at low; linarith
    · exact z
  rw [Real.norm_of_nonneg (by positivity), p, mul_one_div, div_le_div_iff₀ k0 l0]; linarith
/-! ## How many are ready after an act (CHAIN step 152) -/
/-- **4. An act opens twice as many as there are things other to what it makes,** and uses up one. So how many runs go on from an act depends on what else is there, not on the two things only. -/
theorem opens (silent : ∀ m, F.other m m = false) {p : Item V × Item V} (g : Good F s R) (hp : p ∈ ready F R) :
    (ready F (insert (made p.1 p.2) R)).card + 1 = (ready F R).card + 2 * (off F R (mean F (made p.1 p.2))).card := by
  set t := made p.1 p.2 with ht
  obtain ⟨h1, h2⟩ := mem_filter.1 hp
  have new : t ∉ R := h2
  -- all pairs of others after the act: those before, and t with each thing other to it, both ways
  have P : pairs F (insert t R) = pairs F R ∪ ((off F R (mean F t)).image (fun i => (t, i)) ∪ (off F R (mean F t)).image fun i => (i, t)) := by
    ext ⟨a, b⟩; simp only [mem_pairs, mem_union, mem_image, mem_insert, off, mem_filter, Prod.mk.injEq]
    constructor
    · rintro ⟨⟨rfl | ha, rfl | hb⟩, o⟩
      · rw [silent] at o; exact Bool.noConfusion o
      · exact Or.inr (Or.inl ⟨b, ⟨hb, by rw [F.symm]; exact o⟩, rfl, rfl⟩)
      · exact Or.inr (Or.inr ⟨a, ⟨ha, o⟩, rfl, rfl⟩)
      · exact Or.inl ⟨⟨ha, hb⟩, o⟩
    · rintro (⟨⟨ha, hb⟩, o⟩ | ⟨i, ⟨hi, o⟩, rfl, rfl⟩ | ⟨i, ⟨hi, o⟩, rfl, rfl⟩)
      · exact ⟨⟨Or.inr ha, Or.inr hb⟩, o⟩
      · exact ⟨⟨Or.inl rfl, Or.inr hi⟩, by rw [F.symm]; exact o⟩
      · exact ⟨⟨Or.inr hi, Or.inl rfl⟩, o⟩
  have cardP : (pairs F (insert t R)).card = (pairs F R).card + 2 * (off F R (mean F t)).card := by
    rw [P, card_union_of_disjoint, card_union_of_disjoint, card_image_of_injective _ fun a b h => (Prod.mk.inj h).2, card_image_of_injective _ fun a b h => (Prod.mk.inj h).1, two_mul]
    · rw [disjoint_left]; rintro ⟨a, b⟩ h h'
      obtain ⟨i, _, e⟩ := mem_image.1 h; obtain ⟨j, hj, e'⟩ := mem_image.1 h'
      have : j = t := (Prod.mk.inj e').1.trans (Prod.mk.inj e).1.symm
      exact new (this ▸ (mem_filter.1 hj).1)
    · rw [disjoint_left]; rintro ⟨a, b⟩ h h'
      have q := (mem_pairs.1 h).1
      rcases mem_union.1 h' with h' | h' <;> obtain ⟨i, _, e⟩ := mem_image.1 h'
      · exact new ((Prod.mk.inj e).1 ▸ q.1)
      · exact new ((Prod.mk.inj e).2 ▸ q.2)
  -- in a record of the process, ready ones are the pairs less the made things
  have all : ∀ {T : Rec V}, Good F s T → (pairs F T).card = (ready F T).card + (T.filter fun i => isMade i = true).card := by
    intro T gT
    rw [← filter_card_add_filter_neg_card_eq_card (s := pairs F T) fun p => made p.1 p.2 ∉ T]; congr 1
    refine card_bij (fun p _ => made p.1 p.2) (fun p hp => mem_filter.2 ⟨not_not.1 (mem_filter.1 hp).2, rfl⟩) (fun p _ q _ h => ?_) fun i hi => ?_
    · injection h with h1 h2; exact Prod.ext h1 h2
    · obtain ⟨a, b⟩ := mem_filter.1 hi
      cases i with
      | start => exact Bool.noConfusion b
      | made u v => obtain ⟨c, d, e⟩ := gT.closed u v a; exact ⟨(u, v), mem_filter.2 ⟨mem_pairs.2 ⟨⟨c, d⟩, e⟩, not_not.2 a⟩, rfl⟩
  have m1 : ((insert t R).filter fun i => isMade i = true).card = (R.filter fun i => isMade i = true).card + 1 := by
    rw [filter_insert, if_pos (by rw [ht]; rfl), card_insert_of_not_mem fun q => new (mem_filter.1 q).1]
  have A := all g; have B := all (g.act hp); rw [← ht] at B; omega
end OutsideClock
#print axioms OutsideClock.waits
#print axioms OutsideClock.ready_many
#print axioms OutsideClock.clock_runs_out
#print axioms OutsideClock.opens
