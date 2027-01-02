import Mathlib
/-! # An answer is an agreement. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 94.
V: the meanings, by twos. B u v = 1: u and v are other; 0: silent. S: all that is sure at some moment. Things that are sure are silent to each other, and what two sure things make together is sure.
A thing x has an answer if x is in S. Two things a, b agree, surely, if a + b is in S. x is open if something sure is other to it: then it can not have an answer. -/
open Finset
set_option linter.unusedSectionVars false
namespace Answer
section space
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
theorem twice (v : V) : v + v = 0 := by
  have h : (2 : ZMod 2) • v = 0 := by rw [show (2 : ZMod 2) = 0 from rfl, zero_smul]
  rwa [two_smul] at h
theorem bit (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide
/-- **1. All who asked agree.** If a agrees with x and b agrees with x, then a agrees with b. Nothing about x itself is needed. -/
theorem all_agree (S : Submodule (ZMod 2) V) (x a b : V) (ha : x + a ∈ S) (hb : x + b ∈ S) : a + b ∈ S := by
  have h := S.add_mem ha hb
  rwa [show x + a + (x + b) = (x + x) + (a + b) by abel, twice, zero_add] at h
variable (S : Submodule (ZMod 2) V) (iso : ∀ u ∈ S, ∀ v ∈ S, B u v = 0)
include iso
/-- **2. What is open has no answer,** now or by any more that becomes sure beside c. -/
theorem open_has_none (c x : V) (hc : c ∈ S) (o : B c x = 1) : x ∉ S := fun hx => by
  rw [iso c hc x hx] at o; exact zero_ne_one o
/-- **3. Whoever leaves one of them out finds all just as if x had an answer.** Let a agree with x. Then a sure thing that is silent to a is silent to x. So x could have its answer, one or the other, and no such thing would differ. -/
theorem as_if_answered (x a u : V) (ha : x + a ∈ S) (hu : u ∈ S) (left : B u a = 0) : B u x = 0 := by
  have h := iso u hu _ ha
  rwa [map_add, left, add_zero] at h
/-- **4. Only one who reaches all of them can tell that none came.** A sure thing that is other to x is other to each thing that agrees with x. -/
theorem only_who_reaches_all {ι : Type*} (x c : V) (a : ι → V) (ha : ∀ i, x + a i ∈ S) (hc : c ∈ S) (o : B c x = 1) (i : ι) : B c (a i) = 1 := by
  rcases bit (B c (a i)) with h | h
  · rw [as_if_answered B S iso x (a i) c (ha i) hc h] at o; exact (zero_ne_one o).elim
  · exact h
omit iso
/-- **5. As many can share an open answer as one thing has sides.** made: what the acts make. a i: made things, silent to each other. Left: some made things, silent to each other, make it sure that all the a i agree, while one of them, a k, is open. Right: one made thing is other to all of them. Any world, any size, any number of them. -/
theorem as_many_as_sides (sym : ∀ u v, B u v = B v u) (self : ∀ v, B v v = 0) (made : Set V) (act : ∀ u ∈ made, ∀ v ∈ made, B u v = 1 → u + v ∈ made) {ι : Type*} (a : ι → V) (am : ∀ i, a i ∈ made) (sil : ∀ i j, B (a i) (a j) = 0) (k : ι) :
    (∃ C ⊆ made, (∀ u ∈ C, ∀ v ∈ C, B u v = 0) ∧ (∀ i j, a i + a j ∈ Submodule.span (ZMod 2) C) ∧ ∃ c ∈ Submodule.span (ZMod 2) C, B c (a k) = 1) ↔ ∃ c ∈ made, ∀ i, B c (a i) = 1 := by
  constructor
  · rintro ⟨C, hC, cs, agree, c, hc, o⟩
    -- one of the made things in C is other to a k
    have some : ∃ d ∈ C, B d (a k) = 1 := by
      by_contra no; push_neg at no
      have all : ∀ v ∈ Submodule.span (ZMod 2) C, B v (a k) = 0 := fun v hv => by
        refine Submodule.span_induction (p := fun v _ => B v (a k) = 0) (fun d hd => (bit _).resolve_right (no d hd)) (by simp) (fun u v _ _ hu hv => by simp [hu, hv]) (fun r v _ hv => by simp [hv]) hv
      rw [all c hc] at o; exact zero_ne_one o
    obtain ⟨d, hd, od⟩ := some
    refine ⟨d, hC hd, fun i => ?_⟩
    have z : ∀ v ∈ Submodule.span (ZMod 2) C, B d v = 0 := fun v hv => by
      refine Submodule.span_induction (p := fun v _ => B d v = 0) (fun e he => cs d hd e he) (by simp) (fun u v _ _ hu hv => by simp [hu, hv]) (fun r v _ hv => by simp [hv]) hv
    have h := z _ (agree k i)
    rw [map_add, od] at h
    rcases bit (B d (a i)) with q | q
    · rw [q, add_zero] at h; exact (one_ne_zero h).elim
    · exact q
  · rintro ⟨c, hc, o⟩
    -- c, and for each i what a i makes of what a k makes of c
    have o' : ∀ i, B (a i) c = 1 := fun i => by rw [sym]; exact o i
    refine ⟨Set.range fun i => c + a k + a i, ?_, ?_, fun i j => ?_, c, ?_, o k⟩
    · rintro _ ⟨i, rfl⟩
      exact act _ (act c hc _ (am k) (o k)) _ (am i) (by simp [o i, sil])
    · rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
      have t : (1 : ZMod 2) + 1 = 0 := rfl
      simp only [map_add, LinearMap.add_apply, self, o, o', sil, add_zero, zero_add, t]
    · have h := Submodule.add_mem _ (Submodule.subset_span (R := ZMod 2) (Set.mem_range_self (f := fun i => c + a k + a i) i)) (Submodule.subset_span (R := ZMod 2) (Set.mem_range_self (f := fun i => c + a k + a i) j))
      have e : c + a k + a i + (c + a k + a j) = a i + a j := by
        rw [show c + a k + a i + (c + a k + a j) = (c + c) + (a k + a k) + (a i + a j) by abel, twice, twice, zero_add, zero_add]
      simpa only [e] using h
    · have h := Submodule.subset_span (R := ZMod 2) (Set.mem_range_self (f := fun i => c + a k + a i) k)
      have e : c + a k + a k = c := by rw [add_assoc, twice, add_zero]
      simpa only [e] using h
end space
/-- **6. A link has two ends. So of links at most two share an open answer.** Links that are silent to each other and told apart have no point in common. One link that is other to each of them meets each of them. Then there are at most two. -/
theorem links_two {X ι : Type*} [DecidableEq X] [Fintype ι] [DecidableEq ι] (c : Finset X) (two : c.card = 2) (a : ι → Finset X) (apart : ∀ i j, i ≠ j → Disjoint (a i) (a j)) (o : ∀ i, (c ∩ a i).card = 1) : Fintype.card ι ≤ 2 := by
  have d : (univ : Finset ι).card = (univ.biUnion fun i => c ∩ a i).card := by
    rw [card_biUnion fun i _ j _ ij => (apart i j ij).mono inter_subset_right inter_subset_right, sum_congr rfl fun i _ => o i]; simp
  rw [← card_univ, d, ← two]
  exact card_le_card (biUnion_subset.2 fun i _ => inter_subset_left)
/-! ## Which one -/
/-- **7. Which one is no fact.** Words with signs. c is sure and other to x and to each a i. Go round with c: all that is sure stays as it is, sign and all, since it swaps with c. And x and every a i turn into their opposites, all at once. So nothing sure tells plus from minus. -/
theorem which_is_no_fact {G ι : Type*} [Group G] (e c x : G) (a : ι → G) (sure : Set G) (sw : ∀ s ∈ sure, c * s = s * c) (ox : c * x = e * (x * c)) (oa : ∀ i, c * a i = e * (a i * c)) : (∀ s ∈ sure, c * s * c⁻¹ = s) ∧ c * x * c⁻¹ = e * x ∧ ∀ i, c * a i * c⁻¹ = e * a i :=
  ⟨fun s hs => by rw [sw s hs, mul_inv_cancel_right], by rw [ox, mul_assoc, mul_inv_cancel_right], fun i => by rw [oa, mul_assoc, mul_inv_cancel_right]⟩
/-- **8. How often: half.** n open things, each with its own c. p: any weight on the ways the answers can go. If no such exchange changes p, all ways weigh alike. -/
theorem all_ways_alike {ι : Type*} [Fintype ι] [DecidableEq ι] (p : (ι → ZMod 2) → ℝ) (same : ∀ w i, p (w + Pi.single i 1) = p w) (one : ∑ w, p w = 1) (w : ι → ZMod 2) : p w = 1 / 2 ^ Fintype.card ι := by
  have key : ∀ (s : Finset ι) (v : ι → ZMod 2), p (v + ∑ i ∈ s, Pi.single i (w i)) = p v := fun s => by
    induction s using Finset.induction_on with
    | empty => intro v; simp
    | insert ni ih =>
      rename_i i s
      intro v; rw [sum_insert ni, ← add_assoc, ih]
      rcases bit (w i) with h | h
      · rw [h, Pi.single_zero, add_zero]
      · rw [h, same]
  have all : ∀ v, p v = p 0 := fun v => by
    have key' : ∀ (s : Finset ι) (u : ι → ZMod 2), p (u + ∑ i ∈ s, Pi.single i (v i)) = p u := fun s => by
      induction s using Finset.induction_on with
      | empty => intro u; simp
      | insert ni ih =>
        rename_i i s
        intro u; rw [sum_insert ni, ← add_assoc, ih]
        rcases bit (v i) with h | h
        · rw [h, Pi.single_zero, add_zero]
        · rw [h, same]
    have h := key' univ 0
    rwa [zero_add, Finset.univ_sum_single] at h
  rw [sum_congr rfl fun v _ => all v, sum_const, card_univ, nsmul_eq_mul] at one
  rw [all w]
  have c : Fintype.card (ι → ZMod 2) = 2 ^ Fintype.card ι := by simp [ZMod.card]
  rw [c] at one; push_cast at one
  field_simp; linarith
/-! ## Records. What acts make from a start, and who can share -/
section record
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- what the acts make from the start things m -/
inductive Made {S : Type*} (m : S → V) : V → Prop
  | start (s : S) : Made m (m s)
  | act (u v : V) : Made m u → Made m v → B u v = 1 → Made m (u + v)
/-- **Shared:** some made things, silent to each other, make it sure that all the a i agree, while a k is open. -/
def Shared {S ι : Type*} (m : S → V) (a : ι → V) (k : ι) : Prop :=
  ∃ C : Set V, (∀ c ∈ C, Made B m c) ∧ (∀ u ∈ C, ∀ v ∈ C, B u v = 0) ∧ (∀ i j, a i + a j ∈ Submodule.span (ZMod 2) C) ∧ ∃ c ∈ Submodule.span (ZMod 2) C, B c (a k) = 1
theorem shared_iff (sym : ∀ u v, B u v = B v u) (self : ∀ v, B v v = 0) {S ι : Type*} (m : S → V) (a : ι → V) (am : ∀ i, Made B m (a i)) (sil : ∀ i j, B (a i) (a j) = 0) (k : ι) : Shared B m a k ↔ ∃ c, Made B m c ∧ ∀ i, B c (a i) = 1 :=
  as_many_as_sides B sym self {v | Made B m v} (fun u hu v hv h => Made.act u v hu hv h) a am sil k
/-- those who share are all other to one made thing; nothing is asked of B here -/
theorem sharers_meet_one {S ι : Type*} (m : S → V) (a : ι → V) (k : ι) (h : Shared B m a k) : ∃ c, Made B m c ∧ ∀ i, B c (a i) = 1 := by
  obtain ⟨C, hC, cs, agree, c, hc, o⟩ := h
  have some : ∃ d ∈ C, B d (a k) = 1 := by
    by_contra no; push_neg at no
    have all : ∀ v ∈ Submodule.span (ZMod 2) C, B v (a k) = 0 := fun v hv => by
      refine Submodule.span_induction (p := fun v _ => B v (a k) = 0) (fun d hd => (bit _).resolve_right (no d hd)) (by simp) (fun u v _ _ hu hv => by simp [hu, hv]) (fun r v _ hv => by simp [hv]) hv
    rw [all c hc] at o; exact zero_ne_one o
  obtain ⟨d, hd, od⟩ := some
  refine ⟨d, hC d hd, fun i => ?_⟩
  have z : ∀ v ∈ Submodule.span (ZMod 2) C, B d v = 0 := fun v hv => by
    refine Submodule.span_induction (p := fun v _ => B d v = 0) (fun e he => cs d hd e he) (by simp) (fun u v _ _ hu hv => by simp [hu, hv]) (fun r v _ hv => by simp [hv]) hv
  have h := z _ (agree k i)
  rw [map_add, od] at h
  rcases bit (B d (a i)) with q | q
  · rw [q, add_zero] at h; exact (one_ne_zero h).elim
  · exact q
/-- **9. A record that can be read and is still there needs a thing with three sides.** x was open. r is a record of it. Somebody, d, has read it. All three are there, silent to each other, and agree. Then one made thing is other to all three. -/
theorem a_record_needs_three_sides (sym : ∀ u v, B u v = B v u) (self : ∀ v, B v v = 0) {S : Type*} (m : S → V) (x r d : V) (hx : Made B m x) (hr : Made B m r) (hd : Made B m d) (xr : B x r = 0) (xd : B x d = 0) (rd : B r d = 0) (h : Shared B m ![x, r, d] 0) : ∃ c, Made B m c ∧ B c x = 1 ∧ B c r = 1 ∧ B c d = 1 := by
  obtain ⟨c, hc, o⟩ := (shared_iff B sym self m ![x, r, d] (by intro i; fin_cases i <;> assumption) (by intro i j; fin_cases i <;> fin_cases j <;> simp [self, xr, xd, rd, sym r x, sym d x, sym d r]) 0).1 h
  exact ⟨c, hc, o 0, o 1, o 2⟩
/-- **10. Any number of readers needs a start without end.** Let n things share, silent to each other, and let each be told alone: t i is other to a i and to no other of them. Then there are at least 2 n start things. -/
theorem needs_room {S ι : Type*} [Fintype S] [Fintype ι] [DecidableEq ι] (m : S → V) (all : ⊤ ≤ Submodule.span (ZMod 2) (Set.range m)) (a t : ι → V) (sil : ∀ i j, B (a i) (a j) = 0) (alone : ∀ i j, B (t i) (a j) = if i = j then 1 else 0) : 2 * Fintype.card ι ≤ Fintype.card S := by
  have li : LinearIndependent (ZMod 2) (Sum.elim a t) := by
    rw [Fintype.linearIndependent_iff]
    intro g h
    rw [Fintype.sum_sum_type] at h
    simp only [Sum.elim_inl, Sum.elim_inr] at h
    have ht : ∀ j, g (Sum.inr j) = 0 := fun j => by
      have := congrArg (fun v => B v (a j)) h
      simpa [map_add, map_sum, LinearMap.add_apply, LinearMap.sum_apply, sil, alone] using this
    have ha : ∀ j, g (Sum.inl j) = 0 := fun j => by
      have h' : ∑ i, g (Sum.inl i) • a i = 0 := by simpa [ht] using h
      have := congrArg (fun v => B (t j) v) h'
      simpa [map_sum, alone] using this
    rintro (j | j); exacts [ha j, ht j]
  classical
  haveI : Module.Finite (ZMod 2) V := ⟨⟨univ.image m, by rw [coe_image, coe_univ, Set.image_univ]; exact top_le_iff.1 all⟩⟩
  have h1 := li.fintype_card_le_finrank
  have h2 : Module.finrank (ZMod 2) V ≤ Fintype.card S := by
    have e : Submodule.span (ZMod 2) (Set.range m) = ⊤ := top_le_iff.1 all
    have := finrank_range_le_card (R := ZMod 2) m
    rwa [Set.finrank, e, finrank_top] at this
  rw [Fintype.card_sum] at h1; omega
/-- told apart is enough: if no sum of some of the a i is silent to everything, each can be told alone -/
theorem told_alone {ι : Type*} [Fintype ι] [DecidableEq ι] (a : ι → V) (indep : ∀ w : ι → ZMod 2, (∀ v, ∑ i, B v (a i) * w i = 0) → w = 0) : ∃ t : ι → V, ∀ i j, B (t i) (a j) = if i = j then 1 else 0 := by
  let φ : V →ₗ[ZMod 2] (ι → ZMod 2) := LinearMap.pi fun i => B.flip (a i)
  have onto : LinearMap.range φ = ⊤ := by
    by_contra no
    obtain ⟨f, f0, hf⟩ := Submodule.exists_le_ker_of_lt_top _ (lt_top_iff_ne_top.2 no)
    have ev : ∀ g : ι → ZMod 2, f g = ∑ i, g i * f (Pi.single i 1) := fun g => by
      conv_lhs => rw [← Finset.univ_sum_single g]
      rw [map_sum]; refine sum_congr rfl fun i _ => ?_
      rw [show (Pi.single i (g i) : ι → ZMod 2) = g i • Pi.single i 1 by rw [← Pi.single_smul, smul_eq_mul, mul_one], map_smul, smul_eq_mul]
    have w0 := indep (fun i => f (Pi.single i 1)) fun v => by
      have : f (φ v) = 0 := hf ⟨v, rfl⟩
      rwa [ev] at this
    exact f0 (LinearMap.ext fun g => by rw [ev]; simp [fun i => congrFun w0 i])
  choose t ht using fun i => LinearMap.range_eq_top.1 onto (Pi.single i 1)
  exact ⟨t, fun i j => by have := congrFun (ht i) j; rw [Pi.single_apply] at this; simpa [φ, eq_comm] using this⟩
/-- **13. The least start for a record has six things:** two for each one who shares. Three made things are silent to each other and told apart by something, and one made thing c is other to all three. Then there are at least six start things. (Six are enough: a row of five and a sixth at its middle.) -/
theorem six {S : Type*} [Fintype S] (m : S → V) (all : ⊤ ≤ Submodule.span (ZMod 2) (Set.range m)) (a : Fin 3 → V) (c : V) (sil : ∀ i j, B (a i) (a j) = 0) (o : ∀ i, B c (a i) = 1) (apart : ∀ i j, i ≠ j → ∃ v, B v (a i) ≠ B v (a j)) : 6 ≤ Fintype.card S := by
  obtain ⟨t, ht⟩ := told_alone B a fun w h => by
    have hc := h c
    simp only [Fin.sum_univ_three, o, one_mul] at hc
    have pair : ∀ i j, i ≠ j → ¬ (∀ v, B v (a i) + B v (a j) = 0) := fun i j ij z => by
      obtain ⟨v, hv⟩ := apart i j ij
      rcases bit (B v (a i)) with p | p <;> rcases bit (B v (a j)) with q | q
      · exact hv (p.trans q.symm)
      · have := z v; rw [p, q] at this; simp at this
      · have := z v; rw [p, q] at this; simp at this
      · exact hv (p.trans q.symm)
    have h' : ∀ v, B v (a 0) * w 0 + B v (a 1) * w 1 + B v (a 2) * w 2 = 0 := fun v => by have := h v; rwa [Fin.sum_univ_three] at this
    rcases bit (w 0) with p | p <;> rcases bit (w 1) with q | q <;> rcases bit (w 2) with r | r
    · ext i; fin_cases i <;> assumption
    · rw [p, q, r] at hc; simp at hc
    · rw [p, q, r] at hc; simp at hc
    · exact (pair 1 2 (by decide) fun v => by simpa [p, q, r] using h' v).elim
    · rw [p, q, r] at hc; simp at hc
    · exact (pair 0 2 (by decide) fun v => by simpa [p, q, r] using h' v).elim
    · exact (pair 0 1 (by decide) fun v => by simpa [p, q, r] using h' v).elim
    · rw [p, q, r] at hc; exact absurd hc (by decide)
  have := needs_room B m all a t sil ht
  simpa using this
/-- next to each other, in a net of places with two directions -/
def near (p q : ℤ × ℤ) : Prop := (p.1 = q.1 ∧ (p.2 = q.2 + 1 ∨ q.2 = p.2 + 1)) ∨ (p.2 = q.2 ∧ (p.1 = q.1 + 1 ∨ q.1 = p.1 + 1))
/-- **11. Two directions are enough for any number.** Start: places, each other to the next ones and to no more. Take a row of places, and every second place beside that row. The row is one made thing, and it is other to each of them. So all of them can share an open answer, however many they are. -/
theorem any_number (sym : ∀ u v, B u v = B v u) (self : ∀ v, B v v = 0) (m : ℤ × ℤ → V) (next : ∀ p q, near p q → B (m p) (m q) = 1) (far : ∀ p q, ¬ near p q → B (m p) (m q) = 0) (n : ℕ) (k : Fin (n + 1)) : Shared B m (fun i : Fin (n + 1) => m (2 * (i : ℤ), 1)) k := by
  have row : ∀ L : ℕ, Made B m (∑ i ∈ range (L + 1), m ((i : ℤ), 0)) := fun L => by
    induction L with
    | zero => simpa using Made.start (B := B) (m := m) ((0 : ℤ), (0 : ℤ))
    | succ L ih =>
      rw [sum_range_succ]
      refine Made.act _ _ ih (Made.start _) ?_
      rw [map_sum, LinearMap.sum_apply, sum_eq_single_of_mem L (self_mem_range_succ L) fun i hi ne => far _ _ ?_]
      · exact next _ _ (Or.inr ⟨rfl, Or.inr (by push_cast; ring)⟩)
      · have := mem_range.1 hi
        rintro (⟨e, _⟩ | ⟨_, e | e⟩) <;> · push_cast at e; omega
  refine (shared_iff B sym self m _ (fun i => Made.start _) (fun i j => ?_) k).2 ⟨_, row (2 * n), fun j => ?_⟩
  · by_cases e : i = j
    · rw [e]; exact self _
    · refine far _ _ ?_
      rintro (⟨_, e' | e'⟩ | ⟨_, e' | e'⟩) <;> · simp only at e'; omega
  · have hj := j.2
    rw [map_sum, LinearMap.sum_apply, sum_eq_single_of_mem (2 * (j : ℕ)) (mem_range.2 (by omega)) fun i _ ne => far _ _ ?_]
    · exact next _ _ (Or.inl ⟨by push_cast; ring, Or.inr (by norm_num)⟩)
    · rintro (⟨e, _⟩ | ⟨e, _⟩)
      · simp only at e; omega
      · simp only at e; omega
end record
/-! ## A world of links -/
section links
variable {X : Type*} [Fintype X] [DecidableEq X]
/-- a set of points, as a meaning; two sets are other when they have an odd number of points in common -/
def word (l : Finset X) : X → ZMod 2 := fun p => if p ∈ l then 1 else 0
def meet : (X → ZMod 2) →ₗ[ZMod 2] (X → ZMod 2) →ₗ[ZMod 2] ZMod 2 := LinearMap.mk₂ (ZMod 2) (fun u v => ∑ p, u p * v p) (fun _ _ _ => by simp [add_mul, sum_add_distrib]) (fun _ _ _ => by simp [mul_sum, mul_assoc]) (fun _ _ _ => by simp [mul_add, sum_add_distrib]) (fun _ _ _ => by simp [mul_sum, mul_left_comm])
theorem meet_word (l k : Finset X) : meet (word l) (word k) = ((l ∩ k).card : ZMod 2) := by
  rw [inter_comm]; simp [meet, word, LinearMap.mk₂_apply, ← ite_and, ← mem_inter, sum_ite_mem]
theorem odd_one (n : ℕ) (le : n ≤ 2) (h : (n : ZMod 2) = 1) : n = 1 := by
  interval_cases n
  · simp at h
  · rfl
  · exact absurd h (by decide)
/-- what is made of links is a link -/
theorem made_link {S : Type*} (μ : S → Finset X) (two : ∀ s, (μ s).card = 2) (v : X → ZMod 2) (h : Made meet (fun s => word (μ s)) v) : ∃ l : Finset X, l.card = 2 ∧ v = word l := by
  induction h with
  | start s => exact ⟨μ s, two s, rfl⟩
  | act u v _ _ o ihu ihv =>
    obtain ⟨l, hl, rfl⟩ := ihu; obtain ⟨k, hk, rfl⟩ := ihv
    rw [meet_word] at o
    have c := odd_one _ ((card_le_card inter_subset_left).trans hl.le) o
    refine ⟨symmDiff l k, ?_, ?_⟩
    · have a := card_sdiff_add_card_inter l k; have b := card_sdiff_add_card_inter k l
      rw [inter_comm k l] at b
      rw [symmDiff_def, sup_eq_union, card_union_of_disjoint disjoint_sdiff_sdiff]; omega
    · ext p; by_cases hp : p ∈ l <;> by_cases hq : p ∈ k <;> simp [word, mem_symmDiff, hp, hq]; rfl
/-- **12. In a world of links no record can be read and still be there.** Start: any links, as many as you like. Make what you like. Three made things, silent to each other, no two the same, never share an open answer. -/
theorem links_keep_no_record {S : Type*} (μ : S → Finset X) (two : ∀ s, (μ s).card = 2) (a : Fin 3 → X → ZMod 2) (am : ∀ i, Made meet (fun s => word (μ s)) (a i)) (ne : ∀ i j, i ≠ j → a i ≠ a j) (sil : ∀ i j, i ≠ j → meet (a i) (a j) = 0) (k : Fin 3) : ¬ Shared meet (fun s => word (μ s)) a k := fun h => by
  obtain ⟨c, hc, o⟩ := sharers_meet_one meet (fun s => word (μ s)) a k h
  obtain ⟨l, hl, rfl⟩ := made_link μ two c hc
  choose e he using fun i => made_link μ two (a i) (am i)
  have one : ∀ i, (l ∩ e i).card = 1 := fun i => by
    have := o i; rw [(he i).2, meet_word] at this
    exact odd_one _ ((card_le_card inter_subset_left).trans hl.le) this
  have apart : ∀ i j, i ≠ j → Disjoint (e i) (e j) := fun i j ij => by
    have z := sil i j ij; rw [(he i).2, (he j).2, meet_word] at z
    have le : (e i ∩ e j).card ≤ 2 := (card_le_card inter_subset_left).trans (he i).1.le
    have cases : (e i ∩ e j).card = 0 ∨ (e i ∩ e j).card = 2 := by
      interval_cases h : (e i ∩ e j).card
      · exact .inl rfl
      · simp at z
      · exact .inr rfl
    rcases cases with q | q
    · exact disjoint_iff_inter_eq_empty.2 (card_eq_zero.1 q)
    · exfalso; refine ne i j ij ?_
      have e1 : e i ∩ e j = e i := eq_of_subset_of_card_le inter_subset_left (by rw [q, (he i).1])
      have e2 : e i ∩ e j = e j := eq_of_subset_of_card_le inter_subset_right (by rw [q, (he j).1])
      rw [(he i).2, (he j).2, ← e1, e2]
  have := links_two l hl e apart one
  simp at this
end links
end Answer
#print axioms Answer.all_agree
#print axioms Answer.open_has_none
#print axioms Answer.as_if_answered
#print axioms Answer.only_who_reaches_all
#print axioms Answer.as_many_as_sides
#print axioms Answer.links_two
#print axioms Answer.which_is_no_fact
#print axioms Answer.all_ways_alike
#print axioms Answer.a_record_needs_three_sides
#print axioms Answer.needs_room
#print axioms Answer.any_number
#print axioms Answer.links_keep_no_record
#print axioms Answer.told_alone
#print axioms Answer.six
