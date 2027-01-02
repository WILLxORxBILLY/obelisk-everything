s{/-- \*\*7\. With a record: one way, one way, and two\.\*\*.*?(?=/-- \*\*8\.)}{/-- **7. With a record: one way, one way, and two.** Corner 0 is sure. 1, 2 are the ends of the thing, 3, 4 the ends of its record. The links fall into three sorts: p inside the thing and inside the record, s from the one to the other, t to the sure corner. Then the cell splits into four squares: the way between the sure corner and the open four, and three ways in the open layer, one for each way to pair the four. The pairing thing / record has its own number. The two others have one. -/
theorem with_a_record (d : Fin 5 → Fin 5 → ℝ) (p s t : ℝ) (h1 : d 1 2 = p) (h2 : d 3 4 = p) (c1 : d 1 3 = s) (c2 : d 1 4 = s) (c3 : d 2 3 = s) (c4 : d 2 4 = s) (t1 : d 0 1 = t) (t2 : d 0 2 = t) (t3 : d 0 3 = t) (t4 : d 0 4 = t) (x : Fin 5 → ℝ) (z : ∑ i, x i = 0) : Q d x = (t - s / 4 - p / 8) * x 0 ^ 2 + (s / 4 - p / 8) * (x 1 + x 2 - x 3 - x 4) ^ 2 + p / 8 * ((x 1 + x 3 - x 2 - x 4) ^ 2 + (x 1 + x 4 - x 2 - x 3) ^ 2) := by
  rw [Q, h1, h2, c1, c2, c3, c4, t1, t2, t3, t4, last x z]; ring
}s or die 1;
s{(/-! ## Lengths of the ten links)}{section axes
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
/-- **10. Three ways in the open layer are the three words of one cell.** w is sure, and a, b, u, v are open, each two other. Pair a with b, with u, or with v. These three are silent to w, so they can still be asked beside it, and each two of them are other. And the rest of each pairing is no new question: a + b and u + v differ by what all four make together, which is w and the kept thing. -/
theorem three_axes (self : ∀ x, B x x = 0) (sym : ∀ x y, B x y = B y x) (w a b u v : V) (wa : B w a = 1) (wb : B w b = 1) (wu : B w u = 1) (wv : B w v = 1) (ab : B a b = 1) (au : B a u = 1) (av : B a v = 1) (bu : B b u = 1) (bv : B b v = 1) (uv : B u v = 1) : (B w (a + b) = 0 ∧ B w (a + u) = 0 ∧ B w (a + v) = 0) ∧ (B (a + b) (a + u) = 1 ∧ B (a + b) (a + v) = 1 ∧ B (a + u) (a + v) = 1) ∧ ∀ J, w + a + b + u + v = J → u + v = a + b + (w + J) ∧ b + v = a + u + (w + J) ∧ b + u = a + v + (w + J) := by
  have t : (1 : ZMod 2) + 1 = 0 := rfl
  have tw : ∀ x : V, x + x = 0 := fun x => by
    have h : (2 : ZMod 2) • x = 0 := by rw [show (2 : ZMod 2) = 0 from rfl, zero_smul]
    rwa [two_smul] at h
  refine ⟨⟨by rw [map_add, wa, wb, t], by rw [map_add, wa, wu, t], by rw [map_add, wa, wv, t]⟩, ⟨?_, ?_, ?_⟩, fun J hJ => ?_⟩
  · simp only [map_add, LinearMap.add_apply, self, sym b a, ab, au, bu]; decide
  · simp only [map_add, LinearMap.add_apply, self, sym b a, ab, av, bv]; decide
  · simp only [map_add, LinearMap.add_apply, self, sym u a, au, av, uv]; decide
  · subst hJ
    refine ⟨?_, ?_, ?_⟩
    · rw [show a + b + (w + (w + a + b + u + v)) = (w + w) + (a + a) + (b + b) + (u + v) by abel, tw, tw, tw]; simp
    · rw [show a + u + (w + (w + a + b + u + v)) = (w + w) + (a + a) + (u + u) + (b + v) by abel, tw, tw, tw]; simp
    · rw [show a + v + (w + (w + a + b + u + v)) = (w + w) + (a + a) + (v + v) + (b + u) by abel, tw, tw, tw]; simp
end axes
/-- **11. The sign from shares.** t: how much there is in all, along the sure corner. x, y, z: how the answers to the three words lean. Ask any mixture n of the three (a step of length 1). Its share is (t + n · v) / 2. No share is below nothing, for every n, just when t is at least 0 and x² + y² + z² is at most t². That is a cone with one against three, step 27's. -/
theorem shares_make_a_cone (t x y z : ℝ) : (∀ a b c : ℝ, a ^ 2 + b ^ 2 + c ^ 2 = 1 → 0 ≤ t + (a * x + b * y + c * z)) ↔ 0 ≤ t ∧ 0 ≤ t ^ 2 - x ^ 2 - y ^ 2 - z ^ 2 := by
  constructor
  · intro h
    have t0 : 0 ≤ t := by have p := h 1 0 0 (by norm_num); have q := h (-1) 0 0 (by norm_num); linarith
    refine ⟨t0, ?_⟩
    by_cases n : x ^ 2 + y ^ 2 + z ^ 2 = 0
    · nlinarith [sq_nonneg t]
    have pos : 0 < x ^ 2 + y ^ 2 + z ^ 2 := lt_of_le_of_ne (by positivity) (Ne.symm n)
    set r := Real.sqrt (x ^ 2 + y ^ 2 + z ^ 2) with hr
    have r0 : 0 < r := Real.sqrt_pos.2 pos
    have r2 : r ^ 2 = x ^ 2 + y ^ 2 + z ^ 2 := Real.sq_sqrt pos.le
    have k := h (-x / r) (-y / r) (-z / r) (by field_simp; linarith)
    have e : t + (-x / r * x + -y / r * y + -z / r * z) = t - r := by field_simp; linarith
    rw [e] at k; nlinarith
  · rintro ⟨t0, c⟩ a b c' n
    nlinarith [sq_nonneg (a * y - b * x), sq_nonneg (a * z - c' * x), sq_nonneg (b * z - c' * y), abs_le_of_sq_le_sq' (show (a * x + b * y + c' * z) ^ 2 ≤ t ^ 2 by nlinarith [sq_nonneg (a * y - b * x), sq_nonneg (a * z - c' * x), sq_nonneg (b * z - c' * y)]) t0]
$1} or die 2;
s/(#print axioms Corner\.marked_is_time\n)/$1#print axioms Corner.three_axes\n#print axioms Corner.shares_make_a_cone\n/ or die 3;
