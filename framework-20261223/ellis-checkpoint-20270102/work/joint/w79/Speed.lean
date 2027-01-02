import Mathlib
/-! # How far a making can reach. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
V = the profiles, B = the comparison. S = the start items, m s = the meaning of s. Two start items are linked when they are other. Any start, any number of planes, no lists of cases. -/
open Finset
namespace Speed
variable {S V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V)
/-- a derivation (F13): a start item, or a firing of two derivations -/
inductive D (S : Type*) | item : S → D S | fire : D S → D S → D S
deriving DecidableEq
variable {B m}
def mean (m : S → V) : D S → V | .item s => m s | .fire u v => mean m u + mean m v
/-- it can be made: every firing in it is of two that are other -/
def Made (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) : D S → Prop | .item _ => True | .fire u v => Made B m u ∧ Made B m v ∧ B (mean m u) (mean m v) = 1
/-- s is one of the start items that it is made from -/
def From (s : S) : D S → Prop | .item t => s = t | .fire u v => From s u ∨ From s v
def depth : D S → ℕ | .item _ => 0 | .fire u v => max (depth u) (depth v) + 1
theorem two_other (z : ZMod 2) (h : z ≠ 0) : z = 1 := by revert h; revert z; decide
/-- **1. Two makings are other only by a link:** some start item of the one is other to some start item of the other -/
theorem link (u v : D S) (h : B (mean m u) (mean m v) = 1) : ∃ s t, From s u ∧ From t v ∧ B (m s) (m t) = 1 := by
  by_contra k; push_neg at k
  have z : ∀ s t, From s u → From t v → B (m s) (m t) = 0 := fun s t hs ht => by
    by_contra c; exact k s t hs ht (two_other _ c)
  have one : ∀ (v : D S) (x : V), (∀ t, From t v → B x (m t) = 0) → B x (mean m v) = 0 := by
    intro v; induction v with
    | item t => intro x hx; exact hx t rfl
    | fire a b ia ib => intro x hx; simp only [mean, map_add]; rw [ia x fun t ht => hx t (Or.inl ht), ib x fun t ht => hx t (Or.inr ht), add_zero]
  have all : ∀ u : D S, (∀ s, From s u → B (m s) (mean m v) = 0) → B (mean m u) (mean m v) = 0 := by
    intro u; induction u with
    | item s => intro hs; exact hs s rfl
    | fire a b ia ib => intro hs; simp only [mean, map_add, LinearMap.add_apply]; rw [ia fun s h => hs s (Or.inl h), ib fun s h => hs s (Or.inr h), add_zero]
  rw [all u fun s hs => one v (m s) fun t ht => z s t hs ht] at h
  exact absurd h (by decide)
/-- **2. Nothing jumps a gap.** If a part P of the start has no link to the rest, then what is made from an item of P is made from P alone. -/
theorem no_jump (P : S → Prop) (gap : ∀ s t, P s → ¬ P t → B (m s) (m t) = 0 ∧ B (m t) (m s) = 0) (w : D S) (h : Made B m w) (s : S) (hs : From s w) (ps : P s) : ∀ t, From t w → P t := by
  have key : ∀ w : D S, Made B m w → (∀ t, From t w → P t) ∨ (∀ t, From t w → ¬ P t) := by
    intro w; induction w with
    | item a => intro _; by_cases pa : P a
                · left; intro t ht; rw [show t = a from ht]; exact pa
                · right; intro t ht; rw [show t = a from ht]; exact pa
    | fire u v iu iv =>
      intro ⟨hu, hv, b⟩
      obtain ⟨x, y, hx, hy, l⟩ := link u v b
      rcases iu hu with pu | pu <;> rcases iv hv with pv | pv
      · left; rintro t (ht | ht); exacts [pu t ht, pv t ht]
      · exfalso; rw [(gap x y (pu x hx) (pv y hy)).1] at l; exact absurd l (by decide)
      · exfalso; rw [(gap y x (pv y hy) (pu x hx)).2] at l; exact absurd l (by decide)
      · right; rintro t (ht | ht); exacts [pu t ht, pv t ht]
  rcases key w h with k | k
  · exact k
  · exact absurd ps (k s hs)
/-- a way to count links: f changes by at most one along a link. (The number of links from a fixed item is one.) -/
def Counts (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) (f : S → ℕ) : Prop := ∀ s t, B (m s) (m t) = 1 → f s ≤ f t + 1 ∧ f t ≤ f s + 1
/-- **3. The limit by depth.** Two start items of one making of depth n are fewer than 2^n links apart. -/
theorem by_depth (f : S → ℕ) (hf : Counts B m f) (w : D S) (h : Made B m w) : ∀ s t, From s w → From t w → f s + 1 ≤ f t + 2 ^ depth w := by
  induction w with
  | item a => intro s t hs ht; rw [show s = a from hs, show t = a from ht]; simp [depth]
  | fire u v iu iv =>
    obtain ⟨hu, hv, b⟩ := h
    obtain ⟨x, y, hx, hy, l⟩ := link u v b
    have ⟨l1, l2⟩ := hf x y l
    have pu : 2 ^ depth u ≤ 2 ^ max (depth u) (depth v) := Nat.pow_le_pow_right (by norm_num) (le_max_left _ _)
    have pv : 2 ^ depth v ≤ 2 ^ max (depth u) (depth v) := Nat.pow_le_pow_right (by norm_num) (le_max_right _ _)
    have e : 2 ^ depth (D.fire u v) = 2 ^ max (depth u) (depth v) + 2 ^ max (depth u) (depth v) := by simp only [depth, pow_succ]; ring
    have pos : 1 ≤ 2 ^ max (depth u) (depth v) := Nat.one_le_two_pow
    rintro s t (hs | hs) (ht | ht) <;> rw [e]
    · have := iu hu s t hs ht; omega
    · have a := iu hu s x hs hx; have c := iv hv y t hy ht; omega
    · have a := iv hv s y hs hy; have c := iu hu x t hx ht; omega
    · have := iv hv s t hs ht; omega
/-- the different firings in a making (a repeat is counted once) -/
def acts [DecidableEq S] : D S → Finset (D S) | .item _ => ∅ | .fire u v => insert (.fire u v) (acts u ∪ acts v)
/-- **4. The limit by acts.** One act brings news over one link at most: two start items of one making are at most as many links apart as it has different firings. -/
theorem by_acts [DecidableEq S] (f : S → ℕ) (hf : Counts B m f) (w : D S) (h : Made B m w) (s t : S) (hs : From s w) (ht : From t w) : f s ≤ f t + (acts w).card := by
  classical
  -- each firing has one link; every level between f t and f s is crossed by the link of some firing
  have pick : ∀ a : D S, ∃ p : S × S, ∀ u v, a = .fire u v → B (mean m u) (mean m v) = 1 → From p.1 u ∧ From p.2 v ∧ B (m p.1) (m p.2) = 1 := by
    intro a; cases a with
    | item x => exact ⟨(x, x), fun u v k => by cases k⟩
    | fire u v =>
      by_cases b : B (mean m u) (mean m v) = 1
      · obtain ⟨x, y, hx, hy, l⟩ := link u v b
        exact ⟨(x, y), fun u' v' k _ => by cases k; exact ⟨hx, hy, l⟩⟩
      · exact ⟨(s, s), fun u' v' k b' => by cases k; exact absurd b' b⟩
  choose p hp using pick
  let level : D S → ℕ := fun a => min (f (p a).1) (f (p a).2)
  have cross : ∀ w : D S, Made B m w → ∀ s t, From s w → From t w → ∀ c, f t ≤ c → c < f s → ∃ a ∈ acts w, level a = c := by
    intro w; induction w with
    | item x => intro _ s t hs ht c h1 h2; rw [show s = x from hs] at h2; rw [show t = x from ht] at h1; omega
    | fire u v iu iv =>
      intro ⟨hu, hv, b⟩
      obtain ⟨hx, hy, l⟩ := hp (.fire u v) u v rfl b
      have ⟨l1, l2⟩ := hf _ _ l
      have up : ∀ a, a ∈ acts u → a ∈ acts (D.fire u v) := fun a ha => mem_insert_of_mem (mem_union_left _ ha)
      have vp : ∀ a, a ∈ acts v → a ∈ acts (D.fire u v) := fun a ha => mem_insert_of_mem (mem_union_right _ ha)
      have me : D.fire u v ∈ acts (D.fire u v) := mem_insert_self _ _
      rintro s t (hs | hs) (ht | ht) c h1 h2
      · obtain ⟨a, ha, e⟩ := iu hu s t hs ht c h1 h2; exact ⟨a, up a ha, e⟩
      · by_cases k1 : f (p (.fire u v)).1 ≤ c
        · obtain ⟨a, ha, e⟩ := iu hu s _ hs hx c k1 h2; exact ⟨a, up a ha, e⟩
        · by_cases k2 : c < f (p (.fire u v)).2
          · obtain ⟨a, ha, e⟩ := iv hv _ t hy ht c h1 k2; exact ⟨a, vp a ha, e⟩
          · exact ⟨_, me, by show min _ _ = c; omega⟩
      · by_cases k1 : f (p (.fire u v)).2 ≤ c
        · obtain ⟨a, ha, e⟩ := iv hv s _ hs hy c k1 h2; exact ⟨a, vp a ha, e⟩
        · by_cases k2 : c < f (p (.fire u v)).1
          · obtain ⟨a, ha, e⟩ := iu hu _ t hx ht c h1 k2; exact ⟨a, up a ha, e⟩
          · exact ⟨_, me, by show min _ _ = c; omega⟩
      · obtain ⟨a, ha, e⟩ := iv hv s t hs ht c h1 h2; exact ⟨a, vp a ha, e⟩
  have sub : Finset.Ico (f t) (f s) ⊆ (acts w).image level := by
    intro c hc; rw [mem_Ico] at hc
    obtain ⟨a, ha, e⟩ := cross w h s t hs ht c hc.1 hc.2
    exact mem_image.2 ⟨a, ha, e⟩
  have := (card_le_card sub).trans card_image_le
  rw [Nat.card_Ico] at this; omega
/-- **5. If only start items act, one link for one step.** A making in which each firing has a start item on one side. -/
def Carried : D S → Prop | .item _ => True | .fire u (.item _) => Carried u | .fire _ (.fire _ _) => False
theorem carried (f : S → ℕ) (hf : Counts B m f) (w : D S) (h : Made B m w) (c : Carried w) : ∀ s t, From s w → From t w → f s ≤ f t + depth w := by
  induction w with
  | item a => intro s t hs ht; rw [show s = a from hs, show t = a from ht]; simp [depth]
  | fire u v iu iv =>
    cases v with
    | fire _ _ => exact absurd c id
    | item a =>
      obtain ⟨hu, hv, b⟩ := h
      obtain ⟨x, y, hx, hy, l⟩ := link u (.item a) b
      have ya : y = a := hy
      subst ya
      have ⟨l1, l2⟩ := hf x y l
      have ih := iu hu c
      have e : depth (D.fire u (.item y)) = depth u + 1 := by simp [depth]
      rintro s t (hs | hs) (ht | ht) <;> rw [e]
      · have := ih s t hs ht; omega
      · rw [show t = y from ht]; have := ih s x hs hx; omega
      · rw [show s = y from hs]; have := ih x t hx ht; omega
      · rw [show s = y from hs, show t = y from ht]; omega
/-- **6. Who can read it.** To someone who is silent to every start item of u, the firing of u and v looks just like v alone. -/
theorem far_end_reads_nothing (u v : D S) (e : V) (h : ∀ s, From s u → B (m s) e = 0) : B (mean m (.fire u v)) e = B (mean m v) e := by
  have : ∀ u : D S, (∀ s, From s u → B (m s) e = 0) → B (mean m u) e = 0 := by
    intro u; induction u with
    | item s => intro h; exact h s rfl
    | fire a b ia ib => intro h; simp only [mean, map_add, LinearMap.add_apply]; rw [ia fun s k => h s (Or.inl k), ib fun s k => h s (Or.inr k), add_zero]
  simp only [mean, map_add, LinearMap.add_apply]; rw [this u h, zero_add]
/-- a row of N items: each is other to the next one, and to no other item of the row -/
def Row (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) (r : ℕ → S) (N : ℕ) : Prop := ∀ i j, i < N → j < N → B (m (r i)) (m (r j)) = if i = j + 1 ∨ j = i + 1 then 1 else 0
/-- **7. The limit is reached.** Any L ≤ 2^n items next to each other in a row are joined by one making of depth at most n, from these items and no others. -/
theorem reached (r : ℕ → S) (N : ℕ) (hr : Row B m r N) : ∀ n L i, 1 ≤ L → L ≤ 2 ^ n → i + L ≤ N →
    ∃ w, Made B m w ∧ depth w ≤ n ∧ mean m w = ∑ k ∈ range L, m (r (i + k)) ∧ ∀ k, k < L → From (r (i + k)) w := by
  intro n; induction n with
  | zero =>
    intro L i h1 h2 _
    have : L = 1 := by simp at h2; omega
    subst this
    exact ⟨.item (r i), trivial, le_refl _, by simp [mean], fun k hk => by have : k = 0 := by omega
                                                                           subst this; rfl⟩
  | succ n ih =>
    intro L i h1 h2 h3
    by_cases one : L = 1
    · subst one
      exact ⟨.item (r i), trivial, Nat.zero_le _, by simp [mean], fun k hk => by have : k = 0 := by omega
                                                                                 subst this; rfl⟩
    · have p : 2 ^ (n + 1) = 2 ^ n + 2 ^ n := by ring
      obtain ⟨P, Q, hP, hQ, eL, hP2, hQ2⟩ : ∃ P Q, 1 ≤ P ∧ 1 ≤ Q ∧ L = P + Q ∧ P ≤ 2 ^ n ∧ Q ≤ 2 ^ n := ⟨L / 2, L - L / 2, by omega, by omega, by omega, by omega, by omega⟩
      obtain ⟨u, mu, du, eu, fu⟩ := ih P i hP hP2 (by omega)
      obtain ⟨v, mv, dv, ev, fv⟩ := ih Q (i + P) hQ hQ2 (by omega)
      refine ⟨.fire u v, ⟨mu, mv, ?_⟩, by simp only [depth]; omega, ?_, ?_⟩
      · rw [eu, ev]; simp only [map_sum, LinearMap.sum_apply]
        rw [sum_eq_single 0, sum_eq_single (P - 1)]
        · rw [hr _ _ (by omega) (by omega), if_pos (by omega)]
        · intro b hb hn; rw [mem_range] at hb; rw [hr _ _ (by omega) (by omega), if_neg (by omega)]
        · intro hn; exact absurd (mem_range.2 (by omega)) hn
        · intro b hb hn; rw [mem_range] at hb
          apply sum_eq_zero; intro a ha; rw [mem_range] at ha; rw [hr _ _ (by omega) (by omega), if_neg (by omega)]
        · intro hn; exact absurd (mem_range.2 (by omega)) hn
      · simp only [mean]; rw [eu, ev, eL, sum_range_add]; simp only [add_assoc]
      · intro k hk; by_cases c : k < P
        · exact Or.inl (fu k c)
        · right; have := fv (k - P) (by omega); rwa [show i + P + (k - P) = i + k by omega] at this
/-- **8. Exactly.** The two ends of a row, d links apart, are joined by a making of depth n just when d < 2^n. -/
theorem exactly (r : ℕ → S) (d n : ℕ) (hr : Row B m r (d + 1)) (f : S → ℕ) (hf : Counts B m f) (far : f (r d) = f (r 0) + d) :
    (∃ w, Made B m w ∧ depth w ≤ n ∧ From (r 0) w ∧ From (r d) w) ↔ d < 2 ^ n := by
  constructor
  · rintro ⟨w, h, hd, h0, h1⟩
    have := by_depth f hf w h (r d) (r 0) h1 h0
    have p : 2 ^ depth w ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) hd
    omega
  · intro hd
    obtain ⟨w, h, dw, -, fw⟩ := reached r (d + 1) hr n (d + 1) 0 (by omega) (by omega) (by omega)
    exact ⟨w, h, dw, by simpa using fw 0 (by omega), by simpa using fw d (by omega)⟩
/-- **9. A direct edge between the two ends.** The making that joins a whole row is other to its two ends, and silent to every item between them. -/
theorem seen_by_the_ends_only (r : ℕ → S) (d : ℕ) (d1 : 1 ≤ d) (hr : Row B m r (d + 1)) (j : ℕ) (hj : j ≤ d) :
    B (∑ k ∈ range (d + 1), m (r k)) (m (r j)) = if j = 0 ∨ j = d then 1 else 0 := by
  simp only [map_sum, LinearMap.sum_apply]
  have e : ∀ k ∈ range (d + 1), B (m (r k)) (m (r j)) = (if k = j + 1 then 1 else 0) + (if k + 1 = j then 1 else 0) := by
    intro k hk; rw [mem_range] at hk; rw [hr k j hk (by omega)]
    by_cases a : k = j + 1
    · rw [if_pos (Or.inl a), if_pos a, if_neg (by omega), add_zero]
    · by_cases b : k + 1 = j
      · rw [if_pos (Or.inr b.symm), if_neg a, if_pos b, zero_add]
      · rw [if_neg (by omega), if_neg a, if_neg b, add_zero]
  rw [sum_congr rfl e, sum_add_distrib, sum_ite_eq']
  have s2 : ∑ k ∈ range (d + 1), (if k + 1 = j then (1 : ZMod 2) else 0) = if j = 0 then 0 else 1 := by
    by_cases z : j = 0
    · subst z; simp
    · rw [if_neg z, sum_eq_single (j - 1)]
      · rw [if_pos (by omega)]
      · intro b _ hn; rw [if_neg (by omega)]
      · intro hn; exact absurd (mem_range.2 (by omega)) hn
  rw [s2]; simp only [mem_range]
  by_cases a : j = 0
  · subst a; simp [show 0 < d by omega]
  · by_cases b : j = d
    · subst b; simp [a]
    · rw [if_pos (by omega), if_neg a, if_neg (by omega)]; decide
end Speed
#print axioms Speed.no_jump
#print axioms Speed.by_depth
#print axioms Speed.by_acts
#print axioms Speed.carried
#print axioms Speed.far_end_reads_nothing
#print axioms Speed.exactly
#print axioms Speed.seen_by_the_ends_only
