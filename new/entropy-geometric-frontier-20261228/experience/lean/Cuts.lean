import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Combinatorics.Hall.Basic
import Mathlib.Data.Finset.Sum
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Tactic.Linarith

/-! Exact tests on downsets of compulsory events. No probability space or scheduler. -/
noncomputable section
open Finset
namespace Causal
set_option autoImplicit false
variable {E : Type*} [Preorder E]

def Cut (s : Finset E) : Prop := ∀ ⦃x y⦄, x ∈ s → y ≤ x → y ∈ s

def Exhaustive (p : ℕ → Finset E) : Prop :=
  (∀ n, Cut (p n)) ∧ Monotone p ∧ ∀ s, ∃ n, s ⊆ p n

def total (v : E → ℝ) (s : Finset E) := ∑ x ∈ s, v x

variable (w d : E → ℝ)

def LargeCuts : Prop := ∀ ε : ℝ, 0 < ε → ∃ M : ℝ, ∀ s, Cut s →
  M ≤ total w s → |total d s| ≤ ε * total w s

def EveryRun : Prop := ∀ p : ℕ → Finset E, Exhaustive p →
  ∀ ε : ℝ, 0 < ε → ∃ N : ℕ, ∀ n ≥ N, |total d (p n)| ≤ ε * total w (p n)

def NoLinearExcess : Prop := ∀ ε : ℝ, 0 < ε → ∃ k : ℕ, ∀ s, Cut s →
  |total d s| ≤ ε * total w s + k

theorem run_if_large (hw : ∀ x, 0 ≤ w x) (hg : ∀ M : ℝ, ∃ s, M ≤ total w s)
    (h : LargeCuts w d) : EveryRun w d := by
  rintro p ⟨pc, pm, px⟩ ε he
  obtain ⟨M,hM⟩ := h ε he
  obtain ⟨s,hs⟩ := hg M
  obtain ⟨N,hN⟩ := px s
  refine ⟨N, fun n hn => hM _ (pc n) (hs.trans ?_)⟩
  exact sum_le_sum_of_subset_of_nonneg (Subset.trans hN (pm hn)) (fun i _ _ => hw i)

theorem large_of_excess (h : NoLinearExcess w d) : LargeCuts w d := by
  intro ε he
  obtain ⟨k,hk⟩ := h (ε/2) (half_pos he)
  refine ⟨(k : ℝ) / (ε/2), ?_⟩
  intro s cs hs
  have hx := (div_le_iff₀ (half_pos he)).mp hs
  linarith [hk s cs]

theorem excess_of_large (hw : ∀ x, 0 ≤ w x) (K : ℝ) (hK : 0 ≤ K)
    (hd : ∀ x, |d x| ≤ K*w x) (h : LargeCuts w d) : NoLinearExcess w d := by
  intro ε he
  obtain ⟨M,hM⟩ := h ε he
  obtain ⟨k,hk⟩ := exists_nat_gt (K*M)
  refine ⟨k, ?_⟩
  intro s cs
  by_cases hm : M ≤ total w s
  · exact (hM s cs hm).trans (le_add_of_nonneg_right (Nat.cast_nonneg _))
  have h₁ : 0 ≤ total w s := sum_nonneg (fun x _ => hw x)
  have h₂ : |total d s| ≤ K * total w s := by
    unfold total
    rw [mul_sum]
    exact (abs_sum_le_sum_abs _ _).trans (sum_le_sum (fun x _ => hd x))
  linarith [mul_nonneg he.le h₁, mul_le_mul_of_nonneg_left (le_of_not_ge hm) hK]

theorem cut_union [DecidableEq E] {s t : Finset E} (hs : Cut s) (ht : Cut t) :
    Cut (s ∪ t) := by
  intro x y hx hy
  exact mem_union.mpr ((mem_union.mp hx).imp (fun h => hs h hy) (fun h => ht h hy))

omit [Preorder E] in
theorem total_insert [DecidableEq E] (s t : Finset E) :
    total w (s ∪ t) = total w s + total w (t \ s) := by
  unfold total
  have dis : Disjoint s (t \ s) := disjoint_left.mpr (fun _ hx hy => (mem_sdiff.mp hy).2 hx)
  rw [← sum_union dis]
  congr 1
  ext
  simp

/-- Arbitrarily bad finite cuts can swallow any prescribed finite past. -/
theorem bad_extension [DecidableEq E] {ε : ℝ} (he : 0 < ε)
    (unbounded : ∀ k : ℕ, ∃ s, Cut s ∧ ε * total w s + k < |total d s|)
    (t : Finset E) (ct : Cut t) :
    ∃ s, Cut s ∧ t ⊆ s ∧ ε * total w s < |total d s| := by
  obtain ⟨k,hk⟩ := exists_nat_gt
    ((∑ x ∈ t, |d x|) + ε * (∑ x ∈ t, |w x|))
  obtain ⟨s,cs,hs⟩ := unbounded k
  refine ⟨s ∪ t, cut_union cs ct, subset_union_right, ?_⟩
  have bound (v : E → ℝ) : |total v (t \ s)| ≤ ∑ x ∈ t, |v x| :=
    (abs_sum_le_sum_abs _ _).trans
      (sum_le_sum_of_subset_of_nonneg sdiff_subset (fun _ _ _ => abs_nonneg _))
  have hw := mul_le_mul_of_nonneg_left ((le_abs_self _).trans (bound w)) he.le
  have hh : |total d s| ≤ |total d (s ∪ t)| + |total d (t \ s)| := by
    have h := abs_sub (total d (s ∪ t)) (total d (t \ s))
    rwa [total_insert d, add_sub_cancel_right, ← total_insert d] at h
  rw [total_insert w]
  linarith [bound d]

theorem excess_of_run (base : ℕ → Finset E) (hb : Exhaustive base)
    (h : EveryRun w d) : NoLinearExcess w d := by
  classical
  intro ε he
  by_contra hbad
  push Not at hbad
  have step (t : Finset E) (ct : Cut t) := bad_extension w d he hbad t ct
  let S := {s : Finset E // Cut s}
  have build (n : ℕ) (t : S) :
      ∃ s : S, t.val ⊆ s.val ∧ base n ⊆ s.val ∧ ε * total w s.val < |total d s.val| := by
    obtain ⟨s,cs,hs,hs'⟩ := step _ (cut_union t.property (hb.1 n))
    exact ⟨⟨s,cs⟩, subset_union_left.trans hs, subset_union_right.trans hs, hs'⟩
  choose next hn using build
  let p : ℕ → S := Nat.rec (motive := fun _ => S) ⟨base 0,hb.1 0⟩ next
  have cover : Exhaustive (fun n => (p n).val) := by
    refine ⟨fun n => (p n).property, monotone_nat_of_le_succ ?_, ?_⟩
    · exact fun n => (hn n (p n)).1
    · intro s
      obtain ⟨n,hsub⟩ := hb.2.2 s
      exact ⟨n+1, hsub.trans (hn n (p n)).2.1⟩
  obtain ⟨n,hn'⟩ := h _ cover ε he
  exact (hn n (p n)).2.2.not_ge (hn' (n+1) (Nat.le_succ _))

theorem criterion (base : ℕ → Finset E) (hb : Exhaustive base)
    (hw : ∀ x, 0 ≤ w x) (hg : ∀ M : ℝ, ∃ s, M ≤ total w s) :
    EveryRun w d ↔ LargeCuts w d :=
  ⟨fun h => large_of_excess w d (excess_of_run w d base hb h),run_if_large w d hw hg⟩

/-- A real token at event x carries an index local to x.
At most k unmatched tokens can go to distinct exceptional slots. -/
abbrev Token (a : E → ℕ) := Σ x : E, Fin (a x)

def present (a : E → ℕ) (s : Finset E) : Finset (Token a) :=
  s.sigma (fun x => (univ : Finset (Fin (a x))))

omit [Preorder E] in
theorem mem_present (a : E → ℕ) (s : Finset E) (u : Token a) :
    u ∈ present a s ↔ u.1 ∈ s := by simp [present]

omit [Preorder E] in
theorem size_present (a : E → ℕ) (s : Finset E) :
    #(present a s) = ∑ x ∈ s, a x := by simp [present, card_sigma]

def Matching (a b : E → ℕ) (k : ℕ) : Prop :=
  ∃ f : Token a → Token b ⊕ Fin k, Function.Injective f ∧
    ∀ x y, f x = Sum.inl y → y.1 ≤ x.1

theorem matching_bound (a b : E → ℕ) (k : ℕ) (h : Matching a b k)
    (s : Finset E) (cs : Cut s) :
    ∑ x ∈ s, a x ≤ (∑ x ∈ s, b x) + k := by
  classical
  obtain ⟨f,hi,hf⟩ := h
  let t := (present b s).disjSum (univ : Finset (Fin k))
  have hs : (present a s).image f ⊆ t := by
    intro u hu
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hu
    cases he : f x with
    | inl y =>
      apply inl_mem_disjSum.mpr
      exact (mem_present _ _ _).mpr (cs ((mem_present _ _ _).mp hx) (hf x y he))
    | inr i => exact inr_mem_disjSum.mpr (mem_univ i)
  have hh := card_le_card hs
  simpa only [card_image_of_injective _ hi, t, card_disjSum, size_present, card_univ,
    Fintype.card_fin] using hh

/-- Hall with finite pasts. One injection works on every finite cut at once. -/
theorem matching_iff (pred : E → Finset E) (hp : ∀ x y, y ∈ pred x ↔ y ≤ x)
    (a b : E → ℕ) (k : ℕ) :
    Matching a b k ↔ ∀ s, Cut s → ∑ x ∈ s, a x ≤ (∑ x ∈ s, b x) + k := by
  classical
  refine ⟨matching_bound a b k, ?_⟩
  intro h
  let avail (u : Token a) := (present b (pred u.1)).disjSum (univ : Finset (Fin k))
  have hall (S : Finset (Token a)) : #S ≤ #(S.biUnion avail) := by
    rcases S.eq_empty_or_nonempty with rfl | ⟨u,hu⟩
    · simp
    let s := S.biUnion (fun t => pred t.1)
    have cs : Cut s := by
      intro x y hx hy
      obtain ⟨t,ht,hx'⟩ := mem_biUnion.mp hx
      exact mem_biUnion.mpr ⟨t,ht, (hp _ _).mpr (hy.trans ((hp _ _).mp hx'))⟩
    have small : S ⊆ present a s := by
      intro t ht
      exact (mem_present _ _ _).mpr (mem_biUnion.mpr ⟨t,ht,(hp _ _).mpr le_rfl⟩)
    have big : (present b s).disjSum (univ : Finset (Fin k)) ⊆ S.biUnion avail := by
      rintro (v|i) hv
      · obtain ⟨t,ht,ht'⟩ := mem_biUnion.mp
          ((mem_present _ _ _).mp (inl_mem_disjSum.mp hv))
        exact mem_biUnion.mpr ⟨t,ht,inl_mem_disjSum.mpr ((mem_present _ _ _).mpr ht')⟩
      · exact mem_biUnion.mpr ⟨u,hu,inr_mem_disjSum.mpr (mem_univ i)⟩
    refine (card_le_card small).trans (le_trans ?_ (card_le_card big))
    simpa only [card_disjSum, size_present, card_univ, Fintype.card_fin] using h s cs
  obtain ⟨f,hi,hf⟩ := (all_card_le_biUnion_card_iff_exists_injective avail).mp hall
  refine ⟨f,hi,?_⟩
  intro t v hv
  have hm := hf t
  rw [hv] at hm
  exact (hp _ _).mp ((mem_present _ _ _).mp (inl_mem_disjSum.mp hm))

variable (a b t : E → ℕ)

def rate (t : E → ℕ) (x : E) : ℝ := t x
def balance (a b : E → ℕ) (x : E) : ℝ := (a x : ℝ) - (b x : ℝ)

/-- Extra tickets are indexed by all observed exposures in the causal past.
The two signs use separate tests. -/
def Pays (a b t : E → ℕ) (n k : ℕ) : Prop :=
  Matching (fun x => n * a x) (fun x => n * b x + t x) k

theorem pays_iff (pred : E → Finset E) (hp : ∀ x y, y ∈ pred x ↔ y ≤ x)
    (n k : ℕ) :
    Pays a b t n k ↔ ∀ s, Cut s →
      (n : ℝ) * total (balance a b) s ≤ total (rate t) s + k := by
  unfold Pays
  rw [matching_iff pred hp]
  refine forall_congr' fun s => forall_congr' fun _ => ?_
  unfold total
  simp only [balance, rate, sum_add_distrib, sum_sub_distrib, ← mul_sum, mul_sub]
  rw [sub_le_iff_le_add, add_comm _ ((n : ℝ) * _), ← add_assoc]
  norm_cast

def Accounts : Prop := ∀ n : ℕ, 0 < n →
    ∃ k : ℕ, Pays a b t n k ∧ Pays b a t n k

omit [Preorder E] in
theorem neg_balance (s : Finset E) :
    total (balance b a) s = -total (balance a b) s := by
  simp only [total, balance, sum_sub_distrib, neg_sub]

theorem accounts_iff (pred : E → Finset E) (hp : ∀ x y, y ∈ pred x ↔ y ≤ x) :
    Accounts a b t ↔ NoLinearExcess (rate t) (balance a b) := by
  constructor
  · intro h ε he
    obtain ⟨n,hn⟩ := exists_nat_gt (1/ε)
    have hn0 : (0 : ℝ) < n := (one_div_pos.mpr he).trans hn
    have hnp : 0 < n := by exact_mod_cast hn0
    have hne : 1 < (n : ℝ) * ε := (div_lt_iff₀ he).mp hn
    have h1 : (1 : ℝ) ≤ n := by exact_mod_cast hnp
    obtain ⟨k,ha,hb⟩ := h n hnp
    refine ⟨k, ?_⟩
    intro s cs
    have ha' := (pays_iff a b t pred hp n k).mp ha s cs
    have hb' := (pays_iff b a t pred hp n k).mp hb s cs
    rw [neg_balance, mul_neg] at hb'
    have hw : 0 ≤ total (rate t) s :=
      sum_nonneg (fun x _ => Nat.cast_nonneg _)
    have hnw := mul_le_mul_of_nonneg_right hne.le hw
    have hnk := mul_le_mul_of_nonneg_right h1 (Nat.cast_nonneg (α := ℝ) k)
    apply le_of_mul_le_mul_left _ hn0
    rw [← abs_of_pos hn0, ← abs_mul, abs_of_pos hn0]
    exact abs_le.mpr ⟨by linarith, by linarith⟩
  · intro h n hn
    have hn0 : (0 : ℝ) < n := by exact_mod_cast hn
    obtain ⟨k,hk⟩ := h (1/n) (one_div_pos.mpr hn0)
    have hs (s : Finset E) (cs : Cut s) :
        |(n : ℝ) * total (balance a b) s| ≤ total (rate t) s + ((n*k : ℕ) : ℝ) := by
      have h0 := mul_le_mul_of_nonneg_left (hk s cs) hn0.le
      rw [mul_add, ← mul_assoc, mul_one_div_cancel hn0.ne', one_mul] at h0
      rw [abs_mul, abs_of_pos hn0, Nat.cast_mul]
      exact h0
    refine ⟨n*k, (pays_iff _ _ _ pred hp _ _).mpr ?_, (pays_iff _ _ _ pred hp _ _).mpr ?_⟩
    · exact fun s cs => (abs_le.mp (hs s cs)).2
    · intro s cs
      rw [neg_balance, mul_neg]
      exact neg_le.mp (abs_le.mp (hs s cs)).1

theorem account_criterion (pred : E → Finset E) (hp : ∀ x y, y ∈ pred x ↔ y ≤ x)
    (base : ℕ → Finset E) (hb : Exhaustive base)
    (hg : ∀ M : ℝ, ∃ s, M ≤ total (rate t) s) :
    EveryRun (rate t) (balance a b) ↔ Accounts a b t := by
  rw [accounts_iff a b t pred hp]
  exact ⟨excess_of_run _ _ base hb,
    fun h => run_if_large _ _ (fun _ => Nat.cast_nonneg _) hg (large_of_excess _ _ h)⟩

/-- The events in r can be independently removed from the finite cut s. -/
def Roof (s r : Finset E) : Prop :=
  r ⊆ s ∧ ∀ ⦃x y⦄, x ∈ r → y ∈ s → x ≤ y → x = y

theorem remove_roof [DecidableEq E] {s r q : Finset E}
    (cs : Cut s) (hr : Roof s r) (hq : q ⊆ r) : Cut (s \ q) := by
  intro x y hx hy
  obtain ⟨xs,xq⟩ := mem_sdiff.mp hx
  refine mem_sdiff.mpr ⟨cs xs hy, fun yq => xq ?_⟩
  rw [← hr.2 (hq yq) xs hy]
  exact yq

/-- Pick the two subcuts which keep only the nonnegative or negative
members of the roof. Their discrepancy difference equals its variation. -/
theorem roof_bound (hw : ∀ x, 0 ≤ w x) (ε k : ℝ) (he : 0 ≤ ε)
    (bound : ∀ s, Cut s → |total d s| ≤ ε * total w s + k)
    (s r : Finset E) (cs : Cut s) (hr : Roof s r) :
    ∑ x ∈ r, |d x| ≤ 2 * (ε * total w s + k) := by
  classical
  let P (x : E) := 0 ≤ d x
  let u := r.filter P
  let v := r.filter (fun x => ¬P x)
  have hu : u ⊆ r := filter_subset _ _
  have hv : v ⊆ r := filter_subset _ _
  have hu' : ∑ x ∈ u, |d x| = total d u :=
    sum_congr rfl (fun _ h => abs_of_nonneg (mem_filter.mp h).2)
  have hv' : ∑ x ∈ v, |d x| = -total d v := by
    unfold total
    rw [← sum_neg_distrib]
    exact sum_congr rfl (fun _ h => abs_of_neg (lt_of_not_ge (mem_filter.mp h).2))
  have small (q : Finset E) (hq : q ⊆ r) :
      |total d s - total d q| ≤ ε * total w s + k := by
    have le : total w (s \ q) ≤ total w s :=
      sum_le_sum_of_subset_of_nonneg sdiff_subset (fun x _ _ => hw x)
    have h := bound _ (remove_roof cs hr hq)
    have eq : total d (s \ q) = total d s - total d q :=
      sum_sdiff_eq_sub (hq.trans hr.1)
    rw [eq] at h
    exact h.trans (add_le_add_left (mul_le_mul_of_nonneg_left le he) _)
  rw [← sum_filter_add_sum_filter_not r P (fun x => |d x|), hu', hv']
  linarith [(abs_le.mp (small u hu)).1,(abs_le.mp (small v hv)).2]

theorem small_roofs (base : ℕ → Finset E) (hb : Exhaustive base)
    (hw : ∀ x, 0 ≤ w x) (h : EveryRun w d) :
    ∀ ε : ℝ, 0 < ε → ∃ M : ℝ, ∀ s r, Cut s → Roof s r → M ≤ total w s →
      ∑ x ∈ r, |d x| ≤ ε * total w s := by
  intro ε he
  have hp : 0 < ε / 4 := by linarith
  obtain ⟨k,hk⟩ := excess_of_run w d base hb h (ε / 4) hp
  refine ⟨(k : ℝ) / (ε / 4), ?_⟩
  intro s r cs hr hs
  have h₁ := (div_le_iff₀ hp).mp hs
  linarith [roof_bound w d hw _ _ hp.le hk s r cs hr]


/-- In a freely serialized block the inspected finite cut can be any
intermediate ideal between the two endpoints. -/
theorem layer_iff [DecidableEq E] (base : ℕ → Finset E) (hb : Exhaustive base)
    (hw : ∀ x, 0 ≤ w x) (hg : ∀ M : ℝ, ∃ s, M ≤ total w s)
    (signed : ∀ x, |d x| = w x)
    (block : Finset E → Finset E → Prop)
    (free : ∀ l u, block l u → Cut u ∧ Roof u (u \ l))
    (cover : ∀ s, Cut s → ∃ l u, block l u ∧ l ⊆ s ∧ s ⊆ u) :
    EveryRun w d ↔
      ∀ ε : ℝ, 0 < ε → ∃ M : ℝ, ∀ l u, block l u → M ≤ total w u →
        |total d u| ≤ ε * total w u ∧ total w (u \ l) ≤ ε * total w u := by
  constructor
  · intro h ε he
    obtain ⟨M,hM⟩ := (criterion w d base hb hw hg).mp h ε he
    obtain ⟨N,hN⟩ := small_roofs w d base hb hw h ε he
    refine ⟨max M N, ?_⟩
    intro l u hlu hu
    obtain ⟨cu,ru⟩ := free l u hlu
    refine ⟨hM _ cu ((le_max_left _ _).trans hu), ?_⟩
    simpa only [total, signed] using hN u _ cu ru ((le_max_right _ _).trans hu)
  · intro h
    apply run_if_large w d hw hg
    intro ε he
    have h₂ : 0 < 2 + ε := by linarith
    let η := ε / (2 + ε)
    obtain ⟨M,hM⟩ := h η (div_pos he h₂)
    refine ⟨M, ?_⟩
    intro s cs hs
    obtain ⟨l,u,hlu,hl,hu⟩ := cover s cs
    have hsu : total w s ≤ total w u :=
      sum_le_sum_of_subset_of_nonneg hu (fun x _ _ => hw x)
    obtain ⟨du,wu⟩ := hM l u hlu (hs.trans hsu)
    have diff : total w u - total w s ≤ total w (u \ l) := by
      unfold total
      rw [← sum_sdiff_eq_sub hu]
      apply sum_le_sum_of_subset_of_nonneg _ (fun x _ _ => hw x)
      intro x hx
      exact mem_sdiff.mpr ⟨(mem_sdiff.mp hx).1, fun hxl => (mem_sdiff.mp hx).2 (hl hxl)⟩
    have small : |total d u - total d s| ≤ total w u - total w s := by
      unfold total
      rw [← sum_sdiff_eq_sub hu, ← sum_sdiff_eq_sub hu]
      simpa only [signed] using abs_sum_le_sum_abs d (u \ s)
    have eq : (2+ε) * η = ε := mul_div_cancel₀ ε h₂.ne'
    have hdif := mul_le_mul_of_nonneg_left (diff.trans wu) he.le
    have htr := abs_sub (total d u) (total d u - total d s)
    rw [sub_sub_cancel] at htr
    linarith [congrArg (fun x => x * total w u) eq]

#print axioms run_if_large
#print axioms large_of_excess
#print axioms excess_of_large
#print axioms cut_union
#print axioms total_insert
#print axioms bad_extension
#print axioms excess_of_run
#print axioms criterion
#print axioms mem_present
#print axioms size_present
#print axioms matching_bound
#print axioms matching_iff
#print axioms pays_iff
#print axioms neg_balance
#print axioms accounts_iff
#print axioms account_criterion
#print axioms remove_roof
#print axioms roof_bound
#print axioms small_roofs
#print axioms layer_iff
end Causal
