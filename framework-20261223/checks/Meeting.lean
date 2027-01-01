import Mathlib.Data.Finset.Card
import Mathlib.Data.Finset.Prod
import Mathlib.Data.Real.Basic
import Mathlib.Tactic
/-! # Old things as meeting places. Lean 4.15.0, Mathlib. Agent-written, Jan 1, 2027. (CHAIN step 314)
Things take turns in stages; `st n` is the stage of thing n. In its turn n meets older things p; `act n p` says that the two are other, so that there is something to do. There are two groups of old things, `R 0, R 1, R 2, ...` by turns the one and the other. The rule, for each act (n, p):
  first  (p in the group R (st n), and p has also met someone of the stage before): it waits for every act of p with a thing of an earlier stage.
  last   (p in the other group, R (st n + 1)): it waits for all acts of n but the other last ones.
  all others: they wait for the first ones of n.
So every act waits only for acts with which it shares a maker, n or p. D is any set of acts done so far that keeps the rule.
1. `keeps_pace`   if one act of a stage is done, then of every thing two or more stages before all acts are done, but perhaps last ones.
   `none_is_left` so if the run never stops, every act is done, if each old thing of a group meets someone first again and again.
2. `few_last`     the last ones are few: at most as many as there are old things, for each thing.
3. `still_even`   two counts that differ by little have shares that differ by little. -/
namespace Meeting
variable (act : ℕ → ℕ → Prop) (st : ℕ → ℕ) (R : ℕ → Set ℕ)
def First (n p : ℕ) : Prop := p ∈ R (st n) ∧ ∃ m, st m + 1 = st n ∧ act m p
def Last (n p : ℕ) : Prop := p ∈ R (st n + 1)
/-- D keeps the rule -/
structure Keeps (D : ℕ → ℕ → Prop) : Prop where
  first : ∀ n p, act n p → D n p → First act st R n p → ∀ m, st m < st n → act m p → D m p
  last : ∀ n p, act n p → D n p → Last st R n p → ∀ q, act n q → ¬Last st R n q → D n q
  other : ∀ n p, act n p → D n p → ¬First act st R n p → ∀ q, act n q → First act st R n q → D n q
variable {act st R}
/-- all acts of n are done, but perhaps last ones -/
def Done (act : ℕ → ℕ → Prop) (st : ℕ → ℕ) (R : ℕ → Set ℕ) (D : ℕ → ℕ → Prop) (n : ℕ) : Prop := ∀ q, act n q → ¬Last st R n q → D n q
/-- any two things of neighbouring stages have an old thing of the right group that is other to both; the two groups have nothing in common; no stage is empty -/
structure Places (act : ℕ → ℕ → Prop) (st : ℕ → ℕ) (R : ℕ → Set ℕ) : Prop where
  meet : ∀ n m, st m + 1 = st n → ∃ p ∈ R (st n), act n p ∧ act m p
  apart : ∀ k p, p ∈ R k → p ∉ R (k + 1)
  full : ∀ k n, k ≤ st n → ∃ m, st m = k
theorem firsts_give {D : ℕ → ℕ → Prop} (P : Places act st R) (K : Keeps act st R D) {n : ℕ} (h : ∀ q, act n q → First act st R n q → D n q) {m : ℕ} (e : st m + 1 = st n) : Done act st R D m := by
  obtain ⟨p, hp, a, b⟩ := P.meet n m e
  have f : First act st R n p := ⟨hp, m, e, b⟩
  have d := K.first n p a (h p a f) f m (by omega) b
  exact K.last m p b d (by show p ∈ R (st m + 1); rw [e]; exact hp)
theorem done_firsts {D : ℕ → ℕ → Prop} (P : Places act st R) {n : ℕ} (h : Done act st R D n) : ∀ q, act n q → First act st R n q → D n q := fun q a f => h q a (P.apart _ _ f.1)
/-- one act done: some thing of the stage before is done -/
theorem one_act {D : ℕ → ℕ → Prop} (P : Places act st R) (K : Keeps act st R D) {n p : ℕ} (a : act n p) (d : D n p) (pos : 1 ≤ st n) : ∃ m, st m + 1 = st n ∧ Done act st R D m := by
  by_cases f : First act st R n p
  · obtain ⟨hp, m, e, b⟩ := f
    exact ⟨m, e, K.last m p b (K.first n p a d ⟨hp, m, e, b⟩ m (by omega) b) (by show p ∈ R (st m + 1); rw [e]; exact hp)⟩
  · obtain ⟨m, hm⟩ := P.full (st n - 1) n (by omega)
    exact ⟨m, by omega, firsts_give P K (K.other n p a d f) (by omega)⟩
/-- **They keep pace** -/
theorem keeps_pace {D : ℕ → ℕ → Prop} (P : Places act st R) (K : Keeps act st R D) {n p : ℕ} (a : act n p) (d : D n p) : ∀ j m, st m + 2 + j = st n → Done act st R D m := by
  have pos : ∀ m, st m + 2 ≤ st n → 1 ≤ st n := fun m h => by omega
  intro j; induction j with
  | zero =>
    intro m e; obtain ⟨k, hk, dk⟩ := one_act P K a d (by omega)
    exact firsts_give P K (done_firsts P dk) (by omega)
  | succ j ih =>
    intro m e; obtain ⟨k, hk⟩ := P.full (st m + 1) n (by omega)
    exact firsts_give P K (done_firsts P (ih k (by omega))) (by omega)
/-- **None is left.** The run gets to ever later stages; and after each last act of p there is a later first act of p. Then every act is done -/
theorem none_is_left {D : ℕ → ℕ → Prop} (P : Places act st R) (K : Keeps act st R D) (goes_on : ∀ k, ∃ n p, act n p ∧ D n p ∧ k ≤ st n) (again : ∀ n p, act n p → Last st R n p → ∃ m, st n < st m ∧ act m p ∧ First act st R m p) : ∀ n p, act n p → D n p := by
  have back : ∀ m, Done act st R D m := fun m => by
    obtain ⟨n, p, a, d, h⟩ := goes_on (st m + 2)
    exact keeps_pace P K a d (st n - (st m + 2)) m (by omega)
  intro n p a
  by_cases l : Last st R n p
  · obtain ⟨m, hm, b, f⟩ := again n p a l
    exact K.first m p b (back m p b (P.apart _ _ f.1)) f n hm a
  · exact back n p a l
/-- **Few last ones** -/
theorem few_last (A old : Finset ℕ) (M : Finset (ℕ × ℕ)) (h : ∀ x ∈ M, x.1 ∈ A ∧ x.2 ∈ old) : M.card ≤ A.card * old.card := by
  rw [← Finset.card_product]; exact Finset.card_le_card fun x hx => Finset.mem_product.2 (h x hx)
/-- **Still even** -/
theorem still_even (C C' T T' d : ℝ) (Tp : 0 < T) (Tp' : 0 < T') (c0 : 0 ≤ C) (c1 : C ≤ T) (hC : |C' - C| ≤ d * T') (hT : |T' - T| ≤ d * T') : |C' / T' - C / T| ≤ 2 * d := by
  have e : C' / T' - C / T = (C' - C) / T' + C / T * ((T - T') / T') := by field_simp; ring
  have q0 : 0 ≤ C / T := div_nonneg c0 Tp.le
  have q1 : C / T ≤ 1 := (div_le_one Tp).2 c1
  have a : |(C' - C) / T'| ≤ d := by rw [abs_div, abs_of_pos Tp']; exact (div_le_iff₀ Tp').2 hC
  have b : |(T - T') / T'| ≤ d := by rw [abs_div, abs_of_pos Tp', abs_sub_comm]; exact (div_le_iff₀ Tp').2 hT
  rw [e]; refine (abs_add _ _).trans ?_
  rw [abs_mul, abs_of_nonneg q0]
  nlinarith [abs_nonneg ((T - T') / T')]
end Meeting
#print axioms Meeting.keeps_pace
#print axioms Meeting.none_is_left
#print axioms Meeting.few_last
#print axioms Meeting.still_even
