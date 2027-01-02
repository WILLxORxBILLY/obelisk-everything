import Mathlib
/-! Why four ways. Things that are, each two, other to each other. Only "same or other" is used.
A meaning is a set `S` of start things (their sum). `B S T = 1` : other, `0` : silent. -/
open Finset
namespace Ways

/-- Who is other to whom, among sums of things that are each two other to each other. -/
def B {m : ℕ} (S T : Finset (Fin m)) : ZMod 2 := (S.card : ZMod 2) * T.card + (S ∩ T).card

/-- This is what every additive comparison gives, in any register. -/
theorem every_register {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] {m : ℕ}
    (b : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (e : Fin m → V) (h0 : ∀ i, b (e i) (e i) = 0)
    (h1 : ∀ i j, i ≠ j → b (e i) (e j) = 1) (S T : Finset (Fin m)) :
    b (∑ i ∈ S, e i) (∑ j ∈ T, e j) = B S T := by
  have h : ∀ i j, b (e i) (e j) = 1 + (if i = j then 1 else 0) := by
    intro i j; by_cases hij : i = j
    · subst hij; rw [h0, if_pos rfl]; decide
    · rw [h1 i j hij, if_neg hij, add_zero]
  simp only [map_sum, LinearMap.sum_apply, h, Finset.sum_add_distrib, B]
  congr 1
  · simp [mul_comm]
  · have : ∀ j ∈ T, (∑ i ∈ S, if i = j then (1 : ZMod 2) else 0) = if j ∈ S then 1 else 0 := by
      intro j _; simp
    rw [Finset.sum_congr rfl this, ← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul, mul_one]
    congr 2; ext j; simp [and_comm]

/-- Told together: each two are silent to each other. -/
def Together {m : ℕ} (R : Set (Finset (Fin m))) : Prop := ∀ S ∈ R, ∀ T ∈ R, B S T = 0
/-- Whatever has been told together, one of the things can still be told with it. -/
def OneLeft (m : ℕ) : Prop := ∀ R : Set (Finset (Fin m)), Together R → ∃ i, ∀ S ∈ R, B {i} S = 0

theorem B_thing {m : ℕ} (i : Fin m) (S : Finset (Fin m)) :
    B {i} S = (S.card : ZMod 2) + if i ∈ S then 1 else 0 := by
  unfold B; by_cases h : i ∈ S
  · rw [Finset.singleton_inter_of_mem h]; simp [h]
  · rw [Finset.singleton_inter_of_not_mem h]; simp [h]

/-- An even number of things: their sum is other to each of them. One meaning blocks all. -/
theorem even_blocked {m : ℕ} (hm : Even m) : ¬ OneLeft m := by
  intro h
  obtain ⟨i, hi⟩ := h {univ} (by
    intro S hS T hT
    rw [Set.mem_singleton_iff] at hS hT; subst hS; subst hT
    unfold B; rw [inter_self, card_univ, Fintype.card_fin]
    have : ((m : ℕ) : ZMod 2) = 0 := (ZMod.natCast_zmod_eq_zero_iff_dvd _ _).2 hm.two_dvd
    rw [this]; simp)
  have := hi univ rfl
  rw [B_thing, card_univ, Fintype.card_fin, (ZMod.natCast_zmod_eq_zero_iff_dvd _ _).2 hm.two_dvd] at this
  simp at this

/-- `B` adds up. -/
theorem B_symmDiff {m : ℕ} (S T U : Finset (Fin m)) : B (symmDiff S T) U = B S U + B T U := by
  have c : ∀ X Y : Finset (Fin m), ((symmDiff X Y).card : ZMod 2) = X.card + Y.card := by
    intro X Y
    have h1 : (symmDiff X Y).card = (X \ Y).card + (Y \ X).card := by
      rw [symmDiff_def, sup_eq_union, card_union_of_disjoint (disjoint_sdiff_sdiff)]
    have h2 := card_sdiff_add_card_inter X Y
    have h3 := card_sdiff_add_card_inter Y X
    rw [inter_comm] at h3
    have e2 : ((2 : ℕ) : ZMod 2) = 0 := by decide
    have : X.card + Y.card = (symmDiff X Y).card + 2 * (X ∩ Y).card := by rw [h1]; omega
    have := congrArg (fun n : ℕ => (n : ZMod 2)) this
    simp only [Nat.cast_add, Nat.cast_mul, e2, zero_mul, add_zero] at this
    exact this.symm
  have e : symmDiff S T ∩ U = symmDiff (S ∩ U) (T ∩ U) := by
    ext x; simp only [mem_inter, mem_symmDiff]; tauto
  unfold B; rw [c, e, c]; ring

theorem B_comm {m : ℕ} (S T : Finset (Fin m)) : B S T = B T S := by unfold B; rw [inter_comm, mul_comm]
theorem B_self {m : ℕ} (S : Finset (Fin m)) : B S S = 0 := by
  unfold B; rw [inter_self]; generalize (S.card : ZMod 2) = z; revert z; decide
theorem B_two {m : ℕ} {i j : Fin m} (h : i ≠ j) : B {i} {j} = 1 := by
  rw [B_thing, if_neg (by simpa using h)]; simp

theorem together_three {m : ℕ} (X Y Z : Finset (Fin m)) (h1 : B X Y = 0) (h2 : B X Z = 0) (h3 : B Y Z = 0) :
    Together ({X, Y, Z} : Set (Finset (Fin m))) := by
  intro S hS T hT
  simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hS hT
  rcases hS with rfl | rfl | rfl <;> rcases hT with rfl | rfl | rfl
  · exact B_self _
  · exact h1
  · exact h2
  · rw [B_comm]; exact h1
  · exact B_self _
  · exact h3
  · rw [B_comm]; exact h2
  · rw [B_comm]; exact h3
  · exact B_self _

/-- From seven on: three meanings, silent to each other, block every one of the things. -/
theorem seven_blocked {m : ℕ} (h7 : 7 ≤ m) (ho : Odd m) : ¬ OneLeft m := by
  intro h
  obtain ⟨f, hf⟩ : ∃ f : Fin 7 → Fin m, Function.Injective f :=
    ⟨fun a => ⟨a, by omega⟩, fun a b hab => by simpa [Fin.ext_iff] using hab⟩
  -- four things added up
  let q : Fin 7 → Fin 7 → Fin 7 → Fin 7 → Finset (Fin m) := fun a b c d =>
    symmDiff (symmDiff {f a} {f b}) (symmDiff {f c} {f d})
  let C : Finset (Fin m) := symmDiff (symmDiff {f 4} {f 5}) {f 6}
  have b1 : ∀ a b : Fin 7, B {f a} {f b} = if a = b then 0 else 1 := by
    intro a b; by_cases hab : a = b
    · subst hab; simp [B_self]
    · rw [B_two (fun e => hab (hf e)), if_neg hab]
  have tot : ∀ i : Fin m, B {i} univ = 0 := by
    intro i; rw [B_thing, card_univ, Fintype.card_fin]
    have : ((m : ℕ) : ZMod 2) = 1 := by
      obtain ⟨k, hk⟩ := ho; rw [hk]; push_cast
      have : (2 : ZMod 2) = 0 := by decide
      rw [this, zero_mul, zero_add]
    rw [this, if_pos (mem_univ _)]; decide
  have bq : ∀ U a b c d, B U (q a b c d) = B U {f a} + B U {f b} + (B U {f c} + B U {f d}) := by
    intro U a b c d; simp only [q]; rw [B_comm, B_symmDiff, B_symmDiff, B_symmDiff]; simp only [B_comm _ U]
  have qt : ∀ a b c d, B (q a b c d) univ = 0 := by
    intro a b c d; rw [B_comm, bq]; simp only [B_comm univ, tot]; rfl
  have bC : ∀ U, B U (symmDiff univ C) = B U univ + (B U {f 4} + B U {f 5} + B U {f 6}) := by
    intro U; simp only [C]; rw [B_comm, B_symmDiff, B_symmDiff, B_symmDiff]; simp only [B_comm _ U]
  have qq : ∀ a b c d a' b' c' d', B (q a b c d) (q a' b' c' d') =
      ((if a = a' then 0 else 1) + (if b = a' then 0 else 1) + ((if c = a' then 0 else 1) + (if d = a' then 0 else 1)))
      + ((if a = b' then 0 else 1) + (if b = b' then 0 else 1) + ((if c = b' then 0 else 1) + (if d = b' then 0 else 1)))
      + (((if a = c' then 0 else 1) + (if b = c' then 0 else 1) + ((if c = c' then 0 else 1) + (if d = c' then 0 else 1)))
      + ((if a = d' then 0 else 1) + (if b = d' then 0 else 1) + ((if c = d' then 0 else 1) + (if d = d' then 0 else 1)))) := by
    intro a b c d a' b' c' d'
    rw [bq]; simp only [B_comm (q a b c d), bq, b1, eq_comm]
  have q1 : ∀ a b c d e, B (q a b c d) {f e} =
      (if a = e then 0 else 1) + (if b = e then 0 else 1) + ((if c = e then 0 else 1) + (if d = e then 0 else 1)) := by
    intro a b c d e; rw [B_comm, bq]; simp only [b1, eq_comm]
  have b12 : B (q 0 1 4 5) (symmDiff univ C) = 0 := by rw [bC, qt, q1, q1, q1]; decide
  have b13 : B (q 0 2 4 6) (symmDiff univ C) = 0 := by rw [bC, qt, q1, q1, q1]; decide
  have b23 : B (q 0 1 4 5) (q 0 2 4 6) = 0 := by rw [qq]; decide
  obtain ⟨i, hi⟩ := h _ (together_three (symmDiff univ C) (q 0 1 4 5) (q 0 2 4 6) (by rw [B_comm]; exact b12) (by rw [B_comm]; exact b13) b23)
  have h1 := hi _ (Set.mem_insert _ _)
  have h2 := hi _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _))
  have h3 := hi _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_singleton _)))
  rw [bC, tot, zero_add] at h1
  rw [bq] at h2 h3
  have v : ∀ a, B {i} {f a} = if i = f a then 0 else 1 := by
    intro a; by_cases hi : i = f a
    · rw [if_pos hi, ← hi, B_self]
    · rw [if_neg hi, B_two hi]
  by_cases hx : ∃ a, i = f a
  · obtain ⟨a, rfl⟩ := hx
    simp only [b1] at h1 h2 h3
    clear hi v; revert h1 h2 h3; revert a; decide
  · push_neg at hx
    simp only [v, if_neg (hx _)] at h1
    exact absurd h1 (by decide)

theorem three_left : OneLeft 3 := by
  intro R hR
  by_contra hc; push_neg at hc
  choose s hs hb using hc
  have key : ∀ S0 : Finset (Fin 3), B {0} S0 ≠ 0 → ∀ S1, B {1} S1 ≠ 0 → B S0 S1 = 0 →
      ∀ S2, B {2} S2 ≠ 0 → B S0 S2 = 0 → B S1 S2 = 0 → False := by decide
  exact key _ (hb 0) _ (hb 1) (hR _ (hs 0) _ (hs 1)) _ (hb 2) (hR _ (hs 0) _ (hs 2)) (hR _ (hs 1) _ (hs 2))

set_option maxRecDepth 100000 in
set_option synthInstance.maxHeartbeats 2000000 in
set_option synthInstance.maxSize 4096 in
set_option maxHeartbeats 2000000 in
theorem five_left : OneLeft 5 := by
  intro R hR
  by_contra hc; push_neg at hc
  choose s hs hb using hc
  have key : ∀ S0 : Finset (Fin 5), B {0} S0 ≠ 0 → ∀ S1, B {1} S1 ≠ 0 → B S0 S1 = 0 →
      ∀ S2, B {2} S2 ≠ 0 → B S0 S2 = 0 → B S1 S2 = 0 →
      ∀ S3, B {3} S3 ≠ 0 → B S0 S3 = 0 → B S1 S3 = 0 → B S2 S3 = 0 →
      ∀ S4, B {4} S4 ≠ 0 → B S0 S4 = 0 → B S1 S4 = 0 → B S2 S4 = 0 → B S3 S4 = 0 → False := by decide +kernel
  exact key _ (hb 0) _ (hb 1) (hR _ (hs 0) _ (hs 1)) _ (hb 2) (hR _ (hs 0) _ (hs 2)) (hR _ (hs 1) _ (hs 2))
    _ (hb 3) (hR _ (hs 0) _ (hs 3)) (hR _ (hs 1) _ (hs 3)) (hR _ (hs 2) _ (hs 3))
    _ (hb 4) (hR _ (hs 0) _ (hs 4)) (hR _ (hs 1) _ (hs 4)) (hR _ (hs 2) _ (hs 4)) (hR _ (hs 3) _ (hs 4))

/-- **Three or five.** With two or more things, each two other to each other, one is always left to tell
just when they are three or five. -/
theorem three_or_five {m : ℕ} (hm : 2 ≤ m) : OneLeft m ↔ m = 3 ∨ m = 5 := by
  constructor
  · intro h
    rcases Nat.even_or_odd m with he | ho
    · exact absurd h (even_blocked he)
    · by_contra hc; push_neg at hc
      refine seven_blocked (?_) ho h
      obtain ⟨k, hk⟩ := ho; omega
  · rintro (rfl | rfl)
    · exact three_left
    · exact five_left

/-- **The ways from a thing.** A thing is moved only by what is other to it: `m - 1` ways. So two or four. -/
theorem two_or_four {m D : ℕ} (hm : 2 ≤ m) (hD : D + 1 = m) (h : OneLeft m) : D = 2 ∨ D = 4 := by
  rcases (three_or_five hm).1 h with h | h <;> omega

/-- Two meanings that compare alike with each of the things. -/
def Alike {m : ℕ} (S T : Finset (Fin m)) : Prop := ∀ i, B {i} S = B {i} T
/-- Nothing beyond: each meaning is a way, or a turn from one way to another (or nothing). -/
def NothingBeyond (m : ℕ) : Prop := ∀ S : Finset (Fin m), ∃ T, T.card ≤ 2 ∧ Alike S T

theorem nothing_beyond_three : NothingBeyond 3 := by unfold NothingBeyond Alike; decide
set_option maxRecDepth 100000 in
theorem nothing_beyond_five : NothingBeyond 5 := by unfold NothingBeyond Alike; decide +kernel

/-- From six things on there is a meaning that is neither a way nor a turn. -/
theorem something_beyond {m : ℕ} (h6 : 6 ≤ m) : ¬ NothingBeyond m := by
  intro h
  let f : Fin 3 → Fin m := fun a => ⟨a, by omega⟩
  have hf : Function.Injective f := by intro a b hab; simpa [f, Fin.ext_iff] using hab
  let S : Finset (Fin m) := univ.image f
  have cS : S.card = 3 := by rw [card_image_of_injective _ hf]; rfl
  obtain ⟨T, hT, ha⟩ := h S
  have e : ∀ i, (if i ∈ T then (1 : ZMod 2) else 0) = (T.card : ZMod 2) + 1 + if i ∈ S then 1 else 0 := by
    intro i; have := ha i; rw [B_thing, B_thing, cS] at this
    have q : ∀ a b c : ZMod 2, ((3 : ℕ) : ZMod 2) + a = b + c → c = b + 1 + a := by decide
    exact q _ _ _ this
  have hp : (T.card : ZMod 2) = 0 ∨ (T.card : ZMod 2) = 1 := by
    generalize (T.card : ZMod 2) = z; revert z; decide
  rcases hp with hp | hp
  · have : T = Sᶜ := by
      ext i; have := e i; rw [hp] at this; rw [mem_compl]
      by_cases h1 : i ∈ T <;> by_cases h2 : i ∈ S <;> simp [h1, h2] at this ⊢
    have c : T.card = m - 3 := by rw [this, card_compl, Fintype.card_fin, cS]
    omega
  · have : T = S := by
      ext i; have := e i; rw [hp] at this
      have k : (1 : ZMod 2) + 1 = 0 := by decide
      by_cases h1 : i ∈ T <;> by_cases h2 : i ∈ S <;> simp [h1, h2, k] at this ⊢
    rw [this, cS] at hT; omega

/-- As many ways as sure states: `2 ^ k = 2 k` only for one cell and for two. -/
theorem one_or_two_cells {k : ℕ} (hk : 1 ≤ k) : 2 ^ k = 2 * k ↔ k = 1 ∨ k = 2 := by
  constructor
  · intro h; by_contra hc; push_neg at hc
    have h3 : 3 ≤ k := by omega
    have : ∀ n, 3 ≤ n → 2 * n < 2 ^ n := by
      intro n hn; induction n, hn using Nat.le_induction with
      | base => norm_num
      | succ n _ ih => rw [pow_succ]; omega
    have := this k h3; omega
  · rintro (rfl | rfl) <;> norm_num

/-- **Four.** With the lower side: there is a law of lengths at all. `D² (D+1) (D-1)² (D-2) / 144` is Ellis's number of
laws in `D` directions (run 87). Only "none in two directions" is used. -/
theorem four_ways {m D : ℕ} (hm : 2 ≤ m) (hD : D + 1 = m) (h : OneLeft m)
    (law : 0 < D ^ 2 * (D + 1) * (D - 1) ^ 2 * (D - 2)) : D = 4 := by
  rcases two_or_four hm hD h with rfl | rfl
  · simp at law
  · rfl

/-! ### The two limits of the demand (both attacks by the Ellis session, Jan 2) -/

/-- **With links alone there is no upper side.** If only a thing, or an act on two things, can be told, then for EVERY odd number
of things one is always left. -/
theorem links_left {m : ℕ} (ho : Odd m) (R : Set (Finset (Fin m))) (hR : Together R) (h2 : ∀ S ∈ R, S.card ≤ 2) :
    ∃ i, ∀ S ∈ R, B {i} S = 0 := by
  classical
  by_cases hs : ∃ j : Fin m, ({j} : Finset (Fin m)) ∈ R
  · obtain ⟨j, hj⟩ := hs; exact ⟨j, fun S hS => hR _ hj S hS⟩
  · by_contra hc; push_neg at hc
    push_neg at hs
    let F : Finset (Finset (Fin m)) := univ.filter fun S => S ∈ R ∧ S.card = 2
    have hF : ∀ S, S ∈ F ↔ S ∈ R ∧ S.card = 2 := by intro S; simp [F]
    have cov : F.biUnion id = univ := by
      ext i; simp only [mem_biUnion, id, mem_univ, iff_true]
      obtain ⟨S, hS, hb⟩ := hc i
      rw [B_thing] at hb
      have h3 : S.card = 0 ∨ S.card = 1 ∨ S.card = 2 := by have := h2 S hS; omega
      rcases h3 with h | h | h
      · rw [card_eq_zero.1 h] at hb; simp at hb
      · obtain ⟨j, rfl⟩ := card_eq_one.1 h; exact absurd hS (hs j)
      · refine ⟨S, (hF S).2 ⟨hS, h⟩, ?_⟩
        by_contra hi; rw [h, if_neg hi] at hb; exact hb (by decide)
    have dis : ∀ S ∈ F, ∀ T ∈ F, S ≠ T → Disjoint (id S) (id T) := by
      intro S hS T hT hne
      obtain ⟨rS, cS⟩ := (hF S).1 hS; obtain ⟨rT, cT⟩ := (hF T).1 hT
      have hb := hR S rS T rT
      unfold B at hb; rw [cS, cT] at hb
      have e : (((S ∩ T).card : ℕ) : ZMod 2) = 0 := by
        have : ((2 : ℕ) : ZMod 2) * ((2 : ℕ) : ZMod 2) = 0 := by decide
        rw [this, zero_add] at hb; exact hb
      have ev := (ZMod.natCast_zmod_eq_zero_iff_dvd _ _).1 e
      have le : (S ∩ T).card ≤ 2 := cS ▸ card_le_card inter_subset_left
      rw [id, id, disjoint_iff_inter_eq_empty, ← card_eq_zero]
      by_contra h0
      have h4 : (S ∩ T).card = 2 := by obtain ⟨q, hq⟩ := ev; omega
      have h5 : S ∩ T = S := eq_of_subset_of_card_le inter_subset_left (by rw [h4, cS])
      have h6 : S ∩ T = T := eq_of_subset_of_card_le inter_subset_right (by rw [h4, cT])
      exact hne (h5.symm.trans h6)
    have hm : m = F.card * 2 := by
      have := card_biUnion dis
      rw [cov, card_univ, Fintype.card_fin] at this
      exact this.trans (sum_const_nat fun S hS => ((hF S).1 hS).2)
    obtain ⟨q, hq⟩ := ho; omega

/-- **With things from outside held along, every number of things is blocked,** three and five as well. `o1` and `o2` are other to
each other and silent to the place; `p + o1` and `q + o2` are silent to each other, and each thing of the place is other to one of them. -/
theorem outside_blocks {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] {m : ℕ}
    (b : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (e : Fin m → V) (o1 o2 : V) (h1 : ∀ i j, i ≠ j → b (e i) (e j) = 1)
    (ho : b o1 o2 = 1) (s1 : ∀ i, b (e i) o1 = 0) (s2 : ∀ i, b (e i) o2 = 0) (s3 : ∀ i, b o1 (e i) = 0)
    (p q : Fin m) (hpq : p ≠ q) :
    b (e p + o1) (e q + o2) = 0 ∧ ∀ i, b (e i) (e p + o1) = 1 ∨ b (e i) (e q + o2) = 1 := by
  constructor
  · simp only [map_add, LinearMap.add_apply, h1 p q hpq, s2, s3, ho]; decide
  · intro i
    by_cases h : i = p
    · right; rw [map_add, s2, add_zero, h]; exact h1 p q hpq
    · left; rw [map_add, s1, add_zero]; exact h1 i p h

/-! ### The demand in its least form: each question about a place is carried by a thing of the place -/

/-- What the things of the place make by themselves: a thing, or an act on two (or nothing). -/
def Made {m : ℕ} (S : Finset (Fin m)) : Prop := S.card ≤ 2
instance {m : ℕ} (S : Finset (Fin m)) : Decidable (Made S) := by unfold Made; infer_instance
instance {m : ℕ} (S T : Finset (Fin m)) : Decidable (Alike S T) := by unfold Alike; infer_instance

/-- What tells two made things apart (their sum) compares like a made thing. If the two are other, the act makes it; so this asks
something only of two silent things. No sum of more things and nothing from outside enters. -/
def Carried (m : ℕ) : Prop := ∀ S T : Finset (Fin m), Made S → Made T → ∃ U, Made U ∧ Alike (symmDiff S T) U

theorem alike_four {m : ℕ} (f : Fin 4 → Fin m) (hf : Function.Injective f) (i : Fin m) :
    B {i} (symmDiff {f 0, f 1} {f 2, f 3}) = if i ∈ univ.image f then 1 else 0 := by
  have ne : ∀ a b : Fin 4, a ≠ b → f a ≠ f b := fun a b h e => h (hf e)
  have im : ∀ x, x ∈ univ.image f ↔ (x = f 0 ∨ x = f 1 ∨ x = f 2 ∨ x = f 3) := by
    intro x; rw [mem_image]
    constructor
    · rintro ⟨a, _, rfl⟩; revert a; intro a; fin_cases a <;> simp
    · rintro (h | h | h | h) <;> exact ⟨_, mem_univ _, h.symm⟩
  have e : symmDiff ({f 0, f 1} : Finset (Fin m)) {f 2, f 3} = univ.image f := by
    ext x
    rw [im]; simp only [mem_symmDiff, mem_insert, mem_singleton]
    constructor
    · rintro (⟨h | h, _⟩ | ⟨h | h, _⟩) <;> subst h <;> simp
    · intro h'
      rcases h' with h | h | h | h <;> subst h
      · left; exact ⟨Or.inl rfl, by push_neg; exact ⟨ne 0 2 (by decide), ne 0 3 (by decide)⟩⟩
      · left; exact ⟨Or.inr rfl, by push_neg; exact ⟨ne 1 2 (by decide), ne 1 3 (by decide)⟩⟩
      · right; exact ⟨Or.inl rfl, by push_neg; exact ⟨ne 2 0 (by decide), ne 2 1 (by decide)⟩⟩
      · right; exact ⟨Or.inr rfl, by push_neg; exact ⟨ne 3 0 (by decide), ne 3 1 (by decide)⟩⟩
  rw [e, B_thing, card_image_of_injective _ hf]; simp; decide

/-- With four things, or with six and more, two silent acts are enough: nothing there carries what tells them apart. -/
theorem not_carried {m : ℕ} (h4 : 4 ≤ m) (h5 : m ≠ 5) : ¬ Carried m := by
  intro h
  let f : Fin 4 → Fin m := fun a => ⟨a, by omega⟩
  have hf : Function.Injective f := by intro a b hab; simpa [f, Fin.ext_iff] using hab
  obtain ⟨U, hU, ha⟩ := h {f 0, f 1} {f 2, f 3} (card_le_two) (card_le_two)
  have key : ∀ i, (U.card : ZMod 2) + (if i ∈ U then 1 else 0) = if i ∈ univ.image f then 1 else 0 := by
    intro i; rw [← B_thing, ← alike_four f hf i]; exact (ha i).symm
  have c4 : (univ.image f).card = 4 := by rw [card_image_of_injective _ hf]; rfl
  unfold Made at hU
  have : U.card = 0 ∨ U.card = 1 ∨ U.card = 2 := by omega
  rcases this with h0 | h1 | h2
  · have := key (f 0); rw [h0, card_eq_zero.1 h0] at this; simp at this
  · have e : univ.image f = Uᶜ := by
      ext i; have := key i; rw [h1] at this; rw [mem_compl]
      have k : (1 : ZMod 2) + 1 = 0 := by decide
      by_cases p : i ∈ U <;> by_cases q : i ∈ univ.image f <;> simp only [p, q, if_true, if_false, Nat.cast_one, add_zero, k] at this <;>
        first | exact absurd this (by decide) | simp only [p, q, not_true, not_false_iff]
    rw [e, card_compl, Fintype.card_fin, h1] at c4; omega
  · have e : univ.image f = U := by
      ext i; have := key i; rw [h2] at this
      have k : ((2 : ℕ) : ZMod 2) = 0 := by decide
      by_cases p : i ∈ U <;> by_cases q : i ∈ univ.image f <;> simp only [p, q, if_true, if_false, k, zero_add] at this <;>
        first | exact absurd this (by decide) | simp only [p, q]
    rw [e, h2] at c4; omega

theorem carried_two : Carried 2 := by unfold Carried; decide
theorem carried_three : Carried 3 := by unfold Carried; decide
set_option maxRecDepth 100000 in
theorem carried_five : Carried 5 := by unfold Carried; decide +kernel

/-- **Each question is carried by a thing just for two, three and five things.** -/
theorem carried_iff {m : ℕ} (hm : 2 ≤ m) : Carried m ↔ m = 2 ∨ m = 3 ∨ m = 5 := by
  constructor
  · intro h; by_contra hc; push_neg at hc
    exact not_carried (by omega) hc.2.2 h
  · rintro (rfl | rfl | rfl)
    · exact carried_two
    · exact carried_three
    · exact carried_five

/-- **Four, from two supplied lines:** the things of the place are each two other to each other (the setting of `Carried`, named here at the
Lincoln session's request), and each question is carried. One, two or four ways; a law of lengths only with four of these. -/
theorem four_from_carried {m D : ℕ} (hm : 2 ≤ m) (hD : D + 1 = m) (h : Carried m)
    (law : 0 < D ^ 2 * (D + 1) * (D - 1) ^ 2 * (D - 2)) : D = 4 := by
  rcases (carried_iff hm).1 h with h | h | h
  · have : D = 1 := by omega
    subst this; simp at law
  · have : D = 2 := by omega
    subst this; simp at law
  · omega

/-- **The core alone does not force it.** Seven things, each two other to each other, meet F2 (nothing is other to itself, other goes
both ways, something is other to something), and there a question is carried by nothing. -/
theorem core_allows_seven : (∀ S : Finset (Fin 7), B S S = 0) ∧ (∀ S T : Finset (Fin 7), B S T = B T S) ∧
    (∀ i j : Fin 7, i ≠ j → B {i} {j} = 1) ∧ ¬ Carried 7 :=
  ⟨B_self, B_comm, fun _ _ h => B_two h, not_carried (by norm_num) (by norm_num)⟩

/-- A sum of two silent made things is the difference of two made things: an outside thing `r` before and after. -/
theorem turned {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (r s t : V) : (r + s + t) - r = s + t := by abel

end Ways
#print axioms Ways.four_ways
#print axioms Ways.links_left
#print axioms Ways.carried_iff
#print axioms Ways.core_allows_seven
#print axioms Ways.four_from_carried
#print axioms Ways.outside_blocks
#print axioms Ways.every_register
#print axioms Ways.three_or_five
#print axioms Ways.two_or_four
#print axioms Ways.nothing_beyond_five
#print axioms Ways.something_beyond
#print axioms Ways.one_or_two_cells
