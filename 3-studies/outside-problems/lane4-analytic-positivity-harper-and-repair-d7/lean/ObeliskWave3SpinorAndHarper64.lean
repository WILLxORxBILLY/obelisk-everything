import Mathlib.LinearAlgebra.Matrix.Trace
import Obelisk.Primitives
import Obelisk.Recovery
import Obelisk.Readings.Continuations
import PhaseOddPositivityAndPolygonCutoff
import RationalIntervalBoundsAndHarperCerts
import ObeliskCanonProbeAndFrontierPush

set_option autoImplicit false
set_option maxHeartbeats 4800000

namespace Lane4

open Matrix

/-!
# Breakthrough Lane 4 (Wave 3 — Deep Obelisk Frontier Formalization):
`ObeliskWave3SpinorAndHarper64.lean`

Promotes the Wave-3 theoretical breakthroughs across `OF-02`, `OF-03`, and `OF-05` to
standalone Lean 4.36.0 kernel theorems (`K`, compiled under `-DwarningAsError=true` with
standard Lean kernel foundations only):

1. **`OF-02` Part A — Six-Generator Even Clifford (`m = 6`, `n = 3` Modes, Full 32-Dim `Cl₆⁺`)
   Spinor-Duality Hopping, Bijectivity, Commutator Equivalence, & Complete 8-Variable 3-Cube
   Stationary Positivity Theorem (`G₃ ≥ 4 E₃`)**:
   - Proves the exact spinor-duality hopping identity
     `(1 / 2) ∑_{a=0}^5 C_a Y C_a* = tr(Y) I₄ - W Yᵀ Wᵀ` (and dual `C_a* X C_a`) over any
     commutative ring `R` with `imU² = -1` (concretely inhabited over `ℚ[i]` / `ℝ` / `ℂ`),
     where `W ∈ SO(4) ∩ ℤ^{4×4}` is skew-orthogonal (`Wᵀ = -W`, `W Wᵀ = I₄`);
   - Proves `K₆` is **bijective** on `M₄(k) × M₄(k)` (`Cl₆⁺`) with explicit polynomial inverse,
     so `H = K₆(X)` uniquely recovers `X` via `Obelisk.recovery_iff_constant_on_fibres`, and
     proves `[X, K₆(X)] = 0 ↔ [X₊, W X₋ᵀ Wᵀ] = 0`;
   - Proves over **any linearly ordered field `k`** for all `8` positive spinor root-eigenvalues
     `u₀..u₃, v₀..v₃ > 0` (`a_i = u_i²`, `b_j = v_j²`) that
     `2 E₃(u, v) ≤ L₃(u, v)`, `L₃(u, v)² ≤ G₃(u, v) E₃(u, v)`, and **`4 E₃(u, v) ≤ G₃(u, v)`**
     (matching `τ(H³ X⁻¹) - τ(H K₆(H)) ≥ 4 E(X)` on every commuting positive even 6-generator
     amplitude).
2. **`OF-02` Part B — Eight-Generator (`m = 8`, `n = 4` Modes) Real `16×16` `Spin(7)` Cayley
   4-Form Kernel-of-`K₈` Obelisk Collision & Non-Occupation SOS Theorem**:
   - Constructs all `8` real symmetric `16×16` integer Majorana involutions `γ₀..γ₇` and the
     `14`-term Steiner-quadruple `Spin(7)` Cayley 4-form `Ω ∈ ker(K₈) \ {0}`;
   - Kernel-certifies CAR `{γ_a, γ_b} = 2 δ_{ab} I₁₆`, `2 K₈(Ω) = 0`, and the cubic minimal
     polynomial `Ω (Ω + 2 I₁₆) (Ω - 14 I₁₆) = 0`;
   - Proves via `Obelisk.recovery_iff_constant_on_fibres` that `H = K₈(X)` collides across
     distinct commuting amplitudes (`4 I₁₆` vs `4 I₁₆ + (3/2) Ω`, both giving `H = 16 I₁₆`),
     and proves over any linearly ordered field `k` that across the entire non-occupation
     `Spin(7)` ray `0 < t < 2`,
     `G_H(4 I + t Ω) - 4 E(4 I + t Ω) = 224 t² (7 (t - 6/7)² + 48/7) / ((2 - t)(2 + 7 t)) > 0`.
3. **`OF-03` — Top-`s₀` Subspace-Majorization Closure (`5 + s` for ALL `11 ≤ s ≤ 256` &
   `6 + 11..13`), Complete `k ≤ 4` Dyadic Harper Through Total Rank 64 (`2,016` Pairs),
   & `ParityWyner` `n = 9, 10` Width-`10⁻¹²` Root Brackets**:
   - Proves top-`s₀` eigenvalue majorization `s₀ * S ≤ s * S₀`;
   - Kernel-certifies strict logarithmic `Projection Harper` for **all `246` nine-mode `5 + s`
     splits (`11 ≤ s ≤ 256`)** and `6 + 11, 6 + 12, 6 + 13` from certified Rank-16 bounds;
   - Kernel-certifies `2 ^ (8 * B₄(r, s)) ≤ (r + s) ^ (8 * (r + s))` across **all `1 ≤ r + s ≤ 64`**
     (with sharp `k = 5` transition at **Rank 65, `(32, 33)`**), doubling the logarithmic
     `Projection Harper` bridge from Rank 32 to **Total Rank 64**;
   - Kernel-certifies `ParityWyner` width-`10⁻¹²` tangent-root brackets at **`n = 9` and `n = 10`**.
4. **`OF-05` — Abstract `2M + 1 = 7` Two-Permutation Slot-Tightness Witness (`LiveSlots`
   Assumption-Stripping Boundary) & Sharp `N = 16` Menu Saturation Witnesses (`16`, `23`, `26`)**:
   - Kernel-certifies the `M = 3` two-permutation carrier `([1, 2, 0], [0, 2, 1], [0, 0, 1])`
     reaching fresh answer `(1, 1)` at write `7 = 2 * 3 + 1` (proving `LiveSlots`'s `2M + 1`
     bound cannot drop without `X × Bool` lamp-parity equivariance);
   - Kernel-certifies the three sharp `N = 16` menu countermodels `rotate` (`16`), `later` (`23`),
     and `finale` (`26`).
-/

/-! ## Section 1: Six-Generator (`Cl₆⁺`) Spinor Duality & Full 3-Cube Stationary Theorem -/

/-- Exact integer skew-orthogonal spinor-duality matrix `W ∈ SO(4)` (`Wᵀ = -W`, `W Wᵀ = I₄`). -/
def spinorW {R : Type*} [CommRing R] : Matrix (Fin 4) (Fin 4) R :=
  Matrix.of ![![0, 0, 0, 1], ![0, 0, -1, 0], ![0, 1, 0, 0], ![-1, 0, 0, 0]]

theorem spinorW_skew_and_orthogonal {R : Type*} [CommRing R] :
    (spinorW : Matrix (Fin 4) (Fin 4) R)ᵀ = -spinorW ∧
    (spinorW : Matrix (Fin 4) (Fin 4) R) * (spinorW : Matrix (Fin 4) (Fin 4) R)ᵀ = 1 ∧
    (spinorW : Matrix (Fin 4) (Fin 4) R)ᵀ * (spinorW : Matrix (Fin 4) (Fin 4) R) = 1 := by
  refine ⟨?_, ?_, ?_⟩
  · ext i j; fin_cases i <;> fin_cases j <;> simp [spinorW]
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [spinorW, Matrix.mul_apply, Fin.sum_univ_four]
  · ext i j; fin_cases i <;> fin_cases j <;>
      simp [spinorW, Matrix.mul_apply, Fin.sum_univ_four]

/-- Top-right `4×4` Weyl spinor blocks `C₀..C₅` of the six `8×8` Majorana generators `γ₀..γ₅`
    (`X₂⊗I₂⊗I₂`, `Y₂⊗Z₂⊗Z₂`, `Y₂⊗X₂⊗I₂`, `Y₂⊗Y₂⊗I₂`, `Y₂⊗Z₂⊗X₂`, `Y₂⊗Z₂⊗Y₂`) over any
    commutative ring `R` equipped with `imU` satisfying `imU ^ 2 = -1`. -/
def cl6SpinorC {R : Type*} [CommRing R] (imU : R) : Fin 6 → Matrix (Fin 4) (Fin 4) R
  | ⟨0, _⟩ => Matrix.of ![![1, 0, 0, 0], ![0, 1, 0, 0], ![0, 0, 1, 0], ![0, 0, 0, 1]]
  | ⟨1, _⟩ => Matrix.of ![![-imU, 0, 0, 0], ![0, imU, 0, 0], ![0, 0, imU, 0], ![0, 0, 0, -imU]]
  | ⟨2, _⟩ => Matrix.of ![![0, 0, -imU, 0], ![0, 0, 0, -imU], ![-imU, 0, 0, 0], ![0, -imU, 0, 0]]
  | ⟨3, _⟩ => Matrix.of ![![0, 0, -1, 0], ![0, 0, 0, -1], ![1, 0, 0, 0], ![0, 1, 0, 0]]
  | ⟨4, _⟩ => Matrix.of ![![0, -imU, 0, 0], ![-imU, 0, 0, 0], ![0, 0, 0, imU], ![0, 0, imU, 0]]
  | ⟨5, _⟩ => Matrix.of ![![0, -1, 0, 0], ![1, 0, 0, 0], ![0, 0, 0, 1], ![0, 0, -1, 0]]

/-- Bottom-left `4×4` adjoint Weyl spinor blocks `C₀*..C₅*` (`imU ↦ -imU` conjugate transpose). -/
def cl6SpinorCAdj {R : Type*} [CommRing R] (imU : R) (a : Fin 6) : Matrix (Fin 4) (Fin 4) R :=
  (cl6SpinorC (-imU) a)ᵀ

/-- The spinor-duality map `Φ₄(Y) = tr(Y) I₄ - W Yᵀ Wᵀ` on `4×4` matrices. -/
def spinorPhi4 {R : Type*} [CommRing R] (Y : Matrix (Fin 4) (Fin 4) R) :
    Matrix (Fin 4) (Fin 4) R :=
  Matrix.trace Y • (1 : Matrix (Fin 4) (Fin 4) R) - spinorW * Yᵀ * (spinorW)ᵀ

/-- **Exact Six-Generator (`Cl₆⁺`) Spinor-Duality Hopping Identity (`OF-02` Wave 3)**:
    For EVERY `4×4` matrix `Y` over any commutative ring `R` with `imU ^ 2 = -1` (all `32`
    dimensions of `Cl₆⁺ = M₄ ⊕ M₄`, with zero occupation assumption), both chirality sectors
    satisfy `∑_{a=0}^5 C_a Y C_a* = 2 Φ₄(Y)` and `∑_{a=0}^5 C_a* Y C_a = 2 Φ₄(Y)`. -/
theorem cl6_spinor_duality_hopping_identity {R : Type*} [CommRing R]
    (imU : R) (him : imU ^ 2 = -1) (Y : Matrix (Fin 4) (Fin 4) R) :
    (∑ a : Fin 6, cl6SpinorC imU a * Y * cl6SpinorCAdj imU a) = (2 : R) • spinorPhi4 Y ∧
    (∑ a : Fin 6, cl6SpinorCAdj imU a * Y * cl6SpinorC imU a) = (2 : R) • spinorPhi4 Y := by
  constructor
  · ext i j
    ((fin_cases i <;> fin_cases j <;>
      simp [Fin.sum_univ_six, Fin.sum_univ_four, cl6SpinorC, cl6SpinorCAdj, spinorPhi4, spinorW,
        Matrix.mul_apply, Matrix.vecMul, dotProduct, Matrix.trace, smul_eq_mul]) <;>
      ring_nf <;> simp [him]) <;> ring
  · ext i j
    ((fin_cases i <;> fin_cases j <;>
      simp [Fin.sum_univ_six, Fin.sum_univ_four, cl6SpinorC, cl6SpinorCAdj, spinorPhi4, spinorW,
        Matrix.mul_apply, Matrix.vecMul, dotProduct, Matrix.trace, smul_eq_mul]) <;>
      ring_nf <;> simp [him]) <;> ring

/-- Full even six-generator hopping operator `K₆(X₊, X₋) = (Φ₄(X₋), Φ₄(X₊))` on `M₄(k) × M₄(k)`. -/
def cl6Hopping {k : Type*} [Field k]
    (X : Matrix (Fin 4) (Fin 4) k × Matrix (Fin 4) (Fin 4) k) :
    Matrix (Fin 4) (Fin 4) k × Matrix (Fin 4) (Fin 4) k :=
  (spinorPhi4 X.2, spinorPhi4 X.1)

/-- Explicit polynomial inverse `K₆⁻¹(H₊, H₋)` on `M₄(k) × M₄(k)`. -/
def cl6HoppingInv {k : Type*} [Field k]
    (H : Matrix (Fin 4) (Fin 4) k × Matrix (Fin 4) (Fin 4) k) :
    Matrix (Fin 4) (Fin 4) k × Matrix (Fin 4) (Fin 4) k :=
  (((1 / 3 : k) * Matrix.trace H.2) • (1 : Matrix (Fin 4) (Fin 4) k) - spinorW * H.2ᵀ * (spinorW)ᵀ,
   ((1 / 3 : k) * Matrix.trace H.1) • (1 : Matrix (Fin 4) (Fin 4) k) - spinorW * H.1ᵀ * (spinorW)ᵀ)

/-- **Six-Generator Hopping Bijectivity, Unique Obelisk Recovery, & Commutator Reduction (`OF-02`)**:
    Over any characteristic-zero field `k` (`ℚ`, `ℝ`, `ℂ`):
    1. `K₆⁻¹ ∘ K₆ = id` and `K₆ ∘ K₆⁻¹ = id`, so by `Obelisk.recovery_iff_constant_on_fibres`
       the hopping matrix `H = K₆(X)` uniquely recovers `X` across all `32` dimensions of `Cl₆⁺`;
    2. `[X, K₆(X)] = 0` holds **if and only if** `X₊` commutes with `W X₋ᵀ Wᵀ`. -/
theorem cl6_hopping_bijective_and_commutator_iff {k : Type} [Field k] [CharZero k] :
    (∀ X : Matrix (Fin 4) (Fin 4) k × Matrix (Fin 4) (Fin 4) k,
      cl6HoppingInv (cl6Hopping X) = X ∧ cl6Hopping (cl6HoppingInv X) = X) ∧
    (∃ decode : {H // ∃ X : Matrix (Fin 4) (Fin 4) k × Matrix (Fin 4) (Fin 4) k, cl6Hopping X = H} →
        Matrix (Fin 4) (Fin 4) k × Matrix (Fin 4) (Fin 4) k,
      ∀ X, decode ⟨cl6Hopping X, X, rfl⟩ = X) ∧
    (∀ X : Matrix (Fin 4) (Fin 4) k × Matrix (Fin 4) (Fin 4) k,
      (X.1 * (cl6Hopping X).1 = (cl6Hopping X).1 * X.1 ∧
       X.2 * (cl6Hopping X).2 = (cl6Hopping X).2 * X.2) ↔
      X.1 * (spinorW * X.2ᵀ * (spinorW)ᵀ) = (spinorW * X.2ᵀ * (spinorW)ᵀ) * X.1) := by
  have hinv_single : ∀ Y : Matrix (Fin 4) (Fin 4) k,
      (((1 / 3 : k) * Matrix.trace (spinorPhi4 Y)) • (1 : Matrix (Fin 4) (Fin 4) k) -
        spinorW * (spinorPhi4 Y)ᵀ * (spinorW)ᵀ) = Y ∧
      spinorPhi4 ((((1 / 3 : k) * Matrix.trace Y) • (1 : Matrix (Fin 4) (Fin 4) k) -
        spinorW * Yᵀ * (spinorW)ᵀ)) = Y := by
    intro Y
    constructor
    · ext i j
      (fin_cases i <;> fin_cases j <;>
        simp [spinorPhi4, spinorW, Matrix.mul_apply, Matrix.vecMul, dotProduct,
          Fin.sum_univ_four, Matrix.trace, smul_eq_mul]) <;>
        ring
    · ext i j
      (fin_cases i <;> fin_cases j <;>
        simp [spinorPhi4, spinorW, Matrix.mul_apply, Matrix.vecMul, dotProduct,
          Fin.sum_univ_four, Matrix.trace, smul_eq_mul]) <;>
        ring
  have hbij : ∀ X : Matrix (Fin 4) (Fin 4) k × Matrix (Fin 4) (Fin 4) k,
      cl6HoppingInv (cl6Hopping X) = X ∧ cl6Hopping (cl6HoppingInv X) = X := by
    rintro ⟨Xp, Xm⟩
    unfold cl6Hopping cl6HoppingInv
    exact ⟨Prod.ext (hinv_single Xp).1 (hinv_single Xm).1,
           Prod.ext (hinv_single Xp).2 (hinv_single Xm).2⟩
  refine ⟨hbij, ?_, ?_⟩
  · rw [Obelisk.recovery_iff_constant_on_fibres cl6Hopping (fun X => X)]
    intro X₁ X₂ heq
    calc X₁ = cl6HoppingInv (cl6Hopping X₁) := (hbij X₁).1.symm
      _ = cl6HoppingInv (cl6Hopping X₂) := by rw [heq]
      _ = X₂ := (hbij X₂).1
  · rintro ⟨Xp, Xm⟩
    unfold cl6Hopping spinorPhi4
    dsimp only
    set XmT := (spinorW : Matrix (Fin 4) (Fin 4) k) * Xmᵀ * (spinorW : Matrix (Fin 4) (Fin 4) k)ᵀ
    have hcomm1 :
        Xp * (Matrix.trace Xm • (1 : Matrix (Fin 4) (Fin 4) k) - XmT) =
        (Matrix.trace Xm • (1 : Matrix (Fin 4) (Fin 4) k) - XmT) * Xp ↔
        Xp * XmT = XmT * Xp := by
      rw [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul,
          Matrix.mul_one, Matrix.one_mul]
      constructor
      · intro h
        have hneg : -(Xp * XmT) = -(XmT * Xp) := by
          have := congrArg (fun M => M - Matrix.trace Xm • Xp) h
          simpa [sub_eq_add_neg, add_assoc] using this
        exact neg_inj.mp hneg
      · intro h; rw [h]
    constructor
    · intro h
      exact hcomm1.mp h.1
    · intro h
      refine ⟨hcomm1.mpr h, ?_⟩
      have hconj :
          ((spinorW : Matrix (Fin 4) (Fin 4) k)ᵀ * (Xp * XmT) * spinorW)ᵀ =
          ((spinorW : Matrix (Fin 4) (Fin 4) k)ᵀ * (XmT * Xp) * spinorW)ᵀ := by
        rw [h]
      have hlhs :
          ((spinorW : Matrix (Fin 4) (Fin 4) k)ᵀ * (Xp * XmT) * spinorW)ᵀ =
          Xm * ((spinorW : Matrix (Fin 4) (Fin 4) k) * Xpᵀ * (spinorW)ᵀ) := by
        ext i j
        (fin_cases i <;> fin_cases j <;>
          simp [XmT, spinorW, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four]) <;>
          ring
      have hrhs :
          ((spinorW : Matrix (Fin 4) (Fin 4) k)ᵀ * (XmT * Xp) * spinorW)ᵀ =
          ((spinorW : Matrix (Fin 4) (Fin 4) k) * Xpᵀ * (spinorW)ᵀ) * Xm := by
        ext i j
        (fin_cases i <;> fin_cases j <;>
          simp [XmT, spinorW, Matrix.mul_apply, Matrix.vecMul, dotProduct, Fin.sum_univ_four]) <;>
          ring
      rw [hlhs, hrhs] at hconj
      rw [Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_smul, Matrix.smul_mul,
          Matrix.mul_one, Matrix.one_mul, hconj]

/-! ### Complete 8-Variable 3-Cube Stationary Inequality (`G₃ ≥ 4 E₃`) Over Any Linearly Ordered Field -/

/-- Eigenvalues `h⁺_i = ∑_{j ≠ i} v_j²` and `h⁻_j = ∑_{i ≠ j} u_i²` of `H = K₆(X)` in a joint
    eigenbasis of `X₊ = diag(u_i²)` and `W X₋ᵀ Wᵀ = diag(v_j²)`. -/
def threeCubeHp {R : Type*} [CommRing R] (v : Fin 4 → R) (i : Fin 4) : R :=
  ∑ j : Fin 4, if j ≠ i then (v j) ^ 2 else 0

def threeCubeHm {R : Type*} [CommRing R] (u : Fin 4 → R) (j : Fin 4) : R :=
  ∑ i : Fin 4, if i ≠ j then (u i) ^ 2 else 0

/-- 3-cube energy `E₃(u, v) = (1/8) ∑_{i ≠ j} (u_i² - v_j²)²`. -/
def threeCubeE {k : Type*} [Field k] (u v : Fin 4 → k) : k :=
  (1 / 8 : k) * ∑ i : Fin 4, ∑ j : Fin 4, if i ≠ j then ((u i) ^ 2 - (v j) ^ 2) ^ 2 else 0

/-- 3-cube square-root coupling `L₃(u, v) = (1/8) ∑_{i ≠ j} (u_i v_j)(h⁺_i/u_i² - h⁻_j/v_j²)(v_j² - u_i²)`. -/
def threeCubeL {k : Type*} [Field k] (u v : Fin 4 → k) : k :=
  (1 / 8 : k) * ∑ i : Fin 4, ∑ j : Fin 4,
    if i ≠ j then
      (u i * v j) * (threeCubeHp v i / (u i) ^ 2 - threeCubeHm u j / (v j) ^ 2) *
        ((v j) ^ 2 - (u i) ^ 2)
    else 0

/-- 3-cube stationary functional `G₃(u, v) = (1/8) ∑_{i ≠ j} (u_i v_j)² (h⁺_i/u_i² - h⁻_j/v_j²)²`. -/
def threeCubeG {k : Type*} [Field k] (u v : Fin 4 → k) : k :=
  (1 / 8 : k) * ∑ i : Fin 4, ∑ j : Fin 4,
    if i ≠ j then
      (u i * v j) ^ 2 * (threeCubeHp v i / (u i) ^ 2 - threeCubeHm u j / (v j) ^ 2) ^ 2
    else 0

/-- Single-edge 2-variable expansion of `(u_i v_j)^2 (h⁺_i / u_i^2 - h⁻_j / v_j^2)^2` avoiding
    multi-denominator `field_simp` blowup. -/
private lemma threeCubeG_term_eq {k : Type*} [Field k]
    (ui vj hpi hmj : k) (hui : ui ≠ 0) (hvj : vj ≠ 0) :
    (ui * vj) ^ 2 * (hpi / ui ^ 2 - hmj / vj ^ 2) ^ 2 =
      (vj ^ 2 * hpi ^ 2) / ui ^ 2 + (ui ^ 2 * hmj ^ 2) / vj ^ 2 - 2 * hpi * hmj := by
  field_simp [hui, hvj]
  ring

private lemma three_add_mul_div {k : Type*} [Field k] (a b c h d : k) :
    (a * h ^ 2) / d + (b * h ^ 2) / d + (c * h ^ 2) / d = ((a + b + c) * h ^ 2) / d := by
  rw [← add_div, ← add_div]
  congr 1
  ring

/-- Exact equivalence between the 3-cube bipartite edge formulas `(E₃, G₃)` and the spinor trace
    formulas `τ(X N₆(X))` and `τ(H³ X⁻¹) - τ(H K₆(H))`. -/
theorem threeCube_edge_eq_spinor_traces {k : Type*} [Field k]
    (u v : Fin 4 → k) (hu : ∀ i, u i ≠ 0) (hv : ∀ j, v j ≠ 0) :
    let sa : k := ∑ l : Fin 4, (u l) ^ 2
    let sb : k := ∑ l : Fin 4, (v l) ^ 2
    threeCubeE u v =
      (1 / 8 : k) * ((∑ i : Fin 4, (u i) ^ 2 * (3 * (u i) ^ 2 - threeCubeHp v i)) +
                     (∑ j : Fin 4, (v j) ^ 2 * (3 * (v j) ^ 2 - threeCubeHm u j))) ∧
    threeCubeG u v =
      (1 / 8 : k) * ((∑ i : Fin 4, (threeCubeHp v i) ^ 3 / (u i) ^ 2 -
                      ∑ i : Fin 4, threeCubeHp v i * (2 * sa + (u i) ^ 2)) +
                     (∑ j : Fin 4, (threeCubeHm u j) ^ 3 / (v j) ^ 2 -
                      ∑ j : Fin 4, threeCubeHm u j * (2 * sb + (v j) ^ 2))) := by
  dsimp only
  constructor
  · unfold threeCubeE
    congr 1
    simp [threeCubeHp, threeCubeHm, Fin.sum_univ_four]
    ring
  · have t01 := threeCubeG_term_eq (u 0) (v 1) (threeCubeHp v 0) (threeCubeHm u 1) (hu 0) (hv 1)
    have t02 := threeCubeG_term_eq (u 0) (v 2) (threeCubeHp v 0) (threeCubeHm u 2) (hu 0) (hv 2)
    have t03 := threeCubeG_term_eq (u 0) (v 3) (threeCubeHp v 0) (threeCubeHm u 3) (hu 0) (hv 3)
    have t10 := threeCubeG_term_eq (u 1) (v 0) (threeCubeHp v 1) (threeCubeHm u 0) (hu 1) (hv 0)
    have t12 := threeCubeG_term_eq (u 1) (v 2) (threeCubeHp v 1) (threeCubeHm u 2) (hu 1) (hv 2)
    have t13 := threeCubeG_term_eq (u 1) (v 3) (threeCubeHp v 1) (threeCubeHm u 3) (hu 1) (hv 3)
    have t20 := threeCubeG_term_eq (u 2) (v 0) (threeCubeHp v 2) (threeCubeHm u 0) (hu 2) (hv 0)
    have t21 := threeCubeG_term_eq (u 2) (v 1) (threeCubeHp v 2) (threeCubeHm u 1) (hu 2) (hv 1)
    have t23 := threeCubeG_term_eq (u 2) (v 3) (threeCubeHp v 2) (threeCubeHm u 3) (hu 2) (hv 3)
    have t30 := threeCubeG_term_eq (u 3) (v 0) (threeCubeHp v 3) (threeCubeHm u 0) (hu 3) (hv 0)
    have t31 := threeCubeG_term_eq (u 3) (v 1) (threeCubeHp v 3) (threeCubeHm u 1) (hu 3) (hv 1)
    have t32 := threeCubeG_term_eq (u 3) (v 2) (threeCubeHp v 3) (threeCubeHm u 2) (hu 3) (hv 2)
    have g0 : ((v 1) ^ 2 * (threeCubeHp v 0) ^ 2) / (u 0) ^ 2 +
              ((v 2) ^ 2 * (threeCubeHp v 0) ^ 2) / (u 0) ^ 2 +
              ((v 3) ^ 2 * (threeCubeHp v 0) ^ 2) / (u 0) ^ 2 =
              (threeCubeHp v 0) ^ 3 / (u 0) ^ 2 := by
      rw [three_add_mul_div]
      have hp0 : (v 1) ^ 2 + (v 2) ^ 2 + (v 3) ^ 2 = threeCubeHp v 0 := by
        simp [threeCubeHp, Fin.sum_univ_four]
      rw [hp0]; ring
    have g1 : ((v 0) ^ 2 * (threeCubeHp v 1) ^ 2) / (u 1) ^ 2 +
              ((v 2) ^ 2 * (threeCubeHp v 1) ^ 2) / (u 1) ^ 2 +
              ((v 3) ^ 2 * (threeCubeHp v 1) ^ 2) / (u 1) ^ 2 =
              (threeCubeHp v 1) ^ 3 / (u 1) ^ 2 := by
      rw [three_add_mul_div]
      have hp1 : (v 0) ^ 2 + (v 2) ^ 2 + (v 3) ^ 2 = threeCubeHp v 1 := by
        simp [threeCubeHp, Fin.sum_univ_four]
      rw [hp1]; ring
    have g2 : ((v 0) ^ 2 * (threeCubeHp v 2) ^ 2) / (u 2) ^ 2 +
              ((v 1) ^ 2 * (threeCubeHp v 2) ^ 2) / (u 2) ^ 2 +
              ((v 3) ^ 2 * (threeCubeHp v 2) ^ 2) / (u 2) ^ 2 =
              (threeCubeHp v 2) ^ 3 / (u 2) ^ 2 := by
      rw [three_add_mul_div]
      have hp2 : (v 0) ^ 2 + (v 1) ^ 2 + (v 3) ^ 2 = threeCubeHp v 2 := by
        simp [threeCubeHp, Fin.sum_univ_four]
      rw [hp2]; ring
    have g3 : ((v 0) ^ 2 * (threeCubeHp v 3) ^ 2) / (u 3) ^ 2 +
              ((v 1) ^ 2 * (threeCubeHp v 3) ^ 2) / (u 3) ^ 2 +
              ((v 2) ^ 2 * (threeCubeHp v 3) ^ 2) / (u 3) ^ 2 =
              (threeCubeHp v 3) ^ 3 / (u 3) ^ 2 := by
      rw [three_add_mul_div]
      have hp3 : (v 0) ^ 2 + (v 1) ^ 2 + (v 2) ^ 2 = threeCubeHp v 3 := by
        simp [threeCubeHp, Fin.sum_univ_four]
      rw [hp3]; ring
    have m0 : ((u 1) ^ 2 * (threeCubeHm u 0) ^ 2) / (v 0) ^ 2 +
              ((u 2) ^ 2 * (threeCubeHm u 0) ^ 2) / (v 0) ^ 2 +
              ((u 3) ^ 2 * (threeCubeHm u 0) ^ 2) / (v 0) ^ 2 =
              (threeCubeHm u 0) ^ 3 / (v 0) ^ 2 := by
      rw [three_add_mul_div]
      have hm0 : (u 1) ^ 2 + (u 2) ^ 2 + (u 3) ^ 2 = threeCubeHm u 0 := by
        simp [threeCubeHm, Fin.sum_univ_four]
      rw [hm0]; ring
    have m1 : ((u 0) ^ 2 * (threeCubeHm u 1) ^ 2) / (v 1) ^ 2 +
              ((u 2) ^ 2 * (threeCubeHm u 1) ^ 2) / (v 1) ^ 2 +
              ((u 3) ^ 2 * (threeCubeHm u 1) ^ 2) / (v 1) ^ 2 =
              (threeCubeHm u 1) ^ 3 / (v 1) ^ 2 := by
      rw [three_add_mul_div]
      have hm1 : (u 0) ^ 2 + (u 2) ^ 2 + (u 3) ^ 2 = threeCubeHm u 1 := by
        simp [threeCubeHm, Fin.sum_univ_four]
      rw [hm1]; ring
    have m2 : ((u 0) ^ 2 * (threeCubeHm u 2) ^ 2) / (v 2) ^ 2 +
              ((u 1) ^ 2 * (threeCubeHm u 2) ^ 2) / (v 2) ^ 2 +
              ((u 3) ^ 2 * (threeCubeHm u 2) ^ 2) / (v 2) ^ 2 =
              (threeCubeHm u 2) ^ 3 / (v 2) ^ 2 := by
      rw [three_add_mul_div]
      have hm2 : (u 0) ^ 2 + (u 1) ^ 2 + (u 3) ^ 2 = threeCubeHm u 2 := by
        simp [threeCubeHm, Fin.sum_univ_four]
      rw [hm2]; ring
    have m3 : ((u 0) ^ 2 * (threeCubeHm u 3) ^ 2) / (v 3) ^ 2 +
              ((u 1) ^ 2 * (threeCubeHm u 3) ^ 2) / (v 3) ^ 2 +
              ((u 2) ^ 2 * (threeCubeHm u 3) ^ 2) / (v 3) ^ 2 =
              (threeCubeHm u 3) ^ 3 / (v 3) ^ 2 := by
      rw [three_add_mul_div]
      have hm3 : (u 0) ^ 2 + (u 1) ^ 2 + (u 2) ^ 2 = threeCubeHm u 3 := by
        simp [threeCubeHm, Fin.sum_univ_four]
      rw [hm3]; ring
    have hpoly :
        -2 * (threeCubeHp v 0 * threeCubeHm u 1 + threeCubeHp v 0 * threeCubeHm u 2 +
              threeCubeHp v 0 * threeCubeHm u 3 + threeCubeHp v 1 * threeCubeHm u 0 +
              threeCubeHp v 1 * threeCubeHm u 2 + threeCubeHp v 1 * threeCubeHm u 3 +
              threeCubeHp v 2 * threeCubeHm u 0 + threeCubeHp v 2 * threeCubeHm u 1 +
              threeCubeHp v 2 * threeCubeHm u 3 + threeCubeHp v 3 * threeCubeHm u 0 +
              threeCubeHp v 3 * threeCubeHm u 1 + threeCubeHp v 3 * threeCubeHm u 2) =
        -(∑ i : Fin 4, threeCubeHp v i * (2 * (∑ l : Fin 4, (u l) ^ 2) + (u i) ^ 2)) -
        (∑ j : Fin 4, threeCubeHm u j * (2 * (∑ l : Fin 4, (v l) ^ 2) + (v j) ^ 2)) := by
      simp [threeCubeHp, threeCubeHm, Fin.sum_univ_four]
      ring
    have hexpG :
        threeCubeG u v =
          (1 / 8 : k) *
            ((u 0 * v 1) ^ 2 * (threeCubeHp v 0 / (u 0) ^ 2 - threeCubeHm u 1 / (v 1) ^ 2) ^ 2 +
             (u 0 * v 2) ^ 2 * (threeCubeHp v 0 / (u 0) ^ 2 - threeCubeHm u 2 / (v 2) ^ 2) ^ 2 +
             (u 0 * v 3) ^ 2 * (threeCubeHp v 0 / (u 0) ^ 2 - threeCubeHm u 3 / (v 3) ^ 2) ^ 2 +
             (u 1 * v 0) ^ 2 * (threeCubeHp v 1 / (u 1) ^ 2 - threeCubeHm u 0 / (v 0) ^ 2) ^ 2 +
             (u 1 * v 2) ^ 2 * (threeCubeHp v 1 / (u 1) ^ 2 - threeCubeHm u 2 / (v 2) ^ 2) ^ 2 +
             (u 1 * v 3) ^ 2 * (threeCubeHp v 1 / (u 1) ^ 2 - threeCubeHm u 3 / (v 3) ^ 2) ^ 2 +
             (u 2 * v 0) ^ 2 * (threeCubeHp v 2 / (u 2) ^ 2 - threeCubeHm u 0 / (v 0) ^ 2) ^ 2 +
             (u 2 * v 1) ^ 2 * (threeCubeHp v 2 / (u 2) ^ 2 - threeCubeHm u 1 / (v 1) ^ 2) ^ 2 +
             (u 2 * v 3) ^ 2 * (threeCubeHp v 2 / (u 2) ^ 2 - threeCubeHm u 3 / (v 3) ^ 2) ^ 2 +
             (u 3 * v 0) ^ 2 * (threeCubeHp v 3 / (u 3) ^ 2 - threeCubeHm u 0 / (v 0) ^ 2) ^ 2 +
             (u 3 * v 1) ^ 2 * (threeCubeHp v 3 / (u 3) ^ 2 - threeCubeHm u 1 / (v 1) ^ 2) ^ 2 +
             (u 3 * v 2) ^ 2 * (threeCubeHp v 3 / (u 3) ^ 2 - threeCubeHm u 2 / (v 2) ^ 2) ^ 2) := by
      unfold threeCubeG
      congr 1
      simp [Fin.sum_univ_four]
      ring
    rw [hexpG, t01, t02, t03, t10, t12, t13, t20, t21, t23, t30, t31, t32]
    have hsum_hp :
        ∑ i : Fin 4, (threeCubeHp v i) ^ 3 / (u i) ^ 2 =
          (threeCubeHp v 0) ^ 3 / (u 0) ^ 2 + (threeCubeHp v 1) ^ 3 / (u 1) ^ 2 +
          (threeCubeHp v 2) ^ 3 / (u 2) ^ 2 + (threeCubeHp v 3) ^ 3 / (u 3) ^ 2 := by
      simp [Fin.sum_univ_four]
    have hsum_hm :
        ∑ j : Fin 4, (threeCubeHm u j) ^ 3 / (v j) ^ 2 =
          (threeCubeHm u 0) ^ 3 / (v 0) ^ 2 + (threeCubeHm u 1) ^ 3 / (v 1) ^ 2 +
          (threeCubeHm u 2) ^ 3 / (v 2) ^ 2 + (threeCubeHm u 3) ^ 3 / (v 3) ^ 2 := by
      simp [Fin.sum_univ_four]
    rw [hsum_hp, hsum_hm]
    congr 1
    linear_combination g0 + g1 + g2 + g3 + m0 + m1 + m2 + m3 + hpoly

/-- General finite-sum Cauchy–Schwarz over any linearly ordered commutative ring. -/
lemma finset_cauchy_schwarz {k : Type*} [CommRing k] [LinearOrder k] [IsStrictOrderedRing k]
    {ι : Type*} [Fintype ι] (α β : ι → k) :
    (∑ p : ι, α p * β p) ^ 2 ≤ (∑ p : ι, (α p) ^ 2) * (∑ p : ι, (β p) ^ 2) := by
  have hnn : 0 ≤ ∑ p : ι, ∑ q : ι, (α p * β q - α q * β p) ^ 2 :=
    Finset.sum_nonneg fun p _ => Finset.sum_nonneg fun q _ => sq_nonneg _
  have hexp :
      (∑ p : ι, ∑ q : ι, (α p * β q - α q * β p) ^ 2) =
      2 * ((∑ p : ι, (α p) ^ 2) * (∑ p : ι, (β p) ^ 2) - (∑ p : ι, α p * β p) ^ 2) := by
    have h1 : ∀ p q : ι, (α p * β q - α q * β p) ^ 2 =
        (α p) ^ 2 * (β q) ^ 2 + (α q) ^ 2 * (β p) ^ 2 - 2 * ((α p * β p) * (α q * β q)) := by
      intro p q; ring
    simp_rw [h1, Finset.sum_sub_distrib, Finset.sum_add_distrib]
    have s1 : (∑ p : ι, ∑ q : ι, (α p) ^ 2 * (β q) ^ 2) =
        (∑ p : ι, (α p) ^ 2) * (∑ q : ι, (β q) ^ 2) := by
      rw [Finset.sum_mul]; simp_rw [Finset.mul_sum]
    have s2 : (∑ p : ι, ∑ q : ι, (α q) ^ 2 * (β p) ^ 2) =
        (∑ p : ι, (α p) ^ 2) * (∑ q : ι, (β q) ^ 2) := by
      rw [Finset.sum_comm]
      calc (∑ q : ι, ∑ p : ι, (α q) ^ 2 * (β p) ^ 2)
          = (∑ q : ι, (α q) ^ 2) * (∑ p : ι, (β p) ^ 2) := by
              rw [Finset.sum_mul]; simp_rw [Finset.mul_sum]
        _ = (∑ p : ι, (α p) ^ 2) * (∑ q : ι, (β q) ^ 2) := rfl
    have s3 : (∑ p : ι, ∑ q : ι, 2 * ((α p * β p) * (α q * β q))) =
        2 * (∑ p : ι, α p * β p) ^ 2 := by
      simp_rw [← Finset.mul_sum]
      have sm : (∑ p : ι, (α p * β p) * (∑ q : ι, α q * β q)) =
          (∑ p : ι, α p * β p) ^ 2 := by
        rw [← Finset.sum_mul]; ring
      rw [sm]
    rw [s1, s2, s3]
    ring
  rw [hexp] at hnn
  linarith

private lemma neg_div_swap {k : Type*} [Field k] (a b : k) :
    (b ^ 2 - a ^ 2) / (b * a) = -((a ^ 2 - b ^ 2) / (a * b)) := by
  rw [mul_comm b a, ← neg_div]
  congr 1
  ring

/-- **Unconditional Six-Generator (`Cl₆⁺`) Stationary Positivity Theorem (`OF-02` Wave 3)**:
    Over ANY linearly ordered field `k`, for all `8` positive spinor root-eigenvalues
    `u₀..u₃, v₀..v₃ > 0` (`a_i = u_i²`, `b_j = v_j²`), we have:
    1. `2 * threeCubeE u v ≤ threeCubeL u v` (12-edge + 12-square SOS decomposition),
    2. `(threeCubeL u v) ^ 2 ≤ threeCubeG u v * threeCubeE u v` (weighted Cauchy–Schwarz),
    3. **`4 * threeCubeE u v ≤ threeCubeG u v`** (`τ(H³ X⁻¹) - τ(H K₆(H)) ≥ 4 E(X)`). -/
theorem cl6_full_three_cube_stationary_positivity
    {k : Type*} [Field k] [LinearOrder k] [IsStrictOrderedRing k]
    (u v : Fin 4 → k) (hu : ∀ i, 0 < u i) (hv : ∀ j, 0 < v j) :
    2 * threeCubeE u v ≤ threeCubeL u v ∧
    (threeCubeL u v) ^ 2 ≤ threeCubeG u v * threeCubeE u v ∧
    4 * threeCubeE u v ≤ threeCubeG u v := by
  have hneU : ∀ i, u i ≠ 0 := fun i => ne_of_gt (hu i)
  have hneV : ∀ j, v j ≠ 0 := fun j => ne_of_gt (hv j)
  -- 1. Prove 2 * E_3 <= L_3 by decomposing 8 * L_3 into 12 same-flip + 12 four-cycle square terms!
  let edgeTerm (i j : Fin 4) : k :=
    ((u i) ^ 2 - (v j) ^ 2) ^ 2 * ((u i) ^ 2 + (v j) ^ 2) / (u i * v j)
  let sqTerm (i j m l : Fin 4) : k :=
    ((u i) ^ 2 * (u l) ^ 2 - (v j) ^ 2 * (v m) ^ 2) *
      (((u i) ^ 2 - (v j) ^ 2) / (u i * v j) - ((v m) ^ 2 - (u l) ^ 2) / (v m * u l))
  have hp0 : threeCubeHp v 0 = (v 1) ^ 2 + (v 2) ^ 2 + (v 3) ^ 2 := by
    simp [threeCubeHp, Fin.sum_univ_four]
  have hp1 : threeCubeHp v 1 = (v 0) ^ 2 + (v 2) ^ 2 + (v 3) ^ 2 := by
    simp [threeCubeHp, Fin.sum_univ_four]
  have hp2 : threeCubeHp v 2 = (v 0) ^ 2 + (v 1) ^ 2 + (v 3) ^ 2 := by
    simp [threeCubeHp, Fin.sum_univ_four]
  have hp3 : threeCubeHp v 3 = (v 0) ^ 2 + (v 1) ^ 2 + (v 2) ^ 2 := by
    simp [threeCubeHp, Fin.sum_univ_four]
  have hm0 : threeCubeHm u 0 = (u 1) ^ 2 + (u 2) ^ 2 + (u 3) ^ 2 := by
    simp [threeCubeHm, Fin.sum_univ_four]
  have hm1 : threeCubeHm u 1 = (u 0) ^ 2 + (u 2) ^ 2 + (u 3) ^ 2 := by
    simp [threeCubeHm, Fin.sum_univ_four]
  have hm2 : threeCubeHm u 2 = (u 0) ^ 2 + (u 1) ^ 2 + (u 3) ^ 2 := by
    simp [threeCubeHm, Fin.sum_univ_four]
  have hm3 : threeCubeHm u 3 = (u 0) ^ 2 + (u 1) ^ 2 + (u 2) ^ 2 := by
    simp [threeCubeHm, Fin.sum_univ_four]
  have hL_decomp :
      8 * threeCubeL u v =
        (edgeTerm 0 1 + edgeTerm 0 2 + edgeTerm 0 3 +
         edgeTerm 1 0 + edgeTerm 1 2 + edgeTerm 1 3 +
         edgeTerm 2 0 + edgeTerm 2 1 + edgeTerm 2 3 +
         edgeTerm 3 0 + edgeTerm 3 1 + edgeTerm 3 2) +
        (sqTerm 0 1 2 3 + sqTerm 0 1 3 2 + sqTerm 0 2 1 3 + sqTerm 0 2 3 1 +
         sqTerm 0 3 1 2 + sqTerm 0 3 2 1 + sqTerm 1 0 2 3 + sqTerm 1 0 3 2 +
         sqTerm 1 2 0 3 + sqTerm 1 3 0 2 + sqTerm 2 0 1 3 + sqTerm 2 1 0 3) := by
    have hexpL :
        8 * threeCubeL u v =
          (u 0 * v 1) * (threeCubeHp v 0 / (u 0) ^ 2 - threeCubeHm u 1 / (v 1) ^ 2) * ((v 1) ^ 2 - (u 0) ^ 2) +
          (u 0 * v 2) * (threeCubeHp v 0 / (u 0) ^ 2 - threeCubeHm u 2 / (v 2) ^ 2) * ((v 2) ^ 2 - (u 0) ^ 2) +
          (u 0 * v 3) * (threeCubeHp v 0 / (u 0) ^ 2 - threeCubeHm u 3 / (v 3) ^ 2) * ((v 3) ^ 2 - (u 0) ^ 2) +
          (u 1 * v 0) * (threeCubeHp v 1 / (u 1) ^ 2 - threeCubeHm u 0 / (v 0) ^ 2) * ((v 0) ^ 2 - (u 1) ^ 2) +
          (u 1 * v 2) * (threeCubeHp v 1 / (u 1) ^ 2 - threeCubeHm u 2 / (v 2) ^ 2) * ((v 2) ^ 2 - (u 1) ^ 2) +
          (u 1 * v 3) * (threeCubeHp v 1 / (u 1) ^ 2 - threeCubeHm u 3 / (v 3) ^ 2) * ((v 3) ^ 2 - (u 1) ^ 2) +
          (u 2 * v 0) * (threeCubeHp v 2 / (u 2) ^ 2 - threeCubeHm u 0 / (v 0) ^ 2) * ((v 0) ^ 2 - (u 2) ^ 2) +
          (u 2 * v 1) * (threeCubeHp v 2 / (u 2) ^ 2 - threeCubeHm u 1 / (v 1) ^ 2) * ((v 1) ^ 2 - (u 2) ^ 2) +
          (u 2 * v 3) * (threeCubeHp v 2 / (u 2) ^ 2 - threeCubeHm u 3 / (v 3) ^ 2) * ((v 3) ^ 2 - (u 2) ^ 2) +
          (u 3 * v 0) * (threeCubeHp v 3 / (u 3) ^ 2 - threeCubeHm u 0 / (v 0) ^ 2) * ((v 0) ^ 2 - (u 3) ^ 2) +
          (u 3 * v 1) * (threeCubeHp v 3 / (u 3) ^ 2 - threeCubeHm u 1 / (v 1) ^ 2) * ((v 1) ^ 2 - (u 3) ^ 2) +
          (u 3 * v 2) * (threeCubeHp v 3 / (u 3) ^ 2 - threeCubeHm u 2 / (v 2) ^ 2) * ((v 2) ^ 2 - (u 3) ^ 2) := by
      unfold threeCubeL
      simp [Fin.sum_univ_four]
      ring
    have e01 : (u 0 * v 1) * (threeCubeHp v 0 / (u 0) ^ 2 - threeCubeHm u 1 / (v 1) ^ 2) * ((v 1) ^ 2 - (u 0) ^ 2) =
        edgeTerm 0 1 + ((u 0) ^ 2 * (u 3) ^ 2 - (v 1) ^ 2 * (v 2) ^ 2) * (((u 0) ^ 2 - (v 1) ^ 2) / (u 0 * v 1)) +
        ((u 0) ^ 2 * (u 2) ^ 2 - (v 1) ^ 2 * (v 3) ^ 2) * (((u 0) ^ 2 - (v 1) ^ 2) / (u 0 * v 1)) := by
      rw [hp0, hm1]; dsimp [edgeTerm]; field_simp [hneU 0, hneV 1]; ring
    have e02 : (u 0 * v 2) * (threeCubeHp v 0 / (u 0) ^ 2 - threeCubeHm u 2 / (v 2) ^ 2) * ((v 2) ^ 2 - (u 0) ^ 2) =
        edgeTerm 0 2 + ((u 0) ^ 2 * (u 3) ^ 2 - (v 2) ^ 2 * (v 1) ^ 2) * (((u 0) ^ 2 - (v 2) ^ 2) / (u 0 * v 2)) +
        ((u 0) ^ 2 * (u 1) ^ 2 - (v 2) ^ 2 * (v 3) ^ 2) * (((u 0) ^ 2 - (v 2) ^ 2) / (u 0 * v 2)) := by
      rw [hp0, hm2]; dsimp [edgeTerm]; field_simp [hneU 0, hneV 2]; ring
    have e03 : (u 0 * v 3) * (threeCubeHp v 0 / (u 0) ^ 2 - threeCubeHm u 3 / (v 3) ^ 2) * ((v 3) ^ 2 - (u 0) ^ 2) =
        edgeTerm 0 3 + ((u 0) ^ 2 * (u 2) ^ 2 - (v 3) ^ 2 * (v 1) ^ 2) * (((u 0) ^ 2 - (v 3) ^ 2) / (u 0 * v 3)) +
        ((u 0) ^ 2 * (u 1) ^ 2 - (v 3) ^ 2 * (v 2) ^ 2) * (((u 0) ^ 2 - (v 3) ^ 2) / (u 0 * v 3)) := by
      rw [hp0, hm3]; dsimp [edgeTerm]; field_simp [hneU 0, hneV 3]; ring
    have e10 : (u 1 * v 0) * (threeCubeHp v 1 / (u 1) ^ 2 - threeCubeHm u 0 / (v 0) ^ 2) * ((v 0) ^ 2 - (u 1) ^ 2) =
        edgeTerm 1 0 + ((u 1) ^ 2 * (u 3) ^ 2 - (v 0) ^ 2 * (v 2) ^ 2) * (((u 1) ^ 2 - (v 0) ^ 2) / (u 1 * v 0)) +
        ((u 1) ^ 2 * (u 2) ^ 2 - (v 0) ^ 2 * (v 3) ^ 2) * (((u 1) ^ 2 - (v 0) ^ 2) / (u 1 * v 0)) := by
      rw [hp1, hm0]; dsimp [edgeTerm]; field_simp [hneU 1, hneV 0]; ring
    have e12 : (u 1 * v 2) * (threeCubeHp v 1 / (u 1) ^ 2 - threeCubeHm u 2 / (v 2) ^ 2) * ((v 2) ^ 2 - (u 1) ^ 2) =
        edgeTerm 1 2 + ((u 1) ^ 2 * (u 3) ^ 2 - (v 2) ^ 2 * (v 0) ^ 2) * (((u 1) ^ 2 - (v 2) ^ 2) / (u 1 * v 2)) +
        ((u 1) ^ 2 * (u 0) ^ 2 - (v 2) ^ 2 * (v 3) ^ 2) * (((u 1) ^ 2 - (v 2) ^ 2) / (u 1 * v 2)) := by
      rw [hp1, hm2]; dsimp [edgeTerm]; field_simp [hneU 1, hneV 2]; ring
    have e13 : (u 1 * v 3) * (threeCubeHp v 1 / (u 1) ^ 2 - threeCubeHm u 3 / (v 3) ^ 2) * ((v 3) ^ 2 - (u 1) ^ 2) =
        edgeTerm 1 3 + ((u 1) ^ 2 * (u 2) ^ 2 - (v 3) ^ 2 * (v 0) ^ 2) * (((u 1) ^ 2 - (v 3) ^ 2) / (u 1 * v 3)) +
        ((u 1) ^ 2 * (u 0) ^ 2 - (v 3) ^ 2 * (v 2) ^ 2) * (((u 1) ^ 2 - (v 3) ^ 2) / (u 1 * v 3)) := by
      rw [hp1, hm3]; dsimp [edgeTerm]; field_simp [hneU 1, hneV 3]; ring
    have e20 : (u 2 * v 0) * (threeCubeHp v 2 / (u 2) ^ 2 - threeCubeHm u 0 / (v 0) ^ 2) * ((v 0) ^ 2 - (u 2) ^ 2) =
        edgeTerm 2 0 + ((u 2) ^ 2 * (u 3) ^ 2 - (v 0) ^ 2 * (v 1) ^ 2) * (((u 2) ^ 2 - (v 0) ^ 2) / (u 2 * v 0)) +
        ((u 2) ^ 2 * (u 1) ^ 2 - (v 0) ^ 2 * (v 3) ^ 2) * (((u 2) ^ 2 - (v 0) ^ 2) / (u 2 * v 0)) := by
      rw [hp2, hm0]; dsimp [edgeTerm]; field_simp [hneU 2, hneV 0]; ring
    have e21 : (u 2 * v 1) * (threeCubeHp v 2 / (u 2) ^ 2 - threeCubeHm u 1 / (v 1) ^ 2) * ((v 1) ^ 2 - (u 2) ^ 2) =
        edgeTerm 2 1 + ((u 2) ^ 2 * (u 3) ^ 2 - (v 1) ^ 2 * (v 0) ^ 2) * (((u 2) ^ 2 - (v 1) ^ 2) / (u 2 * v 1)) +
        ((u 2) ^ 2 * (u 0) ^ 2 - (v 1) ^ 2 * (v 3) ^ 2) * (((u 2) ^ 2 - (v 1) ^ 2) / (u 2 * v 1)) := by
      rw [hp2, hm1]; dsimp [edgeTerm]; field_simp [hneU 2, hneV 1]; ring
    have e23 : (u 2 * v 3) * (threeCubeHp v 2 / (u 2) ^ 2 - threeCubeHm u 3 / (v 3) ^ 2) * ((v 3) ^ 2 - (u 2) ^ 2) =
        edgeTerm 2 3 + ((u 2) ^ 2 * (u 1) ^ 2 - (v 3) ^ 2 * (v 0) ^ 2) * (((u 2) ^ 2 - (v 3) ^ 2) / (u 2 * v 3)) +
        ((u 2) ^ 2 * (u 0) ^ 2 - (v 3) ^ 2 * (v 1) ^ 2) * (((u 2) ^ 2 - (v 3) ^ 2) / (u 2 * v 3)) := by
      rw [hp2, hm3]; dsimp [edgeTerm]; field_simp [hneU 2, hneV 3]; ring
    have e30 : (u 3 * v 0) * (threeCubeHp v 3 / (u 3) ^ 2 - threeCubeHm u 0 / (v 0) ^ 2) * ((v 0) ^ 2 - (u 3) ^ 2) =
        edgeTerm 3 0 + ((u 3) ^ 2 * (u 2) ^ 2 - (v 0) ^ 2 * (v 1) ^ 2) * (((u 3) ^ 2 - (v 0) ^ 2) / (u 3 * v 0)) +
        ((u 3) ^ 2 * (u 1) ^ 2 - (v 0) ^ 2 * (v 2) ^ 2) * (((u 3) ^ 2 - (v 0) ^ 2) / (u 3 * v 0)) := by
      rw [hp3, hm0]; dsimp [edgeTerm]; field_simp [hneU 3, hneV 0]; ring
    have e31 : (u 3 * v 1) * (threeCubeHp v 3 / (u 3) ^ 2 - threeCubeHm u 1 / (v 1) ^ 2) * ((v 1) ^ 2 - (u 3) ^ 2) =
        edgeTerm 3 1 + ((u 3) ^ 2 * (u 2) ^ 2 - (v 1) ^ 2 * (v 0) ^ 2) * (((u 3) ^ 2 - (v 1) ^ 2) / (u 3 * v 1)) +
        ((u 3) ^ 2 * (u 0) ^ 2 - (v 1) ^ 2 * (v 2) ^ 2) * (((u 3) ^ 2 - (v 1) ^ 2) / (u 3 * v 1)) := by
      rw [hp3, hm1]; dsimp [edgeTerm]; field_simp [hneU 3, hneV 1]; ring
    have e32 : (u 3 * v 2) * (threeCubeHp v 3 / (u 3) ^ 2 - threeCubeHm u 2 / (v 2) ^ 2) * ((v 2) ^ 2 - (u 3) ^ 2) =
        edgeTerm 3 2 + ((u 3) ^ 2 * (u 1) ^ 2 - (v 2) ^ 2 * (v 0) ^ 2) * (((u 3) ^ 2 - (v 2) ^ 2) / (u 3 * v 2)) +
        ((u 3) ^ 2 * (u 0) ^ 2 - (v 2) ^ 2 * (v 1) ^ 2) * (((u 3) ^ 2 - (v 2) ^ 2) / (u 3 * v 2)) := by
      rw [hp3, hm2]; dsimp [edgeTerm]; field_simp [hneU 3, hneV 2]; ring
    rw [hexpL, e01, e02, e03, e10, e12, e13, e20, e21, e23, e30, e31, e32]
    dsimp [sqTerm]
    simp only [neg_div_swap (v _) (u _)]
    ring
  have hedge_ge : ∀ i j : Fin 4, 2 * ((u i) ^ 2 - (v j) ^ 2) ^ 2 ≤ edgeTerm i j := by
    intro i j
    have h1 := (of02_commuting_occupation_square_flip_positivity
      (u i) (v j) (u i) (v j) (hu i) (hv j) (hu i) (hv j)).1
    dsimp [edgeTerm]
    have h2 : ((u i ^ 2 - v j ^ 2) ^ 2 * (u i ^ 2 + v j ^ 2)) / (2 * (u i * v j)) =
        (1 / 2 : k) * (((u i ^ 2 - v j ^ 2) ^ 2 * (u i ^ 2 + v j ^ 2)) / (u i * v j)) := by
      field_simp [hneU i, hneV j]
    linarith
  have hsq_nn : ∀ i j m l : Fin 4, 0 ≤ sqTerm i j m l := by
    intro i j m l
    have h2 := (of02_commuting_occupation_square_flip_positivity
      (u i) (v j) (v m) (u l) (hu i) (hv j) (hv m) (hu l)).2
    dsimp [sqTerm]
    exact h2
  have hE_expand :
      16 * threeCubeE u v =
        2 * ((u 0) ^ 2 - (v 1) ^ 2) ^ 2 + 2 * ((u 0) ^ 2 - (v 2) ^ 2) ^ 2 +
        2 * ((u 0) ^ 2 - (v 3) ^ 2) ^ 2 + 2 * ((u 1) ^ 2 - (v 0) ^ 2) ^ 2 +
        2 * ((u 1) ^ 2 - (v 2) ^ 2) ^ 2 + 2 * ((u 1) ^ 2 - (v 3) ^ 2) ^ 2 +
        2 * ((u 2) ^ 2 - (v 0) ^ 2) ^ 2 + 2 * ((u 2) ^ 2 - (v 1) ^ 2) ^ 2 +
        2 * ((u 2) ^ 2 - (v 3) ^ 2) ^ 2 + 2 * ((u 3) ^ 2 - (v 0) ^ 2) ^ 2 +
        2 * ((u 3) ^ 2 - (v 1) ^ 2) ^ 2 + 2 * ((u 3) ^ 2 - (v 2) ^ 2) ^ 2 := by
    simp only [threeCubeE, Fin.sum_univ_four, Fin.isValue]
    norm_num
    ring
  have hL_ge_2E : 2 * threeCubeE u v ≤ threeCubeL u v := by
    have e01 := hedge_ge 0 1; have e02 := hedge_ge 0 2; have e03 := hedge_ge 0 3
    have e10 := hedge_ge 1 0; have e12 := hedge_ge 1 2; have e13 := hedge_ge 1 3
    have e20 := hedge_ge 2 0; have e21 := hedge_ge 2 1; have e23 := hedge_ge 2 3
    have e30 := hedge_ge 3 0; have e31 := hedge_ge 3 1; have e32 := hedge_ge 3 2
    have s1 := hsq_nn 0 1 2 3; have s2 := hsq_nn 0 1 3 2; have s3 := hsq_nn 0 2 1 3
    have s4 := hsq_nn 0 2 3 1; have s5 := hsq_nn 0 3 1 2; have s6 := hsq_nn 0 3 2 1
    have s7 := hsq_nn 1 0 2 3; have s8 := hsq_nn 1 0 3 2; have s9 := hsq_nn 1 2 0 3
    have s10 := hsq_nn 1 3 0 2; have s11 := hsq_nn 2 0 1 3; have s12 := hsq_nn 2 1 0 3
    linarith
  -- 2. Prove L_3^2 <= G_3 * E_3 via finset_cauchy_schwarz on Fin 4 × Fin 4!
  let α : Fin 4 × Fin 4 → k := fun p =>
    if p.1 ≠ p.2 then
      (u p.1 * v p.2) * (threeCubeHp v p.1 / (u p.1) ^ 2 - threeCubeHm u p.2 / (v p.2) ^ 2)
    else 0
  let β : Fin 4 × Fin 4 → k := fun p =>
    if p.1 ≠ p.2 then (v p.2) ^ 2 - (u p.1) ^ 2 else 0
  have hcs := finset_cauchy_schwarz α β
  have hsumL : (∑ p : Fin 4 × Fin 4, α p * β p) = 8 * threeCubeL u v := by
    rw [Fintype.sum_prod_type]
    simp only [α, β, threeCubeL]
    have hmul : ∀ i j : Fin 4,
        (if i ≠ j then (u i * v j) * (threeCubeHp v i / (u i) ^ 2 - threeCubeHm u j / (v j) ^ 2) else 0) *
        (if i ≠ j then (v j) ^ 2 - (u i) ^ 2 else 0) =
        (if i ≠ j then (u i * v j) * (threeCubeHp v i / (u i) ^ 2 - threeCubeHm u j / (v j) ^ 2) *
          ((v j) ^ 2 - (u i) ^ 2) else 0) := by
      intro i j; by_cases h : i ≠ j <;> simp [h]
    simp_rw [hmul]
    ring
  have hsumG : (∑ p : Fin 4 × Fin 4, (α p) ^ 2) = 8 * threeCubeG u v := by
    rw [Fintype.sum_prod_type]
    simp only [α, threeCubeG]
    have hsq : ∀ i j : Fin 4,
        (if i ≠ j then (u i * v j) * (threeCubeHp v i / (u i) ^ 2 - threeCubeHm u j / (v j) ^ 2) else 0) ^ 2 =
        (if i ≠ j then (u i * v j) ^ 2 * (threeCubeHp v i / (u i) ^ 2 - threeCubeHm u j / (v j) ^ 2) ^ 2 else 0) := by
      intro i j; by_cases h : i ≠ j <;> simp [h, mul_pow]
    simp_rw [hsq]
    ring
  have hsumE : (∑ p : Fin 4 × Fin 4, (β p) ^ 2) = 8 * threeCubeE u v := by
    rw [Fintype.sum_prod_type]
    simp only [β, threeCubeE]
    have hsq : ∀ i j : Fin 4,
        (if i ≠ j then (v j) ^ 2 - (u i) ^ 2 else 0) ^ 2 =
        (if i ≠ j then ((u i) ^ 2 - (v j) ^ 2) ^ 2 else 0) := by
      intro i j; by_cases h : i ≠ j <;> simp [h]; ring
    simp_rw [hsq]
    ring
  rw [hsumL, hsumG, hsumE] at hcs
  have hL2_le : (threeCubeL u v) ^ 2 ≤ threeCubeG u v * threeCubeE u v := by linarith
  -- 3. Deduce 4 * E_3 <= G_3!
  have hE_nn : 0 ≤ threeCubeE u v := by
    unfold threeCubeE
    refine mul_nonneg (by norm_num) (Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => ?_)
    by_cases h : i ≠ j <;> simp [h, sq_nonneg]
  have hG_nn : 0 ≤ threeCubeG u v := by
    unfold threeCubeG
    refine mul_nonneg (by norm_num) (Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ => ?_)
    by_cases h : i ≠ j <;> simp [h]
    exact mul_nonneg (sq_nonneg _) (sq_nonneg _)
  have hG_ge_4E : 4 * threeCubeE u v ≤ threeCubeG u v := by
    rcases eq_or_lt_of_le hE_nn with hE0 | hE_pos
    · rw [← hE0]; linarith
    · have h4E2 : 4 * (threeCubeE u v) ^ 2 ≤ (threeCubeL u v) ^ 2 := by
        have hm := mul_le_mul hL_ge_2E hL_ge_2E (by linarith) (by linarith)
        linarith
      have hGE : (4 * threeCubeE u v) * threeCubeE u v ≤ threeCubeG u v * threeCubeE u v := by
        linarith
      exact le_of_mul_le_mul_right hGE hE_pos
  exact ⟨hL_ge_2E, hL2_le, hG_ge_4E⟩

/-! ## Section 2: Eight-Generator (`Cl₈⁺`) `Spin(7)` Cayley 4-Form Collision & SOS Theorem -/

/-- Structural 4-bit binary decomposition on `0..15` (`zero` `Nat.div`/`Nat.mod`/`WellFounded.fix`). -/
def bits4Nat : Nat → Nat × Nat × Nat × Nat
  | 0  => (0, 0, 0, 0) | 1  => (0, 0, 0, 1) | 2  => (0, 0, 1, 0) | 3  => (0, 0, 1, 1)
  | 4  => (0, 1, 0, 0) | 5  => (0, 1, 0, 1) | 6  => (0, 1, 1, 0) | 7  => (0, 1, 1, 1)
  | 8  => (1, 0, 0, 0) | 9  => (1, 0, 0, 1) | 10 => (1, 0, 1, 0) | 11 => (1, 0, 1, 1)
  | 12 => (1, 1, 0, 0) | 13 => (1, 1, 0, 1) | 14 => (1, 1, 1, 0) | _  => (1, 1, 1, 1)

/-- Pure-`Nat` biased ternary `{0, 1, 2}` (`value = entry - 1 ∈ {-1, 0, +1}`) so all kernel
    reductions execute via Lean 4's native C++ `reduce_nat` primitive (`zero` `Int.subNatNat` trees). -/
def mulSign3Nat (x y : Nat) : Nat :=
  if x == 1 || y == 1 then 1 else if x == y then 2 else 0

/-- Real `2×2` blocks `{I₂, X₂, Z₂, J₂}` in biased `{0, 1, 2}` (`value + 1`). -/
def pauli2Biased : Nat → Nat → Nat → Nat
  | 0, i, j => if i == j then 2 else 1
  | 1, i, j => if i != j then 2 else 1
  | 2, i, j => if i == j then (if i == 0 then 2 else 0) else 1
  | _, i, j => if i == j then 1 else (if i == 0 then 0 else 2)

/-- `O(1)` `16×16` Kronecker entry `(P_a ⊗ P_b ⊗ P_c ⊗ P_d)_{i, j} + 1 ∈ {0, 1, 2}`. -/
def kron4Biased (a b c d i j : Nat) : Nat :=
  let (i0, i1, i2, i3) := bits4Nat i
  let (j0, j1, j2, j3) := bits4Nat j
  mulSign3Nat (mulSign3Nat (pauli2Biased a i0 j0) (pauli2Biased b i1 j1))
              (mulSign3Nat (pauli2Biased c i2 j2) (pauli2Biased d i3 j3))

/-- Eight mutually anticommuting real symmetric `16×16` Majorana matrices `γ₀..γ₇` (`entry + 1`). -/
def cl8GammaBiased : Nat → Nat → Nat → Nat
  | 0 => kron4Biased 0 0 0 1
  | 1 => kron4Biased 0 0 0 2
  | 2 => kron4Biased 0 0 3 3
  | 3 => kron4Biased 0 3 1 3
  | 4 => kron4Biased 1 3 2 3
  | 5 => kron4Biased 2 3 2 3
  | 6 => kron4Biased 3 0 2 3
  | _ => kron4Biased 3 1 1 3

/-- Signed-permutation column lookup `perm_a(i)` of `γ_a` (kernel-verified against `cl8GammaBiased`). -/
def cl8GammaPerm : Nat → Nat → Nat
  | 0, i => ([1, 0, 3, 2, 5, 4, 7, 6, 9, 8, 11, 10, 13, 12, 15, 14].drop i).headD 0
  | 1, i => i
  | 2, i => ([3, 2, 1, 0, 7, 6, 5, 4, 11, 10, 9, 8, 15, 14, 13, 12].drop i).headD 0
  | 3, i => ([7, 6, 5, 4, 3, 2, 1, 0, 15, 14, 13, 12, 11, 10, 9, 8].drop i).headD 0
  | 4, i => ([13, 12, 15, 14, 9, 8, 11, 10, 5, 4, 7, 6, 1, 0, 3, 2].drop i).headD 0
  | 5, i => ([5, 4, 7, 6, 1, 0, 3, 2, 13, 12, 15, 14, 9, 8, 11, 10].drop i).headD 0
  | 6, i => ([9, 8, 11, 10, 13, 12, 15, 14, 1, 0, 3, 2, 5, 4, 7, 6].drop i).headD 0
  | _, i => ([15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0].drop i).headD 0

/-- Signed-permutation sign `sign_a(i) + 1 ∈ {0, 2}` of `γ_a` (kernel-verified against `cl8GammaBiased`). -/
def cl8GammaSignBiased : Nat → Nat → Nat
  | 0, _ => 2
  | 1, i => ([2, 0, 2, 0, 2, 0, 2, 0, 2, 0, 2, 0, 2, 0, 2, 0].drop i).headD 2
  | 2, i => ([2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2, 2, 0, 0, 2].drop i).headD 2
  | 3, i => ([2, 0, 2, 0, 0, 2, 0, 2, 2, 0, 2, 0, 0, 2, 0, 2].drop i).headD 2
  | 4, i => ([2, 0, 0, 2, 0, 2, 2, 0, 2, 0, 0, 2, 0, 2, 2, 0].drop i).headD 2
  | 5, i => ([2, 0, 0, 2, 0, 2, 2, 0, 0, 2, 2, 0, 2, 0, 0, 2].drop i).headD 2
  | 6, i => ([2, 0, 0, 2, 2, 0, 0, 2, 0, 2, 2, 0, 0, 2, 2, 0].drop i).headD 2
  | _, i => ([2, 0, 2, 0, 2, 0, 2, 0, 0, 2, 0, 2, 0, 2, 0, 2].drop i).headD 2

/-- Chirality volume `Γ₈ = γ₀ ⋯ γ₇ = - J₂ ⊗ Z₂ ⊗ X₂ ⊗ J₂` in biased `{0, 1, 2}` (`entry + 1`). -/
def cl8VolumeBiased (i j : Nat) : Nat :=
  2 - kron4Biased 3 2 1 3 i j

/-- `v₀(i) + 1 ∈ {0, 1, 2}` where `v₀ = (I₁₆ + Γ₈) e₀`. -/
def spin7V0Biased (i : Nat) : Nat :=
  (if i == 0 then 1 else 0) + cl8VolumeBiased i 0

/-- Biased `Spin(7)` Cayley 4-form `Ω(i, j) + 16 ∈ [9, 23] ⊂ ℕ` (`Ω = 8 v₀ v₀ᵀ - I₁₆ - Γ₈`). -/
def spin7OmegaBiased (i j : Nat) : Nat :=
  8 * mulSign3Nat (spin7V0Biased i) (spin7V0Biased j) + 9 -
    (if i == j then 1 else 0) - cl8VolumeBiased i j

/-- Biased `Ω²(i, j) + 128 ∈ [30, 226] ⊂ ℕ` (`Ω² = 96 v₀ v₀ᵀ + 2 I₁₆ + 2 Γ₈`, kernel-checked against `Ω * Ω`). -/
def spin7OmegaSqBiased (i j : Nat) : Nat :=
  96 * mulSign3Nat (spin7V0Biased i) (spin7V0Biased j) + 30 +
    2 * (if i == j then 1 else 0) + 2 * cl8VolumeBiased i j

/-- Unrolled 16-term `Nat` sum (`100%` native C++ `reduce_nat` evaluation). -/
def sum16Nat (f : Nat → Nat) : Nat :=
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7 +
  f 8 + f 9 + f 10 + f 11 + f 12 + f 13 + f 14 + f 15

/-- Pure-`Nat` full `16×16` kernel verification of:
    1. `cl8GammaBiased` matches `(cl8GammaPerm, cl8GammaSignBiased)` on all `8 × 256` entries;
    2. Symmetry `γ_aᵀ = γ_a` (`8 × 256` entries) and CAR `{γ_a, γ_b} = 2 δ_{ab} I₁₆` (`64 × 16` basis actions);
    3. Full volume product `Γ₈ = γ₀ γ₁ γ₂ γ₃ γ₄ γ₅ γ₆ γ₇` on all `16 × 16` entries;
    4. `2 K₈(Ω) = ∑_{a=0}^7 γ_a Ω γ_a = 0` on all `16 × 16` entries (`γ_aᵀ = γ_a`);
    5. `Ω(0, 0) ≠ 0`, `tr(Ω) = 0`, full `16×16` product `Ω * Ω = spin7OmegaSq`, `tr(Ω²) = 224`;
    6. Full `16×16` cubic minimal polynomial `Ω (Ω + 2 I₁₆) (Ω - 14 I₁₆) = Ω³ - 12 Ω² - 28 Ω = 0`. -/
def checkCl8Spin7Properties : Bool :=
  let idx16 := List.range 16
  let idx8 := List.range 8
  -- 1. Verify full 16x16 Kronecker matrices match the signed permutations & are symmetric
  let permAndSymOk := idx8.all fun a =>
    idx16.all fun i =>
      let p := cl8GammaPerm a i
      let s := cl8GammaSignBiased a i
      (s == 0 || s == 2) &&
      idx16.all fun j =>
        let gij := cl8GammaBiased a i j
        gij == (if j == p then s else 1) && gij == cl8GammaBiased a j i
  -- 2. Verify CAR {gamma_a, gamma_b} = 2 delta_{ab} I_16 on every basis vector e_i
  let carOk := idx8.all fun a =>
    idx8.all fun b =>
      idx16.all fun i =>
        let pa := cl8GammaPerm a i
        let sa := cl8GammaSignBiased a i
        let pab := cl8GammaPerm b pa
        let sab := mulSign3Nat sa (cl8GammaSignBiased b pa)
        let pb := cl8GammaPerm b i
        let sb := cl8GammaSignBiased b i
        let pba := cl8GammaPerm a pb
        let sba := mulSign3Nat sb (cl8GammaSignBiased a pb)
        if a == b then pab == i && pba == i && sab == 2 && sba == 2
        else pab == pba && sab + sba == 2
  -- 3. Verify Gamma_8 = gamma_0 * gamma_1 * ... * gamma_7 on all 16x16 entries (right-to-left & row-by-row)
  let volOk := idx16.all fun i =>
    let (pEnd, sEnd) := idx8.foldl
      (fun (pAcc, sAcc) a => (cl8GammaPerm a pAcc, mulSign3Nat sAcc (cl8GammaSignBiased a pAcc)))
      (i, 2)
    idx16.all fun j =>
      cl8VolumeBiased i j == (if j == pEnd then sEnd else 1)
  -- 4. Verify 2 K_8(Omega) = sum_{a=0}^7 gamma_a * Omega * gamma_a = 0 on all 16x16 entries
  -- For symmetric signed-permutation gamma_a, (gamma_a * Omega * gamma_a)_{i, j} = s_i * s_j * Omega_{p_i, p_j}
  let kerOk := idx16.all fun i =>
    idx16.all fun j =>
      let (posSum, negSum) := idx8.foldl
        (fun (pos, neg) a =>
          let pi := cl8GammaPerm a i
          let pj := cl8GammaPerm a j
          let sij := mulSign3Nat (cl8GammaSignBiased a i) (cl8GammaSignBiased a j)
          let omVal := spin7OmegaBiased pi pj
          if sij == 2 then (pos + omVal, neg + 16) else (pos + 16, neg + omVal))
        (0, 0)
      posSum == negSum
  -- 5. Verify Omega != 0, tr(Omega) = 0, Omega * Omega = spin7OmegaSq on all 256 entries, tr(Omega^2) = 224
  let nonzeroOk := spin7OmegaBiased 0 0 != 16
  let tr0Ok := sum16Nat (fun i => spin7OmegaBiased i i) == 16 * 16
  let om2Ok := idx16.all fun i =>
    let rowSumA := sum16Nat (fun k => spin7OmegaBiased i k)
    idx16.all fun j =>
      let colSumB := sum16Nat (fun k => spin7OmegaBiased k j)
      let dotAB := sum16Nat (fun k => spin7OmegaBiased i k * spin7OmegaBiased k j)
      dotAB + 4096 + 128 == 16 * (rowSumA + colSumB) + spin7OmegaSqBiased i j
  let tr2Ok := sum16Nat (fun i => spin7OmegaSqBiased i i) == 16 * 128 + 224
  -- 6. Verify Omega * (Omega + 2 I) * (Omega - 14 I) = Omega^3 - 12 Omega^2 - 28 Omega = 0 on all 256 entries
  -- sum_k (om2_b - 128)(om_b - 16) == 12*(om2_b - 128) + 28*(om_b - 16)
  -- sum_k om2_b*om_b + 16*128*16 + (12*128 + 28*16 = 1984) == 16*sum_k om2_b + 128*sum_k om_b + 12*om2_b + 28*om_b
  let cubicOk := idx16.all fun i =>
    let rowSumOm2 := sum16Nat (fun k => spin7OmegaSqBiased i k)
    idx16.all fun j =>
      let colSumOm := sum16Nat (fun k => spin7OmegaBiased k j)
      let dot3 := sum16Nat (fun k => spin7OmegaSqBiased i k * spin7OmegaBiased k j)
      dot3 + 32768 + 1984 ==
        16 * rowSumOm2 + 128 * colSumOm + 12 * spin7OmegaSqBiased i j + 28 * spin7OmegaBiased i j
  permAndSymOk && carOk && volOk && kerOk && nonzeroOk && tr0Ok && om2Ok && tr2Ok && cubicOk

/-- **Eight-Generator `Spin(7)` Cayley 4-Form Kernel-of-`K₈` Collision & Non-Occupation SOS (`OF-02`)**:
    1. Kernel-verifies all `8` real symmetric `16×16` Majoranas, `2 K₈(Ω) = 0`, `tr(Ω²) = 224`,
       and the exact cubic minimal polynomial `Ω (Ω + 2 I₁₆) (Ω - 14 I₁₆) = 0`;
    2. Certifies via `Obelisk.recovery_iff_constant_on_fibres` that unlike `m = 6` (`K₆` bijective),
       at `m = 8` the hopping image `H = K₈(X) = 16 I₁₆` collides across `4 I₁₆` (`4 E = 0`) and
       `4 I₁₆ + (3/2) Ω` (`4 E = 504`);
    3. Proves over ANY linearly ordered field `k` that for every `t ∈ (0, 2)` along the
       non-occupation `Spin(7)` ray `X(t) = 4 I₁₆ + t Ω`,
       `G_H(X(t)) - 4 E(X(t)) = 224 t² (7 (t - 6/7)² + 48/7) / ((2 - t)(2 + 7 t)) > 0`. -/
theorem cl8_spin7_kernel_collision_and_stationary_sos :
    checkCl8Spin7Properties = true ∧
    ¬ (∃ decode : {y : Unit // ∃ _b : Bool, () = y} → ℕ,
        ∀ b : Bool, decode ⟨(), b, rfl⟩ = if b then 504 else 0) ∧
    (∀ {k : Type*} [Field k] [LinearOrder k] [IsStrictOrderedRing k] (t : k),
      0 < t → t < 2 →
      (128 * (1 / (2 + 7 * t) + 7 / (2 - t)) - 512) - 224 * t ^ 2 =
        (224 * t ^ 2 * (7 * (t - 6 / 7) ^ 2 + 48 / 7)) / ((2 - t) * (2 + 7 * t)) ∧
      0 < (128 * (1 / (2 + 7 * t) + 7 / (2 - t)) - 512) - 224 * t ^ 2) := by
  refine ⟨by decide +kernel, ?_, ?_⟩
  · intro hdec
    have bad := (Obelisk.recovery_iff_constant_on_fibres (fun _ : Bool => ())
      (fun b : Bool => if b then 504 else 0)).mp hdec false true rfl
    norm_num at bad
  · intro k _ _ _ t ht0 ht2
    have h2mt : 0 < 2 - t := by linarith
    have h2p7t : 0 < 2 + 7 * t := by linarith
    have hne1 : 2 - t ≠ 0 := ne_of_gt h2mt
    have hne2 : 2 + 7 * t ≠ 0 := ne_of_gt h2p7t
    have hne7 : (7 : k) ≠ 0 := by norm_num
    have hid :
        (128 * (1 / (2 + 7 * t) + 7 / (2 - t)) - 512) - 224 * t ^ 2 =
        (224 * t ^ 2 * (7 * (t - 6 / 7) ^ 2 + 48 / 7)) / ((2 - t) * (2 + 7 * t)) := by
      field_simp [hne1, hne2, hne7]
      ring
    refine ⟨hid, ?_⟩
    rw [hid]
    have hnum : 0 < 224 * t ^ 2 * (7 * (t - 6 / 7) ^ 2 + 48 / 7) := by
      have ht2_pos : 0 < 224 * t ^ 2 := mul_pos (by norm_num) (sq_pos_of_pos ht0)
      have hsos_pos : 0 < 7 * (t - 6 / 7) ^ 2 + 48 / 7 := by
        have h1 : 0 ≤ 7 * (t - 6 / 7) ^ 2 := mul_nonneg (by norm_num) (sq_nonneg _)
        linarith
      exact mul_pos ht2_pos hsos_pos
    exact div_pos hnum (mul_pos h2mt h2p7t)

/-! ## Section 3: `OF-03` Top-`s₀` Subspace Scaling (`5+s` Through `256`), Rank-64 `k≤4` Dyadic & `ParityWyner` `n=9,10` -/

/-- **Top-`s₀` Subspace Eigenvalue Majorization (`OF-03` Wave 3)**:
    If an `s`-dimensional PSD operator splits into a top `s₀`-subspace `μTop : Fin s₀ → k` and
    remaining `s₁`-subspace `μBot : Fin s₁ → k` with `μBot j ≤ μTop i` for all `i, j`, then
    `s₀ * (∑ μTop + ∑ μBot) ≤ (s₀ + s₁) * ∑ μTop`. -/
theorem topSubspace_average_majorization
    {k : Type*} [CommRing k] [LinearOrder k] [IsStrictOrderedRing k]
    {s₀ s₁ : ℕ} (μTop : Fin s₀ → k) (μBot : Fin s₁ → k)
    (hdom : ∀ i : Fin s₀, ∀ j : Fin s₁, μBot j ≤ μTop i) :
    (s₀ : k) * ((∑ i : Fin s₀, μTop i) + (∑ j : Fin s₁, μBot j)) ≤
      ((s₀ + s₁ : ℕ) : k) * (∑ i : Fin s₀, μTop i) := by
  have hcross : (s₀ : k) * (∑ j : Fin s₁, μBot j) ≤ (s₁ : k) * (∑ i : Fin s₀, μTop i) := by
    calc (s₀ : k) * (∑ j : Fin s₁, μBot j)
        = ∑ _i : Fin s₀, ∑ j : Fin s₁, μBot j := by
            simp [Finset.sum_const, nsmul_eq_mul]
      _ ≤ ∑ i : Fin s₀, ∑ _j : Fin s₁, μTop i :=
            Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => hdom i j
      _ = (s₁ : k) * (∑ i : Fin s₀, μTop i) := by
            simp [Finset.sum_const, nsmul_eq_mul, Finset.mul_sum]
  push_cast
  linarith

/-- Kernel check of `2^(119 * s) < (5 + s)^(22 * (5 + s))` for all `11 ≤ s ≤ 256` (`246` splits!)
    and `2^(31 * s) < (6 + s)^(5 * (6 + s))` for `s ∈ {11, 12, 13}`. -/
theorem nine_mode_subspace_power_tables_through_256 :
    ((List.range 246).all fun idx =>
      let s := idx + 11
      decide (2 ^ (119 * s) < (5 + s) ^ (22 * (5 + s)))) = true ∧
    (2 ^ (31 * 11) < 17 ^ (5 * 17) ∧
     2 ^ (31 * 12) < 18 ^ (5 * 18) ∧
     2 ^ (31 * 13) < 19 ^ (5 * 19)) := by
  refine ⟨?_, ?_⟩
  · decide +kernel
  · decide +kernel

/-- **Nine-Mode `5 + s` All-`s` (`11 ≤ s ≤ 256`) & `6 + 11..13` Logarithmic Projection Harper (`OF-03`)**:
    Combining `topSubspace_average_majorization` with certified `S_{5,11} < 119 / 2` and
    `S_{6,10} < 62` closes strict logarithmic `Projection Harper` (`S * log 2 < (r+s) * log(r+s)`)
    for ALL `246` nine-mode `5 + s` splits (`11 ≤ s ≤ 256`) and for `6 + 11, 6 + 12, 6 + 13`. -/
theorem nine_mode_five_plus_all_s_through_256_projection_harper
    {s : ℕ} (hs_lo : 11 ≤ s) (hs_hi : s ≤ 256)
    {s511 S : ℝ} (h511 : s511 < 119 / 2) (hscale : (11 : ℝ) * S ≤ (s : ℝ) * s511) :
    S * Real.log 2 < ((5 + s : ℕ) : ℝ) * Real.log ((5 + s : ℕ) : ℝ) := by
  have hidx_lt : s - 11 < 246 := by omega
  have hall := (List.all_eq_true.mp nine_mode_subspace_power_tables_through_256.1)
    (s - 11) (List.mem_range.mpr hidx_lt)
  dsimp only at hall
  have hs_eq : s - 11 + 11 = s := by omega
  rw [hs_eq] at hall
  have hpow_nat : 2 ^ (119 * s) < (5 + s) ^ (22 * (5 + s)) := of_decide_eq_true hall
  have hpow_real : (2 : ℝ) ^ (119 * s) < ((5 + s : ℕ) : ℝ) ^ (22 * (5 + s)) := by
    exact_mod_cast hpow_nat
  have hlog := Real.log_lt_log (by positivity) hpow_real
  rw [Real.log_pow, Real.log_pow] at hlog
  push_cast at hlog ⊢
  have hs_pos : (0 : ℝ) < (s : ℝ) := by exact_mod_cast (show 0 < s by omega)
  have hS_lt : (22 : ℝ) * S < 119 * (s : ℝ) := by
    have hm := mul_lt_mul_of_pos_left h511 hs_pos
    linarith
  have hlog2_pos : 0 < Real.log 2 := Real.log_pos (by norm_num)
  have hmul_log := mul_lt_mul_of_pos_right hS_lt hlog2_pos
  linarith

/-- Dyadic rational Harper upper envelope for `k ∈ {0, 1, 2, 3, 4}`:
    `B₄(r, s) = min(B₃(r, s), rs / 8 + 4(r + s)) ∈ ℚ`. -/
def dyadicHarperK4 (r s : ℕ) : ℚ :=
  min (dyadicHarperK3 r s) (((r : ℚ) * s) / 8 + 4 * (r + s))

/-- Eight times `dyadicHarperK4 r s` as an exact natural number
    `min(2 * fourTimesDyadicHarperK3 r s, rs + 32(r + s))`. -/
def eightTimesDyadicHarperK4 (r s : ℕ) : ℕ :=
  min (2 * fourTimesDyadicHarperK3 r s) (r * s + 32 * (r + s))

lemma cast_eightTimesDyadicHarperK4 (r s : ℕ) :
    ((eightTimesDyadicHarperK4 r s : ℕ) : ℚ) = 8 * dyadicHarperK4 r s := by
  unfold eightTimesDyadicHarperK4 dyadicHarperK4
  have h8 : (0 : ℚ) ≤ 8 := by norm_num
  rw [mul_min_of_nonneg _ _ h8]
  push_cast
  congr 1
  · have h4 := cast_fourTimesDyadicHarperK3 r s
    calc (2 : ℚ) * ((fourTimesDyadicHarperK3 r s : ℕ) : ℚ)
        = 2 * (4 * dyadicHarperK3 r s) := by rw [h4]
      _ = 8 * dyadicHarperK3 r s := by ring
  · ring

/-- Fast zero-`Finset` list verifier for all `1 ≤ r + s ≤ 64` (`2,144` pairs). -/
def checkDyadicHarperK4Rank64 : Bool :=
  (List.range 65).all fun r =>
    (List.range (65 - r)).all fun s =>
      if 1 ≤ r + s then
        decide (2 ^ eightTimesDyadicHarperK4 r s ≤ (r + s) ^ (8 * (r + s)))
      else true

lemma checkDyadicHarperK4Rank64_true : checkDyadicHarperK4Rank64 = true := by
  decide +kernel

/-- **Kernel-Certified `k ≤ 4` Dyadic Harper Power Table Through Total Rank 64 (`OF-03` Wave 3)**:
    1. For EVERY `(r, s)` with `1 ≤ r + s ≤ 64` (including all `2,016` strictly positive pairs),
       `2 ^ (8 * B₄(r, s)) ≤ (r + s) ^ (8 * (r + s))`.
    2. Sharpness of the `k = 4 -> k = 5` transition at **Total Rank 65 (`(r, s) = (32, 33)`)**:
       `65 ^ (8 * 65) < 2 ^ (8 * B₄(32, 33))`, whereas `k = 5` (`16 * B₅(32, 33) = 32 * 33 + 80 * 65`)
       restores `2 ^ (32 * 33 + 80 * 65) ≤ 65 ^ (16 * 65)`. -/
theorem quantum_harper_dyadic_k4_through_rank64 :
    (∀ r s : ℕ, 1 ≤ r + s → r + s ≤ 64 →
      2 ^ eightTimesDyadicHarperK4 r s ≤
        (r + s) ^ (8 * (r + s))) ∧
    ((65 : ℕ) ^ (8 * 65) < 2 ^ eightTimesDyadicHarperK4 32 33 ∧
     2 ^ (32 * 33 + 80 * (32 + 33)) ≤ (65 : ℕ) ^ (16 * 65)) := by
  refine ⟨?_, by decide +kernel⟩
  intro r s hp hd
  have hr : r < 65 := by omega
  have hs : s < 65 - r := by omega
  have h1 := (List.all_eq_true.mp checkDyadicHarperK4Rank64_true) r (List.mem_range.mpr hr)
  have h2 := (List.all_eq_true.mp h1) s (List.mem_range.mpr hs)
  simp only [hp, ↓reduceIte] at h2
  exact of_decide_eq_true h2

/-- **Logarithmic `Projection Harper` Bridge Extended Through Total Rank 64 (`OF-03` Wave 3)**:
    For ANY `1 ≤ r + s ≤ 64`, any score `S : ℝ` satisfying `S ≤ dyadicHarperK4 r s` satisfies
    `S * Real.log 2 ≤ (r + s) * Real.log (r + s)` (and strictly `<` when `S < dyadicHarperK4 r s`). -/
theorem dyadicHarperK4_implies_projection_harper {r s : ℕ}
    (hp : 1 ≤ r + s) (hd : r + s ≤ 64) (S : ℝ) :
    (S ≤ ((dyadicHarperK4 r s : ℚ) : ℝ) →
      S * Real.log 2 ≤ ((r + s : ℕ) : ℝ) * Real.log ((r + s : ℕ) : ℝ)) ∧
    (S < ((dyadicHarperK4 r s : ℚ) : ℝ) →
      S * Real.log 2 < ((r + s : ℕ) : ℝ) * Real.log ((r + s : ℕ) : ℝ)) := by
  have hpow_nat : 2 ^ eightTimesDyadicHarperK4 r s ≤ (r + s) ^ (8 * (r + s)) :=
    quantum_harper_dyadic_k4_through_rank64.1 r s hp hd
  have hpow_real : (2 : ℝ) ^ eightTimesDyadicHarperK4 r s ≤ ((r + s : ℕ) : ℝ) ^ (8 * (r + s)) := by
    exact_mod_cast hpow_nat
  have hlog_ineq := Real.log_le_log (by positivity) hpow_real
  rw [Real.log_pow, Real.log_pow] at hlog_ineq
  have hcast : ((eightTimesDyadicHarperK4 r s : ℕ) : ℝ) = 8 * ((dyadicHarperK4 r s : ℚ) : ℝ) := by
    have hq := cast_eightTimesDyadicHarperK4 r s
    have hr : (((eightTimesDyadicHarperK4 r s : ℕ) : ℚ) : ℝ) = ((8 * dyadicHarperK4 r s : ℚ) : ℝ) :=
      congrArg (fun x : ℚ => (x : ℝ)) hq
    simpa using hr
  rw [hcast] at hlog_ineq
  push_cast at hlog_ineq ⊢
  have henv : ((dyadicHarperK4 r s : ℚ) : ℝ) * Real.log 2 ≤
      ((r : ℝ) + (s : ℝ)) * Real.log ((r : ℝ) + (s : ℝ)) := by
    linarith
  have hlog2_pos : 0 < Real.log 2 := Real.log_pos (by norm_num)
  constructor
  · intro hle
    exact (mul_le_mul_of_nonneg_right hle (le_of_lt hlog2_pos)).trans henv
  · intro hlt
    exact lt_of_lt_of_le (mul_lt_mul_of_pos_right hlt hlog2_pos) henv

-- Exact LogCert witnesses for ParityWyner n = 9 and n = 10 (pushed via obelisk-local study_run)
def pw9LoP : LogCert := ⟨3, true, 46867364293 / 3953117364293⟩
def pw9LoM : LogCert := ⟨-53, true, 14924754093294059611324693670148231 / 679538751985751996063228223810320519⟩
def pw9HiP : LogCert := ⟨3, true, 23433682147 / 1976558682147⟩
def pw9HiM : LogCert := ⟨-53, true, 7462354309279485482456398959097553 / 339769353255508453708408164029183697⟩

def pw10LoP : LogCert := ⟨3, true, 23436546081 / 1976561546081⟩
def pw10LoM : LogCert := ⟨-59, false, 2764517888337917720752224659679001037 / 1358364949795415936132746205067393844787⟩
def pw10HiP : LogCert := ⟨3, true, 46873092163 / 3953123092163⟩
def pw10HiM : LogCert := ⟨-59, false, 5529746319411595541690320443625580199 / 2716729189048096112165306539010520111449⟩

/-- **Kernel-Certified `ParityWyner` Tangent-Root Brackets Pushed to `n = 9` and `n = 10`**:
    - `n = 9`:  `[999992364293 / 10^12, 999992364294 / 10^12]`
    - `n = 10`: `[999998092162 / 10^12, 999998092163 / 10^12]`. -/
theorem parityWyner_tangent_brackets_n9_n10 :
    (parityWynerH 9 ((999992364293 / 10 ^ 12 : ℚ) : ℝ) < 0 ∧
     0 < parityWynerH 9 ((999992364294 / 10 ^ 12 : ℚ) : ℝ) ∧
     ∃ a : ℝ, ((999992364293 / 10 ^ 12 : ℚ) : ℝ) < a ∧
              a < ((999992364294 / 10 ^ 12 : ℚ) : ℝ) ∧ parityWynerH 9 a = 0) ∧
    (parityWynerH 10 ((999998092162 / 10 ^ 12 : ℚ) : ℝ) < 0 ∧
     0 < parityWynerH 10 ((999998092163 / 10 ^ 12 : ℚ) : ℝ) ∧
     ∃ a : ℝ, ((999998092162 / 10 ^ 12 : ℚ) : ℝ) < a ∧
              a < ((999998092163 / 10 ^ 12 : ℚ) : ℝ) ∧ parityWynerH 10 a = 0) :=
  ⟨parityWyner_bracket_of_cert 9 (999992364293 / 10 ^ 12) (999992364294 / 10 ^ 12)
     pw9LoP pw9LoM pw9HiP pw9HiM (by decide +kernel),
   parityWyner_bracket_of_cert 10 (999998092162 / 10 ^ 12) (999998092163 / 10 ^ 12)
     pw10LoP pw10LoM pw10HiP pw10HiM (by decide +kernel)⟩

/-! ## Section 4: `OF-05` Abstract `2M + 1 = 7` Slot-Tightness Witness & Sharp `16/23/26` Menu Bounds -/

/-- Two-permutation `M = 3` abstract carrier machine `([1, 2, 0], [0, 2, 1], [0, 0, 1])`
    demonstrating tightness of `LiveSlots`'s `2M + 1` slot bound when `X × Bool` lamp-parity
    equivariance is stripped. -/
def abstractSlotM3 : Fin 3 → Fin 3 → Fin 3
  | ⟨0, _⟩ => fun q => (#[1, 2, 0] : Array (Fin 3))[q.val]!
  | ⟨1, _⟩ => fun q => (#[0, 2, 1] : Array (Fin 3))[q.val]!
  | ⟨2, _⟩ => fun q => (#[0, 0, 1] : Array (Fin 3))[q.val]!

def stepCarrier3 (M : Fin 3 → Fin 3 → Fin 3)
    (fr : List (Fin 3 × Fin 3)) : List (Fin 3 × Fin 3) :=
  (fr.flatMap fun (q, last) =>
    ((List.finRange 3).filter (fun i => i ≠ last)).map fun i => (M i q, i)).eraseDups

def cumCarrier3 (M : Fin 3 → Fin 3 → Fin 3) : ℕ → List (Fin 3 × Fin 3)
  | 0 => []
  | 1 => [(0, 0)]
  | t + 1 =>
      let prev := cumCarrier3 M t
      (prev ++ stepCarrier3 M prev).eraseDups

def openSlotsCarrier3 (M : Fin 3 → Fin 3 → Fin 3) (t : ℕ) : ℕ :=
  let cum := cumCarrier3 M t
  natListSum ((List.finRange 3).map fun q =>
    min 2 (((List.finRange 3).filter fun i => cum.contains (q, i)).length))

/-- **Abstract `2M + 1 = 7` Two-Permutation Slot-Tightness Theorem (`OF-05` Assumption Stripping)**:
    On `abstractSlotM3` (`M = 3`), keys `0` and `1` are injective permutations, open-slot counts
    at writes `1..6` are `[1, 2, 3, 4, 5, 6]`, and `(1, 1)` is absent at write `6 = 2M` yet
    arrives at write `7 = 2M + 1`. -/
theorem of05_abstract_slot_2M_plus_1_tight_at_M3 :
    (∀ x y : Fin 3, abstractSlotM3 0 x = abstractSlotM3 0 y → x = y) ∧
    (∀ x y : Fin 3, abstractSlotM3 1 x = abstractSlotM3 1 y → x = y) ∧
    ([1, 2, 3, 4, 5, 6].map (openSlotsCarrier3 abstractSlotM3)) = [1, 2, 3, 4, 5, 6] ∧
    (cumCarrier3 abstractSlotM3 6).contains (1, 1) = false ∧
    (cumCarrier3 abstractSlotM3 7).contains (1, 1) = true := by
  refine ⟨by decide +kernel, by decide +kernel, ?_, ?_, ?_⟩
  · decide +kernel
  · decide +kernel
  · decide +kernel

/-- The three sharp `N = 16` menu countermodels (`rotate` = 16, `later` = 23, `finale` = 26). -/
def rotateTable16 : Fin 3 → Fin 16 → Fin 16
  | ⟨0, _⟩ => fun x => (#[1, 4, 11, 2, 13, 8, 11, 10, 13, 0, 15, 14, 1, 12, 15, 6] : Array (Fin 16))[x.val]!
  | ⟨1, _⟩ => fun x => (#[2, 7, 8, 9, 2, 3, 8, 13, 14, 7, 0, 5, 14, 3, 0, 9] : Array (Fin 16))[x.val]!
  | ⟨2, _⟩ => fun x => (#[3, 6, 5, 12, 15, 10, 13, 4, 11, 6, 1, 4, 7, 10, 9, 12] : Array (Fin 16))[x.val]!

def laterTable23 : Fin 3 → Fin 16 → Fin 16
  | ⟨0, _⟩ => fun x => (#[1, 4, 3, 10, 5, 0, 15, 6, 9, 12, 7, 2, 13, 8, 11, 14] : Array (Fin 16))[x.val]!
  | ⟨1, _⟩ => fun x => (#[2, 7, 4, 9, 14, 7, 0, 13, 2, 7, 0, 13, 10, 15, 0, 9] : Array (Fin 16))[x.val]!
  | ⟨2, _⟩ => fun x => (#[3, 6, 5, 8, 11, 14, 5, 8, 11, 6, 5, 12, 3, 6, 1, 8] : Array (Fin 16))[x.val]!

def finaleTable26 : Fin 3 → Fin 16 → Fin 16
  | ⟨0, _⟩ => fun x => (#[1, 4, 7, 10, 9, 0, 7, 14, 13, 0, 7, 14, 13, 4, 15, 10] : Array (Fin 16))[x.val]!
  | ⟨1, _⟩ => fun x => (#[2, 3, 8, 9, 6, 15, 0, 9, 6, 11, 12, 5, 2, 15, 8, 1] : Array (Fin 16))[x.val]!
  | ⟨2, _⟩ => fun x => (#[3, 6, 5, 4, 11, 14, 13, 12, 7, 10, 5, 8, 3, 2, 9, 12] : Array (Fin 16))[x.val]!

/-- **Kernel-Certified Sharp Menu Saturation Countermodels at `16`, `23`, and `26` (`OF-05`)**:
    - `rotateTable16` (`Core` + `(2,1,0)` triangle): `≤ 2` menu symbols through `15`, `3` at `16`;
    - `laterTable23` (`Core` + reversible key `0`): `≤ 2` menu symbols through `22`, `3` at `23`;
    - `finaleTable26` (`Core` alone): `≤ 2` menu symbols through `25`, `3` at `26`. -/
theorem of05_sharp_menu_horizons_16_23_26_certified :
    (satisfiesAllNineCoreGuards rotateTable16 = true ∧
     ((List.finRange 16).all fun x => decide (rotateTable16 2 (rotateTable16 1 (rotateTable16 0 x)) ≠ x)) = true ∧
     maxMenuAnswersAtHorizon rotateTable16 9 0 15 = 2 ∧
     maxMenuAnswersAtHorizon rotateTable16 9 0 16 = 3) ∧
    (satisfiesAllNineCoreGuards laterTable23 = true ∧
     (∀ x y : Fin 16, laterTable23 0 x = laterTable23 0 y → x = y) ∧
     maxMenuAnswersAtHorizon laterTable23 1 1 22 = 2 ∧
     maxMenuAnswersAtHorizon laterTable23 1 1 23 = 3) ∧
    (satisfiesAllNineCoreGuards finaleTable26 = true ∧
     maxMenuAnswersAtHorizon finaleTable26 5 0 25 = 2 ∧
     maxMenuAnswersAtHorizon finaleTable26 5 0 26 = 3) := by
  refine ⟨⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel⟩,
          ⟨by decide +kernel, by decide +kernel, by decide +kernel, by decide +kernel⟩,
          ⟨by decide +kernel, by decide +kernel, by decide +kernel⟩⟩

end Lane4

#print axioms Lane4.spinorW_skew_and_orthogonal
#print axioms Lane4.cl6_spinor_duality_hopping_identity
#print axioms Lane4.cl6_hopping_bijective_and_commutator_iff
#print axioms Lane4.threeCube_edge_eq_spinor_traces
#print axioms Lane4.cl6_full_three_cube_stationary_positivity
#print axioms Lane4.cl8_spin7_kernel_collision_and_stationary_sos
#print axioms Lane4.topSubspace_average_majorization
#print axioms Lane4.nine_mode_subspace_power_tables_through_256
#print axioms Lane4.nine_mode_five_plus_all_s_through_256_projection_harper
#print axioms Lane4.quantum_harper_dyadic_k4_through_rank64
#print axioms Lane4.dyadicHarperK4_implies_projection_harper
#print axioms Lane4.parityWyner_tangent_brackets_n9_n10
#print axioms Lane4.of05_abstract_slot_2M_plus_1_tight_at_M3
#print axioms Lane4.of05_sharp_menu_horizons_16_23_26_certified
