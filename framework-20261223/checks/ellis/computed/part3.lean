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
