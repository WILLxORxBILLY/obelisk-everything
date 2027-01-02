import Mathlib
/-!
# Obelisk's words as points of a causal fermion system (small, finite layer)

Lean 4.15.0, Mathlib v4.15.0. Written Dec 26, 2026 by a nested research session. No `sorry`.
Facts about eigenvalues are stated through the polynomial the closed chain satisfies.

* `raw_silent`, `raw_other`: for words `P² = Q² = 1`, `(PQ)² = (-1)^B`. So all eigenvalues of the
  closed chain have modulus 1: Finster's classes and Lagrangian do not see `B`.
* `chain_other`, `other_spacelike`, `other_critical`: for `x = 1 + tP`, `y = 1 + tQ` with `P`, `Q`
  other, the closed chain satisfies `M² - 2M + (1-t²)² = 0`. For `t² &gt; 2` its eigenvalues are not
  real and all have modulus `t² - 1` (spacelike); at `t² = 2` the only eigenvalue is `1`.
* `chain_silent`: for silent words the chain is a product of commuting factors, so its eigenvalues
  are among `(1 ± t)(1 ± t)`, all real.
* `action_ge`, `poly_attains`: on the sphere of points `1 + t (v·Γ)`, for `0 ≤ t² ≤ 2`, the `2p`
  signed mutually-other words with equal weights minimise the causal action over all finite
  weighted measures. `p = 3` is Finster and Schiefeneder's octahedron.
* `mutually_other_le`: at most `dim + 1` profiles are mutually other (`2k + 1` for `k` cells).
* `selection`, `words_select`, `uniform_attains`: among weightings of words, the least action is
  `A / N`, reached by a largest mutually other set with equal weights.
* `clifford_other`, `clifford_silent`: Finster and Gresnigt's condition `w² = c` on the span of two
  words holds exactly when they are other.
-/
set_option linter.unusedSectionVars false
set_option linter.unusedVariables false
open Finset BigOperators
namespace FinsterWords

section Words
variable {R : Type*} [Ring R] [Algebra ℝ R]

/-- Raw words: the closed chain squares to the sign `(-1)^B`. Silent case. -/
theorem raw_silent {P Q : R} (hP : P * P = 1) (hQ : Q * Q = 1) (h : P * Q = Q * P) :
    (P * Q) * (P * Q) = 1 := by
  calc (P * Q) * (P * Q) = P * (Q * P) * Q := by noncomm_ring
    _ = (P * P) * (Q * Q) := by rw [← h]; noncomm_ring
    _ = 1 := by rw [hP, hQ, one_mul]

/-- Raw words, other case. -/
theorem raw_other {P Q : R} (hP : P * P = 1) (hQ : Q * Q = 1) (h : P * Q = -(Q * P)) :
    (P * Q) * (P * Q) = -1 := by
  have h' : Q * P = -(P * Q) := by rw [h, neg_neg]
  calc (P * Q) * (P * Q) = P * (Q * P) * Q := by noncomm_ring
    _ = -((P * P) * (Q * Q)) := by rw [h']; noncomm_ring
    _ = -1 := by rw [hP, hQ, one_mul]

/-- The spacetime point attached to a word at radius `t`. -/
def pt (t : ℝ) (P : R) : R := 1 + t • P

/-- Other words: the closed chain satisfies `M² - 2M + (1-t²)² = 0`. -/
theorem chain_other (t : ℝ) {P Q : R} (hP : P * P = 1) (hQ : Q * Q = 1)
    (h : P * Q = -(Q * P)) :
    (pt t P * pt t Q) * (pt t P * pt t Q) - (2 : ℝ) • (pt t P * pt t Q)
      + ((1 - t ^ 2) ^ 2) • (1 : R) = 0 := by
  have h' : Q * P = -(P * Q) := by rw [h, neg_neg]
  have e : pt t P * pt t Q = 1 + t • P + t • Q + (t * t) • (P * Q) := by
    simp only [pt, add_mul, mul_add, one_mul, mul_one, smul_mul_smul_comm]; abel
  have a1 : P * (P * Q) = Q := by rw [← mul_assoc, hP, one_mul]
  have a2 : (P * Q) * Q = P := by rw [mul_assoc, hQ, mul_one]
  have a3 : (P * Q) * P = -Q := by rw [mul_assoc, h', mul_neg, a1]
  have a4 : Q * (P * Q) = -P := by rw [← mul_assoc, h', neg_mul, a2]
  have a5 := raw_other hP hQ h
  rw [e]
  simp only [add_mul, mul_add, one_mul, mul_one, smul_mul_smul_comm, hP, hQ, a1, a2, a3, a4, a5, h',
    smul_neg, smul_add]
  module
end Words

/-- An eigenvalue of an other pair, radius `t² &gt; 2`: not real, and of modulus `t² - 1`. -/
theorem other_spacelike {t : ℝ} (ht : 2 &lt; t ^ 2) {l : ℂ}
    (hl : l * l - 2 * l + (((1 - t ^ 2) ^ 2 : ℝ) : ℂ) = 0) :
    l.im ≠ 0 ∧ Complex.normSq l = (t ^ 2 - 1) ^ 2 := by
  have hre := congrArg Complex.re hl
  have him := congrArg Complex.im hl
  simp only [Complex.add_re, Complex.sub_re, Complex.mul_re, Complex.ofReal_re, Complex.zero_re,
    Complex.re_ofNat, Complex.im_ofNat, zero_mul, sub_zero] at hre
  simp only [Complex.add_im, Complex.sub_im, Complex.mul_im, Complex.ofReal_im, Complex.zero_im,
    Complex.re_ofNat, Complex.im_ofNat, zero_mul, add_zero] at him
  have h0 : l.im ≠ 0 := by
    intro h0
    rw [h0] at hre
    nlinarith [sq_nonneg (l.re - 1), mul_pos (by linarith : 0 &lt; t ^ 2 - 2) (by linarith : 0 &lt; t ^ 2)]
  have h1 : l.re = 1 := by
    have : 2 * l.im * (l.re - 1) = 0 := by linarith
    rcases mul_eq_zero.mp this with h | h
    · exact absurd (by linarith : l.im = 0) h0
    · linarith
  refine &lt;h0, ?_&gt;
  rw [Complex.normSq_apply]; rw [h1] at hre ⊢
  nlinarith

/-- At the critical radius `t² = 2` an other pair has the single eigenvalue `1`. -/
theorem other_critical {t : ℝ} (ht : t ^ 2 = 2) {l : ℂ}
    (hl : l * l - 2 * l + (((1 - t ^ 2) ^ 2 : ℝ) : ℂ) = 0) : l = 1 := by
  rw [ht] at hl
  have : (l - 1) * (l - 1) = 0 := by push_cast at hl; linear_combination hl
  exact sub_eq_zero.mp (mul_self_eq_zero.mp this)

section Clifford
variable {R : Type*} [Ring R] [Algebra ℝ R]

/-- Silent words: the two points commute, and each has only the eigenvalues `1 + t` and `1 - t`.
So the closed chain has real eigenvalues, products of these. -/
theorem chain_silent (t : ℝ) {P Q : R} (hP : P * P = 1) (hQ : Q * Q = 1) (h : P * Q = Q * P) :
    pt t P * pt t Q = pt t Q * pt t P ∧
      (pt t P - (1 + t) • (1 : R)) * (pt t P - (1 - t) • (1 : R)) = 0 ∧
      (pt t Q - (1 + t) • (1 : R)) * (pt t Q - (1 - t) • (1 : R)) = 0 := by
  have aux : ∀ S : R, S * S = 1 →
      (pt t S - (1 + t) • (1 : R)) * (pt t S - (1 - t) • (1 : R)) = 0 := by
    intro S hS
    simp only [pt, sub_mul, mul_sub, add_mul, mul_add, one_mul, mul_one, smul_mul_smul_comm, hS]
    module
  refine &lt;?_, aux P hP, aux Q hQ&gt;
  simp only [pt, add_mul, mul_add, one_mul, mul_one, smul_mul_smul_comm, h]; abel

theorem clifford_other (a b : ℝ) {P Q : R} (hP : P * P = 1) (hQ : Q * Q = 1)
    (h : P * Q = -(Q * P)) :
    (a • P + b • Q) * (a • P + b • Q) = (a ^ 2 + b ^ 2) • (1 : R) := by
  simp only [add_mul, mul_add, smul_mul_smul_comm, hP, hQ, h, smul_neg]
  module

theorem clifford_silent {P Q : R} (hP : P * P = 1) (hQ : Q * Q = 1) (h : P * Q = Q * P) :
    (P + Q) * (P + Q) = (2 : ℝ) • (1 : R) + (2 : ℝ) • (P * Q) := by
  simp only [add_mul, mul_add, hP, hQ, ← h]
  module
end Clifford

section Sphere
/-! Part 2: the causal action on the sphere of points `1 + t (v·Γ)`, `v` a unit vector of `ℝ^p`.
`s = t²`. Per unit of spin dimension, `L = max 0 (D s (v·w))` with `D` Finster's formula (6.6). -/
def D (s c : ℝ) : ℝ := 2 * s * (1 + c) * (2 - s * (1 - c))

variable {ι : Type*} [Fintype ι] {p : ℕ}

def dot (v w : Fin p → ℝ) : ℝ := ∑ a, v a * w a

/-- Lower bound for every finite weighted measure on the sphere, every `p ≥ 1`, every `s ≥ 0`. -/
theorem action_ge (hp : 0 &lt; p) (s : ℝ) (hs : 0 ≤ s) (c : ι → ℝ) (hc : ∀ i, 0 ≤ c i)
    (h1 : ∑ i, c i = 1) (x : ι → Fin p → ℝ) (hx : ∀ i, dot (x i) (x i) = 1) :
    2 * s * (2 - s + s / p) ≤ ∑ i, ∑ j, c i * c j * max 0 (D s (dot (x i) (x j))) := by
  have hp' : (0 : ℝ) &lt; p := by exact_mod_cast hp
  have hD : ∀ i j, c i * c j * D s (dot (x i) (x j)) ≤ c i * c j * max 0 (D s (dot (x i) (x j))) :=
    fun i j =&gt; mul_le_mul_of_nonneg_left (le_max_right _ _) (mul_nonneg (hc i) (hc j))
  have e0 : ∑ i, ∑ j, c i * c j = 1 := by
    rw [← Finset.sum_mul_sum, h1, one_mul]
  have e1 : ∑ i, ∑ j, c i * c j * dot (x i) (x j) = ∑ a, (∑ i, c i * x i a) ^ 2 := by
    have : ∀ i j, c i * c j * dot (x i) (x j) = ∑ a, (c i * x i a) * (c j * x j a) := by
      intro i j
      rw [dot, Finset.mul_sum]
      exact Finset.sum_congr rfl fun a _ =&gt; by ring
    simp_rw [this, sq, Finset.sum_mul_sum]
    calc _ = ∑ i, ∑ a, ∑ j, (c i * x i a) * (c j * x j a) :=
          Finset.sum_congr rfl fun i _ =&gt; Finset.sum_comm
      _ = _ := Finset.sum_comm
  have e2 : ∑ i, ∑ j, c i * c j * dot (x i) (x j) ^ 2
      = ∑ a, ∑ b, (∑ i, c i * (x i a * x i b)) ^ 2 := by
    have : ∀ i j, c i * c j * dot (x i) (x j) ^ 2
        = ∑ a, ∑ b, (c i * (x i a * x i b)) * (c j * (x j a * x j b)) := by
      intro i j
      rw [sq, dot, Finset.sum_mul_sum, Finset.mul_sum]
      refine Finset.sum_congr rfl fun a _ =&gt; ?_
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl fun b _ =&gt; by ring
    simp_rw [this, sq, Finset.sum_mul_sum]
    calc _ = ∑ i, ∑ a, ∑ b, ∑ j, (c i * (x i a * x i b)) * (c j * (x j a * x j b)) := by
          refine Finset.sum_congr rfl fun i _ =&gt; ?_
          rw [Finset.sum_comm]
          exact Finset.sum_congr rfl fun a _ =&gt; Finset.sum_comm
      _ = _ := by
          rw [Finset.sum_comm]
          exact Finset.sum_congr rfl fun a _ =&gt; Finset.sum_comm
  have e3 : (1 : ℝ) / p ≤ ∑ a, ∑ b, (∑ i, c i * (x i a * x i b)) ^ 2 := by
    have t1 : ∑ a, (∑ i, c i * (x i a * x i a)) = 1 := by
      rw [Finset.sum_comm]
      calc _ = ∑ i, c i * dot (x i) (x i) := by
            refine Finset.sum_congr rfl fun i _ =&gt; ?_
            rw [dot, Finset.mul_sum]
        _ = 1 := by simp [hx, h1]
    have t3 : (∑ a : Fin p, (∑ i, c i * (x i a * x i a))) ^ 2
        ≤ (p : ℝ) * ∑ a, (∑ i, c i * (x i a * x i a)) ^ 2 := by
      have := sq_sum_le_card_mul_sum_sq (s := (univ : Finset (Fin p)))
        (f := fun a =&gt; ∑ i, c i * (x i a * x i a))
      simpa using this
    rw [t1] at t3
    have t4 : ∑ a, (∑ i, c i * (x i a * x i a)) ^ 2
        ≤ ∑ a, ∑ b, (∑ i, c i * (x i a * x i b)) ^ 2 :=
      Finset.sum_le_sum fun a _ =&gt;
        Finset.single_le_sum (f := fun b =&gt; (∑ i, c i * (x i a * x i b)) ^ 2)
          (fun b _ =&gt; sq_nonneg _) (Finset.mem_univ a)
    rw [div_le_iff₀ hp']
    nlinarith
  have e4 : ∑ i, ∑ j, c i * c j * D s (dot (x i) (x j))
      = 2 * s * ((2 - s) + 2 * ∑ a, (∑ i, c i * x i a) ^ 2
          + s * ∑ a, ∑ b, (∑ i, c i * (x i a * x i b)) ^ 2) := by
    rw [← e1, ← e2]
    calc _ = ∑ i, ∑ j, (2 * s * (2 - s) * (c i * c j) + 4 * s * (c i * c j * dot (x i) (x j))
              + 2 * s * s * (c i * c j * dot (x i) (x j) ^ 2)) := by
          refine Finset.sum_congr rfl fun i _ =&gt; Finset.sum_congr rfl fun j _ =&gt; ?_
          unfold D; ring
      _ = _ := by
          have r : ∀ (K : ℝ) (f : ι → ι → ℝ), ∑ i, ∑ j, K * f i j = K * ∑ i, ∑ j, f i j := by
            intro K f; simp_rw [← Finset.mul_sum]
          simp_rw [Finset.sum_add_distrib]
          rw [r _ fun i j =&gt; c i * c j, r _ fun i j =&gt; c i * c j * dot (x i) (x j),
            r _ fun i j =&gt; c i * c j * dot (x i) (x j) ^ 2, e0]
          ring
  have e5 : 0 ≤ ∑ a, (∑ i, c i * x i a) ^ 2 := Finset.sum_nonneg fun _ _ =&gt; sq_nonneg _
  calc 2 * s * (2 - s + s / p)
      ≤ ∑ i, ∑ j, c i * c j * D s (dot (x i) (x j)) := by
        rw [e4]
        have : s / p ≤ s * ∑ a, ∑ b, (∑ i, c i * (x i a * x i b)) ^ 2 := by
          have := mul_le_mul_of_nonneg_left e3 hs
          calc s / p = s * (1 / p) := by ring
            _ ≤ _ := this
        exact mul_le_mul_of_nonneg_left (by linarith) (by linarith)
    _ ≤ _ := Finset.sum_le_sum fun i _ =&gt; Finset.sum_le_sum fun j _ =&gt; hD i j

/-- The `2p` signed, mutually other words `±Γ_a`, with equal weights. -/
def poly (k : Fin p × Bool) : Fin p → ℝ := fun b =&gt; if k.1 = b then (if k.2 then 1 else -1) else 0

theorem dot_poly (k l : Fin p × Bool) :
    dot (poly k) (poly l) = if k.1 = l.1 then (if k.2 = l.2 then 1 else -1) else 0 := by
  rcases k with &lt;a, u&gt;; rcases l with &lt;b, v&gt;
  simp only [dot, poly, ite_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, if_true]
  by_cases h : a = b
  · subst h; cases u &lt;;&gt; cases v &lt;;&gt; simp
  · simp [h, Ne.symm h]

/-- For `0 ≤ s ≤ 2` the `2p` signed words attain the bound, so they are a minimiser. -/
theorem poly_attains (hp : 0 &lt; p) (s : ℝ) (hs : 0 ≤ s) (hs2 : s ≤ 2) :
    ∑ k : Fin p × Bool, ∑ l : Fin p × Bool,
      (1 / (2 * p : ℝ)) * (1 / (2 * p)) * max 0 (D s (dot (poly k) (poly l)))
      = 2 * s * (2 - s + s / p) := by
  have hp' : (p : ℝ) ≠ 0 := by exact_mod_cast hp.ne'
  have d1 : max 0 (D s 1) = 8 * s := by unfold D; rw [max_eq_right (by nlinarith)]; ring
  have d2 : max 0 (D s (-1)) = 0 := by unfold D; simp
  have d3 : max 0 (D s 0) = 2 * s * (2 - s) := by unfold D; rw [max_eq_right (by nlinarith)]; ring
  have key : ∀ k : Fin p × Bool, ∑ l : Fin p × Bool, max 0 (D s (dot (poly k) (poly l)))
      = 8 * s + 2 * (p - 1) * (2 * s * (2 - s)) := by
    rintro &lt;a, u&gt;
    rw [Fintype.sum_prod_type]
    have : ∀ b : Fin p, ∑ v : Bool, max 0 (D s (dot (poly (a, u)) (poly (b, v))))
        = 2 * (2 * s * (2 - s)) + if a = b then 8 * s - 2 * (2 * s * (2 - s)) else 0 := by
      intro b
      simp only [dot_poly, Fintype.sum_bool]
      by_cases h : a = b
      · cases u &lt;;&gt; simp [h, d1, d2]
      · simp [h, d3]; ring
    simp_rw [this]
    rw [Finset.sum_add_distrib]
    simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
      Finset.sum_ite_eq, Finset.mem_univ, if_true]
    ring
  simp_rw [← Finset.mul_sum, key]
  simp only [Finset.sum_const, Finset.card_univ, Fintype.card_prod, Fintype.card_fin,
    Fintype.card_bool, nsmul_eq_mul]
  push_cast
  field_simp
  ring
end Sphere

section Select
/-! Part 3: how many words can be mutually other, and what the action selects among words. -/

/-- In a space over GF(2) with an alternating comparison, `m + 1` mutually other profiles
need dimension at least `m`. So `k` cells (dimension `2k`) allow at most `2k + 1`. -/
theorem mutually_other_le {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] [Module.Finite (ZMod 2) V]
    (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (hB : ∀ v, B v v = 0) {m : ℕ} (v : Fin (m + 1) → V)
    (h : ∀ i j, i ≠ j → B (v i) (v j) = 1) : m ≤ Module.finrank (ZMod 2) V := by
  have li : LinearIndependent (ZMod 2) (fun i : Fin m =&gt; v i.succ) := by
    rw [Fintype.linearIndependent_iff]
    intro g hg j
    have a0 : ∑ i, g i = 0 := by
      have := congrArg (B (v 0)) hg
      simp only [map_sum, map_smul, smul_eq_mul, map_zero] at this
      refine (Finset.sum_congr rfl fun i _ =&gt; ?_).trans this
      rw [h 0 i.succ (Fin.succ_ne_zero i).symm, mul_one]
    have a1 : ∑ i, g i * (if i = j then 0 else 1) = 0 := by
      have := congrArg (B (v j.succ)) hg
      simp only [map_sum, map_smul, smul_eq_mul, map_zero] at this
      refine (Finset.sum_congr rfl fun i _ =&gt; ?_).trans this
      by_cases hij : i = j
      · subst hij; simp [hB]
      · rw [h j.succ i.succ (fun e =&gt; hij (Fin.succ_injective _ e).symm)]; simp [hij]
    have a2 : ∑ i, g i = g j + ∑ i, g i * (if i = j then 0 else 1) := by
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ j),
        ← Finset.add_sum_erase _ (fun i =&gt; g i * (if i = j then 0 else 1)) (Finset.mem_univ j)]
      simp only [if_true, mul_zero, zero_add]
      congr 1
      exact Finset.sum_congr rfl fun i hi =&gt; by simp [(Finset.mem_erase.mp hi).1]
    rw [a0, a1, add_zero] at a2
    exact a2.symm
  simpa using li.fintype_card_le_finrank

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Pair cost on words: `A` for a word with itself, `b` for silent distinct words, `0` for other. -/
def cost (A b : ℝ) (silent : ι → ι → Prop) [DecidableRel silent] (i j : ι) : ℝ :=
  if i = j then A else if silent i j then b else 0

def act (A b : ℝ) (silent : ι → ι → Prop) [DecidableRel silent] (u : ι → ℝ) : ℝ :=
  ∑ i, ∑ j, u i * u j * cost A b silent i j

/-- **Selection.** If silence costs at least as much as repetition (`A ≤ b`) and no more than `N`
words are mutually other, every weighting of the words has action at least `A / N`. -/
theorem selection (A b : ℝ) (hA : 0 ≤ A) (hb : A ≤ b) (silent : ι → ι → Prop) [DecidableRel silent]
    (hsym : ∀ i j, silent i j → silent j i) (N : ℕ)
    (hN : ∀ S : Finset ι, (∀ i ∈ S, ∀ j ∈ S, i ≠ j → ¬ silent i j) → S.card ≤ N) :
    ∀ (n : ℕ) (u : ι → ℝ), (univ.filter fun i =&gt; u i ≠ 0).card = n → (∀ i, 0 ≤ u i) →
      ∑ i, u i = 1 → A / N ≤ act A b silent u := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =&gt;
    intro u hn hu h1
    by_cases hc : ∀ i, u i ≠ 0 → ∀ j, u j ≠ 0 → i ≠ j → ¬ silent i j
    · -- the support is mutually other: Cauchy-Schwarz
      set S := univ.filter fun i =&gt; u i ≠ 0
      have hS : S.card ≤ N := hN S fun i hi j hj hij =&gt;
        hc i (by simpa [S] using hi) j (by simpa [S] using hj) hij
      have e : act A b silent u = A * ∑ i, u i ^ 2 := by
        unfold act; rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun i _ =&gt; ?_
        rw [Finset.sum_eq_single i]
        · simp [cost]; ring
        · intro j _ hji
          by_cases hi : u i = 0
          · simp [hi]
          by_cases hj : u j = 0
          · simp [hj]
          simp [cost, hji.symm, hc i hi j hj hji.symm]
        · simp
      have s1 : ∑ i ∈ S, u i = 1 := by
        rw [← h1]; exact Finset.sum_filter_ne_zero univ
      have cs := sq_sum_le_card_mul_sum_sq (s := S) (f := u)
      rw [s1] at cs
      have s2 : ∑ i ∈ S, u i ^ 2 ≤ ∑ i, u i ^ 2 :=
        Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ _) fun _ _ _ =&gt; sq_nonneg _
      have pos : 0 ≤ ∑ i, u i ^ 2 := Finset.sum_nonneg fun _ _ =&gt; sq_nonneg _
      have hSN : (S.card : ℝ) ≤ N := by exact_mod_cast hS
      have k1 : 1 ≤ (N : ℝ) * ∑ i, u i ^ 2 := by nlinarith
      have hN0 : (0 : ℝ) &lt; N := by
        rcases Nat.eq_zero_or_pos N with h | h
        · subst h; norm_num at k1
        · exact_mod_cast h
      rw [e, div_le_iff₀ hN0]
      nlinarith
    · -- a silent pair in the support: move weight along `e_i - e_j`; the action is concave there
      push_neg at hc
      obtain &lt;i, hi, j, hj, hij, hs&gt; := hc
      have hs' := hsym i j hs
      let w : ℝ → ι → ℝ := fun r k =&gt; u k + r * ((if k = i then 1 else 0) - (if k = j then 1 else 0))
      have quad : ∀ r, act A b silent (w r) = act A b silent u
          + r * ((∑ k, u k * cost A b silent i k) + (∑ k, u k * cost A b silent k i)
              - (∑ k, u k * cost A b silent j k) - (∑ k, u k * cost A b silent k j))
          + r ^ 2 * (2 * A - 2 * b) := by
        intro r
        have cii : cost A b silent i i = A := by simp [cost]
        have cjj : cost A b silent j j = A := by simp [cost]
        have cij : cost A b silent i j = b := by simp [cost, hij, hs]
        have cji : cost A b silent j i = b := by simp [cost, hij.symm, hs']
        have ex : ∀ k l, w r k * w r l * cost A b silent k l
            = u k * u l * cost A b silent k l
              + r * (((if k = i then 1 else 0) * (u l * cost A b silent k l)
                  - (if k = j then 1 else 0) * (u l * cost A b silent k l))
                + ((if l = i then 1 else 0) * (u k * cost A b silent k l)
                  - (if l = j then 1 else 0) * (u k * cost A b silent k l)))
              + r ^ 2 * (((if k = i then 1 else 0) - (if k = j then 1 else 0))
                  * ((if l = i then 1 else 0) * cost A b silent k l
                    - (if l = j then 1 else 0) * cost A b silent k l)) := by
          intro k l; simp only [w]; ring
        unfold act
        simp_rw [ex, Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_add_distrib,
          Finset.sum_sub_distrib, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ,
          if_true, sub_mul, ite_mul, one_mul, zero_mul, Finset.sum_sub_distrib]
        have g1 : ∀ m : ι, ∑ k, ∑ l, (if k = m then u l * cost A b silent k l else 0)
            = ∑ l, u l * cost A b silent m l := by
          intro m
          rw [Finset.sum_eq_single m (fun k _ hk =&gt; by simp [hk]) (by simp)]; simp
        simp only [g1, Finset.sum_ite_eq', Finset.mem_univ, if_true, cii, cjj, cij, cji]
        ring
      have sumw : ∀ r, ∑ k, w r k = 1 := by
        intro r
        simp only [w, Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_sub_distrib,
          Finset.sum_ite_eq', Finset.mem_univ, if_true, h1]
        ring
      have less : ∀ r, (∃ k, u k ≠ 0 ∧ w r k = 0) →
          (univ.filter fun k =&gt; w r k ≠ 0).card &lt; n := by
        rintro r &lt;k, hk, hk0&gt;
        rw [← hn]
        refine Finset.card_lt_card &lt;fun l hl =&gt; ?_, fun hsub =&gt; ?_&gt;
        · simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hl ⊢
          intro h0
          by_cases hli : l = i
          · exact hi (hli ▸ h0)
          by_cases hlj : l = j
          · exact hj (hlj ▸ h0)
          exact hl (by simp [w, hli, hlj, h0])
        · have := hsub (by simpa using hk : k ∈ univ.filter fun k =&gt; u k ≠ 0)
          simp [hk0] at this
      -- endpoints: r = u j empties j, r = -u i empties i
      have p1 : A / N ≤ act A b silent (w (u j)) := by
        refine ih _ (less _ &lt;j, hj, by simp [w, hij.symm]&gt;) _ rfl (fun k =&gt; ?_) (sumw _)
        by_cases hki : k = i
        · subst hki; simp [w, hij]; linarith [hu k, hu j]
        by_cases hkj : k = j
        · subst hkj; simp [w, hki]
        simp [w, hki, hkj, hu k]
      have p2 : A / N ≤ act A b silent (w (-(u i))) := by
        refine ih _ (less _ &lt;i, hi, by simp [w, hij]&gt;) _ rfl (fun k =&gt; ?_) (sumw _)
        by_cases hki : k = i
        · subst hki; simp [w, hij]
        by_cases hkj : k = j
        · subst hkj; simp [w, hki]; linarith [hu k, hu i]
        simp [w, hki, hkj, hu k]
      rw [quad] at p1 p2
      have qi : 0 &lt; u i := lt_of_le_of_ne (hu i) (Ne.symm hi)
      have qj : 0 &lt; u j := lt_of_le_of_ne (hu j) (Ne.symm hj)
      set G := (∑ k, u k * cost A b silent i k) + (∑ k, u k * cost A b silent k i)
              - (∑ k, u k * cost A b silent j k) - (∑ k, u k * cost A b silent k j)
      set a0 := act A b silent u
      -- weighted average of the endpoints
      have : (u i + u j) * (A / N) ≤ (u i + u j) * a0 := by
        have q1 := mul_le_mul_of_nonneg_left p1 qi.le
        have q2 := mul_le_mul_of_nonneg_left p2 qj.le
        have q3 : 0 ≤ (b - A) * (u i * u j * (u i + u j)) :=
          mul_nonneg (by linarith) (mul_nonneg (mul_nonneg qi.le qj.le) (by linarith))
        nlinarith
      exact le_of_mul_le_mul_left this (by linarith)

/-- A mutually other set with equal weights has action exactly `A / N`. -/
theorem uniform_attains (A b : ℝ) (silent : ι → ι → Prop) [DecidableRel silent] (S : Finset ι)
    (hS : ∀ i ∈ S, ∀ j ∈ S, i ≠ j → ¬ silent i j) (h0 : S.Nonempty) :
    act A b silent (fun i =&gt; if i ∈ S then (1 / S.card : ℝ) else 0) = A / S.card := by
  have hc : (S.card : ℝ) ≠ 0 := by exact_mod_cast h0.card_pos.ne'
  have : ∀ i, ∑ j, (if i ∈ S then (1 / S.card : ℝ) else 0) * (if j ∈ S then (1 / S.card : ℝ) else 0)
      * cost A b silent i j = if i ∈ S then (1 / S.card : ℝ) ^ 2 * A else 0 := by
    intro i
    rw [Finset.sum_eq_single i]
    · by_cases hi : i ∈ S
      · simp only [hi, if_true, cost]; ring
      · simp [hi]
    · intro j _ hji
      by_cases hi : i ∈ S &lt;;&gt; by_cases hj : j ∈ S &lt;;&gt; simp [hi, hj]
      right; simp [cost, hji.symm, hS i hi j hj hji.symm]
    · simp
  unfold act
  simp_rw [this]
  rw [Finset.sum_ite_mem, Finset.univ_inter, Finset.sum_const, nsmul_eq_mul]
  field_simp; ring

/-- **What the action selects among Obelisk's profiles.** For any alternating comparison `B` on a
finite GF(2) space, every weighting of the profiles has action at least `A / (dim + 1)`. -/
theorem words_select {V : Type*} [AddCommGroup V] [Module (ZMod 2) V] [Fintype V] [DecidableEq V]
    (B : V →ₗ[ZMod 2] V →ₗ[ZMod 2] ZMod 2) (hB : ∀ v, B v v = 0) (hsym : ∀ v w, B v w = B w v)
    (A b : ℝ) (hA : 0 ≤ A) (hb : A ≤ b) (u : V → ℝ) (hu : ∀ v, 0 ≤ u v) (h1 : ∑ v, u v = 1) :
    A / (Module.finrank (ZMod 2) V + 1 : ℕ) ≤ act A b (fun v w =&gt; B v w = 0) u := by
  refine selection A b hA hb _ (fun v w h =&gt; by rw [hsym]; exact h) _ (fun S hS =&gt; ?_) _ u rfl hu h1
  rcases Nat.eq_zero_or_pos S.card with h | h
  · omega
  obtain &lt;m, hm&gt; : ∃ m, S.card = m + 1 := &lt;S.card - 1, by omega&gt;
  let e := S.equivFinOfCardEq hm
  have := mutually_other_le B hB (fun i =&gt; (e.symm i : V)) (fun i j hij =&gt; by
    have ne : (e.symm i : V) ≠ e.symm j := fun h =&gt; hij (e.symm.injective (Subtype.ext h))
    have := hS _ (e.symm i).2 _ (e.symm j).2 ne
    have two : ∀ z : ZMod 2, z ≠ 0 → z = 1 := by decide
    exact two _ this)
  omega

end Select
end FinsterWords

#print axioms FinsterWords.raw_silent
#print axioms FinsterWords.raw_other
#print axioms FinsterWords.chain_other
#print axioms FinsterWords.chain_silent
#print axioms FinsterWords.other_spacelike
#print axioms FinsterWords.other_critical
#print axioms FinsterWords.clifford_other
#print axioms FinsterWords.clifford_silent
#print axioms FinsterWords.action_ge
#print axioms FinsterWords.poly_attains
#print axioms FinsterWords.mutually_other_le
#print axioms FinsterWords.selection
#print axioms FinsterWords.words_select
#print axioms FinsterWords.uniform_attains
