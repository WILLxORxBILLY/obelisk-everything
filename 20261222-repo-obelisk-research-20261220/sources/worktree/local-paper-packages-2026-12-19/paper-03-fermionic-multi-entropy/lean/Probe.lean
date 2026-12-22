import Obelisk
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic

/-!
# Tripartite Pure Fermionic Gaussian Genuine Multi-Entropy (`n = 2`, `q = 3`)

Formal Lean 4.36.0 verification refuting the vanishing conjecture `GM_2^{(3)}(A:B:C) = 0`
for tripartite pure fermionic Gaussian states:

1. **Intrinsic `ℤ₂`-graded Koszul party-ordering invariance (`koszul_party_swap_invariance`)**:
   For any definite-parity tripartite pure fermionic state (`a_r ^^ b_r ^^ c_r = p` on the 4 kets
   and 4 permuted bras under `g_A = (12)(34)`, `g_B = (13)(24)`, `g_C = id`), both `A ↔ B` and
   `B ↔ C` Koszul party-reordering phase exponents vanish identically over `Bool` (`𝔽₂`).

2. **General Cayley skew-orthogonal Gaussian covariance theorem (`cayley_pure_gaussian`)**:
   For any skew-symmetric `A` (`Aᵀ = -A`) with two-sided inverse `U` of `1 + A`, the Cayley
   orthogonal Bogoliubov transform `R = (1 - A) * U` satisfies `Rᵀ * R = 1`, `R * Rᵀ = 1`,
   `R.det = 1`, and maps any reference complex structure `Γ₀` (`Γ₀ᵀ = -Γ₀`, `Γ₀ * Γ₀ = -1`)
   to `Γ = R * Γ₀ * Rᵀ` satisfying `Γᵀ = -Γ` and `Γ * Γ = -1`.

3. **Two-way exact rational counterexamples (`cayley_bogoliubov_counterexample`,
   `cayley_slater_u1_counterexample`)**:
   - Integer Cayley Bogoliubov witness `A_bog ∈ 𝔰𝔬(6, ℤ)` (even fermion parity, non-number-conserving):
     verified both via direct `8 × 8` rational Fock density projector `ρ_bog` (4-replica Fock trace
     and Majorana two-point expectations matching `Γ_bog`) and via the real Majorana covariance
     determinant formula, giving `Z_2^{(3)} = 1/9`, `E_A = E_B = E_C = 5/9`,
     `Z_2^{(3)} / (E_A E_B E_C) = 81/125 ≠ 1`, and `GM_2^{(3)} = (1/2) log(125/81) > 0`.
   - Integer Cayley `U(1)`-conserving 2-particle Slater witness `A_slater ∈ 𝔰𝔬(6, ℤ)` with rational
     state vector `ψ_slater ∈ ℚ⁸`: verified both ways, giving `Z_2^{(3)} = 121/729`,
     `E_A = 65/81`, `E_B = E_C = 41/81`, `Z_2^{(3)} / (E_A E_B E_C) = 88209/109265 ≠ 1`,
     and `GM_2^{(3)} = (1/2) log(109265/88209) > 0`.

4. **Arbitrary tripartite mode dimensions (`arbitrary_modes_nonvanishing`)**:
   Vacuum-padded pure fermionic Gaussian states establish `GM_2^{(3)}(A:B:C) > 0` for every
   subsystem configuration `(M_A, M_B, M_C)` with `M_A ≥ 1, M_B ≥ 1, M_C ≥ 1`.

5. **Complete sharp `(1,1,1)` bounds, zero-locus classification, and record collision
   (`tripartite_111_upper_bound`, `tripartite_111_zero_iff`, `tripartite_111_lower_bound_ordered`,
   `bipartite_purities_no_decoder`)**:
   Establishes `(81/125) E_A E_B E_C ≤ Z_2^{(3)} ≤ E_A E_B E_C` (`0 ≤ GM_2^{(3)} ≤ (1/2) log(125/81)`),
   characterizes equality `GM_2^{(3)} = 0`, and instantiates `Obelisk.recovery_iff_constant_on_fibres`
   on an explicit rational `(1,1,1)` pure Gaussian collision sharing `(E_A, E_B, E_C)` with distinct
   `Z_2^{(3)}`.
-/

#print axioms Obelisk.recovery_iff_constant_on_fibres

namespace FermionicMultiEntropy

open Matrix
open scoped BigOperators

/-! ## 1. Intrinsic `ℤ₂`-graded Koszul party-ordering invariance on `q = 3, n = 2` -/

def phiAB (a1 a2 a3 a4 b1 b2 b3 b4 : Bool) : Bool :=
  (a1 && b1) ^^ (a2 && b3) ^^
  (a2 && b2) ^^ (a1 && b4) ^^
  (a3 && b3) ^^ (a4 && b1) ^^
  (a4 && b4) ^^ (a3 && b2)

def phiBC (b1 b2 b3 b4 c1 c2 c3 c4 : Bool) : Bool :=
  (b1 && c1) ^^ (b3 && c1) ^^
  (b2 && c2) ^^ (b4 && c2) ^^
  (b3 && c3) ^^ (b1 && c3) ^^
  (b4 && c4) ^^ (b2 && c4)

private theorem xor_solve3 (x y z p : Bool) (h : (x ^^ y ^^ z) = p) : z = (x ^^ y ^^ p) := by
  revert h; cases x <;> cases y <;> cases z <;> cases p <;> decide

private theorem xor_solve_mid (x y z p : Bool) (h : (x ^^ y ^^ z) = p) : y = (x ^^ z ^^ p) := by
  revert h; cases x <;> cases y <;> cases z <;> cases p <;> decide

private theorem xor_solve_left (x y z p : Bool) (h : (x ^^ y ^^ z) = p) : x = (y ^^ z ^^ p) := by
  revert h; cases x <;> cases y <;> cases z <;> cases p <;> decide

/-- For every fermion-parity-definite pure state (`p = false` even or `p = true` odd),
every nonzero configuration in the 4-replica `q = 3, n = 2` contraction has trivial
Koszul party-reordering phases `phiAB = false` and `phiBC = false`. -/
theorem koszul_party_swap_invariance
    (p a1 a2 a3 a4 b1 b2 b3 b4 c1 c2 c3 c4 : Bool)
    (hk1 : (a1 ^^ b1 ^^ c1) = p) (hk2 : (a2 ^^ b2 ^^ c2) = p)
    (hk3 : (a3 ^^ b3 ^^ c3) = p) (hk4 : (a4 ^^ b4 ^^ c4) = p)
    (hb1 : (a2 ^^ b3 ^^ c1) = p) (hb2 : (a1 ^^ b4 ^^ c2) = p)
    (hb3 : (a4 ^^ b1 ^^ c3) = p) (_hb4 : (a3 ^^ b2 ^^ c4) = p) :
    phiAB a1 a2 a3 a4 b1 b2 b3 b4 = false ∧
    phiBC b1 b2 b3 b4 c1 c2 c3 c4 = false := by
  have hc1 := xor_solve3 a1 b1 c1 p hk1; subst hc1
  have hc2 := xor_solve3 a2 b2 c2 p hk2; subst hc2
  have hc3 := xor_solve3 a3 b3 c3 p hk3; subst hc3
  have hc4 := xor_solve3 a4 b4 c4 p hk4; subst hc4
  have hb3' := xor_solve_mid a2 b3 (a1 ^^ b1 ^^ p) p hb1; subst hb3'
  have hb4' := xor_solve_mid a1 b4 (a2 ^^ b2 ^^ p) p hb2; subst hb4'
  have ha4' := xor_solve_left a4 b1 (a3 ^^ (a2 ^^ (a1 ^^ b1 ^^ p) ^^ p) ^^ p) p hb3; subst ha4'
  cases p <;> cases a1 <;> cases a2 <;> cases a3 <;> cases b1 <;> cases b2 <;> decide

/-! ## 2. General Cayley Skew-Orthogonal Gaussian Covariance Theorem & Integer-Bridge Helpers -/

theorem cayley_pure_gaussian {n : Type*} [Fintype n] [DecidableEq n]
    (A U Γ₀ : Matrix n n ℚ)
    (hA : Aᵀ = -A)
    (hR_inv : (1 + A) * U = 1)
    (hL_inv : U * (1 + A) = 1)
    (hΓ₀_skew : Γ₀ᵀ = -Γ₀)
    (hΓ₀_sq : Γ₀ * Γ₀ = -1) :
    let R := (1 - A) * U
    let Γ := R * Γ₀ * Rᵀ
    Rᵀ * R = 1 ∧ R * Rᵀ = 1 ∧ R.det = 1 ∧ Γᵀ = -Γ ∧ Γ * Γ = -1 := by
  intro R Γ
  have h1pA_T : (1 + A)ᵀ = 1 - A := by
    rw [transpose_add, transpose_one, hA, sub_eq_add_neg]
  have h1mA_T : (1 - A)ᵀ = 1 + A := by
    rw [transpose_sub, transpose_one, hA, sub_neg_eq_add]
  have hcomm_A : (1 + A) * (1 - A) = (1 - A) * (1 + A) := by noncomm_ring
  have hRT : Rᵀ = Uᵀ * (1 + A) := by
    dsimp [R]
    rw [transpose_mul, h1mA_T]
  have hUT_1mA : Uᵀ * (1 - A) = 1 := by
    have h := congrArg transpose hR_inv
    rw [transpose_mul, h1pA_T, transpose_one] at h
    exact h
  have h1mA_UT : (1 - A) * Uᵀ = 1 := by
    have h := congrArg transpose hL_inv
    rw [transpose_mul, h1pA_T, transpose_one] at h
    exact h
  have hRTR : Rᵀ * R = 1 := by
    calc
      Rᵀ * R = Uᵀ * ((1 + A) * (1 - A)) * U := by
        dsimp [R]; rw [hRT]; noncomm_ring
      _ = (Uᵀ * (1 - A)) * ((1 + A) * U) := by
        rw [hcomm_A]; noncomm_ring
      _ = 1 := by rw [hUT_1mA, hR_inv, mul_one]
  have hU_comm : (1 - A) * U = U * (1 - A) := by
    calc
      (1 - A) * U = (U * (1 + A)) * (1 - A) * U := by rw [hL_inv, one_mul]
      _ = U * ((1 + A) * (1 - A)) * U := by noncomm_ring
      _ = U * (1 - A) * ((1 + A) * U) := by rw [hcomm_A]; noncomm_ring
      _ = U * (1 - A) := by rw [hR_inv, mul_one]
  have hRRT : R * Rᵀ = 1 := by
    calc
      R * Rᵀ = U * ((1 - A) * Uᵀ) * (1 + A) := by
        dsimp [R]; rw [hRT, hU_comm]; noncomm_ring
      _ = U * (1 + A) := by rw [h1mA_UT, mul_one]
      _ = 1 := hL_inv
  have hdetR : R.det = 1 := by
    have hIpA_R : (1 + A) * R = 1 - A := by
      dsimp [R]
      calc
        (1 + A) * ((1 - A) * U) = ((1 + A) * (1 - A)) * U := by noncomm_ring
        _ = (1 - A) * ((1 + A) * U) := by rw [hcomm_A]; noncomm_ring
        _ = 1 - A := by rw [hR_inv, mul_one]
    have hdet_ne : (1 + A).det ≠ 0 := by
      intro hz
      have h1 : ((1 + A) * U).det = 1 := by rw [hR_inv, det_one]
      rw [det_mul, hz, zero_mul] at h1
      exact zero_ne_one h1
    have hdet_eq : (1 + A).det * R.det = (1 + A).det * 1 := by
      rw [← det_mul, hIpA_R, ← h1pA_T, det_transpose, mul_one]
    exact mul_left_cancel₀ hdet_ne hdet_eq
  have hΓ_skew : Γᵀ = -Γ := by
    calc
      (R * Γ₀ * Rᵀ)ᵀ = (Rᵀ)ᵀ * (R * Γ₀)ᵀ := transpose_mul _ _
      _ = R * (Γ₀ᵀ * Rᵀ) := by rw [transpose_transpose, transpose_mul]
      _ = -(R * Γ₀ * Rᵀ) := by rw [hΓ₀_skew]; noncomm_ring
  have hΓ_sq : Γ * Γ = -1 := by
    dsimp [Γ]
    calc
      (R * Γ₀ * Rᵀ) * (R * Γ₀ * Rᵀ) = R * (Γ₀ * (Rᵀ * R) * Γ₀) * Rᵀ := by noncomm_ring
      _ = R * (Γ₀ * Γ₀) * Rᵀ := by rw [hRTR, mul_one]
      _ = -(R * Rᵀ) := by rw [hΓ₀_sq]; noncomm_ring
      _ = -1 := by rw [hRRT]
  exact ⟨hRTR, hRRT, hdetR, hΓ_skew, hΓ_sq⟩

/-- Semireducible ring homomorphism embedder `Matrix (Fin m) (Fin m) ℤ → Matrix (Fin m) (Fin m) ℚ`. -/
def toQ {m : Nat} (M : Matrix (Fin m) (Fin m) ℤ) : Matrix (Fin m) (Fin m) ℚ :=
  (Int.castRingHom ℚ).mapMatrix M

@[simp] theorem toQ_mul {m : Nat} (A B : Matrix (Fin m) (Fin m) ℤ) :
    toQ (A * B) = toQ A * toQ B := map_mul _ A B

@[simp] theorem toQ_add {m : Nat} (A B : Matrix (Fin m) (Fin m) ℤ) :
    toQ (A + B) = toQ A + toQ B := map_add _ A B

@[simp] theorem toQ_sub {m : Nat} (A B : Matrix (Fin m) (Fin m) ℤ) :
    toQ (A - B) = toQ A - toQ B := map_sub _ A B

@[simp] theorem toQ_neg {m : Nat} (A : Matrix (Fin m) (Fin m) ℤ) :
    toQ (-A) = -toQ A := map_neg _ A

@[simp] theorem toQ_one {m : Nat} :
    toQ (1 : Matrix (Fin m) (Fin m) ℤ) = 1 := map_one _

theorem toQ_transpose {m : Nat} (M : Matrix (Fin m) (Fin m) ℤ) : (toQ M)ᵀ = toQ (Mᵀ) := by
  ext i j; rfl

theorem toQ_zsmul {m : Nat} (c : ℤ) (M : Matrix (Fin m) (Fin m) ℤ) :
    toQ (c • M) = (c : ℚ) • toQ M := by
  ext i j
  change (((c * M i j : ℤ) : ℚ)) = (c : ℚ) * (M i j : ℚ)
  push_cast; rfl

theorem toQ_det {m : Nat} (M : Matrix (Fin m) (Fin m) ℤ) :
    (toQ M).det = (M.det : ℚ) :=
  ((Int.castRingHom ℚ).map_det M).symm

theorem toQ_trace {m : Nat} (M : Matrix (Fin m) (Fin m) ℤ) :
    (toQ M).trace = (M.trace : ℚ) := by
  simp [Matrix.trace, toQ, RingHom.mapMatrix_apply]

def isLowerTriBool {m : Nat} (L : Matrix (Fin m) (Fin m) ℤ) : Bool :=
  (List.finRange m).all fun i => (List.finRange m).all fun j =>
    !(decide (i < j)) || decide (L i j = 0)

def isUpperTriBool {m : Nat} (U : Matrix (Fin m) (Fin m) ℤ) : Bool :=
  (List.finRange m).all fun i => (List.finRange m).all fun j =>
    !(decide (j < i)) || decide (U i j = 0)

theorem lowerTri_of_bool {m : Nat} (L : Matrix (Fin m) (Fin m) ℤ)
    (h : isLowerTriBool L = true) : L.IsLowerTriangular := by
  intro i j hij
  have h1 := (List.all_eq_true.mp h) i (List.mem_finRange i)
  have h2 := (List.all_eq_true.mp h1) j (List.mem_finRange j)
  have hij' : i < j := hij
  simpa [hij'] using h2

theorem upperTri_of_bool {m : Nat} (U : Matrix (Fin m) (Fin m) ℤ)
    (h : isUpperTriBool U = true) : U.IsUpperTriangular := by
  intro i j hij
  have h1 := (List.all_eq_true.mp h) i (List.mem_finRange i)
  have h2 := (List.all_eq_true.mp h1) j (List.mem_finRange j)
  have hij' : j < i := hij
  simpa [hij'] using h2

/-- Integer-scaled LU determinant evaluator: reduces rational `m × m` determinants to pure
kernel `ℤ` checks (`L_Z * U_Z = k • M_Z`). -/
theorem det_of_int_lu {m : Nat} (M_Q : Matrix (Fin m) (Fin m) ℚ)
    (M_Z L_Z U_Z : Matrix (Fin m) (Fin m) ℤ) (sM k : ℤ)
    (hsM : (sM : ℚ) ≠ 0) (hk : (k : ℚ) ≠ 0)
    (hscale : (sM : ℚ) • M_Q = toQ M_Z)
    (hLU : L_Z * U_Z = k • M_Z)
    (hL : L_Z.IsLowerTriangular)
    (hU : U_Z.IsUpperTriangular) :
    M_Q.det = (((∏ i, L_Z i i) * (∏ i, U_Z i i) : ℤ) : ℚ) / (((k * sM : ℤ) : ℚ) ^ m) := by
  have hdet_Z : (L_Z * U_Z).det = (∏ i, L_Z i i) * (∏ i, U_Z i i) := by
    rw [det_mul, det_of_isLowerTriangular L_Z hL, det_of_isUpperTriangular hU]
  have hdet_Q : (((L_Z * U_Z).det : ℤ) : ℚ) = ((k * sM : ℤ) : ℚ) ^ m * M_Q.det := by
    rw [hLU, ← toQ_det, toQ_zsmul, ← hscale, smul_smul, det_smul, Fintype.card_fin]
    push_cast; ring
  rw [hdet_Z] at hdet_Q
  have hne : ((k * sM : ℤ) : ℚ) ^ m ≠ 0 := by
    push_cast
    exact pow_ne_zero m (mul_ne_zero hk hsM)
  rw [eq_div_iff hne]
  linarith

/-! ## 3. Exact Integer-Scaled Fock & Covariance Definitions on `(1, 1, 1)` -/

def Gamma0_3_Z : Matrix (Fin 6) (Fin 6) ℤ :=
  ![![0, 1, 0, 0, 0, 0],
    ![-1, 0, 0, 0, 0, 0],
    ![0, 0, 0, 1, 0, 0],
    ![0, 0, -1, 0, 0, 0],
    ![0, 0, 0, 0, 0, 1],
    ![0, 0, 0, 0, -1, 0]]

def Gamma0_3 : Matrix (Fin 6) (Fin 6) ℚ := toQ Gamma0_3_Z

def subA_Z (G : Matrix (Fin 6) (Fin 6) ℤ) : Matrix (Fin 2) (Fin 2) ℤ :=
  Matrix.of fun i j => G ⟨i.val, by omega⟩ ⟨j.val, by omega⟩

def subB_Z (G : Matrix (Fin 6) (Fin 6) ℤ) : Matrix (Fin 2) (Fin 2) ℤ :=
  Matrix.of fun i j => G ⟨i.val + 2, by omega⟩ ⟨j.val + 2, by omega⟩

def subAB_Z (G : Matrix (Fin 6) (Fin 6) ℤ) : Matrix (Fin 4) (Fin 4) ℤ :=
  Matrix.of fun i j => G ⟨i.val, by omega⟩ ⟨j.val, by omega⟩

def subA (G : Matrix (Fin 6) (Fin 6) ℚ) : Matrix (Fin 2) (Fin 2) ℚ :=
  Matrix.of fun i j => G ⟨i.val, by omega⟩ ⟨j.val, by omega⟩

def subB (G : Matrix (Fin 6) (Fin 6) ℚ) : Matrix (Fin 2) (Fin 2) ℚ :=
  Matrix.of fun i j => G ⟨i.val + 2, by omega⟩ ⟨j.val + 2, by omega⟩

def subAB (G : Matrix (Fin 6) (Fin 6) ℚ) : Matrix (Fin 4) (Fin 4) ℚ :=
  Matrix.of fun i j => G ⟨i.val, by omega⟩ ⟨j.val, by omega⟩

/-- The `8 × 8` real replica covariance matrix `L(Γ_{AB})` over any ring `R`, scaled by `s`:
`replicaL_scaled s (s • Γ_{AB}) = s • L(Γ_{AB})`. -/
def replicaL_scaled {R : Type*} [Ring R] (s : R) (sGAB : Matrix (Fin 4) (Fin 4) R) :
    Matrix (Fin 8) (Fin 8) R :=
  Matrix.of fun r c =>
    (if r = c then s else 0) +
    if h1 : r.val < 4 then
      if h2 : c.val < 4 then
        if r.val < 2 then -sGAB ⟨r.val, h1⟩ ⟨c.val, h2⟩ else 0
      else
        if r.val < 2 then 0 else -sGAB ⟨r.val, h1⟩ ⟨c.val - 4, by omega⟩
    else
      if h2 : c.val < 4 then
        if r.val - 4 < 2 then 0 else -sGAB ⟨r.val - 4, by omega⟩ ⟨c.val, h2⟩
      else
        if r.val - 4 < 2 then sGAB ⟨r.val - 4, by omega⟩ ⟨c.val - 4, by omega⟩ else 0

abbrev replicaL_11 (GAB : Matrix (Fin 4) (Fin 4) ℚ) : Matrix (Fin 8) (Fin 8) ℚ :=
  replicaL_scaled 1 GAB

theorem replicaL_scale_toQ (s : ℤ) (G_Z : Matrix (Fin 6) (Fin 6) ℤ) (G_Q : Matrix (Fin 6) (Fin 6) ℚ)
    (hs : (s : ℚ) • G_Q = toQ G_Z) :
    (s : ℚ) • replicaL_11 (subAB G_Q) = toQ (replicaL_scaled s (subAB_Z G_Z)) := by
  have hEntry : ∀ (i j : Fin 4), (s : ℚ) * (subAB G_Q) i j = (((subAB_Z G_Z) i j : ℤ) : ℚ) := by
    intro i j
    have hij := congrFun (congrFun hs ⟨i.val, by omega⟩) ⟨j.val, by omega⟩
    simpa [subAB, subAB_Z, toQ, RingHom.mapMatrix_apply] using hij
  ext r c
  change (s : ℚ) * replicaL_11 (subAB G_Q) r c = (((replicaL_scaled s (subAB_Z G_Z) r c : ℤ) : ℚ))
  dsimp [replicaL_11, replicaL_scaled]
  push_cast
  rw [mul_add]
  congr 1
  · split_ifs <;> ring
  · split_ifs <;> simp [mul_neg, hEntry]

/-- Polymorphic Fock-space `q = 3, n = 2` partial traces and 4-replica contraction over any
commutative ring `R`, allowing instant `ℤ` kernel evaluation and exact `ℤ →+* ℚ` transfer. -/
def fockIdx (a b c : Fin 2) : Fin 8 :=
  ⟨4 * a.val + 2 * b.val + c.val, by omega⟩

def fockRhoAB {R : Type*} [CommRing R] (ρ : Matrix (Fin 8) (Fin 8) R) (a1 b1 a2 b2 : Fin 2) : R :=
  ∑ c : Fin 2, ρ (fockIdx a1 b1 c) (fockIdx a2 b2 c)

def fockEA {R : Type*} [CommRing R] (ρ : Matrix (Fin 8) (Fin 8) R) : R :=
  ∑ a1 : Fin 2, ∑ a2 : Fin 2,
    (∑ b : Fin 2, fockRhoAB ρ a1 b a2 b) * (∑ b : Fin 2, fockRhoAB ρ a2 b a1 b)

def fockEB {R : Type*} [CommRing R] (ρ : Matrix (Fin 8) (Fin 8) R) : R :=
  ∑ b1 : Fin 2, ∑ b2 : Fin 2,
    (∑ a : Fin 2, fockRhoAB ρ a b1 a b2) * (∑ a : Fin 2, fockRhoAB ρ a b2 a b1)

def fockEC {R : Type*} [CommRing R] (ρ : Matrix (Fin 8) (Fin 8) R) : R :=
  ∑ a1 : Fin 2, ∑ b1 : Fin 2, ∑ a2 : Fin 2, ∑ b2 : Fin 2,
    fockRhoAB ρ a1 b1 a2 b2 * fockRhoAB ρ a2 b2 a1 b1

def fockZ2_3 {R : Type*} [CommRing R] (ρ : Matrix (Fin 8) (Fin 8) R) : R :=
  ∑ b1 : Fin 2, ∑ b2 : Fin 2, ∑ b3 : Fin 2, ∑ b4 : Fin 2,
    (∑ a1 : Fin 2, ∑ a2 : Fin 2, fockRhoAB ρ a1 b1 a2 b3 * fockRhoAB ρ a2 b2 a1 b4) *
    (∑ a3 : Fin 2, ∑ a4 : Fin 2, fockRhoAB ρ a3 b3 a4 b1 * fockRhoAB ρ a4 b4 a3 b2)

theorem fockRhoAB_scale_toQ (s : ℚ) (ρ_Z : Matrix (Fin 8) (Fin 8) ℤ) (a1 b1 a2 b2 : Fin 2) :
    fockRhoAB (s⁻¹ • toQ ρ_Z) a1 b1 a2 b2 = s⁻¹ * ((fockRhoAB ρ_Z a1 b1 a2 b2 : ℤ) : ℚ) := by
  unfold fockRhoAB
  simp only [Fin.sum_univ_two, toQ, RingHom.mapMatrix_apply, map_apply, eq_intCast,
    Matrix.smul_apply, smul_eq_mul]
  push_cast; ring

theorem fockEA_scale (s : ℚ) (hs : s ≠ 0) (ρ_Q : Matrix (Fin 8) (Fin 8) ℚ)
    (ρ_Z : Matrix (Fin 8) (Fin 8) ℤ) (h : ρ_Q = s⁻¹ • toQ ρ_Z) :
    fockEA ρ_Q = (s ^ 2)⁻¹ * ((fockEA ρ_Z : ℤ) : ℚ) := by
  subst h
  unfold fockEA
  simp only [fockRhoAB_scale_toQ, Fin.sum_univ_two]
  push_cast; field_simp [hs]

theorem fockEB_scale (s : ℚ) (hs : s ≠ 0) (ρ_Q : Matrix (Fin 8) (Fin 8) ℚ)
    (ρ_Z : Matrix (Fin 8) (Fin 8) ℤ) (h : ρ_Q = s⁻¹ • toQ ρ_Z) :
    fockEB ρ_Q = (s ^ 2)⁻¹ * ((fockEB ρ_Z : ℤ) : ℚ) := by
  subst h
  unfold fockEB
  simp only [fockRhoAB_scale_toQ, Fin.sum_univ_two]
  push_cast; field_simp [hs]

theorem fockEC_scale (s : ℚ) (hs : s ≠ 0) (ρ_Q : Matrix (Fin 8) (Fin 8) ℚ)
    (ρ_Z : Matrix (Fin 8) (Fin 8) ℤ) (h : ρ_Q = s⁻¹ • toQ ρ_Z) :
    fockEC ρ_Q = (s ^ 2)⁻¹ * ((fockEC ρ_Z : ℤ) : ℚ) := by
  subst h
  unfold fockEC
  simp only [fockRhoAB_scale_toQ, Fin.sum_univ_two]
  push_cast; field_simp [hs]

theorem fockZ2_3_scale (s : ℚ) (hs : s ≠ 0) (ρ_Q : Matrix (Fin 8) (Fin 8) ℚ)
    (ρ_Z : Matrix (Fin 8) (Fin 8) ℤ) (h : ρ_Q = s⁻¹ • toQ ρ_Z) :
    fockZ2_3 ρ_Q = (s ^ 4)⁻¹ * ((fockZ2_3 ρ_Z : ℤ) : ℚ) := by
  subst h
  unfold fockZ2_3
  simp only [fockRhoAB_scale_toQ, Fin.sum_univ_two]
  push_cast; field_simp [hs]

/-- Majorana generators on `3`-mode Fock space over `ℤ` (pushed to `ℚ` via `toQ`). -/
def pauliI_Z : Matrix (Fin 2) (Fin 2) ℤ := ![![1, 0], ![0, 1]]
def pauliX_Z : Matrix (Fin 2) (Fin 2) ℤ := ![![0, 1], ![1, 0]]
def pauliZ_Z : Matrix (Fin 2) (Fin 2) ℤ := ![![1, 0], ![0, -1]]
def minusPauliY_im_Z : Matrix (Fin 2) (Fin 2) ℤ := ![![0, 1], ![-1, 0]]

def kron3_Z (M0 M1 M2 : Matrix (Fin 2) (Fin 2) ℤ) : Matrix (Fin 8) (Fin 8) ℤ :=
  Matrix.of fun r c =>
    M0 ⟨r.val / 4, by omega⟩ ⟨c.val / 4, by omega⟩ *
    M1 ⟨(r.val / 2) % 2, by omega⟩ ⟨(c.val / 2) % 2, by omega⟩ *
    M2 ⟨r.val % 2, by omega⟩ ⟨c.val % 2, by omega⟩

def majIsImag (μ : Fin 6) : Bool := μ.val % 2 == 1

def majRealMat_Z : Fin 6 → Matrix (Fin 8) (Fin 8) ℤ
  | ⟨0, _⟩ => kron3_Z pauliX_Z pauliI_Z pauliI_Z
  | ⟨1, _⟩ => kron3_Z minusPauliY_im_Z pauliI_Z pauliI_Z
  | ⟨2, _⟩ => kron3_Z pauliZ_Z pauliX_Z pauliI_Z
  | ⟨3, _⟩ => kron3_Z pauliZ_Z minusPauliY_im_Z pauliI_Z
  | ⟨4, _⟩ => kron3_Z pauliZ_Z pauliZ_Z pauliX_Z
  | ⟨5, _⟩ => kron3_Z pauliZ_Z pauliZ_Z minusPauliY_im_Z

def fockMajoranaCov_Z (ρ : Matrix (Fin 8) (Fin 8) ℤ) : Matrix (Fin 6) (Fin 6) ℤ :=
  Matrix.of fun μ ν =>
    if μ = ν then 0
    else if majIsImag μ == majIsImag ν then 0
    else -((ρ * majRealMat_Z μ * majRealMat_Z ν).trace)

def fockMajoranaCov (ρ : Matrix (Fin 8) (Fin 8) ℚ) : Matrix (Fin 6) (Fin 6) ℚ :=
  Matrix.of fun μ ν =>
    if μ = ν then 0
    else if majIsImag μ == majIsImag ν then 0
    else -((ρ * toQ (majRealMat_Z μ) * toQ (majRealMat_Z ν)).trace)

theorem fockMajoranaCov_scale (s : ℚ) (ρ_Z : Matrix (Fin 8) (Fin 8) ℤ) :
    fockMajoranaCov (s⁻¹ • toQ ρ_Z) = s⁻¹ • toQ (fockMajoranaCov_Z ρ_Z) := by
  ext μ ν
  have htr : (s⁻¹ • toQ ρ_Z * toQ (majRealMat_Z μ) * toQ (majRealMat_Z ν)).trace =
      s⁻¹ * (((ρ_Z * majRealMat_Z μ * majRealMat_Z ν).trace : ℤ) : ℚ) := by
    rw [smul_mul_assoc, smul_mul_assoc, trace_smul, ← toQ_mul, ← toQ_mul, toQ_trace, smul_eq_mul]
  simp only [fockMajoranaCov, fockMajoranaCov_Z, Matrix.smul_apply, smul_eq_mul, of_apply, toQ,
    RingHom.mapMatrix_apply, map_apply, eq_intCast]
  split_ifs
  · simp
  · simp
  · change -((s⁻¹ • toQ ρ_Z * toQ (majRealMat_Z μ) * toQ (majRealMat_Z ν)).trace) =
      s⁻¹ * ↑(-(ρ_Z * majRealMat_Z μ * majRealMat_Z ν).trace)
    rw [htr]; push_cast; ring

/-! ## 4. Witness 1: Non-Number-Conserving Bogoliubov Integer Cayley Counterexample -/

def A_bog_Z : Matrix (Fin 6) (Fin 6) ℤ :=
  ![![0, 0, 1, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0],
    ![-1, 0, 0, 0, 1, 0],
    ![0, 0, 0, 0, 0, 0],
    ![0, 0, -1, 0, 0, 0],
    ![0, 0, 0, 0, 0, 0]]

def U3_bog_Z : Matrix (Fin 6) (Fin 6) ℤ :=
  ![![2, 0, -1, 0, 1, 0],
    ![0, 3, 0, 0, 0, 0],
    ![1, 0, 1, 0, -1, 0],
    ![0, 0, 0, 3, 0, 0],
    ![1, 0, 1, 0, 2, 0],
    ![0, 0, 0, 0, 0, 3]]

def G3_bog_Z : Matrix (Fin 6) (Fin 6) ℤ :=
  ![![0, 1, 0, -2, 0, 2],
    ![-1, 0, -2, 0, -2, 0],
    ![0, 2, 0, -1, 0, -2],
    ![2, 0, 1, 0, -2, 0],
    ![0, 2, 0, 2, 0, 1],
    ![-2, 0, 2, 0, -1, 0]]

def A_bog : Matrix (Fin 6) (Fin 6) ℚ := toQ A_bog_Z
def U_bog : Matrix (Fin 6) (Fin 6) ℚ := (3 : ℚ)⁻¹ • toQ U3_bog_Z
def R_bog : Matrix (Fin 6) (Fin 6) ℚ := (1 - A_bog) * U_bog
def Gamma_bog : Matrix (Fin 6) (Fin 6) ℚ := R_bog * Gamma0_3 * R_bogᵀ

def v_bog_Z : Fin 8 → ℤ := ![-1, 0, 0, 1, 0, 0, 1, 0]
def rho3_bog_Z : Matrix (Fin 8) (Fin 8) ℤ := Matrix.of fun i j => v_bog_Z i * v_bog_Z j
def rho_bog : Matrix (Fin 8) (Fin 8) ℚ := (3 : ℚ)⁻¹ • toQ rho3_bog_Z

def Lb_low_Z : Matrix (Fin 8) (Fin 8) ℤ :=
  ![![15, 0, 0, 0, 0, 0, 0, 0],
    ![5, 15, 0, 0, 0, 0, 0, 0],
    ![0, 0, 15, 0, 0, 0, 0, 0],
    ![0, 0, 0, 15, 0, 0, 0, 0],
    ![0, 0, 0, 0, 15, 0, 0, 0],
    ![0, 0, 0, 0, -5, 15, 0, 0],
    ![0, -9, 6, 3, 2, 3, 15, 0],
    ![-10, -3, -3, 6, 4, -3, 0, 15]]

def Lb_up_Z : Matrix (Fin 8) (Fin 8) ℤ :=
  ![![45, -15, 0, 30, 0, 0, 0, 0],
    ![0, 50, 30, -10, 0, 0, 0, 0],
    ![0, 0, 45, 0, 0, -30, 0, 15],
    ![0, 0, 0, 45, -30, 0, -15, 0],
    ![0, 0, 0, 0, 45, 15, 0, -30],
    ![0, 0, 0, 0, 0, 50, -30, -10],
    ![0, 0, 0, 0, 0, 0, 54, 0],
    ![0, 0, 0, 0, 0, 0, 0, 54]]

def IpGAB_b_low_Z : Matrix (Fin 4) (Fin 4) ℤ :=
  ![![105, 0, 0, 0],
    ![-35, 105, 0, 0],
    ![0, 63, 105, 0],
    ![70, -21, 15, 105]]

def IpGAB_b_up_Z : Matrix (Fin 4) (Fin 4) ℤ :=
  ![![315, 105, 0, -210],
    ![0, 350, -210, -70],
    ![0, 0, 441, -63],
    ![0, 0, 0, 450]]

theorem Gamma_bog_scale : (3 : ℚ) • Gamma_bog = toQ G3_bog_Z := by
  have hZ : ((1 - A_bog_Z) * U3_bog_Z) * Gamma0_3_Z * ((1 - A_bog_Z) * U3_bog_Z)ᵀ =
      (3 : ℤ) • G3_bog_Z := by decide
  have hQ := congrArg toQ hZ
  rw [toQ_mul, toQ_mul, ← toQ_transpose, toQ_mul, toQ_sub, toQ_one, toQ_zsmul] at hQ
  dsimp [Gamma_bog, R_bog, U_bog, A_bog, Gamma0_3]
  have hR : (1 - toQ A_bog_Z) * ((3 : ℚ)⁻¹ • toQ U3_bog_Z) =
      (3 : ℚ)⁻¹ • ((1 - toQ A_bog_Z) * toQ U3_bog_Z) := mul_smul_comm _ _ _
  have hRT : ((3 : ℚ)⁻¹ • ((1 - toQ A_bog_Z) * toQ U3_bog_Z))ᵀ =
      (3 : ℚ)⁻¹ • ((1 - toQ A_bog_Z) * toQ U3_bog_Z)ᵀ := rfl
  rw [hR, hRT, smul_mul_assoc, mul_smul_comm, smul_mul_assoc, hQ, smul_smul, smul_smul, smul_smul]
  have hc : (3 : ℚ) * (3 : ℚ)⁻¹ * (3 : ℚ)⁻¹ * ((3 : ℤ) : ℚ) = 1 := by norm_num
  rw [hc, one_smul]

theorem subMat_scale {k : Nat} (s : ℤ) (G_Z : Matrix (Fin 6) (Fin 6) ℤ)
    (G_Q : Matrix (Fin 6) (Fin 6) ℚ) (off : Nat) (hoff : off + k ≤ 6)
    (hs : (s : ℚ) • G_Q = toQ G_Z) :
    (s : ℚ) • Matrix.of (fun (i j : Fin k) => G_Q ⟨i.val + off, by omega⟩ ⟨j.val + off, by omega⟩) =
    toQ (Matrix.of (fun (i j : Fin k) => G_Z ⟨i.val + off, by omega⟩ ⟨j.val + off, by omega⟩)) := by
  ext i j
  exact congrFun (congrFun hs ⟨i.val + off, by omega⟩) ⟨j.val + off, by omega⟩

theorem subMat_add_one_scale {k : Nat} (s : ℤ) (G_Z : Matrix (Fin 6) (Fin 6) ℤ)
    (G_Q : Matrix (Fin 6) (Fin 6) ℚ) (off : Nat) (hoff : off + k ≤ 6)
    (hs : (s : ℚ) • G_Q = toQ G_Z) :
    (s : ℚ) • (1 + Matrix.of (fun (i j : Fin k) => G_Q ⟨i.val + off, by omega⟩ ⟨j.val + off, by omega⟩)) =
    toQ ((s : ℤ) • 1 + Matrix.of (fun (i j : Fin k) => G_Z ⟨i.val + off, by omega⟩ ⟨j.val + off, by omega⟩)) := by
  rw [smul_add, subMat_scale s G_Z G_Q off hoff hs, toQ_add, toQ_zsmul, toQ_one]

theorem cayley_bogoliubov_counterexample :
    (R_bogᵀ * R_bog = 1 ∧ R_bog.det = 1 ∧ Gamma_bogᵀ = -Gamma_bog ∧ Gamma_bog * Gamma_bog = -1) ∧
    (rho_bogᵀ = rho_bog ∧ rho_bog * rho_bog = rho_bog ∧ rho_bog.trace = 1 ∧
      fockMajoranaCov rho_bog = Gamma_bog) ∧
    (fockZ2_3 rho_bog = 1 / 9 ∧
      (1 / 16 : ℚ) * (replicaL_11 (subAB Gamma_bog)).det = 1 / 9 ∧
      fockEA rho_bog = 5 / 9 ∧ (1 / 2 : ℚ) * (1 + subA Gamma_bog).det = 5 / 9 ∧
      fockEB rho_bog = 5 / 9 ∧ (1 / 2 : ℚ) * (1 + subB Gamma_bog).det = 5 / 9 ∧
      fockEC rho_bog = 5 / 9 ∧ (1 / 4 : ℚ) * (1 + subAB Gamma_bog).det = 5 / 9) ∧
    (fockZ2_3 rho_bog / (fockEA rho_bog * fockEB rho_bog * fockEC rho_bog) = 81 / 125 ∧
      fockZ2_3 rho_bog ≠ fockEA rho_bog * fockEB rho_bog * fockEC rho_bog) ∧
    (-(1 / 2 : ℝ) * Real.log ((81 : ℝ) / 125) > 0 ∧
      -(1 / 2 : ℝ) * Real.log ((81 : ℝ) / 125) ≠ 0) := by
  have hA_skew : A_bogᵀ = -A_bog := by
    have h : A_bog_Zᵀ = -A_bog_Z := by decide
    dsimp [A_bog]; rw [toQ_transpose, h, toQ_neg]
  have hR_inv : (1 + A_bog) * U_bog = 1 := by
    have h : (1 + A_bog_Z) * U3_bog_Z = (3 : ℤ) • 1 := by decide
    have hQ := congrArg toQ h
    rw [toQ_mul, toQ_add, toQ_one, toQ_zsmul, toQ_one] at hQ
    dsimp [U_bog, A_bog]; rw [mul_smul_comm, hQ, smul_smul]; norm_num
  have hL_inv : U_bog * (1 + A_bog) = 1 := by
    have h : U3_bog_Z * (1 + A_bog_Z) = (3 : ℤ) • 1 := by decide
    have hQ := congrArg toQ h
    rw [toQ_mul, toQ_add, toQ_one, toQ_zsmul, toQ_one] at hQ
    dsimp [U_bog, A_bog]; rw [smul_mul_assoc, hQ, smul_smul]; norm_num
  have hG0_skew : Gamma0_3ᵀ = -Gamma0_3 := by
    have h : Gamma0_3_Zᵀ = -Gamma0_3_Z := by decide
    dsimp [Gamma0_3]; rw [toQ_transpose, h, toQ_neg]
  have hG0_sq : Gamma0_3 * Gamma0_3 = -1 := by
    have h : Gamma0_3_Z * Gamma0_3_Z = -1 := by decide
    dsimp [Gamma0_3]; rw [← toQ_mul, h, toQ_neg, toQ_one]
  have hCay := cayley_pure_gaussian A_bog U_bog Gamma0_3 hA_skew hR_inv hL_inv hG0_skew hG0_sq
  have hrho_T : rho_bogᵀ = rho_bog := by
    have h : rho3_bog_Zᵀ = rho3_bog_Z := by decide
    dsimp [rho_bog]; rw [toQ_transpose, h]
  have hrho_sq : rho_bog * rho_bog = rho_bog := by
    have h : rho3_bog_Z * rho3_bog_Z = (3 : ℤ) • rho3_bog_Z := by decide
    have hQ := congrArg toQ h
    rw [toQ_mul, toQ_zsmul] at hQ
    dsimp [rho_bog]; rw [smul_mul_smul_comm, hQ, smul_smul]; norm_num
  have hrho_tr : rho_bog.trace = 1 := by
    have h : rho3_bog_Z.trace = 3 := by decide
    dsimp [rho_bog]; rw [trace_smul]
    have htr : (toQ rho3_bog_Z).trace = (rho3_bog_Z.trace : ℚ) := by
      simp [Matrix.trace, toQ, RingHom.mapMatrix_apply]
    rw [htr, h]; norm_num
  have hcov : fockMajoranaCov rho_bog = Gamma_bog := by
    dsimp [rho_bog]
    rw [fockMajoranaCov_scale]
    have h : fockMajoranaCov_Z rho3_bog_Z = G3_bog_Z := by decide
    rw [h, ← Gamma_bog_scale, smul_smul]; norm_num
  have hZf : fockZ2_3 rho_bog = 1 / 9 := by
    rw [fockZ2_3_scale 3 (by norm_num) rho_bog rho3_bog_Z rfl]
    have h : fockZ2_3 rho3_bog_Z = 9 := by decide
    rw [h]; norm_num
  have hEAf : fockEA rho_bog = 5 / 9 := by
    rw [fockEA_scale 3 (by norm_num) rho_bog rho3_bog_Z rfl]
    have h : fockEA rho3_bog_Z = 5 := by decide
    rw [h]; norm_num
  have hEBf : fockEB rho_bog = 5 / 9 := by
    rw [fockEB_scale 3 (by norm_num) rho_bog rho3_bog_Z rfl]
    have h : fockEB rho3_bog_Z = 5 := by decide
    rw [h]; norm_num
  have hECf : fockEC rho_bog = 5 / 9 := by
    rw [fockEC_scale 3 (by norm_num) rho_bog rho3_bog_Z rfl]
    have h : fockEC rho3_bog_Z = 5 := by decide
    rw [h]; norm_num
  have hDetL : (replicaL_11 (subAB Gamma_bog)).det = 16 / 9 := by
    have hsc := replicaL_scale_toQ 3 G3_bog_Z Gamma_bog Gamma_bog_scale
    rw [det_of_int_lu (replicaL_11 (subAB Gamma_bog))
      (replicaL_scaled 3 (subAB_Z G3_bog_Z)) Lb_low_Z Lb_up_Z 3 225
      (by norm_num) (by norm_num) hsc (by decide)
      (lowerTri_of_bool _ (by decide)) (upperTri_of_bool _ (by decide))]
    have hp : (∏ i, Lb_low_Z i i) * (∏ i, Lb_up_Z i i) = 76613915061035156250000 := by decide
    rw [hp]; norm_num
  have hDetAB : (1 + subAB Gamma_bog).det = 20 / 9 := by
    have hsc := subMat_add_one_scale (k := 4) 3 G3_bog_Z Gamma_bog 0 (by omega) Gamma_bog_scale
    rw [det_of_int_lu (1 + subAB Gamma_bog)
      ((3 : ℤ) • 1 + subAB_Z G3_bog_Z) IpGAB_b_low_Z IpGAB_b_up_Z 3 11025
      (by norm_num) (by norm_num) hsc (by decide)
      (lowerTri_of_bool _ (by decide)) (upperTri_of_bool _ (by decide))]
    have hp : (∏ i, IpGAB_b_low_Z i i) * (∏ i, IpGAB_b_up_Z i i) = 2659419798820312500 := by decide
    rw [hp]; norm_num
  have hDetA : (1 + subA Gamma_bog).det = 10 / 9 := by
    have hsc := subMat_add_one_scale (k := 2) 3 G3_bog_Z Gamma_bog 0 (by omega) Gamma_bog_scale
    have hd := congrArg Matrix.det hsc
    rw [det_smul, Fintype.card_fin, toQ_det] at hd
    have hz : ((3 : ℤ) • 1 + subA_Z G3_bog_Z).det = 10 := by decide
    change (3 : ℚ) ^ 2 * (1 + subA Gamma_bog).det = (((3 : ℤ) • 1 + subA_Z G3_bog_Z).det : ℚ) at hd
    rw [hz] at hd; push_cast at hd; linarith
  have hDetB : (1 + subB Gamma_bog).det = 10 / 9 := by
    have hsc := subMat_add_one_scale (k := 2) 3 G3_bog_Z Gamma_bog 2 (by omega) Gamma_bog_scale
    have hd := congrArg Matrix.det hsc
    rw [det_smul, Fintype.card_fin, toQ_det] at hd
    have hz : ((3 : ℤ) • 1 + subB_Z G3_bog_Z).det = 10 := by decide
    change (3 : ℚ) ^ 2 * (1 + subB Gamma_bog).det = (((3 : ℤ) • 1 + subB_Z G3_bog_Z).det : ℚ) at hd
    rw [hz] at hd; push_cast at hd; linarith
  have hGM_pos : -(1 / 2 : ℝ) * Real.log ((81 : ℝ) / 125) > 0 := by
    have hinv : ((81 : ℝ) / 125) = ((125 : ℝ) / 81)⁻¹ := by norm_num
    rw [hinv, Real.log_inv]
    have hlog : 0 < Real.log ((125 : ℝ) / 81) := Real.log_pos (by norm_num)
    linarith
  refine ⟨⟨hCay.1, hCay.2.2.1, hCay.2.2.2.1, hCay.2.2.2.2⟩,
    ⟨hrho_T, hrho_sq, hrho_tr, hcov⟩,
    ⟨hZf, by rw [hDetL]; norm_num,
     hEAf, by rw [hDetA]; norm_num,
     hEBf, by rw [hDetB]; norm_num,
     hECf, by rw [hDetAB]; norm_num⟩,
    ⟨by rw [hZf, hEAf, hEBf, hECf]; norm_num,
     by rw [hZf, hEAf, hEBf, hECf]; norm_num⟩,
    ⟨hGM_pos, ne_of_gt hGM_pos⟩⟩

/-! ## 5. Witness 2: `U(1)` Particle-Number-Conserving Rational Slater Counterexample -/

def A_sl_Z : Matrix (Fin 6) (Fin 6) ℤ :=
  ![![0, 0, -1, 0, 0, 0],
    ![0, 0, 0, 0, 0, 1],
    ![1, 0, 0, 0, -1, 0],
    ![0, 0, 0, 0, 0, 1],
    ![0, 0, 1, 0, 0, 0],
    ![0, -1, 0, -1, 0, 0]]

def U3_sl_Z : Matrix (Fin 6) (Fin 6) ℤ :=
  ![![2, 0, 1, 0, 1, 0],
    ![0, 2, 0, -1, 0, -1],
    ![-1, 0, 1, 0, 1, 0],
    ![0, -1, 0, 2, 0, -1],
    ![1, 0, -1, 0, 2, 0],
    ![0, 1, 0, 1, 0, 1]]

def G9_sl_Z : Matrix (Fin 6) (Fin 6) ℤ :=
  ![![0, -7, 0, -4, 0, 4],
    ![7, 0, 4, 0, -4, 0],
    ![0, -4, 0, -1, 0, -8],
    ![4, 0, 1, 0, 8, 0],
    ![0, 4, 0, -8, 0, -1],
    ![-4, 0, 8, 0, 1, 0]]

def A_slater : Matrix (Fin 6) (Fin 6) ℚ := toQ A_sl_Z
def U_slater : Matrix (Fin 6) (Fin 6) ℚ := (3 : ℚ)⁻¹ • toQ U3_sl_Z
def R_slater : Matrix (Fin 6) (Fin 6) ℚ := (1 - A_slater) * U_slater
def Gamma_slater : Matrix (Fin 6) (Fin 6) ℚ := R_slater * Gamma0_3 * R_slaterᵀ

def psi3_sl_Z : Fin 8 → ℤ := ![0, 0, 0, 1, 0, 2, 2, 0]
def rho9_sl_Z : Matrix (Fin 8) (Fin 8) ℤ := Matrix.of fun i j => psi3_sl_Z i * psi3_sl_Z j
def psi_slater : Fin 8 → ℚ := fun i => (3 : ℚ)⁻¹ * (psi3_sl_Z i : ℚ)
def rho_slater : Matrix (Fin 8) (Fin 8) ℚ := (9 : ℚ)⁻¹ • toQ rho9_sl_Z

def Ls_low_Z : Matrix (Fin 8) (Fin 8) ℤ :=
  ![![585, 0, 0, 0, 0, 0, 0, 0],
    ![-455, 585, 0, 0, 0, 0, 0, 0],
    ![0, 0, 585, 0, 0, 0, 0, 0],
    ![0, 0, 0, 585, 0, 0, 0, 0],
    ![0, 0, 0, 0, 585, 0, 0, 0],
    ![0, 0, 0, 0, 455, 585, 0, 0],
    ![0, 162, 72, 9, 4, -18, 585, 0],
    ![-260, 126, -9, 72, 32, 18, 0, 585]]

def Ls_up_Z : Matrix (Fin 8) (Fin 8) ℤ :=
  ![![5265, 4095, 0, 2340, 0, 0, 0, 0],
    ![0, 8450, -2340, 1820, 0, 0, 0, 0],
    ![0, 0, 5265, 0, 0, 2340, 0, 585],
    ![0, 0, 0, 5265, -2340, 0, -585, 0],
    ![0, 0, 0, 0, 5265, -4095, 0, -2340],
    ![0, 0, 0, 0, 0, 8450, 2340, 1820],
    ![0, 0, 0, 0, 0, 0, 5346, 0],
    ![0, 0, 0, 0, 0, 0, 0, 5346]]

def IpGAB_s_low_Z : Matrix (Fin 4) (Fin 4) ℤ :=
  ![![42705, 0, 0, 0],
    ![33215, 42705, 0, 0],
    ![0, -11826, 42705, 0],
    ![18980, 9198, 585, 42705]]

def IpGAB_s_up_Z : Matrix (Fin 4) (Fin 4) ℤ :=
  ![![384345, -298935, 0, -170820],
    ![0, 616850, 170820, 132860],
    ![0, 0, 431649, -5913],
    ![0, 0, 0, 431730]]

theorem Gamma_slater_scale : (9 : ℚ) • Gamma_slater = toQ G9_sl_Z := by
  have hZ : ((1 - A_sl_Z) * U3_sl_Z) * Gamma0_3_Z * ((1 - A_sl_Z) * U3_sl_Z)ᵀ = G9_sl_Z := by
    decide
  have hQ := congrArg toQ hZ
  rw [toQ_mul, toQ_mul, ← toQ_transpose, toQ_mul, toQ_sub, toQ_one] at hQ
  dsimp [Gamma_slater, R_slater, U_slater, A_slater, Gamma0_3]
  have hR : (1 - toQ A_sl_Z) * ((3 : ℚ)⁻¹ • toQ U3_sl_Z) =
      (3 : ℚ)⁻¹ • ((1 - toQ A_sl_Z) * toQ U3_sl_Z) := mul_smul_comm _ _ _
  have hRT : ((3 : ℚ)⁻¹ • ((1 - toQ A_sl_Z) * toQ U3_sl_Z))ᵀ =
      (3 : ℚ)⁻¹ • ((1 - toQ A_sl_Z) * toQ U3_sl_Z)ᵀ := rfl
  rw [hR, hRT, smul_mul_assoc, mul_smul_comm, smul_mul_assoc, hQ, smul_smul, smul_smul]
  have hc : (9 : ℚ) * (3 : ℚ)⁻¹ * (3 : ℚ)⁻¹ = 1 := by norm_num
  rw [hc, one_smul]

theorem cayley_slater_u1_counterexample :
    ((∑ i : Fin 8, psi_slater i ^ 2) = 1 ∧
      rho_slater = Matrix.of (fun i j => psi_slater i * psi_slater j)) ∧
    (R_slaterᵀ * R_slater = 1 ∧ R_slater.det = 1 ∧
      Gamma_slaterᵀ = -Gamma_slater ∧ Gamma_slater * Gamma_slater = -1) ∧
    (fockMajoranaCov rho_slater = Gamma_slater) ∧
    (fockZ2_3 rho_slater = 121 / 729 ∧
      (1 / 16 : ℚ) * (replicaL_11 (subAB Gamma_slater)).det = 121 / 729 ∧
      fockEA rho_slater = 65 / 81 ∧ (1 / 2 : ℚ) * (1 + subA Gamma_slater).det = 65 / 81 ∧
      fockEB rho_slater = 41 / 81 ∧ (1 / 2 : ℚ) * (1 + subB Gamma_slater).det = 41 / 81 ∧
      fockEC rho_slater = 41 / 81 ∧ (1 / 4 : ℚ) * (1 + subAB Gamma_slater).det = 41 / 81) ∧
    (fockZ2_3 rho_slater / (fockEA rho_slater * fockEB rho_slater * fockEC rho_slater) =
        88209 / 109265 ∧
      -(1 / 2 : ℝ) * Real.log ((88209 : ℝ) / 109265) > 0) := by
  have hnorm : (∑ i : Fin 8, psi_slater i ^ 2) = 1 := by
    have hz : (∑ i : Fin 8, psi3_sl_Z i ^ 2) = 9 := by decide
    have hq : (∑ i : Fin 8, psi_slater i ^ 2) = (9 : ℚ)⁻¹ * ((∑ i : Fin 8, psi3_sl_Z i ^ 2 : ℤ) : ℚ) := by
      dsimp [psi_slater]; push_cast; rw [Finset.mul_sum]
      apply Finset.sum_congr rfl; intro i _; ring
    rw [hq, hz]; norm_num
  have hrho_outer : rho_slater = Matrix.of (fun i j => psi_slater i * psi_slater j) := by
    ext i j
    simp [rho_slater, rho9_sl_Z, psi_slater, toQ, RingHom.mapMatrix_apply]
    ring
  have hA_skew : A_slaterᵀ = -A_slater := by
    have h : A_sl_Zᵀ = -A_sl_Z := by decide
    dsimp [A_slater]; rw [toQ_transpose, h, toQ_neg]
  have hR_inv : (1 + A_slater) * U_slater = 1 := by
    have h : (1 + A_sl_Z) * U3_sl_Z = (3 : ℤ) • 1 := by decide
    have hQ := congrArg toQ h
    rw [toQ_mul, toQ_add, toQ_one, toQ_zsmul, toQ_one] at hQ
    dsimp [U_slater, A_slater]; rw [mul_smul_comm, hQ, smul_smul]; norm_num
  have hL_inv : U_slater * (1 + A_slater) = 1 := by
    have h : U3_sl_Z * (1 + A_sl_Z) = (3 : ℤ) • 1 := by decide
    have hQ := congrArg toQ h
    rw [toQ_mul, toQ_add, toQ_one, toQ_zsmul, toQ_one] at hQ
    dsimp [U_slater, A_slater]; rw [smul_mul_assoc, hQ, smul_smul]; norm_num
  have hG0_skew : Gamma0_3ᵀ = -Gamma0_3 := by
    have h : Gamma0_3_Zᵀ = -Gamma0_3_Z := by decide
    dsimp [Gamma0_3]; rw [toQ_transpose, h, toQ_neg]
  have hG0_sq : Gamma0_3 * Gamma0_3 = -1 := by
    have h : Gamma0_3_Z * Gamma0_3_Z = -1 := by decide
    dsimp [Gamma0_3]; rw [← toQ_mul, h, toQ_neg, toQ_one]
  have hCay := cayley_pure_gaussian A_slater U_slater Gamma0_3 hA_skew hR_inv hL_inv hG0_skew hG0_sq
  have hcov : fockMajoranaCov rho_slater = Gamma_slater := by
    dsimp [rho_slater]
    rw [fockMajoranaCov_scale]
    have h : fockMajoranaCov_Z rho9_sl_Z = G9_sl_Z := by decide
    rw [h, ← Gamma_slater_scale, smul_smul]; norm_num
  have hZf : fockZ2_3 rho_slater = 121 / 729 := by
    rw [fockZ2_3_scale 9 (by norm_num) rho_slater rho9_sl_Z rfl]
    have h : fockZ2_3 rho9_sl_Z = 1089 := by decide
    rw [h]; norm_num
  have hEAf : fockEA rho_slater = 65 / 81 := by
    rw [fockEA_scale 9 (by norm_num) rho_slater rho9_sl_Z rfl]
    have h : fockEA rho9_sl_Z = 65 := by decide
    rw [h]; norm_num
  have hEBf : fockEB rho_slater = 41 / 81 := by
    rw [fockEB_scale 9 (by norm_num) rho_slater rho9_sl_Z rfl]
    have h : fockEB rho9_sl_Z = 41 := by decide
    rw [h]; norm_num
  have hECf : fockEC rho_slater = 41 / 81 := by
    rw [fockEC_scale 9 (by norm_num) rho_slater rho9_sl_Z rfl]
    have h : fockEC rho9_sl_Z = 41 := by decide
    rw [h]; norm_num
  have hDetL : (replicaL_11 (subAB Gamma_slater)).det = 1936 / 729 := by
    have hsc := replicaL_scale_toQ 9 G9_sl_Z Gamma_slater Gamma_slater_scale
    rw [det_of_int_lu (replicaL_11 (subAB Gamma_slater))
      (replicaL_scaled 9 (subAB_Z G9_sl_Z)) Ls_low_Z Ls_up_Z 9 342225
      (by norm_num) (by norm_num) hsc (by decide)
      (lowerTri_of_bool _ (by decide)) (upperTri_of_bool _ (by decide))]
    have hp : (∏ i, Ls_low_Z i i) * (∏ i, Ls_up_Z i i) =
        21508580908459964889379876914021436030393066406250000 := by decide
    rw [hp]; norm_num
  have hDetAB : (1 + subAB Gamma_slater).det = 164 / 81 := by
    have hsc := subMat_add_one_scale (k := 4) 9 G9_sl_Z Gamma_slater 0 (by omega) Gamma_slater_scale
    rw [det_of_int_lu (1 + subAB Gamma_slater)
      ((9 : ℤ) • 1 + subAB_Z G9_sl_Z) IpGAB_s_low_Z IpGAB_s_up_Z 9 1823717025
      (by norm_num) (by norm_num) hsc (by decide)
      (lowerTri_of_bool _ (by decide)) (upperTri_of_bool _ (by decide))]
    have hp : (∏ i, IpGAB_s_low_Z i i) * (∏ i, IpGAB_s_up_Z i i) =
        146946307179074156959495542167779439062500 := by decide
    rw [hp]; norm_num
  have hDetA : (1 + subA Gamma_slater).det = 130 / 81 := by
    have hsc := subMat_add_one_scale (k := 2) 9 G9_sl_Z Gamma_slater 0 (by omega) Gamma_slater_scale
    have hd := congrArg Matrix.det hsc
    rw [det_smul, Fintype.card_fin, toQ_det] at hd
    have hz : ((9 : ℤ) • 1 + subA_Z G9_sl_Z).det = 130 := by decide
    change (9 : ℚ) ^ 2 * (1 + subA Gamma_slater).det = (((9 : ℤ) • 1 + subA_Z G9_sl_Z).det : ℚ) at hd
    rw [hz] at hd; push_cast at hd; linarith
  have hDetB : (1 + subB Gamma_slater).det = 82 / 81 := by
    have hsc := subMat_add_one_scale (k := 2) 9 G9_sl_Z Gamma_slater 2 (by omega) Gamma_slater_scale
    have hd := congrArg Matrix.det hsc
    rw [det_smul, Fintype.card_fin, toQ_det] at hd
    have hz : ((9 : ℤ) • 1 + subB_Z G9_sl_Z).det = 82 := by decide
    change (9 : ℚ) ^ 2 * (1 + subB Gamma_slater).det = (((9 : ℤ) • 1 + subB_Z G9_sl_Z).det : ℚ) at hd
    rw [hz] at hd; push_cast at hd; linarith
  have hGM_pos : -(1 / 2 : ℝ) * Real.log ((88209 : ℝ) / 109265) > 0 := by
    have hinv : ((88209 : ℝ) / 109265) = ((109265 : ℝ) / 88209)⁻¹ := by norm_num
    rw [hinv, Real.log_inv]
    have hlog : 0 < Real.log ((109265 : ℝ) / 88209) := Real.log_pos (by norm_num)
    linarith
  exact ⟨⟨hnorm, hrho_outer⟩,
    ⟨hCay.1, hCay.2.2.1, hCay.2.2.2.1, hCay.2.2.2.2⟩,
    hcov,
    ⟨hZf, by rw [hDetL]; norm_num,
     hEAf, by rw [hDetA]; norm_num,
     hEBf, by rw [hDetB]; norm_num,
     hECf, by rw [hDetAB]; norm_num⟩,
    ⟨by rw [hZf, hEAf, hEBf, hECf]; norm_num, hGM_pos⟩⟩

/-! ## 6. Arbitrary Tripartite Mode Dimensions `(M_A, M_B, M_C)` via Block Vacuum Padding -/

def omega1_Z : Matrix (Fin 2) (Fin 2) ℤ := ![![0, 1], ![-1, 0]]
def omega1 : Matrix (Fin 2) (Fin 2) ℚ := toQ omega1_Z

abbrev vacIdx : Nat → Type
  | 0 => Fin 0
  | k + 1 => Fin 2 ⊕ vacIdx k

instance vacIdxFintype : (k : Nat) → Fintype (vacIdx k)
  | 0 => Fin.fintype 0
  | k + 1 => @instFintypeSum (Fin 2) (vacIdx k) inferInstance (vacIdxFintype k)

instance vacIdxDecEq : (k : Nat) → DecidableEq (vacIdx k)
  | 0 => instDecidableEqFin 0
  | k + 1 => @instDecidableEqSum (Fin 2) (vacIdx k) inferInstance (vacIdxDecEq k)

def vacCov : (k : Nat) → Matrix (vacIdx k) (vacIdx k) ℚ
  | 0 => 0
  | k + 1 => fromBlocks omega1 0 0 (vacCov k)

theorem vacCov_skew : ∀ k, (vacCov k)ᵀ = -vacCov k
  | 0 => by ext i; exact Fin.elim0 i
  | k + 1 => by
    have hω : omega1ᵀ = -omega1 := by
      have hz : omega1_Zᵀ = -omega1_Z := by decide
      dsimp [omega1]; rw [toQ_transpose, hz, toQ_neg]
    dsimp [vacCov]
    rw [fromBlocks_transpose, fromBlocks_neg, hω, vacCov_skew k]
    simp only [transpose_zero, neg_zero]

theorem vacCov_sq : ∀ k, vacCov k * vacCov k = -1
  | 0 => by ext i; exact Fin.elim0 i
  | k + 1 => by
    have hω : omega1 * omega1 = -1 := by
      have hz : omega1_Z * omega1_Z = -1 := by decide
      dsimp [omega1]; rw [← toQ_mul, hz, toQ_neg, toQ_one]
    dsimp [vacCov]
    rw [fromBlocks_multiply, hω, vacCov_sq k]
    simp only [Matrix.mul_zero, Matrix.zero_mul, add_zero, zero_add]
    rw [← fromBlocks_one, fromBlocks_neg]
    simp only [neg_zero]

theorem det_one_add_vacCov : ∀ k, (1 + vacCov k).det = (2 : ℚ) ^ k
  | 0 => by
    have h0 : (1 : Matrix (vacIdx 0) (vacIdx 0) ℚ) + vacCov 0 = 1 := by
      ext i; exact Fin.elim0 i
    rw [h0, det_one, pow_zero]
  | k + 1 => by
    have h1 : (1 : Matrix (vacIdx (k + 1)) (vacIdx (k + 1)) ℚ) + vacCov (k + 1) =
        fromBlocks (1 + omega1) 0 0 (1 + vacCov k) := by
      dsimp [vacCov]
      rw [← fromBlocks_one, fromBlocks_add]
      simp only [add_zero]
    have hω : (1 + omega1).det = 2 := by
      have hz : (1 + omega1_Z).det = 2 := by decide
      have hq : (1 : Matrix (Fin 2) (Fin 2) ℚ) + omega1 = toQ (1 + omega1_Z) := by
        simp [omega1]
      rw [hq, toQ_det, hz]; norm_num
    rw [h1, det_fromBlocks_zero₂₁, hω, det_one_add_vacCov k, pow_succ']

abbrev TwoTwo := Fin 2 ⊕ Fin 2

def vacRepBlockA : Matrix TwoTwo TwoTwo ℚ :=
  fromBlocks (1 - omega1) 0 0 (1 + omega1)

def vacRepBlockB : Matrix TwoTwo TwoTwo ℚ :=
  fromBlocks 1 (-omega1) (-omega1) 1

abbrev padRepIdx : Nat → Type
  | 0 => Fin 0
  | k + 1 => TwoTwo ⊕ padRepIdx k

instance padRepIdxFintype : (k : Nat) → Fintype (padRepIdx k)
  | 0 => Fin.fintype 0
  | k + 1 => @instFintypeSum TwoTwo (padRepIdx k) inferInstance (padRepIdxFintype k)

instance padRepIdxDecEq : (k : Nat) → DecidableEq (padRepIdx k)
  | 0 => instDecidableEqFin 0
  | k + 1 => @instDecidableEqSum TwoTwo (padRepIdx k) inferInstance (padRepIdxDecEq k)

def vacRepMatA : (k : Nat) → Matrix (padRepIdx k) (padRepIdx k) ℚ
  | 0 => 1
  | k + 1 => fromBlocks vacRepBlockA 0 0 (vacRepMatA k)

def vacRepMatB : (k : Nat) → Matrix (padRepIdx k) (padRepIdx k) ℚ
  | 0 => 1
  | k + 1 => fromBlocks vacRepBlockB 0 0 (vacRepMatB k)

theorem det_vacRepMatA : ∀ k, (vacRepMatA k).det = (4 : ℚ) ^ k
  | 0 => by dsimp [vacRepMatA]; rw [det_one, pow_zero]
  | k + 1 => by
    have hb : vacRepBlockA.det = 4 := by
      unfold vacRepBlockA
      rw [det_fromBlocks_zero₂₁]
      have h1 : (1 - omega1).det = 2 := by
        have hz : (1 - omega1_Z).det = 2 := by decide
        have hq : (1 : Matrix (Fin 2) (Fin 2) ℚ) - omega1 = toQ (1 - omega1_Z) := by
          simp [omega1]
        rw [hq, toQ_det, hz]; norm_num
      have h2 : (1 + omega1).det = 2 := by
        have hz : (1 + omega1_Z).det = 2 := by decide
        have hq : (1 : Matrix (Fin 2) (Fin 2) ℚ) + omega1 = toQ (1 + omega1_Z) := by
          simp [omega1]
        rw [hq, toQ_det, hz]; norm_num
      rw [h1, h2]; norm_num
    dsimp [vacRepMatA]
    rw [det_fromBlocks_zero₂₁, hb, det_vacRepMatA k, pow_succ']

theorem det_vacRepMatB : ∀ k, (vacRepMatB k).det = (4 : ℚ) ^ k
  | 0 => by dsimp [vacRepMatB]; rw [det_one, pow_zero]
  | k + 1 => by
    have hb : vacRepBlockB.det = 4 := by
      have hω2 : omega1 * omega1 = -1 := by
        have hz : omega1_Z * omega1_Z = -1 := by decide
        dsimp [omega1]; rw [← toQ_mul, hz, toQ_neg, toQ_one]
      let L : Matrix TwoTwo TwoTwo ℚ :=
        fromBlocks (1 : Matrix (Fin 2) (Fin 2) ℚ) 0 (-omega1) (1 : Matrix (Fin 2) (Fin 2) ℚ)
      let U : Matrix TwoTwo TwoTwo ℚ :=
        fromBlocks (1 : Matrix (Fin 2) (Fin 2) ℚ) (-omega1) 0
          ((2 : ℚ) • (1 : Matrix (Fin 2) (Fin 2) ℚ))
      have hlu : L * U = vacRepBlockB := by
        dsimp [L, U, vacRepBlockB]
        simp only [fromBlocks_multiply, mul_zero, zero_mul, add_zero, one_mul, mul_one,
          neg_mul_neg, hω2]
        congr 1
        ext i j; fin_cases i <;> fin_cases j <;> norm_num
      rw [← hlu, det_mul]
      have hL : L.det = 1 := by
        have htr : (Lᵀ).det = 1 := by
          dsimp [L]
          rw [fromBlocks_transpose, transpose_zero, det_fromBlocks_zero₂₁, transpose_one,
            det_one, mul_one]
        rwa [det_transpose] at htr
      have hU : U.det = 4 := by
        dsimp [U]
        rw [det_fromBlocks_zero₂₁, det_one, one_mul, det_smul, Fintype.card_fin, det_one]; norm_num
      rw [hL, hU, one_mul]
    dsimp [vacRepMatB]
    rw [det_fromBlocks_zero₂₁, hb, det_vacRepMatB k, pow_succ']

theorem arbitrary_modes_nonvanishing (kA kB kC : Nat) :
    let Γ_full := fromBlocks Gamma_bog 0 0 (vacCov (kA + kB + kC))
    let EA := ((1 / 2 : ℚ) ^ (1 + kA)) * (fromBlocks (1 + subA Gamma_bog) 0 0 (1 + vacCov kA)).det
    let EB := ((1 / 2 : ℚ) ^ (1 + kB)) * (fromBlocks (1 + subB Gamma_bog) 0 0 (1 + vacCov kB)).det
    let EC := ((1 / 2 : ℚ) ^ (2 + kA + kB)) *
      (fromBlocks (1 + subAB Gamma_bog) 0 0 (1 + vacCov (kA + kB))).det
    let Z2_3 := ((1 / 4 : ℚ) ^ (2 + kA + kB)) *
      (fromBlocks (replicaL_11 (subAB Gamma_bog)) 0 0
        (fromBlocks (vacRepMatA kA) 0 0 (vacRepMatB kB))).det
    Γ_fullᵀ = -Γ_full ∧ Γ_full * Γ_full = -1 ∧
    EA = 5 / 9 ∧ EB = 5 / 9 ∧ EC = 5 / 9 ∧ Z2_3 = 1 / 9 ∧ Z2_3 ≠ EA * EB * EC := by
  intro Γ_full EA EB EC Z2_3
  have hBog := cayley_bogoliubov_counterexample
  have hG_skew : Γ_fullᵀ = -Γ_full := by
    dsimp [Γ_full]
    rw [fromBlocks_transpose, fromBlocks_neg, hBog.1.2.2.1, vacCov_skew]
    simp only [transpose_zero, neg_zero]
  have hG_sq : Γ_full * Γ_full = -1 := by
    dsimp [Γ_full]
    rw [fromBlocks_multiply, hBog.1.2.2.2, vacCov_sq]
    simp only [Matrix.mul_zero, Matrix.zero_mul, add_zero, zero_add]
    rw [← fromBlocks_one, fromBlocks_neg]
    simp only [neg_zero]
  have hDetA : (1 + subA Gamma_bog).det = 10 / 9 := by
    have h := hBog.2.2.1.2.2.2.1; linarith
  have hDetB : (1 + subB Gamma_bog).det = 10 / 9 := by
    have h := hBog.2.2.1.2.2.2.2.2.1; linarith
  have hDetAB : (1 + subAB Gamma_bog).det = 20 / 9 := by
    have h := hBog.2.2.1.2.2.2.2.2.2.2; linarith
  have hDetL : (replicaL_11 (subAB Gamma_bog)).det = 16 / 9 := by
    have h := hBog.2.2.1.2.1; linarith
  have hEA : EA = 5 / 9 := by
    dsimp [EA]
    rw [det_fromBlocks_zero₂₁, det_one_add_vacCov, hDetA, pow_add, pow_one]
    have hcancel : (1 / 2 : ℚ) ^ kA * (2 : ℚ) ^ kA = 1 := by rw [← mul_pow]; norm_num
    linear_combination (5 / 9 : ℚ) * hcancel
  have hEB : EB = 5 / 9 := by
    dsimp [EB]
    rw [det_fromBlocks_zero₂₁, det_one_add_vacCov, hDetB, pow_add, pow_one]
    have hcancel : (1 / 2 : ℚ) ^ kB * (2 : ℚ) ^ kB = 1 := by rw [← mul_pow]; norm_num
    linear_combination (5 / 9 : ℚ) * hcancel
  have hEC : EC = 5 / 9 := by
    dsimp [EC]
    rw [det_fromBlocks_zero₂₁, det_one_add_vacCov, hDetAB,
      show 2 + kA + kB = 2 + (kA + kB) by omega, pow_add]
    have hcancel : (1 / 2 : ℚ) ^ (kA + kB) * (2 : ℚ) ^ (kA + kB) = 1 := by rw [← mul_pow]; norm_num
    linear_combination (5 / 9 : ℚ) * hcancel
  have hZ : Z2_3 = 1 / 9 := by
    dsimp [Z2_3]
    have h4 : (4 : ℚ) ^ kA * (4 : ℚ) ^ kB = (4 : ℚ) ^ (kA + kB) := (pow_add 4 kA kB).symm
    rw [det_fromBlocks_zero₂₁, det_fromBlocks_zero₂₁, det_vacRepMatA, det_vacRepMatB, hDetL, h4,
      show 2 + kA + kB = 2 + (kA + kB) by omega, pow_add]
    have hcancel : (1 / 4 : ℚ) ^ (kA + kB) * (4 : ℚ) ^ (kA + kB) = 1 := by rw [← mul_pow]; norm_num
    linear_combination (1 / 9 : ℚ) * hcancel
  refine ⟨hG_skew, hG_sq, hEA, hEB, hEC, hZ, ?_⟩
  rw [hEA, hEB, hEC, hZ]; norm_num

/-! ## 7. Sharp Universal Bounds & Zero-Locus Theorem on `(1, 1, 1)` + Continuous `σ` Family -/

theorem singular_value_factor_lt_one {σ : ℝ} (h0 : 0 < σ) (h1 : σ < 1) :
    (1 + σ ^ 4) / (1 + σ ^ 2) < 1 := by
  have hden : 0 < 1 + σ ^ 2 := by positivity
  rw [div_lt_one hden]
  have hdiff : (1 + σ ^ 2) - (1 + σ ^ 4) = σ ^ 2 * (1 - σ) * (1 + σ) := by ring
  have hpos : 0 < σ ^ 2 * (1 - σ) * (1 + σ) := by
    have : 0 < 1 - σ := by linarith
    positivity
  linarith

def eA_111 (p0 p1 p2 p3 : ℝ) : ℝ := (p0 + p1) ^ 2 + (p2 + p3) ^ 2
def eB_111 (p0 p1 p2 p3 : ℝ) : ℝ := (p0 + p2) ^ 2 + (p1 + p3) ^ 2
def eC_111 (p0 p1 p2 p3 : ℝ) : ℝ := (p0 + p3) ^ 2 + (p1 + p2) ^ 2
def z2_111 (p0 p1 p2 p3 : ℝ) : ℝ :=
  (p0 ^ 2 + p1 ^ 2 + p2 ^ 2 + p3 ^ 2) ^ 2 + 16 * p0 * p1 * p2 * p3

theorem tripartite_111_upper_bound {p0 p1 p2 p3 : ℝ}
    (h0 : 0 ≤ p0) (h1 : 0 ≤ p1) (h2 : 0 ≤ p2) (h3 : 0 ≤ p3)
    (hsum : p0 + p1 + p2 + p3 = 1) :
    z2_111 p0 p1 p2 p3 ≤ eA_111 p0 p1 p2 p3 * eB_111 p0 p1 p2 p3 * eC_111 p0 p1 p2 p3 := by
  let T1 :=
    p0 ^ 2 * p2 * p3 * (p0 - p1) ^ 2 + p0 ^ 2 * p1 * p3 * (p0 - p2) ^ 2 +
    p0 ^ 2 * p1 * p2 * (p0 - p3) ^ 2 + p1 ^ 2 * p2 * p3 * (p1 - p0) ^ 2 +
    p1 ^ 2 * p0 * p3 * (p1 - p2) ^ 2 + p1 ^ 2 * p0 * p2 * (p1 - p3) ^ 2 +
    p2 ^ 2 * p1 * p3 * (p2 - p0) ^ 2 + p2 ^ 2 * p0 * p3 * (p2 - p1) ^ 2 +
    p2 ^ 2 * p0 * p1 * (p2 - p3) ^ 2 + p3 ^ 2 * p1 * p2 * (p3 - p0) ^ 2 +
    p3 ^ 2 * p0 * p2 * (p3 - p1) ^ 2 + p3 ^ 2 * p0 * p1 * (p3 - p2) ^ 2
  let T2 :=
    p0 * (p2 ^ 2 * p3 + p2 * p3 ^ 2) * (p0 - p1) ^ 2 +
    p0 * (p1 ^ 2 * p3 + p1 * p3 ^ 2) * (p0 - p2) ^ 2 +
    p0 * (p1 ^ 2 * p2 + p1 * p2 ^ 2) * (p0 - p3) ^ 2 +
    p1 * (p2 ^ 2 * p3 + p2 * p3 ^ 2) * (1 * p1 - p0) ^ 2 +
    p1 * (p0 ^ 2 * p3 + p0 * p3 ^ 2) * (p1 - p2) ^ 2 +
    p1 * (p0 ^ 2 * p2 + p0 * p2 ^ 2) * (p1 - p3) ^ 2 +
    p2 * (p1 ^ 2 * p3 + p1 * p3 ^ 2) * (p2 - p0) ^ 2 +
    p2 * (p0 ^ 2 * p3 + p0 * p3 ^ 2) * (p2 - p1) ^ 2 +
    p2 * (p0 ^ 2 * p1 + p0 * p1 ^ 2) * (p2 - p3) ^ 2 +
    p3 * (p1 ^ 2 * p2 + p1 * p2 ^ 2) * (p3 - p0) ^ 2 +
    p3 * (p0 ^ 2 * p2 + p0 * p2 ^ 2) * (p3 - p1) ^ 2 +
    p3 * (p0 ^ 2 * p1 + p0 * p1 ^ 2) * (p3 - p2) ^ 2
  let T3 :=
    p0 ^ 2 * p1 ^ 2 * (p2 - p3) ^ 2 + p0 ^ 2 * p2 ^ 2 * (p1 - p3) ^ 2 +
    p0 ^ 2 * p3 ^ 2 * (p1 - p2) ^ 2 + p1 ^ 2 * p2 ^ 2 * (p0 - p3) ^ 2 +
    p1 ^ 2 * p3 ^ 2 * (p0 - p2) ^ 2 + p2 ^ 2 * p3 ^ 2 * (p0 - p1) ^ 2
  let T4 :=
    p0 * p1 * p2 * p3 * ((p0 - p1) ^ 2 + (p0 - p2) ^ 2 + (p0 - p3) ^ 2 +
      (p1 - p2) ^ 2 + (p1 - p3) ^ 2 + (p2 - p3) ^ 2)
  have hid : 3 * (eA_111 p0 p1 p2 p3 * eB_111 p0 p1 p2 p3 * eC_111 p0 p1 p2 p3 -
      (p0 + p1 + p2 + p3) ^ 2 * z2_111 p0 p1 p2 p3) =
      12 * T1 + 12 * T2 + 8 * T3 + 16 * T4 := by
    unfold eA_111 eB_111 eC_111 z2_111; dsimp [T1, T2, T3, T4]; ring
  rw [hsum, one_pow, one_mul] at hid
  have hT1 : 0 ≤ T1 := by dsimp [T1]; positivity
  have hT2 : 0 ≤ T2 := by dsimp [T2]; positivity
  have hT3 : 0 ≤ T3 := by dsimp [T3]; positivity
  have hT4 : 0 ≤ T4 := by dsimp [T4]; positivity
  linarith

theorem tripartite_111_zero_iff {p0 p1 p2 p3 : ℝ}
    (h0 : 0 ≤ p0) (h1 : 0 ≤ p1) (h2 : 0 ≤ p2) (h3 : 0 ≤ p3)
    (hsum : p0 + p1 + p2 + p3 = 1) :
    z2_111 p0 p1 p2 p3 = eA_111 p0 p1 p2 p3 * eB_111 p0 p1 p2 p3 * eC_111 p0 p1 p2 p3 ↔
    ((p0 = 0 ∧ p1 = 0) ∨ (p0 = 0 ∧ p2 = 0) ∨ (p0 = 0 ∧ p3 = 0) ∨
     (p1 = 0 ∧ p2 = 0) ∨ (p1 = 0 ∧ p3 = 0) ∨ (p2 = 0 ∧ p3 = 0) ∨
     (p0 = 1 / 4 ∧ p1 = 1 / 4 ∧ p2 = 1 / 4 ∧ p3 = 1 / 4)) := by
  constructor
  · intro heq
    let T1 :=
      p0 ^ 2 * p2 * p3 * (p0 - p1) ^ 2 + p0 ^ 2 * p1 * p3 * (p0 - p2) ^ 2 +
      p0 ^ 2 * p1 * p2 * (p0 - p3) ^ 2 + p1 ^ 2 * p2 * p3 * (p1 - p0) ^ 2 +
      p1 ^ 2 * p0 * p3 * (p1 - p2) ^ 2 + p1 ^ 2 * p0 * p2 * (p1 - p3) ^ 2 +
      p2 ^ 2 * p1 * p3 * (p2 - p0) ^ 2 + p2 ^ 2 * p0 * p3 * (p2 - p1) ^ 2 +
      p2 ^ 2 * p0 * p1 * (p2 - p3) ^ 2 + p3 ^ 2 * p1 * p2 * (p3 - p0) ^ 2 +
      p3 ^ 2 * p0 * p2 * (p3 - p1) ^ 2 + p3 ^ 2 * p0 * p1 * (p3 - p2) ^ 2
    let T2 :=
      p0 * (p2 ^ 2 * p3 + p2 * p3 ^ 2) * (p0 - p1) ^ 2 +
      p0 * (p1 ^ 2 * p3 + p1 * p3 ^ 2) * (p0 - p2) ^ 2 +
      p0 * (p1 ^ 2 * p2 + p1 * p2 ^ 2) * (p0 - p3) ^ 2 +
      p1 * (p2 ^ 2 * p3 + p2 * p3 ^ 2) * (p1 - p0) ^ 2 +
      p1 * (p0 ^ 2 * p3 + p0 * p3 ^ 2) * (p1 - p2) ^ 2 +
      p1 * (p0 ^ 2 * p2 + p0 * p2 ^ 2) * (p1 - p3) ^ 2 +
      p2 * (p1 ^ 2 * p3 + p1 * p3 ^ 2) * (p2 - p0) ^ 2 +
      p2 * (p0 ^ 2 * p3 + p0 * p3 ^ 2) * (p2 - p1) ^ 2 +
      p2 * (p0 ^ 2 * p1 + p0 * p1 ^ 2) * (p2 - p3) ^ 2 +
      p3 * (p1 ^ 2 * p2 + p1 * p2 ^ 2) * (p3 - p0) ^ 2 +
      p3 * (p0 ^ 2 * p2 + p0 * p2 ^ 2) * (p3 - p1) ^ 2 +
      p3 * (p0 ^ 2 * p1 + p0 * p1 ^ 2) * (p3 - p2) ^ 2
    let T3 :=
      p0 ^ 2 * p1 ^ 2 * (p2 - p3) ^ 2 + p0 ^ 2 * p2 ^ 2 * (p1 - p3) ^ 2 +
      p0 ^ 2 * p3 ^ 2 * (p1 - p2) ^ 2 + p1 ^ 2 * p2 ^ 2 * (p0 - p3) ^ 2 +
      p1 ^ 2 * p3 ^ 2 * (p0 - p2) ^ 2 + p2 ^ 2 * p3 ^ 2 * (p0 - p1) ^ 2
    let T4 :=
      p0 * p1 * p2 * p3 * ((p0 - p1) ^ 2 + (p0 - p2) ^ 2 + (p0 - p3) ^ 2 +
        (p1 - p2) ^ 2 + (p1 - p3) ^ 2 + (p2 - p3) ^ 2)
    have hid : 3 * (eA_111 p0 p1 p2 p3 * eB_111 p0 p1 p2 p3 * eC_111 p0 p1 p2 p3 -
        (p0 + p1 + p2 + p3) ^ 2 * z2_111 p0 p1 p2 p3) =
        12 * T1 + 12 * T2 + 8 * T3 + 16 * T4 := by
      unfold eA_111 eB_111 eC_111 z2_111; dsimp [T1, T2, T3, T4]; ring
    rw [hsum, one_pow, one_mul, heq, sub_self, mul_zero] at hid
    have hT1 : 0 ≤ T1 := by dsimp [T1]; positivity
    have hT2 : 0 ≤ T2 := by dsimp [T2]; positivity
    have hT4 : 0 ≤ T4 := by dsimp [T4]; positivity
    have hs1 : 0 ≤ p0 ^ 2 * p1 ^ 2 * (p2 - p3) ^ 2 := by positivity
    have hs2 : 0 ≤ p0 ^ 2 * p2 ^ 2 * (p1 - p3) ^ 2 := by positivity
    have hs3 : 0 ≤ p0 ^ 2 * p3 ^ 2 * (p1 - p2) ^ 2 := by positivity
    have hs4 : 0 ≤ p1 ^ 2 * p2 ^ 2 * (p0 - p3) ^ 2 := by positivity
    have hs5 : 0 ≤ p1 ^ 2 * p3 ^ 2 * (p0 - p2) ^ 2 := by positivity
    have hs6 : 0 ≤ p2 ^ 2 * p3 ^ 2 * (p0 - p1) ^ 2 := by positivity
    have hT3_zero : T3 = 0 := by linarith
    dsimp [T3] at hT3_zero
    have hz1 : p0 = 0 ∨ p1 = 0 ∨ p2 = p3 := by
      have : p0 ^ 2 * p1 ^ 2 * (p2 - p3) ^ 2 = 0 := by linarith
      rcases mul_eq_zero.mp this with h | h
      · rcases mul_eq_zero.mp h with h' | h'
        · exact Or.inl (sq_eq_zero_iff.mp h')
        · exact Or.inr (Or.inl (sq_eq_zero_iff.mp h'))
      · exact Or.inr (Or.inr (sub_eq_zero.mp (sq_eq_zero_iff.mp h)))
    have hz2 : p0 = 0 ∨ p2 = 0 ∨ p1 = p3 := by
      have : p0 ^ 2 * p2 ^ 2 * (p1 - p3) ^ 2 = 0 := by linarith
      rcases mul_eq_zero.mp this with h | h
      · rcases mul_eq_zero.mp h with h' | h'
        · exact Or.inl (sq_eq_zero_iff.mp h')
        · exact Or.inr (Or.inl (sq_eq_zero_iff.mp h'))
      · exact Or.inr (Or.inr (sub_eq_zero.mp (sq_eq_zero_iff.mp h)))
    have hz4 : p1 = 0 ∨ p2 = 0 ∨ p0 = p3 := by
      have : p1 ^ 2 * p2 ^ 2 * (p0 - p3) ^ 2 = 0 := by linarith
      rcases mul_eq_zero.mp this with h | h
      · rcases mul_eq_zero.mp h with h' | h'
        · exact Or.inl (sq_eq_zero_iff.mp h')
        · exact Or.inr (Or.inl (sq_eq_zero_iff.mp h'))
      · exact Or.inr (Or.inr (sub_eq_zero.mp (sq_eq_zero_iff.mp h)))
    have hz6 : p2 = 0 ∨ p3 = 0 ∨ p0 = p1 := by
      have : p2 ^ 2 * p3 ^ 2 * (p0 - p1) ^ 2 = 0 := by linarith
      rcases mul_eq_zero.mp this with h | h
      · rcases mul_eq_zero.mp h with h' | h'
        · exact Or.inl (sq_eq_zero_iff.mp h')
        · exact Or.inr (Or.inl (sq_eq_zero_iff.mp h'))
      · exact Or.inr (Or.inr (sub_eq_zero.mp (sq_eq_zero_iff.mp h)))
    by_cases hp0 : p0 = 0
    · by_cases hp1 : p1 = 0
      · exact Or.inl ⟨hp0, hp1⟩
      · by_cases hp2 : p2 = 0
        · exact Or.inr (Or.inl ⟨hp0, hp2⟩)
        · have : p3 = 0 := by rcases hz4 with h | h | h <;> [ contradiction; contradiction; linarith ]
          exact Or.inr (Or.inr (Or.inl ⟨hp0, this⟩))
    · by_cases hp1 : p1 = 0
      · by_cases hp2 : p2 = 0
        · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨hp1, hp2⟩)))
        · by_cases hp3 : p3 = 0
          · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨hp1, hp3⟩))))
          · exfalso
            have : p0 = 0 := by rcases hz6 with h | h | h <;> [ contradiction; contradiction; linarith ]
            exact hp0 this
      · have h23 : p2 = p3 := by rcases hz1 with h | h | h <;> [ contradiction; contradiction; exact h ]
        by_cases hp2 : p2 = 0
        · exact Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl ⟨hp2, by linarith⟩)))))
        · have h13 : p1 = p3 := by rcases hz2 with h | h | h <;> [ contradiction; contradiction; exact h ]
          have h03 : p0 = p3 := by rcases hz4 with h | h | h <;> [ contradiction; contradiction; exact h ]
          right; right; right; right; right; right
          refine ⟨by linarith, by linarith, by linarith, by linarith⟩
  · intro hcases
    have hmul : (p0 + p1 + p2 + p3) ^ 2 * z2_111 p0 p1 p2 p3 =
        eA_111 p0 p1 p2 p3 * eB_111 p0 p1 p2 p3 * eC_111 p0 p1 p2 p3 := by
      unfold eA_111 eB_111 eC_111 z2_111
      rcases hcases with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ |
        ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl, rfl, rfl⟩ <;> ring
    rw [hsum, one_pow, one_mul] at hmul
    exact hmul

theorem tripartite_111_lower_bound_ordered {t s u v : ℝ}
    (ht : 0 ≤ t) (hs : 0 ≤ s) (hu : 0 ≤ u) (hv : 0 ≤ v) :
    let p3 := t
    let p2 := t + s
    let p1 := t + s + v
    let p0 := t + s + u
    81 * (eA_111 p0 p1 p2 p3 * eB_111 p0 p1 p2 p3 * eC_111 p0 p1 p2 p3) ≤
    125 * (p0 + p1 + p2 + p3) ^ 2 * z2_111 p0 p1 p2 p3 := by
  intro p3 p2 p1 p0
  let q0 := s + u
  let q1 := s + v
  let q2 := s
  let F0 :=
    ((q0 + q1 + q2) * ((q0 - q1) ^ 2 + (q1 - q2) ^ 2 + (q2 - q0) ^ 2) +
      2 * (q0 * (q1 - q2) ^ 2 + q1 * (q2 - q0) ^ 2 + q2 * (q0 - q1) ^ 2)) *
    (22 * (q0 ^ 3 + q0 ^ 2 * q1 + q0 ^ 2 * q2 + q0 * q1 ^ 2 + q0 * q2 ^ 2 +
      q1 ^ 3 + q1 ^ 2 * q2 + q1 * q2 ^ 2 + q2 ^ 3) + 36 * q0 * q1 * q2)
  let R_pos :=
    125 * (p0 + p1 + p2 + p3) ^ 2 * z2_111 p0 p1 p2 p3 -
    81 * (eA_111 p0 p1 p2 p3 * eB_111 p0 p1 p2 p3 * eC_111 p0 p1 p2 p3) - F0
  have hF0 : 0 ≤ F0 := by
    have hq0 : 0 ≤ q0 := by dsimp [q0]; positivity
    have hq1 : 0 ≤ q1 := by dsimp [q1]; positivity
    have hq2 : 0 ≤ q2 := by dsimp [q2]; positivity
    dsimp [F0]
    positivity
  have hR : 0 ≤ R_pos := by
    have hR_eq : R_pos =
      t * (12600 * s ^ 5 + 21000 * s ^ 4 * u + 21000 * s ^ 4 * v + 17336 * s ^ 3 * u ^ 2 +
        24664 * s ^ 3 * u * v + 17336 * s ^ 3 * v ^ 2 + 8472 * s ^ 2 * u ^ 3 +
        13296 * s ^ 2 * u ^ 2 * v + 13296 * s ^ 2 * u * v ^ 2 + 8472 * s ^ 2 * v ^ 3 +
        3104 * s * u ^ 4 + 2264 * s * u ^ 3 * v + 6432 * s * u ^ 2 * v ^ 2 +
        2264 * s * u * v ^ 3 + 3104 * s * v ^ 4 + 528 * u ^ 5 + 232 * u ^ 4 * v +
        760 * u ^ 3 * v ^ 2 + 760 * u ^ 2 * v ^ 3 + 232 * u * v ^ 4 + 528 * v ^ 5) +
      t ^ 2 * (71940 * s ^ 4 + 95920 * s ^ 3 * u + 95920 * s ^ 3 * v + 40632 * s ^ 2 * u ^ 2 +
        103248 * s ^ 2 * u * v + 40632 * s ^ 2 * v ^ 2 + 8752 * s * u ^ 3 +
        27504 * s * u ^ 2 * v + 27504 * s * u * v ^ 2 + 8752 * s * v ^ 3 + 1668 * u ^ 4 +
        1040 * u ^ 3 * v + 4152 * u ^ 2 * v ^ 2 + 1040 * u * v ^ 3 + 1668 * v ^ 4) +
      t ^ 3 * (162752 * s ^ 3 + 162752 * s ^ 2 * u + 162752 * s ^ 2 * v + 38848 * s * u ^ 2 +
        123904 * s * u * v + 38848 * s * v ^ 2 + 3264 * u ^ 3 + 14528 * u ^ 2 * v +
        14528 * u * v ^ 2 + 3264 * v ^ 3) +
      t ^ 4 * (182304 * s ^ 2 + 121536 * s * u + 121536 * s * v + 13344 * u ^ 2 +
        47424 * u * v + 13344 * v ^ 2) +
      t ^ 5 * (101376 * s + 33792 * u + 33792 * v) +
      22528 * t ^ 6 := by
      dsimp [R_pos, F0, q0, q1, q2, p0, p1, p2, p3]
      unfold eA_111 eB_111 eC_111 z2_111
      ring
    rw [hR_eq]
    positivity
  dsimp [R_pos] at hR
  linarith

/-! ## 8. Instantiation of `Obelisk.recovery_iff_constant_on_fibres` on Bipartite Purities -/

structure Prob111 where
  p0 : ℝ
  p1 : ℝ
  p2 : ℝ
  p3 : ℝ
  h0 : 0 ≤ p0
  h1 : 0 ≤ p1
  h2 : 0 ≤ p2
  h3 : 0 ≤ p3
  hsum : p0 + p1 + p2 + p3 = 1

def bipartitePurityRead (x : Prob111) : ℝ × ℝ × ℝ :=
  (eA_111 x.p0 x.p1 x.p2 x.p3, eB_111 x.p0 x.p1 x.p2 x.p3, eC_111 x.p0 x.p1 x.p2 x.p3)

def tripartiteTarget (x : Prob111) : ℝ :=
  z2_111 x.p0 x.p1 x.p2 x.p3

noncomputable def witness1_111 : Prob111 where
  p0 := 1681 / 4420
  p1 := 1369 / 4420
  p2 := 1369 / 4420
  p3 := 1 / 4420
  h0 := by norm_num
  h1 := by norm_num
  h2 := by norm_num
  h3 := by norm_num
  hsum := by norm_num

noncomputable def witness2_111 : Prob111 where
  p0 := 2209 / 4420
  p1 := 841 / 4420
  p2 := 841 / 4420
  p3 := 529 / 4420
  h0 := by norm_num
  h1 := by norm_num
  h2 := by norm_num
  h3 := by norm_num
  hsum := by norm_num

theorem bipartite_purities_no_decoder :
    bipartitePurityRead witness1_111 = bipartitePurityRead witness2_111 ∧
    tripartiteTarget witness1_111 ≠ tripartiteTarget witness2_111 ∧
    ¬ (∃ decode : {y // ∃ x, bipartitePurityRead x = y} → ℝ,
        ∀ x, decode ⟨bipartitePurityRead x, x, rfl⟩ = tripartiteTarget x) := by
  have hread : bipartitePurityRead witness1_111 = bipartitePurityRead witness2_111 := by
    unfold bipartitePurityRead witness1_111 witness2_111 eA_111 eB_111 eC_111
    norm_num
  have htarget : tripartiteTarget witness1_111 ≠ tripartiteTarget witness2_111 := by
    unfold tripartiteTarget witness1_111 witness2_111 z2_111
    norm_num
  refine ⟨hread, htarget, ?_⟩
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hconst
  exact htarget (hconst witness1_111 witness2_111 hread)

end FermionicMultiEntropy

#print axioms FermionicMultiEntropy.koszul_party_swap_invariance
#print axioms FermionicMultiEntropy.cayley_pure_gaussian
#print axioms FermionicMultiEntropy.cayley_bogoliubov_counterexample
#print axioms FermionicMultiEntropy.cayley_slater_u1_counterexample
#print axioms FermionicMultiEntropy.arbitrary_modes_nonvanishing
#print axioms FermionicMultiEntropy.singular_value_factor_lt_one
#print axioms FermionicMultiEntropy.tripartite_111_upper_bound
#print axioms FermionicMultiEntropy.tripartite_111_zero_iff
#print axioms FermionicMultiEntropy.tripartite_111_lower_bound_ordered
#print axioms FermionicMultiEntropy.bipartite_purities_no_decoder
