import Mathlib
/-! # Does a closed space of cells grow? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026.
All cells are alike: four places, six edges of one length l. n cells stand round each edge. x = how fast l changes, by the time in the middle of a cell. u = the square of how fast l changes, by the own time of the places. Ticks count with the opposite sign. -/
open Finset
namespace Expand
/-! ## One cell that grows -/
/-- **1. The angle between two walls.** In a cell with edges x per tick the walls go outward with v, v² = x² / 24. Two walls have the directions m, m' with m · m' = -1/3. As planes in four directions they meet at the angle whose cosine is this: -/
theorem wall_angle (x : ℝ) (h : x ^ 2 < 24) : -((-(1 / 3)) - x ^ 2 / 24) / (1 - x ^ 2 / 24) = (8 + x ^ 2) / (24 - x ^ 2) := by
  have : 24 - x ^ 2 ≠ 0 := by linarith
  have : 1 - x ^ 2 / 24 ≠ 0 := by intro h'; apply this; linarith
  field_simp; ring
/-- the numbers of the cell: places at s (1,1,1), s (1,-1,-1), s (-1,1,-1), s (-1,-1,1). An edge squared is 8 s², a place is at the squared distance 3 s², the middle of an edge at s², a wall at s²/3; and the walls' directions have the product -1/3. -/
theorem cell_numbers (s : ℝ) : (s - s) ^ 2 + (s - -s) ^ 2 + (s - -s) ^ 2 = 8 * s ^ 2 ∧ s ^ 2 + s ^ 2 + s ^ 2 = 3 * s ^ 2 ∧ ((s + s) / 2) ^ 2 + ((s + -s) / 2) ^ 2 + ((s + -s) / 2) ^ 2 = s ^ 2 ∧ (s - s - s) ^ 2 / 3 = s ^ 2 / 3 ∧ ((1 : ℝ) * 1 + 1 * -1 + 1 * -1) / 3 = -(1 / 3) := by
  refine ⟨by ring, by ring, by ring, by ring, by norm_num⟩
/-- in the own time of the places: x² = u / (1 + 3 u / 8) -/
theorem own_time (u : ℝ) (h : 0 ≤ u) : (8 + u / (1 + 3 * u / 8)) / (24 - u / (1 + 3 * u / 8)) = (2 + u) / (6 + 2 * u) := by
  have a : 1 + 3 * u / 8 ≠ 0 := by positivity
  have b : 24 - u / (1 + 3 * u / 8) = (24 + 8 * u) / (1 + 3 * u / 8) := by field_simp; ring
  have c : 8 + u / (1 + 3 * u / 8) = (8 + 4 * u) / (1 + 3 * u / 8) := by field_simp; ring
  rw [b, c, div_div_div_cancel_right₀ a, div_eq_div_iff (by positivity) (by positivity)]; ring
/-- the angle, and the gap round an edge -/
noncomputable def angle (u : ℝ) : ℝ := Real.arccos ((2 + u) / (6 + 2 * u))
noncomputable def gap (n : ℕ) (u : ℝ) : ℝ := 2 * Real.pi - n * angle u
/-- **2. Growth opens the gaps, but not without end.** The angle goes down from arccos (1/3), and stays above a sixth of a turn. -/
theorem angle_range (u : ℝ) (h : 0 ≤ u) : Real.pi / 3 < angle u ∧ angle u ≤ angle 0 := by
  have p : 0 < 6 + 2 * u := by positivity
  constructor
  · rw [show Real.pi / 3 = Real.arccos (1 / 2) by rw [← Real.cos_pi_div_three, Real.arccos_cos (by positivity) (by linarith [Real.pi_pos])]]
    apply Real.strictAntiOn_arccos
    · constructor
      · have : 0 ≤ (2 + u) / (6 + 2 * u) := by positivity
        linarith
      · rw [div_le_one p]; linarith
    · constructor <;> norm_num
    · rw [div_lt_div_iff p two_pos]; linarith
  · apply Real.strictAntiOn_arccos.antitoneOn
    · constructor <;> norm_num
    · constructor
      · have : 0 ≤ (2 + u) / (6 + 2 * u) := by positivity
        linarith
      · rw [div_le_one p]; linarith
    · rw [div_le_div_iff (by norm_num) p]; linarith
/-- **3. Three, four or five cells round an edge close up; six or more do not.** -/
theorem closes (n : ℕ) (h : n ≤ 5) : 0 < gap n 0 := by
  have c5 : Real.cos (2 * Real.pi / 5) < 1 / 3 := by
    rw [show 2 * Real.pi / 5 = 2 * (Real.pi / 5) by ring, Real.cos_two_mul, Real.cos_pi_div_five]
    nlinarith [Real.sq_sqrt (show (0 : ℝ) ≤ 5 by norm_num), Real.sqrt_nonneg 5, show Real.sqrt 5 < 2.24 by rw [Real.sqrt_lt' (by norm_num)]; norm_num]
  have a : angle 0 < 2 * Real.pi / 5 := by
    unfold angle; rw [show (2 + (0 : ℝ)) / (6 + 2 * 0) = 1 / 3 by norm_num]
    by_contra k; push_neg at k
    have := Real.cos_le_cos_of_nonneg_of_le_pi (by positivity) (Real.arccos_le_pi _) k
    rw [Real.cos_arccos (by norm_num) (by norm_num)] at this; linarith
  have b : (n : ℝ) ≤ 5 := by exact_mod_cast h
  have q : 0 < angle 0 := lt_trans (by positivity) (angle_range 0 le_rfl).1
  unfold gap; nlinarith
theorem opens (n : ℕ) (h : 6 ≤ n) : gap n 0 < 0 := by
  have b : (6 : ℝ) ≤ n := by exact_mod_cast h
  have := (angle_range 0 le_rfl).1
  unfold gap; nlinarith [Real.pi_pos]
/-! ## The whole space -/
/-- **4. It cannot rest.** At rest the store is N l g - M, with g the gap. All edges longer by d must cost the same as shorter by d. That is so only if there is no gap. -/
theorem no_rest (N M g l : ℝ) (hN : 0 < N) (hg : g ≠ 0) : ¬ ∀ d, N * (l + d) * g - M = N * (l - d) * g - M := by
  intro h; have := h 1; have : N * g = 0 := by linarith
  rcases mul_eq_zero.1 this with a | a
  · exact hN.ne' a
  · exact hg a
/-- **4b. No closed net with matter can rest, whatever its shape.** E = the edges, P = the places, l = any lengths, c = the paces of the clocks at the places, m = the matter there. An edge counts at the mean pace of its two ends. The gaps do not change if all lengths are made longer by one factor (angles are ratios). If the store is at rest under one factor for all clocks and under one factor for all lengths, there is no matter. -/
theorem no_rest_at_all {E P : Type*} [Fintype E] [Fintype P] (k : ℝ) (l : E → ℝ) (gaps : (E → ℝ) → E → ℝ) (ends : E → P × P) (c m : P → ℝ)
    (ratios : ∀ s : ℝ, 0 < s → gaps (fun e => s * l e) = gaps l)
    (V : (P → ℝ) → (E → ℝ) → ℝ) (hV : ∀ c l, V c l = -k * ∑ e, (c (ends e).1 + c (ends e).2) / 2 * l e * gaps l e + ∑ p, m p * c p)
    (clocks : V (fun p => (1 + 1 / 2) * c p) l = V (fun p => (1 - 1 / 2) * c p) l) (lengths : V c (fun e => (1 + 1 / 2) * l e) = V c (fun e => (1 - 1 / 2) * l e)) : ∑ p, m p * c p = 0 := by
  have a : ∀ s : ℝ, V (fun p => s * c p) l = s * (-k * ∑ e, (c (ends e).1 + c (ends e).2) / 2 * l e * gaps l e + ∑ p, m p * c p) := by
    intro s; rw [hV, mul_add]; congr 1
    · rw [mul_sum, mul_sum, mul_sum]; apply sum_congr rfl; intro e _; ring
    · rw [mul_sum]; apply sum_congr rfl; intro p _; ring
  have b : ∀ s : ℝ, 0 < s → V c (fun e => s * l e) = s * (-k * ∑ e, (c (ends e).1 + c (ends e).2) / 2 * l e * gaps l e) + ∑ p, m p * c p := by
    intro s h; rw [hV, ratios s h]; congr 1
    rw [mul_sum, mul_sum, mul_sum]; apply sum_congr rfl; intro e _; ring
  rw [a, a] at clocks; rw [b _ (by norm_num), b _ (by norm_num)] at lengths; linarith
/-- **5. Coarse cells cannot be small.** The rule for the ticks says N l g(u) = M √(1 + u/4). So l is never below M / (N (2π - n π/3)). -/
theorem smallest (N M l u : ℝ) (n : ℕ) (hn : 0 < n) (hn5 : n ≤ 5) (hN : 0 < N) (hM : 0 < M) (hl : 0 < l) (hu : 0 ≤ u) (rule : N * l * gap n u = M * Real.sqrt (1 + u / 4)) : M / (N * (2 * Real.pi - n * (Real.pi / 3))) < l := by
  have s : 1 ≤ Real.sqrt (1 + u / 4) := by rw [Real.one_le_sqrt]; linarith
  have np : (0 : ℝ) < n := by exact_mod_cast hn
  have n5 : (n : ℝ) ≤ 5 := by exact_mod_cast hn5
  have g : gap n u < 2 * Real.pi - n * (Real.pi / 3) := by unfold gap; nlinarith [(angle_range u hu).1]
  have q : 0 < 2 * Real.pi - n * (Real.pi / 3) := by nlinarith [Real.pi_pos]
  rw [div_lt_iff (by positivity)]
  have : N * l * gap n u < N * l * (2 * Real.pi - n * (Real.pi / 3)) := mul_lt_mul_of_pos_left g (by positivity)
  nlinarith
/-! ## Fine cells: Friedmann's law -/
/-- **6. Growth counts as gap.** For small u the angle goes down by u / (12 √2). -/
theorem growth_is_gap : HasDerivAt angle (-(1 / (12 * Real.sqrt 2))) 0 := by
  have f : HasDerivAt (fun u : ℝ => (2 + u) / (6 + 2 * u)) (1 / 18) 0 := by
    have := ((hasDerivAt_id (0 : ℝ)).const_add 2).div (((hasDerivAt_id (0 : ℝ)).const_mul 2).const_add 6) (by norm_num)
    convert this using 1; norm_num
  have g : HasDerivAt Real.arccos (-(1 / Real.sqrt (1 - (1 / 3) ^ 2))) (1 / 3) := Real.hasDerivAt_arccos (by norm_num) (by norm_num)
  have g' : HasDerivAt Real.arccos (-(1 / Real.sqrt (1 - (1 / 3) ^ 2))) ((2 + (0 : ℝ)) / (6 + 2 * 0)) := by convert g using 1; norm_num
  have := g'.comp (0 : ℝ) f
  convert this using 1
  have e : Real.sqrt (1 - (1 / 3) ^ 2) = 2 * Real.sqrt 2 / 3 := by
    have h := Real.sq_sqrt (show (0 : ℝ) ≤ 2 by norm_num)
    rw [show (1 : ℝ) - (1 / 3) ^ 2 = (2 * Real.sqrt 2 / 3) ^ 2 by linear_combination (-(4 / 9)) * h, Real.sqrt_sq (by positivity)]
  rw [e]; field_simp; ring
/-- **7. Friedmann's law.** Space is a sphere of radius a, cut into many small cells: l = k a, with the content V = C l³ / (6 √2) for C cells, and n N = 6 C. Let the gap be n / (12 √2) times (l² / a² + the squared rate of l): the curving of space and its growth count alike. Then the rule N l g = M says 3 V (1 + a'²) / a² = M. -/
theorem friedmann (N C n k a r : ℝ) (ha : a ≠ 0) (count : n * N = 6 * C) :
    N * (k * a) * (n / (12 * Real.sqrt 2) * ((k * a) ^ 2 / a ^ 2 + (k * r) ^ 2)) = 3 * (C * (k * a) ^ 3 / (6 * Real.sqrt 2)) * (1 + r ^ 2) / a ^ 2 := by
  have h1 : (k * a) ^ 2 / a ^ 2 = k ^ 2 := by rw [div_eq_iff (pow_ne_zero 2 ha)]; ring
  have h2 : 3 * (C * (k * a) ^ 3 / (6 * Real.sqrt 2)) * (1 + r ^ 2) / a ^ 2 = (6 * C) * (k * a) * (1 / (12 * Real.sqrt 2)) * (k ^ 2 + (k * r) ^ 2) := by
    rw [div_eq_iff (pow_ne_zero 2 ha)]; ring
  rw [h1, h2, ← count]; ring
/-- **8. It slows.** Under that law, a (1 + a'²) = A, the growth always slows, a has a largest value A, and there it turns. -/
theorem slows (a r : ℝ → ℝ) (q A : ℝ) (t : ℝ) (ha : ∀ s, 0 < a s) (h1 : ∀ s, HasDerivAt a (r s) s) (h2 : HasDerivAt r q t) (law : ∀ s, a s * (1 + r s ^ 2) = A) (moving : r t ≠ 0) : q = -(1 + r t ^ 2) / (2 * a t) ∧ q < 0 ∧ a t < A := by
  have d := (h1 t).mul ((h2.pow 2).const_add 1)
  have c : HasDerivAt (fun s => a s * (1 + r s ^ 2)) 0 t := by rw [show (fun s => a s * (1 + r s ^ 2)) = fun _ => A from funext law]; exact hasDerivAt_const t A
  have e := d.unique c
  simp only [Nat.cast_ofNat, Nat.add_one_sub_one, pow_one] at e
  have e2 : r t * ((1 + r t ^ 2) + 2 * a t * q) = 0 := by linarith
  have e3 := (mul_eq_zero.1 e2).resolve_left moving
  have p := ha t
  have q1 : q = -(1 + r t ^ 2) / (2 * a t) := by field_simp; linarith
  refine ⟨q1, ?_, ?_⟩
  · rw [q1]; apply div_neg_of_neg_of_pos <;> nlinarith [sq_nonneg (r t)]
  · rw [← law t]; have : 0 < r t ^ 2 := by positivity
    nlinarith
/-! ## Light -/
/-- **9. Light arrives stretched by just the growth.** Light goes over 1 / l t links in each tick (l = the length of a link then). T = the count of links it has gone, from some fixed tick on. Light that leaves at t over D links arrives at the tick R t. Then two crests that leave one tick apart arrive l (R t) / l t ticks apart. -/
theorem stretched (l T R : ℝ → ℝ) (D b t : ℝ) (hl : ∀ s, 0 < l s) (hT : ∀ s, HasDerivAt T (1 / l s) s) (way : ∀ s, T (R s) = T s + D) (hR : HasDerivAt R b t) : b = l (R t) / l t := by
  have x := (hT (R t)).comp t hR
  have y : HasDerivAt (T ∘ R) (1 / l t) t := by rw [show T ∘ R = fun s => T s + D from funext way]; exact (hT t).add_const D
  have e := x.unique y
  have p := hl (R t); have q := hl t
  field_simp at e ⊢; linarith
end Expand
#print axioms Expand.own_time
#print axioms Expand.angle_range
#print axioms Expand.closes
#print axioms Expand.opens
#print axioms Expand.no_rest
#print axioms Expand.no_rest_at_all
#print axioms Expand.smallest
#print axioms Expand.growth_is_gap
#print axioms Expand.friedmann
#print axioms Expand.slows
#print axioms Expand.stretched
