import Mathlib
/-! # Is the start made of links? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Jan 2, 2027. Ellis session, run 90.
A start of links: each start thing joins two points, and two are other if they have just one point in common. -/
open Finset
set_option linter.unusedSectionVars false
namespace Start
inductive Thing (S : Type*) | start (s : S) | made (u v : Thing S)
/-! ## Pairs of points -/
section pairs
variable {X : Type*} [DecidableEq X]
def other (x y : Finset X) : Prop := (x ∩ y).card = 1
instance (x y : Finset X) : Decidable (other x y) := by unfold other; infer_instance
theorem act_pair (x y : Finset X) (hx : x.card = 2) (hy : y.card = 2) (o : other x y) : (symmDiff x y).card = 2 := by
  have a := card_sdiff_add_card_inter x y; have b := card_sdiff_add_card_inter y x
  rw [inter_comm] at b; unfold other at o
  rw [symmDiff_def, sup_eq_union, card_union_of_disjoint disjoint_sdiff_sdiff]; omega
/-- **1. A link has two ends.** If three links are all other to one link and silent to each other, two of them are the same link. -/
theorem two_sides (x a b c : Finset X) (hx : x.card = 2) (ha : a.card = 2) (hb : b.card = 2) (hc : c.card = 2) (xa : other x a) (xb : other x b) (xc : other x c) (ab : ¬ other a b) (ac : ¬ other a c) (bc : ¬ other b c) : a = b ∨ a = c ∨ b = c := by
  have same : ∀ u v : Finset X, u.card = 2 → v.card = 2 → ¬ other u v → (∃ p, p ∈ u ∧ p ∈ v) → u = v := fun u v hu hv n ⟨p, pu, pv⟩ => by
    have pos : 0 < (u ∩ v).card := card_pos.2 ⟨p, mem_inter.2 ⟨pu, pv⟩⟩
    have two : 2 ≤ (u ∩ v).card := by unfold other at n; omega
    have e1 : u ∩ v = u := eq_of_subset_of_card_le inter_subset_left (by omega)
    have e2 : u ∩ v = v := eq_of_subset_of_card_le inter_subset_right (by omega)
    rw [← e1, e2]
  obtain ⟨p, hp⟩ := card_eq_one.1 xa; obtain ⟨q, hq⟩ := card_eq_one.1 xb; obtain ⟨r, hr⟩ := card_eq_one.1 xc
  have mp := mem_inter.1 (hp ▸ mem_singleton_self p : p ∈ x ∩ a)
  have mq := mem_inter.1 (hq ▸ mem_singleton_self q : q ∈ x ∩ b)
  have mr := mem_inter.1 (hr ▸ mem_singleton_self r : r ∈ x ∩ c)
  by_cases pq : p = q
  · exact .inl (same a b ha hb ab ⟨p, mp.2, pq ▸ mq.2⟩)
  by_cases pr : p = r
  · exact .inr (.inl (same a c ha hc ac ⟨p, mp.2, pr ▸ mr.2⟩))
  by_cases qr : q = r
  · exact .inr (.inr (same b c hb hc bc ⟨q, mq.2, qr ▸ mr.2⟩))
  · exfalso
    have s : ({p, q, r} : Finset X) ⊆ x := by intro z hz; simp only [mem_insert, mem_singleton] at hz; rcases hz with h | h | h <;> subst h <;> [exact mp.1; exact mq.1; exact mr.1]
    have := card_le_card s; rw [card_eq_three.2 ⟨p, q, r, pq, pr, qr, rfl⟩] at this; omega
/-- what is made of links -/
def link {S : Type*} (μ : S → Finset X) : Thing S → Finset X | .start s => μ s | .made u v => if other (link μ u) (link μ v) then symmDiff (link μ u) (link μ v) else link μ u
/-- **2. What is made of links is a link,** by any acts in any order, for ever. -/
theorem always_links {S : Type*} (μ : S → Finset X) (h : ∀ s, (μ s).card = 2) (t : Thing S) : (link μ t).card = 2 := by
  induction t with
  | start s => exact h s
  | made u v hu hv => simp only [link]; split_ifs with o; exacts [act_pair _ _ hu hv o, hu]
end pairs
/-! ## Any start that compares like links -/
section any
variable {S V X : Type*} [AddCommGroup V] [Module (ZMod 2) V] [DecidableEq X] [Fintype X] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V)
def mean : Thing S → V | .start s => m s | .made u v => mean u + B (mean v) (mean u) • mean v
/-- a set of points as a word, and how many points two have in common, by twos -/
def word (x : Finset X) : X → ZMod 2 := fun p => if p ∈ x then 1 else 0
def common : (X → ZMod 2) →ₗ[ZMod 2] (X → ZMod 2) →ₗ[ZMod 2] ZMod 2 := LinearMap.mk₂ _ (fun v w => ∑ p, v p * w p) (fun a b c => by simp [add_mul, sum_add_distrib]) (fun r a b => by simp [mul_sum, mul_assoc]) (fun a b c => by simp [mul_add, sum_add_distrib]) (fun r a b => by simp only [Pi.smul_apply, smul_eq_mul, mul_sum]; exact sum_congr rfl fun p _ => by ring)
theorem common_word (x y : Finset X) : common (word x) (word y) = ((x ∩ y).card : ZMod 2) := by
  have e : ∀ p, word x p * word y p = if p ∈ x ∩ y then 1 else 0 := fun p => by
    simp only [word, mem_inter]; by_cases a : p ∈ x <;> by_cases b : p ∈ y <;> simp [a, b]
  simp only [common, LinearMap.mk₂_apply, e]; rw [sum_ite_mem, univ_inter]; simp
theorem word_act (x y : Finset X) : word (symmDiff x y) = word x + word y := by
  ext p; simp only [word, Pi.add_apply, mem_symmDiff]
  by_cases a : p ∈ x <;> by_cases b : p ∈ y <;> simp [a, b]; rfl
/-- **3. If the start things compare like links, all that is made compares like links.** -/
theorem like_links (μ : S → Finset X) (h : ∀ s, (μ s).card = 2) (like : ∀ s t, B (m s) (m t) = common (word (μ s)) (word (μ t))) (s t : Thing S) : B (mean B m s) (mean B m t) = common (word (link μ s)) (word (link μ t)) := by
  -- a linear way from words of start things to both sides
  let F : (S →₀ ZMod 2) →ₗ[ZMod 2] V := Finsupp.linearCombination _ m
  let G : (S →₀ ZMod 2) →ₗ[ZMod 2] (X → ZMod 2) := Finsupp.linearCombination _ fun s => word (μ s)
  have fg : ∀ a b, B (F a) (F b) = common (G a) (G b) := fun a b => by
    have : (B.comp F).compl₂ F = ((common (X := X)).comp G).compl₂ G := by
      ext s t; simpa [F, G] using like s t
    simpa using LinearMap.congr_fun (LinearMap.congr_fun this a) b
  have ex : ∀ t : Thing S, ∃ c, mean B m t = F c ∧ word (link μ t) = G c := fun t => by
    induction t with
    | start s => exact ⟨Finsupp.single s 1, by simp [mean, F], by simp [link, G]⟩
    | made u v hu hv =>
      obtain ⟨a, ma, wa⟩ := hu; obtain ⟨b, mb, wb⟩ := hv
      have cu := always_links μ h u; have cv := always_links μ h v
      have e : B (mean B m v) (mean B m u) = ((link μ u ∩ link μ v).card : ZMod 2) := by rw [ma, mb, fg, ← wa, ← wb, common_word, inter_comm]
      refine ⟨a + B (mean B m v) (mean B m u) • b, by simp only [mean, map_add, map_smul, ma, mb], ?_⟩
      simp only [link, map_add, map_smul, ← wa, ← wb]; rw [e]
      have le := card_le_card (inter_subset_left : link μ u ∩ link μ v ⊆ link μ u)
      split_ifs with o
      · unfold other at o; rw [word_act, o]; simp
      · have : (link μ u ∩ link μ v).card = 0 ∨ (link μ u ∩ link μ v).card = 2 := by unfold other at o; omega
        rcases this with z | z <;> rw [z] <;> simp [show (2 : ZMod 2) = 0 from rfl]
  obtain ⟨a, ma, wa⟩ := ex s; obtain ⟨b, mb, wb⟩ := ex t
  rw [ma, mb, wa, wb, fg]
/-- **4. So such a start never joins three sides.** Whatever is made: if three things are all other to one and silent to each other, then two of them compare alike with everything. -/
theorem never_three (μ : S → Finset X) (h : ∀ s, (μ s).card = 2) (like : ∀ s t, B (m s) (m t) = common (word (μ s)) (word (μ t))) (x a b c : Thing S) (xa : B (mean B m x) (mean B m a) = 1) (xb : B (mean B m x) (mean B m b) = 1) (xc : B (mean B m x) (mean B m c) = 1) (ab : B (mean B m a) (mean B m b) = 0) (ac : B (mean B m a) (mean B m c) = 0) (bc : B (mean B m b) (mean B m c) = 0) : (∀ t, B (mean B m a) (mean B m t) = B (mean B m b) (mean B m t)) ∨ (∀ t, B (mean B m a) (mean B m t) = B (mean B m c) (mean B m t)) ∨ (∀ t, B (mean B m b) (mean B m t) = B (mean B m c) (mean B m t)) := by
  have L := like_links B m μ h like; have C := always_links μ h
  have one : ∀ u v, B (mean B m u) (mean B m v) = 1 → other (link μ u) (link μ v) := fun u v e => by
    rw [L, common_word] at e; have le := card_le_card (inter_subset_left : link μ u ∩ link μ v ⊆ link μ u); have := C u
    have : (link μ u ∩ link μ v).card = 0 ∨ (link μ u ∩ link μ v).card = 1 ∨ (link μ u ∩ link μ v).card = 2 := by omega
    rcases this with z | z | z
    · rw [z] at e; simp at e
    · exact z
    · rw [z] at e; exact absurd e (by decide)
  have zero : ∀ u v, B (mean B m u) (mean B m v) = 0 → ¬ other (link μ u) (link μ v) := fun u v e o => by rw [L, common_word] at e; unfold other at o; rw [o] at e; simp at e
  have eq : ∀ u v, link μ u = link μ v → ∀ t, B (mean B m u) (mean B m t) = B (mean B m v) (mean B m t) := fun u v e t => by rw [L, L, e]
  rcases two_sides _ _ _ _ (C x) (C a) (C b) (C c) (one _ _ xa) (one _ _ xb) (one _ _ xc) (zero _ _ ab) (zero _ _ ac) (zero _ _ bc) with e | e | e
  · exact .inl (eq _ _ e)
  · exact .inr (.inl (eq _ _ e))
  · exact .inr (.inr (eq _ _ e))
end any
/-! ## A start that singles out nothing -/
/-- **5.** Let who is other to whom be the same under every exchange of the start things. Then either all are silent, or all are other to each other. -/
theorem all_or_none {S : Type*} [DecidableEq S] (R : S → S → Prop) (free : ∀ (σ : Equiv.Perm S) i j, R (σ i) (σ j) ↔ R i j) (i j : S) (ij : i ≠ j) (r : R i j) (k l : S) (kl : k ≠ l) : R k l := by
  let σ := Equiv.swap (Equiv.swap i k j) l * Equiv.swap i k
  have h1 : σ i = k := by
    have a : k ≠ Equiv.swap i k j := fun e => ij ((Equiv.swap i k).injective (by rw [← e, Equiv.swap_apply_left]))
    simp only [σ, Equiv.Perm.mul_apply, Equiv.swap_apply_left]; exact Equiv.swap_apply_of_ne_of_ne a kl
  have h2 : σ j = l := by simp only [σ, Equiv.Perm.mul_apply, Equiv.swap_apply_left]
  rw [← h1, ← h2]; exact (free σ i j).2 r
/-- **5b. Less is enough: that no pair is singled out.** Let some exchanges keep who is other to whom, and let them carry each pair into each other pair, one way round or the other. Then again all are silent or all are other. (That they carry each thing into each other thing would not do: a closed grid of places has that.) -/
theorem pairs_alike {S : Type*} (R : S → S → Prop) (sym : ∀ i j, R i j → R j i) (G : Set (Equiv.Perm S)) (keep : ∀ σ ∈ G, ∀ i j, R i j → R (σ i) (σ j)) (alike : ∀ i j k l, i ≠ j → k ≠ l → ∃ σ ∈ G, (σ i = k ∧ σ j = l) ∨ (σ i = l ∧ σ j = k)) (i j : S) (ij : i ≠ j) (r : R i j) (k l : S) (kl : k ≠ l) : R k l := by
  obtain ⟨σ, hσ, ⟨a, b⟩ | ⟨a, b⟩⟩ := alike i j k l ij kl
  · have := keep σ hσ i j r; rwa [a, b] at this
  · have := keep σ hσ i j r; rw [a, b] at this; exact sym _ _ this
/-- **6. And "all other to each other" is a start of links:** links that all begin at one point. -/
theorem star {S : Type*} [DecidableEq S] (i j : S) : (({none, some i} : Finset (Option S)) ∩ {none, some j}).card = if i = j then 2 else 1 := by
  split_ifs with h
  · subst h; rw [inter_self]; rfl
  · have : ({none, some i} : Finset (Option S)) ∩ {none, some j} = {none} := by
      ext p; simp only [mem_inter, mem_insert, mem_singleton]; constructor
      · rintro ⟨a | a, b | b⟩ <;> first | exact a | exact b | (subst a; simp at b; exact absurd b h)
      · intro a; exact ⟨.inl a, .inl a⟩
    rw [this]; rfl
/-- **7. So a start that singles out nothing never joins three sides.** -/
theorem nothing_singled_out {S V : Type*} [Fintype S] [DecidableEq S] [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (self : ∀ v, B v v = 0) (m : S → V) (free : ∀ (σ : Equiv.Perm S) i j, B (m (σ i)) (m (σ j)) = 1 ↔ B (m i) (m j) = 1) (i j : S) (r : B (m i) (m j) = 1) (x a b c : Thing S) (xa : B (mean B m x) (mean B m a) = 1) (xb : B (mean B m x) (mean B m b) = 1) (xc : B (mean B m x) (mean B m c) = 1) (ab : B (mean B m a) (mean B m b) = 0) (ac : B (mean B m a) (mean B m c) = 0) (bc : B (mean B m b) (mean B m c) = 0) : (∀ t, B (mean B m a) (mean B m t) = B (mean B m b) (mean B m t)) ∨ (∀ t, B (mean B m a) (mean B m t) = B (mean B m c) (mean B m t)) ∨ (∀ t, B (mean B m b) (mean B m t) = B (mean B m c) (mean B m t)) := by
  have ij : i ≠ j := fun e => by subst e; rw [self] at r; exact zero_ne_one r
  have all := all_or_none (fun i j => B (m i) (m j) = 1) free i j ij r
  refine never_three B m (fun s => ({none, some s} : Finset (Option S))) (fun s => rfl) (fun s t => ?_) x a b c xa xb xc ab ac bc
  rw [common_word, star]; split_ifs with h
  · subst h; rw [self]; rfl
  · rw [all s t h]; simp
/-! ## A start of places -/
/-- next to each other in a grid of two directions and k more -/
def near {k : ℕ} (p q : ℤ × ℤ × (Fin k → ℤ)) : Prop := (p.1 - q.1).natAbs + (p.2.1 - q.2.1).natAbs + ∑ i, (p.2.2 i - q.2.2 i).natAbs = 1
/-- **8. A start of places in two or more directions joins three sides at every place.** East, west and north of a place are all other to it, silent to each other, and the places two steps east and two steps west tell them apart. -/
theorem places_join_three {k : ℕ} : let o : Fin k → ℤ := 0; let c : ℤ × ℤ × (Fin k → ℤ) := (0, 0, o); let e := ((1 : ℤ), (0 : ℤ), o); let w := ((-1 : ℤ), (0 : ℤ), o); let n := ((0 : ℤ), (1 : ℤ), o); near c e ∧ near c w ∧ near c n ∧ ¬ near e w ∧ ¬ near e n ∧ ¬ near w n ∧ (near (2, 0, o) e ∧ ¬ near (2, 0, o) w ∧ ¬ near (2, 0, o) n) ∧ (near (-2, 0, o) w ∧ ¬ near (-2, 0, o) n) := by
  simp [near]
end Start
#print axioms Start.two_sides
#print axioms Start.always_links
#print axioms Start.like_links
#print axioms Start.never_three
#print axioms Start.all_or_none
#print axioms Start.pairs_alike
#print axioms Start.nothing_singled_out
#print axioms Start.places_join_three
