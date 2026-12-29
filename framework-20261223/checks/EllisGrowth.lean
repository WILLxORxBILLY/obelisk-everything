import Mathlib
/-! # Can any start make space grow for a ruler? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 29, 2026.
The first part is copied from `Ruler.lean`, and the second from `Scale.lean` (run 17). What is new begins at 1 of the third part. -/
open Finset
namespace Growth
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
/-- **1. Not nearer,** for every start (run 17), said of the ways of `Ruler.lean`. -/
theorem not_nearer (f : S → ℕ) (hf : Counts B m f) (n k : ℕ) (u v : D S) (h : Way (linked B m) (World B m n) k u v) : ∀ s t, From s u → From t v → f s + 1 ≤ f t + (k + 1) * 2 ^ n ∧ f t + 1 ≤ f s + (k + 1) * 2 ^ n := by
  have le : ∀ w : D S, depth w ≤ n → 2 ^ depth w ≤ 2 ^ n := fun w hw => Nat.pow_le_pow_right (by norm_num) hw
  induction h with
  | @stay u hu => intro s t hs ht; have a := small f hf u hu.1 s t hs ht; have b := small f hf u hu.1 t s ht hs; have := le u hu.2; constructor <;> omega
  | @step k u v w _ hw b ih =>
    intro s t hs ht
    obtain ⟨x, y, hx, hy, l⟩ := link v w b
    have ⟨l1, l2⟩ := hf x y l
    have ⟨i1, i2⟩ := ih s x hs hx
    have a := small f hf w hw.1 y t hy ht; have c := small f hf w hw.1 t y ht hy
    have := le w hw.2
    have e : (k + 1 + 1) * 2 ^ n = (k + 1) * 2 ^ n + 2 ^ n := by ring
    constructor <;> omega
/-- a shortest way in the start from x 0 to x D: each item is linked with the next, and f counts the steps from x 0 -/
def Shortest (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) (f : S → ℕ) (x : ℕ → S) (D : ℕ) : Prop :=
  Counts B m f ∧ (∀ i, i ≤ D → f (x i) = i) ∧ ∀ i, i < D → B (m (x i)) (m (x (i + 1))) = 1
/-- a shortest way is a row, in every start -/
theorem shortest_row (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (f : S → ℕ) (x : ℕ → S) (D : ℕ) (h : Shortest B m f x D) : Row B m x (D + 1) := by
  obtain ⟨hf, fx, nx⟩ := h
  intro i j hi hj
  by_cases a : i = j + 1 ∨ j = i + 1
  · rw [if_pos a]; rcases a with rfl | rfl
    · rw [sym]; exact nx j (by omega)
    · exact nx i (by omega)
  · rw [if_neg a]; rcases bit (B (m (x i)) (m (x j))) with z | z
    · exact z
    · exfalso; have ⟨p, q⟩ := hf _ _ z; rw [fx i (by omega), fx j (by omega)] at p q
      obtain rfl : i = j := by omega
      rw [self] at z; exact absurd z (by decide)
/-- two start items that are two or more steps apart are never linked by fewer than two links -/
theorem two_at_least (f : S → ℕ) (hf : Counts B m f) (n r : ℕ) (p q : S) (far : f p + 2 ≤ f q) (h : Way (linked B m) (World B m n) r (.item p) (.item q)) : 2 ≤ r := by
  cases h with
  | stay _ => omega
  | step w _ l =>
    cases w with
    | stay _ => have := (hf p q l).2; omega
    | step _ _ _ => omega
/-- **2. No start gives growth.** Take any start, crowded in one place and empty in another. Take two items D steps apart, and a ruler with two ends R steps apart (R at least 2), anywhere. At every depth n there is a way of L links between the two items such that, whatever way of r links the ruler has, L / r is at most 3/2 · D / (R + 1) + 2 / r. As r is at least 2, the reading is never more than one and a half times the first one, plus one. -/
theorem no_growth (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (f g : S → ℕ) (x y : ℕ → S) (Dist R n : ℕ) (hD : 1 ≤ Dist) (hR : 2 ≤ R) (hx : Shortest B m f x Dist) (hy : Shortest B m g y R) :
    ∃ L, Way (linked B m) (World B m n) L (.item (x 0)) (.item (x Dist)) ∧
      ∀ r, Way (linked B m) (World B m n) r (.item (y 0)) (.item (y R)) → 2 ≤ r ∧ 2 * (L * (R + 1)) ≤ 3 * (r * Dist) + 4 * (R + 1) := by
  obtain ⟨L, b, w⟩ := not_farther_any x Dist n hD (shortest_row self sym f x Dist hx)
  refine ⟨L, w, fun r hr => ?_⟩
  have y0 := hy.2.1 0 (by omega); have yR := hy.2.1 R le_rfl
  have r2 := two_at_least g hy.1 n r _ _ (by rw [y0, yR]; omega) hr
  have c := (not_nearer g hy.1 n r _ _ hr (y 0) (y R) rfl rfl).2
  rw [y0, yR] at c
  have pos : 0 < 2 ^ n := Nat.pos_of_ne_zero (by positivity)
  refine ⟨r2, Nat.le_of_mul_le_mul_right (?_ : _ * 2 ^ n ≤ _ * 2 ^ n) pos⟩
  generalize 2 ^ n = s at *
  have c2 : 2 * (R + 1) ≤ 3 * (r * s) := by nlinarith
  have a1 := Nat.mul_le_mul_left (2 * (R + 1)) b
  have a2 := Nat.mul_le_mul_right Dist c2
  nlinarith
/-- **3. Whatever is added,** also by disclosures or by a law that prefers some places: L0 and r0 = the links before, L and r = the links after. No distance grows, and a ruler keeps one link at least. So its reading grows by a factor of r0 at most: the number of links that the ruler had. -/
theorem at_most_its_links (L0 L r0 r : ℕ) (no_farther : L ≤ L0) (one : 1 ≤ r) : L * r0 ≤ r0 * (L0 * r) := by
  have : L ≤ L0 * r := le_trans no_farther (Nat.le_mul_of_pos_right L0 one)
  calc L * r0 = r0 * L := Nat.mul_comm _ _
    _ ≤ r0 * (L0 * r) := Nat.mul_le_mul_left _ this
/-- **4. If only the matter fires** (a formulation): the distance D stays, and the ruler shortens as in run 17. Then its reading D / r doubles in each round, up to an error: with s = 2^n, D · s ≤ (D / r) · (R + 2 s), and r · s ≤ R + 2 s. -/
theorem matter_only (s D R r : ℕ) (r2 : r * s ≤ R + 2 * s) : (D * s) * r ≤ D * (R + 2 * s) := by
  calc (D * s) * r = D * (r * s) := by ring
    _ ≤ D * (R + 2 * s) := Nat.mul_le_mul_left _ r2
end Growth
#print axioms Growth.not_nearer
#print axioms Growth.shortest_row
#print axioms Growth.two_at_least
#print axioms Growth.no_growth
#print axioms Growth.at_most_its_links
#print axioms Growth.matter_only
