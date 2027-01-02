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
  generalize Ac M r = a at f1 f2 f3 f4 ⊢
  generalize 3 * a % M = a1 at f3 f4 g3 g4 ⊢
  generalize 3 * a1 % M = a2 at g3 ⊢
  rcases (show h = 0 ∨ h = 1 by omega) with rfl | rfl <;>
  rcases (show e = 0 ∨ e = 1 ∨ e = 2 by omega) with rfl | rfl | rfl <;>
  trace_state
  sorry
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
theorem horner_shift (M D j : Nat) (hD : M = 2 * D) (t : Nat) : ∀ m,
    3 ^ m * Ac M (rt D j t) = Ac M (rt D j (t + m)) + M * horner (fun k => dg M (rt D j (t + k))) m
  | 0 => by simp [horner]
  | m + 1 => by
    have hM : 0 < M := by omega
    have ih := horner_shift M D j hD t m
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
  have h := horner_shift M D j hD t n
  rw [rt_period n D j t (by omega) hD1, hn, Nat.add_mul, Nat.one_mul] at h
  exact Nat.eq_of_mul_eq_mul_left (by omega : 0 < M) (by omega)
