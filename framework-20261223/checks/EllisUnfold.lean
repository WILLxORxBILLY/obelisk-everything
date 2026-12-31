import Mathlib
/-! # What lets places unfold one after another? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 31, 2026. -/
namespace Unfold
section register
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
theorem two (z : V) : z + z = 0 := by rw [← two_smul (ZMod 2) z, show (2 : ZMod 2) = 0 by decide, zero_smul]
/-- what is there after t beats: all is kept, and all that is ready fires -/
inductive By (start : Set V) : ℕ → V → Prop
  | given {x} (h : x ∈ start) : By start 0 x
  | kept {t x} (h : By start t x) : By start (t + 1) x
  | turned {t x y} (hx : By start t x) (hy : By start t y) : By start (t + 1) (x + B x y • y)
/-- **1. No faster than doubling.** After t beats each thing is a sum of at most 2^t items of the start. -/
theorem doubling {start : Set V} {t : ℕ} {x : V} (h : By B start t x) : ∃ m : Multiset V, (∀ z ∈ m, z ∈ start) ∧ m.card ≤ 2 ^ t ∧ m.sum = x := by
  induction h with
  | @given x h => exact ⟨{x}, by simpa using h, by simp, by simp⟩
  | kept _ ih => obtain ⟨m, a, b, c⟩ := ih; exact ⟨m, a, b.trans (Nat.pow_le_pow_right two_pos (Nat.le_succ _)), c⟩
  | @turned t x y _ _ ix iy =>
    obtain ⟨m, a, b, c⟩ := ix; obtain ⟨m', a', b', c'⟩ := iy
    have z : B x y = 0 ∨ B x y = 1 := by generalize B x y = q; revert q; decide
    rcases z with z | z
    · exact ⟨m, a, b.trans (Nat.pow_le_pow_right two_pos (Nat.le_succ _)), by simp [z, c]⟩
    · refine ⟨m + m', fun w hw => (Multiset.mem_add.1 hw).elim (a w) (a' w), ?_, by simp [z, c, c']⟩
      rw [Multiset.card_add, pow_succ]; omega
/-! ## A start in which all are next to all -/
variable {ι : Type*} [DecidableEq ι]
/-- the items of the start as points, and one point more, which is nothing -/
def pt (x : ι → V) : Option ι → V | none => 0 | some i => x i
def g (a b : Option ι) : ZMod 2 := if a = b ∨ a = none ∨ b = none then 0 else 1
theorem val (alt : ∀ x, B x x = 0) (x : ι → V) (all : ∀ i j, i ≠ j → B (x i) (x j) = 1) (a b : Option ι) : B (pt x a) (pt x b) = g a b := by
  rcases a with _ | a <;> rcases b with _ | b <;> simp [pt, g]
  by_cases h : a = b
  · subst h; simp [alt]
  · simp [h, all a b h]
theorem g_apart {a b c d : Option ι} (ac : a ≠ c) (ad : a ≠ d) (bc : b ≠ c) (bd : b ≠ d) (ab : a ≠ b) (cd : c ≠ d) : g a c + g b c + (g a d + g b d) = 0 := by
  have t : (1 : ZMod 2) + 1 = 0 := by decide
  unfold g
  by_cases ha : a = none
  · subst ha; have hb := ab.symm; have hc := ac.symm; have hd := ad.symm; simp [hb, hc, hd, bc, bd, t]
  · by_cases hb : b = none
    · subst hb; have hc := bc.symm; have hd := bd.symm; simp [ha, hc, hd, ac, ad, t]
    · by_cases hc : c = none
      · subst hc; have hd := cd.symm; simp [ha, hb, hd, ad, bd, t]
      · by_cases hd : d = none
        · subst hd; simp [ha, hb, hc, ac, bc, t]
        · simp [ha, hb, hc, hd, ac, ad, bc, bd, t]
theorem g_one {a b d : Option ι} (ab : a ≠ b) (ad : a ≠ d) (bd : b ≠ d) : g a a + g b a + (g a d + g b d) = 1 := by
  have t : (1 : ZMod 2) + 1 = 0 := by decide
  unfold g
  by_cases ha : a = none
  · subst ha; simp [ab.symm, ad.symm, bd]
  · by_cases hb : b = none
    · subst hb; simp [ha, ad, bd.symm]
    · by_cases hd : d = none
      · subst hd; simp [ha, hb, ab.symm]
      · simp [ha, hb, hd, ab.symm, ad, bd, t]
/-- two pairs of points are other just when they share one point -/
theorem pairs (alt : ∀ x, B x x = 0) (x : ι → V) (all : ∀ i j, i ≠ j → B (x i) (x j) = 1) {a b c d : Option ι} (ab : a ≠ b) (cd : c ≠ d) :
    (B (pt x a + pt x b) (pt x c + pt x d) = 0) ∨ (∃ s e f, e ≠ f ∧ s ≠ e ∧ s ≠ f ∧ (s = a ∨ s = b) ∧ pt x a + pt x b = pt x s + pt x e ∧ pt x c + pt x d = pt x s + pt x f ∧ B (pt x a + pt x b) (pt x c + pt x d) = 1) := by
  have E : ∀ a b c d : Option ι, B (pt x a + pt x b) (pt x c + pt x d) = g a c + g b c + (g a d + g b d) := fun a b c d => by simp only [map_add, LinearMap.add_apply, val B alt x all]
  have one : ∀ a b d : Option ι, a ≠ b → a ≠ d → b ≠ d → B (pt x a + pt x b) (pt x a + pt x d) = 1 := fun a b d h1 h2 h3 => by rw [E]; exact g_one h1 h2 h3
  by_cases ac : a = c
  · subst ac
    by_cases bd : b = d
    · subst bd; left; exact alt _
    · right; exact ⟨a, b, d, bd, ab, cd, Or.inl rfl, rfl, rfl, one a b d ab cd bd⟩
  · by_cases ad : a = d
    · subst ad
      by_cases bc : b = c
      · subst bc; left; rw [add_comm (pt x b)]; exact alt _
      · right; refine ⟨a, b, c, bc, ab, ac, Or.inl rfl, rfl, add_comm _ _, ?_⟩; rw [add_comm (pt x c)]; exact one a b c ab ac bc
    · by_cases bc : b = c
      · subst bc; right; refine ⟨b, a, d, ad, ab.symm, cd, Or.inr rfl, add_comm _ _, rfl, ?_⟩; rw [add_comm (pt x a)]; exact one b a d ab.symm cd ad
      · by_cases bd : b = d
        · subst bd; right; refine ⟨b, a, c, ac, ab.symm, bc, Or.inr rfl, add_comm _ _, add_comm _ _, ?_⟩; rw [add_comm (pt x a), add_comm (pt x c)]; exact one b a c ab.symm bc ac
        · left; rw [E]; exact g_apart ac ad bc bd ab cd
/-- **2. All at once.** From a start in which all are next to all, all that is ever made is there after one beat: it is an item of the start, or the sum of two. -/
theorem one_beat (alt : ∀ x, B x x = 0) (x : ι → V) (all : ∀ i j, i ≠ j → B (x i) (x j) = 1) {t : ℕ} {z : V} (h : By B (Set.range x) t z) : (∃ a b : Option ι, a ≠ b ∧ z = pt x a + pt x b) ∧ By B (Set.range x) 1 z := by
  have shape : ∃ a b : Option ι, a ≠ b ∧ z = pt x a + pt x b := by
    induction h with
    | given h => obtain ⟨i, rfl⟩ := h; exact ⟨some i, none, by simp, by simp [pt]⟩
    | kept _ ih => exact ih
    | turned _ _ ix iy =>
      obtain ⟨a, b, ab, rfl⟩ := ix; obtain ⟨c, d, cd, rfl⟩ := iy
      rcases pairs B alt x all ab cd with o | ⟨s, e, f, ef, _, _, _, h1, h2, o⟩
      · exact ⟨a, b, ab, by rw [o]; simp⟩
      · refine ⟨e, f, ef, ?_⟩; rw [o, one_smul, h1, h2, show pt x s + pt x e + (pt x s + pt x f) = (pt x s + pt x s) + (pt x e + pt x f) by abel, two, zero_add]
  refine ⟨shape, ?_⟩
  obtain ⟨a, b, ab, rfl⟩ := shape
  rcases a with _ | a <;> rcases b with _ | b
  · exact absurd rfl ab
  · simpa [pt] using By.kept (B := B) (By.given (Set.mem_range_self b))
  · simpa [pt] using By.kept (B := B) (By.given (Set.mem_range_self a))
  · have ne : a ≠ b := fun h => ab (by rw [h])
    have := By.turned (B := B) (By.given (Set.mem_range_self (f := x) a)) (By.given (Set.mem_range_self (f := x) b))
    rw [all a b ne, one_smul] at this; exact this
/-- **3. Never a plane from it.** Of three things made from it that are all next to q, and silent to each other, two are the same. In a plane or a cube each inner place has three different ones. -/
theorem no_plane (alt : ∀ x, B x x = 0) (x : ι → V) (all : ∀ i j, i ≠ j → B (x i) (x j) = 1) (q p₁ p₂ p₃ : V) (hq : ∃ t, By B (Set.range x) t q) (h₁ : ∃ t, By B (Set.range x) t p₁) (h₂ : ∃ t, By B (Set.range x) t p₂) (h₃ : ∃ t, By B (Set.range x) t p₃)
    (n₁ : B q p₁ = 1) (n₂ : B q p₂ = 1) (n₃ : B q p₃ = 1) (s₁₂ : B p₁ p₂ = 0) (s₁₃ : B p₁ p₃ = 0) (s₂₃ : B p₂ p₃ = 0) : p₁ = p₂ ∨ p₁ = p₃ ∨ p₂ = p₃ := by
  obtain ⟨_, hq⟩ := hq; obtain ⟨a, b, ab, rfl⟩ := (one_beat B alt x all hq).1
  have form : ∀ p, (∃ t, By B (Set.range x) t p) → B (pt x a + pt x b) p = 1 → ∃ s f, s ≠ f ∧ (s = a ∨ s = b) ∧ p = pt x s + pt x f := by
    rintro p ⟨_, hp⟩ n; obtain ⟨c, d, cd, rfl⟩ := (one_beat B alt x all hp).1
    rcases pairs B alt x all ab cd with o | ⟨s, _, f, _, _, sf, hs, _, h2, _⟩
    · rw [o] at n; exact absurd n (by decide)
    · exact ⟨s, f, sf, hs, h2⟩
  have same : ∀ s f f' : Option ι, s ≠ f → s ≠ f' → B (pt x s + pt x f) (pt x s + pt x f') = 0 → f = f' := by
    intro s f f' h1 h2 o; by_contra ne
    have := g_one h1 h2 ne
    rw [show B (pt x s + pt x f) (pt x s + pt x f') = g s s + g f s + (g s f' + g f f') by simp only [map_add, LinearMap.add_apply, val B alt x all], this] at o
    exact absurd o (by decide)
  obtain ⟨s₁, f₁, u₁, v₁, rfl⟩ := form _ h₁ n₁; obtain ⟨s₂, f₂, u₂, v₂, rfl⟩ := form _ h₂ n₂; obtain ⟨s₃, f₃, u₃, v₃, rfl⟩ := form _ h₃ n₃
  have : s₁ = s₂ ∨ s₁ = s₃ ∨ s₂ = s₃ := by rcases v₁ with rfl | rfl <;> rcases v₂ with rfl | rfl <;> rcases v₃ with rfl | rfl <;> simp
  rcases this with rfl | rfl | rfl
  · left; rw [same _ _ _ u₁ u₂ s₁₂]
  · right; left; rw [same _ _ _ u₁ u₃ s₁₃]
  · right; right; rw [same _ _ _ u₂ u₃ s₂₃]
end register
/-! ## With lengths: room -/
/-- **4. How many births.** If links keep their length b while space grows, there are (a / b)³ places. So for each place there are 3 a' / a new ones per tick. -/
theorem births (a : ℝ → ℝ) (a' b t : ℝ) (hb : b ≠ 0) (ha : a t ≠ 0) (h : HasDerivAt a a' t) : HasDerivAt (fun s => (a s / b) ^ 3) (3 * (a' / a t) * (a t / b) ^ 3) t := by
  have := (h.div_const b).pow 3; convert this using 1; field_simp; ring
/-- **5. Matter calls them.** With the law of growing space, 3 (a'/a)² = r for flat space, r = all density with what an empty cell holds: (births for each place and tick)² = 3 r. -/
theorem births_law (H r : ℝ) (law : 3 * H ^ 2 = r) : (3 * H) ^ 2 = 3 * r := by linarith [show (3 * H) ^ 2 = 3 * (3 * H ^ 2) by ring]
/-- **6. A steady birth rate is the number of the empty cell.** If each place has q new ones per tick, always, then the edge grows as e^(q t / 3), and that is just the law for nothing but an empty cell that holds k = q² / 3. -/
theorem steady (q t : ℝ) : HasDerivAt (fun s => Real.exp (q * s / 3)) (q / 3 * Real.exp (q * t / 3)) t ∧ 3 * ((q / 3 * Real.exp (q * t / 3)) / Real.exp (q * t / 3)) ^ 2 = q ^ 2 / 3 := by
  constructor
  · have := (((hasDerivAt_id t).const_mul q).div_const 3).exp; convert this using 1; simp; ring
  · rw [mul_div_assoc, div_self (Real.exp_pos _).ne']; ring
end Unfold
#print axioms Unfold.doubling
#print axioms Unfold.one_beat
#print axioms Unfold.no_plane
#print axioms Unfold.births
#print axioms Unfold.births_law
#print axioms Unfold.steady
