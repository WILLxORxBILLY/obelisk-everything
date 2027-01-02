namespace SO
def tri (D r : Nat) : Nat := 3 * r % D
def rt (D j : Nat) : Nat → Nat
  | 0 => j % D
  | t + 1 => tri D (rt D j t)
def hb (M r : Nat) : Nat := 4 * r / M
def Ac (M r : Nat) : Nat := 4 * r % M
def dg (M r : Nat) : Nat := 3 * Ac M r / M
def cell (D r : Nat) : Nat := 18 * r / D

theorem dm (x M q a : Nat) (hM : 0 < M) (ha : a < M) (hx : x = a + q * M) : x / M = q ∧ x % M = a := by
  subst hx
  constructor
  · rw [Nat.add_mul_div_right _ _ hM, Nat.div_eq_of_lt ha, Nat.zero_add]
  · rw [Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt ha]

theorem code_facts (M r : Nat) (hM : 0 < M) : 4 * r = Ac M r + hb M r * M ∧ Ac M r < M ∧
    3 * Ac M r = 3 * Ac M r % M + dg M r * M ∧ 3 * Ac M r % M < M := by
  have h1 := Nat.div_add_mod (4 * r) M
  have h2 := Nat.div_add_mod (3 * Ac M r) M
  refine ⟨?_, Nat.mod_lt _ hM, ?_, Nat.mod_lt _ hM⟩
  · show 4 * r = 4 * r % M + 4 * r / M * M
    rw [Nat.mul_comm (4 * r / M)]; omega
  · show 3 * Ac M r = 3 * Ac M r % M + 3 * Ac M r / M * M
    rw [Nat.mul_comm (3 * Ac M r / M)]; omega

theorem hb_lt (M D r : Nat) (hD : M = 2 * D) (hr : r < D) : hb M r < 2 :=
  (Nat.div_lt_iff_lt_mul (by omega)).mpr (by omega)
theorem dg_lt (M r : Nat) (hM : 0 < M) : dg M r < 3 :=
  (Nat.div_lt_iff_lt_mul hM).mpr (by have := Nat.mod_lt (4 * r) hM; unfold Ac; omega)

theorem tri_code (M D r : Nat) (hD : M = 2 * D) (hr : r < D) :
    hb M (tri D r) = (hb M r + dg M r) % 2 ∧ Ac M (tri D r) = 3 * Ac M r % M := by
  have hDp : 0 < D := by omega
  have hM : 0 < M := by omega
  obtain ⟨f1, f2, f3, f4⟩ := code_facts M r hM
  have hb1 := hb_lt M D r hD hr
  have hd1 := dg_lt M r hM
  have t1 := Nat.div_add_mod (3 * r) D
  have hu : 3 * r / D < 3 := (Nat.div_lt_iff_lt_mul hDp).mpr (by omega)
  have hw := Nat.mod_lt (3 * r) hDp
  have key : 4 * tri D r = 3 * Ac M r % M + ((hb M r + dg M r) % 2) * M := by
    unfold tri
    generalize 3 * r / D = u at t1 hu
    generalize 3 * r % D = w at t1 hw ⊢
    generalize hb M r = h at f1 hb1 ⊢
    generalize dg M r = e at f3 hd1 ⊢
    generalize Ac M r = a at f1 f2 f3 f4 ⊢
    generalize 3 * a % M = a1 at f3 f4 ⊢
    rcases (show h = 0 ∨ h = 1 by omega) with rfl | rfl <;>
    rcases (show e = 0 ∨ e = 1 ∨ e = 2 by omega) with rfl | rfl | rfl <;>
    rcases (show u = 0 ∨ u = 1 ∨ u = 2 by omega) with rfl | rfl | rfl <;> omega
  have hq : (hb M r + dg M r) % 2 < 2 := Nat.mod_lt _ (by decide)
  exact dm _ M _ _ hM f4 key
/-- The cell at a test is 9 b_t + 3 d_t + d_(t+1). -/
theorem cell_code (M D r : Nat) (hD : M = 2 * D) (hr : r < D) :
    cell D r = 9 * hb M r + 3 * dg M r + dg M (tri D r) := by
  have hM : 0 < M := by omega
  obtain ⟨f1, f2, f3, f4⟩ := code_facts M r hM
  obtain ⟨_, g2⟩ := tri_code M D r hD hr
  obtain ⟨_, _, g3, g4⟩ := code_facts M (tri D r) hM
  rw [g2] at g3 g4
  have hb1 := hb_lt M D r hD hr
  have hd1 := dg_lt M r hM
  have hd2 := dg_lt M (tri D r) hM
  have e36 : cell D r = 36 * r / M := by
    unfold cell; rw [hD, show 36 * r = 2 * (18 * r) by omega, Nat.mul_div_mul_left _ _ (by decide)]
  rw [e36]
  apply (dm (36 * r) M _ (3 * (3 * Ac M r % M) % M) hM (Nat.mod_lt _ hM) _).1
  generalize hb M r = h at f1 hb1 ⊢
  generalize dg M r = e at f3 hd1 ⊢
  generalize dg M (tri D r) = e1 at g3 hd2 ⊢
  generalize Ac M r = a at f1 f2 f3 f4 g3 g4 ⊢
  generalize 3 * a % M = a1 at f3 f4 g3 g4 ⊢
  generalize 3 * a1 % M = a2 at g3 ⊢
  rcases (show h = 0 ∨ h = 1 by omega) with rfl | rfl <;>
  rcases (show e = 0 ∨ e = 1 ∨ e = 2 by omega) with rfl | rfl | rfl <;>
  rcases (show e1 = 0 ∨ e1 = 1 ∨ e1 = 2 by omega) with rfl | rfl | rfl <;> omega
theorem rt_lt (D j t : Nat) (hD : 0 < D) : rt D j t < D := by
  cases t with
  | zero => exact Nat.mod_lt _ hD
  | succ t => exact Nat.mod_lt _ hD
theorem rt_pow (D j : Nat) : ∀ t, rt D j t = 3 ^ t * j % D
  | 0 => by simp [rt]
  | t + 1 => by
    show 3 * rt D j t % D = _
    rw [rt_pow D j t, Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod, Nat.pow_succ, Nat.mul_comm (3 ^ t) 3, Nat.mul_assoc]
theorem rt_period (n D j t : Nat) (hn : 3 ^ n = 2 * D + 1) (hD1 : 1 < D) : rt D j (t + n) = rt D j t := by
  rw [rt_pow, rt_pow, Nat.pow_add, Nat.mul_right_comm, Nat.mul_mod, hn]
  have : (2 * D + 1) % D = 1 := by
    rw [show 2 * D + 1 = 1 + D * 2 by omega, Nat.add_mul_mod_self_left, Nat.mod_eq_of_lt hD1]
  rw [this, Nat.mul_one, Nat.mod_mod]
theorem rt_mod (n D j : Nat) (hn : 3 ^ n = 2 * D + 1) (hD1 : 1 < D) (t : Nat) : rt D j t = rt D j (t % n) := by
  have hc : ∀ c s, rt D j (s + n * c) = rt D j s := by
    intro c; induction c with
    | zero => intro s; rfl
    | succ c ih => intro s; rw [Nat.mul_succ, ← Nat.add_assoc, rt_period n D j _ hn hD1, ih]
  conv => lhs; rw [← Nat.mod_add_div t n]
  exact hc _ _
def horner (f : Nat → Nat) : Nat → Nat
  | 0 => 0
  | m + 1 => 3 * horner f m + f m
theorem horner_shift (M D j : Nat) (hD : M = 2 * D) (hDp : 0 < D) (t : Nat) : ∀ m,
    3 ^ m * Ac M (rt D j t) = Ac M (rt D j (t + m)) + M * horner (fun k => dg M (rt D j (t + k))) m
  | 0 => by simp [horner]
  | m + 1 => by
    have hM : 0 < M := by omega
    have ih := horner_shift M D j hD hDp t m
    have hr := rt_lt D j (t + m) (by omega)
    obtain ⟨_, _, f3, _⟩ := code_facts M (rt D j (t + m)) hM
    have g := (tri_code M D _ hD hr).2
    have e : rt D j (t + (m + 1)) = tri D (rt D j (t + m)) := rfl
    rw [e, g]
    simp only [horner]
    rw [Nat.pow_succ, Nat.mul_comm (3 ^ m) 3, Nat.mul_assoc, ih, Nat.mul_add, Nat.mul_add, Nat.mul_left_comm M 3,
      Nat.mul_comm M (dg M _)]
    omega
/-- The ternary value: A_t is the number with digits d_t, d_(t+1), ..., d_(t+n-1), most significant first. -/
theorem code_value (n M D j t : Nat) (hn : 3 ^ n = M + 1) (hD : M = 2 * D) (hD1 : 1 < D) :
    Ac M (rt D j t) = horner (fun k => dg M (rt D j (t + k))) n := by
  have h := horner_shift M D j hD (by omega) t n
  rw [rt_period n D j t (by omega) hD1, hn, Nat.add_mul, Nat.one_mul] at h
  exact Nat.eq_of_mul_eq_mul_left (by omega : 0 < M) (by omega)
theorem horner_congr (f g : Nat → Nat) : ∀ m, (∀ k < m, f k = g k) → horner f m = horner g m
  | 0, _ => rfl
  | m + 1, h => by
    simp only [horner]
    rw [horner_congr f g m (fun k hk => h k (by omega)), h m (by omega)]
theorem horner_diff (f g : Nat → Nat) (k0 : Nat) : ∀ m, k0 < m → (∀ k < m, k ≠ k0 → f k = g k) →
    (horner f m : Int) = horner g m + ((f k0 : Int) - g k0) * ((3 ^ (m - 1 - k0) : Nat) : Int)
  | 0, h, _ => absurd h (Nat.not_lt_zero _)
  | m + 1, hk, h => by
    simp only [horner]
    by_cases e : k0 = m
    · subst e
      rw [horner_congr f g k0 (fun k hk' => h k (by omega) (by omega)), show k0 + 1 - 1 - k0 = 0 by omega]
      simp only [Nat.pow_zero, Int.ofNat_add, Int.ofNat_mul]
      omega
    · have ih := horner_diff f g k0 m (by omega) (fun k hk' hne => h k (by omega) hne)
      rw [h m (by omega) (Ne.symm e), show m + 1 - 1 - k0 = (m - 1 - k0) + 1 by omega, Nat.pow_succ]
      simp only [Int.ofNat_add, Int.ofNat_mul] at ih ⊢
      rw [ih]
      generalize ((f k0 : Int) - g k0) = δ
      rw [show δ * ((3 ^ (m - 1 - k0) : Nat) * (3 : Nat) : Int) = (δ * ((3 ^ (m - 1 - k0) : Nat) : Int)) * 3 by
        rw [Int.mul_assoc]; rfl]
      omega
theorem pow3_mod4 : ∀ x, 3 ^ x % 4 = 1 ∨ 3 ^ x % 4 = 3
  | 0 => by decide
  | x + 1 => by rw [Nat.pow_succ]; have := pow3_mod4 x; omega
theorem pow3_odd_mod4 (n : Nat) (h : n % 2 = 1) : 3 ^ n % 4 = 3 := by
  have : ∀ m, 3 ^ (2 * m + 1) % 4 = 3 := by
    intro m; induction m with
    | zero => decide
    | succ m ih =>
      rw [show 2 * (m + 1) + 1 = (2 * m + 1) + 2 by omega, Nat.pow_add]; simp only [Nat.reducePow]; omega
  rw [show n = 2 * (n / 2) + 1 by omega]; exact this _
theorem digit_eq (a b Hf Hg P : Nat) (ha : a ≤ 2) (hb : b ≤ 2) (hP : P % 4 = 1 ∨ P % 4 = 3)
    (hm : Hf % 4 = Hg % 4) (hd : (Hf : Int) = Hg + ((a : Int) - b) * (P : Int)) : a = b := by
  rcases (show a = 0 ∨ a = 1 ∨ a = 2 by omega) with rfl | rfl | rfl <;>
  rcases (show b = 0 ∨ b = 1 ∨ b = 2 by omega) with rfl | rfl | rfl <;> simp at hd <;> omega
theorem A_mod4 (M D r : Nat) (hD : M = 2 * D) (hM4 : M % 4 = 2) (hr : r < D) :
    Ac M r % 4 = 2 * hb M r % 4 := by
  obtain ⟨f1, _, _, _⟩ := code_facts M r (by omega)
  have := hb_lt M D r hD hr
  generalize hb M r = h at f1 this ⊢
  rcases (show h = 0 ∨ h = 1 by omega) with rfl | rfl <;> omega
theorem mod_two (x n : Nat) (h : x < 2 * n) : x % n = if x < n then x else x - n := by
  split
  · exact Nat.mod_eq_of_lt (by assumption)
  · rw [Nat.mod_eq_sub_mod (by omega), Nat.mod_eq_of_lt (by omega)]
theorem rt_same (D j j' s : Nat) (h : rt D j s = rt D j' s) : ∀ k, rt D j (s + k) = rt D j' (s + k)
  | 0 => h
  | k + 1 => by show tri D (rt D j (s + k)) = tri D (rt D j' (s + k)); rw [rt_same D j j' s h k]
/-- Position q is read by some selected test: a test t reads digits t and t + 1 (mod n). -/
def Covered (n : Nat) (S : List Nat) (q : Nat) : Prop := ∃ t ∈ S, q = t ∨ q = (t + 1) % n
def AtMostOneMissed (n : Nat) (S : List Nat) : Prop :=
  ∀ p q, p < n → q < n → ¬ Covered n S p → ¬ Covered n S q → p = q
/-- The selected tests identify every nonzero grid row j/D, 0 < j < D, from the cells ⌊18 {3^t j / D}⌋. -/
def GridIdentifies (D : Nat) (S : List Nat) : Prop :=
  ∀ j j', 0 < j → j < D → 0 < j' → j' < D → (∀ t ∈ S, cell D (rt D j t) = cell D (rt D j' t)) → j = j'
theorem facts_n (n M D : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D) :
    M % 4 = 2 ∧ 12 < D := by
  have h4 := pow3_odd_mod4 n hodd
  have h27 : 3 ^ 3 ≤ 3 ^ n := Nat.pow_le_pow_right (by decide) hn3
  simp only [Nat.reducePow] at h27
  omega
theorem identifies_of_cover (n M D : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D)
    (S : List Nat) (hS : ∀ t ∈ S, t < n) (hc : AtMostOneMissed n S) : GridIdentifies D S := by
  obtain ⟨hM4, hD12⟩ := facts_n n M D hn3 hodd hM hD
  have hMp : 0 < M := by omega
  have hn' : 3 ^ n = 2 * D + 1 := by omega
  intro j j' _ hj _ hj' heq
  let d := fun (i t : Nat) => dg M (rt D i t)
  -- each selected test gives b_t, d_t and d_(t+1)
  have read : ∀ t ∈ S, hb M (rt D j t) = hb M (rt D j' t) ∧ d j t = d j' t ∧ d j (t + 1) = d j' (t + 1) := by
    intro t ht
    have e := heq t ht
    rw [cell_code M D _ hD (rt_lt D j t (by omega)), cell_code M D _ hD (rt_lt D j' t (by omega))] at e
    have := hb_lt M D _ hD (rt_lt D j t (by omega)); have := hb_lt M D _ hD (rt_lt D j' t (by omega))
    have := dg_lt M (rt D j t) hMp; have := dg_lt M (rt D j' t) hMp
    have := dg_lt M (tri D (rt D j t)) hMp; have := dg_lt M (tri D (rt D j' t)) hMp
    show _ ∧ dg M (rt D j t) = dg M (rt D j' t) ∧ dg M (tri D (rt D j t)) = dg M (tri D (rt D j' t))
    omega
  have dmod : ∀ i t, d i t = d i (t % n) := fun i t => by show dg M _ = dg M _; rw [rt_mod n D i hn' (by omega) t]
  have cov : ∀ q, q < n → Covered n S q → d j q = d j' q := by
    rintro q _ ⟨t, ht, h | h⟩
    · rw [h]; exact (read t ht).2.1
    · rw [h, ← dmod, ← dmod]; exact (read t ht).2.2
  -- a selected test s exists, since at most one position is missed and n ≥ 3
  obtain ⟨s, hs⟩ : ∃ s, s ∈ S := by
    cases S with
    | nil => exact absurd (hc 0 1 (by omega) (by omega) (fun ⟨_, h, _⟩ => absurd h (List.not_mem_nil _))
        (fun ⟨_, h, _⟩ => absurd h (List.not_mem_nil _))) (by decide)
    | cons s _ => exact ⟨s, List.mem_cons_self _ _⟩
  have hsn := hS s hs
  -- every digit agrees: covered ones directly, the at most one missed one by the residue mod 4
  have pos : ∀ k, k < n → (s + k) % n < n := fun k _ => Nat.mod_lt _ (by omega)
  have alld : ∀ k, k < n → d j (s + k) = d j' (s + k) := by
    by_cases hall : ∀ q, q < n → Covered n S q
    · intro k hk; rw [dmod, dmod j']; exact cov _ (pos k hk) (hall _ (pos k hk))
    · have ⟨p, hp, hpc⟩ : ∃ p, p < n ∧ ¬ Covered n S p :=
        Classical.byContradiction fun h' => hall fun q hq => Classical.byContradiction fun h2 => h' ⟨q, hq, h2⟩
      let k0 := if s ≤ p then p - s else p + n - s
      have hk0 : k0 < n := by simp only [k0]; split <;> omega
      have hsk0 : (s + k0) % n = p := by
        rw [mod_two _ _ (by simp only [k0]; split <;> omega)]; simp only [k0]; split <;> split <;> omega
      have other : ∀ k, k < n → k ≠ k0 → d j (s + k) = d j' (s + k) := by
        intro k hk hne
        rw [dmod, dmod j']
        apply cov _ (pos k hk)
        apply Classical.byContradiction; intro hq
        have := hc _ _ (pos k hk) hp hq hpc
        rw [← hsk0, mod_two _ _ (by omega), mod_two _ _ (by omega)] at this
        apply hne; split at this <;> split at this <;> omega
      have hA := code_value n M D j s hM hD (by omega)
      have hA' := code_value n M D j' s hM hD (by omega)
      have h4 := A_mod4 M D _ hD hM4 (rt_lt D j s (by omega))
      have h4' := A_mod4 M D _ hD hM4 (rt_lt D j' s (by omega))
      rw [(read s hs).1] at h4
      have hdiff := horner_diff (fun k => d j (s + k)) (fun k => d j' (s + k)) k0 n hk0 other
      have heq0 : d j (s + k0) = d j' (s + k0) := by
        apply digit_eq _ _ _ _ _ (Nat.le_of_lt_succ (dg_lt M _ hMp)) (Nat.le_of_lt_succ (dg_lt M _ hMp))
          (pow3_mod4 (n - 1 - k0)) _ hdiff
        show horner (fun k => dg M (rt D j (s + k))) n % 4 = horner (fun k => dg M (rt D j' (s + k))) n % 4
        rw [← hA, ← hA', h4, h4']
      intro k hk
      by_cases e : k = k0
      · rw [e]; exact heq0
      · exact other k hk e
  -- so A_s and b_s agree, hence r_s, hence (going round the cycle) j
  have hAs : Ac M (rt D j s) = Ac M (rt D j' s) := by
    rw [code_value n M D j s hM hD (by omega), code_value n M D j' s hM hD (by omega)]
    exact horner_congr _ _ n alld
  have hrs : rt D j s = rt D j' s := by
    have f := (code_facts M (rt D j s) hMp).1
    have f' := (code_facts M (rt D j' s) hMp).1
    rw [hAs, (read s hs).1] at f
    omega
  have hn0 := rt_same D j j' s hrs (n - s)
  rw [show s + (n - s) = 0 + n by omega, rt_period n D j 0 hn' (by omega), rt_period n D j' 0 hn' (by omega)] at hn0
  simp only [rt, Nat.mod_eq_of_lt hj, Nat.mod_eq_of_lt hj'] at hn0
  exact hn0
theorem succ_mod (x n : Nat) (hn : 1 < n) : (x + 1) % n = if x % n = n - 1 then 0 else x % n + 1 := by
  rw [Nat.add_mod, Nat.mod_eq_of_lt hn]
  have := Nat.mod_lt x (show 0 < n by omega)
  split
  · rw [show x % n + 1 = n by omega, Nat.mod_self]
  · exact Nat.mod_eq_of_lt (by omega)
/-- The spike row for position p: half-bit 1 and a single digit 2 at p. -/
def spike (n M p : Nat) : Nat := (M + 2 * 3 ^ (n - 1 - p)) / 4
theorem pow3_lt (a b : Nat) (h : a < b) : 3 ^ a < 3 ^ b := by
  have h1 : 3 ^ (a + 1) ≤ 3 ^ b := Nat.pow_le_pow_right (by decide) h
  rw [Nat.pow_succ] at h1
  have : 0 < 3 ^ a := Nat.pos_pow_of_pos a (by decide)
  omega
theorem spike_seq (n M D p : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D)
    (hp : p < n) : ∀ t, hb M (rt D (spike n M p) t) = 1 ∧
      Ac M (rt D (spike n M p) t) = 2 * 3 ^ ((n - 1 - p + t) % n) ∧
      dg M (rt D (spike n M p) t) = (if (n - 1 - p + t) % n = n - 1 then 2 else 0) := by
  obtain ⟨hM4, hD12⟩ := facts_n n M D hn3 hodd hM hD
  have hMp : 0 < M := by omega
  have top : 3 ^ n = 3 ^ (n - 1) * 3 := by
    have e : n = (n - 1) + 1 := by omega
    conv => lhs; rw [e]
    rw [Nat.pow_succ]
  have small : ∀ k, k < n - 1 → 2 * 3 ^ (k + 1) < M := fun k hk => by
    have := Nat.pow_le_pow_right (by decide : 3 > 0) (show k + 1 ≤ n - 1 by omega)
    have : 1 < 3 ^ (n - 1) := by
      have := pow3_lt 0 (n - 1) (by omega); simpa using this
    omega
  have hlt : ∀ k, k < n → 2 * 3 ^ k < M := fun k hk => by
    rcases Nat.lt_or_ge k (n - 1) with h | h
    · have := small k h; have := pow3_lt k (k + 1) (by omega); omega
    · have e : k = n - 1 := by omega
      subst e
      have : 1 < 3 ^ (n - 1) := by have := pow3_lt 0 (n - 1) (by omega); simpa using this
      omega
  -- the digit and next state from A = 2 * 3^k
  have dstep : ∀ r, r < D → hb M r = 1 → ∀ k, k < n → Ac M r = 2 * 3 ^ k →
      dg M r = (if k = n - 1 then 2 else 0) ∧ hb M (tri D r) = 1 ∧
      Ac M (tri D r) = 2 * 3 ^ (if k = n - 1 then 0 else k + 1) := by
    intro r hr hh k hk hA
    obtain ⟨_, _, f3, f4⟩ := code_facts M r hMp
    have g := tri_code M D r hD hr
    rw [hA] at f3 f4 g
    by_cases e : k = n - 1
    · subst e
      have h3 : 3 * (2 * 3 ^ (n - 1)) = 2 + 2 * M := by omega
      have := dm (3 * (2 * 3 ^ (n - 1))) M 2 2 hMp (by omega) (by omega)
      have hdg : dg M r = 2 := by unfold dg; rw [hA]; exact this.1
      refine ⟨by simp [hdg], ?_, ?_⟩
      · rw [g.1, hh, hdg]
      · rw [g.2, this.2]; simp
    · have h3 : 3 * (2 * 3 ^ k) = 2 * 3 ^ (k + 1) := by rw [Nat.pow_succ]; omega
      have := dm (3 * (2 * 3 ^ k)) M 0 (2 * 3 ^ (k + 1)) hMp (small k (by omega)) (by omega)
      have hdg : dg M r = 0 := by unfold dg; rw [hA]; exact this.1
      refine ⟨by simp [hdg, e], ?_, ?_⟩
      · rw [g.1, hh, hdg]
      · rw [g.2, this.2]; simp [e]
  have base : hb M (rt D (spike n M p) 0) = 1 ∧ Ac M (rt D (spike n M p) 0) = 2 * 3 ^ ((n - 1 - p + 0) % n) := by
    have h4 : (M + 2 * 3 ^ (n - 1 - p)) % 4 = 0 := by have := pow3_mod4 (n - 1 - p); omega
    have hj : 4 * spike n M p = 2 * 3 ^ (n - 1 - p) + 1 * M := by unfold spike; omega
    have hjD : spike n M p < D := by have := hlt (n - 1 - p) (by omega); omega
    have : rt D (spike n M p) 0 = spike n M p := Nat.mod_eq_of_lt hjD
    rw [this, Nat.add_zero, Nat.mod_eq_of_lt (show n - 1 - p < n by omega)]
    exact dm _ M 1 _ hMp (hlt _ (by omega)) hj
  have main : ∀ t, hb M (rt D (spike n M p) t) = 1 ∧ Ac M (rt D (spike n M p) t) = 2 * 3 ^ ((n - 1 - p + t) % n) := by
    intro t; induction t with
    | zero => exact base
    | succ t ih =>
      have hr := rt_lt D (spike n M p) t (by omega)
      have hk := Nat.mod_lt (n - 1 - p + t) (show 0 < n by omega)
      obtain ⟨_, h2, h3⟩ := dstep _ hr ih.1 _ hk ih.2
      refine ⟨h2, ?_⟩
      show Ac M (tri D _) = _
      rw [h3, show n - 1 - p + (t + 1) = (n - 1 - p + t) + 1 by omega, succ_mod _ _ (by omega)]
  intro t
  have hk := Nat.mod_lt (n - 1 - p + t) (show 0 < n by omega)
  exact ⟨(main t).1, (main t).2, (dstep _ (rt_lt D _ t (by omega)) (main t).1 _ hk (main t).2).1⟩
theorem filter_compl_len {E : Type} (p : E → Bool) : ∀ l : List E,
    (l.filter p).length + (l.filter (fun e => !p e)).length = l.length
  | [] => rfl
  | a :: l => by
    have ih := filter_compl_len p l
    cases hp : p a
    · rw [List.filter_cons_of_neg (by simp [hp]), List.filter_cons_of_pos (by simp [hp])]; simp only [List.length_cons]; omega
    · rw [List.filter_cons_of_pos hp, List.filter_cons_of_neg (by simp [hp])]; simp only [List.length_cons]; omega
theorem spike_bounds (n M D p : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D)
    (hp : p < n) : 4 * spike n M p = M + 2 * 3 ^ (n - 1 - p) ∧ 0 < spike n M p ∧ spike n M p < D := by
  obtain ⟨hM4, hD12⟩ := facts_n n M D hn3 hodd hM hD
  have h4 : (M + 2 * 3 ^ (n - 1 - p)) % 4 = 0 := by have := pow3_mod4 (n - 1 - p); omega
  have hle := Nat.pow_le_pow_right (by decide : 3 > 0) (show n - 1 - p ≤ n - 1 by omega)
  have top : 3 ^ n = 3 ^ (n - 1) * 3 := by
    have e : n = (n - 1) + 1 := by omega
    conv => lhs; rw [e]
    rw [Nat.pow_succ]
  have : 1 < 3 ^ (n - 1) := by have := pow3_lt 0 (n - 1) (by omega); simpa using this
  unfold spike; omega
theorem spike_cell (n M D p t : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D)
    (hp : p < n) (ht : t < n) :
    cell D (rt D (spike n M p) t) = 9 + 3 * (if t = p then 2 else 0) + (if (t + 1) % n = p then 2 else 0) := by
  obtain ⟨_, hD12⟩ := facts_n n M D hn3 hodd hM hD
  have s0 := spike_seq n M D p hn3 hodd hM hD hp t
  have s1 := spike_seq n M D p hn3 hodd hM hD hp (t + 1)
  rw [cell_code M D _ hD (rt_lt D _ t (by omega)), s0.1, s0.2.2]
  show 9 * 1 + 3 * _ + dg M (rt D (spike n M p) (t + 1)) = _
  rw [s1.2.2]
  have e0 : ((n - 1 - p + t) % n = n - 1) ↔ t = p := by
    rw [mod_two _ _ (by omega)]; split <;> omega
  have e1 : ((n - 1 - p + (t + 1)) % n = n - 1) ↔ (t + 1) % n = p := by
    rw [mod_two _ _ (by omega), mod_two (t + 1) n (by omega)]; split <;> split <;> omega
  simp only [e0, e1]
/-- Necessity: two missed positions give two different rows with the same cells at every selected test. -/
theorem cover_of_identifies (n M D : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D)
    (S : List Nat) (hS : ∀ t ∈ S, t < n) (hg : GridIdentifies D S) : AtMostOneMissed n S := by
  intro p q hp hq hpc hqc
  obtain ⟨ep, p0, pD⟩ := spike_bounds n M D p hn3 hodd hM hD hp
  obtain ⟨eq, q0, qD⟩ := spike_bounds n M D q hn3 hodd hM hD hq
  have same := hg _ _ p0 pD q0 qD (fun t ht => by
    rw [spike_cell n M D p t hn3 hodd hM hD hp (hS t ht), spike_cell n M D q t hn3 hodd hM hD hq (hS t ht)]
    have a1 : ¬ t = p := fun h => hpc ⟨t, ht, Or.inl h.symm⟩
    have a2 : ¬ (t + 1) % n = p := fun h => hpc ⟨t, ht, Or.inr h.symm⟩
    have a3 : ¬ t = q := fun h => hqc ⟨t, ht, Or.inl h.symm⟩
    have a4 : ¬ (t + 1) % n = q := fun h => hqc ⟨t, ht, Or.inr h.symm⟩
    simp [a1, a2, a3, a4])
  rw [same] at ep
  have e3 : 3 ^ (n - 1 - p) = 3 ^ (n - 1 - q) := by omega
  rcases Nat.lt_trichotomy (n - 1 - p) (n - 1 - q) with h | h | h
  · have := pow3_lt _ _ h; omega
  · omega
  · have := pow3_lt _ _ h; omega
/-- The Single Orbit Theorem, from grid positions: the selected tests identify every nonzero grid row exactly when
    their adjacent digit pairs miss at most one position. -/
theorem single_orbit (n M D : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D)
    (S : List Nat) (hS : ∀ t ∈ S, t < n) : GridIdentifies D S ↔ AtMostOneMissed n S :=
  ⟨cover_of_identifies n M D hn3 hodd hM hD S hS, identifies_of_cover n M D hn3 hodd hM hD S hS⟩
/-- The same criterion holds on the n spike rows alone. -/
def SpikeIdentifies (n M D : Nat) (S : List Nat) : Prop :=
  ∀ p q, p < n → q < n → (∀ t ∈ S, cell D (rt D (spike n M p) t) = cell D (rt D (spike n M q) t)) → p = q
theorem spike_orbit_criterion (n M D : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D)
    (S : List Nat) (hS : ∀ t ∈ S, t < n) : SpikeIdentifies n M D S ↔ AtMostOneMissed n S := by
  constructor
  · intro hs p q hp hq hpc hqc
    apply hs p q hp hq
    intro t ht
    rw [spike_cell n M D p t hn3 hodd hM hD hp (hS t ht), spike_cell n M D q t hn3 hodd hM hD hq (hS t ht)]
    have a1 : ¬ t = p := fun h => hpc ⟨t, ht, Or.inl h.symm⟩
    have a2 : ¬ (t + 1) % n = p := fun h => hpc ⟨t, ht, Or.inr h.symm⟩
    have a3 : ¬ t = q := fun h => hqc ⟨t, ht, Or.inl h.symm⟩
    have a4 : ¬ (t + 1) % n = q := fun h => hqc ⟨t, ht, Or.inr h.symm⟩
    simp [a1, a2, a3, a4]
  · intro hc p q hp hq hagree
    apply Classical.byContradiction; intro hne
    have unc : ∀ x y, x < n → y < n → x ≠ y → (∀ t ∈ S, cell D (rt D (spike n M x) t) = cell D (rt D (spike n M y) t)) →
        ¬ Covered n S x := by
      rintro x y hx hy hxy hag ⟨t, ht, hcov⟩
      have := hag t ht
      rw [spike_cell n M D x t hn3 hodd hM hD hx (hS t ht), spike_cell n M D y t hn3 hodd hM hD hy (hS t ht)] at this
      rcases hcov with h | h <;> (split at this <;> split at this <;> split at this <;> split at this <;> omega)
    exact hne (hc p q hp hq (unc p q hp hq hne hagree) (unc q p hq hp (Ne.symm hne) (fun t ht => (hagree t ht).symm)))
/-- The spike rows are the orbit of j0 = (D + 1)/2 under multiplication by 9 modulo D. -/
theorem spike_orbit (n M D : Nat) (hn3 : 3 ≤ n) (hodd : n % 2 = 1) (hM : 3 ^ n = M + 1) (hD : M = 2 * D)
    (p : Nat) (hp : p < n) : spike n M (n - 1) = (D + 1) / 2 ∧ ∃ k, k < n ∧ spike n M p = 9 ^ k * ((D + 1) / 2) % D := by
  obtain ⟨_, hD12⟩ := facts_n n M D hn3 hodd hM hD
  have hn' : 3 ^ n = 2 * D + 1 := by omega
  have j0 : spike n M (n - 1) = (D + 1) / 2 := by
    have := (spike_bounds n M D (n - 1) hn3 hodd hM hD (by omega)).1
    rw [show n - 1 - (n - 1) = 0 by omega] at this; simp at this; omega
  refine ⟨j0, ?_⟩
  -- spike p is the orbit element at step e = n - 1 - p
  have step : spike n M p = rt D (spike n M (n - 1)) (n - 1 - p) := by
    have s := spike_seq n M D (n - 1) hn3 hodd hM hD (by omega) (n - 1 - p)
    have f := (code_facts M (rt D (spike n M (n - 1)) (n - 1 - p)) (by omega)).1
    rw [s.1, s.2.1, show n - 1 - (n - 1) + (n - 1 - p) = n - 1 - p by omega, Nat.mod_eq_of_lt (show n - 1 - p < n by omega)] at f
    have := (spike_bounds n M D p hn3 hodd hM hD hp).1
    omega
  let e := n - 1 - p
  let k := if e % 2 = 0 then e / 2 else (e + n) / 2
  have hk : k < n := by simp only [k]; split <;> omega
  have h2k : rt D (spike n M (n - 1)) (2 * k) = rt D (spike n M (n - 1)) e := by
    simp only [k]; split
    · rw [show 2 * (e / 2) = e by omega]
    · rw [show 2 * ((e + n) / 2) = e + n by omega, rt_period n D _ e hn' (by omega)]
  refine ⟨k, hk, ?_⟩
  rw [step, ← h2k, rt_pow, j0, Nat.pow_mul]
/-- At most one missed position is the count |S ∪ (S + 1)| ≥ n - 1. -/
theorem missed_count (n : Nat) (S : List Nat) :
    AtMostOneMissed n S ↔ n - 1 ≤ ((List.range n).filter (fun q => @decide (Covered n S q) (Classical.propDecidable _))).length := by
  let c := fun q => @decide (Covered n S q) (Classical.propDecidable _)
  have hsplit := filter_compl_len c (List.range n)
  rw [List.length_range] at hsplit
  have hnd : ((List.range n).filter (fun q => !c q)).Nodup := (List.filter_sublist _).nodup (List.nodup_range n)
  have memm : ∀ q, q ∈ (List.range n).filter (fun q => !c q) ↔ q < n ∧ ¬ Covered n S q := fun q => by
    simp [c, List.mem_filter, List.mem_range]
  show _ ↔ n - 1 ≤ ((List.range n).filter c).length
  constructor
  · intro h
    have : ((List.range n).filter (fun q => !c q)).length ≤ 1 := by
      generalize hl : (List.range n).filter (fun q => !c q) = l at hnd memm
      match l, hnd, memm with
      | [], _, _ => simp
      | [_], _, _ => simp
      | a :: b :: _, hn, hm =>
        have ha := (hm a).mp (by simp); have hb := (hm b).mp (by simp)
        have := h a b ha.1 hb.1 ha.2 hb.2
        subst this
        exact absurd (List.mem_cons_self a _) (List.nodup_cons.mp hn).1
    omega
  · intro h p q hp hq hpc hqc
    have hle : ((List.range n).filter (fun q => !c q)).length ≤ 1 := by omega
    have mp := (memm p).mpr ⟨hp, hpc⟩; have mq := (memm q).mpr ⟨hq, hqc⟩
    generalize (List.range n).filter (fun q => !c q) = l at mp mq hle
    match l, mp, mq, hle with
    | [_], mp, mq, _ => rw [List.mem_singleton] at mp mq; rw [mp, mq]
    | a :: b :: _, _, _, hle => simp at hle
/-- n = 33, M = 3^33 - 1, D = M/2 = 2,779,530,283,277,761: the tests 0, 2, ..., 30 identify every row. -/
theorem thirty_three : 3 ^ 33 = 5559060566555522 + 1 ∧ 5559060566555522 = 2 * 2779530283277761 ∧
    GridIdentifies 2779530283277761 [0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30] := by
  refine ⟨by decide, by decide, ?_⟩
  apply identifies_of_cover 33 5559060566555522 _ (by decide) (by decide) (by decide) (by decide)
  · intro t ht; simp at ht; omega
  · intro p q hp hq hpc hqc
    have key : ∀ x, x < 33 → ¬ Covered 33 [0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30] x → x = 32 := by
      intro x hx hxc
      apply Classical.byContradiction; intro hne
      apply hxc
      by_cases ev : x % 2 = 0
      · exact ⟨x, by simp; omega, Or.inl rfl⟩
      · exact ⟨x - 1, by simp; omega, Or.inr (by rw [Nat.mod_eq_of_lt (by omega)]; omega)⟩
    rw [key p hp hpc, key q hq hqc]
/-- Control: fifteen tests 0, 2, ..., 28 miss positions 30, 31 and 32, so two rows collide. -/
theorem fifteen_fail : ¬ GridIdentifies 2779530283277761 [0,2,4,6,8,10,12,14,16,18,20,22,24,26,28] := by
  intro h
  have := (single_orbit 33 5559060566555522 _ (by decide) (by decide) (by decide) (by decide) _
    (fun t ht => by simp at ht; omega)).mp h 30 31 (by decide) (by decide)
  apply absurd (this ?_ ?_) (by decide)
  · rintro ⟨t, ht, h | h⟩ <;> simp at ht <;> omega
  · rintro ⟨t, ht, h | h⟩ <;> simp at ht <;> omega
end SO
