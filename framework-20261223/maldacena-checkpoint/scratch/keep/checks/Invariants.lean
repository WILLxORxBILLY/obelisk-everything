import Mathlib
/-! # What looks the same after every turn, and what can be made without choosing

Agent-written, Dec 26, 2026. Lean 4.15.0, Mathlib v4.15.0. Every finite dimension.

`M` is the space of labels over GF(2), `B` the comparison: symmetric, zero on the diagonal, and no nonzero
label is silent to everything. A turn by `a` is `x ↦ x + B(x, a) a`. -/
namespace Invariants
open Finset
lemma two_cases (c : ZMod 2) : c = 0 ∨ c = 1 := by fin_cases c <;> simp
lemma one_one : (1 + 1 : ZMod 2) = 0 := rfl

variable {M : Type*} [AddCommGroup M] [Module (ZMod 2) M]
  (B : M →ₗ[ZMod 2] M →ₗ[ZMod 2] ZMod 2)

lemma dbl (v : M) : v + v = 0 := by
  have : (1 + 1 : ZMod 2) • v = 0 := by rw [one_one, zero_smul]
  rwa [add_smul, one_smul] at this

/-- the turn by `a` -/
def T (a : M) : M →ₗ[ZMod 2] M := LinearMap.id + (B.flip a).smulRight a
lemma T_apply (a x : M) : T B a x = x + B x a • a := by simp [T]
/-- a list of turns; the last one in the list acts first -/
def word : List M → M →ₗ[ZMod 2] M
  | [] => LinearMap.id
  | a :: l => (T B a).comp (word l)
lemma word_append (k l : List M) (x : M) : word B (k ++ l) x = word B k (word B l x) := by
  induction k with
  | nil => rfl
  | cons a k ih => exact congrArg (T B a) ih

variable (symm : ∀ u v, B u v = B v u) (alt : ∀ u, B u u = 0)
include symm alt

lemma T_T (a x : M) : T B a (T B a x) = x := by
  have h : B (x + B x a • a) a = B x a := by
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, alt, mul_zero, add_zero]
  rw [T_apply, T_apply, h, add_assoc, dbl, add_zero]
lemma T_keeps (a u v : M) : B (T B a u) (T B a v) = B u v := by
  simp only [T_apply, map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, alt,
    mul_zero, add_zero]
  rw [symm a v]
  rcases two_cases (B u a) with h | h <;> rcases two_cases (B v a) with k | k <;> rw [h, k] <;>
    simp [add_assoc, one_one]
lemma word_keeps (l : List M) (u v : M) : B (word B l u) (word B l v) = B u v := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [word, LinearMap.comp_apply, T_keeps B symm alt, ih]
lemma word_inj (l : List M) (x : M) (h : word B l x = 0) : x = 0 := by
  induction l with
  | nil => exact h
  | cons a l ih =>
    apply ih
    have := congrArg (T B a) h
    simpa only [word, LinearMap.comp_apply, T_T B symm alt, map_zero] using this

variable [FiniteDimensional (ZMod 2) M] (nd : ∀ v : M, v ≠ 0 → ∃ z, B v z ≠ 0)
include nd

/-- every yes/no linear reading is a comparison with some label -/
lemma reading_is_comparison (f : M →ₗ[ZMod 2] ZMod 2) : ∃ e, ∀ v, B v e = f v := by
  have inj : Function.Injective B.flip := by
    rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    intro e he
    by_contra hne
    obtain ⟨z, hz⟩ := nd e hne
    exact hz (by rw [symm]; exact LinearMap.congr_fun he z)
  have sur : Function.Surjective B.flip :=
    (LinearMap.injective_iff_surjective_of_finrank_eq_finrank
      (Subspace.dual_finrank_eq (K := ZMod 2) (V := M)).symm).1 inj
  obtain ⟨e, he⟩ := sur f
  exact ⟨e, fun v => LinearMap.congr_fun he v⟩

/-- a label outside a span can be singled out: something silent to the span is other to it -/
lemma single_out (W : Submodule (ZMod 2) M) (u : M) (hu : u ∉ W) :
    ∃ e, (∀ v ∈ W, B v e = 0) ∧ B u e = 1 := by
  obtain ⟨f, hf, hW⟩ := Submodule.exists_dual_map_eq_bot_of_nmem hu inferInstance
  obtain ⟨e, he⟩ := reading_is_comparison B symm alt nd f
  refine ⟨e, fun v hv => ?_, ?_⟩
  · rw [he]
    have : f v ∈ W.map f := Submodule.mem_map_of_mem hv
    rw [hW] at this; simpa using this
  · rw [he]; exact (two_cases _).resolve_left hf

/-- one more item: at most two turns, and they leave the earlier items alone -/
lemma one_more (W : Submodule (ZMod 2) M) (u w : M) (hB : ∀ v ∈ W, B v u = B v w)
    (hu : u ∈ W → u = w) (hw : w ∈ W → u = w) :
    ∃ l : List M, l.length ≤ 2 ∧ (∀ v ∈ W, word B l v = v) ∧ word B l u = w := by
  by_cases e : u = w
  · exact ⟨[], by simp, fun v _ => rfl, e⟩
  have hu' : u ∉ W := fun h => e (hu h)
  have hw' : w ∉ W := fun h => e (hw h)
  have uw : u + (u + w) = w := by rw [← add_assoc, dbl, zero_add]
  rcases two_cases (B u w) with h | h
  · have hn : u ∉ W ⊔ Submodule.span (ZMod 2) {u + w} := by
      intro hm
      obtain ⟨v, hv, s, hs, hvs⟩ := Submodule.mem_sup.1 hm
      obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 hs
      rcases two_cases c with rfl | rfl
      · apply hu'; rw [← hvs, zero_smul, add_zero]; exact hv
      · apply hw'
        have : w = v := by
          rw [one_smul] at hvs
          calc w = u + (u + w) := uw.symm
            _ = (v + (u + w)) + (u + w) := by rw [hvs]
            _ = v := by rw [add_assoc, dbl, add_zero]
        rw [this]; exact hv
    obtain ⟨d, hd, hd1⟩ := single_out B symm alt nd _ u hn
    have dW : ∀ v ∈ W, B v d = 0 := fun v hv => hd v (Submodule.mem_sup_left hv)
    have duw : B w d = 1 := by
      have := hd (u + w) (Submodule.mem_sup_right (Submodule.mem_span_singleton_self _))
      rw [map_add, LinearMap.add_apply, hd1] at this
      rcases two_cases (B w d) with k | k
      · rw [k] at this; exact absurd this (by decide)
      · exact k
    refine ⟨[u + d + w, d], by simp, fun v hv => ?_, ?_⟩
    · have s0 : B v w + B v w = 0 := by rcases two_cases (B v w) with k | k <;> rw [k] <;> rfl
      simp only [word, LinearMap.comp_apply, LinearMap.id_apply, T_apply, dW v hv, zero_smul, add_zero,
        map_add, hB v hv, s0]
    · have z : B (u + d) (u + d + w) = 1 := by
        simp only [map_add, LinearMap.add_apply, alt, hd1, h, symm d u, symm d w, duw]; decide
      simp only [word, LinearMap.comp_apply, LinearMap.id_apply]
      rw [T_apply B d u, hd1, one_smul, T_apply, z, one_smul, ← add_assoc, dbl, zero_add]
  · refine ⟨[u + w], by simp, fun v hv => ?_, ?_⟩
    · simp only [word, LinearMap.comp_apply, LinearMap.id_apply, T_apply, map_add, hB v hv]
      have : B v w + B v w = 0 := by rcases two_cases (B v w) with k | k <;> rw [k] <;> rfl
      rw [this, zero_smul, add_zero]
    · simp only [word, LinearMap.comp_apply, LinearMap.id_apply, T_apply, map_add, alt, h, zero_add, one_smul]
      exact uw

/-- the comparison table and the sums that vanish are the same for the two lists of items -/
def SameTable {n : ℕ} (x y : Fin n → M) : Prop :=
  (∀ i j, B (x i) (x j) = B (y i) (y j)) ∧
  ∀ c : Fin n → ZMod 2, ∑ i, c i • x i = 0 ↔ ∑ i, c i • y i = 0

/-- **The table is enough.** If two lists of `n` items have the same comparisons and the same vanishing
sums, one shared list of at most `2n` turns carries the first to the second. -/
theorem carry {n : ℕ} (x y : Fin n → M) (h : SameTable B x y) :
    ∃ l : List M, l.length ≤ 2 * n ∧ ∀ i, word B l (x i) = y i := by
  induction n with
  | zero => exact ⟨[], by simp, fun i => i.elim0⟩
  | succ n ih =>
    obtain ⟨hB, hs⟩ := h
    obtain ⟨l, hl, hx⟩ := ih (fun i => x i.castSucc) (fun i => y i.castSucc)
      ⟨fun i j => hB _ _, fun c => by
        have := hs (Fin.snoc c 0)
        simpa [Fin.sum_univ_castSucc] using this⟩
    have key : ∀ c : Fin n → ZMod 2,
        x (Fin.last n) = ∑ i, c i • x i.castSucc ↔ y (Fin.last n) = ∑ i, c i • y i.castSucc := by
      intro c
      have := hs (Fin.snoc c 1)
      simp only [Fin.sum_univ_castSucc, Fin.snoc_castSucc, Fin.snoc_last, one_smul] at this
      have tr : ∀ p q : M, q = p ↔ p + q = 0 := fun p q =>
        ⟨fun e => by rw [e, dbl], fun e => by
          calc q = (p + p) + q := by rw [dbl, zero_add]
            _ = p + (p + q) := by rw [add_assoc]
            _ = p := by rw [e, add_zero]⟩
      exact (tr _ _).trans (this.trans (tr _ _).symm)
    let W := Submodule.span (ZMod 2) (Set.range fun i : Fin n => y i.castSucc)
    have mem : ∀ v ∈ W, ∃ c : Fin n → ZMod 2, ∑ i, c i • y i.castSucc = v := fun v hv =>
      (mem_span_range_iff_exists_fun (ZMod 2)).1 hv
    have img : ∀ c : Fin n → ZMod 2,
        word B l (∑ i, c i • x i.castSucc) = ∑ i, c i • y i.castSucc := by
      intro c; simp only [map_sum, map_smul, hx]
    obtain ⟨k, hk, kW, ku⟩ := one_more B symm alt nd W (word B l (x (Fin.last n))) (y (Fin.last n))
      (by
        intro v hv
        obtain ⟨c, rfl⟩ := mem v hv
        rw [← img, word_keeps B symm alt, img]
        simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, hB])
      (by
        intro hm
        obtain ⟨c, hc⟩ := mem _ hm
        have : x (Fin.last n) = ∑ i, c i • x i.castSucc := by
          rw [← sub_eq_zero]
          apply word_inj B symm alt l
          rw [map_sub, img, hc, sub_self]
        rw [← hc]; exact ((key c).1 this).symm)
      (by
        intro hm
        obtain ⟨c, hc⟩ := mem _ hm
        rw [(key c).2 hc.symm, img, hc])
    refine ⟨k ++ l, by rw [List.length_append]; omega, fun i => ?_⟩
    rw [word_append]
    refine Fin.lastCases ku (fun i => ?_) i
    rw [hx]; exact kW _ (Submodule.subset_span ⟨i, rfl⟩)

/-- **Complete invariants.** Two lists of items differ by shared turns exactly when they have the same
comparison table and the same vanishing sums. -/
theorem complete_invariants {n : ℕ} (x y : Fin n → M) :
    (∃ l : List M, ∀ i, word B l (x i) = y i) ↔ SameTable B x y := by
  constructor
  · rintro ⟨l, h⟩
    refine ⟨fun i j => by rw [← h, ← h, word_keeps B symm alt], fun c => ?_⟩
    have e : word B l (∑ i, c i • x i) = ∑ i, c i • y i := by simp only [map_sum, map_smul, h]
    rw [← e]
    exact ⟨fun h0 => by rw [h0, map_zero], word_inj B symm alt l _⟩
  · intro h
    obtain ⟨l, -, hl⟩ := carry B symm alt nd x y h
    exact ⟨l, hl⟩

/-- **1. Every question that looks the same after every turn is read from the table.** This is the test of
step 10, with the table as the record. -/
theorem question_reads_table {n : ℕ} {A : Type*} (Q : (Fin n → M) → A) :
    (∀ l x, Q (fun i => word B l (x i)) = Q x) ↔ ∀ x y, SameTable B x y → Q x = Q y := by
  constructor
  · intro h x y hxy
    obtain ⟨l, -, hl⟩ := carry B symm alt nd x y hxy
    rw [← h l x]; congr 1; funext i; exact hl i
  · intro h l x
    exact (h x _ ((complete_invariants B symm alt nd x _).1 ⟨l, fun i => rfl⟩)).symm

/-- `f` makes an item from `n` items without choosing: shared turns before or after give the same -/
def NoChoice {n : ℕ} (f : (Fin n → M) → M) : Prop :=
  ∀ a x, f (fun i => T B a (x i)) = T B a (f x)

omit symm alt nd [FiniteDimensional (ZMod 2) M] in
lemma no_choice_word {n : ℕ} (f : (Fin n → M) → M) (h : NoChoice B f) (l : List M) (x : Fin n → M) :
    f (fun i => word B l (x i)) = word B l (f x) := by
  induction l with
  | nil => rfl
  | cons a l ih => simp only [word, LinearMap.comp_apply]; rw [h, ih]

/-- **2. What is made without choosing is a sum of what was given.** -/
theorem made_is_a_sum {n : ℕ} (f : (Fin n → M) → M) (h : NoChoice B f) (x : Fin n → M) :
    f x ∈ Submodule.span (ZMod 2) (Set.range x) := by
  by_contra hn
  obtain ⟨e, he, he1⟩ := single_out B symm alt nd _ _ hn
  have fix : (fun i => T B e (x i)) = x := by
    funext i; rw [T_apply, he _ (Submodule.subset_span ⟨i, rfl⟩), zero_smul, add_zero]
  have := h e x
  rw [fix, T_apply, he1, one_smul] at this
  have e0 : e = 0 := by simpa using this
  rw [e0, map_zero] at he1; exact absurd he1 (by decide)

/-- **The coefficients come from the table.** Lists with the same table use the same sum. -/
theorem coefficients_from_table {n : ℕ} (f : (Fin n → M) → M) (h : NoChoice B f) (x y : Fin n → M)
    (hxy : SameTable B x y) (c : Fin n → ZMod 2) (hc : f x = ∑ i, c i • x i) : f y = ∑ i, c i • y i := by
  obtain ⟨l, -, hl⟩ := carry B symm alt nd x y hxy
  have : f y = word B l (f x) := by
    rw [← no_choice_word B f h l x]; congr 1; funext i; exact (hl i).symm
  rw [this, hc]; simp only [map_sum, map_smul, hl]

/-- **An actor can be made only from something already other to the target** (steps 46 to 48 are the case
where the target is given alone). If every given item is silent to `t`, so is everything made from them. -/
theorem no_actor_from_silence {n : ℕ} (f : (Fin n → M) → M) (h : NoChoice B f) (x : Fin n → M) (t : M)
    (ht : ∀ i, B (x i) t = 0) : B (f x) t = 0 := by
  obtain ⟨c, hc⟩ := (mem_span_range_iff_exists_fun (ZMod 2)).1 (made_is_a_sum B symm alt nd f h x)
  rw [← hc]; simp [map_sum, map_smul, ht]

/-- **What one pair can leave.** If nothing is chosen and neither item comes first, then what two other
items make is nothing or their sum. This is the trace `u + v` of steps 53 to 56, with less assumed. -/
theorem pair_leaves_its_sum (f : (Fin 2 → M) → M) (h : NoChoice B f)
    (hsw : ∀ u v, f ![u, v] = f ![v, u]) (u v : M) (huv : B u v = 1) : f ![u, v] = 0 ∨ f ![u, v] = u + v := by
  obtain ⟨c, hc⟩ := (mem_span_range_iff_exists_fun (ZMod 2)).1 (made_is_a_sum B symm alt nd f h ![u, v])
  have free : ∀ (p q : M), B p q = 1 → ∀ c : Fin 2 → ZMod 2, ∑ i, c i • (![p, q] : Fin 2 → M) i = 0 → c 0 = 0 ∧ c 1 = 0 := by
    intro p q hpq c h0
    simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons] at h0
    constructor
    · have := congrArg (fun z => B z q) h0
      simpa [alt, hpq] using this
    · have := congrArg (fun z => B z p) h0
      simpa [alt, symm q p, hpq] using this
  have hvu : B v u = 1 := by rw [symm]; exact huv
  have same : SameTable B ![u, v] ![v, u] := by
    refine ⟨fun i j => ?_, fun c => ⟨fun k => ?_, fun k => ?_⟩⟩
    · fin_cases i <;> fin_cases j <;> simp [alt, huv, hvu]
    · obtain ⟨k0, k1⟩ := free u v huv c k; simp [Fin.sum_univ_two, k0, k1]
    · obtain ⟨k0, k1⟩ := free v u hvu c k; simp [Fin.sum_univ_two, k0, k1]
  have e := coefficients_from_table B symm alt nd f h _ _ same c hc.symm
  rw [← hsw, ← hc] at e
  simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons] at e hc
  rcases two_cases (c 0) with k0 | k0 <;> rcases two_cases (c 1) with k1 | k1 <;> rw [k0, k1] at e hc <;>
    simp only [zero_smul, one_smul, zero_add, add_zero] at e hc
  · exact Or.inl hc.symm
  · rw [e] at huv; rw [alt] at huv; exact absurd huv (by decide)
  · rw [e] at huv; rw [alt] at huv; exact absurd huv (by decide)
  · exact Or.inr hc.symm

/-! ## Earlier steps as cases -/
/-- Step 22: two turns carry any nonzero item to any other. -/
theorem case_22 (x y : M) (hx : x ≠ 0) (hy : y ≠ 0) : ∃ l : List M, l.length ≤ 2 ∧ word B l x = y := by
  obtain ⟨l, hl, h⟩ := carry B symm alt nd (fun _ : Fin 1 => x) (fun _ => y)
    ⟨fun i j => by rw [alt, alt], fun c => by
      rcases two_cases (c 0) with k | k <;> simp [k, hx, hy]⟩
  exact ⟨l, hl, h 0⟩
/-- Steps 46 and 48: an actor made from the target alone is always silent to it. -/
theorem case_46 (f : (Fin 1 → M) → M) (h : NoChoice B f) (t : M) : B (f fun _ => t) t = 0 :=
  no_actor_from_silence B symm alt nd f h _ t fun _ => alt t
/-- Step 47: an actor made from a record `a` and the target `t` is `a` or `a + t`. -/
theorem case_47 (f : (Fin 2 → M) → M) (h : NoChoice B f) (a t : M) (hf : B (f ![a, t]) t = 1) :
    f ![a, t] = a ∨ f ![a, t] = a + t := by
  obtain ⟨c, hc⟩ := (mem_span_range_iff_exists_fun (ZMod 2)).1 (made_is_a_sum B symm alt nd f h ![a, t])
  simp only [Fin.sum_univ_two, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons] at hc
  rw [← hc] at hf ⊢
  rcases two_cases (c 0) with k0 | k0 <;> rcases two_cases (c 1) with k1 | k1 <;> rw [k0, k1] at hf ⊢ <;>
    simp only [zero_smul, one_smul, zero_add, add_zero, map_zero, LinearMap.zero_apply, alt] at hf ⊢
  · exact absurd hf (by decide)
  · exact absurd hf (by decide)
  · exact Or.inl trivial
  · exact Or.inr trivial
/-- Step 51: a question about two different nonzero items is read from their one comparison. -/
theorem case_51 {A : Type*} (Q : (Fin 2 → M) → A) (hQ : ∀ l x, Q (fun i => word B l (x i)) = Q x)
    (u v u' v' : M) (hu : u ≠ 0) (hv : v ≠ 0) (huv : u + v ≠ 0) (hu' : u' ≠ 0) (hv' : v' ≠ 0)
    (huv' : u' + v' ≠ 0) (h : B u v = B u' v') : Q ![u, v] = Q ![u', v'] := by
  refine (question_reads_table B symm alt nd Q).1 hQ _ _ ⟨fun i j => ?_, fun c => ?_⟩
  · fin_cases i <;> fin_cases j <;> simp [alt, h, symm v u, symm v' u']
  · rcases two_cases (c 0) with k0 | k0 <;> rcases two_cases (c 1) with k1 | k1 <;>
      simp [Fin.sum_univ_two, k0, k1, hu, hv, huv, hu', hv', huv']

/-! ## The start is its comparisons -/
/-- the sum of the items picked by `c` -/
def pick {n : ℕ} (x : Fin n → M) : (Fin n → ZMod 2) →ₗ[ZMod 2] M := Fintype.linearCombination (ZMod 2) (ZMod 2) x
omit symm alt nd [FiniteDimensional (ZMod 2) M] in
lemma pick_apply {n : ℕ} (x : Fin n → M) (c : Fin n → ZMod 2) : pick x c = ∑ i, c i • x i := by
  simp [pick, Fintype.linearCombination_apply]

/-- **Comparisons alone.** If the items make up the whole frame (F7), the comparisons say by themselves which
sums vanish. So the second half of the table is not a second thing. -/
theorem comparisons_alone {n : ℕ} (x y : Fin n → M) (hx : Submodule.span (ZMod 2) (Set.range x) = ⊤)
    (hB : ∀ i j, B (x i) (x j) = B (y i) (y j)) : SameTable B x y := by
  have cmp : ∀ (z : Fin n → M) (c : Fin n → ZMod 2) (j : Fin n), B (pick z c) (z j) = ∑ i, c i * B (z i) (z j) := by
    intro z c j; simp [pick_apply, map_sum, LinearMap.sum_apply]
  have silent : ∀ v, (∀ j, B v (x j) = 0) → v = 0 := by
    intro v hv
    by_contra hne
    obtain ⟨z, hz⟩ := nd v hne
    have hzx : z ∈ Submodule.span (ZMod 2) (Set.range x) := by rw [hx]; trivial
    obtain ⟨c, rfl⟩ := (mem_span_range_iff_exists_fun (ZMod 2)).1 hzx
    exact hz (by simp [map_sum, hv])
  have le : LinearMap.ker (pick y) ≤ LinearMap.ker (pick x) := by
    intro c hc
    rw [LinearMap.mem_ker] at hc ⊢
    apply silent
    intro j
    rw [cmp x c j]
    have := cmp y c j
    rw [hc, map_zero, LinearMap.zero_apply] at this
    rw [this]; exact sum_congr rfl fun i _ => by rw [hB]
  have sx : LinearMap.range (pick x) = ⊤ := by
    rw [eq_top_iff, ← hx, Submodule.span_le]
    rintro _ ⟨i, rfl⟩
    exact ⟨Pi.single i 1, by simp [pick_apply, Pi.single_apply]⟩
  have eq : LinearMap.ker (pick y) = LinearMap.ker (pick x) := by
    apply Submodule.eq_of_le_of_finrank_le le
    have h1 := LinearMap.finrank_range_add_finrank_ker (pick x)
    have h2 := LinearMap.finrank_range_add_finrank_ker (pick y)
    have h3 := Submodule.finrank_le (LinearMap.range (pick y))
    rw [sx, finrank_top] at h1
    omega
  refine ⟨hB, fun c => ?_⟩
  have := SetLike.ext_iff.1 eq c
  rw [LinearMap.mem_ker, LinearMap.mem_ker, pick_apply, pick_apply] at this
  exact this.symm

/-- **After composition.** Whatever is made without choosing from two lists with the same table again has the
same table. -/
theorem made_has_same_table {n k : ℕ} (F : Fin k → (Fin n → M) → M) (hF : ∀ i, NoChoice B (F i))
    (x y : Fin n → M) (h : SameTable B x y) : SameTable B (fun i => F i x) (fun i => F i y) := by
  obtain ⟨l, -, hl⟩ := carry B symm alt nd x y h
  refine (complete_invariants B symm alt nd _ _).1 ⟨l, fun i => ?_⟩
  rw [← no_choice_word B (F i) (hF i) l x]; congr 1; funext j; exact hl j

/-- **The start is its comparisons, and so is everything made from it.** Two starts with the same comparisons
make, at every depth, items with the same comparisons and the same vanishing sums. -/
theorem start_is_its_comparisons {n k : ℕ} (F : Fin k → (Fin n → M) → M) (hF : ∀ i, NoChoice B (F i))
    (x y : Fin n → M) (hx : Submodule.span (ZMod 2) (Set.range x) = ⊤)
    (hB : ∀ i j, B (x i) (x j) = B (y i) (y j)) : SameTable B (fun i => F i x) (fun i => F i y) :=
  made_has_same_table B symm alt nd F hF x y (comparisons_alone B symm alt nd x y hx hB)

/-! ## All together, with no order -/
/-- what all the actors `x j` add to `u` when they act at once: each one other to `u` adds itself -/
def S {n : ℕ} (x : Fin n → M) : M →ₗ[ZMod 2] M := ∑ j, (B.flip (x j)).smulRight (x j)
omit symm alt nd [FiniteDimensional (ZMod 2) M] in
lemma S_apply {n : ℕ} (x : Fin n → M) (u : M) : S B x u = ∑ j, B u (x j) • x j := by
  simp [S, LinearMap.sum_apply]
omit alt nd [FiniteDimensional (ZMod 2) M] in
lemma S_moves {n : ℕ} (x : Fin n → M) (u v : M) : B (S B x u) v = B u (S B x v) := by
  simp only [S_apply, map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul]
  exact sum_congr rfl fun j _ => by rw [symm (x j) v, mul_comm]

omit alt [FiniteDimensional (ZMod 2) M] in
/-- **Acting all at once keeps the comparisons exactly when a second pass would add nothing.** -/
theorem together_keeps_iff {n : ℕ} (x : Fin n → M) :
    (∀ u v, B (u + S B x u) (v + S B x v) = B u v) ↔ ∀ v, S B x (S B x v) = 0 := by
  have e : ∀ u v, B (u + S B x u) (v + S B x v) = B u v + B u (S B x (S B x v)) := by
    intro u v
    simp only [map_add, LinearMap.add_apply]
    rw [S_moves B symm x u v, S_moves B symm x u (S B x v)]
    have : B u (S B x v) + B u (S B x v) = 0 := by
      rcases two_cases (B u (S B x v)) with k | k <;> rw [k] <;> rfl
    linear_combination this
  constructor
  · intro h v
    by_contra hne
    obtain ⟨z, hz⟩ := nd _ hne
    have := h z v
    rw [e] at this
    exact hz (by rw [symm]; simpa using this)
  · intro h u v; rw [e, h, map_zero, add_zero]

omit symm alt nd [FiniteDimensional (ZMod 2) M] in
/-- Actors that are silent to each other can always act at once. -/
theorem silent_together {n : ℕ} (x : Fin n → M) (h : ∀ i j, B (x i) (x j) = 0) (v : M) :
    S B x (S B x v) = 0 := by
  rw [S_apply B x (S B x v)]
  refine sum_eq_zero fun j _ => ?_
  have : B (S B x v) (x j) = 0 := by
    simp only [S_apply, map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, h, smul_zero, sum_const_zero]
  rw [this, zero_smul]

omit symm alt nd [FiniteDimensional (ZMod 2) M] in
/-- **With the order sign on, crossing readings disagree by exactly the other pairs.** `p, q, r` write each
label as a word on three separate copies. The exchange reading of copies 1, 2 and the one of copies 1, 4
fail to be silent by twice the sum over all pairs that are other. -/
theorem crossing_is_the_other_pairs {L R : Type*} [Fintype L] [Ring R] (o : L → L → Prop) [DecidableRel o]
    (p q r : L → R) (h1 : ∀ a b, p b * p a = if o a b then -(p a * p b) else p a * p b)
    (h2 : ∀ a b, q a * p b = p b * q a) (h3 : ∀ a b, r b * p a = p a * r b)
    (h4 : ∀ a b, r b * q a = q a * r b) :
    (∑ a, p a * q a) * (∑ b, p b * r b) - (∑ b, p b * r b) * (∑ a, p a * q a)
      = ∑ a, ∑ b, if o a b then 2 * (p a * p b * (q a * r b)) else 0 := by
  rw [sum_mul_sum, sum_mul_sum, sum_comm (f := fun b a => p b * r b * (p a * q a)), ← sum_sub_distrib]
  refine sum_congr rfl fun a _ => ?_
  rw [← sum_sub_distrib]
  refine sum_congr rfl fun b _ => ?_
  have e1 : p a * q a * (p b * r b) = p a * p b * (q a * r b) := by
    calc p a * q a * (p b * r b) = p a * (q a * p b) * r b := by noncomm_ring
      _ = _ := by rw [h2]; noncomm_ring
  have e2 : p b * r b * (p a * q a) = p b * p a * (q a * r b) := by
    calc p b * r b * (p a * q a) = p b * (r b * p a) * q a := by noncomm_ring
      _ = p b * p a * (r b * q a) := by rw [h3]; noncomm_ring
      _ = _ := by rw [h4]
  rw [e1, e2, h1 a b]
  split_ifs
  · noncomm_ring
  · exact sub_self _
end Invariants
#print axioms Invariants.carry
#print axioms Invariants.complete_invariants
#print axioms Invariants.question_reads_table
#print axioms Invariants.made_is_a_sum
#print axioms Invariants.coefficients_from_table
#print axioms Invariants.no_actor_from_silence
#print axioms Invariants.pair_leaves_its_sum
#print axioms Invariants.together_keeps_iff
#print axioms Invariants.silent_together
#print axioms Invariants.crossing_is_the_other_pairs
#print axioms Invariants.case_22
#print axioms Invariants.case_46
#print axioms Invariants.case_47
#print axioms Invariants.case_51
#print axioms Invariants.comparisons_alone
#print axioms Invariants.made_has_same_table
#print axioms Invariants.start_is_its_comparisons
