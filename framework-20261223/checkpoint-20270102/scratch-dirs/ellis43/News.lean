import Mathlib
/-! # When matter moves, how does the news of it travel? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026.
P = the places, N p = the neighbours of p, F p = how slow the clocks are at p, m p = the matter at p (as in `Fall.lean`). -/
open Finset
namespace News
/-! ## The act -/
/-- **1. The act is forced.** The new F at p is a times the mean M of the neighbours plus b times the old F at p. An even F is allowed (a + b = 1), the neighbours count (a ≠ 0), and the same act twice leads back, as with the turn of F18. Then a = 2 and b = -1. -/
theorem act_forced (a b : ℝ) (moves : a ≠ 0) (even : a + b = 1) (back : ∀ M F : ℝ, a * M + b * (a * M + b * F) = F) : a = 2 ∧ b = -1 := by
  have h := back 1 0
  have : a * (1 + b) = 0 := by linarith
  rcases mul_eq_zero.mp this with h | h
  · exact absurd h moves
  · constructor <;> linarith
/-- **2. To take the mean itself loses something.** On a ring of four, 1, 0, -1, 0 goes to nothing, as if it had never been there. -/
theorem mean_loses : ∃ F : Fin 4 → ℚ, F ≠ 0 ∧ ∀ p, (F (p + 1) + F (p - 1)) / 2 = 0 :=
  ⟨![1, 0, -1, 0], by intro h; have := congrFun h 0; simp at this, by decide +kernel⟩
variable {P : Type*} [DecidableEq P] (N : P → Finset P) (m : P → ℝ)
/-- the mean of the neighbours, with the matter at p -/
noncomputable def goal (F : P → ℝ) (p : P) : ℝ := (∑ q ∈ N p, F q + m p) / (N p).card
/-- the act at p: F p is thrown over to the other side of the goal -/
noncomputable def act (p : P) (F : P → ℝ) : P → ℝ := Function.update F p (2 * goal N m F p - F p)
theorem goal_same (p q : P) (F : P → ℝ) (v : ℝ) (h : q ∉ N p) : goal N m (Function.update F q v) p = goal N m F p := by
  unfold goal; congr 2; apply sum_congr rfl; intro x hx; rw [Function.update_of_ne]; rintro rfl; exact h hx
/-- the act twice is nothing -/
theorem twice (self : ∀ p, p ∉ N p) (p : P) (F : P → ℝ) : act N m p (act N m p F) = F := by
  unfold act; rw [goal_same N m p p F _ (self p)]; ext x
  by_cases h : x = p
  · subst h; simp
  · simp [h]
/-- it stands still just where the rule of `FALL.md` holds -/
theorem still (p : P) (F : P → ℝ) : act N m p F = F ↔ F p = goal N m F p := by
  unfold act; rw [Function.update_eq_self_iff]; constructor <;> intro h <;> linarith
/-- **3. Acts at places that are not linked can change their order.** -/
theorem swap (p q : P) (h : p ≠ q) (a : q ∉ N p) (b : p ∉ N q) (F : P → ℝ) : act N m p (act N m q F) = act N m q (act N m p F) := by
  unfold act; rw [goal_same N m p q F _ a, goal_same N m q p F _ b, Function.update_of_ne h, Function.update_of_ne h.symm, Function.update_comm h]
/-- the store: what the differences over the links hold, less what the matter takes -/
noncomputable def store [Fintype P] (F : P → ℝ) : ℝ := ∑ p, F p * ((N p).card * F p - ∑ q ∈ N p, F q) - 2 * ∑ p, m p * F p
/-- **4. No act changes the store**, in whatever order they come. -/
theorem kept [Fintype P] (sym : ∀ p q, q ∈ N p ↔ p ∈ N q) (self : ∀ p, p ∉ N p) (p : P) (c : (N p).card ≠ 0) (F : P → ℝ) : store N m (act N m p F) = store N m F := by
  have c' : ((N p).card : ℝ) ≠ 0 := by exact_mod_cast c
  set d := 2 * goal N m F p - 2 * F p with hd
  have e : act N m p F = fun x => F x + if x = p then d else 0 := by
    ext x; unfold act; by_cases h : x = p
    · subst h; simp [hd]; ring
    · simp [h]
  have near : ∀ x, ∑ q ∈ N x, (F q + if q = p then d else 0) = ∑ q ∈ N x, F q + if p ∈ N x then d else 0 := by
    intro x; rw [sum_add_distrib, sum_ite_eq']
  have dd : (N p).card * d = 2 * (∑ q ∈ N p, F q + m p) - 2 * ((N p).card * F p) := by rw [hd]; unfold goal; field_simp; ring
  have s : ∑ x, F x * (if p ∈ N x then d else 0) = d * ∑ q ∈ N p, F q := by
    rw [mul_sum, ← sum_filter_add_sum_filter_not univ (fun x => p ∈ N x)]
    rw [sum_congr rfl (fun x hx => by rw [if_pos (mem_filter.1 hx).2]), sum_eq_zero (s := filter (fun x => ¬ p ∈ N x) univ) (fun x hx => by rw [if_neg (mem_filter.1 hx).2, mul_zero]), add_zero]
    apply sum_congr
    · ext x; simp [sym p x]
    · intros; ring
  unfold store; rw [e]; simp only [near]
  have t : ∀ x, (F x + if x = p then d else 0) * ((N x).card * (F x + if x = p then d else 0) - (∑ q ∈ N x, F q + if p ∈ N x then d else 0))
      = F x * ((N x).card * F x - ∑ q ∈ N x, F q) - F x * (if p ∈ N x then d else 0) + if x = p then d * (2 * ((N p).card * F p) + (N p).card * d - ∑ q ∈ N p, F q) else 0 := by
    intro x; by_cases h : x = p
    · subst h; simp [self x]; ring
    · rw [if_neg h, if_neg h]; ring
  have u : ∀ x, m x * (F x + if x = p then d else 0) = m x * F x + if x = p then m p * d else 0 := by
    intro x; by_cases h : x = p
    · subst h; simp; ring
    · simp [h]
  rw [sum_congr rfl (fun x _ => t x), sum_congr rfl (fun x _ => u x), sum_add_distrib, sum_sub_distrib, s, sum_add_distrib]
  simp only [sum_ite_eq', mem_univ, if_true]
  linear_combination d * dd
/-! ## The order -/
/-- **5. By chance the news smears.** If each place is as likely as the others to act next, then on the mean F at x moves a little toward the mean of its neighbours. That is the rule by which heat spreads. -/
theorem by_chance [Fintype P] [Nonempty P] (F : P → ℝ) (x : P) : (∑ p, act N m p F x) / Fintype.card P = F x + 2 / Fintype.card P * (goal N m F x - F x) := by
  have : ∀ p, act N m p F x = F x + if p = x then 2 * goal N m F x - 2 * F x else 0 := by
    intro p; unfold act; by_cases h : p = x
    · subst h; simp; ring
    · rw [Function.update_of_ne (Ne.symm h), if_neg h, add_zero]
  have c : (Fintype.card P : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  rw [sum_congr rfl (fun p _ => this p), sum_add_distrib, sum_const, card_univ, nsmul_eq_mul, sum_ite_eq' univ x, if_pos (mem_univ x)]; field_simp; ring
/-- a run in which each place waits: T p = the own time of p. p may act if all its neighbours are ahead of it. Then its own time goes up by two. M t p = the matter at p at time t. -/
inductive Wait (M : ℕ → P → ℝ) : (P → ℕ) → (P → ℝ) → (P → ℕ) → (P → ℝ) → Prop
  | rest (T F) : Wait M T F T F
  | next {T F T' F'} (p : P) : Wait M T F T' F' → (∀ q ∈ N p, T' p < T' q) → Wait M T F (Function.update T' p (T' p + 2)) (act N (M (T' p + 1)) p F')
/-- two places that may both act are not linked: so by `swap` their order does not matter -/
theorem apart (sym : ∀ p q, q ∈ N p ↔ p ∈ N q) (T : P → ℕ) (p q : P) (a : ∀ x ∈ N p, T p < T x) (b : ∀ x ∈ N q, T q < T x) : q ∉ N p :=
  fun h => absurd (a q h) (not_lt.2 (b p ((sym p q).1 h)).le)
/-- there is always a place that may act, if own times of neighbours are never equal -/
theorem never_stuck [Fintype P] [Nonempty P] (T : P → ℕ) (apart : ∀ p, ∀ q ∈ N p, T p ≠ T q) : ∃ p, ∀ q ∈ N p, T p < T q := by
  obtain ⟨p, _, h⟩ := exists_min_image univ T univ_nonempty
  exact ⟨p, fun q hq => lt_of_le_of_ne (h q (mem_univ q)) (apart p q hq)⟩
/-- **6. If each place waits for its neighbours, the news is a wave, whatever the order.** Let V be the wave: V (t + 2) = 2 (the goal at t + 1) - V t. Start with the own times of neighbours one apart. Then after every run each place holds the value of the wave at its own time. No clock for all is needed. -/
theorem one_wave (sym : ∀ p q, q ∈ N p ↔ p ∈ N q) (self : ∀ p, p ∉ N p) (M : ℕ → P → ℝ) (V : ℕ → P → ℝ) (wave : ∀ t p, V (t + 2) p = 2 * goal N (M (t + 1)) (V (t + 1)) p - V t p)
    {T F T' F'} (run : Wait N M T F T' F') (s : ∀ p, F p = V (T p) p) (one : ∀ p, ∀ q ∈ N p, T p = T q + 1 ∨ T q = T p + 1) :
    (∀ p, F' p = V (T' p) p) ∧ ∀ p, ∀ q ∈ N p, T' p = T' q + 1 ∨ T' q = T' p + 1 := by
  induction run with
  | rest => exact ⟨s, one⟩
  | @next T1 F1 p _ ready ih =>
    obtain ⟨v, o⟩ := ih
    have up : ∀ q ∈ N p, T1 q = T1 p + 1 := fun q hq => by have := ready q hq; have := o p q hq; omega
    constructor
    · intro x; by_cases h : x = p
      · subst h; simp only [act, Function.update_self]; rw [wave, v x]; congr 2
        unfold goal; congr 2; apply sum_congr rfl; intro q hq; rw [v q, up q hq]
      · simp only [act, Function.update_of_ne h]; exact v x
    · intro x q hq; by_cases h : x = p
      · subst h; have n : q ≠ x := by rintro rfl; exact self _ hq
        rw [Function.update_self, Function.update_of_ne n, up q hq]; left; rfl
      · rw [Function.update_of_ne h]; by_cases h' : q = p
        · subst h'; rw [Function.update_self, up x ((sym x q).1 hq)]; right; rfl
        · rw [Function.update_of_ne h']; exact o x q hq
/-! ## The speed -/
/-- **7. The front goes one link in each tick.** Two runs of one rule, with one start. The matter differs only at places where f = 0, and f changes by one at most along a link. Then nobody at p can tell before tick f p + 2. (Matter that is there at tick t + 1 is in F at tick t + 2.) -/
theorem front (F G M M' : ℕ → P → ℝ) (f : P → ℕ) (near : ∀ p, ∀ q ∈ N p, f p ≤ f q + 1)
    (rF : ∀ t p, F (t + 2) p = 2 * goal N (M (t + 1)) (F (t + 1)) p - F t p) (rG : ∀ t p, G (t + 2) p = 2 * goal N (M' (t + 1)) (G (t + 1)) p - G t p)
    (s0 : F 0 = G 0) (s1 : F 1 = G 1) (same : ∀ t p, f p ≠ 0 → M t p = M' t p) : ∀ t p, t < f p + 2 → F t p = G t p := by
  intro t; induction t using Nat.strong_induction_on with
  | _ t ih =>
    intro p h
    rcases t with _ | _ | t
    · rw [s0]
    · rw [s1]
    · rw [rF, rG, ih t (by omega) p (by omega)]; congr 2
      unfold goal; rw [same (t + 1) p (by omega)]; congr 2; apply sum_congr rfl; intro q hq
      exact ih (t + 1) (by omega) q (by have := near p q hq; omega)
/-- **8. Waves.** In the net of k directions a wave with the steps K i along the directions goes on for ever, if its pace w has cos w = the mean of the cos (K i). For long waves that is w² = (the sum of the K i²) / k: one speed, 1 / √k links in a tick, in all directions alike. -/
theorem wave (k : ℕ) (hk : 0 < k) (K : Fin k → ℝ) (w : ℝ) (pace : (k : ℝ) * Real.cos w = ∑ i, Real.cos (K i)) (F : ℝ → (Fin k → ℝ) → ℝ) (hF : ∀ t x, F t x = Real.cos (w * t - ∑ i, K i * x i)) (x : Fin k → ℝ) (t : ℝ) :
    F (t + 1) x = 2 * ((∑ i, (F t (x + (Pi.single i (1 : ℝ) : Fin k → ℝ)) + F t (x - (Pi.single i (1 : ℝ) : Fin k → ℝ)))) / (2 * k)) - F (t - 1) x := by
  have p : ∀ i, ∑ j, K j * (x + (Pi.single i (1 : ℝ) : Fin k → ℝ)) j = ∑ j, K j * x j + K i := by intro i; simp [mul_add, sum_add_distrib, Pi.single_apply]
  have q : ∀ i, ∑ j, K j * (x - (Pi.single i (1 : ℝ) : Fin k → ℝ)) j = ∑ j, K j * x j - K i := by intro i; simp [mul_sub, sum_sub_distrib, Pi.single_apply]
  have k0 : (k : ℝ) ≠ 0 := by positivity
  simp only [hF, p, q]
  generalize ∑ j, K j * x j = B
  have g1 : w * (t + 1) - B = (w * t - B) + w := by ring
  have g2 : w * (t - 1) - B = (w * t - B) - w := by ring
  have g3 : ∀ i, w * t - (B + K i) = (w * t - B) - K i := by intro i; ring
  have g4 : ∀ i, w * t - (B - K i) = (w * t - B) + K i := by intro i; ring
  simp only [g1, g2, g3, g4]
  generalize w * t - B = A
  have l : Real.cos (A + w) + Real.cos (A - w) = 2 * Real.cos A * Real.cos w := by rw [Real.cos_add, Real.cos_sub]; ring
  have r : ∀ i, Real.cos (A - K i) + Real.cos (A + K i) = 2 * Real.cos A * Real.cos (K i) := by intro i; rw [Real.cos_add, Real.cos_sub]; ring
  rw [sum_congr rfl (fun i _ => r i), ← mul_sum, ← pace, eq_sub_iff_add_eq, l]; field_simp; ring
end News
#print axioms News.act_forced
#print axioms News.mean_loses
#print axioms News.twice
#print axioms News.still
#print axioms News.swap
#print axioms News.kept
#print axioms News.by_chance
#print axioms News.apart
#print axioms News.never_stuck
#print axioms News.one_wave
#print axioms News.front
#print axioms News.wave
