import Mathlib.Tactic
import DynamicPortMediatedWitnessing
import NoisyUseSynthesisAndImpurityBounds
import StatefulApprovalAutomaton
import ObeliskEndpointPacketAndQuantumClosure

set_option autoImplicit false

namespace Lane3.ObeliskFoundationalUnification

/-!
# Breakthrough 15 (Wave 11): Foundational Cross-Pillar Unifications & Irreducibilities — Finster Causal-Commutator Impurity Conservation, Parabolic Shared-Port Unbounded Memory, Conflict-Antichain `2^k` Cut Irreducibility, `SevenRead` Adaptive Feedback Minimax & Parity Zero-Gain, and Opposite-Pair / Exact-Cover Cone Defect Laws

Establishes five foundational bridges and irreducibility theorems uniting all three Breakthrough Lane 3
pillars with the `obelisk-v7` canon (`CausalCommutator`, `SharedPortMemory`, `Continuations`,
`SevenRead`, and `FormOverlap`):

1. **Finster Causal-Commutator Action ↔ Pillar-1 Shared-Port Nilpotency ↔ Pillar-2 Cross-Moment Impurity
   & Harmonic Quadruple Minimum (`finster_causal_commutator_impurity_and_harmonic_quadruple_unification`):**
   - For traceless `2 × 2` involutions `A, B` (`A² = B² = I`), the commutator norm discriminant satisfies
     `q([A, B]) = 4 (g² - 1)` where `g = tr(AB)/2`, so `q([A, B]) = 0 ↔ g² = 1` (the shared-port nilpotent
     boundary `[A, B]² = 0` of Pillar 1 `T110` coincides with the Finster causal lightcone border).
   - For weights `a + b ≠ 0` and normalized posterior `p₁ = a/(a+b), p₂ = b/(a+b)`, the normalized
     spin-1 causal action `(a - b)² / (2 (a + b)²)` and Pillar 2's cross-moment collision impurity
     `1 - (p₁² + p₂²)` satisfy the exact conservation law
     `causalLagrangian1 a b / (a + b)² + crossImpurity2 p₁ p₂ = 1 / 2`.
   - Across four normalized ports `(∞, 0, 1, -k)` (`0 < k`), the summed action across all three pairings
     equals `8 (k + 1/k + k² + 1/k²) ≥ 32`, attaining `32` **iff** `k = 1` (the harmonic quadruple).
2. **Parabolic Shared-Port Unbounded Loop Memory vs Flat & Elliptic Holonomy Trichotomy
   (`parabolic_shared_port_unbounded_memory_vs_flat_and_elliptic_dichotomy`):**
   - Each traceless involution `A² = I` alone is 1-bit involutive (`apTraceless A (apTraceless A v) = v`).
   - Commuting ports (`[A, B] = 0`) square to the identity (`sqLoop A B v = v`).
   - Sharing a single active port (`[A, B] ≠ 0`, `[A, B]² = 0`, `s = tr(AB)/2 = ±1`) makes the squared
     holonomy parabolic (`sqLoop A B v = v + s • [A, B] v`), with `n`-fold iterate
     `iterVec (sqLoop A B) n v = v + (n * s) • [A, B] v`; from every start `v` off the shared port
     (`[A, B] v ≠ 0`), all iterates `n : ℕ` are pairwise distinct (unbounded joint memory).
   - Orthogonal disjoint reflections `Z, X` satisfy `(holLoop Z X)² v = -v` and `(holLoop Z X)⁴ v = v`.
3. **Conflict-Antichain Continuation Equivalence & Exponential `2^k` Cut-Width Irreducibility
   (`conflict_antichain_continuation_iff_and_exponential_cut_irreducibility`):**
   - Under an irredundant conflict-probe family `E : I → P → Prop`, two probe selections `s, t` have
     identical successful future extensions (`SameFutureProbe E s t`) **iff** they hit the exact same
     conflict edges (`∀ i, ProbeHit (E i) s ↔ ProbeHit (E i) t`).
   - Any continuation-preserving state summary `record : (Fin k → Bool) → R` across `k` private conflict
     edges requires `2^k ≤ Fintype.card R` states; instantiated concretely on `StatefulApproval`'s
     irredundant 2-edge conflict family `{(askOnce, askAlways), (deny, expired)}`.
4. **`SevenRead` Rational Adaptive 7-Flip BSC Minimax & Support-2 Parity Zero-Gain Irreducibility
   (`seven_read_rational_noisy_bsc_minimax_and_parity_zero_gain_irreducibility`):**
   - Over `ℚ` for all `0 ≤ p ≤ 1/2`, **every** depth-7 adaptive binary decision tree `T` over `Bool³`
     (allowing arbitrary Boolean predicates at every node, including `x₁ ⊕ x₂` and 3-way parity) satisfies
     `∑_{x ∈ Bool³} treeSuccessQ p T x ≤ 8 * sevenReadOptimumQ p`, where
     `sevenReadOptimumQ p = (1 - p)^7 + 7 * p * (1 - p)^6 + 8 * p^2 * (1 - p)^5`.
   - The coordinate-only adaptive tree `sevenReadWitness` achieves
     `treeSuccessQ p sevenReadWitness x = sevenReadOptimumQ p` uniformly on all `8` hidden words,
     proving strictly zero minimax gain from adding XOR parity probes.
5. **Opposite-Pair Collision-Impurity Floor & Exact-Cover Positive-Determinant Cone Defect Equivalence
   (`opposite_pair_impurity_floor_and_exact_cover_cone_defect_iff`):**
   - For any finite uniform sample space `X` (`|X| = N > 0`), observation map `R : X → O`, and target
     `Q : X → α` with `m_opp` ordered colliding opposite-answer pairs `(x₁, x₂)` (`R x₁ = R x₂ ∧ Q x₁ ≠ Q x₂`),
     total cross-moment impurity is bounded below by `m_opp / N^2` and vanishes **iff** `m_opp = 0`.
   - Encoding endpoint pairs `(x, y) ∈ {a, b}²` (`0 < a < b ≤ 1`) into `ObeliskGramTerms.Gram2 ℚ` via
     `endpointConeRemainder x y` yields `4 * gramDet = x² - y²`, so strict cone-interior positivity
     `0 < gramDet` holds **iff** `(x, y) = (b, a)`, equating strict-interior defect count on any 3-uniform
     hypergraph to two-exact-cover overlap `|R ∩ V|`.
-/

/-! ## Section 1: Finster Causal-Commutator Action ↔ Pillar-2 Impurity & Harmonic Quadruple -/

/-- `2 × 2` rational matrix `(a, b; c, d)`. -/
structure Mat2Q where
  a : ℚ
  b : ℚ
  c : ℚ
  d : ℚ
  deriving DecidableEq, Repr

def mat2Mul (M N : Mat2Q) : Mat2Q :=
  ⟨M.a * N.a + M.b * N.c, M.a * N.b + M.b * N.d,
   M.c * N.a + M.d * N.c, M.c * N.b + M.d * N.d⟩

def mat2Comm (M N : Mat2Q) : Mat2Q :=
  let MN := mat2Mul M N
  let NM := mat2Mul N M
  ⟨MN.a - NM.a, MN.b - NM.b, MN.c - NM.c, MN.d - NM.d⟩

def mat2Tr (M : Mat2Q) : ℚ := M.a + M.d
def mat2Det (M : Mat2Q) : ℚ := M.a * M.d - M.b * M.c
def commNormQ (C : Mat2Q) : ℚ := -mat2Det C

/-- Spin-1 Finster causal Lagrangian `(a - b)² / 2` and binary cross-moment collision impurity `1 - (p₁² + p₂²)`. -/
def causalLagrangian1 (a b : ℚ) : ℚ := (a - b) * (a - b) / 2
def crossImpurity2 (p1 p2 : ℚ) : ℚ := 1 - (p1 * p1 + p2 * p2)

/-- Normalized pairing action `2 * max(0, g² - 1)` for port-involution half-trace `g`. -/
def pairingAction (g : ℚ) : ℚ :=
  if 0 < g * g - 1 then 2 * (g * g - 1) else 0

/-- **Theorem 1 — Finster Causal-Commutator Impurity Conservation & Harmonic Quadruple Minimum**:
    1. For traceless involutions `A = ⟨a, b, c, -a⟩` (`a² + b c = 1`) and `B = ⟨a', b', c', -a'⟩`
       (`a'² + b' c' = 1`), `commNormQ [A, B] = 4 * (g² - 1)` where `g = tr(AB) / 2`, so
       `commNormQ [A, B] = 0 ↔ g² = 1` (shared-port nilpotency border).
    2. For all `a, b : ℚ` with `a + b ≠ 0`, setting `p₁ = a / (a + b)` and `p₂ = b / (a + b)` gives
       `causalLagrangian1 a b / (a + b)² + crossImpurity2 p₁ p₂ = 1 / 2`.
    3. For all `0 < k : ℚ`, the 4-port pairing action sum across `(∞, 0, 1, -k)` equals
       `8 * (k + 1/k + k² + 1/k²) ≥ 32`, with equality `= 32 ↔ k = 1` (harmonic quadruple). -/
theorem finster_causal_commutator_impurity_and_harmonic_quadruple_unification :
    (∀ a b c a' b' c' : ℚ, a * a + b * c = 1 → a' * a' + b' * c' = 1 →
      let A : Mat2Q := ⟨a, b, c, -a⟩
      let B : Mat2Q := ⟨a', b', c', -a'⟩
      let g : ℚ := mat2Tr (mat2Mul A B) / 2
      commNormQ (mat2Comm A B) = 4 * (g * g - 1) ∧
      (commNormQ (mat2Comm A B) = 0 ↔ g * g = 1)) ∧
    (∀ a b : ℚ, a + b ≠ 0 →
      let W := a + b
      causalLagrangian1 a b / (W * W) + crossImpurity2 (a / W) (b / W) = 1 / 2) ∧
    (∀ k : ℚ, 0 < k →
      pairingAction ((1 - k) / (1 + k)) + pairingAction (1 + 2 / k) + pairingAction (1 + 2 * k) =
        8 * (k + 1 / k + k * k + (1 / k) * (1 / k)) ∧
      32 ≤ 8 * (k + 1 / k + k * k + (1 / k) * (1 / k)) ∧
      (8 * (k + 1 / k + k * k + (1 / k) * (1 / k)) = 32 ↔ k = 1)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro a b c a' b' c' hA hB A B g
    have hq : commNormQ (mat2Comm A B) = 4 * (g * g - 1) := by
      dsimp [A, B, g, commNormQ, mat2Det, mat2Comm, mat2Mul, mat2Tr]
      linear_combination -4 * (a' * a' + b' * c') * hA - 4 * hB
    refine ⟨hq, ?_⟩
    rw [hq]
    constructor <;> intro h <;> linarith
  · intro a b hW W
    dsimp [W, causalLagrangian1, crossImpurity2]
    field_simp [hW]
    ring
  · intro k hk
    have hk_ne : k ≠ 0 := ne_of_gt hk
    have h1k_pos : 0 < 1 + k := by linarith
    have h1k_ne : 1 + k ≠ 0 := ne_of_gt h1k_pos
    have hinv_pos : 0 < 1 / k := one_div_pos.mpr hk
    have hg1 : ¬ (0 < ((1 - k) / (1 + k)) * ((1 - k) / (1 + k)) - 1) := by
      have heq : ((1 - k) / (1 + k)) * ((1 - k) / (1 + k)) - 1 = -(4 * k / ((1 + k) * (1 + k))) := by
        field_simp [h1k_ne]
        ring
      rw [heq]
      have hpos : 0 < 4 * k / ((1 + k) * (1 + k)) := by positivity
      linarith
    have hg2 : 0 < (1 + 2 / k) * (1 + 2 / k) - 1 := by
      have heq : (1 + 2 / k) * (1 + 2 / k) - 1 = 4 * (1 / k) + 4 * ((1 / k) * (1 / k)) := by
        field_simp [hk_ne]
        ring
      rw [heq]
      positivity
    have hg3 : 0 < (1 + 2 * k) * (1 + 2 * k) - 1 := by
      nlinarith
    have hsum :
        pairingAction ((1 - k) / (1 + k)) + pairingAction (1 + 2 / k) + pairingAction (1 + 2 * k) =
          8 * (k + 1 / k + k * k + (1 / k) * (1 / k)) := by
      dsimp [pairingAction]
      simp only [hg1, hg2, hg3, ↓reduceIte]
      field_simp [hk_ne]
      ring
    have hdecomp :
        8 * (k + 1 / k + k * k + (1 / k) * (1 / k)) - 32 =
          8 * ((k - 1) * (k - 1) * (1 / k)) + 8 * ((k * k - 1) * (k * k - 1) * ((1 / k) * (1 / k))) := by
      field_simp [hk_ne]
      ring
    have hterm1 : 0 ≤ (k - 1) * (k - 1) * (1 / k) := by
      exact mul_nonneg (mul_self_nonneg (k - 1)) (le_of_lt hinv_pos)
    have hterm2 : 0 ≤ (k * k - 1) * (k * k - 1) * ((1 / k) * (1 / k)) := by
      exact mul_nonneg (mul_self_nonneg (k * k - 1)) (mul_self_nonneg (1 / k))
    refine ⟨hsum, by linarith, ?_⟩
    constructor
    · intro heq
      have hz1 : (k - 1) * (k - 1) * (1 / k) = 0 := by linarith
      have hk1 : (k - 1) * (k - 1) = 0 := by
        rcases mul_eq_zero.mp hz1 with h | h
        · exact h
        · exfalso; exact (ne_of_gt hinv_pos) h
      rcases mul_eq_zero.mp hk1 with h | h <;> linarith
    · rintro rfl
      norm_num

/-! ## Section 2: Parabolic Shared-Port Unbounded Memory vs Flat & Elliptic Holonomy Trichotomy -/

/-- Traceless `2 × 2` rational operator `[[a, b], [c, -a]]` acting on `ℚ × ℚ`. -/
structure TracelessQ where
  a : ℚ
  b : ℚ
  c : ℚ
  deriving DecidableEq, Repr

def trSq (A : TracelessQ) : ℚ := A.a * A.a + A.b * A.c

def trComm (A B : TracelessQ) : TracelessQ :=
  ⟨A.b * B.c - B.b * A.c,
   2 * (A.a * B.b - B.a * A.b),
   2 * (A.c * B.a - B.c * A.a)⟩

def trHalfTraceMul (A B : TracelessQ) : ℚ :=
  A.a * B.a + (A.b * B.c + A.c * B.b) / 2

def apTraceless (A : TracelessQ) (v : ℚ × ℚ) : ℚ × ℚ :=
  (A.a * v.1 + A.b * v.2, A.c * v.1 - A.a * v.2)

def holLoop (A B : TracelessQ) (v : ℚ × ℚ) : ℚ × ℚ :=
  apTraceless A (apTraceless B v)

def sqLoop (A B : TracelessQ) (v : ℚ × ℚ) : ℚ × ℚ :=
  holLoop A B (holLoop A B v)

def iterVec (f : ℚ × ℚ → ℚ × ℚ) : ℕ → ℚ × ℚ → ℚ × ℚ
  | 0, v => v
  | n + 1, v => f (iterVec f n v)

def pauliZQ : TracelessQ := ⟨1, 0, 0⟩
def pauliXQ : TracelessQ := ⟨0, 1, 1⟩

/-- **Theorem 2 — Parabolic Shared-Port Unbounded Memory vs Flat & Elliptic Dichotomy**:
    1. Every involution `trSq A = 1` returns in 2 steps (`apTraceless A (apTraceless A v) = v`).
    2. Commuting involutions (`trComm A B = ⟨0, 0, 0⟩`) have flat loop square (`sqLoop A B v = v`).
    3. Any two involutions sharing one port in the nilpotent commutator sense (`trSq [A, B] = 0`)
       satisfy `(trHalfTraceMul A B)² = 1`, `sqLoop A B v = v + s • [A, B] v` (`s = trHalfTraceMul A B`),
       and `iterVec (sqLoop A B) n v = v + (n * s) • [A, B] v`; hence whenever `[A, B] v ≠ (0, 0)`,
       `iterVec (sqLoop A B) m v = iterVec (sqLoop A B) n v ↔ m = n` (unbounded state memory).
    4. Orthogonal disjoint axes `pauliZQ, pauliXQ` satisfy `sqLoop Z X v = (-v.1, -v.2)` and
       `sqLoop Z X (sqLoop Z X v) = v` (finite 4-state elliptic holonomy). -/
theorem parabolic_shared_port_unbounded_memory_vs_flat_and_elliptic_dichotomy :
    (∀ (A : TracelessQ) (v : ℚ × ℚ), trSq A = 1 → apTraceless A (apTraceless A v) = v) ∧
    (∀ (A B : TracelessQ) (v : ℚ × ℚ),
      trSq A = 1 → trSq B = 1 → trComm A B = ⟨0, 0, 0⟩ → sqLoop A B v = v) ∧
    (∀ (A B : TracelessQ),
      trSq A = 1 → trSq B = 1 → trSq (trComm A B) = 0 →
      let s := trHalfTraceMul A B
      let N := trComm A B
      s * s = 1 ∧
      (∀ (v : ℚ × ℚ) (n : ℕ),
        iterVec (sqLoop A B) n v =
          (v.1 + (n : ℚ) * s * (apTraceless N v).1,
           v.2 + (n : ℚ) * s * (apTraceless N v).2)) ∧
      (∀ (v : ℚ × ℚ), apTraceless N v ≠ (0, 0) →
        ∀ m n : ℕ, iterVec (sqLoop A B) m v = iterVec (sqLoop A B) n v ↔ m = n)) ∧
    (∀ v : ℚ × ℚ,
      sqLoop pauliZQ pauliXQ v = (-v.1, -v.2) ∧
      sqLoop pauliZQ pauliXQ (sqLoop pauliZQ pauliXQ v) = v) := by
  have hap_sq : ∀ (M : TracelessQ) (w : ℚ × ℚ),
      apTraceless M (apTraceless M w) = (trSq M * w.1, trSq M * w.2) := by
    intro M w
    ext <;> dsimp [apTraceless, trSq] <;> ring
  have hcomm_trace : ∀ (A B : TracelessQ),
      trSq (trComm A B) = 4 * (trHalfTraceMul A B * trHalfTraceMul A B - trSq A * trSq B) := by
    intro A B
    dsimp [trSq, trComm, trHalfTraceMul]
    ring
  have hhol_split : ∀ (A B : TracelessQ) (w : ℚ × ℚ),
      holLoop A B w =
        (trHalfTraceMul A B * w.1 + (apTraceless (trComm A B) w).1 / 2,
         trHalfTraceMul A B * w.2 + (apTraceless (trComm A B) w).2 / 2) := by
    intro A B w
    ext <;> dsimp [holLoop, apTraceless, trHalfTraceMul, trComm] <;> ring
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro A v hA
    rw [hap_sq, hA]
    ext <;> simp
  · intro A B v hA hB hC
    have hcomm_ap : ∀ w : ℚ × ℚ, apTraceless A (apTraceless B w) = apTraceless B (apTraceless A w) := by
      intro w
      have hc1 : A.b * B.c - B.b * A.c = 0 := congrArg TracelessQ.a hC
      have hc2 : 2 * (A.a * B.b - B.a * A.b) = 0 := congrArg TracelessQ.b hC
      have hc3 : 2 * (A.c * B.a - B.c * A.a) = 0 := congrArg TracelessQ.c hC
      ext
      · dsimp [apTraceless]; linear_combination w.1 * hc1 + w.2 * hc2
      · dsimp [apTraceless]; linear_combination w.1 * hc3 - w.2 * hc1
    have hAA : apTraceless A (apTraceless A v) = v := by rw [hap_sq, hA]; ext <;> simp
    dsimp [sqLoop, holLoop]
    rw [← hcomm_ap (apTraceless B v)]
    calc
      apTraceless A (apTraceless A (apTraceless B (apTraceless B v)))
          = apTraceless A (apTraceless A v) := by
              rw [hap_sq B v, hB]
              congr 1; ext <;> simp
      _ = v := hAA
  · intro A B hA hB hN0 s N
    have hs2 : s * s = 1 := by
      have ht := hcomm_trace A B
      rw [hN0, hA, hB] at ht
      dsimp [s]
      linarith
    have hN_nil : ∀ w : ℚ × ℚ, apTraceless N (apTraceless N w) = (0, 0) := by
      intro w
      rw [hap_sq N w, hN0]
      ext <;> simp
    have hsq_step : ∀ w : ℚ × ℚ,
        sqLoop A B w =
          (w.1 + s * (apTraceless N w).1,
           w.2 + s * (apTraceless N w).2) := by
      intro w
      dsimp [sqLoop]
      rw [hhol_split A B (holLoop A B w), hhol_split A B w]
      have hlin : ∀ (u1 u2 t1 t2 : ℚ),
          apTraceless N (u1 + t1 / 2, u2 + t2 / 2) =
            ((apTraceless N (u1, u2)).1 + (apTraceless N (t1, t2)).1 / 2,
             (apTraceless N (u1, u2)).2 + (apTraceless N (t1, t2)).2 / 2) := by
        intro u1 u2 t1 t2
        ext <;> dsimp [apTraceless] <;> ring
      have hscale : ∀ (c : ℚ) (u : ℚ × ℚ),
          apTraceless N (c * u.1, c * u.2) =
            (c * (apTraceless N u).1, c * (apTraceless N u).2) := by
        intro c u
        ext <;> dsimp [apTraceless] <;> ring
      change (s * (s * w.1 + (apTraceless N w).1 / 2) +
                (apTraceless N (s * w.1 + (apTraceless N w).1 / 2,
                                s * w.2 + (apTraceless N w).2 / 2)).1 / 2,
              s * (s * w.2 + (apTraceless N w).2 / 2) +
                (apTraceless N (s * w.1 + (apTraceless N w).1 / 2,
                                s * w.2 + (apTraceless N w).2 / 2)).2 / 2) = _
      rw [hlin (s * w.1) (s * w.2) (apTraceless N w).1 (apTraceless N w).2]
      rw [hscale s w]
      have hnw : apTraceless N ((apTraceless N w).1, (apTraceless N w).2) = (0, 0) := hN_nil w
      rw [hnw]
      ext
      · dsimp; linear_combination w.1 * hs2
      · dsimp; linear_combination w.2 * hs2
    have hiter : ∀ (v : ℚ × ℚ) (n : ℕ),
        iterVec (sqLoop A B) n v =
          (v.1 + (n : ℚ) * s * (apTraceless N v).1,
           v.2 + (n : ℚ) * s * (apTraceless N v).2) := by
      intro v n
      induction n with
      | zero => ext <;> simp [iterVec]
      | succ n ih =>
        dsimp [iterVec]
        rw [ih, hsq_step]
        have haddN :
            apTraceless N (v.1 + (n : ℚ) * s * (apTraceless N v).1,
                           v.2 + (n : ℚ) * s * (apTraceless N v).2) =
              apTraceless N v := by
          have hnil := hN_nil v
          have h1 : (apTraceless N (apTraceless N v)).1 = 0 := congrArg Prod.fst hnil
          have h2 : (apTraceless N (apTraceless N v)).2 = 0 := congrArg Prod.snd hnil
          ext
          · dsimp [apTraceless] at h1 ⊢; linear_combination (n : ℚ) * s * h1
          · dsimp [apTraceless] at h2 ⊢; linear_combination (n : ℚ) * s * h2
        rw [haddN]
        push_cast
        ext <;> dsimp <;> ring
    refine ⟨hs2, hiter, ?_⟩
    intro v hv m n
    constructor
    · intro heq
      rw [hiter v m, hiter v n] at heq
      have hs_ne : s ≠ 0 := by
        intro hs0; rw [hs0] at hs2; norm_num at hs2
      have h1 : (m : ℚ) * s * (apTraceless N v).1 = (n : ℚ) * s * (apTraceless N v).1 := by
        have := congrArg Prod.fst heq; linarith
      have h2 : (m : ℚ) * s * (apTraceless N v).2 = (n : ℚ) * s * (apTraceless N v).2 := by
        have := congrArg Prod.snd heq; linarith
      have hmn_q : (m : ℚ) = (n : ℚ) := by
        by_cases hnv1 : (apTraceless N v).1 ≠ 0
        · have hdiff : ((m : ℚ) - (n : ℚ)) * (s * (apTraceless N v).1) = 0 := by linarith
          rcases mul_eq_zero.mp hdiff with hd | hsx
          · linarith
          · exfalso; exact mul_ne_zero hs_ne hnv1 hsx
        · simp only [not_ne_iff] at hnv1
          have hnv2 : (apTraceless N v).2 ≠ 0 := by
            intro h0; apply hv; ext <;> simp [hnv1, h0]
          have hdiff : ((m : ℚ) - (n : ℚ)) * (s * (apTraceless N v).2) = 0 := by linarith
          rcases mul_eq_zero.mp hdiff with hd | hsy
          · linarith
          · exfalso; exact mul_ne_zero hs_ne hnv2 hsy
      exact Nat.cast_injective hmn_q
    · rintro rfl; rfl
  · intro v
    constructor
    · ext <;> dsimp [sqLoop, holLoop, apTraceless, pauliZQ, pauliXQ] <;> ring
    · ext <;> dsimp [sqLoop, holLoop, apTraceless, pauliZQ, pauliXQ] <;> ring

/-! ## Section 3: Conflict-Antichain Continuation Equivalence & `2^k` Cut-Width Irreducibility -/

def ProbeHit {P : Type*} (e s : P → Prop) : Prop := ∃ p, e p ∧ s p

def ProbeSuccess {P I : Type*} (E : I → P → Prop) (s : P → Prop) : Prop :=
  ∀ i : I, ProbeHit (E i) s

def ProbeJoin {P : Type*} (s u : P → Prop) : P → Prop := fun p => s p ∨ u p

def ProbeIrredundant {P I : Type*} (E : I → P → Prop) : Prop :=
  ∀ i j : I, i ≠ j → ∃ p : P, E j p ∧ ¬ E i p

def SameFutureProbe {P I : Type*} (E : I → P → Prop) (s t : P → Prop) : Prop :=
  ∀ u : P → Prop, ProbeSuccess E (ProbeJoin s u) ↔ ProbeSuccess E (ProbeJoin t u)

def privateConflictEdges (k : ℕ) (i : Fin k) (p : Fin k) : Prop := p = i

def maskSelection {k : ℕ} (m : Fin k → Bool) (p : Fin k) : Prop := m p = true

/-- Concrete 2-edge conflict family on `StatefulApproval` over the two optimal length-2 traces
    `p = false` (`[.call true true, .call false true]`, separating `askOnce` vs `askAlways`) and
    `p = true` (`[.refresh, .call true false]`, separating `deny` vs `expired`). -/
def approvalTracePair (b : Bool) : List (StatefulApproval.ApprovalEvent Bool) :=
  if b then [.refresh, .call true false] else [.call true true, .call false true]

def approvalConflictEdgesB (i : Fin 2) (b : Bool) : Bool :=
  if i = 0 then
    StatefulApproval.execTrace true .askOnce (approvalTracePair b) !=
      StatefulApproval.execTrace true .askAlways (approvalTracePair b)
  else
    StatefulApproval.execTrace true .deny (approvalTracePair b) !=
      StatefulApproval.execTrace true .expired (approvalTracePair b)

abbrev approvalConflictEdges (i : Fin 2) (b : Bool) : Prop :=
  approvalConflictEdgesB i b = true

private theorem probe_hit_join {P : Type*} (e s u : P → Prop) :
    ProbeHit e (ProbeJoin s u) ↔ ProbeHit e s ∨ ProbeHit e u := by
  constructor
  · rintro ⟨p, hp, hs | hu⟩
    · exact Or.inl ⟨p, hp, hs⟩
    · exact Or.inr ⟨p, hp, hu⟩
  · rintro (⟨p, hp, hs⟩ | ⟨p, hp, hu⟩)
    · exact ⟨p, hp, Or.inl hs⟩
    · exact ⟨p, hp, Or.inr hu⟩

private theorem same_future_probe_iff {P I : Type*} {E : I → P → Prop} (hirr : ProbeIrredundant E)
    (s t : P → Prop) :
    SameFutureProbe E s t ↔ (∀ i : I, ProbeHit (E i) s ↔ ProbeHit (E i) t) := by
  have hiso : ∀ (q : P → Prop) (i : I),
      ProbeSuccess E (ProbeJoin q (fun p => ¬ E i p)) ↔ ProbeHit (E i) q := by
    intro q i
    constructor
    · intro hall
      rcases hall i with ⟨p, hp, hq | hnot⟩
      · exact ⟨p, hp, hq⟩
      · exact False.elim (hnot hp)
    · intro hhit j
      by_cases hij : i = j
      · subst hij
        exact (probe_hit_join (E i) q (fun p => ¬ E i p)).mpr (Or.inl hhit)
      · exact (probe_hit_join (E j) q (fun p => ¬ E i p)).mpr (Or.inr (hirr i j hij))
  constructor
  · intro hsame i
    exact (hiso s i).symm.trans ((hsame (fun p => ¬ E i p)).trans (hiso t i))
  · intro hsame u
    unfold ProbeSuccess
    exact forall_congr' fun i => by
      rw [probe_hit_join (E i) s u, probe_hit_join (E i) t u, hsame i]

/-- **Theorem 3 — Conflict-Antichain Continuation Equivalence & Exponential `2^k` State Lower Bound**:
    1. For every irredundant conflict-probe family `E : I → P → Prop`, `SameFutureProbe E s t` holds
       **iff** `∀ i, ProbeHit (E i) s ↔ ProbeHit (E i) t`.
    2. For any `k : ℕ` and any finite state-summary type `R` (`[Fintype R]`) with a summary map
       `record : ((Fin k → Prop) → R)` preserving future continuations of `privateConflictEdges k`,
       `record ∘ maskSelection` is injective on `Fin k → Bool` and therefore `2^k ≤ Fintype.card R`.
    3. On `StatefulApproval`, `approvalConflictEdges` is irredundant (`ProbeIrredundant`) and requires
       hitting both traces (`b = false` and `b = true`), yielding `2^2 = 4` pairwise continuation-distinct
       probe subsets. -/
theorem conflict_antichain_continuation_iff_and_exponential_cut_irreducibility :
    (∀ {P I : Type*} {E : I → P → Prop}, ProbeIrredundant E →
      ∀ s t : P → Prop, SameFutureProbe E s t ↔ (∀ i : I, ProbeHit (E i) s ↔ ProbeHit (E i) t)) ∧
    (∀ (k : ℕ) {R : Type*} [Fintype R] (record : (Fin k → Prop) → R),
      (∀ s t : Fin k → Prop, record s = record t → SameFutureProbe (privateConflictEdges k) s t) →
      Function.Injective (fun m : Fin k → Bool => record (maskSelection m)) ∧
      2 ^ k ≤ Fintype.card R) ∧
    (ProbeIrredundant approvalConflictEdges ∧
     ∀ m1 m2 : Bool × Bool,
       SameFutureProbe approvalConflictEdges
         (fun b => if b then m1.2 = true else m1.1 = true)
         (fun b => if b then m2.2 = true else m2.1 = true) ↔ m1 = m2) := by
  refine ⟨fun hirr s t => same_future_probe_iff hirr s t, ?_, ?_⟩
  · intro k R _ record hvalid
    have hirr : ProbeIrredundant (privateConflictEdges k) := by
      intro i j hij
      exact ⟨j, rfl, fun heq => hij heq.symm⟩
    have hinj : Function.Injective (fun m : Fin k → Bool => record (maskSelection m)) := by
      intro m1 m2 heq
      have hsf := (same_future_probe_iff hirr _ _).mp (hvalid _ _ heq)
      funext i
      have hi := hsf i
      have h1 : ProbeHit (privateConflictEdges k i) (maskSelection m1) ↔ m1 i = true := by
        constructor
        · rintro ⟨p, rfl, hm⟩; exact hm
        · intro hm; exact ⟨i, rfl, hm⟩
      have h2 : ProbeHit (privateConflictEdges k i) (maskSelection m2) ↔ m2 i = true := by
        constructor
        · rintro ⟨p, rfl, hm⟩; exact hm
        · intro hm; exact ⟨i, rfl, hm⟩
      have hiff : (m1 i = true) ↔ (m2 i = true) := h1.symm.trans (hi.trans h2)
      cases hm1 : m1 i <;> cases hm2 : m2 i
      · rfl
      · exfalso; rw [hm1, hm2] at hiff; exact Bool.false_ne_true (hiff.mpr rfl)
      · exfalso; rw [hm1, hm2] at hiff; exact Bool.false_ne_true (hiff.mp rfl)
      · rfl
    refine ⟨hinj, ?_⟩
    have hcard := Fintype.card_le_of_injective _ hinj
    simpa [Fintype.card_fun, Fintype.card_bool, Fintype.card_fin] using hcard
  · have hirr_app : ProbeIrredundant approvalConflictEdges := by
      intro i j hij
      fin_cases i <;> fin_cases j
      · exact False.elim (hij rfl)
      · refine ⟨true, ?_, ?_⟩ <;> decide
      · refine ⟨false, ?_, ?_⟩ <;> decide
      · exact False.elim (hij rfl)
    refine ⟨hirr_app, ?_⟩
    intro m1 m2
    rw [same_future_probe_iff hirr_app]
    rcases m1 with ⟨a1, b1⟩
    rcases m2 with ⟨a2, b2⟩
    constructor
    · intro hall
      have h0 := hall 0
      have h1 := hall 1
      have ha : a1 = a2 := by
        have hl : ProbeHit (approvalConflictEdges 0) (fun b => if b then b1 = true else a1 = true) ↔ a1 = true := by
          constructor
          · rintro ⟨b, hb, hsel⟩
            cases b
            · simpa using hsel
            · exfalso; revert hb; decide
          · intro ha1; refine ⟨false, by decide, by simpa using ha1⟩
        have hr : ProbeHit (approvalConflictEdges 0) (fun b => if b then b2 = true else a2 = true) ↔ a2 = true := by
          constructor
          · rintro ⟨b, hb, hsel⟩
            cases b
            · simpa using hsel
            · exfalso; revert hb; decide
          · intro ha2; refine ⟨false, by decide, by simpa using ha2⟩
        have hiff := hl.symm.trans (h0.trans hr)
        cases a1 <;> cases a2 <;> simp_all
      have hb : b1 = b2 := by
        have hl : ProbeHit (approvalConflictEdges 1) (fun b => if b then b1 = true else a1 = true) ↔ b1 = true := by
          constructor
          · rintro ⟨b, hb', hsel⟩
            cases b
            · exfalso; revert hb'; decide
            · simpa using hsel
          · intro hb1; refine ⟨true, by decide, by simpa using hb1⟩
        have hr : ProbeHit (approvalConflictEdges 1) (fun b => if b then b2 = true else a2 = true) ↔ b2 = true := by
          constructor
          · rintro ⟨b, hb', hsel⟩
            cases b
            · exfalso; revert hb'; decide
            · simpa using hsel
          · intro hb2; refine ⟨true, by decide, by simpa using hb2⟩
        have hiff := hl.symm.trans (h1.trans hr)
        cases b1 <;> cases b2 <;> simp_all
      rw [ha, hb]
    · intro heq
      cases heq
      intro i
      rfl

/-! ## Section 4: `SevenRead` Rational Adaptive 7-Flip BSC Minimax & Parity Zero-Gain Irreducibility -/

abbrev Word3 := Bool × Bool × Bool
abbrev BoolQuery3 := Word3 → Bool

def coordQuery3 (i : Fin 3) (x : Word3) : Bool :=
  if i = 0 then x.1 else if i = 1 then x.2.1 else x.2.2

def isCoordMenu (q : BoolQuery3) : Prop := ∃ i : Fin 3, q = coordQuery3 i

def isParityEnlargedMenu (q : BoolQuery3) : Prop :=
  isCoordMenu q ∨ q = (fun x : Word3 => xor x.1 x.2.1)

inductive AdaptiveTree3 : ℕ → Type where
  | guess (x : Word3) : AdaptiveTree3 0
  | askBit {n : ℕ} (q : BoolQuery3) (next : Bool → AdaptiveTree3 n) : AdaptiveTree3 (n + 1)

def treeUsesMenu (menu : BoolQuery3 → Prop) : {n : ℕ} → AdaptiveTree3 n → Prop
  | _, .guess _ => True
  | _, .askBit q next => menu q ∧ ∀ b : Bool, treeUsesMenu menu (next b)

/-- Winning transcript flip-counts for true word `x` under adaptive tree `T`. -/
def winFlipCounts (x : Word3) : {n : ℕ} → AdaptiveTree3 n → List ℕ
  | _, .guess y => if x = y then [0] else []
  | _, .askBit q next =>
      winFlipCounts x (next (q x)) ++ (winFlipCounts x (next (!q x))).map Nat.succ

/-- Exact rational BSC(`p`) winning probability of word `x` under depth-`n` tree `T`, defined directly
    by the channel recursion (zero division required, valid for all `p : ℚ`). -/
def treeSuccessQ (p : ℚ) : {n : ℕ} → AdaptiveTree3 n → Word3 → ℚ
  | _, .guess y, x => if x = y then 1 else 0
  | _, .askBit q next, x =>
      (1 - p) * treeSuccessQ p (next (q x)) x + p * treeSuccessQ p (next (!q x)) x

def sevenReadOptimumQ (p : ℚ) : ℚ :=
  (1 - p) ^ 7 + 7 * p * (1 - p) ^ 6 + 8 * p ^ 2 * (1 - p) ^ 5

def nextCoordMargin (disagree : Bool) (m : ℕ) : ℕ :=
  if m = 0 then 1 else if disagree then m - 1 else m + 1

def pickMinMargin (m : Fin 3 → ℕ) : Fin 3 :=
  if m 0 ≤ m 1 ∧ m 0 ≤ m 2 then 0 else if m 1 ≤ m 2 then 1 else 2

def sevenReadSubstrategy : (n : ℕ) → (Fin 3 → Bool) → (Fin 3 → ℕ) → AdaptiveTree3 n
  | 0, v, _ => .guess (v 0, v 1, v 2)
  | n + 1, v, m =>
      let i := pickMinMargin m
      .askBit (coordQuery3 i) fun b =>
        sevenReadSubstrategy n
          (fun j => if j = i ∧ m i = 0 then b else v j)
          (fun j => if j = i then nextCoordMargin (b != v i) (m i) else m j)

/-- The 7-read coordinate-only adaptive witness (`3` initial coordinate reads followed by `4` minimum-margin
    adaptive tie-breaking reads). -/
def sevenReadWitness : AdaptiveTree3 7 :=
  .askBit (coordQuery3 0) fun a =>
    .askBit (coordQuery3 1) fun b =>
      .askBit (coordQuery3 2) fun c =>
        sevenReadSubstrategy 4 (fun i => coordQuery3 i (a, b, c)) (fun _ => 1)

private theorem tree_win_leaves_sum :
    ∀ {n : ℕ} (T : AdaptiveTree3 n),
      (∑ x : Word3, ((winFlipCounts x T).length : ℚ)) = (2 : ℚ) ^ n
  | 0, .guess y => by
      simp [winFlipCounts, apply_ite List.length]
  | n + 1, .askBit q next => by
      have hlen : ∀ x : Word3,
          ((winFlipCounts x (.askBit q next)).length : ℚ) =
            ((winFlipCounts x (next false)).length : ℚ) +
            ((winFlipCounts x (next true)).length : ℚ) := by
        intro x
        simp only [winFlipCounts, List.length_append, List.length_map]
        cases q x
        · simp
        · simp [add_comm]
      simp only [hlen, Finset.sum_add_distrib, tree_win_leaves_sum (next false),
        tree_win_leaves_sum (next true), pow_succ]
      ring

private theorem list_mul_sum_q (c : ℚ) (l : List ℚ) :
    c * l.sum = (l.map (fun z => c * z)).sum := by
  induction l with
  | nil => simp
  | cons a rest ih => simp [mul_add, ih]

private theorem tree_success_cap7 (p : ℚ) (hp0 : 0 ≤ p) (hphalf : p ≤ 1 / 2)
    (T : AdaptiveTree3 7) (x : Word3) :
    treeSuccessQ p T x ≤
      p ^ 2 * (1 - p) ^ 5 * ((winFlipCounts x T).length : ℚ) +
      ((1 - p) ^ 7 - p ^ 2 * (1 - p) ^ 5) +
      (7 : ℚ) * (p * (1 - p) ^ 6 - p ^ 2 * (1 - p) ^ 5) := by
  have hq0 : 0 ≤ 1 - p := by linarith
  have hpq : p ≤ 1 - p := by linarith
  have htriv : ∀ {m : ℕ} (S : AdaptiveTree3 m),
      treeSuccessQ p S x ≤ (1 - p) ^ m * ((winFlipCounts x S).length : ℚ) := by
    intro m S
    induction S with
    | guess y =>
      by_cases hxy : x = y <;> simp [treeSuccessQ, winFlipCounts, hxy]
    | @askBit k q next ih =>
      dsimp [treeSuccessQ]
      have hlen : ((winFlipCounts x (.askBit q next)).length : ℚ) =
          ((winFlipCounts x (next (q x))).length : ℚ) +
          ((winFlipCounts x (next (!q x))).length : ℚ) := by
        simp [winFlipCounts]
      have h1 := mul_le_mul_of_nonneg_left (ih (q x)) hq0
      have h2 := mul_le_mul_of_nonneg_left (ih (!q x)) hp0
      have h2' : p * ((1 - p) ^ k * ((winFlipCounts x (next (!q x))).length : ℚ)) ≤
          (1 - p) * ((1 - p) ^ k * ((winFlipCounts x (next (!q x))).length : ℚ)) := by
        apply mul_le_mul_of_nonneg_right hpq
        exact mul_nonneg (pow_nonneg hq0 k) (Nat.cast_nonneg _)
      rw [hlen, pow_succ]
      linarith
  have hdual : ∀ {m : ℕ} (S : AdaptiveTree3 m),
      (1 - p) * treeSuccessQ p S x ≤
        p * (1 - p) ^ m * ((winFlipCounts x S).length : ℚ) + ((1 - p) ^ (m + 1) - p * (1 - p) ^ m) ∧
      (1 - p) ^ 2 * treeSuccessQ p S x ≤
        p ^ 2 * (1 - p) ^ m * ((winFlipCounts x S).length : ℚ) +
        ((1 - p) ^ (m + 2) - p ^ 2 * (1 - p) ^ m) +
        (m : ℚ) * (p * (1 - p) ^ (m + 1) - p ^ 2 * (1 - p) ^ m) := by
    intro m S
    induction S with
    | guess y =>
      by_cases hxy : x = y
      · simp only [treeSuccessQ, winFlipCounts, hxy, ↓reduceIte, List.length_singleton,
          Nat.cast_one, Nat.cast_zero]
        constructor <;> exact le_of_eq (by ring)
      · simp only [treeSuccessQ, winFlipCounts, hxy, ↓reduceIte, List.length_nil,
          Nat.cast_zero]
        constructor
        · norm_num; linarith
        · norm_num; nlinarith
    | @askBit k q next ih =>
      have hlen : ((winFlipCounts x (.askBit q next)).length : ℚ) =
          ((winFlipCounts x (next (q x))).length : ℚ) +
          ((winFlipCounts x (next (!q x))).length : ℚ) := by
        simp [winFlipCounts]
      dsimp [treeSuccessQ]
      constructor
      · have ha := mul_le_mul_of_nonneg_left (ih (q x)).1 hq0
        have hb := mul_le_mul_of_nonneg_left (htriv (next (!q x))) (mul_nonneg hp0 hq0)
        rw [hlen]
        have hid1 :
            (1 - p) * ((1 - p) * treeSuccessQ p (next (q x)) x + p * treeSuccessQ p (next (!q x)) x) =
              (1 - p) * ((1 - p) * treeSuccessQ p (next (q x)) x) +
              (p * (1 - p)) * treeSuccessQ p (next (!q x)) x := by ring
        have hid2 :
            (1 - p) * (p * (1 - p) ^ k * ((winFlipCounts x (next (q x))).length : ℚ) +
                ((1 - p) ^ (k + 1) - p * (1 - p) ^ k)) +
              p * (1 - p) * ((1 - p) ^ k * ((winFlipCounts x (next (!q x))).length : ℚ)) =
              p * (1 - p) ^ (k + 1) *
                (((winFlipCounts x (next (q x))).length : ℚ) +
                 ((winFlipCounts x (next (!q x))).length : ℚ)) +
              ((1 - p) ^ (k + 1 + 1) - p * (1 - p) ^ (k + 1)) := by
          simp only [pow_succ]
          ring
        linarith
      · have ha := mul_le_mul_of_nonneg_left (ih (q x)).2 hq0
        have hb := mul_le_mul_of_nonneg_left (ih (!q x)).1 (mul_nonneg hp0 hq0)
        rw [hlen, Nat.cast_add, Nat.cast_one]
        have hid1 :
            (1 - p) ^ 2 * ((1 - p) * treeSuccessQ p (next (q x)) x + p * treeSuccessQ p (next (!q x)) x) =
              (1 - p) * ((1 - p) ^ 2 * treeSuccessQ p (next (q x)) x) +
              (p * (1 - p)) * ((1 - p) * treeSuccessQ p (next (!q x)) x) := by ring
        have hid2 :
            (1 - p) * (p ^ 2 * (1 - p) ^ k * ((winFlipCounts x (next (q x))).length : ℚ) +
                ((1 - p) ^ (k + 2) - p ^ 2 * (1 - p) ^ k) +
                (k : ℚ) * (p * (1 - p) ^ (k + 1) - p ^ 2 * (1 - p) ^ k)) +
              (p * (1 - p)) * (p * (1 - p) ^ k * ((winFlipCounts x (next (!q x))).length : ℚ) +
                ((1 - p) ^ (k + 1) - p * (1 - p) ^ k)) =
              p ^ 2 * (1 - p) ^ (k + 1) *
                (((winFlipCounts x (next (q x))).length : ℚ) +
                 ((winFlipCounts x (next (!q x))).length : ℚ)) +
              ((1 - p) ^ (k + 1 + 2) - p ^ 2 * (1 - p) ^ (k + 1)) +
              ((k : ℚ) + 1) * (p * (1 - p) ^ (k + 1 + 1) - p ^ 2 * (1 - p) ^ (k + 1)) := by
          simp only [pow_succ]
          ring
        linarith
  have hq2_pos : 0 < (1 - p) ^ 2 := by
    have : 0 < 1 - p := by linarith
    positivity
  have hd7 := (hdual T).2
  have hfactor :
      p ^ 2 * (1 - p) ^ 7 * ((winFlipCounts x T).length : ℚ) +
        ((1 - p) ^ (7 + 2) - p ^ 2 * (1 - p) ^ 7) +
        ((7 : ℕ) : ℚ) * (p * (1 - p) ^ (7 + 1) - p ^ 2 * (1 - p) ^ 7) =
      (1 - p) ^ 2 *
        (p ^ 2 * (1 - p) ^ 5 * ((winFlipCounts x T).length : ℚ) +
         ((1 - p) ^ 7 - p ^ 2 * (1 - p) ^ 5) +
         (7 : ℚ) * (p * (1 - p) ^ 6 - p ^ 2 * (1 - p) ^ 5)) := by
    push_cast
    ring
  rw [hfactor] at hd7
  exact le_of_mul_le_mul_left hd7 hq2_pos

private theorem tree_success_eq_from_flip_counts (p : ℚ) :
    ∀ {n : ℕ} (T : AdaptiveTree3 n) (x : Word3),
      treeSuccessQ p T x =
        ((winFlipCounts x T).map (fun k => p ^ k * (1 - p) ^ (n - k))).sum := by
  -- Note: every k ∈ winFlipCounts x T satisfies k ≤ n! Let's prove k ≤ n alongside the sum identity.
  have hmem_le : ∀ {n : ℕ} (T : AdaptiveTree3 n) (x : Word3) (k : ℕ),
      k ∈ winFlipCounts x T → k ≤ n := by
    intro n T x
    induction T with
    | guess y =>
      intro k hk
      by_cases hxy : x = y <;> simp [winFlipCounts, hxy] at hk
      omega
    | @askBit m q next ih =>
      intro k hk
      simp only [winFlipCounts, List.mem_append, List.mem_map] at hk
      rcases hk with hk1 | ⟨j, hj, rfl⟩
      · exact Nat.le_succ_of_le (ih (q x) k hk1)
      · exact Nat.succ_le_succ (ih (!q x) j hj)
  intro n T x
  induction T with
  | guess y =>
    by_cases hxy : x = y <;> simp [treeSuccessQ, winFlipCounts, hxy]
  | @askBit m q next ih =>
    simp only [treeSuccessQ, winFlipCounts, List.map_append, List.sum_append, List.map_map,
      ih (q x), ih (!q x)]
    congr 1
    · rw [list_mul_sum_q, List.map_map]
      congr 1
      apply List.map_congr_left
      intro k hk
      have hkle : k ≤ m := hmem_le (next (q x)) x k hk
      have hsub : m + 1 - k = (m - k) + 1 := by omega
      rw [Function.comp_apply, hsub, pow_succ]
      ring
    · rw [list_mul_sum_q, List.map_map]
      congr 1
      apply List.map_congr_left
      intro k _hk
      have hsub : m + 1 - (k + 1) = m - k := by omega
      rw [Function.comp_apply, Function.comp_apply, hsub, pow_succ]
      ring

set_option maxHeartbeats 4000000 in
private theorem sevenReadWitness_histogram (x : Word3) :
    winFlipCounts x sevenReadWitness = [0, 1, 1, 1, 2, 1, 2, 2, 2, 1, 1, 2, 1, 2, 2, 2] := by
  rcases x with ⟨a, b, c⟩
  cases a <;> cases b <;> cases c <;> decide

/-- **Theorem 4 — `SevenRead` Rational Adaptive 7-Flip BSC Minimax & Parity Zero-Gain Irreducibility**:
    1. `sevenReadWitness` uses exclusively coordinate probes (`treeUsesMenu isCoordMenu sevenReadWitness`).
    2. For every `p : ℚ` and every hidden word `x : Word3`,
       `treeSuccessQ p sevenReadWitness x = sevenReadOptimumQ p`.
    3. For every `0 ≤ p ≤ 1 / 2` and **every** depth-7 adaptive Boolean decision tree `T : AdaptiveTree3 7`
       (including trees using `x₁ ⊕ x₂` or arbitrary non-coordinate predicates),
       `∑ x : Word3, treeSuccessQ p T x ≤ 8 * sevenReadOptimumQ p`, and consequently
       `min_{x} treeSuccessQ p T x ≤ sevenReadOptimumQ p` (`∃ x, treeSuccessQ p T x ≤ sevenReadOptimumQ p`).
    4. Therefore adding support-2 parity `x₁ ⊕ x₂` (`isParityEnlargedMenu`) or arbitrary Boolean queries
       yields strictly zero improvement in worst-case (minimax) or average decoding accuracy. -/
theorem seven_read_rational_noisy_bsc_minimax_and_parity_zero_gain_irreducibility :
    treeUsesMenu isCoordMenu sevenReadWitness ∧
    (∀ (p : ℚ) (x : Word3), treeSuccessQ p sevenReadWitness x = sevenReadOptimumQ p) ∧
    (∀ (p : ℚ), 0 ≤ p → p ≤ 1 / 2 → ∀ T : AdaptiveTree3 7,
      (∑ x : Word3, treeSuccessQ p T x) ≤ 8 * sevenReadOptimumQ p ∧
      ∃ x : Word3, treeSuccessQ p T x ≤ sevenReadOptimumQ p) ∧
    (∀ (p : ℚ), 0 ≤ p → p ≤ 1 / 2 → ∀ T : AdaptiveTree3 7,
      treeUsesMenu isParityEnlargedMenu T →
      ∃ x : Word3, treeSuccessQ p T x ≤ treeSuccessQ p sevenReadWitness x) := by
  have huses : treeUsesMenu isCoordMenu sevenReadWitness := by
    have hsub : ∀ (n : ℕ) (v : Fin 3 → Bool) (m : Fin 3 → ℕ),
        treeUsesMenu isCoordMenu (sevenReadSubstrategy n v m) := by
      intro n
      induction n with
      | zero => intro _ _; exact True.intro
      | succ k ih =>
        intro v m
        exact ⟨⟨pickMinMargin m, rfl⟩, fun b => ih _ _⟩
    exact ⟨⟨0, rfl⟩, fun a => ⟨⟨1, rfl⟩, fun b => ⟨⟨2, rfl⟩, fun c => hsub 4 _ _⟩⟩⟩
  have hattains : ∀ (p : ℚ) (x : Word3), treeSuccessQ p sevenReadWitness x = sevenReadOptimumQ p := by
    intro p x
    rw [tree_success_eq_from_flip_counts p sevenReadWitness x, sevenReadWitness_histogram x]
    dsimp [sevenReadOptimumQ]
    norm_num
    ring
  have hupper : ∀ (p : ℚ), 0 ≤ p → p ≤ 1 / 2 → ∀ T : AdaptiveTree3 7,
      (∑ x : Word3, treeSuccessQ p T x) ≤ 8 * sevenReadOptimumQ p ∧
      ∃ x : Word3, treeSuccessQ p T x ≤ sevenReadOptimumQ p := by
    intro p hp0 hphalf T
    have hsum_le :
        (∑ x : Word3, treeSuccessQ p T x) ≤
          ∑ x : Word3,
            (p ^ 2 * (1 - p) ^ 5 * ((winFlipCounts x T).length : ℚ) +
             ((1 - p) ^ 7 - p ^ 2 * (1 - p) ^ 5) +
             (7 : ℚ) * (p * (1 - p) ^ 6 - p ^ 2 * (1 - p) ^ 5)) := by
      apply Finset.sum_le_sum
      intro x _
      exact tree_success_cap7 p hp0 hphalf T x
    have hcard : Fintype.card Word3 = 8 := by decide
    have hrhs :
        (∑ x : Word3,
            (p ^ 2 * (1 - p) ^ 5 * ((winFlipCounts x T).length : ℚ) +
             ((1 - p) ^ 7 - p ^ 2 * (1 - p) ^ 5) +
             (7 : ℚ) * (p * (1 - p) ^ 6 - p ^ 2 * (1 - p) ^ 5))) =
          8 * sevenReadOptimumQ p := by
      simp only [Finset.sum_add_distrib, ← Finset.mul_sum, tree_win_leaves_sum T,
        Finset.sum_const, Finset.card_univ, hcard, nsmul_eq_mul]
      dsimp [sevenReadOptimumQ]
      norm_num
      ring
    have htot : (∑ x : Word3, treeSuccessQ p T x) ≤ 8 * sevenReadOptimumQ p :=
      hsum_le.trans (le_of_eq hrhs)
    refine ⟨htot, ?_⟩
    by_contra hno
    have hno' : ∀ x : Word3, sevenReadOptimumQ p < treeSuccessQ p T x := by
      intro x
      by_contra hx
      exact hno ⟨x, not_lt.mp hx⟩
    have hgt : 8 * sevenReadOptimumQ p < ∑ x : Word3, treeSuccessQ p T x := by
      have hconst : (∑ _x : Word3, sevenReadOptimumQ p) < ∑ x : Word3, treeSuccessQ p T x := by
        apply Finset.sum_lt_sum_of_nonempty Finset.univ_nonempty
        intro x _
        exact hno' x
      simpa [Finset.sum_const, Finset.card_univ, hcard, nsmul_eq_mul] using hconst
    linarith
  refine ⟨huses, hattains, hupper, ?_⟩
  intro p hp0 hphalf T _
  obtain ⟨x, hx⟩ := (hupper p hp0 hphalf T).2
  exact ⟨x, hx.trans (le_of_eq (hattains p x).symm)⟩

/-! ## Section 5: Opposite-Pair Collision-Impurity Floor & Exact-Cover Cone Defect Equivalence -/

/-- Ordered opposite-answer colliding pairs `(x₁, x₂)` (`R x₁ = R x₂ ∧ Q x₁ ≠ Q x₂`). -/
def oppositeCollidingPairs {X O α : Type*} [Fintype X] [DecidableEq O] [DecidableEq α]
    (R : X → O) (Q : X → α) : Finset (X × X) :=
  Finset.univ.filter (fun p : X × X => R p.1 = R p.2 ∧ Q p.1 ≠ Q p.2)

/-- Uniform deterministic cross-moment collision impurity across a finite sample space `X`:
    `∑_{o} (|S_o| / |X|) * (1 - ∑_{a} (|S_{o,a}| / |S_o|)²) = ∑_{o : |S_o| > 0} (|S_o|² - ∑_a |S_{o,a}|²) / (|X| · |S_o|)`. -/
def uniformPanelImpurity {X O α : Type*} [Fintype X] [Fintype O] [Fintype α]
    [DecidableEq O] [DecidableEq α] (R : X → O) (Q : X → α) : ℚ :=
  let N : ℚ := (Fintype.card X : ℚ)
  ∑ o : O,
    let ko : ℕ := (Finset.univ.filter (fun x : X => R x = o)).card
    if ko = 0 then 0
    else
      ((Finset.univ.filter (fun p : X × X => R p.1 = o ∧ R p.2 = o ∧ Q p.1 ≠ Q p.2)).card : ℚ) /
        (N * (ko : ℚ))

/-- Diagonal trace-1 Gram state `diag((1 + y)/2, (1 - y)/2)` (`blochSq = y²`) and its cone remainder
    `gramRemainder (endpointStateGram y) (1 - x)` (`4 * gramDet = x² - y²`). -/
def endpointStateGram (y : ℚ) : ObeliskGramTerms.Gram2 ℚ :=
  ⟨(1 + y) / 2, 0, 0, (1 - y) / 2⟩

def endpointConeRemainder (x y : ℚ) : ObeliskGramTerms.Gram2 ℚ :=
  ObeliskGramTerms.gramRemainder (endpointStateGram y) (1 - x)

/-- Exact cover of a 3-uniform hypergraph `H : X → X → X → Prop`: every hyperedge contains one `true`. -/
def isExact3Cover {X : Type*} (H : X → X → X → Prop) (C : X → Bool) : Prop :=
  ∀ i j k : X, H i j k →
    ((C i = true ∧ C j = false ∧ C k = false) ∨
     (C i = false ∧ C j = true ∧ C k = false) ∨
     (C i = false ∧ C j = false ∧ C k = true))

/-- **Theorem 5 — Opposite-Pair Impurity Floor & Exact-Cover Positive-Determinant Cone Defect Law**:
    1. On any finite non-empty space `X` (`|X| = N`), `uniformPanelImpurity R Q ≥ m_opp / N^2` where
       `m_opp = (oppositeCollidingPairs R Q).card`, and `uniformPanelImpurity R Q = 0 ↔ m_opp = 0 ↔`
       fiber constancy (`∀ x₁ x₂, R x₁ = R x₂ → Q x₁ = Q x₂`).
    2. For all `0 < a < b ≤ 1` and `(x, y) ∈ {a, b} × {a, b}`,
       `4 * gramDet (endpointConeRemainder x y) = x² - y²`, so strict cone-interior positivity
       `0 < gramDet (endpointConeRemainder x y)` holds **iff** `x = b ∧ y = a`, with positive part
       `max (4 * gramDet (endpointConeRemainder x y)) 0 = if x = b ∧ y = a then b² - a² else 0`.
    3. Given any two exact covers `R, V` of a 3-uniform hypergraph `H`, mapping
       `f i = (if R i then b else a, if V i then a else b)` satisfies
       `ObeliskEndpointQuantum.matchesMargins a b` on every hyperedge of `H`, and
       `0 < gramDet (endpointConeRemainder (f i).1 (f i).2)` holds **iff** `R i = true ∧ V i = true`. -/
theorem opposite_pair_impurity_floor_and_exact_cover_cone_defect_iff :
    (∀ {X O α : Type*} [Fintype X] [Nonempty X] [DecidableEq X] [Fintype O] [Fintype α]
      [DecidableEq O] [DecidableEq α] (R : X → O) (Q : X → α),
      let N : ℚ := (Fintype.card X : ℚ)
      let m_opp : ℕ := (oppositeCollidingPairs R Q).card
      (m_opp : ℚ) / (N * N) ≤ uniformPanelImpurity R Q ∧
      (uniformPanelImpurity R Q = 0 ↔ ∀ x1 x2 : X, R x1 = R x2 → Q x1 = Q x2)) ∧
    (∀ (a b x y : ℚ), 0 < a → a < b → b ≤ 1 →
      (x = a ∨ x = b) → (y = a ∨ y = b) →
      4 * ObeliskGramTerms.gramDet (endpointConeRemainder x y) = x * x - y * y ∧
      (0 < ObeliskGramTerms.gramDet (endpointConeRemainder x y) ↔ (x = b ∧ y = a)) ∧
      max (4 * ObeliskGramTerms.gramDet (endpointConeRemainder x y)) 0 =
        (if x = b ∧ y = a then b * b - a * a else 0)) ∧
    (∀ {X : Type*} (H : X → X → X → Prop) (R V : X → Bool) (a b : ℚ),
      0 < a → a < b → b ≤ 1 →
      isExact3Cover H R → isExact3Cover H V →
      let f : X → ℚ × ℚ := fun i => (if R i then b else a, if V i then a else b)
      (∀ i j k : X, H i j k → ObeliskEndpointQuantum.matchesMargins a b (f i) (f j) (f k)) ∧
      (∀ i : X,
        0 < ObeliskGramTerms.gramDet (endpointConeRemainder (f i).1 (f i).2) ↔
          (R i = true ∧ V i = true))) := by
  refine ⟨?_, ?_, ?_⟩
  · intro X O α _ _ _ _ _ _ _ R Q N m_opp
    have hN_pos : (0 : ℚ) < N := by
      dsimp [N]
      exact Nat.cast_pos.mpr Fintype.card_pos
    have hpart :
        m_opp =
          ∑ o : O,
            (Finset.univ.filter (fun p : X × X => R p.1 = o ∧ R p.2 = o ∧ Q p.1 ≠ Q p.2)).card := by
      dsimp [m_opp, oppositeCollidingPairs]
      rw [← Finset.card_biUnion]
      · congr 1
        ext ⟨x1, x2⟩
        simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_biUnion]
        constructor
        · rintro ⟨hr, hq⟩
          exact ⟨R x1, rfl, hr.symm, hq⟩
        · rintro ⟨o, rfl, hr2, hq⟩
          exact ⟨hr2.symm, hq⟩
      · intro o1 _ o2 _ ho12
        simp only [Function.onFun]
        rw [Finset.disjoint_left]
        intro p hp1 hp2
        simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hp1 hp2
        exact ho12 (hp1.1.symm.trans hp2.1)
    have hle : (m_opp : ℚ) / (N * N) ≤ uniformPanelImpurity R Q := by
      rw [hpart]
      push_cast
      rw [Finset.sum_div]
      dsimp [uniformPanelImpurity]
      apply Finset.sum_le_sum
      intro o _
      set ko : ℕ := (Finset.univ.filter (fun x : X => R x = o)).card
      set mo : ℕ := (Finset.univ.filter (fun p : X × X => R p.1 = o ∧ R p.2 = o ∧ Q p.1 ≠ Q p.2)).card
      by_cases hko : ko = 0
      · have hmo0 : mo = 0 := by
          have hko_emp : Finset.univ.filter (fun x : X => R x = o) = ∅ :=
            Finset.card_eq_zero.mp hko
          rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
          rintro ⟨x1, _x2⟩ _ ⟨h1, _, _⟩
          have hx1 : x1 ∈ Finset.univ.filter (fun x : X => R x = o) := by simp [h1]
          rw [hko_emp] at hx1
          exact absurd hx1 (by simp)
        simp [hko, hmo0]
      · simp only [hko, ↓reduceIte]
        have hko_pos : (0 : ℚ) < (ko : ℚ) := Nat.cast_pos.mpr (Nat.pos_of_ne_zero hko)
        have hko_le : (ko : ℚ) ≤ N := by
          dsimp [N, ko]
          exact Nat.cast_le.mpr (Finset.card_le_univ _)
        apply div_le_div_of_nonneg_left (Nat.cast_nonneg mo) (mul_pos hN_pos hko_pos)
        exact mul_le_mul_of_nonneg_left hko_le (le_of_lt hN_pos)
    refine ⟨hle, ?_⟩
    constructor
    · intro himp x1 x2 hrx
      by_contra hqne
      have hp_mem : (x1, x2) ∈ oppositeCollidingPairs R Q := by
        simp [oppositeCollidingPairs, hrx, hqne]
      have hm_pos : 0 < m_opp := Finset.card_pos.mpr ⟨(x1, x2), hp_mem⟩
      have hfloor_pos : (0 : ℚ) < (m_opp : ℚ) / (N * N) := by
        exact div_pos (Nat.cast_pos.mpr hm_pos) (mul_pos hN_pos hN_pos)
      linarith
    · intro hconst
      dsimp [uniformPanelImpurity]
      apply Finset.sum_eq_zero
      intro o _
      split_ifs with hko
      · rfl
      · have hmo0 :
            (Finset.univ.filter (fun p : X × X => R p.1 = o ∧ R p.2 = o ∧ Q p.1 ≠ Q p.2)).card = 0 := by
          rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
          rintro ⟨x1, x2⟩ _ ⟨h1, h2, hne⟩
          exact hne (hconst x1 x2 (h1.trans h2.symm))
        simp [hmo0]
  · intro a b x y ha hab _hb hx hy
    have hdet : 4 * ObeliskGramTerms.gramDet (endpointConeRemainder x y) = x * x - y * y := by
      dsimp [endpointConeRemainder, endpointStateGram, ObeliskGramTerms.gramRemainder,
        ObeliskGramTerms.gramDet]
      ring
    have hsq_lt : a * a < b * b := by nlinarith
    have hab_ne : a ≠ b := ne_of_lt hab
    have hba_ne : b ≠ a := Ne.symm hab_ne
    refine ⟨hdet, ?_, ?_⟩
    · constructor
      · intro hpos
        have h4 : 0 < x * x - y * y := by linarith
        rcases hx with hxa | hxb <;> rcases hy with hya | hyb
        · rw [hxa, hya] at h4; exfalso; linarith
        · rw [hxa, hyb] at h4; exfalso; linarith
        · exact ⟨hxb, hya⟩
        · rw [hxb, hyb] at h4; exfalso; linarith
      · rintro ⟨hxb, hya⟩
        rw [hxb, hya] at hdet ⊢
        linarith
    · rw [hdet]
      rcases hx with hxa | hxb <;> rcases hy with hya | hyb
      · rw [hxa, hya]; simp [hab_ne]
      · rw [hxa, hyb]; simp [hab_ne]; linarith
      · rw [hxb, hya]; simp; linarith
      · rw [hxb, hyb]; simp [hba_ne]
  · intro X H R V a b ha hab _hb hR hV f
    have hdet_f : ∀ i : X,
        4 * ObeliskGramTerms.gramDet (endpointConeRemainder (f i).1 (f i).2) =
          (f i).1 * (f i).1 - (f i).2 * (f i).2 := by
      intro i
      dsimp [endpointConeRemainder, endpointStateGram, ObeliskGramTerms.gramRemainder,
        ObeliskGramTerms.gramDet]
      ring
    have hsq_lt : a * a < b * b := by nlinarith
    refine ⟨?_, ?_⟩
    · intro i j k hijk
      have hr := hR i j k hijk
      have hv := hV i j k hijk
      dsimp [ObeliskEndpointQuantum.matchesMargins, ObeliskEndpointQuantum.once3, f]
      rcases hr with ⟨ri, rj, rk⟩ | ⟨ri, rj, rk⟩ | ⟨ri, rj, rk⟩ <;>
        rcases hv with ⟨vi, vj, vk⟩ | ⟨vi, vj, vk⟩ | ⟨vi, vj, vk⟩ <;>
        simp [ri, rj, rk, vi, vj, vk]
    · intro i
      have hd := hdet_f i
      dsimp [f] at hd ⊢
      cases hri : R i <;> cases hvi : V i <;> simp [hri, hvi] at hd ⊢ <;> linarith

#print axioms finster_causal_commutator_impurity_and_harmonic_quadruple_unification
#print axioms parabolic_shared_port_unbounded_memory_vs_flat_and_elliptic_dichotomy
#print axioms conflict_antichain_continuation_iff_and_exponential_cut_irreducibility
#print axioms seven_read_rational_noisy_bsc_minimax_and_parity_zero_gain_irreducibility
#print axioms opposite_pair_impurity_floor_and_exact_cover_cone_defect_iff

end Lane3.ObeliskFoundationalUnification
