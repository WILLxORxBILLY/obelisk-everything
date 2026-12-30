import Mathlib
/-! # Is a tick just one more edge? Lean 4.15.0, Mathlib v4.15.0. Agent-written, Dec 30, 2026.
Four directions: three of space and the ticks. s a = with what number a square counts along direction a: 1 for space, σ for the ticks. H a b = by how much squared lengths are changed. K = the steps of a wave along the four directions. -/
open Finset
namespace Tick
/-! ## The strip over an edge -/
/-- **1. One pace for all is an area.** Over an edge of length l stand the ticks of its two places, t (1 - F) and t (1 - G) long. The strip between them has the area t l (1 - the mean of F and G). -/
theorem strip (l t F G : ℝ) : l * ((t * (1 - F) + t * (1 - G)) / 2) = t * ((1 - (F + G) / 2) * l) := by ring
/-! ## The store in four directions: the rule of `Stretch.lean`, with the numbers s -/
abbrev Tab := Fin 4 → Fin 4 → ℝ
def sq (s K : Fin 4 → ℝ) : ℝ := ∑ a, s a * K a ^ 2
def tr (s : Fin 4 → ℝ) (H : Tab) : ℝ := ∑ a, s a * H a a
def kh (s K : Fin 4 → ℝ) (H : Tab) (b : Fin 4) : ℝ := ∑ a, s a * K a * H a b
def khk (s K : Fin 4 → ℝ) (H : Tab) : ℝ := ∑ b, s b * K b * kh s K H b
def nrm (s : Fin 4 → ℝ) (H : Tab) : ℝ := ∑ a, ∑ b, s a * s b * H a b ^ 2
noncomputable def store (c : ℝ) (s K : Fin 4 → ℝ) (H : Tab) : ℝ := c / 2 * (sq s K * nrm s H - 2 * ∑ b, s b * kh s K H b ^ 2 + 2 * khk s K H * tr s H - sq s K * tr s H ^ 2)
def shift (K ξ : Fin 4 → ℝ) : Tab := fun a b => K a * ξ b + K b * ξ a
/-- **2. To move a thing changes nothing real, along the ticks as well.** This holds for all numbers s, whatever their signs. A move along the ticks is another choice of its own time. -/
theorem unseen (c : ℝ) (s K ξ : Fin 4 → ℝ) (H : Tab) (e : ∀ a b, H a b = H b a) : store c s K (H + shift K ξ) = store c s K H := by
  have e1 := e 1 0; have e2 := e 2 0; have e3 := e 3 0; have e4 := e 2 1; have e5 := e 3 1; have e6 := e 3 2
  have h1 : nrm s (H + shift K ξ) = nrm s H + 4 * (∑ b, s b * kh s K H b * ξ b) + 2 * (sq s K * sq s ξ + (∑ a, s a * K a * ξ a) ^ 2) := by
    simp only [nrm, kh, sq, shift, Pi.add_apply, Fin.sum_univ_four, e1, e2, e3, e4, e5, e6]; ring
  have h2 : ∀ b, kh s K (H + shift K ξ) b = kh s K H b + sq s K * ξ b + (∑ a, s a * K a * ξ a) * K b := by
    intro b; simp only [kh, sq, shift, Pi.add_apply, Fin.sum_univ_four]; ring
  have h3 : khk s K (H + shift K ξ) = khk s K H + 2 * sq s K * (∑ a, s a * K a * ξ a) := by
    unfold khk; simp only [h2]; simp only [sq, Fin.sum_univ_four]; ring
  have h4 : tr s (H + shift K ξ) = tr s H + 2 * (∑ a, s a * K a * ξ a) := by simp only [tr, shift, Pi.add_apply, Fin.sum_univ_four]; ring
  have h5 : ∑ b, s b * kh s K (H + shift K ξ) b ^ 2 = ∑ b, s b * kh s K H b ^ 2 + sq s K ^ 2 * sq s ξ + 3 * (∑ a, s a * K a * ξ a) ^ 2 * sq s K + 2 * sq s K * (∑ b, s b * kh s K H b * ξ b) + 2 * (∑ a, s a * K a * ξ a) * khk s K H := by
    simp only [h2]; unfold khk; generalize kh s K H = k; simp only [sq, Fin.sum_univ_four]; ring
  unfold store; rw [h1, h3, h4, h5]; ring
/-- **3. At rest it is the store of `Ratio.lean`,** `total a (-2 a) 0 w F x y q`, whatever the sign of σ. A tick that is shorter by F changes its squared length 1/σ by -2F/σ. So F has no store of its own, and is tied to the lengths with the number that makes the ratio 1. -/
theorem at_rest (c w σ F x y q z : ℝ) (h : σ ≠ 0) :
    store c ![1, 1, 1, σ] ![0, 0, w, 0] ![![x, q, 0, 0], ![q, y, 0, 0], ![0, 0, z, 0], ![0, 0, 0, -2 * F / σ]] = c * w ^ 2 * (q ^ 2 - x * y) - (-2 * c) * F * w ^ 2 * (x + y) := by
  simp [store, sq, tr, kh, khk, nrm, Fin.sum_univ_four]; field_simp; ring
/-- **4. The news.** The two shapes p, q, with w steps along the way and v along the ticks -/
theorem news (c w v σ p q : ℝ) :
    store c ![1, 1, 1, σ] ![0, 0, w, v] ![![p, q, 0, 0], ![q, -p, 0, 0], ![0, 0, 0, 0], ![0, 0, 0, 0]] = c * (w ^ 2 + σ * v ^ 2) * (p ^ 2 + q ^ 2) := by
  simp [store, sq, tr, kh, khk, nrm, Fin.sum_univ_four]; ring
/-! ## The sign of the ticks -/
/-- **5. The sign is forced.** From the store of 4, a shape p that changes at the rate v carries c (w² p² - σ v²): this is what is kept. It is never below nothing just when σ is not above 0. -/
theorem sign_forced (c w σ : ℝ) (hc : 0 < c) : (∀ p v : ℝ, 0 ≤ c * (w ^ 2 * p ^ 2 - σ * v ^ 2)) ↔ σ ≤ 0 := by
  constructor
  · intro h; have := h 0 1; by_contra n; push_neg at n; nlinarith [mul_pos hc n]
  · intro h p v; apply mul_nonneg hc.le; nlinarith [mul_nonneg (neg_nonneg.2 h) (sq_nonneg v), mul_nonneg (sq_nonneg w) (sq_nonneg p)]
/-- that this is kept: for a shape that obeys the rule σ p'' = w² p -/
theorem is_kept (c w σ : ℝ) (p v : ℝ → ℝ) (hp : ∀ t, HasDerivAt p (v t) t) (u : ℝ → ℝ) (hv : ∀ t, HasDerivAt v (u t) t) (rule : ∀ t, σ * u t = w ^ 2 * p t) (t : ℝ) :
    HasDerivAt (fun t => c * (w ^ 2 * p t ^ 2 - σ * v t ^ 2)) 0 t := by
  have := ((((hp t).pow 2).const_mul (w ^ 2)).sub (((hv t).pow 2).const_mul σ)).const_mul c
  convert this using 1; simp only [Nat.cast_ofNat, Nat.add_one_sub_one, pow_one]; linear_combination (2 * c * v t) * rule t
/-- With the sign of an edge the next tick runs away: v (t + 2) = s v (t + 1) - v t with s > 2 grows at least like a power of s - 1. -/
theorem plus_runs_away (s : ℝ) (hs : 2 < s) (v : ℕ → ℝ) (v0 : v 0 = 0) (v1 : v 1 = 1) (r : ∀ t, v (t + 2) = s * v (t + 1) - v t) : ∀ t, (s - 1) ^ t ≤ v (t + 1) := by
  have key : ∀ t, 0 ≤ v t ∧ (s - 1) * v t ≤ v (t + 1) := by
    intro t; induction t with
    | zero => rw [v0, v1]; norm_num
    | succ t ih =>
      obtain ⟨p, q⟩ := ih
      have u : v t ≤ v (t + 1) := by nlinarith
      exact ⟨p.trans u, by rw [r]; nlinarith⟩
  intro t; induction t with
  | zero => rw [v1]; norm_num
  | succ t ih =>
    calc (s - 1) ^ (t + 1) = (s - 1) * (s - 1) ^ t := by ring
      _ ≤ (s - 1) * v (t + 1) := mul_le_mul_of_nonneg_left ih (by linarith)
      _ ≤ v (t + 1 + 1) := (key (t + 1)).2
/-! ## How many directions of ticks -/
/-- **6. A second direction of ticks.** Now the directions are: across, along the way, ticks (σ), and a second kind of ticks (ρ). The number q between "across" and the second ticks travels like the shapes, but its store has the sign of ρ. -/
theorem second_ticks (c w v σ ρ q : ℝ) :
    store c ![1, 1, σ, ρ] ![0, w, v, 0] ![![0, 0, 0, q], ![0, 0, 0, 0], ![0, 0, 0, 0], ![q, 0, 0, 0]] = c * ρ * (w ^ 2 + σ * v ^ 2) * q ^ 2 := by
  simp [store, sq, tr, kh, khk, nrm, Fin.sum_univ_four]; ring
/-- So with σ and ρ both below 0 it carries less than nothing: there is no room for a second direction of ticks. -/
theorem one_only (c w σ ρ : ℝ) (hc : 0 < c) (hw : w ≠ 0) (h : ∀ q v : ℝ, 0 ≤ c * ρ * (w ^ 2 * q ^ 2 - σ * v ^ 2)) : 0 ≤ ρ := by
  have := h 1 0; by_contra n; push_neg at n
  have a : 0 < c * w ^ 2 := by positivity
  nlinarith [mul_pos a (neg_pos.2 n)]
/-! ## How long a tick is, and how fast -/
/-- **7. A tick is 1/√3 of a link.** The act that `News.lean` forced has cos v = the mean of the cos (K i). That is the rule "all squares add up to nothing" with σ = -3, if a step K counts as 2 sin (K / 2). In k directions σ = -k. -/
theorem tick_length (k : ℕ) (hk : 0 < k) (K : Fin k → ℝ) (v : ℝ) :
    (k : ℝ) * Real.cos v = ∑ i, Real.cos (K i) ↔ ∑ i, (2 * Real.sin (K i / 2)) ^ 2 + (-(k : ℝ)) * (2 * Real.sin (v / 2)) ^ 2 = 0 := by
  have h : ∀ x : ℝ, (2 * Real.sin (x / 2)) ^ 2 = 2 - 2 * Real.cos x := by
    intro x; have := Real.cos_sq (x / 2); have := Real.sin_sq_add_cos_sq (x / 2)
    rw [show 2 * (x / 2) = x by ring] at *; nlinarith
  simp only [h, sum_sub_distrib, ← mul_sum, sum_const, card_univ, Fintype.card_fin, nsmul_eq_mul]
  constructor <;> intro e <;> linarith
/-- **8. Each number by itself.** The rule that follows from the store, with g = the squared lengths themselves. If the things are placed so that (K H) b = K b (tr H) / 2, then it is, for each two directions, one and the same: K² times (H - half of g tr H). So each number travels alone, by the act of `News.lean`. -/
theorem each_alone (c k2 t khk Hab Ka Kb gab Kha Khb : ℝ) (pa : Kha = Ka * t / 2) (pb : Khb = Kb * t / 2) (pc : khk = k2 * t / 2) :
    c * (k2 * Hab - Ka * Khb - Kb * Kha + Ka * Kb * t + gab * khk - gab * k2 * t) = c * k2 * (Hab - gab * t / 2) := by rw [pa, pb, pc]; ring
end Tick
#print axioms Tick.strip
#print axioms Tick.unseen
#print axioms Tick.at_rest
#print axioms Tick.news
#print axioms Tick.sign_forced
#print axioms Tick.is_kept
#print axioms Tick.plus_runs_away
#print axioms Tick.second_ticks
#print axioms Tick.one_only
#print axioms Tick.tick_length
#print axioms Tick.each_alone
