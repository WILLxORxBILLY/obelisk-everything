import Mathlib
/-! # What a ruler that is made in the net measures. Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 29, 2026.
V = the profiles, B = the comparison, S = the start items. s = 2^n, n = the depth. D, R = steps at the start. The bounds for the number of links L are D + 1 ≤ (L + 1) s (run 17, `Scale.not_nearer`) and L s ≤ D + 2 s (`not_farther_any` below). -/
open Finset
namespace Ruler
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
/-- **2. A kept ruler does not see the shrinking.** Its two ends are kept, R steps apart at the start. At depth n it has r links, and the measured distance has L. Then L / r is D / R, up to an error of at most 2 (D + R) / (r R). -/
theorem kept (s D R L r : ℕ) (hs : 1 ≤ s) (L1 : D + 1 ≤ (L + 1) * s) (L2 : L * s ≤ D + 2 * s) (r1 : R + 1 ≤ (r + 1) * s) (r2 : r * s ≤ R + 2 * s) :
    L * R ≤ r * D + 2 * R + D ∧ r * D ≤ L * R + 2 * D + R := by
  constructor
  · have a := Nat.mul_le_mul_right R L2
    have b := Nat.mul_le_mul_right D (Nat.le_of_succ_le r1)
    refine Nat.le_of_mul_le_mul_left (?_ : s * _ ≤ s * _) hs; nlinarith
  · have a := Nat.mul_le_mul_right D r2
    have b := Nat.mul_le_mul_right R (Nat.le_of_succ_le L1)
    refine Nat.le_of_mul_le_mul_left (?_ : s * _ ≤ s * _) hs; nlinarith
/-- **3. A fresh ruler sees it.** It is made anew in each round from the same number of links. One round later the measured distance has half as many links, up to 5. -/
theorem fresh (s D L L' : ℕ) (hs : 1 ≤ s) (L1 : D + 1 ≤ (L + 1) * s) (L2 : L * s ≤ D + 2 * s) (M1 : D + 1 ≤ (L' + 1) * (2 * s)) (M2 : L' * (2 * s) ≤ D + 2 * (2 * s)) : 2 * L' ≤ L + 5 ∧ L ≤ 2 * L' + 4 := by
  constructor
  · refine Nat.le_of_mul_le_mul_right (?_ : _ * s ≤ _ * s) hs; nlinarith
  · refine Nat.le_of_mul_le_mul_right (?_ : _ * s ≤ _ * s) hs; nlinarith
/-- **4. What growth would need.** Any ruler, also one that is changed: r links now, r' one round later. If its reading L / r at least doubles, then it has lost about three quarters of its links. -/
theorem growth_needs (L L' r r' : ℕ) (halves : 2 * L' ≤ L + 5) (doubles : 2 * L * r' ≤ L' * r) : 4 * L * r' ≤ (L + 5) * r := by
  have := Nat.mul_le_mul_right r halves; nlinarith
/-- **5. No distance ever grows,** whatever is added, also by a disclosure: a way that was there is still there, since things are kept. -/
theorem never_grows {T : Type*} (o : T → T → Prop) (A A' : Set T) (more : A ⊆ A') (k : ℕ) (u v : T) (h : Way o A k u v) : Way o A' k u v := by
  induction h with
  | stay a => exact .stay (more a)
  | step _ b c ih => exact .step ih (more b) c
end Ruler
#print axioms Ruler.not_farther_any
#print axioms Ruler.alike
#print axioms Ruler.kept
#print axioms Ruler.fresh
#print axioms Ruler.growth_needs
#print axioms Ruler.never_grows
