/-
ADDED candidate mathematics, adopts nothing (tracker #226).

Agent-written 2026-11-14 by the worker session on branch claude/obelisk-breakthrough-ff14e7.
A standalone file: it is not part of the Lean build of the repository and imports only Mathlib.

What is formalised: small lemmas on which statements S6, S7 and S9 of
records/runs/20261114-surface-state/ rest, and the row-index half of the direction of S13 that is new.

* `multiple_of_circuit`: part (2) of Lemma A of the derivation.
* `diag_const_on_circuit`: if a diagonal map carries the kernel of a linear map into itself, it is
  constant on the support of every circuit (a kernel vector of minimal support).  This is the step
  of the forward half of part (4) of Lemma A that gives constancy on the support of each circuit;
  the step from circuits to components is not formalised.
* `answer_sign`, `answer_sign_eq_zero`, `store_sign`: the two products whose signs make the
  quantity V of S9 never fall, and the case in which the first vanishes.
* `ring_sign`: the sign step of the round-the-axis statement S6 (from equation (1.5) of the derivation).
* `single_circuit_example`: the two-band example in which S7's conclusion fails.
* `whole_board_rows`: the row-index half of the new direction of S13 (the whole board): from the
  condition that "the pair of readings (row sums, column sums) is a state" gives on fields of the
  row index, the rates of the moves of the row index do not depend on the column, for every
  `n ≥ 3`.  The statement for the column index is the same with rows and columns exchanged and is
  not formalised separately; nor is the step from "a state" to that condition (Lemma 0).

What is not formalised: the classification theorems S1, S4, S5, S6 and S14, the rigidity theorem
S7 beyond these lemmas, the converse (easy) direction of S13, the statement that V's derivative
is the sum of the two products, and the later statements S15 and S16.
Nothing here gives a meaning to any word of the theory.
-/
import Mathlib

namespace SurfaceState

variable {ι κ : Type*}

/-- A circuit of `K`: a kernel vector `c` such that any kernel vector vanishing wherever `c`
vanishes, and vanishing at one more place of the support of `c`, is zero (minimal support). -/
def IsCircuit (K : (ι → ℝ) →ₗ[ℝ] (κ → ℝ)) (c : ι → ℝ) : Prop :=
  K c = 0 ∧ ∀ a : ι → ℝ, K a = 0 → (∀ x, c x = 0 → a x = 0) → (∃ x, c x ≠ 0 ∧ a x = 0) → a = 0

/-- A kernel vector supported inside the support of a circuit is a multiple of the circuit. -/
theorem multiple_of_circuit (K : (ι → ℝ) →ₗ[ℝ] (κ → ℝ)) (c a : ι → ℝ) (hc : IsCircuit K c)
    (ha : K a = 0) (hsupp : ∀ x, c x = 0 → a x = 0) (x : ι) (hx : c x ≠ 0) :
    a = (a x / c x) • c := by
  have hk : K (a - (a x / c x) • c) = 0 := by
    rw [map_sub, map_smul, ha, hc.1]; simp
  have h0 := hc.2 (a - (a x / c x) • c) hk
    (by intro z hz; simp [hsupp z hz, hz])
    ⟨x, hx, by simp [div_mul_cancel₀ _ hx]⟩
  exact sub_eq_zero.mp h0

/-- If the diagonal map with entries `d` carries the kernel of `K` into itself, then `d` is
constant on the support of every circuit. -/
theorem diag_const_on_circuit (K : (ι → ℝ) →ₗ[ℝ] (κ → ℝ)) (c d : ι → ℝ) (hc : IsCircuit K c)
    (hd : ∀ a : ι → ℝ, K a = 0 → K (fun x => d x * a x) = 0) :
    ∀ x y, c x ≠ 0 → c y ≠ 0 → d x = d y := by
  intro x y hx hy
  have h := multiple_of_circuit K c (fun z => d z * c z) hc (hd c hc.1)
    (by intro z hz; simp [hz]) x hx
  have hy' := congrFun h y
  simp only [Pi.smul_apply, smul_eq_mul] at hy'
  have h1 : d x * c x / c x = d x := by field_simp
  rw [h1] at hy'
  have h2 : (d y - d x) * c y = 0 := by linarith
  rcases mul_eq_zero.mp h2 with h3 | h3
  · linarith
  · exact absurd h3 hy

/-- The sign fact for a place: with what comes back `b ≥ 0` and its sending `u` in `[0, 1)` (in
units of the gain), the slope of V in the sending, `b - u/(1-u)`, and the rate of the sending,
`b/(1+b) - u`, have a product that is never negative. -/
theorem answer_sign (b u : ℝ) (hb : 0 ≤ b) (hu : u < 1) :
    0 ≤ (b - u / (1 - u)) * (b / (1 + b) - u) := by
  have h1 : 0 < 1 - u := by linarith
  have h2 : 0 < 1 + b := by linarith
  have key : (b - u / (1 - u)) * (b / (1 + b) - u)
      = (b - u * (1 + b)) ^ 2 / ((1 - u) * (1 + b)) := by
    field_simp
    ring
  rw [key]
  positivity

/-- The product in `answer_sign` vanishes only when the sending is at its answer. -/
theorem answer_sign_eq_zero (b u : ℝ) (hb : 0 ≤ b) (hu : u < 1)
    (h : (b - u / (1 - u)) * (b / (1 + b) - u) = 0) : b / (1 + b) = u := by
  have h1 : 0 < 1 - u := by linarith
  have h2 : 0 < 1 + b := by linarith
  have key : (b - u / (1 - u)) * (b / (1 + b) - u)
      = (b - u * (1 + b)) ^ 2 / ((1 - u) * (1 + b)) := by
    field_simp
    ring
  rw [key] at h
  have h3 : (b - u * (1 + b)) ^ 2 = 0 := by
    have hpos : (1 - u) * (1 + b) ≠ 0 := by positivity
    exact (div_eq_zero_iff.mp h).resolve_right hpos
  have h4 : b - u * (1 + b) = 0 := by
    exact pow_eq_zero_iff (by norm_num) |>.mp h3
  field_simp
  linarith

/-- The sign fact for a store: with arrivals `A ≥ 0`, the arrivals `B ≥ 0` at which the store
would rest, and a positive factor `c`, the slope of V in the store, `(A² - B²)`, and the rate of
the store, `c (A - B)`, have a product that is never negative. -/
theorem store_sign (A B c : ℝ) (hA : 0 ≤ A) (hB : 0 ≤ B) (hc : 0 ≤ c) :
    0 ≤ (A ^ 2 - B ^ 2) * (c * (A - B)) := by
  have key : (A ^ 2 - B ^ 2) * (c * (A - B)) = c * (A + B) * (A - B) ^ 2 := by ring
  rw [key]
  positivity

/-- The step of the round-the-axis statement S6 that carries the sign: if the flows between two
neighbouring rows and columns balance, `p B = q B'` with `B < B'`, then the forward rate `p` is at
least the back rate `q`, the net current `ρ p - ρ' q` is at most zero, and each vanishes only when
`q = 0`.  Here `B = ρ m + R` and `B' = ρ' m + R` with `ρ < ρ'` (the count grows outward). -/
theorem ring_sign (p q ρ ρ' R m : ℝ) (hq : 0 ≤ q) (hρ : 0 < ρ) (hρ' : ρ < ρ')
    (hR : 0 < R) (hm : 0 < m) (h : p * (ρ * m + R) = q * (ρ' * m + R)) :
    (0 ≤ p - q) ∧ (ρ * p - ρ' * q ≤ 0) ∧ (p - q = 0 → q = 0) ∧ (ρ * p - ρ' * q = 0 → q = 0) := by
  have hB : 0 < ρ * m + R := by positivity
  have h1 : (p - q) * (ρ * m + R) = q * ((ρ' - ρ) * m) := by linarith [h]
  have h2 : (ρ * p - ρ' * q) * (ρ * m + R) = -(q * (R * (ρ' - ρ))) := by
    have : ρ * p * (ρ * m + R) = ρ * (q * (ρ' * m + R)) := by rw [← h]; ring
    nlinarith [this]
  have hd : 0 < (ρ' - ρ) * m := by
    have : 0 < ρ' - ρ := by linarith
    positivity
  have hRd : 0 < R * (ρ' - ρ) := by
    have : 0 < ρ' - ρ := by linarith
    positivity
  refine ⟨?_, ?_, ?_, ?_⟩
  · by_contra hneg
    have hneg' : p - q < 0 := not_le.mp hneg
    have : (p - q) * (ρ * m + R) < 0 := mul_neg_of_neg_of_pos hneg' hB
    have : 0 ≤ q * ((ρ' - ρ) * m) := mul_nonneg hq hd.le
    linarith
  · by_contra hpos
    have hpos' : 0 < ρ * p - ρ' * q := not_le.mp hpos
    have : 0 < (ρ * p - ρ' * q) * (ρ * m + R) := mul_pos hpos' hB
    have : 0 ≤ q * (R * (ρ' - ρ)) := mul_nonneg hq hRd.le
    linarith
  · intro h0
    rw [h0, zero_mul] at h1
    rcases mul_eq_zero.mp h1.symm with h3 | h3
    · exact h3
    · exact absurd h3 hd.ne'
  · intro h0
    rw [h0, zero_mul] at h2
    have h3 : q * (R * (ρ' - ρ)) = 0 := by linarith
    rcases mul_eq_zero.mp h3 with h4 | h4
    · exact h4
    · exact absurd h4 hRd.ne'

/-- The example behind S7's exception: on two bands, with places (0,0), (1,0), (1,1) landing at
`ε₀`, `(ε₀ + ε₁)/2`, `ε₁`, the responses `-2 (y₀ - e₀₀)²`, `e₁₀²`, `-2 (y₁ - e₁₁)²` give a summary
whose rate of change is zero whatever the pattern: closed, and not straight lines. -/
theorem single_circuit_example (e00 e10 e11 : ℝ) :
    let y0 := e00 + e10 / 2
    let y1 := e11 + e10 / 2
    (-2 * (y0 - e00) ^ 2 + e10 ^ 2 / 2 = 0) ∧ (-2 * (y1 - e11) ^ 2 + e10 ^ 2 / 2 = 0) := by
  constructor <;> ring

/-- The whole board (statement S13, the direction that is new): rows `0..n-1`, columns `0..n-1`,
`rU i j` the rate at which the row index of the cell `(i, j)` steps up and `rD i j` the rate at
which it steps down.  Hypothesis `H` is what "the pair of readings (row sums, column sums) is a
state" gives for fields that depend on the row only: for every `F` the image of the field
`(i, j) ↦ F i` under the law is again of the form `Ft i + Gt j`.  Conclusion: for `n ≥ 3` the two
rates do not depend on the column. -/
theorem whole_board_rows (n : ℕ) (hn : 3 ≤ n) (rU rD : ℕ → ℕ → ℝ)
    (H : ∀ F : ℕ → ℝ, ∃ Ft Gt : ℕ → ℝ, ∀ i j, i < n → j < n →
      (if i + 1 < n then rU i j * (F (i + 1) - F i) else 0)
        + (if 0 < i then rD i j * (F (i - 1) - F i) else 0) = Ft i + Gt j) :
    ∀ i j j', i < n → j < n → j' < n →
      (i + 1 < n → rU i j = rU i j') ∧ (0 < i → rD i j = rD i j') := by
  intro i j j' hi hj hj'
  constructor
  · intro hi1
    obtain ⟨Ft, Gt, h⟩ := H (fun m => if i + 1 ≤ m then (1 : ℝ) else 0)
    have hr : ∃ r, r < n ∧ (r + 1 ≤ i ∨ i + 2 ≤ r) := by
      by_cases h0 : 1 ≤ i
      · exact ⟨0, by omega, Or.inl (by omega)⟩
      · exact ⟨2, by omega, Or.inr (by omega)⟩
    obtain ⟨r, hrn, hr'⟩ := hr
    have q1 := h r j hrn hj
    have q2 := h r j' hrn hj'
    have e1 := h i j hi hj
    have e2 := h i j' hi hj'
    have hq : Gt j = Gt j' := by
      rcases hr' with hlow | hhigh
      · have a1 : ¬ (i + 1 ≤ r + 1) := by omega
        have a2 : ¬ (i + 1 ≤ r) := by omega
        have a3 : ¬ (i + 1 ≤ r - 1) := by omega
        simp only [a1, a2, a3, ite_false, sub_self, mul_zero, ite_self, add_zero] at q1 q2
        linarith
      · have a1 : i + 1 ≤ r + 1 := by omega
        have a2 : i + 1 ≤ r := by omega
        have a3 : i + 1 ≤ r - 1 := by omega
        simp only [a1, a2, a3, ite_true, sub_self, mul_zero, ite_self, add_zero] at q1 q2
        linarith
    have b1 : i + 1 ≤ i + 1 := le_refl _
    have b2 : ¬ (i + 1 ≤ i) := by omega
    have b3 : ¬ (i + 1 ≤ i - 1) := by omega
    simp only [hi1, b1, b2, b3, ite_true, ite_false, sub_zero, mul_one, sub_self, mul_zero,
      ite_self, add_zero] at e1 e2
    linarith
  · intro hi0
    obtain ⟨Ft, Gt, h⟩ := H (fun m => if m + 1 ≤ i then (1 : ℝ) else 0)
    have hr : ∃ r, r < n ∧ (i + 1 ≤ r ∨ r + 2 ≤ i) := by
      by_cases h0 : i + 1 < n
      · exact ⟨i + 1, h0, Or.inl (le_refl _)⟩
      · exact ⟨0, by omega, Or.inr (by omega)⟩
    obtain ⟨r, hrn, hr'⟩ := hr
    have q1 := h r j hrn hj
    have q2 := h r j' hrn hj'
    have e1 := h i j hi hj
    have e2 := h i j' hi hj'
    have hq : Gt j = Gt j' := by
      rcases hr' with hhigh | hlow
      · have a1 : ¬ (r + 1 + 1 ≤ i) := by omega
        have a2 : ¬ (r + 1 ≤ i) := by omega
        have a3 : (0 < r) → ¬ (r - 1 + 1 ≤ i) := by omega
        by_cases hr0 : 0 < r
        · have a3' := a3 hr0
          simp only [a1, a2, a3', ite_false, sub_self, mul_zero, ite_self, add_zero] at q1 q2
          linarith
        · simp only [a1, a2, hr0, ite_false, sub_self, mul_zero, ite_self, add_zero] at q1 q2
          linarith
      · have a1 : r + 1 + 1 ≤ i := by omega
        have a2 : r + 1 ≤ i := by omega
        have a3 : r - 1 + 1 ≤ i := by omega
        simp only [a1, a2, a3, ite_true, sub_self, mul_zero, ite_self, add_zero] at q1 q2
        linarith
    have b1 : i - 1 + 1 ≤ i := by omega
    have b2 : ¬ (i + 1 ≤ i) := by omega
    have b3 : ¬ (i + 1 + 1 ≤ i) := by omega
    simp only [hi0, b1, b2, b3, ite_true, ite_false, sub_zero, mul_one, sub_self, mul_zero,
      ite_self, zero_add] at e1 e2
    linarith

end SurfaceState

#print axioms SurfaceState.multiple_of_circuit
#print axioms SurfaceState.diag_const_on_circuit
#print axioms SurfaceState.answer_sign
#print axioms SurfaceState.answer_sign_eq_zero
#print axioms SurfaceState.store_sign
#print axioms SurfaceState.ring_sign
#print axioms SurfaceState.single_circuit_example
#print axioms SurfaceState.whole_board_rows
