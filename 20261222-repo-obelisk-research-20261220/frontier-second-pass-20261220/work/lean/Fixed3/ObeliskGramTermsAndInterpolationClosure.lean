import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic
import ObeliskArenaESSAndFoldClosure

set_option autoImplicit false

namespace Lane3.ObeliskGramTerms

/-!
# Breakthrough 13 (Wave 9): Gaussian-Rational 2×2 Gram Cone Strata & Born Bounds (`core_gram`), Recursive Otherness Bilinear Duality & Pauli Crossing (`core_terms`), Moving-Anchor Projective Interpolation vs `PGL₂` Rigidity (`core_interpolation`), Cosine Sign-Retained Turn (`core_turn`), & Replicator Gauge/RPS Uniqueness (`science_replicator`)

Kernelizes five Wave-9 theorems uncovered by forcibly driving `obelisk-local`'s `core_gram`,
`core_terms`, and `core_interpolation` (`encodings.py`), `core_turn` (`source_adapters.py:turn`),
and `science_replicator` (`science.py:replicator`) alongside `obelisk-core` Steps 55–59:

1. **Gaussian-Rational 2×2 Gram Cone Strata, Pauli Transport, & Born Effect Bounds
   (`gaussian_gram_cone_strata_pauli_transport_and_effect_bounds`):**
   - Single-column 4-vector Gram construction satisfies Lagrange rank-1 purity `gramDet (colGram u v x y) = 0`
     and `isGramPSD`, with exact 2-column Schur/Cholesky reconstruction when `G.a ≠ 0`.
   - Signed Pauli transport (`I, X, Z, J, Y`) preserves `gramTrace`, `gramDet`, and `blochSq`.
   - Every trace-1 state `G` and invariant share `h` satisfies the exact Obelisk cone-remainder law
     `4 * gramDet (gramRemainder G h) = (1 - h)^2 - blochSq G`, partitioning states into the four
     strata `apex`, `interior`, `boundary`, and `exterior`, with exact Born bounds `0 ≤ effectRead G E ≤ 1`
     whenever `0 ≼ E ≼ I₂`.
2. **Recursive Otherness Bilinear Duality, `K₃` Parity Annihilation, & Multi-Cell Pauli Crossing
   (`recursive_otherness_bilinear_symmetry_k3_null_and_pauli_crossing`):**
   - Structural induction on `OtherTerm n` proves `termProfile M t = matVecF2 M (termMask t)`,
     symmetric zero-diagonal probe duality `termRead M t p = termRead M p t`, self-orthogonality
     `termRead M t t = 0`, `K₃` 3-way parity annihilation (`mask = ![1, 1, 1]` reads `0` against
     all terms), and multi-cell Pauli commutator phase doubling `2 * (⟨z₁, x₂⟩ + ⟨z₂, x₁⟩) ∈ ZMod 4`.
3. **Projective Moving-Anchor Exchange Interpolation vs `PGL₂` 3-Point Rigidity
   (`projective_moving_anchor_exchange_interpolation_vs_pgl2_rigidity`):**
   - Any `2 × 2` matrix over a field fixing `(1, 0)`, `(0, 1)`, and `(1, 1)` projectively is scalar,
     and no `2 × 2` rational matrix maps `[0, 1, 2, 3] ↦ [1, 2, 5, 10]`.
   - By contrast, `movingGate (1, 0) (b₀, 1)` bifurcates `(1, 0) ↦ (b₀, 1)` from finite slopes
     `(s, 1) ↦ (2 s - b₀, 1)`, and the compiled 3-gate `core_interpolation` program maps
     `[0, 1, ∞, 1/2] ↦ [1, 2, -1, 4/3]`.
4. **Delayed Cosine Illumination Reflection Collision & 1-Bit Sign Recovery
   (`cosine_delayed_turn_reflection_collision_and_sign_recovery`):**
   - Sign-dropped prediction misses `1 + c c_τ + s s_τ` by exact residual `s s_τ` and collides `±s`,
     whereas 1-bit earlier-quadrant sign retention (`1 - s < 1 ↔ 0 < s`) reconstructs `signBit * |s| = s`
     with zero delayed readout error.
5. **Replicator Column-Shift Gauge Invariance, Nash-to-Rest Inclusion, & Zero-Sum RPS Uniqueness
   (`replicator_column_gauge_invariance_nash_rest_and_rps_uniqueness`):**
   - Column shifts `A_{i,j} - c_j` leave `replicatorField` identically invariant on the simplex;
     every Nash equilibrium is a replicator rest point (while pure vertices refute the converse);
     and on skew-symmetric Rock-Paper-Scissors, `(1/3, 1/3, 1/3)` is the unique interior rest point.
-/

/-! ## Section 1: Gaussian-Rational 2×2 Gram Cone Strata, Pauli Transport, & Born Bounds (`core_gram`) -/

/-- Hermitian `2 × 2` Gram record `[[a, b - i c], [b + i c, d]]` (`encodings.py:89–103`). -/
@[ext]
structure Gram2 (R : Type*) where
  a : R
  b : R
  c : R
  d : R
  deriving DecidableEq, Repr

/-- Rank-1 Gram record built from a 4-component rational column `(u, v, x, y)` (`(u + i v, x + i y)`). -/
def colGram {R : Type*} [CommRing R] (u v x y : R) : Gram2 R :=
  ⟨u ^ 2 + v ^ 2, u * x + v * y, u * y - v * x, x ^ 2 + y ^ 2⟩

/-- Scalar multiplication and addition on `Gram2 R`. -/
def gramScale {R : Type*} [Mul R] (w : R) (G : Gram2 R) : Gram2 R :=
  ⟨w * G.a, w * G.b, w * G.c, w * G.d⟩

def gramAdd {R : Type*} [Add R] (G₁ G₂ : Gram2 R) : Gram2 R :=
  ⟨G₁.a + G₂.a, G₁.b + G₂.b, G₁.c + G₂.c, G₁.d + G₂.d⟩

/-- Trace `a + d`, determinant `a d - b² - c²`, and squared Bloch length `(2b)² + (2c)² + (a - d)²`. -/
def gramTrace {R : Type*} [Add R] (G : Gram2 R) : R := G.a + G.d

def gramDet {R : Type*} [CommRing R] (G : Gram2 R) : R :=
  G.a * G.d - G.b ^ 2 - G.c ^ 2

def blochSq {R : Type*} [CommRing R] (G : Gram2 R) : R :=
  (2 * G.b) ^ 2 + (2 * G.c) ^ 2 + (G.a - G.d) ^ 2

/-- Positive semidefiniteness of a rational `2 × 2` Hermitian Gram record (`encodings.py:100–102`). -/
def isGramPSD (G : Gram2 ℚ) : Prop :=
  0 ≤ G.a ∧ 0 ≤ G.d ∧ G.b ^ 2 + G.c ^ 2 ≤ G.a * G.d

/-- Signed Pauli conjugation `(xBit, zBit)` on `Gram2 R` (`encodings.py:144–146`). -/
def pauliGramAct {R : Type*} [CommRing R] (xBit zBit : Bool) (G : Gram2 R) : Gram2 R :=
  ⟨if xBit then G.d else G.a,
   if zBit then -G.b else G.b,
   if xor xBit zBit then -G.c else G.c,
   if xBit then G.a else G.d⟩

/-- Invariant-share removal `ρ - (h / 2) I₂` (`encodings.py:149`). -/
def gramRemainder {R : Type*} [Field R] (G : Gram2 R) (h : R) : Gram2 R :=
  ⟨G.a - h / 2, G.b, G.c, G.d - h / 2⟩

/-- Born trace pairing `tr(G · E) = a u + 2 b v + 2 c w + d z` (`encodings.py:151`). -/
def effectRead {R : Type*} [CommRing R] (G E : Gram2 R) : R :=
  G.a * E.a + 2 * G.b * E.b + 2 * G.c * E.c + G.d * E.d

/-- Four Obelisk cone-remainder regions classified by `core_gram` (`encodings.py:163–167`). -/
inductive ConeRegion where
  | apex
  | interior
  | boundary
  | exterior
  deriving DecidableEq, Repr

/-- Exact decidable classifier matching `encodings.py:163–167`. -/
def classifyRegion (G : Gram2 ℚ) (h : ℚ) : ConeRegion :=
  let R := gramRemainder G h
  if R = ⟨0, 0, 0, 0⟩ then .apex
  else if ¬ (0 ≤ R.a ∧ 0 ≤ R.d ∧ R.b ^ 2 + R.c ^ 2 ≤ R.a * R.d) then .exterior
  else if gramDet R = 0 then .boundary
  else .interior

private lemma effectRead_nonneg_of_psd (G E : Gram2 ℚ) (hG : isGramPSD G) (hE : isGramPSD E) :
    0 ≤ effectRead G E := by
  rcases hG with ⟨hGa, hGd, hGdet⟩
  rcases hE with ⟨hEa, hEd, hEdet⟩
  by_cases hGa0 : G.a = 0
  · have hbc0 : G.b ^ 2 + G.c ^ 2 ≤ 0 := by simpa [hGa0] using hGdet
    have hb0 : G.b = 0 := by nlinarith [sq_nonneg G.b, sq_nonneg G.c]
    have hc0 : G.c = 0 := by nlinarith [sq_nonneg G.b, sq_nonneg G.c]
    unfold effectRead
    rw [hGa0, hb0, hc0]
    nlinarith
  · have hGa_pos : 0 < G.a := lt_of_le_of_ne hGa (Ne.symm hGa0)
    by_cases hEa0 : E.a = 0
    · have hEbc0 : E.b ^ 2 + E.c ^ 2 ≤ 0 := by simpa [hEa0] using hEdet
      have hEb0 : E.b = 0 := by nlinarith [sq_nonneg E.b, sq_nonneg E.c]
      have hEc0 : E.c = 0 := by nlinarith [sq_nonneg E.b, sq_nonneg E.c]
      unfold effectRead
      rw [hEa0, hEb0, hEc0]
      nlinarith
    · have hEa_pos : 0 < E.a := lt_of_le_of_ne hEa (Ne.symm hEa0)
      have hprod_pos : 0 < E.a * G.a := mul_pos hEa_pos hGa_pos
      have hstep1 :
          E.a * G.a ^ 2 + 2 * (G.b * E.b + G.c * E.c) * G.a + E.d * (G.b ^ 2 + G.c ^ 2) ≤
            G.a * effectRead G E := by
        unfold effectRead
        have hmul : E.d * (G.b ^ 2 + G.c ^ 2) ≤ E.d * (G.a * G.d) :=
          mul_le_mul_of_nonneg_left hGdet hEd
        linarith
      have hstep2 :
          0 ≤ E.a * (E.a * G.a ^ 2 + 2 * (G.b * E.b + G.c * E.c) * G.a +
                E.d * (G.b ^ 2 + G.c ^ 2)) := by
        have hid :
            E.a * (E.a * G.a ^ 2 + 2 * (G.b * E.b + G.c * E.c) * G.a +
                E.d * (G.b ^ 2 + G.c ^ 2)) =
              (E.a * G.a + G.b * E.b + G.c * E.c) ^ 2 +
              (G.b * E.c - G.c * E.b) ^ 2 +
              (E.a * E.d - (E.b ^ 2 + E.c ^ 2)) * (G.b ^ 2 + G.c ^ 2) := by ring
        rw [hid]
        have h1 : 0 ≤ (E.a * G.a + G.b * E.b + G.c * E.c) ^ 2 := sq_nonneg _
        have h2 : 0 ≤ (G.b * E.c - G.c * E.b) ^ 2 := sq_nonneg _
        have h3 : 0 ≤ (E.a * E.d - (E.b ^ 2 + E.c ^ 2)) * (G.b ^ 2 + G.c ^ 2) :=
          mul_nonneg (sub_nonneg.mpr hEdet) (add_nonneg (sq_nonneg G.b) (sq_nonneg G.c))
        linarith
      have hstep3 : 0 ≤ (E.a * G.a) * effectRead G E := by
        have hmul2 := mul_le_mul_of_nonneg_left hstep1 hEa
        linarith
      exact nonneg_of_mul_nonneg_right hstep3 hprod_pos

/-- **Wave-9 Theorem 1 (`core_gram` Cone Strata, Pauli Transport, & Born Bounds)**:
    1. Every 4-component rational column `(u, v, x, y)` yields a PSD rank-1 Gram record
       (`gramDet = 0`), and every `G` with `G.a ≠ 0` admits exact 2-column Schur/Cholesky
       factorization (`encodings.py:105–115`).
    2. Signed Pauli conjugation preserves `gramTrace`, `gramDet`, and `blochSq`.
    3. Every trace-1 state `G` satisfies `4 * gramDet (gramRemainder G h) = (1 - h)^2 - blochSq G`
       and `0 ≤ effectRead G E ≤ 1` for every effect `0 ≼ E ≼ I₂`, while `classifyRegion` certifies
       all four Obelisk cone strata (`apex`, `interior`, `boundary`, `exterior`). -/
theorem gaussian_gram_cone_strata_pauli_transport_and_effect_bounds :
    (∀ u v x y : ℚ, gramDet (colGram u v x y) = 0 ∧ isGramPSD (colGram u v x y)) ∧
    (∀ G : Gram2 ℚ, G.a ≠ 0 →
      gramAdd (gramScale (1 / G.a) (colGram G.a 0 G.b G.c))
              (gramScale (gramDet G / G.a) (colGram 0 0 1 0)) = G) ∧
    (∀ (xBit zBit : Bool) (G : Gram2 ℚ),
      gramTrace (pauliGramAct xBit zBit G) = gramTrace G ∧
      gramDet (pauliGramAct xBit zBit G) = gramDet G ∧
      blochSq (pauliGramAct xBit zBit G) = blochSq G) ∧
    (∀ (G : Gram2 ℚ) (h : ℚ), gramTrace G = 1 →
      4 * gramDet (gramRemainder G h) = (1 - h) ^ 2 - blochSq G) ∧
    (∀ (G E : Gram2 ℚ),
      isGramPSD G → gramTrace G = 1 →
      isGramPSD E → isGramPSD ⟨1 - E.a, -E.b, -E.c, 1 - E.d⟩ →
      0 ≤ effectRead G E ∧ effectRead G E ≤ 1) ∧
    (classifyRegion ⟨1 / 2, 0, 0, 1 / 2⟩ 1 = .apex ∧
     classifyRegion ⟨5 / 8, 0, 0, 3 / 8⟩ (1 / 2) = .interior ∧
     classifyRegion ⟨3 / 4, 0, 0, 1 / 4⟩ (1 / 2) = .boundary ∧
     classifyRegion ⟨1 / 2, -1 / 2, 0, 1 / 2⟩ (1 / 2) = .exterior) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro u v x y
    refine ⟨by unfold gramDet colGram; ring, ?_⟩
    refine ⟨by unfold colGram; positivity, by unfold colGram; positivity, ?_⟩
    unfold colGram
    exact le_of_eq (by ring)
  · intro G hGa
    ext <;> dsimp [gramAdd, gramScale, colGram, gramDet] <;> field_simp [hGa] <;> ring
  · intro xBit zBit G
    cases xBit <;> cases zBit <;>
      refine ⟨?_, ?_, ?_⟩ <;>
      dsimp [pauliGramAct, gramTrace, gramDet, blochSq] <;> ring
  · intro G h htr
    have hd : G.d = 1 - G.a := by unfold gramTrace at htr; linarith
    unfold gramDet gramRemainder blochSq
    dsimp
    rw [hd]
    ring
  · intro G E hG htr hE hEcomp
    refine ⟨effectRead_nonneg_of_psd G E hG hE, ?_⟩
    have hcomp_nn : 0 ≤ effectRead G ⟨1 - E.a, -E.b, -E.c, 1 - E.d⟩ :=
      effectRead_nonneg_of_psd G ⟨1 - E.a, -E.b, -E.c, 1 - E.d⟩ hG hEcomp
    have hsum : effectRead G E + effectRead G ⟨1 - E.a, -E.b, -E.c, 1 - E.d⟩ = gramTrace G := by
      unfold effectRead gramTrace
      ring
    linarith
  · norm_num [classifyRegion, gramRemainder, gramDet]

/-! ## Section 2: Recursive Otherness Bilinear Duality, `K₃` Nullity, & Pauli Crossing (`core_terms`) -/

/-- Recursive binary otherness DAG AST (`encodings.py:18–30`). -/
inductive OtherTerm (n : ℕ) where
  | atom (j : Fin n)
  | other (t₁ t₂ : OtherTerm n)
  deriving DecidableEq, Repr

/-- Linear `𝔽₂ⁿ` mask compiled from an `OtherTerm n`. -/
def termMask {n : ℕ} : OtherTerm n → (Fin n → ZMod 2)
  | .atom j => fun i => if i = j then 1 else 0
  | .other t₁ t₂ => fun i => termMask t₁ i + termMask t₂ i

/-- Recursive comparison profile compiled alongside `termMask` (`encodings.py:24,30`). -/
def termProfile {n : ℕ} (M : Fin n → Fin n → ZMod 2) : OtherTerm n → (Fin n → ZMod 2)
  | .atom j => fun i => M j i
  | .other t₁ t₂ => fun i => termProfile M t₁ i + termProfile M t₂ i

/-- Matrix-vector product `(Mᵀ v)_i = ∑_k M_{k, i} v_k` and dot product over `ZMod 2`. -/
def matVecF2 {n : ℕ} (M : Fin n → Fin n → ZMod 2) (v : Fin n → ZMod 2) : Fin n → ZMod 2 :=
  fun i => ∑ k : Fin n, M k i * v k

def dotF2 {n : ℕ} (u v : Fin n → ZMod 2) : ZMod 2 :=
  ∑ i : Fin n, u i * v i

/-- Bilinear probe reading `⟨termProfile M t, termMask p⟩` (`encodings.py:47`). -/
def termRead {n : ℕ} (M : Fin n → Fin n → ZMod 2) (t p : OtherTerm n) : ZMod 2 :=
  dotF2 (termProfile M t) (termMask p)

/-- Complete 3-agent comparison table `K₃` (`["011", "101", "110"]`). -/
def k3Comp : Fin 3 → Fin 3 → ZMod 2 :=
  fun i j => if i = j then 0 else 1

/-- Multi-cell signed Pauli word `(x, z, p) ∈ (𝔽₂ᵐ)² × (ℤ/4ℤ)` (`core.py:32,48`). -/
@[ext]
structure PauliWord (m : ℕ) where
  x : Fin m → ZMod 2
  z : Fin m → ZMod 2
  p : ZMod 4

/-- Canonical order-2 embedding `ZMod 2 → ZMod 4` (`0 ↦ 0`, `1 ↦ 2`). -/
def twoZMod4 (b : ZMod 2) : ZMod 4 :=
  if b = 0 then 0 else 2

/-- Multi-cell Pauli product `(x₁ + x₂, z₁ + z₂, p₁ + p₂ + 2 ⟨z₁, x₂⟩)` (`Obelisk.BinarySign`). -/
def pauliWordMul {m : ℕ} (w₁ w₂ : PauliWord m) : PauliWord m :=
  ⟨fun i => w₁.x i + w₂.x i,
   fun i => w₁.z i + w₂.z i,
   w₁.p + w₂.p + twoZMod4 (dotF2 w₁.z w₂.x)⟩

private lemma zmod2_add_self_w9 (x : ZMod 2) : x + x = 0 := by
  fin_cases x <;> decide

private lemma twoZMod4_add (a b : ZMod 2) : twoZMod4 (a + b) = twoZMod4 a + twoZMod4 b := by
  fin_cases a <;> fin_cases b <;> decide

private lemma twoZMod4_neg (a : ZMod 2) : -twoZMod4 a = twoZMod4 a := by
  fin_cases a <;> decide

private lemma termProfile_eq_matVecF2 {n : ℕ} (M : Fin n → Fin n → ZMod 2) (t : OtherTerm n) :
    termProfile M t = matVecF2 M (termMask t) := by
  induction t with
  | atom j =>
    funext i
    simp [termProfile, matVecF2, termMask]
  | other t₁ t₂ ih₁ ih₂ =>
    funext i
    dsimp [termProfile, matVecF2, termMask]
    have h₁ := congrFun ih₁ i
    have h₂ := congrFun ih₂ i
    dsimp [matVecF2] at h₁ h₂
    rw [h₁, h₂, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun k _ => ?_
    ring

private lemma quadFormF2_zero_of_symm_zero_diag {n : ℕ} (M : Fin n → Fin n → ZMod 2)
    (hSymm : ∀ i j : Fin n, M i j = M j i) (hDiag : ∀ i : Fin n, M i i = 0) :
    ∀ v : Fin n → ZMod 2, ∑ i : Fin n, ∑ k : Fin n, M k i * v k * v i = 0 := by
  induction n with
  | zero =>
    intro v
    simp
  | succ m ih =>
    intro v
    let M' : Fin m → Fin m → ZMod 2 := fun i j => M i.castSucc j.castSucc
    let v' : Fin m → ZMod 2 := fun i => v i.castSucc
    have hSymm' : ∀ i j : Fin m, M' i j = M' j i := fun i j => hSymm i.castSucc j.castSucc
    have hDiag' : ∀ i : Fin m, M' i i = 0 := fun i => hDiag i.castSucc
    rw [Fin.sum_univ_castSucc]
    have hsplit :
        (∑ i : Fin m, ∑ k : Fin (m + 1), M k i.castSucc * v k * v i.castSucc) =
          (∑ i : Fin m, ∑ k : Fin m, M' k i * v' k * v' i) +
          (∑ i : Fin m, M (Fin.last m) i.castSucc * v (Fin.last m) * v i.castSucc) := by
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      exact Fin.sum_univ_castSucc (fun k : Fin (m + 1) => M k i.castSucc * v k * v i.castSucc)
    rw [hsplit, ih M' hSymm' hDiag' v', zero_add]
    rw [Fin.sum_univ_castSucc, hDiag (Fin.last m), zero_mul, zero_mul, add_zero]
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_eq_zero fun i _ => ?_
    rw [hSymm (Fin.last m) i.castSucc]
    have hpair :
        M i.castSucc (Fin.last m) * v (Fin.last m) * v i.castSucc +
        M i.castSucc (Fin.last m) * v i.castSucc * v (Fin.last m) =
          (M i.castSucc (Fin.last m) * v i.castSucc * v (Fin.last m)) +
          (M i.castSucc (Fin.last m) * v i.castSucc * v (Fin.last m)) := by ring
    rw [hpair]
    exact zmod2_add_self_w9 _

/-- **Wave-9 Theorem 2 (`core_terms` Bilinear Duality, `K₃` Parity Nullity, & Pauli Crossing)**:
    1. `termProfile M t = matVecF2 M (termMask t)` for all recursive `OtherTerm n`.
    2. For every symmetric zero-diagonal `𝔽₂` comparison matrix `M`, `termRead M` is symmetric,
       XOR-bilinear, and vanishes on the diagonal (`termRead M t t = 0`).
    3. On `k3Comp` (`K₃`), the 3-way nested parity term `other (other (atom 0) (atom 1)) (atom 2)`
       has zero probe reading against **every** recursive term (`"00000"` in `core_terms`).
    4. Multi-cell signed Pauli multiplication satisfies the exact commutator phase identity
       `(w₁ · w₂).p - (w₂ · w₁).p = twoZMod4 (⟨z₁, x₂⟩ + ⟨z₂, x₁⟩)`. -/
theorem recursive_otherness_bilinear_symmetry_k3_null_and_pauli_crossing :
    (∀ {n : ℕ} (M : Fin n → Fin n → ZMod 2) (t : OtherTerm n),
      termProfile M t = matVecF2 M (termMask t)) ∧
    (∀ {n : ℕ} (M : Fin n → Fin n → ZMod 2),
      (∀ i j : Fin n, M i j = M j i) →
      (∀ i : Fin n, M i i = 0) →
      ∀ t t₁ t₂ p : OtherTerm n,
        termRead M t p = termRead M p t ∧
        termRead M t t = 0 ∧
        termRead M (.other t₁ t₂) p = termRead M t₁ p + termRead M t₂ p) ∧
    (∀ p : OtherTerm 3,
      termRead k3Comp (.other (.other (.atom 0) (.atom 1)) (.atom 2)) p = 0) ∧
    (∀ {m : ℕ} (w₁ w₂ : PauliWord m),
      (pauliWordMul w₁ w₂).p - (pauliWordMul w₂ w₁).p =
        twoZMod4 (dotF2 w₁.z w₂.x + dotF2 w₂.z w₁.x)) := by
  refine ⟨fun M t => termProfile_eq_matVecF2 M t, ?_, ?_, ?_⟩
  · intro n M hSymm hDiag t t₁ t₂ p
    refine ⟨?_, ?_, ?_⟩
    · unfold termRead dotF2
      rw [termProfile_eq_matVecF2 M t, termProfile_eq_matVecF2 M p]
      dsimp [matVecF2]
      calc ∑ i : Fin n, (∑ k : Fin n, M k i * termMask t k) * termMask p i
          = ∑ i : Fin n, ∑ k : Fin n, M k i * termMask t k * termMask p i := by
              refine Finset.sum_congr rfl fun i _ => Finset.sum_mul ..
        _ = ∑ k : Fin n, ∑ i : Fin n, M k i * termMask t k * termMask p i := Finset.sum_comm
        _ = ∑ k : Fin n, (∑ i : Fin n, M i k * termMask p i) * termMask t k := by
              refine Finset.sum_congr rfl fun k _ => ?_
              rw [Finset.sum_mul]
              refine Finset.sum_congr rfl fun i _ => ?_
              rw [hSymm k i]; ring
    · unfold termRead dotF2
      rw [termProfile_eq_matVecF2 M t]
      dsimp [matVecF2]
      have hexp :
          (∑ i : Fin n, (∑ k : Fin n, M k i * termMask t k) * termMask t i) =
            ∑ i : Fin n, ∑ k : Fin n, M k i * termMask t k * termMask t i :=
        Finset.sum_congr rfl fun i _ => Finset.sum_mul ..
      rw [hexp]
      exact quadFormF2_zero_of_symm_zero_diag M hSymm hDiag (termMask t)
    · unfold termRead dotF2
      rw [← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun i _ => ?_
      change (termProfile M t₁ i + termProfile M t₂ i) * termMask p i =
        termProfile M t₁ i * termMask p i + termProfile M t₂ i * termMask p i
      ring
  · intro p
    have hprof : termProfile k3Comp (.other (.other (.atom 0) (.atom 1)) (.atom 2)) = 0 := by
      funext i
      fin_cases i <;> decide
    unfold termRead dotF2
    rw [hprof]
    simp
  · intro m w₁ w₂
    dsimp [pauliWordMul]
    rw [twoZMod4_add]
    have hsub :
        (w₁.p + w₂.p + twoZMod4 (dotF2 w₁.z w₂.x)) -
        (w₂.p + w₁.p + twoZMod4 (dotF2 w₂.z w₁.x)) =
          twoZMod4 (dotF2 w₁.z w₂.x) + (-twoZMod4 (dotF2 w₂.z w₁.x)) := by ring
    rw [hsub, twoZMod4_neg]

/-! ## Section 3: Moving-Anchor Projective Interpolation vs `PGL₂` Rigidity (`core_interpolation`) -/

/-- Projective collinearity `(u₁ : u₂) = (v₁ : v₂)` on `𝔽 × 𝔽`. -/
def projParallel {𝔽 : Type*} [CommRing 𝔽] (u v : 𝔽 × 𝔽) : Prop :=
  u.1 * v.2 = v.1 * u.2

/-- Projective exchange gate (`core.py:130–137`): returns `z` when `a ∥ b`. -/
def projExchangeGate {𝔽 : Type*} [CommRing 𝔽] [DecidableEq 𝔽]
    (a b z : 𝔽 × 𝔽) : 𝔽 × 𝔽 :=
  if a.1 * b.2 = b.1 * a.2 then z
  else
    ((a.1 * b.2 + a.2 * b.1) * z.1 - 2 * a.1 * b.1 * z.2,
     2 * a.2 * b.2 * z.1 - (a.2 * b.1 + a.1 * b.2) * z.2)

/-- Moving-anchor vs fixed-anchor projective gates (`encodings.py:268–272`). -/
def movingAnchorGate {𝔽 : Type*} [CommRing 𝔽] [DecidableEq 𝔽]
    (a b port : 𝔽 × 𝔽) : 𝔽 × 𝔽 :=
  projExchangeGate a port b

def fixedAnchorGate {𝔽 : Type*} [CommRing 𝔽] [DecidableEq 𝔽]
    (a b port : 𝔽 × 𝔽) : 𝔽 × 𝔽 :=
  projExchangeGate a b port

/-- Evaluation of `core_interpolation`'s compiled 3-gate program
    `[[∞, 4], [0, ∞], [2, -2]]` (`Step 58` & `core_interpolation_3pt_compile`). -/
def interp3GateEval (port : ℚ × ℚ) : ℚ × ℚ :=
  let p1 := movingAnchorGate (1, 0) (4, 1) port
  let p2 := fixedAnchorGate (0, 1) (1, 0) p1
  fixedAnchorGate (2, 1) (-2, 1) p2

/-- Homogeneous `2 × 2` linear action `M · (x, y)` on projective coordinates. -/
def mat2ProjAct {𝔽 : Type*} [CommRing 𝔽] (m00 m01 m10 m11 : 𝔽) (p : 𝔽 × 𝔽) : 𝔽 × 𝔽 :=
  (m00 * p.1 + m01 * p.2, m10 * p.1 + m11 * p.2)

/-- **Wave-9 Theorem 3 (`core_interpolation` Moving-Anchor Bifurcation vs `PGL₂` Rigidity)**:
    1. **Sharp `PGL₂` 3-Point Rigidity:** Any `2 × 2` matrix fixing `(1, 0)`, `(0, 1)`, and `(1, 1)`
       projectively satisfies `m01 = 0 ∧ m10 = 0 ∧ m00 = m11` (scalar multiple of `I₂`).
    2. **4-Point Non-Möbius Obstruction:** No nonsingular `2 × 2` rational matrix maps the 4 slopes
       `[0, 1, 2, 3]` to the quadratic targets `[1, 2, 5, 10]`.
    3. **Moving-Anchor Bifurcation:** `movingAnchorGate (1, 0) (b₀, 1)` maps `∞ = (1, 0)` to `(b₀, 1)`
       while mapping every finite slope `(s, 1)` to a point projectively parallel to `(2 s - b₀, 1)`.
    4. **Exact 3-Gate Interpolation Certificate:** `interp3GateEval` maps `[0, 1, ∞, 1/2]` onto
       `[1, 2, -1, 4/3]` (`Step 58` & `core_interpolation_3pt_compile`). -/
theorem projective_moving_anchor_exchange_interpolation_vs_pgl2_rigidity :
    (∀ {𝔽 : Type*} [CommRing 𝔽] (m00 m01 m10 m11 : 𝔽),
      projParallel (mat2ProjAct m00 m01 m10 m11 (1, 0)) (1, 0) →
      projParallel (mat2ProjAct m00 m01 m10 m11 (0, 1)) (0, 1) →
      projParallel (mat2ProjAct m00 m01 m10 m11 (1, 1)) (1, 1) →
      m01 = 0 ∧ m10 = 0 ∧ m00 = m11) ∧
    (¬ ∃ m00 m01 m10 m11 : ℚ,
      m00 * m11 - m01 * m10 ≠ 0 ∧
      projParallel (mat2ProjAct m00 m01 m10 m11 (0, 1)) (1, 1) ∧
      projParallel (mat2ProjAct m00 m01 m10 m11 (1, 1)) (2, 1) ∧
      projParallel (mat2ProjAct m00 m01 m10 m11 (2, 1)) (5, 1) ∧
      projParallel (mat2ProjAct m00 m01 m10 m11 (3, 1)) (10, 1)) ∧
    (∀ (b₀ s : ℚ),
      movingAnchorGate (1, 0) (b₀, 1) (1, 0) = (b₀, 1) ∧
      projParallel (movingAnchorGate (1, 0) (b₀, 1) (s, 1)) (2 * s - b₀, 1)) ∧
    (projParallel (interp3GateEval (0, 1)) (1, 1) ∧
     projParallel (interp3GateEval (1, 1)) (2, 1) ∧
     projParallel (interp3GateEval (1, 0)) (-1, 1) ∧
     projParallel (interp3GateEval (1, 2)) (4, 3)) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro 𝔽 _ m00 m01 m10 m11 h10 h01 h11
    unfold projParallel mat2ProjAct at h10 h01 h11
    dsimp at h10 h01 h11
    have hm10 : m10 = 0 := by
      calc m10 = 1 * (m10 * 1 + m11 * 0) := by ring
        _ = (m00 * 1 + m01 * 0) * 0 := h10.symm
        _ = 0 := by ring
    have hm01 : m01 = 0 := by
      calc m01 = (m00 * 0 + m01 * 1) * 1 := by ring
        _ = 0 * (m10 * 0 + m11 * 1) := h01
        _ = 0 := by ring
    have hdiag : m00 = m11 := by
      rw [hm01, hm10] at h11
      calc m00 = (m00 * 1 + 0 * 1) * 1 := by ring
        _ = 1 * (0 * 1 + m11 * 1) := h11
        _ = m11 := by ring
    exact ⟨hm01, hm10, hdiag⟩
  · rintro ⟨m00, m01, m10, m11, hdet, h0, h1, h2, h3⟩
    unfold projParallel mat2ProjAct at h0 h1 h2 h3
    dsimp at h0 h1 h2 h3
    have z00 : m00 = 0 := by linarith
    have z01 : m01 = 0 := by linarith
    have z10 : m10 = 0 := by linarith
    have z11 : m11 = 0 := by linarith
    apply hdet
    rw [z00, z01, z10, z11]
    ring
  · intro b₀ s
    refine ⟨by unfold movingAnchorGate projExchangeGate; simp, ?_⟩
    unfold movingAnchorGate projExchangeGate projParallel
    have hne : (1 : ℚ) * 1 ≠ s * 0 := by norm_num
    simp only [hne, ↓reduceIte]
    ring
  · unfold interp3GateEval movingAnchorGate fixedAnchorGate projExchangeGate projParallel
    norm_num

/-! ## Section 4: Delayed Cosine Illumination Reflection Collision & Sign Recovery (`core_turn`) -/

/-- Present illumination `1 + cos θ`, earlier illumination `1 - sin θ`, actual delayed readout
    `1 + cos(τ - θ) = 1 + c c_τ + s s_τ`, sign-dropped prediction `1 + c c_τ`, and sign-retained
    prediction `1 + c c_τ + σ |s| s_τ` (`source_adapters.py:34–53`). -/
def presentIllum {R : Type*} [Add R] [One R] (c : R) : R := 1 + c

def earlierIllum {R : Type*} [Sub R] [One R] (s : R) : R := 1 - s

def actualDelayed {R : Type*} [CommRing R] (c s ct st : R) : R :=
  1 + c * ct + s * st

def droppedDelayed {R : Type*} [CommRing R] (c ct : R) : R :=
  1 + c * ct

def keptDelayed (c s ct st : ℚ) : ℚ :=
  let signBit : ℚ := if 0 ≤ s then 1 else -1
  1 + c * ct + signBit * |s| * st

/-- **Wave-9 Theorem 4 (`core_turn` Reflection Collision & 1-Bit Sign Recovery)**:
    1. Over any commutative ring `R`, sign-dropped prediction misses `actualDelayed c s ct st`
       by exact residual `s * st`, while opposite-bearing states `(c, +s)` and `(c, -s)` share the
       same present illumination `1 + c` yet differ in delayed readout by `2 * s * st`.
    2. Over `ℚ`, earlier quarter-turn illumination `1 - s` satisfies `earlierIllum s < 1 ↔ 0 < s`,
       and 1-bit sign retention recovers `keptDelayed c s ct st = actualDelayed c s ct st` with
       zero prediction residual for every `(c, s, ct, st)`. -/
theorem cosine_delayed_turn_reflection_collision_and_sign_recovery :
    (∀ {R : Type*} [CommRing R] (c s ct st : R),
      actualDelayed c s ct st - droppedDelayed c ct = s * st ∧
      actualDelayed c s ct st - actualDelayed c (-s) ct st = 2 * s * st) ∧
    (∀ s : ℚ, earlierIllum s < 1 ↔ 0 < s) ∧
    (∀ c s ct st : ℚ, keptDelayed c s ct st = actualDelayed c s ct st) := by
  refine ⟨?_, ?_, ?_⟩
  · intro R _ c s ct st
    unfold actualDelayed droppedDelayed
    exact ⟨by ring, by ring⟩
  · intro s
    unfold earlierIllum
    constructor <;> intro h <;> linarith
  · intro c s ct st
    unfold keptDelayed actualDelayed
    dsimp
    by_cases hs : 0 ≤ s
    · simp only [hs, ↓reduceIte, abs_of_nonneg]; ring
    · have hlt : s < 0 := lt_of_not_ge hs
      simp only [hs, ↓reduceIte, abs_of_neg hlt]; ring

/-! ## Section 5: Replicator Column-Shift Gauge Invariance, Nash-to-Rest, & RPS (`science_replicator`) -/

/-- Expected payoff vector `(A x)_i`, population mean `xᵀ A x`, and replicator field
    `F_i(A, x) = x_i ((A x)_i - xᵀ A x)` (`science.py:71–100`). -/
def payoffVec {n : ℕ} (A : Fin n → Fin n → ℚ) (x : Fin n → ℚ) : Fin n → ℚ :=
  fun i => ∑ j : Fin n, A i j * x j

def meanPayoff {n : ℕ} (A : Fin n → Fin n → ℚ) (x : Fin n → ℚ) : ℚ :=
  ∑ i : Fin n, x i * payoffVec A x i

def replicatorField {n : ℕ} (A : Fin n → Fin n → ℚ) (x : Fin n → ℚ) : Fin n → ℚ :=
  fun i => x i * (payoffVec A x i - meanPayoff A x)

/-- Column-shifted payoff matrix `A'_{i, j} = A_{i, j} - c_j` (specializing to `c_j = A_{j, j}`). -/
def colShift {n : ℕ} (A : Fin n → Fin n → ℚ) (c : Fin n → ℚ) : Fin n → Fin n → ℚ :=
  fun i j => A i j - c j

/-- Nash equilibrium predicate on the simplex: no pure strategy exceeds `meanPayoff A x`. -/
def isSimplexNash {n : ℕ} (A : Fin n → Fin n → ℚ) (x : Fin n → ℚ) : Prop :=
  (∀ i : Fin n, 0 ≤ x i) ∧ (∑ i : Fin n, x i = 1) ∧
  (∀ i : Fin n, payoffVec A x i ≤ meanPayoff A x)

/-- Skew-symmetric Rock-Paper-Scissors payoff matrix (`science_replicator` receipt). -/
def rpsPayoff : Fin 3 → Fin 3 → ℚ :=
  ![![0, -1, 1], ![1, 0, -1], ![-1, 1, 0]]

/-- **Wave-9 Theorem 5 (`science_replicator` Column-Shift Gauge, Nash → Rest, & RPS Uniqueness)**:
    1. For every payoff matrix `A`, column shift `c`, and unit-sum mix `x` (`∑ x_j = 1`),
       `replicatorField (colShift A c) x = replicatorField A x`.
    2. Every simplex Nash equilibrium is a replicator rest point (`replicatorField A x = 0`).
    3. On skew-symmetric Rock-Paper-Scissors `rpsPayoff`, `meanPayoff rpsPayoff x = 0` identically,
       pure vertex `![1, 0, 0]` is a replicator rest point that is **not** Nash, and an interior
       simplex point (`x_i > 0`, `∑ x_i = 1`) is a replicator rest point **iff** `x = ![1/3, 1/3, 1/3]`
       (which is also Nash). -/
theorem replicator_column_gauge_invariance_nash_rest_and_rps_uniqueness :
    (∀ {n : ℕ} (A : Fin n → Fin n → ℚ) (c x : Fin n → ℚ),
      (∑ j : Fin n, x j = 1) →
      replicatorField (colShift A c) x = replicatorField A x) ∧
    (∀ {n : ℕ} (A : Fin n → Fin n → ℚ) (x : Fin n → ℚ),
      isSimplexNash A x → ∀ i : Fin n, replicatorField A x i = 0) ∧
    ((∀ x : Fin 3 → ℚ, meanPayoff rpsPayoff x = 0) ∧
     (replicatorField rpsPayoff ![1, 0, 0] = 0 ∧ ¬ isSimplexNash rpsPayoff ![1, 0, 0]) ∧
     (isSimplexNash rpsPayoff ![1 / 3, 1 / 3, 1 / 3]) ∧
     (∀ x : Fin 3 → ℚ,
       (∀ i : Fin 3, 0 < x i) →
       x 0 + x 1 + x 2 = 1 →
       (replicatorField rpsPayoff x = 0 ↔ x = ![1 / 3, 1 / 3, 1 / 3]))) := by
  refine ⟨?_, ?_, ?_⟩
  · intro n A c x hx
    have hpay : ∀ i : Fin n,
        payoffVec (colShift A c) x i = payoffVec A x i - ∑ j : Fin n, c j * x j := by
      intro i
      unfold payoffVec colShift
      have hsub :
          (∑ j : Fin n, (A i j - c j) * x j) =
            (∑ j : Fin n, A i j * x j) - (∑ j : Fin n, c j * x j) := by
        rw [← Finset.sum_sub_distrib]
        refine Finset.sum_congr rfl fun j _ => ?_
        ring
      exact hsub
    have hmean :
        meanPayoff (colShift A c) x = meanPayoff A x - ∑ j : Fin n, c j * x j := by
      unfold meanPayoff
      have h1 :
          (∑ i : Fin n, x i * payoffVec (colShift A c) x i) =
            (∑ i : Fin n, x i * payoffVec A x i) -
            (∑ i : Fin n, x i * (∑ j : Fin n, c j * x j)) := by
        rw [← Finset.sum_sub_distrib]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [hpay i]; ring
      rw [h1, ← Finset.sum_mul, hx, one_mul]
    funext i
    unfold replicatorField
    rw [hpay i, hmean]
    ring
  · intro n A x ⟨hx_nn, hx_sum, hle⟩ i
    let g : Fin n → ℚ := fun k => x k * (meanPayoff A x - payoffVec A x k)
    have hg_nn : ∀ k : Fin n, 0 ≤ g k := fun k =>
      mul_nonneg (hx_nn k) (sub_nonneg.mpr (hle k))
    have hg_sum : ∑ k : Fin n, g k = 0 := by
      dsimp [g]
      have hsplit :
          (∑ k : Fin n, x k * (meanPayoff A x - payoffVec A x k)) =
            (∑ k : Fin n, x k) * meanPayoff A x - ∑ k : Fin n, x k * payoffVec A x k := by
        rw [Finset.sum_mul]
        rw [← Finset.sum_sub_distrib]
        refine Finset.sum_congr rfl fun k _ => ?_
        ring
      rw [hsplit, hx_sum, one_mul]
      unfold meanPayoff
      ring
    have hgi : g i = 0 := by
      have hle0 : g i ≤ ∑ k : Fin n, g k :=
        Finset.single_le_sum (fun k _ => hg_nn k) (Finset.mem_univ i)
      linarith [hg_nn i]
    unfold replicatorField
    dsimp [g] at hgi
    linarith
  · refine ⟨?_, ?_, ?_, ?_⟩
    · intro x
      simp [meanPayoff, payoffVec, rpsPayoff, Fin.sum_univ_three]
      ring
    · refine ⟨?_, ?_⟩
      · funext i
        fin_cases i <;> simp [replicatorField, meanPayoff, payoffVec, rpsPayoff, Fin.sum_univ_three]
      · intro ⟨_, _, hle⟩
        have h1 := hle 1
        simp [meanPayoff, payoffVec, rpsPayoff, Fin.sum_univ_three] at h1
        norm_num at h1
    · refine ⟨?_, ?_, ?_⟩
      · intro i; fin_cases i <;> norm_num
      · simp [Fin.sum_univ_three]; norm_num
      · intro i; fin_cases i <;> simp [payoffVec, meanPayoff, rpsPayoff, Fin.sum_univ_three]
    · intro x hx_pos hx_sum
      constructor
      · intro hrest
        have h0 := congrFun hrest 0
        have h1 := congrFun hrest 1
        have h2 := congrFun hrest 2
        simp [replicatorField, meanPayoff, payoffVec, rpsPayoff, Fin.sum_univ_three] at h0 h1 h2
        have hx0_ne : x 0 ≠ 0 := ne_of_gt (hx_pos 0)
        have hx1_ne : x 1 ≠ 0 := ne_of_gt (hx_pos 1)
        have heq12 : -x 1 + x 2 = 0 := by
          rcases h0 with h | h
          · exact absurd h hx0_ne
          · linarith
        have heq02 : x 0 - x 2 = 0 := by
          rcases h1 with h | h
          · exact absurd h hx1_ne
          · linarith
        funext i
        fin_cases i <;> dsimp <;> linarith
      · rintro rfl
        funext i
        fin_cases i <;>
          simp [replicatorField, meanPayoff, payoffVec, rpsPayoff, Fin.sum_univ_three]

end Lane3.ObeliskGramTerms

#print axioms Lane3.ObeliskGramTerms.gaussian_gram_cone_strata_pauli_transport_and_effect_bounds
#print axioms Lane3.ObeliskGramTerms.recursive_otherness_bilinear_symmetry_k3_null_and_pauli_crossing
#print axioms Lane3.ObeliskGramTerms.projective_moving_anchor_exchange_interpolation_vs_pgl2_rigidity
#print axioms Lane3.ObeliskGramTerms.cosine_delayed_turn_reflection_collision_and_sign_recovery
#print axioms Lane3.ObeliskGramTerms.replicator_column_gauge_invariance_nash_rest_and_rps_uniqueness
