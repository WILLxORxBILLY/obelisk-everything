import Mathlib
/-! # The bare law halves every distance. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 28, 2026.
V = the profiles, B = the comparison, S = the start items. Any start, any number of planes, also an endless one. No lists of cases. -/
open Finset
namespace Scale
variable {S V : Type*} [AddCommGroup V] [Module (ZMod 2) V] {B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2} {m : S → V}
/-- a derivation (F13), as in `Speed.lean` -/
inductive D (S : Type*) | item : S → D S | fire : D S → D S → D S
def mean (m : S → V) : D S → V | .item s => m s | .fire u v => mean m u + mean m v
def Made (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) : D S → Prop | .item _ => True | .fire u v => Made B m u ∧ Made B m v ∧ B (mean m u) (mean m v) = 1
def From (s : S) : D S → Prop | .item t => s = t | .fire u v => From s u ∨ From s v
def depth : D S → ℕ | .item _ => 0 | .fire u v => max (depth u) (depth v) + 1
theorem bit (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide
/-- **1. Size cannot be read from a meaning.** x and [[x, y], y] have one meaning. The first has no firing in it, the second has two. -/
theorem same_meaning (x y : S) : mean m (.fire (.fire (.item x) (.item y)) (.item y)) = mean m (.item x) := by
  simp only [mean]; rw [add_assoc, ← two_smul (ZMod 2) (m y), show (2 : ZMod 2) = 0 from rfl, zero_smul, add_zero]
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
/-- a way of k links from u to v in the world of depth n: each next item is made, at depth n at most, and other to the one before -/
inductive Way (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) (n : ℕ) : ℕ → D S → D S → Prop
  | stay {u} : Made B m u → depth u ≤ n → Way B m n 0 u u
  | step {k u v w} : Way B m n k u v → Made B m w → depth w ≤ n → B (mean m v) (mean m w) = 1 → Way B m n (k + 1) u w
/-- **2. Not nearer than that.** At depth n, two start items d links apart in the start are k links apart, with d + 1 ≤ (k + 1) · 2^n. For every start, also an endless one. -/
theorem not_nearer (f : S → ℕ) (hf : Counts B m f) (n k : ℕ) (u v : D S) (h : Way B m n k u v) : ∀ s t, From s u → From t v → f s + 1 ≤ f t + (k + 1) * 2 ^ n ∧ f t + 1 ≤ f s + (k + 1) * 2 ^ n := by
  have le : ∀ w : D S, depth w ≤ n → 2 ^ depth w ≤ 2 ^ n := fun w hw => Nat.pow_le_pow_right (by norm_num) hw
  induction h with
  | @stay u hu du => intro s t hs ht; have a := small f hf u hu s t hs ht; have b := small f hf u hu t s ht hs; have := le u du; constructor <;> omega
  | @step k u v w _ hw dw b ih =>
    intro s t hs ht
    obtain ⟨x, y, hx, hy, l⟩ := link v w b
    have ⟨l1, l2⟩ := hf x y l
    have ⟨i1, i2⟩ := ih s x hs hx
    have a := small f hf w hw y t hy ht; have c := small f hf w hw t y ht hy
    have := le w dw
    have e : (k + 1 + 1) * 2 ^ n = (k + 1) * 2 ^ n + 2 ^ n := by ring
    constructor <;> omega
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
/-- **3. Not farther than that.** A row of K · 2^n items (n at least 1): at depth n there is a way of K + 1 links from its first item to its last. By 2 it has at least K - 1. So the row that was K · 2^n long is now about K long. -/
theorem not_farther (r : ℕ → S) (n K : ℕ) (hn : 1 ≤ n) (hK : 1 ≤ K) (hr : Row B m r (K * 2 ^ n)) : Way B m n (K + 1) (.item (r 0)) (.item (r (K * 2 ^ n - 1))) := by
  have two : 2 ≤ 2 ^ n := by calc 2 = 2 ^ 1 := rfl
                              _ ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) hn
  have go : ∀ J, 1 ≤ J → J ≤ K → ∃ w, Way B m n J (.item (r 0)) w ∧ mean m w = ∑ k ∈ range (2 ^ n), m (r ((J - 1) * 2 ^ n + k)) := by
    intro J h1; induction J, h1 using Nat.le_induction with
    | base =>
      intro _
      have fit : 0 + 2 ^ n ≤ K * 2 ^ n := by nlinarith
      obtain ⟨w, mw, dw, ew⟩ := stretch r _ hr n 0 fit
      refine ⟨w, .step (.stay trivial (Nat.zero_le _)) mw dw.le ?_, by rw [ew]; simp⟩
      rw [ew]; simp only [mean, map_sum, zero_add]
      rw [sum_eq_single 1]
      · rw [hr _ _ (by omega) (by omega), if_pos (by omega)]
      · intro b hb hne; rw [mem_range] at hb; rw [hr _ _ (by omega) (by omega), if_neg (by omega)]
      · intro h; exact absurd (mem_range.2 (by omega)) h
    | succ J hJ ih =>
      intro hle
      obtain ⟨u, wu, eu⟩ := ih (by omega)
      have fit : J * 2 ^ n + 2 ^ n ≤ K * 2 ^ n := by nlinarith
      obtain ⟨w, mw, dw, ew⟩ := stretch r _ hr n (J * 2 ^ n) fit
      have e : (J - 1) * 2 ^ n + 2 ^ n = J * 2 ^ n := by obtain ⟨J', rfl⟩ : ∃ J', J = J' + 1 := ⟨J - 1, by omega⟩
                                                         simp; ring
      refine ⟨w, .step wu mw dw.le ?_, by rw [ew]; simp⟩
      rw [eu, ew]; have := touch r _ hr ((J - 1) * 2 ^ n) (2 ^ n) (2 ^ n) (by omega) (by omega) (by omega)
      rwa [e] at this
  obtain ⟨w, ww, ew⟩ := go K hK le_rfl
  have e : (K - 1) * 2 ^ n + 2 ^ n = K * 2 ^ n := by obtain ⟨K', rfl⟩ : ∃ K', K = K' + 1 := ⟨K - 1, by omega⟩
                                                     simp; ring
  refine .step ww trivial (Nat.zero_le _) ?_
  rw [ew]; simp only [mean, map_sum, LinearMap.sum_apply]
  rw [sum_eq_single (2 ^ n - 2)]
  · rw [hr _ _ (by omega) (by omega), if_pos (by omega)]
  · intro b hb hne; rw [mem_range] at hb; rw [hr _ _ (by omega) (by omega), if_neg (by omega)]
  · intro h; exact absurd (mem_range.2 (by omega)) h
/-- **4. The least limit is one bit:** no made item fires. Then every item has depth 1 at most, so 2 holds with n = 1 for ever: two start items d links apart stay k links apart, with d + 1 ≤ 2 (k + 1). -/
def StartOnly : D S → Prop | .item _ => True | .fire (.item _) (.item _) => True | .fire _ _ => False
theorem one_bit (w : D S) (h : StartOnly w) : depth w ≤ 1 := by
  match w, h with
  | .item _, _ => simp [depth]
  | .fire (.item _) (.item _), _ => simp [depth]
/-- **5. A list of cells: distance counts walls.** c s = the cell of s, and links lead only to the same cell or the next. If each item is made inside one cell, then a way of k links passes at most k walls. -/
inductive CellWay (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (m : S → V) (c : S → ℕ) : ℕ → D S → D S → Prop
  | stay {u} : (∀ s t, From s u → From t u → c s = c t) → CellWay B m c 0 u u
  | step {k u v w} : CellWay B m c k u v → (∀ s t, From s w → From t w → c s = c t) → B (mean m v) (mean m w) = 1 → CellWay B m c (k + 1) u w
theorem walls (c : S → ℕ) (hc : Counts B m c) (k : ℕ) (u v : D S) (h : CellWay B m c k u v) : ∀ s t, From s u → From t v → c s ≤ c t + k ∧ c t ≤ c s + k := by
  induction h with
  | stay hu => intro s t hs ht; rw [hu s t hs ht]; exact ⟨le_rfl, le_rfl⟩
  | @step k u v w _ hw b ih =>
    intro s t hs ht
    obtain ⟨x, y, hx, hy, l⟩ := link v w b
    have ⟨l1, l2⟩ := hc x y l; have ⟨i1, i2⟩ := ih s x hs hx; have e := hw y t hy ht
    constructor <;> omega
end Scale
#print axioms Scale.same_meaning
#print axioms Scale.not_nearer
#print axioms Scale.not_farther
#print axioms Scale.one_bit
#print axioms Scale.walls
