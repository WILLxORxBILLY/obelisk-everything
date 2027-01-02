import Mathlib
/-! # Does a signal that crosses the net arrive stretched? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 29, 2026.
The first part is copied from `Growth.lean`. -/
open Finset
namespace Signal
variable {S V : Type*} [AddCommGroup V] [Module (ZMod 2) V] {B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2} {m : S → V}
/-- a derivation (F13), as in `Speed.lean` -/
inductive D (S : Type*) | item : S → D S | fire : D S → D S → D S
def mean (m : S → V) : D S → V | .item s => m s | .fire u v => mean m u + mean m v
def Made (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) : D S → Prop | .item _ => True | .fire u v => Made B m u ∧ Made B m v ∧ B (mean m u) (mean m v) = 1
def depth : D S → ℕ | .item _ => 0 | .fire u v => max (depth u) (depth v) + 1
/-- a row, as in `Speed.lean` -/
def Row (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) (r : ℕ → S) (N : ℕ) : Prop := ∀ i j, i < N → j < N → B (m (r i)) (m (r j)) = if i = j + 1 ∨ j = i + 1 then 1 else 0
/-- two stretches of a row that touch are other -/
theorem touch (r : ℕ → S) (N : ℕ) (hr : Row B m r N) (i P Q : ℕ) (hP : 1 ≤ P) (hQ : 1 ≤ Q) (h : i + P + Q ≤ N) :
    B (∑ k ∈ range P, m (r (i + k))) (∑ k ∈ range Q, m (r (i + P + k))) = 1 := by
  simp only [map_sum, LinearMap.sum_apply]
  rw [sum_eq_single 0, sum_eq_single (P - 1)]
  · rw [hr _ _ (by omega) (by omega), if_pos (by omega)]
  · intro b hb hn; rw [mem_range] at hb; rw [hr _ _ (by omega) (by omega), if_neg (by omega)]
  · intro hn; exact absurd (mem_range.2 (by omega)) hn
  · intro b hb hn; rw [mem_range] at hb
    apply sum_eq_zero; intro a ha; rw [mem_range] at ha; rw [hr _ _ (by omega) (by omega), if_neg (by omega)]
  · intro hn; exact absurd (mem_range.2 (by omega)) hn
/-- a stretch of 2^n items is made at depth n -/
theorem stretch (r : ℕ → S) (N : ℕ) (hr : Row B m r N) : ∀ n i, i + 2 ^ n ≤ N → ∃ w, Made B m w ∧ depth w = n ∧ mean m w = ∑ k ∈ range (2 ^ n), m (r (i + k)) := by
  intro n; induction n with
  | zero => intro i _; exact ⟨.item (r i), trivial, rfl, by simp [mean]⟩
  | succ n ih =>
    intro i h; have p : 2 ^ (n + 1) = 2 ^ n + 2 ^ n := by ring
    have pos : 1 ≤ 2 ^ n := Nat.one_le_two_pow
    obtain ⟨u, mu, du, eu⟩ := ih i (by omega)
    obtain ⟨v, mv, dv, ev⟩ := ih (i + 2 ^ n) (by omega)
    refine ⟨.fire u v, ⟨mu, mv, by rw [eu, ev]; exact touch r N hr i _ _ pos pos (by omega)⟩, by simp [depth, du, dv], ?_⟩
    simp only [mean]; rw [eu, ev, p, sum_range_add]; simp only [add_assoc]
/-- a way of k links through the things of A: each next thing is in A, and other to the one before -/
inductive Way {T : Type*} (o : T → T → Prop) (A : Set T) : ℕ → T → T → Prop
  | stay {u} : u ∈ A → Way o A 0 u u
  | step {k u v w} : Way o A k u v → w ∈ A → o v w → Way o A (k + 1) u w
/-- the things that are made at depth n at most, and when two of them are linked -/
def World (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) (n : ℕ) : Set (D S) := {w | Made B m w ∧ depth w ≤ n}
def linked (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) (u v : D S) : Prop := B (mean m u) (mean m v) = 1
/-- a stretch of any length up to 2^n is made at depth n at most -/
theorem stretch_any (r : ℕ → S) (N : ℕ) (hr : Row B m r N) : ∀ n i P, 1 ≤ P → P ≤ 2 ^ n → i + P ≤ N → ∃ w ∈ World B m n, mean m w = ∑ k ∈ range P, m (r (i + k)) := by
  intro n; induction n with
  | zero => intro i P h1 h2 _; obtain rfl : P = 1 := by simp at h2; omega
            exact ⟨.item (r i), ⟨trivial, le_rfl⟩, by simp [mean]⟩
  | succ n ih =>
    intro i P h1 h2 h; have p : 2 ^ (n + 1) = 2 ^ n + 2 ^ n := by ring
    have pos : 1 ≤ 2 ^ n := Nat.one_le_two_pow
    rcases Nat.lt_or_ge (2 ^ n) P with g | g
    · obtain ⟨u, ⟨mu, du⟩, eu⟩ := ih i (2 ^ n) pos le_rfl (by omega)
      obtain ⟨v, ⟨mv, dv⟩, ev⟩ := ih (i + 2 ^ n) (P - 2 ^ n) (by omega) (by omega) (by omega)
      refine ⟨.fire u v, ⟨⟨mu, mv, by rw [eu, ev]; exact touch r N hr i _ _ pos (by omega) (by omega)⟩, by simp only [depth]; omega⟩, ?_⟩
      obtain ⟨q, rfl⟩ : ∃ q, P = 2 ^ n + q := ⟨P - 2 ^ n, by omega⟩
      simp only [mean]; rw [eu, ev, sum_range_add, Nat.add_sub_cancel_left]; simp only [add_assoc]
    · obtain ⟨u, ⟨mu, du⟩, eu⟩ := ih i P h1 g h; exact ⟨u, ⟨mu, by omega⟩, eu⟩
/-- **0. Not farther, for a row of every length.** Two ends of a row, d steps apart, are k links apart at depth n, with k · 2^n ≤ d + 2 · 2^n. (Run 17 had this for lengths that are multiples of 2^n.) A shortest way in any net is a row, also when it turns corners (`Nets.shortest_is_a_row`). -/
theorem not_farther_any (r : ℕ → S) (d n : ℕ) (hd : 1 ≤ d) (hr : Row B m r (d + 1)) :
    ∃ k, k * 2 ^ n ≤ d + 2 * 2 ^ n ∧ Way (linked B m) (World B m n) k (.item (r 0)) (.item (r d)) := by
  have pos : 1 ≤ 2 ^ n := Nat.one_le_two_pow
  have start : ∀ i, (D.item (r i)) ∈ World B m n := fun i => ⟨trivial, Nat.zero_le _⟩
  have last : ∀ a P k v, 1 ≤ P → a + P = d → mean m v = ∑ t ∈ range P, m (r (a + t)) → Way (linked B m) (World B m n) k (.item (r 0)) v →
      Way (linked B m) (World B m n) (k + 1) (.item (r 0)) (.item (r d)) := by
    intro a P k v hP e ev w
    refine .step w (start d) ?_
    have := touch r _ hr a P 1 hP le_rfl (by omega)
    unfold linked; rw [ev, ← e]; simpa [mean] using this
  have reach : ∀ q a P k v, 1 ≤ P → a + P + q = d → mean m v = ∑ t ∈ range P, m (r (a + t)) → Way (linked B m) (World B m n) k (.item (r 0)) v →
      ∃ k', k' * 2 ^ n ≤ k * 2 ^ n + q + 2 * 2 ^ n ∧ Way (linked B m) (World B m n) k' (.item (r 0)) (.item (r d)) := by
    intro q; induction q using Nat.strong_induction_on with
    | _ q ih =>
      intro a P k v hP e ev w
      rcases Nat.eq_zero_or_pos q with rfl | hq
      · exact ⟨k + 1, by nlinarith, last a P k v hP (by omega) ev w⟩
      · rcases Nat.lt_or_ge q (2 ^ n) with g | g
        · obtain ⟨x, hx, ex⟩ := stretch_any r _ hr n (a + P) q hq g.le (by omega)
          have w' : Way (linked B m) (World B m n) (k + 1) (.item (r 0)) x := .step w hx (by unfold linked; rw [ev, ex]; exact touch r _ hr a P q hP hq (by omega))
          exact ⟨k + 1 + 1, by nlinarith, last (a + P) q (k + 1) x hq (by omega) ex w'⟩
        · obtain ⟨x, hx, ex⟩ := stretch_any r _ hr n (a + P) (2 ^ n) pos le_rfl (by omega)
          have w' : Way (linked B m) (World B m n) (k + 1) (.item (r 0)) x := .step w hx (by unfold linked; rw [ev, ex]; exact touch r _ hr a P _ hP pos (by omega))
          obtain ⟨k', b, y⟩ := ih (q - 2 ^ n) (by omega) (a + P) (2 ^ n) (k + 1) x pos (by omega) ex w'
          refine ⟨k', ?_, y⟩
          have : (k + 1) * 2 ^ n = k * 2 ^ n + 2 ^ n := by ring
          omega
  obtain ⟨k, b, w⟩ := reach (d - 1) 0 1 0 (.item (r 0)) le_rfl (by omega) (by simp [mean]) (.stay (start 0))
  exact ⟨k, by omega, w⟩
/-- two stretches with something between them are silent -/
theorem apart (r : ℕ → S) (N : ℕ) (hr : Row B m r N) (i j P Q : ℕ) (gap : i + P < j) (h : j + Q ≤ N) :
    B (∑ k ∈ range P, m (r (i + k))) (∑ k ∈ range Q, m (r (j + k))) = 0 := by
  simp only [map_sum, LinearMap.sum_apply]
  apply sum_eq_zero; intro a ha; apply sum_eq_zero; intro b hb; rw [mem_range] at ha hb
  rw [hr _ _ (by omega) (by omega), if_neg (by omega)]
/-- **1. Two rulers that are alike.** In a row, take K start items one after the other: a ruler from the start. At depth n one can make K things, one after the other, that compare with each other in just the same way. Each of them spans 2^n start items. So no comparison inside the ruler tells when it was made. -/
theorem alike (self : ∀ x, B x x = 0) (sym : ∀ x y, B x y = B y x) (r : ℕ → S) (N : ℕ) (hr : Row B m r N) (n K : ℕ) (h : K * 2 ^ n ≤ N) :
    ∃ w : ℕ → D S, (∀ i, i < K → Made B m (w i) ∧ depth (w i) = n ∧ mean m (w i) = ∑ k ∈ range (2 ^ n), m (r (i * 2 ^ n + k))) ∧
      ∀ i j, i < K → j < K → B (mean m (w i)) (mean m (w j)) = B (m (r i)) (m (r j)) := by
  have pos : 1 ≤ 2 ^ n := Nat.one_le_two_pow
  have room : ∀ i, i < K → i * 2 ^ n + 2 ^ n ≤ N := by
    intro i hi; have : (i + 1) * 2 ^ n ≤ K * 2 ^ n := Nat.mul_le_mul_right _ hi
    rw [Nat.succ_mul] at this; omega
  have KN : K ≤ N := le_trans (Nat.le_mul_of_pos_right K pos) h
  have ex : ∀ i, ∃ w : D S, i < K → Made B m w ∧ depth w = n ∧ mean m w = ∑ k ∈ range (2 ^ n), m (r (i * 2 ^ n + k)) := by
    intro i; by_cases hi : i < K
    · obtain ⟨w, a, b, c⟩ := stretch r N hr n (i * 2 ^ n) (room i hi); exact ⟨w, fun _ => ⟨a, b, c⟩⟩
    · exact ⟨.item (r 0), fun h => absurd h hi⟩
  choose w hw using ex
  have less : ∀ i j, i < j → j < K → B (mean m (w i)) (mean m (w j)) = B (m (r i)) (m (r j)) := by
    intro i j ij jK
    rw [(hw i (by omega)).2.2, (hw j jK).2.2, hr i j (by omega) (by omega)]
    have rj := room j jK
    rcases Nat.lt_or_ge (i + 1) j with g | g
    · have : (i + 2) * 2 ^ n ≤ j * 2 ^ n := Nat.mul_le_mul_right _ g
      have e : (i + 2) * 2 ^ n = i * 2 ^ n + 2 ^ n + 2 ^ n := by ring
      rw [if_neg (by omega)]; exact apart r N hr _ _ _ _ (by omega) rj
    · obtain rfl : j = i + 1 := by omega
      have e : (i + 1) * 2 ^ n = i * 2 ^ n + 2 ^ n := by ring
      rw [if_pos (by omega), e]; rw [e] at rj; exact touch r N hr _ _ _ pos pos rj
  refine ⟨w, hw, fun i j hi hj => ?_⟩
  rcases Nat.lt_trichotomy i j with g | rfl | g
  · exact less i j g hj
  · rw [self, self]
  · rw [sym, less j i g hi, sym]
def From (s : S) : D S → Prop | .item t => s = t | .fire u v => From s u ∨ From s v
theorem bit (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide
theorem link (u v : D S) (h : B (mean m u) (mean m v) = 1) : ∃ s t, From s u ∧ From t v ∧ B (m s) (m t) = 1 := by
  by_contra k; push_neg at k
  have z : ∀ s t, From s u → From t v → B (m s) (m t) = 0 := fun s t hs ht => (bit _).resolve_right (k s t hs ht)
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
/-- f counts links in the start: it changes by at most one along a link -/
def Counts (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) (f : S → ℕ) : Prop := ∀ s t, B (m s) (m t) = 1 → f s ≤ f t + 1 ∧ f t ≤ f s + 1
theorem small (f : S → ℕ) (hf : Counts B m f) (w : D S) (h : Made B m w) : ∀ s t, From s w → From t w → f s + 1 ≤ f t + 2 ^ depth w := by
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
/-! ## The new part. S now holds one item more: e, the event. It is supplied (a disclosure, step 59), and it comes in round t. All other start items are there from round 0. -/
open Classical in
/-- the round in which a derivation is made: e is there from round t, the other start items from round 0, and a firing takes one round. By no priority every made thing is there from this round on. -/
noncomputable def birth (e : S) (t : ℕ) : D S → ℕ | .item s => if s = e then t else 0 | .fire u v => max (birth e t u) (birth e t v) + 1
/-- the event at e, sent in round t, has reached b in round n: something that was made from e is other to b -/
def Arrives (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) (e b : S) (t n : ℕ) : Prop := ∃ w : D S, Made B m w ∧ From e w ∧ B (mean m w) (m b) = 1 ∧ birth e t w ≤ n
theorem birth_later (e : S) (t p : ℕ) (w : D S) : birth e (t + p) w ≤ birth e t w + p := by
  induction w with
  | item s => simp only [birth]; split_ifs <;> omega
  | fire u v iu iv => simp only [birth]; omega
theorem birth_mono (e : S) (t p : ℕ) (w : D S) : birth e t w ≤ birth e (t + p) w := by
  induction w with
  | item s => simp only [birth]; split_ifs <;> omega
  | fire u v iu iv => simp only [birth]; omega
/-- **1. No signal arrives stretched,** in any start. Two events at one place, sent p rounds apart. If the first has reached b in round n, the second has reached it in round n + p at the latest. So they arrive p rounds apart, or less. And the later one never overtakes. -/
theorem never_stretched (e b : S) (t p n : ℕ) (h : Arrives B m e b t n) : Arrives B m e b (t + p) (n + p) := by
  obtain ⟨w, a, c, d, l⟩ := h; exact ⟨w, a, c, d, (birth_later e t p w).trans (by omega)⟩
theorem never_overtakes (e b : S) (t p n : ℕ) (h : Arrives B m e b (t + p) n) : Arrives B m e b t n := by
  obtain ⟨w, a, c, d, l⟩ := h; exact ⟨w, a, c, d, (birth_mono e t p w).trans l⟩
theorem depth_birth (e : S) (t : ℕ) (w : D S) : depth w ≤ birth e t w := by
  induction w with
  | item s => exact Nat.zero_le _
  | fire u v iu iv => simp only [birth, depth]; omega
/-- f counts the steps from e. What is made from e reaches at most 2^n - 2^t steps, if it is made in round n. -/
theorem front (f : S → ℕ) (hf : Counts B m f) (e : S) (he : f e = 0) (t : ℕ) (w : D S) (h : Made B m w) (c : From e w) : ∀ s, From s w → f s + 2 ^ t ≤ 2 ^ birth e t w := by
  have pw : ∀ a b : ℕ, a ≤ b → 2 ^ a ≤ 2 ^ b := fun a b h => Nat.pow_le_pow_right (by norm_num) h
  induction w with
  | item s => intro s' hs; obtain rfl : e = s := c; obtain rfl : s' = e := hs; simp [birth, he]
  | fire u v iu iv =>
    obtain ⟨mu, mv, o⟩ := h
    obtain ⟨x, y, hx, hy, l⟩ := link u v o
    have ⟨l1, l2⟩ := hf x y l
    have bu := pw _ _ (le_max_left (birth e t u) (birth e t v)); have bv := pw _ _ (le_max_right (birth e t u) (birth e t v))
    have du := pw _ _ (depth_birth e t u); have dv := pw _ _ (depth_birth e t v)
    have pd : 1 ≤ 2 ^ max (birth e t u) (birth e t v) := Nat.one_le_two_pow
    have q : 2 ^ birth e t (.fire u v) = 2 ^ max (birth e t u) (birth e t v) + 2 ^ max (birth e t u) (birth e t v) := by simp only [birth]; ring
    intro s hs; rw [q]
    rcases c with c | c
    · rcases hs with hs | hs
      · have := iu mu c s hs; omega
      · have := iu mu c x hx; have := small f hf v mv s y hs hy; omega
    · rcases hs with hs | hs
      · have := iv mv c y hy; have := small f hf u mu s x hs hx; omega
      · have := iv mv c s hs; omega
/-- a stretch without e is made as if e were not there -/
theorem stretch_birth (e : S) (t : ℕ) (r : ℕ → S) (N : ℕ) (hr : Row B m r N) (ne : ∀ i, 1 ≤ i → r i ≠ e) : ∀ n i P, 1 ≤ i → 1 ≤ P → P ≤ 2 ^ n → i + P ≤ N → ∃ w, Made B m w ∧ birth e t w ≤ n ∧ mean m w = ∑ k ∈ range P, m (r (i + k)) := by
  intro n; induction n with
  | zero => intro i P hi h1 h2 _; obtain rfl : P = 1 := by simp at h2; omega
            exact ⟨.item (r i), trivial, by simp [birth, ne i hi], by simp [mean]⟩
  | succ n ih =>
    intro i P hi h1 h2 h; have p : 2 ^ (n + 1) = 2 ^ n + 2 ^ n := by ring
    have pos : 1 ≤ 2 ^ n := Nat.one_le_two_pow
    rcases Nat.lt_or_ge (2 ^ n) P with g | g
    · obtain ⟨u, mu, du, eu⟩ := ih i (2 ^ n) hi pos le_rfl (by omega)
      obtain ⟨v, mv, dv, ev⟩ := ih (i + 2 ^ n) (P - 2 ^ n) (by omega) (by omega) (by omega) (by omega)
      refine ⟨.fire u v, ⟨mu, mv, by rw [eu, ev]; exact touch r N hr i _ _ pos (by omega) (by omega)⟩, by simp only [birth]; omega, ?_⟩
      obtain ⟨q, rfl⟩ : ∃ q, P = 2 ^ n + q := ⟨P - 2 ^ n, by omega⟩
      simp only [mean]; rw [eu, ev, sum_range_add, Nat.add_sub_cancel_left]; simp only [add_assoc]
    · obtain ⟨u, mu, du, eu⟩ := ih i P hi h1 g h; exact ⟨u, mu, by omega, eu⟩
/-- the front does get that far along a shortest way r 0 = e, r 1, r 2, ... -/
theorem front_is_made (e : S) (t : ℕ) (r : ℕ → S) (N : ℕ) (hr : Row B m r N) (r0 : r 0 = e) (ne : ∀ i, 1 ≤ i → r i ≠ e) (n : ℕ) (hn : t ≤ n) : ∀ k, k + 2 ^ t ≤ 2 ^ n → k + 1 ≤ N → ∃ w, Made B m w ∧ From e w ∧ birth e t w ≤ n ∧ mean m w = ∑ j ∈ range (k + 1), m (r (0 + j)) := by
  induction n, hn using Nat.le_induction with
  | base => intro k hk _; obtain rfl : k = 0 := by omega
            exact ⟨.item e, trivial, rfl, by simp [birth], by simp [mean, r0]⟩
  | succ n hn ih =>
    intro k hk hN; have p : 2 ^ (n + 1) = 2 ^ n + 2 ^ n := by ring
    have tn : 2 ^ t ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) hn
    rcases Nat.lt_or_ge (2 ^ n) (k + 2 ^ t) with g | g
    · obtain ⟨a, ha⟩ : ∃ a, a + 2 ^ t = 2 ^ n := ⟨2 ^ n - 2 ^ t, by omega⟩
      obtain ⟨u, mu, cu, du, eu⟩ := ih a (by omega) (by omega)
      obtain ⟨v, mv, dv, ev⟩ := stretch_birth e t r N hr ne n (0 + (a + 1)) (k - a) (by omega) (by omega) (by omega) (by omega)
      refine ⟨.fire u v, ⟨mu, mv, by rw [eu, ev]; exact touch r N hr 0 _ _ (by omega) (by omega) (by omega)⟩, Or.inl cu, by simp only [birth]; omega, ?_⟩
      obtain ⟨q, rfl⟩ : ∃ q, k = a + q := ⟨k - a, by omega⟩
      rw [show a + q + 1 = (a + 1) + q by omega, sum_range_add]; simp only [mean]; rw [eu, ev, Nat.add_sub_cancel_left]; simp only [add_assoc]
    · obtain ⟨w, a, b, c, d⟩ := ih k g hN; exact ⟨w, a, b, by omega, d⟩
/-- **2. The arrival law,** in every start. e is an event at the place r 1 = a, and b = r (d + 1) is d steps from a, along a shortest way; f counts the steps from e, so f b = d + 1. An event sent in round t has reached b in round n just when d + 2^t ≤ 2^n. -/
theorem arrival_law (e : S) (f : S → ℕ) (hf : Counts B m f) (r : ℕ → S) (d t n : ℕ) (hr : Row B m r (d + 2)) (r0 : r 0 = e) (ne : ∀ i, 1 ≤ i → r i ≠ e) (steps : ∀ i, i ≤ d + 1 → f (r i) = i) :
    Arrives B m e (r (d + 1)) t n ↔ d + 2 ^ t ≤ 2 ^ n := by
  have he : f e = 0 := by rw [← r0]; exact steps 0 (by omega)
  constructor
  · rintro ⟨w, mw, c, o, l⟩
    obtain ⟨s, b, hs, hb, z⟩ := link w (.item (r (d + 1))) o
    obtain rfl : b = r (d + 1) := hb
    have a := front f hf e he t w mw c s hs
    have := (hf s _ z).2; rw [steps (d + 1) le_rfl] at this
    have : 2 ^ birth e t w ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) l
    omega
  · intro h
    have tn : t ≤ n := by by_contra k; push_neg at k; have : 2 ^ n < 2 ^ t := Nat.pow_lt_pow_right (by norm_num) k; omega
    obtain ⟨w, a, b, c, g⟩ := front_is_made e t r (d + 2) hr r0 ne n tn d h (by omega)
    refine ⟨w, a, b, ?_, c⟩
    have := touch r (d + 2) hr 0 (d + 1) 1 (by omega) le_rfl (by omega)
    rw [g]; simpa [show 0 + (d + 1) = d + 1 by omega] using this
/-- **3. Old signals arrive together.** All that is sent while 2^t ≤ d arrives in the round of the very first signal, or in the next one. -/
theorem bunched (d t n : ℕ) (first : d + 2 ^ 0 ≤ 2 ^ n) (old : 2 ^ t ≤ d) : d + 2 ^ t ≤ 2 ^ (n + 1) := by
  have : 2 ^ (n + 1) = 2 ^ n + 2 ^ n := by ring
  omega
/-- **4. A clock that is made in the net does not help.** A tick: a signal goes along a kept ruler of R steps; it is sent in round t and arrives in round t', the first with R + 2^t ≤ 2^t', so 2^t' ≤ 2 (R + 2^t). Let the source be 2 R steps away, or more. Then the signals of two ticks that follow each other arrive in one round, or in two rounds that follow each other. No clock there ticks faster than once in a round. -/
theorem ticks_not_stretched (d R t t' n : ℕ) (tick : 2 ^ t' ≤ 2 * (R + 2 ^ t)) (away : 2 * R ≤ d) (one : d + 2 ^ t ≤ 2 ^ n) : d + 2 ^ t' ≤ 2 ^ (n + 1) := by
  have : 2 ^ (n + 1) = 2 ^ n + 2 ^ n := by ring
  omega
/-- **5. On a clock that doubles in each round** (it shows 2^n in round n) a signal sent at T over d steps arrives at d + T, up to the rounding to whole rounds: n is the first round with d + 2^t ≤ 2^n. So on that clock signals keep their distances in time. -/
theorem doubling_clock (d t n : ℕ) (hn : d + 2 ^ t ≤ 2 ^ n) (first : ∀ k, d + 2 ^ t ≤ 2 ^ k → n ≤ k) (hd : 1 ≤ d) : d + 2 ^ t ≤ 2 ^ n ∧ 2 ^ n < 2 * (d + 2 ^ t) := by
  refine ⟨hn, ?_⟩
  obtain ⟨k, rfl⟩ : ∃ k, n = k + 1 := by
    rcases n with _ | k
    · have : 1 ≤ 2 ^ t := Nat.one_le_two_pow
      simp at hn; omega
    · exact ⟨k, rfl⟩
  by_contra g; push_neg at g
  have p : 2 ^ (k + 1) = 2 * 2 ^ k := by ring
  have := first k (by omega); omega
end Signal
#print axioms Signal.never_stretched
#print axioms Signal.never_overtakes
#print axioms Signal.arrival_law
#print axioms Signal.bunched
#print axioms Signal.ticks_not_stretched
#print axioms Signal.doubling_clock
