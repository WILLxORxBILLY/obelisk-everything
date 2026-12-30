import Mathlib
/-! # Closed or endless? What a reader can know of the start in the large. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026.
The first part is copied from `Growth.lean`. -/
open Finset
namespace Large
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
/-! ## The new part. Two starts, S and S', and a map φ between their items. -/
variable {S' V' : Type*} [AddCommGroup V'] [Module (ZMod 2) V'] {B' : V' →ₗ[ZMod 2] V' →ₗ[ZMod 2] ZMod 2} {m' : S' → V'}
/-- the same derivation, with other start items -/
def re (φ : S → S') : D S → D S' | .item s => .item (φ s) | .fire u v => .fire (re φ u) (re φ v)
/-- the two starts agree on the items of A -/
def Agree (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) (B' : V' →ₗ[ZMod 2] V' →ₗ[ZMod 2] ZMod 2) (m' : S' → V') (φ : S → S') (A : Set S) : Prop := ∀ s ∈ A, ∀ t ∈ A, B (m s) (m t) = B' (m' (φ s)) (m' (φ t))
def In (A : Set S) (w : D S) : Prop := ∀ s, From s w → s ∈ A
theorem same_table (φ : S → S') (A : Set S) (h : Agree B m B' m' φ A) (u v : D S) (hu : In A u) (hv : In A v) : B (mean m u) (mean m v) = B' (mean m' (re φ u)) (mean m' (re φ v)) := by
  induction u with
  | item s =>
    induction v with
    | item t => exact h s (hu s rfl) t (hv t rfl)
    | fire x y ix iy => simp only [re, mean, map_add] at *; rw [ix (fun s h => hv s (Or.inl h)), iy (fun s h => hv s (Or.inr h))]
  | fire x y ix iy => simp only [re, mean, map_add, LinearMap.add_apply]; rw [ix (fun s h => hu s (Or.inl h)), iy (fun s h => hu s (Or.inr h))]
theorem re_world (φ : S → S') (A : Set S) (h : Agree B m B' m' φ A) (n : ℕ) (w : D S) (hw : In A w) (i : w ∈ World B m n) : re φ w ∈ World B' m' n := by
  obtain ⟨a, b⟩ := i
  have d : ∀ w : D S, depth (re φ w) = depth w := by intro w; induction w with
    | item s => rfl
    | fire u v iu iv => simp only [re, depth, iu, iv]
  refine ⟨?_, by rw [d]; exact b⟩
  clear b; induction w with
  | item s => trivial
  | fire u v iu iv =>
    have hu : In A u := fun s h => hw s (Or.inl h); have hv : In A v := fun s h => hw s (Or.inr h)
    exact ⟨iu hu a.1, iv hv a.2.1, by rw [← same_table φ A h u v hu hv]; exact a.2.2⟩
/-- the items within reach: F counts steps from a, perhaps in several directions -/
def Reach {ι : Type*} (F : ι → S → ℕ) (n L : ℕ) : Set S := {s | ∀ i, F i s + 1 ≤ (L + 1) * 2 ^ n}
/-- **1. What lies within reach is all that a reader has.** Let two starts agree on the items within (L + 1) 2^n steps of a. Then, at depth n, whatever lies within L links of a in the first lies as many links from φ a in the second, made in the same way. -/
theorem same_within_reach {ι : Type*} (F : ι → S → ℕ) (hF : ∀ i, Counts B m (F i)) (a : S) (Fa : ∀ i, F i a = 0) (φ : S → S') (n L : ℕ) (h : Agree B m B' m' φ (Reach F n L)) (k : ℕ) (hk : k ≤ L) (v : D S)
    (w : Way (linked B m) (World B m n) k (.item a) v) : In (Reach F n L) v ∧ Way (linked B' m') (World B' m' n) k (.item (φ a)) (re φ v) := by
  have inside : ∀ k v, k ≤ L → Way (linked B m) (World B m n) k (.item a) v → In (Reach F n L) v := by
    intro k v hk w s hs i
    have := (not_nearer (F i) (hF i) n k _ _ w a s rfl hs).2; rw [Fa i, zero_add] at this
    exact this.trans (Nat.mul_le_mul_right _ (by omega))
  refine ⟨inside k v hk w, ?_⟩
  generalize e : (D.item a) = u at w
  induction w with
  | stay x => subst e; exact .stay (re_world φ _ h n (.item a) (inside 0 _ (Nat.zero_le _) (.stay x)) x)
  | @step k u v w p x l ih =>
    subst e
    have iv := inside k v (by omega) p; have iw := inside (k + 1) w hk (.step p x l)
    exact .step (ih (by omega) rfl) (re_world φ _ h n w iw x) (by unfold linked; rw [← same_table φ _ h v w iv iw]; exact l)
/-- and two things within reach compare in the first start as they do in the second -/
theorem same_comparisons {ι : Type*} (F : ι → S → ℕ) (φ : S → S') (n L : ℕ) (h : Agree B m B' m' φ (Reach F n L)) (u v : D S) (hu : In (Reach F n L) u) (hv : In (Reach F n L) v) : linked B m u v ↔ linked B' m' (re φ u) (re φ v) := by
  unfold linked; rw [same_table φ _ h u v hu hv]
/-! ## Closed or endless. The net of k dimensions, once with whole numbers and once with whole numbers around a circle of N. -/
/-- neighbours: one coordinate differs by one, and the others are the same -/
def Near {k : ℕ} {K : Type*} [Ring K] (x y : Fin k → K) : Prop := ∃ i, (y i = x i + 1 ∨ x i = y i + 1) ∧ ∀ j, j ≠ i → x j = y j
theorem round_is_straight (N ρ : ℕ) (big : 2 * ρ + 1 < N) (a b : ℤ) (ha : a.natAbs ≤ ρ) (hb : b.natAbs ≤ ρ) (c : ℤ) (hc : c.natAbs ≤ 1) : ((b : ZMod N) = (a : ZMod N) + (c : ZMod N)) ↔ b = a + c := by
  constructor
  · intro h
    have d : (N : ℤ) ∣ (b - (a + c)) := by
      rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]; push_cast; rw [h]; ring
    have := Int.eq_zero_of_abs_lt_dvd d (by rw [abs_lt]; omega)
    omega
  · rintro rfl; push_cast; rfl
theorem near_agree {k : ℕ} (N ρ : ℕ) (big : 2 * ρ + 1 < N) (x y : Fin k → ℤ) (hx : ∀ i, (x i).natAbs ≤ ρ) (hy : ∀ i, (y i).natAbs ≤ ρ) :
    Near x y ↔ Near (fun i => ((x i : ℤ) : ZMod N)) (fun i => ((y i : ℤ) : ZMod N)) := by
  have one : ∀ i, (((y i : ℤ) : ZMod N) = ((x i : ℤ) : ZMod N) + 1 ↔ y i = x i + 1) := fun i => by have := round_is_straight N ρ big (x i) (y i) (hx i) (hy i) 1 (by decide); simpa using this
  have two : ∀ i, (((x i : ℤ) : ZMod N) = ((y i : ℤ) : ZMod N) + 1 ↔ x i = y i + 1) := fun i => by have := round_is_straight N ρ big (y i) (x i) (hy i) (hx i) 1 (by decide); simpa using this
  have eq : ∀ i, (((x i : ℤ) : ZMod N) = ((y i : ℤ) : ZMod N) ↔ x i = y i) := fun i => by have := round_is_straight N ρ big (y i) (x i) (hy i) (hx i) 0 (by decide); simpa using this
  constructor
  · rintro ⟨i, h, r⟩; exact ⟨i, h.imp (one i).2 (two i).2, fun j hj => (eq j).2 (r j hj)⟩
  · rintro ⟨i, h, r⟩; exact ⟨i, h.imp (one i).1 (two i).1, fun j hj => (eq j).1 (r j hj)⟩
/-- **2. That space has no end can never be seen.** The endless net of k dimensions and the closed one, N around. As long as 2 (L + 1) 2^n ≤ N, all that lies within L links of a place at depth n is the same in both: the same things, made in the same way, as many links away. (a) From the endless net to the closed one. (b) From the closed one to the endless one, and there and back is the same thing. -/
theorem endless_is_never_seen {k : ℕ} (N n L : ℕ) (big : 2 * ((L + 1) * 2 ^ n) ≤ N)
    (p : (Fin k → ℤ) → V) (hB : ∀ x y, B (p x) (p y) = 1 ↔ Near x y) (p' : (Fin k → ZMod N) → V') (hB' : ∀ x y, B' (p' x) (p' y) = 1 ↔ Near x y) :
    let φ : (Fin k → ℤ) → (Fin k → ZMod N) := fun x i => ((x i : ℤ) : ZMod N)
    let ψ : (Fin k → ZMod N) → (Fin k → ℤ) := fun x i => (x i).valMinAbs
    (∀ j ≤ L, ∀ v, Way (linked B p) (World B p n) j (.item 0) v → Way (linked B' p') (World B' p' n) j (.item (φ 0)) (re φ v)) ∧
    (∀ j ≤ L, ∀ v, Way (linked B' p') (World B' p' n) j (.item 0) v → Way (linked B p) (World B p n) j (.item (ψ 0)) (re ψ v) ∧ re φ (re ψ v) = v) := by
  intro φ ψ
  have pos : 1 ≤ (L + 1) * 2 ^ n := Nat.mul_pos (Nat.succ_pos _) (Nat.pos_of_ne_zero (by positivity))
  have : NeZero N := ⟨by omega⟩
  have eq2 : ∀ a b : ZMod 2, (a = 1 ↔ b = 1) → a = b := by decide
  have back : ∀ x, φ (ψ x) = x := fun x => funext fun i => ZMod.coe_valMinAbs (x i)
  constructor
  · intro j hj v w
    refine (same_within_reach (F := fun i (x : Fin k → ℤ) => (x i).natAbs) ?_ 0 (fun i => rfl) φ n L ?_ j hj v w).2
    · intro i x y h; obtain ⟨l, c, r⟩ := (hB x y).1 h
      by_cases e : i = l
      · subst e; dsimp only; omega
      · have := r i e; dsimp only; omega
    · intro x hx y hy
      refine eq2 _ _ ((hB x y).trans ((near_agree N ((L + 1) * 2 ^ n - 1) (by omega) x y ?_ ?_).trans (hB' _ _).symm))
      · intro i; have := hx i; dsimp only at this; omega
      · intro i; have := hy i; dsimp only at this; omega
  · intro j hj v w
    refine ⟨(same_within_reach (F := fun i (x : Fin k → ZMod N) => (x i).valMinAbs.natAbs) ?_ 0 (fun i => by simp) ψ n L ?_ j hj v w).2, ?_⟩
    · intro i x y h; obtain ⟨l, c, r⟩ := (hB' x y).1 h
      have st : ∀ a : ZMod N, (a + 1).valMinAbs.natAbs ≤ a.valMinAbs.natAbs + 1 ∧ a.valMinAbs.natAbs ≤ (a + 1).valMinAbs.natAbs + 1 := by
        intro a
        have small1 : ∀ c : ℤ, ((c : ℤ) : ZMod N).valMinAbs.natAbs ≤ c.natAbs := by
          intro c; exact ZMod.natAbs_min_of_le_div_two N _ c (ZMod.coe_valMinAbs _) (ZMod.natAbs_valMinAbs_le _)
        constructor
        · have := small1 (a.valMinAbs + 1); push_cast at this; omega
        · have := small1 ((a + 1).valMinAbs - 1); push_cast at this; rw [add_sub_cancel_right] at this; omega
      by_cases e : i = l
      · subst e; dsimp only; rcases c with c | c
        · rw [c]; exact ⟨(st (x i)).2, (st (x i)).1⟩
        · rw [c]; exact ⟨(st (y i)).1, (st (y i)).2⟩
      · dsimp only; rw [r i e]; omega
    · intro x hx y hy
      refine eq2 _ _ ((hB' x y).trans (Iff.trans ?_ (hB _ _).symm))
      have := near_agree N ((L + 1) * 2 ^ n - 1) (by omega) (ψ x) (ψ y) (fun i => by have := hx i; dsimp only at this; show (x i).valMinAbs.natAbs ≤ _; omega) (fun i => by have := hy i; dsimp only at this; show (y i).valMinAbs.natAbs ≤ _; omega)
      rw [this]; have a := back x; have b := back y; simp only [φ] at a b; rw [a, b]
    · clear w; induction v with
      | item s => simp only [re]; rw [back]
      | fire u v iu iv => simp only [re]; rw [iu, iv]
/-- **3. That space is closed can be seen, in the end.** If two items are at most P steps apart and 2^n is P or more, they are at most 3 links apart at depth n. -/
theorem closed_shows (x : ℕ → S) (d P n : ℕ) (hd : 1 ≤ d) (hr : Row B m x (d + 1)) (all : d ≤ P) (late : P ≤ 2 ^ n) : ∃ k ≤ 3, Way (linked B m) (World B m n) k (.item (x 0)) (.item (x d)) := by
  obtain ⟨k, b, w⟩ := not_farther_any x d n hd hr
  refine ⟨k, ?_, w⟩
  have pos : 0 < 2 ^ n := Nat.pos_of_ne_zero (by positivity)
  exact Nat.le_of_mul_le_mul_right (by omega : k * 2 ^ n ≤ 3 * 2 ^ n) pos
/-- **4. What distances tell of a start is how it grows.** f counts the steps from a. Whatever start item is within L links at depth n was within (L + 1) 2^n - 1 steps; and whatever was within (L - 2) 2^n steps is within L links. -/
theorem reads_growth (self : ∀ v, B v v = 0) (sym : ∀ u v, B u v = B v u) (f : S → ℕ) (x : ℕ → S) (d n L : ℕ) (hd : 1 ≤ d) (hx : Shortest B m f x d) :
    (∀ k ≤ L, Way (linked B m) (World B m n) k (.item (x 0)) (.item (x d)) → d + 1 ≤ (L + 1) * 2 ^ n) ∧
    (d + 2 * 2 ^ n ≤ L * 2 ^ n → ∃ k ≤ L, Way (linked B m) (World B m n) k (.item (x 0)) (.item (x d))) := by
  have x0 := hx.2.1 0 (Nat.zero_le _); have xd := hx.2.1 d le_rfl
  constructor
  · intro k hk w; have := (not_nearer f hx.1 n k _ _ w (x 0) (x d) rfl rfl).2; rw [x0, xd, zero_add] at this
    exact this.trans (Nat.mul_le_mul_right _ (by omega))
  · intro h; obtain ⟨k, b, w⟩ := not_farther_any x d n hd (shortest_row self sym f x d hx)
    exact ⟨k, Nat.le_of_mul_le_mul_right (b.trans h) (Nat.pos_of_ne_zero (by positivity)), w⟩
end Large
#print axioms Large.same_within_reach
#print axioms Large.same_comparisons
#print axioms Large.endless_is_never_seen
#print axioms Large.closed_shows
#print axioms Large.reads_growth
