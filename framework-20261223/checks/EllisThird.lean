import Mathlib
/-! # What must a law read of a third thing, so that all clocks slow alike near a crowd? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026.
V = the meanings, B = the comparison. A clock that keeps to itself is a pair h, y that are other; its last thing goes to and fro between h and h + y (`Clock.lean`). c = a third thing. -/
namespace Third
variable {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2)
theorem bit (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide
/-- c touches the clock h, y: it is other to one of its things -/
def Touches (c h y : V) : Prop := B c h = 1 ∨ B c y = 1
/-- **1. A clock keeps its crowd.** What touches it before a tick touches it after. -/
theorem keeps_its_crowd (c h y : V) : Touches B c (h + y) y ↔ Touches B c h y := by
  unfold Touches; rw [map_add]; rcases bit (B c h) with a | a <;> rcases bit (B c y) with b | b <;> rw [a, b] <;> decide
/-- one pair x, y of which c is other to something: it holds s, silent to c, and t, other to c, and s and t are other -/
theorem split (sym : ∀ u v, B u v = B v u) (self : ∀ v, B v v = 0) (c x y : V) (o : B x y = 1) (h : Touches B c x y) (z : V) (zx : B z x = 0) (zy : B z y = 0) :
    ∃ s t, B s t = 1 ∧ B c s = 0 ∧ B c t = 1 ∧ B z s = 0 ∧ B z t = 0 := by
  rcases bit (B c x) with a | a <;> rcases bit (B c y) with b | b
  · rcases h with h | h <;> simp_all
  · exact ⟨x, y, o, a, b, zx, zy⟩
  · exact ⟨y, x, by rw [sym]; exact o, b, a, zy, zx⟩
  · exact ⟨x + y, y, by rw [map_add, LinearMap.add_apply, o, self, add_zero], by rw [map_add, a, b]; decide, b, by rw [map_add, zx, zy, add_zero], zy⟩
/-- **2. Nothing touches every clock.** Take two pairs x, y and x', y' that are silent to each other. Whatever c is, there is a clock made of their meanings that c does not touch. So a law that reads c by comparing it with the clock does not slow all clocks. -/
theorem nothing_touches_all (sym : ∀ u v, B u v = B v u) (self : ∀ v, B v v = 0) (x y x' y' : V) (o : B x y = 1) (o' : B x' y' = 1)
    (a : B x x' = 0) (b : B x y' = 0) (d : B y x' = 0) (e : B y y' = 0) (c : V) : ∃ h k, B h k = 1 ∧ ¬ Touches B c h k := by
  by_cases t1 : Touches B c x y
  · by_cases t2 : Touches B c x' y'
    · -- from the second pair, seen from x and from y; then from the first pair, seen from what was found
      have key : ∃ s' t', B s' t' = 1 ∧ B c s' = 0 ∧ B c t' = 1 ∧ (B x s' = 0 ∧ B y s' = 0) ∧ (B x t' = 0 ∧ B y t' = 0) := by
        rcases bit (B c x') with p | p <;> rcases bit (B c y') with q | q
        · rcases t2 with h | h <;> simp_all
        · exact ⟨x', y', o', p, q, ⟨a, d⟩, ⟨b, e⟩⟩
        · exact ⟨y', x', by rw [sym]; exact o', q, p, ⟨b, e⟩, ⟨a, d⟩⟩
        · exact ⟨x' + y', y', by rw [map_add, LinearMap.add_apply, o', self, add_zero], by rw [map_add, p, q]; decide, q, ⟨by rw [map_add, a, b, add_zero], by rw [map_add, d, e, add_zero]⟩, ⟨b, e⟩⟩
      obtain ⟨s', t', _, _, ct', _, ⟨xt, yt⟩⟩ := key
      obtain ⟨s, t, st, cs, ct, zs, _⟩ := split B sym self c x y o t1 t' (by rw [sym]; exact xt) (by rw [sym]; exact yt)
      refine ⟨s, t + t', by rw [map_add, st, sym s t', zs, add_zero], ?_⟩
      rintro (h | h)
      · rw [cs] at h; exact absurd h (by decide)
      · rw [map_add, ct, ct'] at h; exact absurd h (by decide)
    · exact ⟨x', y', o', t2⟩
  · exact ⟨x, y, o, t1⟩
/-- **3. An open line cannot be slowed alike.** Let a law give each act of a thing the same rate: w in one place, w' in another. A clock that keeps to itself has 2 acts, an open line has as many as the crowd, c or c'. If the two kinds are slowed by one factor, the crowds are equal. -/
theorem open_lines_differ (w w' : ℚ) (c c' : ℕ) (hw : 0 < w) (hw' : 0 < w') (alike : (c * w) / (c' * w') = (2 * w) / (2 * w')) (hc : 0 < c') : c = c' := by
  have h : (0 : ℚ) < c' := by exact_mod_cast hc
  rw [div_eq_div_iff (by positivity) (by positivity)] at alike
  have p : (0 : ℚ) < 2 * w * w' := by positivity
  have : (c : ℚ) = c' := by nlinarith [mul_left_cancel₀ p.ne' (show 2 * w * w' * (c : ℚ) = 2 * w * w' * c' by linarith)]
  exact_mod_cast this
/-! ## Near: by ways of links, and not by comparing with the clock -/
inductive Way {T : Type*} (o : T → T → Prop) : ℕ → T → T → Prop
  | stay (u) : Way o 0 u u
  | step {k u v w} : Way o k u v → o v w → Way o (k + 1) u w
def Within {T : Type*} (o : T → T → Prop) (L : ℕ) (u v : T) : Prop := ∃ k ≤ L, Way o k u v
theorem joined {T : Type*} (o : T → T → Prop) {j k : ℕ} {u v w : T} (a : Way o j u v) (b : Way o k v w) : Way o (j + k) u w := by
  induction b with
  | stay => exact a
  | step _ l ih => exact .step (ih a) l
/-- **4. What is near one clock is near its neighbours.** Two clocks d links apart: whatever is within L links of the one is within L + d of the other. So a law that reads how many things are near treats clocks at one place alike, up to the edge. -/
theorem near_alike {T : Type*} [Fintype T] (o : T → T → Prop) (u u' : T) (d L : ℕ) (h : Within o d u' u) [DecidablePred (Within o L u)] [DecidablePred (Within o (L + d) u')] :
    (Finset.univ.filter (Within o L u)).card ≤ (Finset.univ.filter (Within o (L + d) u')).card := by
  apply Finset.card_le_card; intro v hv
  simp only [Finset.mem_filter, Finset.mem_univ, true_and] at *
  obtain ⟨j, hj, a⟩ := h; obtain ⟨k, hk, b⟩ := hv
  exact ⟨j + k, by omega, joined o a b⟩
/-- **5. One number.** Let f n be the factor by which n near things slow a clock, and let two crowds slow it by the product of their factors. Then f n is the n-th power of one number. -/
theorem one_number (f : ℕ → ℝ) (one : f 0 = 1) (adds : ∀ a b, f (a + b) = f a * f b) : ∀ n, f n = f 1 ^ n := by
  intro n; induction n with
  | zero => simpa using one
  | succ n ih => rw [adds, ih, pow_succ]
end Third
#print axioms Third.keeps_its_crowd
#print axioms Third.nothing_touches_all
#print axioms Third.open_lines_differ
#print axioms Third.near_alike
#print axioms Third.one_number
