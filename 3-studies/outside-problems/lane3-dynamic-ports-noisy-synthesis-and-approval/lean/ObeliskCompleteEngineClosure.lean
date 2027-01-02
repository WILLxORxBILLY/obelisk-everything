import DynamicPortMediatedWitnessing
import NoisyUseSynthesisAndImpurityBounds
import StatefulApprovalAutomaton
import ObeliskAlgorithmForcedSynthesis
import ObeliskDeepEngineSynthesis

set_option autoImplicit false

namespace Lane3.ObeliskCompleteClosure

/-!
# Breakthrough 7: Complete 18/18 Obelisk Engine Closure (`analyze`/`dynamics` CP-Indivisibility, `science_gluing` Kramers-Wannier Spin Networks, `links` `J`-Dual Transport, `Sign` Selector & Parity/Join Dichotomy, and Exact Probe-Impurity ANOVA)

Kernelizes five Wave-3 breakthroughs discovered by driving 100% (`18 / 18`) of `obelisk-core`'s
registered operations (`30` hash-locked steps) and `25` hash-pinned `obelisk-local` receipts:

1. **Universal Coarse `Comp10.approvalClass` Markov Indivisibility & Krylov Blindness**
   (`analyze` + `dynamics` × `StatefulApproval`):
   - Under any stochastic `Approval` event stream with confirmed-call rate `0 < α < 1` and refresh
     rate `0 < ρ < 1`, collapsing the 6-state `Comp10.Approval` Markov chain to its 3-class
     `Comp10.approvalClass` quotient (`{allow}`, `{deny, expired}`, `{askOnce, askAlways, scoped}`)
     breaks lumpability, admits a **unique** `3 × 3` linear divider `X(α, ρ)` satisfying `G(2) = X G(1)`,
     and forces its `(0, 2)` entry strictly negative:
     `X(α, ρ)₀₂ = - α ρ (1 - ρ) / ((2 - ρ)(3 - α)) < 0` (`-3/140` at `α = 1/2, ρ = 1/4`) —
     proving **universal non-Markovian CP-indivisibility** alongside all-horizon Krylov blindness
     between `askAlways` and `scoped` (`blind_dimension ≥ 1`).

2. **Two-Port Ising Spin-Network Gluing, Kramers-Wannier Series–Parallel Homomorphism, Antiferromagnetic
   Sign-Reversal Blindness, & `r² ≠ 2/3` `Y`–`Δ` Obstruction** (`science_gluing` × `T110`):
   - Proves Kramers-Wannier duality `kwDual c = (1 - c) / (1 + c)` is an exact involution intertwining
     parallel gluing `(x + y) / (1 + x y)` with series gluing `x * y`.
   - Proves from the exact 4-spin Boltzmann partition sums that `starSpinCorr r = r²` whereas
     `triSpinCorr r = r / (1 - r + r²)` (`1/4` vs `2/3` at `r = 1/2`), strictly separating Star from
     Triangle for all `r ∈ (-1, 1) \ {0}`, **reversing correlation sign** (`starSpinCorr r > 0` vs
     `triSpinCorr r < 0`) across the entire antiferromagnetic regime `r ∈ (-1, 0)`, and obstructing
     any rational `Y`–`Δ` tuning `starSpinCorr r = triSpinCorr (1/2)` over `ℚ` (`r² ≠ 2/3`).

3. **`J`-Conjugation Determinant-Dual Link Transport & Record Invariance** (`Projective.swift:links`):
   - Proves `J (M⁻¹)ᵀ Jᵀ = (det M)⁻¹ M = linkDual M` for every invertible `2 × 2` matrix `M`,
     multiplicative functoriality `linkDual (M₂ M₁) = linkDual M₂ · linkDual M₁`, and exact quadratic
     record preservation `transportRecord (linkDual M) R = transportRecord M R` whenever `(det M)² = 1`
     (covering all `SL₂(k)` parallel-transport links and all `Traceless2` reflection chains).

4. **Obelisk Signed Exchange Selector & XOR Parity vs Persistent OR-Join Dichotomy**
   (`Sign.swift:Exchange.choose` + `composition_trace`):
   - Proves functional completeness of `obeliskChoose p y n = xor n (p && xor y n)` and strict
     factorization incomparability between `xorParity` (`T110`) and `persistentOrJoin` (`Approval`
     state monoid), with `(xorParity, persistentOrJoin)` uniquely decoding length-2 Hamming weight.

5. **Exact Probe-Impurity ANOVA Variance Decomposition & Balanced `χ²` Information Gain**
   (`science_information` + `NoisySynthesis`):
   - Proves `globalCrossImpurity K₁ Q - globalCrossImpurity K Q = probePosteriorVariance K Q ≥ 0`,
     characterizing zero impurity drop by conditional independence `p(i | o₁, o₂) = p(i | o₁)`, and
     proving `χ²(K, Q) - χ²(K₁, Q) = n * probePosteriorVariance K Q ≥ 0` on balanced `n`-tag targets.
-/

/-! ## Section 1: Universal Coarse `Comp10.approvalClass` Markov Indivisibility (`analyze` + `dynamics`) -/

/-- Explicit `3 × 3` matrix over `k` for coarse `Comp10.approvalClass` Markov transition & divider algebra. -/
@[ext]
structure Mat3 (k : Type*) where
  m00 : k
  m01 : k
  m02 : k
  m10 : k
  m11 : k
  m12 : k
  m20 : k
  m21 : k
  m22 : k
  deriving DecidableEq, Repr

namespace Mat3

def id {k : Type*} [Zero k] [One k] : Mat3 k :=
  ⟨1, 0, 0, 0, 1, 0, 0, 0, 1⟩

def mul {k : Type*} [Ring k] (A B : Mat3 k) : Mat3 k :=
  ⟨A.m00 * B.m00 + A.m01 * B.m10 + A.m02 * B.m20,
   A.m00 * B.m01 + A.m01 * B.m11 + A.m02 * B.m21,
   A.m00 * B.m02 + A.m01 * B.m12 + A.m02 * B.m22,
   A.m10 * B.m00 + A.m11 * B.m10 + A.m12 * B.m20,
   A.m10 * B.m01 + A.m11 * B.m11 + A.m12 * B.m21,
   A.m10 * B.m02 + A.m11 * B.m12 + A.m12 * B.m22,
   A.m20 * B.m00 + A.m21 * B.m10 + A.m22 * B.m20,
   A.m20 * B.m01 + A.m21 * B.m11 + A.m22 * B.m21,
   A.m20 * B.m02 + A.m21 * B.m12 + A.m22 * B.m22⟩

def app {k : Type*} [Ring k] (A : Mat3 k) (u : Fin 3 → k) : Fin 3 → k
  | 0 => A.m00 * u 0 + A.m01 * u 1 + A.m02 * u 2
  | 1 => A.m10 * u 0 + A.m11 * u 1 + A.m12 * u 2
  | 2 => A.m20 * u 0 + A.m21 * u 1 + A.m22 * u 2

lemma mul_assoc_mat3 {k : Type*} [CommRing k] (A B C : Mat3 k) :
    (A.mul B).mul C = A.mul (B.mul C) := by
  ext <;> dsimp [mul] <;> ring

lemma mul_id_mat3 {k : Type*} [CommRing k] (A : Mat3 k) :
    A.mul Mat3.id = A := by
  ext <;> dsimp [mul, id] <;> ring

/-- Entrywise nonnegativity (column-stochastic divider feasibility necessary condition). -/
def Nonneg (X : Mat3 ℚ) : Prop :=
  0 ≤ X.m00 ∧ 0 ≤ X.m01 ∧ 0 ≤ X.m02 ∧
  0 ≤ X.m10 ∧ 0 ≤ X.m11 ∧ 0 ≤ X.m12 ∧
  0 ≤ X.m20 ∧ 0 ≤ X.m21 ∧ 0 ≤ X.m22

end Mat3

/-- 6-state column-stochastic `Approval` transition step under confirmed-call rate `α` and refresh rate `ρ`
    (state order `0:allow, 1:deny, 2:askOnce, 3:askAlways, 4:scoped, 5:expired`). -/
def approvalMarkovStep (α ρ : ℚ) (v : Fin 6 → ℚ) : Fin 6 → ℚ
  | 0 => v 0 + ρ * v 5
  | 1 => v 1 + α * v 2
  | 2 => (1 - α) * v 2
  | 3 => v 3
  | 4 => v 4
  | 5 => (1 - ρ) * v 5

/-- `k`-step iterated stochastic `Approval` evolution. -/
def approvalMarkovIter (α ρ : ℚ) : ℕ → (Fin 6 → ℚ) → (Fin 6 → ℚ)
  | 0, v => v
  | k + 1, v => approvalMarkovStep α ρ (approvalMarkovIter α ρ k v)

/-- Coarse 3-class `Comp10.approvalClass` readout `R`:
    `0 ↦ allow (0)`, `1 ↦ blocked {deny (1), expired (5)}`, `2 ↦ interactive {askOnce (2), askAlways (3), scoped (4)}`. -/
def coarseApprovalRead (v : Fin 6 → ℚ) : Fin 3 → ℚ
  | 0 => v 0
  | 1 => v 1 + v 5
  | 2 => v 2 + v 3 + v 4

/-- Uniform within-class preparation `J` (`analyze.py` lines 79–80, satisfying `R J = I₃`). -/
def coarseApprovalLift (u : Fin 3 → ℚ) : Fin 6 → ℚ
  | 0 => u 0
  | 1 => u 1 / 2
  | 2 => u 2 / 3
  | 3 => u 2 / 3
  | 4 => u 2 / 3
  | 5 => u 1 / 2

/-- Coarse 1-step transition matrix `G(1) = R P J` (`dynamics.py` `G_s` at `s = 1`). -/
def coarseG1 (α ρ : ℚ) : Mat3 ℚ :=
  ⟨1, ρ / 2, 0,
   0, (2 - ρ) / 2, α / 3,
   0, 0, (3 - α) / 3⟩

/-- Coarse 2-step transition matrix `G(2) = R P² J` (`dynamics.py` `G_t` at `t = 2`). -/
def coarseG2 (α ρ : ℚ) : Mat3 ℚ :=
  ⟨1, (ρ * (2 - ρ)) / 2, 0,
   0, 1 - (ρ * (2 - ρ)) / 2, (α * (2 - α)) / 3,
   0, 0, 1 - (α * (2 - α)) / 3⟩

/-- Exact inverse `G(1)⁻¹` for `2 - ρ ≠ 0` and `3 - α ≠ 0`. -/
def coarseG1Inv (α ρ : ℚ) : Mat3 ℚ :=
  ⟨1, -ρ / (2 - ρ), (α * ρ) / ((2 - ρ) * (3 - α)),
   0, 2 / (2 - ρ), -(2 * α) / ((2 - ρ) * (3 - α)),
   0, 0, 3 / (3 - α)⟩

/-- Unique algebraic divider `X(α, ρ) = G(2) G(1)⁻¹`. -/
def coarseUniqueDivider (α ρ : ℚ) : Mat3 ℚ :=
  (coarseG2 α ρ).mul (coarseG1Inv α ρ)

/-- Pure Dirac distribution on `askAlways` (`idx = 3`). -/
def diracAskAlways (i : Fin 6) : ℚ :=
  if i = 3 then 1 else 0

/-- Pure Dirac distribution on `scoped` (`idx = 4`). -/
def diracScoped (i : Fin 6) : ℚ :=
  if i = 4 then 1 else 0

/-- **Universal Coarse `Comp10.approvalClass` Markov Indivisibility & Krylov Blindness (`analyze` + `dynamics`)**:
    For EVERY confirmed-call rate `0 < α < 1` and refresh rate `0 < ρ < 1`:
    1. `R J = I₃`, `coarseG1` represents `R P J`, and `coarseG2` represents `R P² J`.
    2. Coarse lumpability fails (`∃ v, R (P v) ≠ G(1) (R v)`).
    3. `coarseUniqueDivider α ρ` is the **unique** `3 × 3` matrix `X` satisfying `X * G(1) = G(2)`.
    4. `(coarseUniqueDivider α ρ).m02 = -(α * ρ * (1 - ρ)) / ((2 - ρ) * (3 - α)) < 0`
       (`= -3 / 140` at `α = 1/2, ρ = 1/4`), so **no entrywise-nonnegative divider exists**!
    5. `diracAskAlways ≠ diracScoped`, yet `R (P^k diracAskAlways) = R (P^k diracScoped)` across ALL `k : ℕ`! -/
theorem approval_coarse_markov_universal_indivisibility
    (α ρ : ℚ) (hα0 : 0 < α) (hα1 : α < 1) (hρ0 : 0 < ρ) (hρ1 : ρ < 1) :
    (∀ u : Fin 3 → ℚ, coarseApprovalRead (coarseApprovalLift u) = u) ∧
    (∀ u : Fin 3 → ℚ,
      (coarseG1 α ρ).app u = coarseApprovalRead (approvalMarkovStep α ρ (coarseApprovalLift u)) ∧
      (coarseG2 α ρ).app u =
        coarseApprovalRead (approvalMarkovStep α ρ (approvalMarkovStep α ρ (coarseApprovalLift u)))) ∧
    (∃ v : Fin 6 → ℚ,
      coarseApprovalRead (approvalMarkovStep α ρ v) ≠ (coarseG1 α ρ).app (coarseApprovalRead v)) ∧
    (∀ Y : Mat3 ℚ, Y.mul (coarseG1 α ρ) = coarseG2 α ρ ↔ Y = coarseUniqueDivider α ρ) ∧
    ((coarseUniqueDivider α ρ).m02 = -(α * ρ * (1 - ρ)) / ((2 - ρ) * (3 - α)) ∧
     (coarseUniqueDivider α ρ).m02 < 0 ∧
     (coarseUniqueDivider (1 / 2) (1 / 4)).m02 = -3 / 140 ∧
     ¬ ∃ Y : Mat3 ℚ, Mat3.Nonneg Y ∧ Y.mul (coarseG1 α ρ) = coarseG2 α ρ) ∧
    (diracAskAlways ≠ diracScoped ∧
     ∀ k : ℕ,
       coarseApprovalRead (approvalMarkovIter α ρ k diracAskAlways) =
         coarseApprovalRead (approvalMarkovIter α ρ k diracScoped)) := by
  have h2ρ_pos : 0 < 2 - ρ := by linarith
  have h3α_pos : 0 < 3 - α := by linarith
  have h2ρ_ne : 2 - ρ ≠ 0 := ne_of_gt h2ρ_pos
  have h3α_ne : 3 - α ≠ 0 := ne_of_gt h3α_pos
  have hinv_r : (coarseG1 α ρ).mul (coarseG1Inv α ρ) = Mat3.id := by
    ext <;> dsimp [coarseG1, coarseG1Inv, Mat3.mul, Mat3.id] <;> field_simp [h2ρ_ne, h3α_ne] <;> ring
  have hm02 : (coarseUniqueDivider α ρ).m02 = -(α * ρ * (1 - ρ)) / ((2 - ρ) * (3 - α)) := by
    dsimp [coarseUniqueDivider, coarseG2, coarseG1Inv, Mat3.mul]
    field_simp [h2ρ_ne, h3α_ne]
    ring
  have hm02_neg : (coarseUniqueDivider α ρ).m02 < 0 := by
    rw [hm02]
    have hnum_pos : 0 < α * ρ * (1 - ρ) := mul_pos (mul_pos hα0 hρ0) (by linarith)
    have hden_pos : 0 < (2 - ρ) * (3 - α) := mul_pos h2ρ_pos h3α_pos
    have hq_pos : 0 < (α * ρ * (1 - ρ)) / ((2 - ρ) * (3 - α)) := div_pos hnum_pos hden_pos
    linarith [show -(α * ρ * (1 - ρ)) / ((2 - ρ) * (3 - α)) =
                   -((α * ρ * (1 - ρ)) / ((2 - ρ) * (3 - α))) by ring]
  have hunique : ∀ Y : Mat3 ℚ, Y.mul (coarseG1 α ρ) = coarseG2 α ρ ↔ Y = coarseUniqueDivider α ρ := by
    intro Y
    constructor
    · intro hY
      calc Y = Y.mul Mat3.id := (Mat3.mul_id_mat3 Y).symm
        _ = Y.mul ((coarseG1 α ρ).mul (coarseG1Inv α ρ)) := by rw [hinv_r]
        _ = (Y.mul (coarseG1 α ρ)).mul (coarseG1Inv α ρ) := (Mat3.mul_assoc_mat3 _ _ _).symm
        _ = coarseUniqueDivider α ρ := by rw [hY]; rfl
    · rintro rfl
      dsimp [coarseUniqueDivider]
      rw [Mat3.mul_assoc_mat3]
      have hinv_l : (coarseG1Inv α ρ).mul (coarseG1 α ρ) = Mat3.id := by
        ext <;> dsimp [coarseG1, coarseG1Inv, Mat3.mul, Mat3.id] <;> field_simp [h2ρ_ne, h3α_ne] <;> ring
      rw [hinv_l, Mat3.mul_id_mat3]
  refine ⟨?_, ?_, ?_, hunique, ⟨hm02, hm02_neg, by norm_num [coarseUniqueDivider, coarseG2, coarseG1Inv, Mat3.mul], ?_⟩, ⟨?_, ?_⟩⟩
  · intro u
    funext c
    fin_cases c <;> dsimp [coarseApprovalRead, coarseApprovalLift] <;> ring
  · intro u
    constructor
    · funext c
      fin_cases c <;> dsimp [Mat3.app, coarseG1, coarseApprovalRead, approvalMarkovStep, coarseApprovalLift] <;> ring
    · funext c
      fin_cases c <;> dsimp [Mat3.app, coarseG2, coarseApprovalRead, approvalMarkovStep, coarseApprovalLift] <;> ring
  · -- Lumpability failure on pure `deny` `(0, 1, 0, 0, 0, 0)`: `R(P δ_deny) 0 = 0 ≠ ρ/2 = (G(1) (R δ_deny)) 0`
    refine ⟨fun i => if i = 1 then 1 else 0, ?_⟩
    intro heq
    have h0 := congrFun heq 0
    dsimp [coarseApprovalRead, approvalMarkovStep, Mat3.app, coarseG1] at h0
    linarith
  · rintro ⟨Y, hnn, hY⟩
    have heq := (hunique Y).mp hY
    rw [heq] at hnn
    linarith [hnn.2.2.1, hm02_neg]
  · intro h
    have h3 := congrFun h 3
    norm_num [diracAskAlways, diracScoped] at h3
  · intro k
    have hfixA : approvalMarkovIter α ρ k diracAskAlways = diracAskAlways := by
      induction k with
      | zero => rfl
      | succ m ih =>
        dsimp [approvalMarkovIter]
        rw [ih]
        funext i
        fin_cases i <;> norm_num [approvalMarkovStep, diracAskAlways]
    have hfixS : approvalMarkovIter α ρ k diracScoped = diracScoped := by
      clear hfixA
      induction k with
      | zero => rfl
      | succ m ih =>
        dsimp [approvalMarkovIter]
        rw [ih]
        funext i
        fin_cases i <;> norm_num [approvalMarkovStep, diracScoped]
    rw [hfixA, hfixS]
    funext c
    fin_cases c <;> norm_num [coarseApprovalRead, diracAskAlways, diracScoped]

/-! ## Section 2: Two-Port Ising Spin-Network Gluing & Kramers-Wannier Duality (`science_gluing` × `T110`) -/

/-- Series two-port spin correlation gluing `x * y` (`science.py:gluing` line 669). -/
def seriesGlue {k : Type*} [Mul k] (x y : k) : k := x * y

/-- Parallel two-port spin correlation gluing `(x + y) / (1 + x * y)` (`science.py:gluing` line 670). -/
def parallelGlue {k : Type*} [Field k] (x y : k) : k := (x + y) / (1 + x * y)

/-- Kramers-Wannier high/low-temperature duality `(1 - c) / (1 + c)` (`science.py:gluing` line 663). -/
def kwDual {k : Type*} [Field k] (c : k) : k := (1 - c) / (1 + c)

/-- **Kramers-Wannier Two-Port Gluing Involution & Series–Parallel Homomorphism (`science_gluing`)**:
    Over any field `k` with `(2 : k) ≠ 0`:
    1. `kwDual` is a strict involution wherever `1 + c ≠ 0`: `1 + kwDual c ≠ 0` and `kwDual (kwDual c) = c`.
    2. `kwDual` intertwines parallel gluing with series gluing and series gluing with parallel gluing:
       `kwDual (parallelGlue x y) = seriesGlue (kwDual x) (kwDual y)` and
       `kwDual (seriesGlue x y) = parallelGlue (kwDual x) (kwDual y)`. -/
theorem ising_gluing_kramers_wannier_duality
    {k : Type*} [Field k] (h2 : (2 : k) ≠ 0) :
    (∀ c : k, 1 + c ≠ 0 → 1 + kwDual c ≠ 0 ∧ kwDual (kwDual c) = c) ∧
    (∀ x y : k, 1 + x ≠ 0 → 1 + y ≠ 0 → 1 + x * y ≠ 0 →
      kwDual (parallelGlue x y) = seriesGlue (kwDual x) (kwDual y)) ∧
    (∀ x y : k, 1 + x ≠ 0 → 1 + y ≠ 0 → 1 + x * y ≠ 0 →
      kwDual (seriesGlue x y) = parallelGlue (kwDual x) (kwDual y)) := by
  have hfrac : ∀ u v : k, v ≠ 0 → (1 - u / v) / (1 + u / v) = (v - u) / (v + u) := by
    intro u v hv
    have hnum : 1 - u / v = (v - u) / v := one_sub_div hv
    have hden : 1 + u / v = (v + u) / v := one_add_div hv
    rw [hnum, hden, div_div_div_cancel_right₀ hv]
  refine ⟨?_, ?_, ?_⟩
  · intro c hc
    have hsum : 1 + kwDual c = 2 / (1 + c) := by
      dsimp [kwDual]
      rw [one_add_div hc]
      ring_nf
    have h1 : 1 + kwDual c ≠ 0 := by
      rw [hsum]; exact div_ne_zero h2 hc
    refine ⟨h1, ?_⟩
    change (1 - (1 - c) / (1 + c)) / (1 + (1 - c) / (1 + c)) = c
    rw [hfrac (1 - c) (1 + c) hc]
    have hnum2 : (1 + c) - (1 - c) = 2 * c := by ring
    have hden2 : (1 + c) + (1 - c) = 2 := by ring
    rw [hnum2, hden2, mul_div_cancel_left₀ c h2]
  · intro x y hx hy hxy
    dsimp [kwDual, parallelGlue, seriesGlue]
    rw [hfrac (x + y) (1 + x * y) hxy, div_mul_div_comm]
    congr 1 <;> ring
  · intro x y hx hy hxy
    dsimp [kwDual, parallelGlue, seriesGlue]
    have hxy_ne : (1 + x) * (1 + y) ≠ 0 := mul_ne_zero hx hy
    have hnum : (1 - x) / (1 + x) + (1 - y) / (1 + y) = (2 * (1 - x * y)) / ((1 + x) * (1 + y)) := by
      rw [div_add_div _ _ hx hy]
      congr 1; ring
    have hden : 1 + ((1 - x) / (1 + x)) * ((1 - y) / (1 + y)) = (2 * (1 + x * y)) / ((1 + x) * (1 + y)) := by
      rw [div_mul_div_comm, one_add_div hxy_ne]
      congr 1; ring
    rw [hnum, hden, div_div_div_cancel_right₀ hxy_ne,
        mul_div_mul_left (1 - x * y) (1 + x * y) h2]

/-- Binary Ising spin `±1` extracted from bit `b` of `prof : Fin 8` (`σ₀ = +1` gauge-fixed per `science.py:653`). -/
def spinBit (prof : Fin 8) (b : ℕ) : ℚ :=
  if ((prof.val >>> b) &&& 1) == 1 then -1 else 1

/-- Boltzmann weight on 3-leg Star `[(0,1),(0,2),(0,3)]` (`σ₀ = +1`) with uniform coupling `r`. -/
def starBoltzmannWeight (r : ℚ) (prof : Fin 8) : ℚ :=
  (1 + r * spinBit prof 0) * (1 + r * spinBit prof 1) * (1 + r * spinBit prof 2)

/-- Boltzmann weight on Triangle `[(1,2),(2,3),(3,1)]` (`σ₀ = +1` independent dummy) with uniform coupling `r`. -/
def triBoltzmannWeight (r : ℚ) (prof : Fin 8) : ℚ :=
  (1 + r * spinBit prof 0 * spinBit prof 1) *
  (1 + r * spinBit prof 1 * spinBit prof 2) *
  (1 + r * spinBit prof 2 * spinBit prof 0)

/-- Exact two-port spin correlation `⟨σ₁ σ₂⟩` on Star `[(0,1),(0,2),(0,3)]` (`science_gluing`). -/
def starSpinCorr (r : ℚ) : ℚ :=
  (∑ prof : Fin 8, starBoltzmannWeight r prof * (spinBit prof 0 * spinBit prof 1)) /
  (∑ prof : Fin 8, starBoltzmannWeight r prof)

/-- Exact two-port spin correlation `⟨σ₁ σ₂⟩` on Triangle `[(1,2),(2,3),(3,1)]` (`science_gluing`). -/
def triSpinCorr (r : ℚ) : ℚ :=
  (∑ prof : Fin 8, triBoltzmannWeight r prof * (spinBit prof 0 * spinBit prof 1)) /
  (∑ prof : Fin 8, triBoltzmannWeight r prof)

/-- Elementary 3-adic obstruction `(r : ℚ)² ≠ 2 / 3` (`(3r)² = 6` impossible in `ℚ`),
    proving no rational-weight Star network can reproduce the `r = 1/2` Triangle correlation `2/3`. -/
theorem not_exists_rat_sq_eq_two_thirds : ¬ ∃ r : ℚ, r ^ 2 = 2 / 3 := by
  rintro ⟨r, hr⟩
  let s : ℚ := 3 * r
  have hs : s ^ 2 = 6 := by
    dsimp [s]; linear_combination 9 * hr
  have hd_q : (s.den : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr s.den_nz
  have hdiv : ((s.num : ℚ) / (s.den : ℚ)) ^ 2 = 6 := by
    rw [Rat.num_div_den]; exact hs
  rw [div_pow, div_eq_iff (pow_ne_zero 2 hd_q)] at hdiv
  have hnum_abs : ((s.num.natAbs : ℚ) ^ 2) = (s.num : ℚ) ^ 2 := by
    rcases Int.natAbs_eq s.num with h | h
    · have hq : (s.num : ℚ) = ((s.num.natAbs : ℤ) : ℚ) := congrArg Int.cast h
      rw [hq, Int.cast_natCast]
    · have hq : (s.num : ℚ) = ((- (s.num.natAbs : ℤ) : ℤ) : ℚ) := congrArg Int.cast h
      rw [hq, Int.cast_neg, Int.cast_natCast]; ring
  rw [← hnum_abs] at hdiv
  have hnat : s.num.natAbs ^ 2 = 6 * s.den ^ 2 := by exact_mod_cast hdiv
  let a := s.num.natAbs
  let b := s.den
  -- Step 1: a² = 6 b² ≡ 0 (mod 3) forces 3 ∣ a
  have ha_mod : ((a % 3) * (a % 3)) % 3 = 0 := by
    calc ((a % 3) * (a % 3)) % 3 = (a * a) % 3 := (Nat.mul_mod a a 3).symm
      _ = (6 * (b * b)) % 3 := by
        have hm : a * a = 6 * (b * b) := by simpa [sq] using hnat
        rw [hm]
      _ = 0 := by omega
  have ha3 : a % 3 = 0 ∨ a % 3 = 1 ∨ a % 3 = 2 := by omega
  have ha0 : a % 3 = 0 := by
    rcases ha3 with h | h | h
    · exact h
    all_goals { rw [h] at ha_mod; simp at ha_mod }
  have hdvd_a : 3 ∣ a := Nat.dvd_of_mod_eq_zero ha0
  rcases hdvd_a with ⟨k, hk⟩
  -- Step 2: (3k)² = 6 b² ⟹ 3 k² = 2 b² ⟹ 2 (b%3)² ≡ 0 (mod 3) forces 3 ∣ b
  have hkb : 3 * (k * k) = 2 * (b * b) := by
    have hm : a * a = 6 * (b * b) := by simpa [sq] using hnat
    have hm2 : 9 * (k * k) = 6 * (b * b) := by rw [← hm, hk]; ring
    omega
  have hb_mod : (2 * ((b % 3) * (b % 3))) % 3 = 0 := by
    calc (2 * ((b % 3) * (b % 3))) % 3 = (2 * (b * b)) % 3 := by
          rw [Nat.mul_mod 2 (b * b) 3, Nat.mul_mod b b 3, ← Nat.mul_mod 2 ((b % 3) * (b % 3)) 3]
      _ = (3 * (k * k)) % 3 := by rw [← hkb]
      _ = 0 := by omega
  have hb3 : b % 3 = 0 ∨ b % 3 = 1 ∨ b % 3 = 2 := by omega
  have hb0 : b % 3 = 0 := by
    rcases hb3 with h | h | h
    · exact h
    all_goals { rw [h] at hb_mod; simp at hb_mod }
  have hdvd_b : 3 ∣ b := Nat.dvd_of_mod_eq_zero hb0
  have hdvd_gcd : 3 ∣ Nat.gcd a b := Nat.dvd_gcd ⟨k, hk⟩ hdvd_b
  rw [s.reduced.gcd_eq_one] at hdvd_gcd
  omega

private lemma sum_fin8 {f : Fin 8 → ℚ} :
    (∑ i : Fin 8, f i) = f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7 := by
  have h : (Finset.univ : Finset (Fin 8)) = {0, 1, 2, 3, 4, 5, 6, 7} := by decide
  rw [h]
  simp only [Finset.sum_insert, Finset.mem_insert, Finset.mem_singleton, Finset.sum_singleton,
             show (0 : Fin 8) ≠ 1 by decide, show (0 : Fin 8) ≠ 2 by decide,
             show (0 : Fin 8) ≠ 3 by decide, show (0 : Fin 8) ≠ 4 by decide,
             show (0 : Fin 8) ≠ 5 by decide, show (0 : Fin 8) ≠ 6 by decide,
             show (0 : Fin 8) ≠ 7 by decide, show (1 : Fin 8) ≠ 2 by decide,
             show (1 : Fin 8) ≠ 3 by decide, show (1 : Fin 8) ≠ 4 by decide,
             show (1 : Fin 8) ≠ 5 by decide, show (1 : Fin 8) ≠ 6 by decide,
             show (1 : Fin 8) ≠ 7 by decide, show (2 : Fin 8) ≠ 3 by decide,
             show (2 : Fin 8) ≠ 4 by decide, show (2 : Fin 8) ≠ 5 by decide,
             show (2 : Fin 8) ≠ 6 by decide, show (2 : Fin 8) ≠ 7 by decide,
             show (3 : Fin 8) ≠ 4 by decide, show (3 : Fin 8) ≠ 5 by decide,
             show (3 : Fin 8) ≠ 6 by decide, show (3 : Fin 8) ≠ 7 by decide,
             show (4 : Fin 8) ≠ 5 by decide, show (4 : Fin 8) ≠ 6 by decide,
             show (4 : Fin 8) ≠ 7 by decide, show (5 : Fin 8) ≠ 6 by decide,
             show (5 : Fin 8) ≠ 7 by decide, show (6 : Fin 8) ≠ 7 by decide,
             or_self, not_false_eq_true]
  ring

/-- **Star vs Triangle Ising Two-Port Spin-Correlation Blindness (`science_gluing` × `T110`)**:
    1. **Exact Boltzmann Partition Evaluation:** `starSpinCorr r = r² = seriesGlue r r`, while for all
       `r ∈ (-1, 1)`, `triSpinCorr r = parallelGlue r (r²) = r / (1 - r + r²)` (`1/4` vs `2/3` at `r = 1/2`).
    2. **Universal Non-Zero Separation:** For all `r ∈ (-1, 1)` with `r ≠ 0`, `starSpinCorr r ≠ triSpinCorr r`.
    3. **Antiferromagnetic Sign-Reversal Blindness:** For EVERY antiferromagnetic coupling `r ∈ (-1, 0)`,
       `0 < starSpinCorr r` (ferromagnetic hub-mediated correlation) whereas `triSpinCorr r < 0`
       (frustrated antiferromagnetic loop correlation), despite identical `K₃` pairwise `Meet` graphs!
    4. **Rational `Y`–`Δ` Obstruction:** `¬ ∃ r : ℚ, starSpinCorr r = triSpinCorr (1 / 2)`. -/
theorem star_vs_triangle_ising_spin_correlation_blindness :
    (∀ r : ℚ, starSpinCorr r = r ^ 2) ∧
    (∀ r : ℚ, -1 < r → r < 1 →
      triSpinCorr r = parallelGlue r (r ^ 2) ∧
      triSpinCorr r = r / (1 - r + r ^ 2)) ∧
    (starSpinCorr (1 / 2) = 1 / 4 ∧ triSpinCorr (1 / 2) = 2 / 3 ∧
     starSpinCorr (-1 / 2) = 1 / 4 ∧ triSpinCorr (-1 / 2) = -2 / 7) ∧
    (∀ r : ℚ, -1 < r → r < 1 → r ≠ 0 → starSpinCorr r ≠ triSpinCorr r) ∧
    (∀ r : ℚ, -1 < r → r < 0 → 0 < starSpinCorr r ∧ triSpinCorr r < 0) ∧
    (¬ ∃ r : ℚ, starSpinCorr r = triSpinCorr (1 / 2)) := by
  have hstar : ∀ r : ℚ, starSpinCorr r = r ^ 2 := by
    intro r
    dsimp [starSpinCorr]
    rw [sum_fin8, sum_fin8]
    dsimp [starBoltzmannWeight, spinBit]
    ring
  have hquad_pos : ∀ r : ℚ, 0 < 1 - r + r ^ 2 := by
    intro r
    have hsq : 1 - r + r ^ 2 = (r - 1 / 2) ^ 2 + 3 / 4 := by ring
    rw [hsq]
    linarith [sq_nonneg (r - 1 / 2)]
  have htri : ∀ r : ℚ, -1 < r → r < 1 →
      triSpinCorr r = parallelGlue r (r ^ 2) ∧ triSpinCorr r = r / (1 - r + r ^ 2) := by
    intro r hr_lo _hr_hi
    have h1r : 1 + r ≠ 0 := ne_of_gt (by linarith)
    have hq_ne : 1 - r + r ^ 2 ≠ 0 := ne_of_gt (hquad_pos r)
    have h1r3 : 1 + r ^ 3 ≠ 0 := by
      have hfac : 1 + r ^ 3 = (1 + r) * (1 - r + r ^ 2) := by ring
      rw [hfac]; exact mul_ne_zero h1r hq_ne
    have hraw : triSpinCorr r = (r + r ^ 2) / (1 + r ^ 3) := by
      dsimp [triSpinCorr]
      rw [sum_fin8, sum_fin8]
      dsimp [triBoltzmannWeight, spinBit]
      have hnum : (1 + r * 1 * 1) * (1 + r * 1 * 1) * (1 + r * 1 * 1) * (1 * 1) +
          (1 + r * -1 * 1) * (1 + r * 1 * 1) * (1 + r * 1 * -1) * (-1 * 1) +
          (1 + r * 1 * -1) * (1 + r * -1 * 1) * (1 + r * 1 * 1) * (1 * -1) +
          (1 + r * -1 * -1) * (1 + r * -1 * 1) * (1 + r * 1 * -1) * (-1 * -1) +
          (1 + r * 1 * 1) * (1 + r * 1 * -1) * (1 + r * -1 * 1) * (1 * 1) +
          (1 + r * -1 * 1) * (1 + r * 1 * -1) * (1 + r * -1 * -1) * (-1 * 1) +
          (1 + r * 1 * -1) * (1 + r * -1 * -1) * (1 + r * -1 * 1) * (1 * -1) +
          (1 + r * -1 * -1) * (1 + r * -1 * -1) * (1 + r * -1 * -1) * (-1 * -1) =
          8 * (r + r ^ 2) := by ring
      have hden : (1 + r * 1 * 1) * (1 + r * 1 * 1) * (1 + r * 1 * 1) +
          (1 + r * -1 * 1) * (1 + r * 1 * 1) * (1 + r * 1 * -1) +
          (1 + r * 1 * -1) * (1 + r * -1 * 1) * (1 + r * 1 * 1) +
          (1 + r * -1 * -1) * (1 + r * -1 * 1) * (1 + r * 1 * -1) +
          (1 + r * 1 * 1) * (1 + r * 1 * -1) * (1 + r * -1 * 1) +
          (1 + r * -1 * 1) * (1 + r * 1 * -1) * (1 + r * -1 * -1) +
          (1 + r * 1 * -1) * (1 + r * -1 * -1) * (1 + r * -1 * 1) +
          (1 + r * -1 * -1) * (1 + r * -1 * -1) * (1 + r * -1 * -1) =
          8 * (1 + r ^ 3) := by ring
      rw [hnum, hden]
      have h8 : (8 : ℚ) ≠ 0 := by norm_num
      field_simp [h1r3, h8]
    refine ⟨?_, ?_⟩
    · rw [hraw]; dsimp [parallelGlue]; ring_nf
    · rw [hraw, div_eq_div_iff h1r3 hq_ne]; ring
  have hvals : starSpinCorr (1 / 2) = 1 / 4 ∧ triSpinCorr (1 / 2) = 2 / 3 ∧
      starSpinCorr (-1 / 2) = 1 / 4 ∧ triSpinCorr (-1 / 2) = -2 / 7 := by
    rw [hstar (1 / 2), (htri (1 / 2) (by norm_num) (by norm_num)).2,
        hstar (-1 / 2), (htri (-1 / 2) (by norm_num) (by norm_num)).2]
    norm_num
  refine ⟨hstar, htri, hvals, ?_, ?_, ?_⟩
  · intro r hr_lo hr_hi hr0 heq
    rw [hstar r, (htri r hr_lo hr_hi).2] at heq
    have hq_ne : 1 - r + r ^ 2 ≠ 0 := ne_of_gt (hquad_pos r)
    have hpoly : r ^ 2 * (1 - r + r ^ 2) - r = 0 := by
      have hm := (eq_div_iff hq_ne).mp heq
      linarith
    have hfac : r * (r - 1) * (1 + r ^ 2) = 0 := by linear_combination hpoly
    have h1r2 : 1 + r ^ 2 ≠ 0 := ne_of_gt (by linarith [sq_nonneg r])
    have hr1 : r - 1 ≠ 0 := by linarith
    rcases mul_eq_zero.mp hfac with hrm | h2f
    · rcases mul_eq_zero.mp hrm with h0 | h1
      · exact hr0 h0
      · exact hr1 h1
    · exact h1r2 h2f
  · intro r hr_lo hr_neg
    rw [hstar r, (htri r hr_lo (by linarith)).2]
    refine ⟨sq_pos_of_ne_zero (ne_of_lt hr_neg), ?_⟩
    exact div_neg_of_neg_of_pos hr_neg (hquad_pos r)
  · rintro ⟨r, hr⟩
    rw [hstar r, hvals.2.1] at hr
    exact not_exists_rat_sq_eq_two_thirds ⟨r, hr⟩

/-! ## Section 3: `J`-Conjugation Determinant-Dual Link Transport (`Projective.swift:links`) -/

/-- Matrix transpose on `ObeliskDeepEngine.Mat2 k`. -/
def mat2Transpose {k : Type*} (M : ObeliskDeepEngine.Mat2 k) : ObeliskDeepEngine.Mat2 k :=
  ⟨M.m00, M.m10, M.m01, M.m11⟩

/-- Inverse `(det M)⁻¹ [[d, -b], [-c, a]]` on `ObeliskDeepEngine.Mat2 k`. -/
def mat2Inv {k : Type*} [Field k] (M : ObeliskDeepEngine.Mat2 k) : ObeliskDeepEngine.Mat2 k :=
  ⟨M.m11 / M.det, -M.m01 / M.det, -M.m10 / M.det, M.m00 / M.det⟩

/-- Obelisk symplectic `J = XZ = [[0, -1], [1, 0]]` (`Projective.swift:168`, `Sign.swift:90`). -/
def symplecticJ {k : Type*} [Ring k] : ObeliskDeepEngine.Mat2 k :=
  ⟨0, -1, 1, 0⟩

/-- Obelisk determinant-dual link `dual(M) = (1 / det M) · M` (`Projective.swift:174`). -/
def linkDual {k : Type*} [Field k] (M : ObeliskDeepEngine.Mat2 k) : ObeliskDeepEngine.Mat2 k :=
  ⟨M.m00 / M.det, M.m01 / M.det, M.m10 / M.det, M.m11 / M.det⟩

/-- Congruence / Hermitian-real record transport `M R Mᵀ` (`Projective.swift:197`). -/
def transportRecord {k : Type*} [Ring k] (M R : ObeliskDeepEngine.Mat2 k) : ObeliskDeepEngine.Mat2 k :=
  (M.mul R).mul (mat2Transpose M)

/-- **`J`-Conjugation Determinant-Dual Link Transport & Record Invariance (`Projective.swift:links`)**:
    Over any field `k`:
    1. **Universal `J`-Conjugation Identity:** `J (M⁻¹)ᵀ Jᵀ = linkDual M` for all invertible `M`.
    2. **Multiplicative Link Functoriality:** `linkDual (M₂ M₁) = linkDual M₂ · linkDual M₁`.
    3. **Quadratic Record Scaling & Unit-Determinant Invariance (`same_record = true`):**
       `transportRecord (linkDual M) R = (1 / (det M)²) • transportRecord M R`, so every matrix `M`
       with `(det M)² = 1` (including every `SL₂(k)` `transportOp` and every `Traceless2` reflection chain)
       satisfies `transportRecord (linkDual M) R = transportRecord M R` across ALL records `R`! -/
theorem j_conjugation_determinant_dual_link_transport {k : Type*} [Field k] :
    (∀ M : ObeliskDeepEngine.Mat2 k, M.det ≠ 0 →
      ((symplecticJ.mul (mat2Transpose (mat2Inv M))).mul (mat2Transpose symplecticJ)) = linkDual M) ∧
    (∀ M₁ M₂ : ObeliskDeepEngine.Mat2 k,
      linkDual (M₂.mul M₁) = (linkDual M₂).mul (linkDual M₁)) ∧
    (∀ (M R : ObeliskDeepEngine.Mat2 k),
      transportRecord (linkDual M) R = (transportRecord M R).scale (1 / (M.det ^ 2))) ∧
    (∀ (M R : ObeliskDeepEngine.Mat2 k), M.det ^ 2 = 1 →
      transportRecord (linkDual M) R = transportRecord M R) := by
  have hrec_scale : ∀ (c : k) (M R : ObeliskDeepEngine.Mat2 k),
      transportRecord (M.scale c) R = (transportRecord M R).scale (c ^ 2) := by
    intro c M R
    ext <;> dsimp [transportRecord, mat2Transpose,
                   ObeliskDeepEngine.Mat2.mul, ObeliskDeepEngine.Mat2.scale] <;> ring
  have hlink_eq : ∀ M : ObeliskDeepEngine.Mat2 k, linkDual M = M.scale (1 / M.det) := by
    intro M
    ext <;> dsimp [linkDual, ObeliskDeepEngine.Mat2.scale] <;> ring
  have hpart3 : ∀ (M R : ObeliskDeepEngine.Mat2 k),
      transportRecord (linkDual M) R = (transportRecord M R).scale (1 / (M.det ^ 2)) := by
    intro M R
    rw [hlink_eq M, hrec_scale, one_div_pow]
  refine ⟨?_, ?_, hpart3, ?_⟩
  · intro M _hdet
    ext <;> dsimp [symplecticJ, mat2Transpose, mat2Inv, linkDual, ObeliskDeepEngine.Mat2.mul] <;> ring
  · intro M₁ M₂
    ext <;> (
      dsimp only [linkDual]
      rw [ObeliskDeepEngine.Mat2.det_mul]
      dsimp [ObeliskDeepEngine.Mat2.mul]
      rw [div_mul_div_comm, div_mul_div_comm, ← add_div])
  · intro M R hsq1
    rw [hpart3 M R, hsq1, div_one]
    ext <;> dsimp [ObeliskDeepEngine.Mat2.scale] <;> ring

/-! ## Section 4: Obelisk Signed Exchange Selector & XOR Parity vs Persistent OR-Join Dichotomy -/

/-- Obelisk's universal signed exchange selector `no ⊕ (probe ∧ (yes ⊕ no))` (`Sign.swift:Exchange.choose`). -/
def obeliskChoose (probe yes no : Bool) : Bool :=
  xor no (probe && xor yes no)

/-- Cumulative XOR parity fold `⨁_t b_t` (`composition.py:composition_trace`, `T110` mediated parity). -/
def xorParity : List Bool → Bool
  | [] => false
  | b :: rest => xor b (xorParity rest)

/-- Cumulative persistent OR-join `⋁_t b_t` (`composition.py:composition_trace`, `Approval` consumption/refresh). -/
def persistentOrJoin : List Bool → Bool
  | [] => false
  | b :: rest => b || persistentOrJoin rest

/-- **Obelisk Signed Selector Completeness & XOR Parity vs Persistent OR-Join Dichotomy
    (`Sign.swift` + `composition_trace` × `T110` vs `Approval`)**:
    1. `obeliskChoose probe yes no = (if probe then yes else no)` identically, synthesizing `!`, `&&`, `||`, `xor`.
    2. `persistentOrJoin w = true ↔ true ∈ w` (exact occurrence recovery across all trace lengths).
    3. **Strict Factorization Incomparability:** Neither `persistentOrJoin` nor `xorParity` factors through
       the other (`[false, false]` vs `[true, true]` collides under `xorParity`; `[true, false]` vs `[true, true]`
       collides under `persistentOrJoin`).
    4. **Joint Weight Recovery:** On all length-2 traces `[b₁, b₂]`, `(xorParity [b₁, b₂], persistentOrJoin [b₁, b₂])`
       uniquely determines the exact Hamming weight `b₁.toNat + b₂.toNat ∈ {0, 1, 2}`! -/
theorem obelisk_signed_selector_and_parity_vs_join_dichotomy :
    (∀ p y n : Bool,
      obeliskChoose p y n = (if p then y else n) ∧
      obeliskChoose p false true = !p ∧
      obeliskChoose p y false = (p && y) ∧
      obeliskChoose p true y = (p || y) ∧
      obeliskChoose p (!y) y = xor p y) ∧
    (∀ w : List Bool, persistentOrJoin w = true ↔ true ∈ w) ∧
    ((¬ ∃ f : Bool → Bool, ∀ w : List Bool, persistentOrJoin w = f (xorParity w)) ∧
     (¬ ∃ g : Bool → Bool, ∀ w : List Bool, xorParity w = g (persistentOrJoin w))) ∧
    (∃ decodeWeight : Bool × Bool → ℕ,
      ∀ b₁ b₂ : Bool,
        decodeWeight (xorParity [b₁, b₂], persistentOrJoin [b₁, b₂]) = b₁.toNat + b₂.toNat) := by
  refine ⟨?_, ?_, ⟨?_, ?_⟩, ?_⟩
  · intro p y n
    cases p <;> cases y <;> cases n <;> decide
  · intro w
    induction w with
    | nil => simp [persistentOrJoin]
    | cons b rest ih =>
      dsimp [persistentOrJoin]
      rw [Bool.or_eq_true, ih, List.mem_cons]
      cases b <;> simp
  · rintro ⟨f, hf⟩
    have h0 := hf [false, false]
    have h2 := hf [true, true]
    change false = f false at h0
    change true = f false at h2
    rw [← h0] at h2
    cases h2
  · rintro ⟨g, hg⟩
    have h1 := hg [true, false]
    have h2 := hg [true, true]
    change true = g true at h1
    change false = g true at h2
    rw [← h1] at h2
    cases h2
  · refine ⟨fun pair =>
      match pair with
      | (false, false) => 0
      | (true, _) => 1
      | (false, true) => 2, ?_⟩
    intro b₁ b₂
    cases b₁ <;> cases b₂ <;> rfl

/-! ## Section 5: Exact Probe-Impurity ANOVA Variance Decomposition & Balanced `χ²` Gain -/

/-- Expected squared posterior shift `∑_{o₁, o₂} p(o₁, o₂) ∑_i (p(i | o₁, o₂) - p(i | o₁))²` induced
    by adding an auxiliary Obelisk probe `O₂` to base record `O₁`. -/
def probePosteriorVariance {H O₁ O₂ : Type*} [Fintype H] [Fintype O₁] [Fintype O₂] {n : ℕ}
    (K : NoisySynthesis.WeightedRecordKernel H (O₁ × O₂)) (Q : H → Fin n) : ℚ :=
  let K₁ := ObeliskAlgorithm.marginalFirst K
  ∑ p : O₁ × O₂, NoisySynthesis.obsWeight K p *
    ∑ i : Fin n, (NoisySynthesis.posterior K Q p i - NoisySynthesis.posterior K₁ Q p.1 i) ^ 2

/-- **Exact Probe-Impurity ANOVA Variance Decomposition & Balanced `χ²` Monotonicity
    (`science_information` + `NoisySynthesis` × `marginalFirst`)**:
    For any joint stochastic record-probe kernel `K : WeightedRecordKernel H (O₁ × O₂)` (`[Nonempty O₂]`)
    with strictly positive joint observation weights (`∀ p, 0 < obsWeight K p`) and `K₁ := marginalFirst K`:
    1. **Exact ANOVA Identity:**
       `globalCrossImpurity K₁ Q - globalCrossImpurity K Q = probePosteriorVariance K Q ≥ 0`.
    2. **Zero-Gain Conditional-Independence Characterization:**
       `globalCrossImpurity K Q = globalCrossImpurity K₁ Q ↔ ∀ o₁ o₂ i, posterior K Q (o₁, o₂) i = posterior K₁ Q o₁ i`.
    3. **Balanced `χ²` Information Gain:** When `Q` has balanced target prior (`∀ i, tagMarginal K Q i = 1 / n`, `0 < n`),
       `chiSquaredDivergence K Q - chiSquaredDivergence K₁ Q = n * probePosteriorVariance K Q ≥ 0`. -/
theorem noisy_probe_impurity_variance_decomposition_and_chi2_gain
    {H O₁ O₂ : Type*} [Fintype H] [Fintype O₁] [Fintype O₂] [Nonempty O₂] {n : ℕ}
    (K : NoisySynthesis.WeightedRecordKernel H (O₁ × O₂)) (Q : H → Fin n)
    (hpos : ∀ p : O₁ × O₂, 0 < NoisySynthesis.obsWeight K p) :
    let K₁ := ObeliskAlgorithm.marginalFirst K
    (0 ≤ probePosteriorVariance K Q) ∧
    (NoisySynthesis.globalCrossImpurity K₁ Q - NoisySynthesis.globalCrossImpurity K Q =
      probePosteriorVariance K Q) ∧
    (NoisySynthesis.globalCrossImpurity K Q = NoisySynthesis.globalCrossImpurity K₁ Q ↔
      ∀ (o₁ : O₁) (o₂ : O₂) (i : Fin n),
        NoisySynthesis.posterior K Q (o₁, o₂) i = NoisySynthesis.posterior K₁ Q o₁ i) ∧
    (0 < n → (∀ i : Fin n, ObeliskDeepEngine.tagMarginal K Q i = 1 / (n : ℚ)) →
      ObeliskDeepEngine.chiSquaredDivergence K Q - ObeliskDeepEngine.chiSquaredDivergence K₁ Q =
        (n : ℚ) * probePosteriorVariance K Q) := by
  intro K₁
  have hobs1_eq : ∀ o₁ : O₁, NoisySynthesis.obsWeight K₁ o₁ =
      ∑ o₂ : O₂, NoisySynthesis.obsWeight K (o₁, o₂) := by
    intro o₁
    dsimp [NoisySynthesis.obsWeight, K₁, ObeliskAlgorithm.marginalFirst]
    exact Finset.sum_comm
  have hobs1_pos : ∀ o₁ : O₁, 0 < NoisySynthesis.obsWeight K₁ o₁ := by
    intro o₁
    rw [hobs1_eq o₁]
    obtain ⟨o₂₀⟩ := ‹Nonempty O₂›
    have hle : NoisySynthesis.obsWeight K (o₁, o₂₀) ≤ ∑ o₂ : O₂, NoisySynthesis.obsWeight K (o₁, o₂) :=
      Finset.single_le_sum (fun o₂ _ => le_of_lt (hpos (o₁, o₂))) (Finset.mem_univ o₂₀)
    exact lt_of_lt_of_le (hpos (o₁, o₂₀)) hle
  have htag1_eq : ∀ (o₁ : O₁) (i : Fin n),
      NoisySynthesis.tagObsWeight K₁ Q o₁ i =
        ∑ o₂ : O₂, NoisySynthesis.tagObsWeight K Q (o₁, o₂) i := by
    intro o₁ i
    dsimp [NoisySynthesis.tagObsWeight, K₁, ObeliskAlgorithm.marginalFirst]
    rw [← Finset.sum_comm]
    refine Finset.sum_congr rfl ?_
    intro h _
    split
    · rfl
    · simp
  have hmart : ∀ (o₁ : O₁) (i : Fin n),
      (∑ o₂ : O₂, NoisySynthesis.obsWeight K (o₁, o₂) * NoisySynthesis.posterior K Q (o₁, o₂) i) =
        NoisySynthesis.obsWeight K₁ o₁ * NoisySynthesis.posterior K₁ Q o₁ i := by
    intro o₁ i
    have h1 : ∀ o₂ : O₂, NoisySynthesis.obsWeight K (o₁, o₂) * NoisySynthesis.posterior K Q (o₁, o₂) i =
        NoisySynthesis.tagObsWeight K Q (o₁, o₂) i := by
      intro o₂
      dsimp [NoisySynthesis.posterior]
      exact mul_div_cancel₀ _ (ne_of_gt (hpos (o₁, o₂)))
    have h2 : NoisySynthesis.obsWeight K₁ o₁ * NoisySynthesis.posterior K₁ Q o₁ i =
        NoisySynthesis.tagObsWeight K₁ Q o₁ i := by
      dsimp [NoisySynthesis.posterior]
      exact mul_div_cancel₀ _ (ne_of_gt (hobs1_pos o₁))
    simp_rw [h1, h2, htag1_eq]
  have hvar_nn : 0 ≤ probePosteriorVariance K Q := by
    dsimp [probePosteriorVariance]
    exact Finset.sum_nonneg (fun p _ => mul_nonneg (le_of_lt (hpos p))
      (Finset.sum_nonneg (fun _ _ => sq_nonneg _)))
  have himp_K : NoisySynthesis.globalCrossImpurity K Q =
      1 - ∑ o₁ : O₁, ∑ o₂ : O₂, NoisySynthesis.obsWeight K (o₁, o₂) *
            ∑ i : Fin n, (NoisySynthesis.posterior K Q (o₁, o₂) i) ^ 2 := by
    have h1 : NoisySynthesis.globalCrossImpurity K Q =
        ∑ p : O₁ × O₂, NoisySynthesis.obsWeight K p *
          (1 - ∑ i : Fin n, (NoisySynthesis.posterior K Q p i) ^ 2) := by
      dsimp [NoisySynthesis.globalCrossImpurity]
      refine Finset.sum_congr rfl ?_
      intro p _
      split
      · rw [← (NoisySynthesis.fiber_collision_error_eq_cross_moment_impurity K Q p (hpos p)).2]
      · next hnp => exact absurd (hpos p) hnp
    have hsplit : (∑ p : O₁ × O₂, NoisySynthesis.obsWeight K p *
        (1 - ∑ i : Fin n, (NoisySynthesis.posterior K Q p i) ^ 2)) =
        (∑ p : O₁ × O₂, NoisySynthesis.obsWeight K p) -
        (∑ p : O₁ × O₂, NoisySynthesis.obsWeight K p *
          ∑ i : Fin n, (NoisySynthesis.posterior K Q p i) ^ 2) := by
      have ht : ∀ p : O₁ × O₂,
          NoisySynthesis.obsWeight K p * (1 - ∑ i : Fin n, (NoisySynthesis.posterior K Q p i) ^ 2) =
          NoisySynthesis.obsWeight K p -
          NoisySynthesis.obsWeight K p * ∑ i : Fin n, (NoisySynthesis.posterior K Q p i) ^ 2 := by
        intro p; ring
      simp_rw [ht, Finset.sum_sub_distrib]
    rw [h1, hsplit, NoisySynthesis.sum_obsWeight_eq_one K, Fintype.sum_prod_type]
  have himp_K1 : NoisySynthesis.globalCrossImpurity K₁ Q =
      1 - ∑ o₁ : O₁, NoisySynthesis.obsWeight K₁ o₁ *
            ∑ i : Fin n, (NoisySynthesis.posterior K₁ Q o₁ i) ^ 2 := by
    have h1 : NoisySynthesis.globalCrossImpurity K₁ Q =
        ∑ o₁ : O₁, NoisySynthesis.obsWeight K₁ o₁ *
          (1 - ∑ i : Fin n, (NoisySynthesis.posterior K₁ Q o₁ i) ^ 2) := by
      dsimp [NoisySynthesis.globalCrossImpurity]
      refine Finset.sum_congr rfl ?_
      intro o₁ _
      split
      · rw [← (NoisySynthesis.fiber_collision_error_eq_cross_moment_impurity K₁ Q o₁ (hobs1_pos o₁)).2]
      · next hnp => exact absurd (hobs1_pos o₁) hnp
    have hsplit : (∑ o₁ : O₁, NoisySynthesis.obsWeight K₁ o₁ *
        (1 - ∑ i : Fin n, (NoisySynthesis.posterior K₁ Q o₁ i) ^ 2)) =
        (∑ o₁ : O₁, NoisySynthesis.obsWeight K₁ o₁) -
        (∑ o₁ : O₁, NoisySynthesis.obsWeight K₁ o₁ *
          ∑ i : Fin n, (NoisySynthesis.posterior K₁ Q o₁ i) ^ 2) := by
      have ht : ∀ o₁ : O₁,
          NoisySynthesis.obsWeight K₁ o₁ * (1 - ∑ i : Fin n, (NoisySynthesis.posterior K₁ Q o₁ i) ^ 2) =
          NoisySynthesis.obsWeight K₁ o₁ -
          NoisySynthesis.obsWeight K₁ o₁ * ∑ i : Fin n, (NoisySynthesis.posterior K₁ Q o₁ i) ^ 2 := by
        intro o₁; ring
      simp_rw [ht, Finset.sum_sub_distrib]
    rw [h1, hsplit, NoisySynthesis.sum_obsWeight_eq_one K₁]
  have hanova_o1 : ∀ o₁ : O₁,
      (∑ o₂ : O₂, NoisySynthesis.obsWeight K (o₁, o₂) *
        ∑ i : Fin n, (NoisySynthesis.posterior K Q (o₁, o₂) i - NoisySynthesis.posterior K₁ Q o₁ i) ^ 2) =
      (∑ o₂ : O₂, NoisySynthesis.obsWeight K (o₁, o₂) *
        ∑ i : Fin n, (NoisySynthesis.posterior K Q (o₁, o₂) i) ^ 2) -
      NoisySynthesis.obsWeight K₁ o₁ * ∑ i : Fin n, (NoisySynthesis.posterior K₁ Q o₁ i) ^ 2 := by
    intro o₁
    have hcomm_i : ∀ f : O₂ → Fin n → ℚ,
        (∑ o₂ : O₂, NoisySynthesis.obsWeight K (o₁, o₂) * ∑ i : Fin n, f o₂ i) =
        ∑ i : Fin n, ∑ o₂ : O₂, NoisySynthesis.obsWeight K (o₁, o₂) * f o₂ i := by
      intro f
      simp_rw [Finset.mul_sum]
      exact Finset.sum_comm
    rw [hcomm_i, hcomm_i, Finset.mul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl ?_
    intro i _
    have hexp : ∀ o₂ : O₂,
        NoisySynthesis.obsWeight K (o₁, o₂) *
          (NoisySynthesis.posterior K Q (o₁, o₂) i - NoisySynthesis.posterior K₁ Q o₁ i) ^ 2 =
        NoisySynthesis.obsWeight K (o₁, o₂) * (NoisySynthesis.posterior K Q (o₁, o₂) i) ^ 2 -
        2 * NoisySynthesis.posterior K₁ Q o₁ i *
          (NoisySynthesis.obsWeight K (o₁, o₂) * NoisySynthesis.posterior K Q (o₁, o₂) i) +
        (NoisySynthesis.posterior K₁ Q o₁ i) ^ 2 * NoisySynthesis.obsWeight K (o₁, o₂) := by
      intro o₂; ring
    simp_rw [hexp, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum,
             hmart o₁ i, ← hobs1_eq o₁]
    ring
  have hanova : NoisySynthesis.globalCrossImpurity K₁ Q - NoisySynthesis.globalCrossImpurity K Q =
      probePosteriorVariance K Q := by
    dsimp [probePosteriorVariance]
    rw [Fintype.sum_prod_type]
    change NoisySynthesis.globalCrossImpurity K₁ Q - NoisySynthesis.globalCrossImpurity K Q =
      ∑ o₁ : O₁, ∑ o₂ : O₂, NoisySynthesis.obsWeight K (o₁, o₂) *
        ∑ i : Fin n, (NoisySynthesis.posterior K Q (o₁, o₂) i - NoisySynthesis.posterior K₁ Q o₁ i) ^ 2
    simp_rw [hanova_o1, Finset.sum_sub_distrib]
    rw [himp_K1, himp_K]
    ring
  refine ⟨hvar_nn, hanova, ?_, ?_⟩
  · constructor
    · intro heq o₁ o₂ i
      have hvar0 : probePosteriorVariance K Q = 0 := by linarith
      dsimp [probePosteriorVariance] at hvar0
      have hp0 := (Finset.sum_eq_zero_iff_of_nonneg (fun p _ =>
        mul_nonneg (le_of_lt (hpos p)) (Finset.sum_nonneg (fun _ _ => sq_nonneg _)))).mp
        hvar0 (o₁, o₂) (Finset.mem_univ (o₁, o₂))
      have hsum_i0 : (∑ i' : Fin n,
          (NoisySynthesis.posterior K Q (o₁, o₂) i' - NoisySynthesis.posterior K₁ Q o₁ i') ^ 2) = 0 :=
        (mul_eq_zero.mp hp0).resolve_left (ne_of_gt (hpos (o₁, o₂)))
      have hi0 := (Finset.sum_eq_zero_iff_of_nonneg (fun _ _ => sq_nonneg _)).mp
        hsum_i0 i (Finset.mem_univ i)
      have hdiff0 : NoisySynthesis.posterior K Q (o₁, o₂) i - NoisySynthesis.posterior K₁ Q o₁ i = 0 :=
        mul_self_eq_zero.mp (by simpa [sq] using hi0)
      linarith
    · intro heq_post
      have hvar0 : probePosteriorVariance K Q = 0 := by
        dsimp [probePosteriorVariance]
        apply Finset.sum_eq_zero
        rintro ⟨o₁, o₂⟩ _
        have hinner : (∑ i : Fin n,
            (NoisySynthesis.posterior K Q (o₁, o₂) i - NoisySynthesis.posterior K₁ Q o₁ i) ^ 2) = 0 := by
          apply Finset.sum_eq_zero
          intro i _
          rw [heq_post o₁ o₂ i, sub_self, sq, zero_mul]
        rw [hinner, mul_zero]
      linarith
  · intro hn hbal
    have hbal1 : ∀ i : Fin n, ObeliskDeepEngine.tagMarginal K₁ Q i = 1 / (n : ℚ) := by
      intro i
      dsimp [ObeliskDeepEngine.tagMarginal]
      simp_rw [htag1_eq]
      rw [← Fintype.sum_prod_type (fun p : O₁ × O₂ => NoisySynthesis.tagObsWeight K Q p i)]
      exact hbal i
    have hc_joint := (ObeliskDeepEngine.balanced_chi_squared_impurity_conservation hn K Q hpos hbal).1
    have hc_marg := (ObeliskDeepEngine.balanced_chi_squared_impurity_conservation hn K₁ Q hobs1_pos hbal1).1
    have hdiff_imp : (n : ℚ) * (NoisySynthesis.globalCrossImpurity K₁ Q - NoisySynthesis.globalCrossImpurity K Q) =
        (n : ℚ) * probePosteriorVariance K Q := congrArg ((n : ℚ) * ·) hanova
    linarith

end Lane3.ObeliskCompleteClosure

#print axioms Lane3.ObeliskCompleteClosure.approval_coarse_markov_universal_indivisibility
#print axioms Lane3.ObeliskCompleteClosure.ising_gluing_kramers_wannier_duality
#print axioms Lane3.ObeliskCompleteClosure.not_exists_rat_sq_eq_two_thirds
#print axioms Lane3.ObeliskCompleteClosure.star_vs_triangle_ising_spin_correlation_blindness
#print axioms Lane3.ObeliskCompleteClosure.j_conjugation_determinant_dual_link_transport
#print axioms Lane3.ObeliskCompleteClosure.obelisk_signed_selector_and_parity_vs_join_dichotomy
#print axioms Lane3.ObeliskCompleteClosure.noisy_probe_impurity_variance_decomposition_and_chi2_gain
