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
