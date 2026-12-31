import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Algebra.BigOperators.Ring
import Mathlib.Algebra.Order.Chebyshev
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Tactic
/-! # Where the turn makes a wave. Lean 4.15.0, Mathlib. Agent-written, Dec 31, 2026. (CHAIN step 218)
A net, any net. Each place holds an amount. The act: new = g x (the sum of what its neighbours hold) - (what it held before). The turn in whole numbers is g = 1 (step 174; the register's own turn is that by odd and even).
The act of the forty-third Ellis run is g = 2 / (number of neighbours). A wave over the net is an amount for each place, w, whose neighbour sum is s times itself; then it stays that wave, and only its size F changes:
   F (t + 2) = g s F (t + 1) - F t.   Write c for g s.
1. `one_wave`: that. 2. `kept`: F (t+1)² - c F (t+1) F t + (F t)² stays the same. 3. `in_bounds`: if c² < 4, then F stays in bounds. 4. `runs_away`: if c ≥ 2, F grows without end from 0 and then 1, and for c > 2 by a factor of c - 1
at least at each beat (`by_a_factor`). 5. `alike`: where every place has n neighbours, "the same everywhere" is a wave with s = n. So nothing is multiplied without end only if g n ≤ 2, and with whole numbers only if n ≤ 2: a row or a ring.
`no_wave_beyond`: a wave that is greatest somewhere has |s| ≤ n. 7. `mean_of_rows`. 8. `edge`. 9. `no_wave_faster`, `packet_speed`, `slant`. 10. `few_places`, `not_all_round`: a whole amount can not thin out.
6. `swings`: for c = 2 cos ω the size swings, with ω for each beat; so for g n < 2 "the same everywhere" has a beat of its own, and for g n = 2 it stays as it is (`stands`). -/
open Finset
namespace WhereTheTurnWaves
variable {V : Type*} (N : V → Finset V)
/-- the act -/
def act (g : ℝ) (now before : V → ℝ) : V → ℝ := fun a => g * ∑ b ∈ N a, now b - before a
/-- what is held after t beats -/
def held (g : ℝ) (u v : V → ℝ) : ℕ → V → ℝ
  | 0 => u
  | 1 => v
  | t + 2 => act N g (held g u v (t + 1)) (held g u v t)
/-- the size of a wave -/
def F (c x y : ℝ) : ℕ → ℝ
  | 0 => x
  | 1 => y
  | t + 2 => c * F c x y (t + 1) - F c x y t
/-- **1.** -/
theorem one_wave (g s x y : ℝ) (w : V → ℝ) (h : ∀ a, ∑ b ∈ N a, w b = s * w a) : ∀ t a, held N g (fun a => x * w a) (fun a => y * w a) t a = F (g * s) x y t * w a
  | 0, _ => rfl
  | 1, _ => rfl
  | t + 2, a => by
    show g * ∑ b ∈ N a, held N g _ _ (t + 1) b - held N g _ _ t a = (g * s * F (g * s) x y (t + 1) - F (g * s) x y t) * w a
    rw [one_wave g s x y w h t a, sum_congr rfl fun b _ => one_wave g s x y w h (t + 1) b, ← mul_sum, h]; ring
/-- **2. Something is kept.** -/
def Q (c a b : ℝ) : ℝ := b ^ 2 - c * b * a + a ^ 2
theorem kept (c x y : ℝ) : ∀ t, Q c (F c x y t) (F c x y (t + 1)) = Q c x y
  | 0 => rfl
  | t + 1 => by rw [← kept c x y t]; show Q c (F c x y (t + 1)) (c * F c x y (t + 1) - F c x y t) = _; unfold Q; ring
/-- **3. In bounds.** -/
theorem in_bounds {c : ℝ} (h : c ^ 2 < 4) (x y : ℝ) (t : ℕ) : F c x y t ^ 2 ≤ Q c x y / (1 - c ^ 2 / 4) := by
  have p : 0 < 1 - c ^ 2 / 4 := by linarith
  rw [le_div_iff₀ p, ← kept c x y t]; unfold Q; nlinarith [sq_nonneg (F c x y (t + 1) - c / 2 * F c x y t)]
/-- **4. It runs away.** Begin with nothing, and then 1. -/
theorem runs_away {c : ℝ} (h : 2 ≤ c) : ∀ t, F c 0 1 t ≤ F c 0 1 (t + 1) - 1 ∧ (t : ℝ) ≤ F c 0 1 t
  | 0 => by simp [F]
  | t + 1 => by
    obtain ⟨a, b⟩ := runs_away h t
    have e : F c 0 1 (t + 1 + 1) = c * F c 0 1 (t + 1) - F c 0 1 t := rfl
    have p : (0 : ℝ) ≤ F c 0 1 (t + 1) := by have : (0 : ℝ) ≤ t := by positivity
                                             linarith
    refine ⟨by rw [e]; nlinarith, by push_cast; linarith⟩
theorem by_a_factor {c : ℝ} (h : 2 ≤ c) (t : ℕ) : (c - 1) ^ t ≤ F c 0 1 (t + 1) := by
  induction t with
  | zero => simp [F]
  | succ t ih =>
    have a := (runs_away h t).1
    have e : F c 0 1 (t + 1 + 1) = c * F c 0 1 (t + 1) - F c 0 1 t := rfl
    rw [pow_succ, e]; nlinarith
/-- **5. A net on which every place has n neighbours.** Begin with nothing anywhere, then 1 everywhere. -/
theorem alike (g : ℝ) (n : ℕ) (h : ∀ a, (N a).card = n) (t : ℕ) (a : V) : held N g (fun _ => 0) (fun _ => 1) t a = F (g * n) 0 1 t := by
  have := one_wave N g n 0 1 (fun _ => 1) (fun a => by simp [h a]) t a; simpa using this
/-- with whole numbers, three neighbours or more: more than any bound, at every place -/
theorem whole_numbers {n : ℕ} (h : ∀ a, (N a).card = n) (hn : 3 ≤ n) (t : ℕ) (a : V) : (2 : ℝ) ^ t ≤ held N 1 (fun _ => 0) (fun _ => 1) (t + 1) a := by
  have r : (3 : ℝ) ≤ n := by exact_mod_cast hn
  rw [alike N 1 n h, one_mul]; exact (pow_le_pow_left₀ (by norm_num) (by linarith) t).trans (by_a_factor (by linarith) t)
/-- two neighbours, or fewer: every wave has |s| ≤ n, so c² ≤ 4 -/
theorem no_wave_beyond {n : ℕ} (h : ∀ a, (N a).card = n) {w : V → ℝ} {s : ℝ} (hw : ∀ a, ∑ b ∈ N a, w b = s * w a) {a : V} (top : ∀ b, |w b| ≤ |w a|) (some : w a ≠ 0) : |s| ≤ n := by
  have p : 0 < |w a| := abs_pos.2 some
  have : |s| * |w a| ≤ n * |w a| := by
    rw [← abs_mul, ← hw a]; exact (abs_sum_le_sum_abs _ _).trans ((sum_le_sum fun b _ => top b).trans (by rw [sum_const, h a, nsmul_eq_mul]))
  exact le_of_mul_le_mul_right this p
/-- **6.** -/
theorem swings (ω : ℝ) : ∀ t : ℕ, F (2 * Real.cos ω) 0 (Real.sin ω) t = Real.sin (t * ω)
  | 0 => by simp [F]
  | 1 => by simp [F]
  | t + 2 => by
    show 2 * Real.cos ω * F _ 0 _ (t + 1) - F _ 0 _ t = _
    rw [swings ω t, swings ω (t + 1), show ((t + 2 : ℕ) : ℝ) * ω = (t * ω + ω) + ω by push_cast; ring, show ((t + 1 : ℕ) : ℝ) * ω = t * ω + ω by push_cast; ring, Real.sin_add (t * ω + ω), Real.cos_add, Real.sin_add]
    linear_combination Real.sin (t * ω) * Real.sin_sq_add_cos_sq ω
theorem stands (x : ℝ) : ∀ t, F 2 x x t = x
  | 0 => rfl
  | 1 => rfl
  | t + 2 => by show 2 * F 2 x x (t + 1) - F 2 x x t = x; rw [stands x t, stands x (t + 1)]; ring
/-- what is held after t beats, counted from the first beat on -/
def H (g : ℝ) : ℕ → (V → ℝ) → (V → ℝ) → V → ℝ
  | 0, u, _ => u
  | t + 1, u, v => H g t v (act N g v u)
theorem same_thing (g : ℝ) (u v : V → ℝ) : ∀ t, held N g u v (t + 1) = held N g v (act N g v u) t
  | 0 => rfl
  | 1 => rfl
  | t + 2 => by
    show act N g (held N g u v (t + 2)) (held N g u v (t + 1)) = act N g (held N g v (act N g v u) (t + 1)) (held N g v (act N g v u) t)
    rw [same_thing g u v t, same_thing g u v (t + 1)]
theorem H_is_held (g : ℝ) : ∀ t (u v : V → ℝ), H N g t u v = held N g u v t
  | 0, _, _ => rfl
  | t + 1, u, v => by rw [same_thing]; exact H_is_held g t _ _
section Chance
variable {K : Type*} [Fintype K]
theorem H_mean (g : ℝ) (p : K → ℝ) : ∀ t (u v : K → V → ℝ) (a : V), H N g t (fun a => ∑ l, p l * u l a) (fun a => ∑ l, p l * v l a) a = ∑ l, p l * H N g t (u l) (v l) a
  | 0, _, _, _ => rfl
  | t + 1, u, v, a => by
    show H N g t _ (act N g _ _) a = ∑ l, p l * H N g t (v l) (act N g (v l) (u l)) a
    rw [← H_mean g p t]; congr 1; funext b; unfold act
    rw [sum_comm]; simp_rw [mul_sub, sum_sub_distrib, ← mul_sum]; congr 1
    rw [mul_sum]; exact sum_congr rfl fun l _ => by ring
/-- **7. The act of run 43 is the row's own turn, in the mean over the directions.** At each beat chance picks one direction l, and the turn (g = 1) then counts only the neighbours along l, `R l a`.
`mean` is the mean over all picks, the first pick first. -/
noncomputable def mean (R : K → V → Finset V) : ℕ → (V → ℝ) → (V → ℝ) → V → ℝ
  | 0, u, _ => u
  | t + 1, u, v => fun a => ∑ l, (1 / (Fintype.card K : ℝ)) * mean R t v (act (R l) 1 v u) a
theorem mean_of_rows [Nonempty K] (R : K → V → Finset V) (h : ∀ (f : V → ℝ) a, ∑ b ∈ N a, f b = ∑ l, ∑ b ∈ R l a, f b) :
    ∀ t (u v : V → ℝ) (a : V), mean R t u v a = held N (1 / (Fintype.card K : ℝ)) u v t a := by
  have k0 : (Fintype.card K : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have one : ∀ x : ℝ, ∑ _l : K, (1 / (Fintype.card K : ℝ)) * x = x := fun x => by rw [sum_const, card_univ, nsmul_eq_mul]; field_simp
  intro t
  suffices ∀ (u v : V → ℝ) (a : V), mean R t u v a = H N (1 / (Fintype.card K : ℝ)) t u v a from fun u v a => by rw [this, H_is_held]
  induction t with
  | zero => intro _ _ _; rfl
  | succ t ih =>
    intro u v a
    show ∑ l, (1 / (Fintype.card K : ℝ)) * mean R t v (act (R l) 1 v u) a = H N _ t v (act N _ v u) a
    simp_rw [ih]
    rw [← H_mean N _ (fun _ => 1 / (Fintype.card K : ℝ)) t (fun _ => v) (fun l => act (R l) 1 v u) a]
    have e1 : (fun a => ∑ _l : K, (1 / (Fintype.card K : ℝ)) * v a) = v := funext fun b => one (v b)
    have e2 : (fun a => ∑ l, (1 / (Fintype.card K : ℝ)) * act (R l) 1 v u a) = act N (1 / (Fintype.card K : ℝ)) v u := by
      funext b; unfold act; simp_rw [one_mul, mul_sub, sum_sub_distrib]; rw [one, ← mul_sum, h]
    rw [e1, e2]
end Chance
/-- **8. The edge.** How fast a wave swings, 2 - 2 cos ω, is what "the same everywhere" has, 2 - g n, and g times what the wave takes off, n - s. On a row g = 1 and n = 2: the first part is nothing, by whole numbers alone. -/
theorem edge (g n s ω : ℝ) (h : 2 * Real.cos ω = g * s) : 2 - 2 * Real.cos ω = (2 - g * n) + g * (n - s) := by rw [h]; ring
/-- **9. No wave is faster (the Maldacena session's `no_wave_faster`, here for every g up to 1/k).** The net of straight steps in k directions, a wave that turns by a l for each link along l, and by w for each beat:
cos w = g x (sum of the cos (a l)). A packet of such waves goes at g sin (a l) / sin w along l (`packet_speed`). The square of its speed is g² k at most, for every wave, long or short, in every direction. With g = 1/k that is 1/k. -/
theorem no_wave_faster {ι : Type*} [Fintype ι] (g w : ℝ) (a : ι → ℝ) (g0 : 0 ≤ g) (small : g * Fintype.card ι ≤ 1) (rule : Real.cos w = g * ∑ l, Real.cos (a l)) (moves : Real.sin w ≠ 0) :
    ∑ l, (g * Real.sin (a l) / Real.sin w) ^ 2 ≤ g ^ 2 * Fintype.card ι := by
  have k0 : (0 : ℝ) ≤ Fintype.card ι := Nat.cast_nonneg _
  have ch : (∑ l, Real.cos (a l)) ^ 2 ≤ Fintype.card ι * ∑ l, Real.cos (a l) ^ 2 := by simpa using sq_sum_le_card_mul_sum_sq (s := (univ : Finset ι)) (f := fun l => Real.cos (a l))
  have e : ∑ l, Real.sin (a l) ^ 2 = Fintype.card ι - ∑ l, Real.cos (a l) ^ 2 := by
    rw [eq_sub_iff_add_eq, ← sum_add_distrib]; simp [Real.sin_sq_add_cos_sq]
  have s2 : 0 < Real.sin w ^ 2 := by positivity
  have pos : 0 ≤ ∑ l, Real.cos (a l) ^ 2 := sum_nonneg fun _ _ => sq_nonneg _
  have key : Fintype.card ι * (g * ∑ l, Real.cos (a l)) ^ 2 ≤ ∑ l, Real.cos (a l) ^ 2 := by
    have q : (g * (Fintype.card ι : ℝ)) ^ 2 ≤ 1 := pow_le_one₀ (by positivity) small
    calc Fintype.card ι * (g * ∑ l, Real.cos (a l)) ^ 2 = g ^ 2 * Fintype.card ι * (∑ l, Real.cos (a l)) ^ 2 := by ring
      _ ≤ g ^ 2 * Fintype.card ι * (Fintype.card ι * ∑ l, Real.cos (a l) ^ 2) := mul_le_mul_of_nonneg_left ch (by positivity)
      _ = (g * (Fintype.card ι : ℝ)) ^ 2 * ∑ l, Real.cos (a l) ^ 2 := by ring
      _ ≤ 1 * ∑ l, Real.cos (a l) ^ 2 := mul_le_mul_of_nonneg_right q pos
      _ = _ := one_mul _
  simp_rw [div_pow, mul_pow]; rw [← sum_div, ← mul_sum, div_le_iff₀ s2, e, Real.sin_sq w, rule, mul_assoc]
  exact mul_le_mul_of_nonneg_left (by nlinarith) (sq_nonneg g)
/-- the speed of a packet: how the beat's turn w changes with the turn x along one direction; C is the sum over the other directions -/
theorem packet_speed (g C : ℝ) (W : ℝ → ℝ) (x v : ℝ) (rule : ∀ y, Real.cos (W y) = g * (Real.cos y + C)) (h : HasDerivAt W v x) (moves : Real.sin (W x) ≠ 0) : v = g * Real.sin x / Real.sin (W x) := by
  have a := h.cos
  have b := ((Real.hasDerivAt_cos x).add_const C).const_mul g
  rw [show (fun y => Real.cos (W y)) = fun y => g * (Real.cos y + C) from funext rule] at a
  have := a.unique b
  field_simp; linarith
/-- along the slant, all a l alike, nothing lags: with g = 1/k the wave turns by a for each beat too -/
theorem slant {k : ℕ} (k0 : (k : ℝ) ≠ 0) (a : ℝ) : 1 / (k : ℝ) * ∑ _l : Fin k, Real.cos a = Real.cos a := by simp [k0]
/-- **10. A whole amount can not thin out.** No rule is assumed here, linear or not. If the amounts are whole and their squares add up to C at most, then at most C places have something. -/
theorem few_places (H : V → ℤ) (S : Finset V) (C : ℕ) (h : ∑ a ∈ S, H a ^ 2 ≤ C) : (S.filter fun a => H a ≠ 0).card ≤ C := by
  have : ((S.filter fun a => H a ≠ 0).card : ℤ) ≤ ∑ a ∈ S, H a ^ 2 := by
    rw [card_eq_sum_ones, Nat.cast_sum, sum_filter]
    refine sum_le_sum fun a _ => ?_
    split_ifs with q
    · have : 0 < H a ^ 2 := by positivity
      push_cast; linarith
    · positivity
  exact_mod_cast this.trans h
/-- So whatever goes out from a start whose squares add up to C, at no beat is there something in each of more than C regions that do not overlap: it can not go out alike in all directions. -/
theorem not_all_round [DecidableEq V] {K : Type*} [Fintype K] (H : ℕ → V → ℤ) (C : ℕ) (kept : ∀ t S, ∑ a ∈ S, H t a ^ 2 ≤ C) (region : K → V → Prop) (apart : ∀ i j a, region i a → region j a → i = j)
    (t : ℕ) (all : ∀ i, ∃ a, region i a ∧ H t a ≠ 0) : Fintype.card K ≤ C := by
  choose a ha using all
  have inj : Function.Injective a := fun i j e => apart i j (a i) (ha i).1 (e ▸ (ha j).1)
  have := few_places (H t) (univ.image a) C (kept t _)
  rwa [filter_true_of_mem (by simp only [mem_image, mem_univ, true_and]; rintro _ ⟨i, rfl⟩; exact (ha i).2), card_image_of_injective _ inj, card_univ] at this
end WhereTheTurnWaves
#print axioms WhereTheTurnWaves.one_wave
#print axioms WhereTheTurnWaves.kept
#print axioms WhereTheTurnWaves.in_bounds
#print axioms WhereTheTurnWaves.runs_away
#print axioms WhereTheTurnWaves.by_a_factor
#print axioms WhereTheTurnWaves.alike
#print axioms WhereTheTurnWaves.whole_numbers
#print axioms WhereTheTurnWaves.no_wave_beyond
#print axioms WhereTheTurnWaves.swings
#print axioms WhereTheTurnWaves.stands
#print axioms WhereTheTurnWaves.mean_of_rows
#print axioms WhereTheTurnWaves.edge
#print axioms WhereTheTurnWaves.no_wave_faster
#print axioms WhereTheTurnWaves.packet_speed
#print axioms WhereTheTurnWaves.slant
#print axioms WhereTheTurnWaves.few_places
#print axioms WhereTheTurnWaves.not_all_round
