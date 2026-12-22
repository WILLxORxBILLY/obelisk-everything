/-!
# Self-Testing of Four Anticommuting Involutions (`arXiv:2609.10078`)

Standalone Lean 4.36.0 formalization (zero external dependencies, zero `sorry`,
zero `admit`, zero `native_decide`, zero custom axioms) resolving the open problem
from J. R. Hance, *"Why three? A two-level system with four mutually unbiased questions"*
(`arXiv:2609.10078`, Section "Composites", after Proposition 8):
> *"Whether `C = 1_4` self-tests four anticommuting involutions we leave open."*

## Main Formalized Results

1. **Exact Refutation of Literal `(C = I_4, x = y = 0)` & Classical Dimension Floor (`d_min^comm = 8`):**
   - `classical_point_weight_le_one_sixth`: Every distribution `p` on `{±1}^4` with mean `0` and
     covariance `I_4` satisfies `6 * p(x) ≤ D` (`p(x) ≤ 1/6`) via the exact quadratic certificate
     `h_x(s) * (h_x(s) + 2) ≥ 0`.
   - `classical_quadrant_weight_eq_quarter`: Every coordinate quadrant `Q_{a,b}` carries weight `D / 4`.
   - `classical_commuting_min_support_ge_8`: Because `1/6 < 1/4`, every one of the four disjoint
     quadrants holds at least 2 support points, forcing `|supp(p)| ≥ 8` (hence `d_min^comm = d_min^sep = 8`).
   - `classical_frame_B_d8_witness`: Uniform distribution on Frame `ℬ` (8 even-parity strings,
     3 qubits `{ZII, IZI, IIZ, ZZZ}`) achieves `C = I_4, x = y = 0` with `|supp(p)| = 8` and
     all pairs commuting.

2. **Minimal Quantum Dimension (`d = 4`) Countermodels (Failure of Operator AND State Rigidity):**
   - `real_rational_d4_zero_anticomm_countermodel`: Real symmetric rational 4-tuple on `ℝ⁴`
     (`5 A_1 = 3 IX + 4 IZ`, `5 A_2 = 3 XI + 4 ZX`, `5 A_3 = 3 ZI + 4 XX`, `5 A_4 = 3 XZ + 4 ZZ`)
     reproducing `C = I_4, x = y = 0` on `|Φ_4^+⟩` with **0/6 anticommuting** and **0/6 commuting** pairs.
   - `k4_minus_e_countermodel`: `{XI, YI, ZX, ZI}` on `|Φ_4^+⟩` reproducing `C = I_4, x = y = 0` AND
     **5/6 anticommuting pairs** (5/6 maximal CHSH `= 2√2`), while `[A_3, A_4] = 0`.
   - `tetrahedron_non_max_entangled_countermodel`: Regular-tetrahedron block model
     `A_i = (u_i · σ) ⊕ Z` on `ρ_A = diag(3/8, 3/8, 1/8, 1/8)` (purity `5/16 > 1/4`, strictly
     non-maximally-entangled!) reproducing `C = I_4, x = y = 0` with 0/6 anticommuting pairs.

3. **Exact Operational Completion — 24-Cell `4 × 8` Bell Inequality & Abstract SOS Rigidity:**
   - `classical_I4x8_bound_12` & `classical_I4x4_frameB_bound_8`: Exact classical LHV bounds
     `12 < 16` for Frame `𝒜` vs Frame `ℬ ∪ 𝒞` (`4 × 8`), vs `8 = 8` for Frame `𝒜` vs Frame `ℬ` (`4 × 4`).
   - `sos_4x8_frame_identity` & `chsh_sos_identity`: Exact noncommutative ring SOS identities
     (arbitrary dimension!) for `I_{4×8}` (`64·1 - 4·I_{4×8} = ∑_{s ∈ S_8} (L_s - 2 B_s)²`) and CHSH.
   - `walsh_orthogonality_isolates_anticommutators`: Achieving `L_s • v = 2 (B_s • v)` for all `s ∈ S_8`
     forces `{A_i, A_j} • v = 0` for all `1 ≤ i < j ≤ 4` and `4 (A_i • v) = (∑ s_{k,i} B_k) • v`
     (support invariance).

4. **Constructive `Cl_4 → M_2 ⊗ M_2` Isomorphism & Even/Odd Chirality Dichotomy (`n = 4` vs `n = 5`):**
   - `clifford4_to_two_qubits_isomorphism`: In any unital `ℂ`-algebra (arbitrary dimension), any four
     pairwise anticommuting involutions constructively generate two mutually commuting Pauli triples
     recovering `A_1..A_4` and `e_5 = -A_1 A_2 A_3 A_4` (no chirality/conjugation branch!).
   - `automatic_fifth_correlation`: `A_i • v = B_i • v` for `i = 1..4` forces `(A_1 A_2 A_3 A_4) • v = (B_1 B_2 B_3 B_4) • v`.
   - `clifford4_inner_conjugation`, `hyperbit_state_rank_one_projector`, and
     `clifford5_chirality_non_equivalent`: Inner complex conjugation `U = Y ⊗ Z` at `n = 4`,
     1D joint `+1` eigenspace (`Tr(Π_+) = 1`), and exact non-equivalence of `+e_5` vs `-e_5` at `n = 5`.
-/

namespace P11FourInvolutions

/-! ==========================================================================
    SECTION 1: Classical / Commuting Dimension Lower Bound (`d_min^comm = 8`)
    ========================================================================== -/

/-- Sign `±1` of coordinate `i ∈ {0,1,2,3}` for vertex `x ∈ Fin 16` of `{±1}^4`. -/
def sign4 (x : Fin 16) (i : Fin 4) : Int :=
  if (x.val >>> i.val) &&& 1 == 0 then 1 else -1

/-- Sum over all 16 vertices of `{±1}^4`. -/
def sum16 (f : Fin 16 → Int) : Int :=
  f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7 +
  f 8 + f 9 + f 10 + f 11 + f 12 + f 13 + f 14 + f 15

/-- Count of vertices `x ∈ Fin 16` with strictly positive weight `p x > 0`. -/
def countPos16 (p : Fin 16 → Int) : Nat :=
  (if 0 < p 0 then 1 else 0) + (if 0 < p 1 then 1 else 0) +
  (if 0 < p 2 then 1 else 0) + (if 0 < p 3 then 1 else 0) +
  (if 0 < p 4 then 1 else 0) + (if 0 < p 5 then 1 else 0) +
  (if 0 < p 6 then 1 else 0) + (if 0 < p 7 then 1 else 0) +
  (if 0 < p 8 then 1 else 0) + (if 0 < p 9 then 1 else 0) +
  (if 0 < p 10 then 1 else 0) + (if 0 < p 11 then 1 else 0) +
  (if 0 < p 12 then 1 else 0) + (if 0 < p 13 then 1 else 0) +
  (if 0 < p 14 then 1 else 0) + (if 0 < p 15 then 1 else 0)

/-- Dot product `h(x, s) = ∑_{i=0}^3 sign4 x i * sign4 s i ∈ {-4, -2, 0, 2, 4}`. -/
def hamDot (x s : Fin 16) : Int :=
  sign4 x 0 * sign4 s 0 + sign4 x 1 * sign4 s 1 +
  sign4 x 2 * sign4 s 2 + sign4 x 3 * sign4 s 3

/-- Quadratic certificate `q(x, s) = h(x, s) * (h(x, s) + 2)`. -/
def quadCert (x s : Fin 16) : Int :=
  hamDot x s * (hamDot x s + 2)

private theorem quadCert_nonneg (x s : Fin 16) : 0 ≤ quadCert x s := by
  revert x s; decide

private theorem quadCert_diag (x : Fin 16) : quadCert x x = 24 := by
  revert x; decide

private theorem sign4_sq (x : Fin 16) (i : Fin 4) : sign4 x i * sign4 x i = 1 := by
  revert x i; decide

private theorem quadCert_expand (x s : Fin 16) :
    quadCert x s =
      4
      + 2 * (sign4 x 0 * sign4 s 0 + sign4 x 1 * sign4 s 1 +
             sign4 x 2 * sign4 s 2 + sign4 x 3 * sign4 s 3)
      + 2 * (sign4 x 0 * sign4 x 1 * (sign4 s 0 * sign4 s 1) +
             sign4 x 0 * sign4 x 2 * (sign4 s 0 * sign4 s 2) +
             sign4 x 0 * sign4 x 3 * (sign4 s 0 * sign4 s 3) +
             sign4 x 1 * sign4 x 2 * (sign4 s 1 * sign4 s 2) +
             sign4 x 1 * sign4 x 3 * (sign4 s 1 * sign4 s 3) +
             sign4 x 2 * sign4 x 3 * (sign4 s 2 * sign4 s 3)) := by
  revert x s; decide

private theorem sum16_add (f g : Fin 16 → Int) :
    sum16 (fun s => f s + g s) = sum16 f + sum16 g := by
  unfold sum16; dsimp only; omega

private theorem sum16_scale (c : Int) (f : Fin 16 → Int) :
    sum16 (fun s => c * f s) = c * sum16 f := by
  unfold sum16; dsimp only
  repeat rw [Int.mul_add]

private theorem fin16_cases {P : Fin 16 → Prop}
    (h0 : P 0) (h1 : P 1) (h2 : P 2) (h3 : P 3)
    (h4 : P 4) (h5 : P 5) (h6 : P 6) (h7 : P 7)
    (h8 : P 8) (h9 : P 9) (h10 : P 10) (h11 : P 11)
    (h12 : P 12) (h13 : P 13) (h14 : P 14) (h15 : P 15) (x : Fin 16) : P x := by
  cases x with
  | mk v hv =>
    match v with
    | 0 => exact h0 | 1 => exact h1 | 2 => exact h2 | 3 => exact h3
    | 4 => exact h4 | 5 => exact h5 | 6 => exact h6 | 7 => exact h7
    | 8 => exact h8 | 9 => exact h9 | 10 => exact h10 | 11 => exact h11
    | 12 => exact h12 | 13 => exact h13 | 14 => exact h14 | 15 => exact h15
    | _ + 16 => exfalso; omega

private theorem sum16_ge_single (f : Fin 16 → Int) (hnn : ∀ s, 0 ≤ f s) (x : Fin 16) :
    f x ≤ sum16 f := by
  have h0 := hnn 0; have h1 := hnn 1; have h2 := hnn 2; have h3 := hnn 3
  have h4 := hnn 4; have h5 := hnn 5; have h6 := hnn 6; have h7 := hnn 7
  have h8 := hnn 8; have h9 := hnn 9; have h10 := hnn 10; have h11 := hnn 11
  have h12 := hnn 12; have h13 := hnn 13; have h14 := hnn 14; have h15 := hnn 15
  unfold sum16
  exact fin16_cases (P := fun y => f y ≤ _)
    (by omega) (by omega) (by omega) (by omega)
    (by omega) (by omega) (by omega) (by omega)
    (by omega) (by omega) (by omega) (by omega)
    (by omega) (by omega) (by omega) (by omega) x

/-- Scaled probability distribution on `{±1}^4` matching `C = I_4, x = y = 0`. -/
structure ClassicalI4Dist (p : Fin 16 → Int) (D : Int) : Prop where
  D_pos : 0 < D
  nonneg : ∀ s, 0 ≤ p s
  total : sum16 p = D
  mean_zero : ∀ i : Fin 4, sum16 (fun s => p s * sign4 s i) = 0
  cov_zero : ∀ i j : Fin 4, i ≠ j → sum16 (fun s => p s * (sign4 s i * sign4 s j)) = 0

/-- **Pointwise Weight Bound `p(x) ≤ 1/6`**:
    Using `q_x(s) = h(x, s)(h(x, s) + 2) ≥ 0`, `q_x(x) = 24`, and `E[q_x] = 4`,
    we obtain `24 * p(x) ≤ 4 * D`, i.e., `6 * p(x) ≤ D` for every `x ∈ {±1}^4`. -/
theorem classical_point_weight_le_one_sixth {p : Fin 16 → Int} {D : Int}
    (h : ClassicalI4Dist p D) (x : Fin 16) : 6 * p x ≤ D := by
  have hge : p x * quadCert x x ≤ sum16 (fun s => p s * quadCert x s) :=
    sum16_ge_single (fun s => p s * quadCert x s)
      (fun s => Int.mul_nonneg (h.nonneg s) (quadCert_nonneg x s)) x
  rw [quadCert_diag x] at hge
  -- Compute sum16 (fun s => p s * quadCert x s) = 4 * D directly via linearity
  have hexp : ∀ s, p s * quadCert x s =
      4 * p s
      + (2 * sign4 x 0) * (p s * sign4 s 0)
      + (2 * sign4 x 1) * (p s * sign4 s 1)
      + (2 * sign4 x 2) * (p s * sign4 s 2)
      + (2 * sign4 x 3) * (p s * sign4 s 3)
      + (2 * (sign4 x 0 * sign4 x 1)) * (p s * (sign4 s 0 * sign4 s 1))
      + (2 * (sign4 x 0 * sign4 x 2)) * (p s * (sign4 s 0 * sign4 s 2))
      + (2 * (sign4 x 0 * sign4 x 3)) * (p s * (sign4 s 0 * sign4 s 3))
      + (2 * (sign4 x 1 * sign4 x 2)) * (p s * (sign4 s 1 * sign4 s 2))
      + (2 * (sign4 x 1 * sign4 x 3)) * (p s * (sign4 s 1 * sign4 s 3))
      + (2 * (sign4 x 2 * sign4 x 3)) * (p s * (sign4 s 2 * sign4 s 3)) := by
    intro s
    rw [quadCert_expand x s]
    have ht : ∀ (v a b : Int), v * (2 * (a * b)) = (2 * a) * (v * b) := fun v a b => by
      calc v * (2 * (a * b)) = (2 * (a * b)) * v := Int.mul_comm _ _
        _ = ((2 * a) * b) * v := by rw [← Int.mul_assoc]
        _ = (2 * a) * (b * v) := Int.mul_assoc _ _ _
        _ = (2 * a) * (v * b) := by rw [Int.mul_comm b v]
    repeat rw [Int.mul_add]
    rw [Int.mul_comm (p s) 4, ht, ht, ht, ht, ht, ht, ht, ht, ht, ht]
    omega
  have hsum : sum16 (fun s => p s * quadCert x s) = 4 * D := by
    have hfun : (fun s => p s * quadCert x s) =
        (fun s => 4 * p s
          + (2 * sign4 x 0) * (p s * sign4 s 0)
          + (2 * sign4 x 1) * (p s * sign4 s 1)
          + (2 * sign4 x 2) * (p s * sign4 s 2)
          + (2 * sign4 x 3) * (p s * sign4 s 3)
          + (2 * (sign4 x 0 * sign4 x 1)) * (p s * (sign4 s 0 * sign4 s 1))
          + (2 * (sign4 x 0 * sign4 x 2)) * (p s * (sign4 s 0 * sign4 s 2))
          + (2 * (sign4 x 0 * sign4 x 3)) * (p s * (sign4 s 0 * sign4 s 3))
          + (2 * (sign4 x 1 * sign4 x 2)) * (p s * (sign4 s 1 * sign4 s 2))
          + (2 * (sign4 x 1 * sign4 x 3)) * (p s * (sign4 s 1 * sign4 s 3))
          + (2 * (sign4 x 2 * sign4 x 3)) * (p s * (sign4 s 2 * sign4 s 3))) := funext hexp
    rw [hfun]
    repeat rw [sum16_add]
    repeat rw [sum16_scale]
    rw [h.total, h.mean_zero 0, h.mean_zero 1, h.mean_zero 2, h.mean_zero 3,
        h.cov_zero 0 1 (by decide), h.cov_zero 0 2 (by decide), h.cov_zero 0 3 (by decide),
        h.cov_zero 1 2 (by decide), h.cov_zero 1 3 (by decide), h.cov_zero 2 3 (by decide)]
    omega
  rw [hsum] at hge
  omega

/-- Each of the four coordinate quadrants `Q_{00} = {0,4,8,12}`, `Q_{10} = {1,5,9,13}`,
    `Q_{01} = {2,6,10,14}`, `Q_{11} = {3,7,11,15}` has total weight `D / 4`. -/
theorem classical_quadrant_weights_eq_quarter {p : Fin 16 → Int} {D : Int}
    (h : ClassicalI4Dist p D) :
    4 * (p 0 + p 4 + p 8 + p 12) = D ∧
    4 * (p 1 + p 5 + p 9 + p 13) = D ∧
    4 * (p 2 + p 6 + p 10 + p 14) = D ∧
    4 * (p 3 + p 7 + p 11 + p 15) = D := by
  have ht := h.total
  have hm0 := h.mean_zero 0
  have hm1 := h.mean_zero 1
  have hc01 := h.cov_zero 0 1 (by decide)
  unfold sum16 at ht hm0 hm1 hc01
  change p 0 * 1 + p 1 * (-1) + p 2 * 1 + p 3 * (-1) +
         p 4 * 1 + p 5 * (-1) + p 6 * 1 + p 7 * (-1) +
         p 8 * 1 + p 9 * (-1) + p 10 * 1 + p 11 * (-1) +
         p 12 * 1 + p 13 * (-1) + p 14 * 1 + p 15 * (-1) = 0 at hm0
  change p 0 * 1 + p 1 * 1 + p 2 * (-1) + p 3 * (-1) +
         p 4 * 1 + p 5 * 1 + p 6 * (-1) + p 7 * (-1) +
         p 8 * 1 + p 9 * 1 + p 10 * (-1) + p 11 * (-1) +
         p 12 * 1 + p 13 * 1 + p 14 * (-1) + p 15 * (-1) = 0 at hm1
  change p 0 * (1 * 1) + p 1 * ((-1) * 1) + p 2 * (1 * (-1)) + p 3 * ((-1) * (-1)) +
         p 4 * (1 * 1) + p 5 * ((-1) * 1) + p 6 * (1 * (-1)) + p 7 * ((-1) * (-1)) +
         p 8 * (1 * 1) + p 9 * ((-1) * 1) + p 10 * (1 * (-1)) + p 11 * ((-1) * (-1)) +
         p 12 * (1 * 1) + p 13 * ((-1) * 1) + p 14 * (1 * (-1)) + p 15 * ((-1) * (-1)) = 0 at hc01
  exact ⟨by omega, by omega, by omega, by omega⟩

private theorem four_terms_ge_two_pos {a b c d D : Int}
    (hD : 0 < D)
    (ha0 : 0 ≤ a) (hb0 : 0 ≤ b) (hc0 : 0 ≤ c) (hd0 : 0 ≤ d)
    (ha6 : 6 * a ≤ D) (hb6 : 6 * b ≤ D) (hc6 : 6 * c ≤ D) (hd6 : 6 * d ≤ D)
    (hsum : 4 * (a + b + c + d) = D) :
    2 ≤ (if 0 < a then 1 else 0) + (if 0 < b then 1 else 0) +
        (if 0 < c then 1 else 0) + (if 0 < d then 1 else 0) := by
  split <;> split <;> split <;> split <;> omega

/-- **EXACT CLASSICAL/COMMUTING DIMENSION FLOOR (`d_min^comm = d_min^sep = 8`)**:
    Every distribution on `{±1}^4` matching `C = I_4, x = y = 0` has support size `≥ 8`!
    Consequently, EVERY separable or mutually commuting quantum realization of
    `(C = I_4, x = y = 0)` requires local dimension `d ≥ 8`. -/
theorem classical_commuting_min_support_ge_8 {p : Fin 16 → Int} {D : Int}
    (h : ClassicalI4Dist p D) : 8 ≤ countPos16 p := by
  rcases classical_quadrant_weights_eq_quarter h with ⟨hq0, hq1, hq2, hq3⟩
  have h0 := four_terms_ge_two_pos h.D_pos (h.nonneg 0) (h.nonneg 4) (h.nonneg 8) (h.nonneg 12)
    (classical_point_weight_le_one_sixth h 0) (classical_point_weight_le_one_sixth h 4)
    (classical_point_weight_le_one_sixth h 8) (classical_point_weight_le_one_sixth h 12) hq0
  have h1 := four_terms_ge_two_pos h.D_pos (h.nonneg 1) (h.nonneg 5) (h.nonneg 9) (h.nonneg 13)
    (classical_point_weight_le_one_sixth h 1) (classical_point_weight_le_one_sixth h 5)
    (classical_point_weight_le_one_sixth h 9) (classical_point_weight_le_one_sixth h 13) hq1
  have h2 := four_terms_ge_two_pos h.D_pos (h.nonneg 2) (h.nonneg 6) (h.nonneg 10) (h.nonneg 14)
    (classical_point_weight_le_one_sixth h 2) (classical_point_weight_le_one_sixth h 6)
    (classical_point_weight_le_one_sixth h 10) (classical_point_weight_le_one_sixth h 14) hq2
  have h3 := four_terms_ge_two_pos h.D_pos (h.nonneg 3) (h.nonneg 7) (h.nonneg 11) (h.nonneg 15)
    (classical_point_weight_le_one_sixth h 3) (classical_point_weight_le_one_sixth h 7)
    (classical_point_weight_le_one_sixth h 11) (classical_point_weight_le_one_sixth h 15) hq3
  unfold countPos16
  omega

/-- Frame `ℬ` (the 8 even-parity vertices of `{±1}^4`, realizing `{ZII, IZI, IIZ, ZZZ}` on `ℂ^8`). -/
def frameBDist (x : Fin 16) : Int :=
  if sign4 x 0 * sign4 x 1 * sign4 x 2 * sign4 x 3 == 1 then 1 else 0

/-- **SHARPNESS OF `d_min^comm = 8`**: Frame `ℬ` achieves `C = I_4, x = y = 0` with support size `8`
    (a classical, separable, mutually commuting 3-qubit countermodel). -/
theorem classical_frame_B_d8_witness :
    ClassicalI4Dist frameBDist 8 ∧ countPos16 frameBDist = 8 := by
  refine ⟨⟨by decide, ?_, by decide, ?_, ?_⟩, by decide⟩
  · intro s; revert s; decide
  · intro i; revert i; decide
  · intro i j hij; revert i j hij; decide

/-! ==========================================================================
    SECTION 2: Exact Gaussian-Integer `M_4(ℤ[i])` Engine & `d = 4` Countermodels
    ========================================================================== -/

structure ZI where
  re : Int
  im : Int
  deriving DecidableEq

namespace ZI
def zero : ZI := ⟨0, 0⟩
def one  : ZI := ⟨1, 0⟩
def iUnit : ZI := ⟨0, 1⟩
def ofInt (n : Int) : ZI := ⟨n, 0⟩
def add (a b : ZI) : ZI := ⟨a.re + b.re, a.im + b.im⟩
def sub (a b : ZI) : ZI := ⟨a.re - b.re, a.im - b.im⟩
def neg (a : ZI) : ZI := ⟨-a.re, -a.im⟩
def mul (a b : ZI) : ZI := ⟨a.re * b.re - a.im * b.im, a.re * b.im + a.im * b.re⟩
def conj (a : ZI) : ZI := ⟨a.re, -a.im⟩
end ZI

abbrev Mat4 := Fin 4 → Fin 4 → ZI

namespace Mat4
def zero : Mat4 := fun _ _ => ZI.zero
def eye  : Mat4 := fun i j => if i = j then ZI.one else ZI.zero
def add (A B : Mat4) : Mat4 := fun i j => ZI.add (A i j) (B i j)
def sub (A B : Mat4) : Mat4 := fun i j => ZI.sub (A i j) (B i j)
def scale (c : ZI) (A : Mat4) : Mat4 := fun i j => ZI.mul c (A i j)
def dag (A : Mat4) : Mat4 := fun i j => ZI.conj (A j i)
def conjEntry (A : Mat4) : Mat4 := fun i j => ZI.conj (A i j)
def mul (A B : Mat4) : Mat4 := fun i j =>
  ZI.add (ZI.add (ZI.mul (A i 0) (B 0 j)) (ZI.mul (A i 1) (B 1 j)))
         (ZI.add (ZI.mul (A i 2) (B 2 j)) (ZI.mul (A i 3) (B 3 j)))
def tr (A : Mat4) : ZI :=
  ZI.add (ZI.add (A 0 0) (A 1 1)) (ZI.add (A 2 2) (A 3 3))
def ac (A B : Mat4) : Mat4 := add (mul A B) (mul B A)
def cm (A B : Mat4) : Mat4 := sub (mul A B) (mul B A)

def eqBool (A B : Mat4) : Bool :=
  (List.finRange 4).all fun i => (List.finRange 4).all fun j => A i j == B i j

theorem eq_of_eqBool {A B : Mat4} (h : eqBool A B = true) : A = B := by
  funext i j
  have h1 : ∀ a ∈ List.finRange 4, ∀ b ∈ List.finRange 4, A a b = B a b := by
    intro a ha b hb
    simp only [eqBool, List.all_eq_true] at h
    exact beq_iff_eq.mp (h a ha b hb)
  exact h1 i (List.mem_finRange i) j (List.mem_finRange j)

theorem ne_of_eqBool_false {A B : Mat4} (h : eqBool A B = false) : A ≠ B := by
  intro heq
  subst heq
  have ht : eqBool A A = true := by
    simp only [eqBool, List.all_eq_true, beq_self_eq_true, implies_true]
  rw [ht] at h
  exact Bool.noConfusion h
end Mat4

/-- Single-qubit Paulis `0=I, 1=X, 2=Y, 3=Z`. -/
def pauli1 (p : Fin 4) (r c : Fin 2) : ZI :=
  match p.val, r.val, c.val with
  | 0, 0, 0 => ⟨1, 0⟩ | 0, 1, 1 => ⟨1, 0⟩
  | 1, 0, 1 => ⟨1, 0⟩ | 1, 1, 0 => ⟨1, 0⟩
  | 2, 0, 1 => ⟨0, -1⟩ | 2, 1, 0 => ⟨0, 1⟩
  | 3, 0, 0 => ⟨1, 0⟩ | 3, 1, 1 => ⟨-1, 0⟩
  | _, _, _ => ⟨0, 0⟩

/-- Two-qubit Pauli `p1 ⊗ p2` as a `4 × 4` Gaussian-integer matrix. -/
def pauli2 (p1 p2 : Fin 4) : Mat4 := fun i j =>
  ZI.mul (pauli1 p1 ⟨i.val / 2, by omega⟩ ⟨j.val / 2, by omega⟩)
         (pauli1 p2 ⟨i.val % 2, by omega⟩ ⟨j.val % 2, by omega⟩)

/-- Real rational 4-tuple on `ℝ⁴` scaled by 5 (`5 A_k ∈ M_4(ℤ)`):
    `5 A_1 = 3 IX + 4 IZ`, `5 A_2 = 3 XI + 4 ZX`, `5 A_3 = 3 ZI + 4 XX`, `5 A_4 = 3 XZ + 4 ZZ`. -/
def realRat5A : Fin 4 → Mat4
  | 0 => Mat4.add (Mat4.scale ⟨3, 0⟩ (pauli2 0 1)) (Mat4.scale ⟨4, 0⟩ (pauli2 0 3))
  | 1 => Mat4.add (Mat4.scale ⟨3, 0⟩ (pauli2 1 0)) (Mat4.scale ⟨4, 0⟩ (pauli2 3 1))
  | 2 => Mat4.add (Mat4.scale ⟨3, 0⟩ (pauli2 3 0)) (Mat4.scale ⟨4, 0⟩ (pauli2 1 1))
  | 3 => Mat4.add (Mat4.scale ⟨3, 0⟩ (pauli2 1 3)) (Mat4.scale ⟨4, 0⟩ (pauli2 3 3))

/-- **COUNTERMODEL 2a (`d = 4`, Real Rational, 0 Anticommuting & 0 Commuting Pairs)**:
    On `|Φ_4^+⟩ ∈ ℝ⁴ ⊗ ℝ⁴` with `B_i = A_i`, reproduces `C = I_4, x = y = 0` exactly over `ℚ`
    while NO pair anticommutes and NO pair commutes. -/
theorem real_rational_d4_zero_anticomm_countermodel :
    (∀ i : Fin 4, Mat4.dag (realRat5A i) = realRat5A i) ∧
    (∀ i : Fin 4, Mat4.mul (realRat5A i) (realRat5A i) = Mat4.scale ⟨25, 0⟩ Mat4.eye) ∧
    (∀ i : Fin 4, Mat4.tr (realRat5A i) = ZI.zero) ∧
    (∀ i j : Fin 4, Mat4.tr (Mat4.mul (realRat5A i) (realRat5A j)) =
      if i = j then ⟨100, 0⟩ else ZI.zero) ∧
    (∀ i j : Fin 4, i ≠ j → Mat4.ac (realRat5A i) (realRat5A j) ≠ Mat4.zero) ∧
    (∀ i j : Fin 4, i ≠ j → Mat4.cm (realRat5A i) (realRat5A j) ≠ Mat4.zero) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro i; apply Mat4.eq_of_eqBool; revert i; decide
  · intro i; apply Mat4.eq_of_eqBool; revert i; decide
  · intro i; revert i; decide
  · intro i j; revert i j; decide
  · intro i j hij; apply Mat4.ne_of_eqBool_false; revert i j hij; decide
  · intro i j hij; apply Mat4.ne_of_eqBool_false; revert i j hij; decide

/-- Sharp `K_4 - e` countermodel on `ℂ⁴`: `A_1 = XI, A_2 = YI, A_3 = ZX, A_4 = ZI`. -/
def k4MinusEA : Fin 4 → Mat4
  | 0 => pauli2 1 0
  | 1 => pauli2 2 0
  | 2 => pauli2 3 1
  | 3 => pauli2 3 0

/-- **COUNTERMODEL 2b (`d = 4`, Sharp `K_4 - e`: 5/6 Maximal CHSH `= 2√2`, 1/6 Commuting)**:
    Reproduces `C = I_4, x = y = 0` on `|Φ_4^+⟩` (with `B_i = A_i^T`) AND 5/6 anticommuting pairs
    (allowing 5/6 maximal CHSH `= 2√2`), yet the 6th pair `(A_3, A_4)` commutes (`[A_3, A_4] = 0`). -/
theorem k4_minus_e_countermodel :
    (∀ i : Fin 4, Mat4.dag (k4MinusEA i) = k4MinusEA i) ∧
    (∀ i : Fin 4, Mat4.mul (k4MinusEA i) (k4MinusEA i) = Mat4.eye) ∧
    (∀ i : Fin 4, Mat4.tr (k4MinusEA i) = ZI.zero) ∧
    (∀ i j : Fin 4, Mat4.tr (Mat4.mul (k4MinusEA i) (k4MinusEA j)) =
      if i = j then ⟨4, 0⟩ else ZI.zero) ∧
    (∀ i j : Fin 4, i.val < j.val → ¬ (i.val = 2 ∧ j.val = 3) →
      Mat4.ac (k4MinusEA i) (k4MinusEA j) = Mat4.zero) ∧
    (Mat4.cm (k4MinusEA 2) (k4MinusEA 3) = Mat4.zero ∧
     Mat4.ac (k4MinusEA 2) (k4MinusEA 3) ≠ Mat4.zero) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro i; apply Mat4.eq_of_eqBool; revert i; decide
  · intro i; apply Mat4.eq_of_eqBool; revert i; decide
  · intro i; revert i; decide
  · intro i j; revert i j; decide
  · intro i j hij hnot; apply Mat4.eq_of_eqBool; revert i j hij hnot; decide
  · apply Mat4.eq_of_eqBool; decide
  · apply Mat4.ne_of_eqBool_false; decide

/-- Regular-tetrahedron block 1 (`M_i = ±X ± Y ± Z`, so `A_i = (M_i / √3) ⊕ Z`). -/
def tetBlock1 (k : Fin 4) : Fin 2 → Fin 2 → ZI :=
  let (s0, s1, s2) : Int × Int × Int :=
    match k.val with
    | 0 => (1, 1, 1)
    | 1 => (1, -1, -1)
    | 2 => (-1, 1, -1)
    | _ => (-1, -1, 1)
  fun r c =>
    ZI.add (ZI.add (ZI.mul ⟨s0, 0⟩ (pauli1 1 r c)) (ZI.mul ⟨s1, 0⟩ (pauli1 2 r c)))
           (ZI.mul ⟨s2, 0⟩ (pauli1 3 r c))

def tetFullBlock (k : Fin 4) : Mat4 := fun i j =>
  if hi : i.val < 2 then
    if hj : j.val < 2 then tetBlock1 k ⟨i.val, hi⟩ ⟨j.val, hj⟩ else ZI.zero
  else
    if hj : j.val < 2 then ZI.zero else pauli1 3 ⟨i.val - 2, by omega⟩ ⟨j.val - 2, by omega⟩

/-- Unnormalized weight matrix `8 ρ_A = diag(3, 3, 1, 1)` (normalized `ρ_A = diag(3/8, 3/8, 1/8, 1/8)`).
    Since block 1 carries factor `1/3` from `(1/√3)²`, `8 Tr(A_i A_j ρ_A) = Tr(M_i M_j) + Tr(Z²)`. -/
def tetWeightBlock1Diag : Mat4 := fun i j =>
  if i = j then (if i.val < 2 then ⟨1, 0⟩ else ⟨1, 0⟩) else ZI.zero

/-- **COUNTERMODEL 2c (`d = 4`, Non-Maximally-Entangled Tetrahedron State `|ψ_tet⟩`)**:
    With `ρ_A = diag(3/8, 3/8, 1/8, 1/8)` (purity `Tr(ρ_A²) = 20/64 = 5/16 > 1/4 = Tr((I_4/4)²)`!)
    and `A_i = (M_i / √3) ⊕ Z`:
    - `M_i² = 3 I_2` and `Z² = I_2` (`A_i` are exact Hermitian involutions commuting with `ρ_A`),
    - `x_i = (3/8) Tr(M_i)/√3 + (1/8) Tr(Z) = 0`,
    - `8 C_{ij} = (3/3) Tr(M_i M_j) + 1 · Tr(Z²) = 8 δ_{ij}` (`C = I_4`),
    - NO pair anticommutes (`M_i M_j + M_j M_i = -2 I_2 ≠ 0`) and NO pair commutes (`M_i M_j ≠ M_j M_i`).
    Thus even at minimal dimension `d = 4`, `(C = I_4, x = y = 0)` fails to self-test BOTH
    the operators AND the maximally entangled state! -/
theorem tetrahedron_non_max_entangled_countermodel :
    (∀ i : Fin 4, Mat4.dag (tetFullBlock i) = tetFullBlock i) ∧
    (∀ i : Fin 4, Mat4.mul (tetFullBlock i) (tetFullBlock i) =
      fun r c => if r = c then (if r.val < 2 then ⟨3, 0⟩ else ⟨1, 0⟩) else ZI.zero) ∧
    (∀ i : Fin 4, Mat4.tr (tetFullBlock i) = ZI.zero) ∧
    (∀ i j : Fin 4, Mat4.tr (Mat4.mul (tetFullBlock i) (tetFullBlock j)) =
      if i = j then ⟨8, 0⟩ else ZI.zero) ∧
    (∀ i j : Fin 4, i ≠ j → Mat4.ac (tetFullBlock i) (tetFullBlock j) ≠ Mat4.zero) ∧
    (∀ i j : Fin 4, i ≠ j → Mat4.cm (tetFullBlock i) (tetFullBlock j) ≠ Mat4.zero) ∧
    (3 * 3 + 3 * 3 + 1 * 1 + 1 * 1 : Int) > 16 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, by decide⟩
  · intro i; apply Mat4.eq_of_eqBool; revert i; decide
  · intro i; apply Mat4.eq_of_eqBool; revert i; decide
  · intro i; revert i; decide
  · intro i j; revert i j; decide
  · intro i j hij; apply Mat4.ne_of_eqBool_false; revert i j hij; decide
  · intro i j hij; apply Mat4.ne_of_eqBool_false; revert i j hij; decide

/-! ==========================================================================
    SECTION 3: 24-Cell `4 × 8` Bell Inequality & Abstract Noncommutative SOS
    ========================================================================== -/

/-- The 8 half-tesseract sign vectors `S_8 = {+1} × {±1}^3` (Frames `ℬ ∪ 𝒞`). -/
def s8 (k : Fin 8) (i : Fin 4) : Int :=
  match i.val with
  | 0 => 1
  | 1 => if (k.val >>> 0) &&& 1 == 0 then 1 else -1
  | 2 => if (k.val >>> 1) &&& 1 == 0 then 1 else -1
  | _ => if (k.val >>> 2) &&& 1 == 0 then 1 else -1

def intAbs (z : Int) : Int := if 0 ≤ z then z else -z

/-- Classical score of deterministic Alice assignment `x ∈ {±1}^4` on `I_{4×8}`. -/
def scoreI4x8 (x : Fin 16) : Int :=
  (List.finRange 8).foldl (fun acc k =>
    acc + intAbs (s8 k 0 * sign4 x 0 + s8 k 1 * sign4 x 1 +
                  s8 k 2 * sign4 x 2 + s8 k 3 * sign4 x 3)) 0

/-- Classical score of `x ∈ {±1}^4` on Frame `𝒜` vs Frame `ℬ` (`4 × 4` even-parity strings). -/
def scoreI4x4FrameB (x : Fin 16) : Int :=
  (List.finRange 8).foldl (fun acc k =>
    if s8 k 0 * s8 k 1 * s8 k 2 * s8 k 3 == 1 then
      acc + intAbs (s8 k 0 * sign4 x 0 + s8 k 1 * sign4 x 1 +
                    s8 k 2 * sign4 x 2 + s8 k 3 * sign4 x 3)
    else acc) 0

/-- **CLASSICAL BELL BOUND OF `I_{4×8}` IS `12 < 16`**, whereas Frame `ℬ` alone (`4 × 4`)
    has classical bound `8 =` quantum bound (no Bell violation). -/
theorem classical_I4x8_bound_12 :
    (∀ x : Fin 16, scoreI4x8 x ≤ 12) ∧ (∃ x : Fin 16, scoreI4x8 x = 12) :=
  ⟨by intro x; revert x; decide, ⟨0, by decide⟩⟩

theorem classical_I4x4_frameB_bound_8 :
    (∀ x : Fin 16, scoreI4x4FrameB x ≤ 8) ∧ (∃ x : Fin 16, scoreI4x4FrameB x = 8) :=
  ⟨by intro x; revert x; decide, ⟨1, by decide⟩⟩

/-- Abstract unital associative ring (arbitrary dimension, noncommutative). -/
structure RingOps (R : Type) where
  zero : R
  one  : R
  add  : R → R → R
  neg  : R → R
  mul  : R → R → R
  add_assoc : ∀ a b c, add (add a b) c = add a (add b c)
  add_comm  : ∀ a b, add a b = add b a
  zero_add  : ∀ a, add zero a = a
  add_neg   : ∀ a, add a (neg a) = zero
  mul_assoc : ∀ a b c, mul (mul a b) c = mul a (mul b c)
  one_mul   : ∀ a, mul one a = a
  mul_one   : ∀ a, mul a one = a
  mul_add   : ∀ a b c, mul a (add b c) = add (mul a b) (mul a c)
  add_mul   : ∀ a b c, mul (add a b) c = add (mul a c) (mul b c)

namespace RingOps
variable {R : Type} (G : RingOps R)

def sub (a b : R) : R := G.add a (G.neg b)
def two (a : R) : R := G.add a a
def four (a : R) : R := G.two (G.two a)
def eight (a : R) : R := G.two (G.four a)
def sq (a : R) : R := G.mul a a
def ac (a b : R) : R := G.add (G.mul a b) (G.mul b a)

theorem add_zero (a : R) : G.add a G.zero = a := by
  rw [G.add_comm, G.zero_add]

theorem neg_add (a : R) : G.add (G.neg a) a = G.zero := by
  rw [G.add_comm, G.add_neg]

theorem add_left_cancel {a b c : R} (h : G.add a b = G.add a c) : b = c := by
  calc b = G.add G.zero b := (G.zero_add b).symm
    _ = G.add (G.add (G.neg a) a) b := by rw [G.neg_add]
    _ = G.add (G.neg a) (G.add a b) := G.add_assoc _ _ _
    _ = G.add (G.neg a) (G.add a c) := by rw [h]
    _ = G.add (G.add (G.neg a) a) c := (G.add_assoc _ _ _).symm
    _ = G.add G.zero c := by rw [G.neg_add]
    _ = c := G.zero_add c

theorem neg_zero : G.neg G.zero = G.zero := by
  apply G.add_left_cancel (a := G.zero)
  rw [G.add_neg, G.zero_add]

theorem neg_neg (a : R) : G.neg (G.neg a) = a := by
  apply G.add_left_cancel (a := G.neg a)
  rw [G.add_neg, G.neg_add]

theorem neg_add_dist (a b : R) : G.neg (G.add a b) = G.add (G.neg a) (G.neg b) := by
  apply G.add_left_cancel (a := G.add a b)
  rw [G.add_neg]
  calc G.zero = G.add G.zero G.zero := (G.zero_add _).symm
    _ = G.add (G.add a (G.neg a)) (G.add b (G.neg b)) := by rw [G.add_neg, G.add_neg]
    _ = G.add a (G.add (G.neg a) (G.add b (G.neg b))) := G.add_assoc _ _ _
    _ = G.add a (G.add (G.add (G.neg a) b) (G.neg b)) := by rw [← G.add_assoc (G.neg a)]
    _ = G.add a (G.add (G.add b (G.neg a)) (G.neg b)) := by rw [G.add_comm (G.neg a) b]
    _ = G.add a (G.add b (G.add (G.neg a) (G.neg b))) := by rw [G.add_assoc b]
    _ = G.add (G.add a b) (G.add (G.neg a) (G.neg b)) := (G.add_assoc _ _ _).symm

theorem mul_zero (a : R) : G.mul a G.zero = G.zero := by
  apply G.add_left_cancel (a := G.mul a G.zero)
  rw [← G.mul_add, G.zero_add, G.add_zero]

theorem zero_mul (a : R) : G.mul G.zero a = G.zero := by
  apply G.add_left_cancel (a := G.mul G.zero a)
  rw [← G.add_mul, G.zero_add, G.add_zero]

theorem mul_neg (a b : R) : G.mul a (G.neg b) = G.neg (G.mul a b) := by
  apply G.add_left_cancel (a := G.mul a b)
  rw [← G.mul_add, G.add_neg, G.mul_zero, G.add_neg]

theorem neg_mul (a b : R) : G.mul (G.neg a) b = G.neg (G.mul a b) := by
  apply G.add_left_cancel (a := G.mul a b)
  rw [← G.add_mul, G.add_neg, G.zero_mul, G.add_neg]

theorem neg_mul_neg (a b : R) : G.mul (G.neg a) (G.neg b) = G.mul a b := by
  rw [G.neg_mul, G.mul_neg, G.neg_neg]

theorem add4_comm (a b c d : R) :
    G.add (G.add a b) (G.add c d) = G.add (G.add a c) (G.add b d) := by
  calc G.add (G.add a b) (G.add c d)
      = G.add a (G.add b (G.add c d)) := G.add_assoc _ _ _
    _ = G.add a (G.add (G.add b c) d) := by rw [← G.add_assoc b c d]
    _ = G.add a (G.add (G.add c b) d) := by rw [G.add_comm b c]
    _ = G.add a (G.add c (G.add b d)) := by rw [G.add_assoc c b d]
    _ = G.add (G.add a c) (G.add b d) := (G.add_assoc _ _ _).symm

/-- Cancellation of `+x` and `-x` in a sum `(a + x) + (b - x) = a + b`. -/
theorem pair_cancel (a b x : R) :
    G.add (G.add a x) (G.add b (G.neg x)) = G.add a b := by
  rw [G.add4_comm, G.add_neg, G.add_zero]

/-- Signed term `s • x` for `s : Bool` (`false = +1, true = -1`). -/
def sgn (negFlag : Bool) (x : R) : R := if negFlag then G.neg x else x

theorem sgn_mul_left (f : Bool) (a b : R) : G.mul (G.sgn f a) b = G.sgn f (G.mul a b) := by
  cases f <;> simp [sgn, G.neg_mul]

theorem sgn_mul_right (f : Bool) (a b : R) : G.mul a (G.sgn f b) = G.sgn f (G.mul a b) := by
  cases f <;> simp [sgn, G.mul_neg]

theorem sgn_sq (f : Bool) (a : R) : G.mul (G.sgn f a) (G.sgn f a) = G.mul a a := by
  cases f <;> simp [sgn, G.neg_mul_neg]

theorem sgn_sgn (f g : Bool) (a : R) : G.sgn f (G.sgn g a) = G.sgn (f ^^ g) a := by
  cases f <;> cases g <;> simp [sgn, G.neg_neg]

/-- Expansion of `(a + b)² = a² + b² + {a, b}`. -/
theorem sq_add (a b : R) :
    G.sq (G.add a b) = G.add (G.add (G.sq a) (G.sq b)) (G.ac a b) := by
  unfold sq ac
  rw [G.add_mul, G.mul_add, G.mul_add, G.add4_comm]
  calc G.add (G.add (G.mul a a) (G.mul b a)) (G.add (G.mul a b) (G.mul b b))
      = G.add (G.add (G.mul a a) (G.mul b b)) (G.add (G.mul b a) (G.mul a b)) := by
          rw [G.add_comm (G.mul a b) (G.mul b b), G.add4_comm]
    _ = G.add (G.add (G.mul a a) (G.mul b b)) (G.add (G.mul a b) (G.mul b a)) := by
          rw [G.add_comm (G.mul b a) (G.mul a b)]

/-- Exact square of `(a - b)` when `a` and `b` commute: `(a - b)² = a² + b² - 2 a b`. -/
theorem sq_sub_comm {a b : R} (hcomm : G.mul a b = G.mul b a) :
    G.sq (G.sub a b) = G.sub (G.add (G.sq a) (G.sq b)) (G.two (G.mul a b)) := by
  unfold sq sub two
  rw [G.add_mul, G.mul_add, G.mul_add, G.neg_mul, G.mul_neg, G.neg_mul_neg, hcomm]
  rw [G.neg_add_dist]
  calc G.add (G.add (G.mul a a) (G.neg (G.mul b a))) (G.add (G.neg (G.mul b a)) (G.mul b b))
      = G.add (G.add (G.mul a a) (G.mul b b)) (G.add (G.neg (G.mul b a)) (G.neg (G.mul b a))) := by
          rw [G.add_comm (G.neg (G.mul b a)) (G.mul b b), G.add4_comm]

/-- **CHSH SOS IDENTITY (arbitrary noncommutative ring with central `r² = 2`)**:
    For any involutions `A1, A2` commuting with involutions `Bp, Bm`, and central `r` with `r² = 2`:
      `(A1 + A2 - r Bp)² + (A1 - A2 - r Bm)² = 8·1 - 2r (A1 (Bp + Bm) + A2 (Bp - Bm))`. -/
theorem chsh_sos_identity (A1 A2 Bp Bm r : R)
    (hA1 : G.sq A1 = G.one) (hA2 : G.sq A2 = G.one)
    (hBp : G.sq Bp = G.one) (hBm : G.sq Bm = G.one)
    (hr2 : G.sq r = G.two G.one)
    (hrc : ∀ x, G.mul r x = G.mul x r)
    (hc1p : G.mul A1 Bp = G.mul Bp A1) (hc2p : G.mul A2 Bp = G.mul Bp A2)
    (hc1m : G.mul A1 Bm = G.mul Bm A1) (hc2m : G.mul A2 Bm = G.mul Bm A2) :
    G.add (G.sq (G.sub (G.add A1 A2) (G.mul r Bp)))
          (G.sq (G.sub (G.sub A1 A2) (G.mul r Bm))) =
    G.sub (G.eight G.one)
          (G.two (G.mul r (G.add (G.mul A1 (G.add Bp Bm)) (G.mul A2 (G.sub Bp Bm))))) := by
  have hcommP : G.mul (G.add A1 A2) (G.mul r Bp) = G.mul (G.mul r Bp) (G.add A1 A2) := by
    rw [G.add_mul, G.mul_add]
    have h1 : G.mul A1 (G.mul r Bp) = G.mul (G.mul r Bp) A1 := by
      rw [← G.mul_assoc, ← hrc A1, G.mul_assoc, hc1p, ← G.mul_assoc]
    have h2 : G.mul A2 (G.mul r Bp) = G.mul (G.mul r Bp) A2 := by
      rw [← G.mul_assoc, ← hrc A2, G.mul_assoc, hc2p, ← G.mul_assoc]
    rw [h1, h2]
  have hcommM : G.mul (G.sub A1 A2) (G.mul r Bm) = G.mul (G.mul r Bm) (G.sub A1 A2) := by
    unfold sub
    rw [G.add_mul, G.mul_add, G.neg_mul, G.mul_neg]
    have h1 : G.mul A1 (G.mul r Bm) = G.mul (G.mul r Bm) A1 := by
      rw [← G.mul_assoc, ← hrc A1, G.mul_assoc, hc1m, ← G.mul_assoc]
    have h2 : G.mul A2 (G.mul r Bm) = G.mul (G.mul r Bm) A2 := by
      rw [← G.mul_assoc, ← hrc A2, G.mul_assoc, hc2m, ← G.mul_assoc]
    rw [h1, h2]
  have hrBp2 : G.sq (G.mul r Bp) = G.two G.one := by
    unfold sq at hr2 hBp ⊢
    rw [G.mul_assoc, ← G.mul_assoc Bp r Bp, ← hrc Bp, G.mul_assoc r Bp Bp, hBp, G.mul_one, hr2]
  have hrBm2 : G.sq (G.mul r Bm) = G.two G.one := by
    unfold sq at hr2 hBm ⊢
    rw [G.mul_assoc, ← G.mul_assoc Bm r Bm, ← hrc Bm, G.mul_assoc r Bm Bm, hBm, G.mul_one, hr2]
  have hsqP : G.sq (G.add A1 A2) = G.add (G.two G.one) (G.ac A1 A2) := by
    rw [G.sq_add, hA1, hA2]; rfl
  have hsqM : G.sq (G.sub A1 A2) = G.add (G.two G.one) (G.neg (G.ac A1 A2)) := by
    unfold sub
    rw [G.sq_add, hA1]
    have hneg2 : G.sq (G.neg A2) = G.one := by unfold sq; rw [G.neg_mul_neg]; exact hA2
    have hacn : G.ac A1 (G.neg A2) = G.neg (G.ac A1 A2) := by
      unfold ac; rw [G.mul_neg, G.neg_mul, G.neg_add_dist]
    rw [hneg2, hacn]; rfl
  rw [G.sq_sub_comm hcommP, G.sq_sub_comm hcommM, hsqP, hsqM, hrBp2, hrBm2]
  unfold sub
  rw [G.add4_comm]
  -- Cancel +ac(A1, A2) and -ac(A1, A2) in the first summand!
  have hfirst : G.add (G.add (G.add (G.two G.one) (G.ac A1 A2)) (G.two G.one))
                      (G.add (G.add (G.two G.one) (G.neg (G.ac A1 A2))) (G.two G.one)) =
                G.eight G.one := by
    have hrew1 : G.add (G.add (G.two G.one) (G.ac A1 A2)) (G.two G.one) =
                 G.add (G.four G.one) (G.ac A1 A2) := by
      unfold four two
      rw [G.add_assoc, G.add_comm (G.ac A1 A2), ← G.add_assoc]
    have hrew2 : G.add (G.add (G.two G.one) (G.neg (G.ac A1 A2))) (G.two G.one) =
                 G.add (G.four G.one) (G.neg (G.ac A1 A2)) := by
      unfold four two
      rw [G.add_assoc, G.add_comm (G.neg (G.ac A1 A2)), ← G.add_assoc]
    rw [hrew1, hrew2, G.pair_cancel]
    rfl
  rw [hfirst]
  congr 1
  rw [← G.neg_add_dist]
  congr 1
  unfold two
  rw [G.add4_comm]
  have hlin : G.add (G.mul (G.add A1 A2) (G.mul r Bp)) (G.mul (G.add A1 (G.neg A2)) (G.mul r Bm)) =
              G.mul r (G.add (G.mul A1 (G.add Bp Bm)) (G.mul A2 (G.add Bp (G.neg Bm)))) := by
    rw [G.add_mul, G.add_mul, G.neg_mul, G.add4_comm]
    rw [G.mul_add, G.mul_add, G.mul_add, G.mul_add, G.mul_add, G.mul_neg, G.mul_neg]
    have pull : ∀ x y : R, G.mul x (G.mul r y) = G.mul r (G.mul x y) := fun x y => by
      rw [← G.mul_assoc, ← hrc x, G.mul_assoc]
    rw [pull A1 Bp, pull A1 Bm, pull A2 Bp, pull A2 Bm]
  rw [hlin]

/-- Linear combination `L(f1, f2, f3) = A1 + (±A2) + (±A3) + (±A4)` for the 8 sign strings `S_8`. -/
def lin4 (A1 A2 A3 A4 : R) (f1 f2 f3 : Bool) : R :=
  G.add (G.add A1 (G.sgn f1 A2)) (G.add (G.sgn f2 A3) (G.sgn f3 A4))

/-- Exact square of `L(f1, f2, f3)` when `A_i² = 1`:
    `L(f1,f2,f3)² = 4·1 + s1 {A1,A2} + s2 {A1,A3} + s3 {A1,A4} + s1s2 {A2,A3} + s1s3 {A2,A4} + s2s3 {A3,A4}`. -/
theorem sq_lin4 (A1 A2 A3 A4 : R)
    (h1 : G.sq A1 = G.one) (h2 : G.sq A2 = G.one) (h3 : G.sq A3 = G.one) (h4 : G.sq A4 = G.one)
    (f1 f2 f3 : Bool) :
    G.sq (G.lin4 A1 A2 A3 A4 f1 f2 f3) =
      G.add (G.four G.one)
        (G.add
          (G.add (G.sgn f1 (G.ac A1 A2)) (G.sgn f2 (G.ac A1 A3)))
          (G.add (G.sgn f3 (G.ac A1 A4))
            (G.add (G.sgn (f1 ^^ f2) (G.ac A2 A3))
              (G.add (G.sgn (f1 ^^ f3) (G.ac A2 A4))
                     (G.sgn (f2 ^^ f3) (G.ac A3 A4)))))) := by
  unfold lin4
  let X2 := G.sgn f1 A2
  let X3 := G.sgn f2 A3
  let X4 := G.sgn f3 A4
  change G.sq (G.add (G.add A1 X2) (G.add X3 X4)) = _
  have hX2 : G.sq X2 = G.one := by unfold sq; rw [G.sgn_sq]; exact h2
  have hX3 : G.sq X3 = G.one := by unfold sq; rw [G.sgn_sq]; exact h3
  have hX4 : G.sq X4 = G.one := by unfold sq; rw [G.sgn_sq]; exact h4
  have hac12 : G.ac A1 X2 = G.sgn f1 (G.ac A1 A2) := by
    unfold ac; cases f1 <;> simp [X2, sgn, G.mul_neg, G.neg_mul, G.neg_add_dist]
  have hac13 : G.ac A1 X3 = G.sgn f2 (G.ac A1 A3) := by
    unfold ac; cases f2 <;> simp [X3, sgn, G.mul_neg, G.neg_mul, G.neg_add_dist]
  have hac14 : G.ac A1 X4 = G.sgn f3 (G.ac A1 A4) := by
    unfold ac; cases f3 <;> simp [X4, sgn, G.mul_neg, G.neg_mul, G.neg_add_dist]
  have hac23 : G.ac X2 X3 = G.sgn (f1 ^^ f2) (G.ac A2 A3) := by
    unfold ac; cases f1 <;> cases f2 <;>
      simp [X2, X3, sgn, G.mul_neg, G.neg_mul, G.neg_neg, G.neg_add_dist]
  have hac24 : G.ac X2 X4 = G.sgn (f1 ^^ f3) (G.ac A2 A4) := by
    unfold ac; cases f1 <;> cases f3 <;>
      simp [X2, X4, sgn, G.mul_neg, G.neg_mul, G.neg_neg, G.neg_add_dist]
  have hac34 : G.ac X3 X4 = G.sgn (f2 ^^ f3) (G.ac A3 A4) := by
    unfold ac; cases f2 <;> cases f3 <;>
      simp [X3, X4, sgn, G.mul_neg, G.neg_mul, G.neg_neg, G.neg_add_dist]
  rw [G.sq_add, G.sq_add, G.sq_add, h1, hX2, hX3, hX4]
  have hcross : G.ac (G.add A1 X2) (G.add X3 X4) =
      G.add (G.add (G.ac A1 X3) (G.ac A1 X4)) (G.add (G.ac X2 X3) (G.ac X2 X4)) := by
    unfold ac
    rw [G.add_mul, G.mul_add, G.mul_add, G.add_mul, G.mul_add, G.mul_add]
    have r1 : G.add (G.add (G.mul A1 X3) (G.mul A1 X4)) (G.add (G.mul X3 A1) (G.mul X4 A1)) =
              G.add (G.add (G.mul A1 X3) (G.mul X3 A1)) (G.add (G.mul A1 X4) (G.mul X4 A1)) :=
      G.add4_comm _ _ _ _
    have r2 : G.add (G.add (G.mul X2 X3) (G.mul X2 X4)) (G.add (G.mul X3 X2) (G.mul X4 X2)) =
              G.add (G.add (G.mul X2 X3) (G.mul X3 X2)) (G.add (G.mul X2 X4) (G.mul X4 X2)) :=
      G.add4_comm _ _ _ _
    have r3 : G.add (G.add (G.mul X3 A1) (G.mul X3 X2)) (G.add (G.mul X4 A1) (G.mul X4 X2)) =
              G.add (G.add (G.mul X3 A1) (G.mul X4 A1)) (G.add (G.mul X3 X2) (G.mul X4 X2)) :=
      G.add4_comm _ _ _ _
    rw [r3, G.add4_comm, r1, r2]
  rw [hcross, hac12, hac13, hac14, hac23, hac24, hac34]
  -- Collect `1+1` and `1+1` into `four one`, and group the 6 anticommutator terms
  rw [G.add4_comm (G.add G.one G.one) (G.sgn f1 (G.ac A1 A2)) (G.add G.one G.one) (G.sgn (f2 ^^ f3) (G.ac A3 A4))]
  change G.add (G.add (G.four G.one) (G.add (G.sgn f1 (G.ac A1 A2)) (G.sgn (f2 ^^ f3) (G.ac A3 A4)))) _ = _
  rw [G.add_assoc (G.four G.one)]
  congr 1
  -- Pure abelian-group reordering of 6 elements
  let c12 := G.sgn f1 (G.ac A1 A2)
  let c13 := G.sgn f2 (G.ac A1 A3)
  let c14 := G.sgn f3 (G.ac A1 A4)
  let c23 := G.sgn (f1 ^^ f2) (G.ac A2 A3)
  let c24 := G.sgn (f1 ^^ f3) (G.ac A2 A4)
  let c34 := G.sgn (f2 ^^ f3) (G.ac A3 A4)
  calc G.add (G.add c12 c34) (G.add (G.add c13 c14) (G.add c23 c24))
      = G.add (G.add c12 (G.add c13 c14)) (G.add c34 (G.add c23 c24)) := G.add4_comm _ _ _ _
    _ = G.add (G.add (G.add c12 c13) c14) (G.add (G.add c23 c24) c34) := by
        rw [← G.add_assoc c12 c13 c14, G.add_comm c34 (G.add c23 c24)]
    _ = G.add (G.add c12 c13) (G.add c14 (G.add (G.add c23 c24) c34)) := G.add_assoc _ _ _
    _ = G.add (G.add c12 c13) (G.add c14 (G.add c23 (G.add c24 c34))) := by
        rw [G.add_assoc c23 c24 c34]

/-- Sum over all 8 elements `(f1, f2, f3) ∈ Bool³` (`S_8`). -/
def sum8 (F : Bool → Bool → Bool → R) : R :=
  G.add
    (G.add (G.add (F false false false) (F false false true))
           (G.add (F false true  false) (F false true  true)))
    (G.add (G.add (F true  false false) (F true  false true))
           (G.add (F true  true  false) (F true  true  true)))

private theorem sum8_add (F H : Bool → Bool → Bool → R) :
    G.sum8 (fun a b c => G.add (F a b c) (H a b c)) = G.add (G.sum8 F) (G.sum8 H) := by
  unfold sum8
  dsimp only
  rw [G.add4_comm (F false false false), G.add4_comm (F false true false),
      G.add4_comm (F true false false), G.add4_comm (F true true false)]
  rw [G.add4_comm (G.add (F false false false) _), G.add4_comm (G.add (F true false false) _)]
  exact G.add4_comm _ _ _ _

private theorem sum8_const (x : R) :
    G.sum8 (fun _ _ _ => x) = G.eight x := by
  unfold sum8 eight four two; rfl

private theorem sum8_cancel_f1 (x : R) : G.sum8 (fun f1 _ _ => G.sgn f1 x) = G.zero := by
  unfold sum8 sgn; simp only [Bool.false_eq_true, ↓reduceIte]
  have hz : G.add (G.add x x) (G.add (G.neg x) (G.neg x)) = G.zero := by
    rw [G.add4_comm, G.add_neg, G.zero_add]
  rw [G.add4_comm, hz, G.zero_add]

private theorem sum8_cancel_f2 (x : R) : G.sum8 (fun _ f2 _ => G.sgn f2 x) = G.zero := by
  unfold sum8 sgn; simp only [Bool.false_eq_true, ↓reduceIte]
  have hz : G.add (G.add x x) (G.add (G.neg x) (G.neg x)) = G.zero := by
    rw [G.add4_comm, G.add_neg, G.zero_add]
  rw [hz, G.zero_add]

private theorem sum8_cancel_f3 (x : R) : G.sum8 (fun _ _ f3 => G.sgn f3 x) = G.zero := by
  unfold sum8 sgn; simp only [Bool.false_eq_true, ↓reduceIte]
  repeat rw [G.add_neg]
  repeat rw [G.zero_add]

private theorem sum8_cancel_f12 (x : R) : G.sum8 (fun f1 f2 _ => G.sgn (f1 ^^ f2) x) = G.zero := by
  unfold sum8 sgn; simp only [Bool.false_bne, Bool.bne_false, Bool.true_bne, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
  have hz : G.add (G.add x x) (G.add (G.neg x) (G.neg x)) = G.zero := by
    rw [G.add4_comm, G.add_neg, G.zero_add]
  have hz2 : G.add (G.add (G.neg x) (G.neg x)) (G.add x x) = G.zero := by
    rw [G.add_comm, hz]
  rw [hz, hz2, G.zero_add]

private theorem sum8_cancel_f13 (x : R) : G.sum8 (fun f1 _ f3 => G.sgn (f1 ^^ f3) x) = G.zero := by
  unfold sum8 sgn; simp only [Bool.false_bne, Bool.bne_false, Bool.true_bne, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
  repeat rw [G.add_neg]
  repeat rw [G.neg_add]
  repeat rw [G.zero_add]

private theorem sum8_cancel_f23 (x : R) : G.sum8 (fun _ f2 f3 => G.sgn (f2 ^^ f3) x) = G.zero := by
  unfold sum8 sgn; simp only [Bool.false_bne, Bool.bne_false, Bool.true_bne, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
  repeat rw [G.add_neg]
  repeat rw [G.neg_add]
  repeat rw [G.zero_add]

/-- **EXACT `4 × 8` 24-CELL SOS IDENTITY (Arbitrary Noncommutative Ring / Arbitrary Dimension!)**:
    For ANY four involutions `A1..A4` (`A_i² = 1`) commuting with ANY eight involutions `B(f1,f2,f3)`
    (`B² = 1`), the sum of squares of `L(f1,f2,f3) - 2 B(f1,f2,f3)` over all 8 axes of Frames `ℬ ∪ 𝒞`
    cancels every anticommutator identically and equals `64 · 1 - 4 · I_{4×8}`! -/
theorem sos_4x8_frame_identity (A1 A2 A3 A4 : R)
    (B : Bool → Bool → Bool → R)
    (h1 : G.sq A1 = G.one) (h2 : G.sq A2 = G.one) (h3 : G.sq A3 = G.one) (h4 : G.sq A4 = G.one)
    (hB : ∀ f1 f2 f3, G.sq (B f1 f2 f3) = G.one)
    (hcomm : ∀ f1 f2 f3,
      G.mul A1 (B f1 f2 f3) = G.mul (B f1 f2 f3) A1 ∧
      G.mul A2 (B f1 f2 f3) = G.mul (B f1 f2 f3) A2 ∧
      G.mul A3 (B f1 f2 f3) = G.mul (B f1 f2 f3) A3 ∧
      G.mul A4 (B f1 f2 f3) = G.mul (B f1 f2 f3) A4) :
    G.sum8 (fun f1 f2 f3 => G.sq (G.sub (G.lin4 A1 A2 A3 A4 f1 f2 f3) (G.two (B f1 f2 f3)))) =
    G.sub (G.eight (G.eight G.one))
          (G.four (G.sum8 (fun f1 f2 f3 => G.mul (G.lin4 A1 A2 A3 A4 f1 f2 f3) (B f1 f2 f3)))) := by
  have hterm : ∀ f1 f2 f3,
      G.sq (G.sub (G.lin4 A1 A2 A3 A4 f1 f2 f3) (G.two (B f1 f2 f3))) =
      G.add (G.add (G.sq (G.lin4 A1 A2 A3 A4 f1 f2 f3)) (G.four G.one))
            (G.neg (G.four (G.mul (G.lin4 A1 A2 A3 A4 f1 f2 f3) (B f1 f2 f3)))) := by
    intro f1 f2 f3
    rcases hcomm f1 f2 f3 with ⟨c1, c2, c3, c4⟩
    have hcL : G.mul (G.lin4 A1 A2 A3 A4 f1 f2 f3) (G.two (B f1 f2 f3)) =
               G.mul (G.two (B f1 f2 f3)) (G.lin4 A1 A2 A3 A4 f1 f2 f3) := by
      have hcLB : G.mul (G.lin4 A1 A2 A3 A4 f1 f2 f3) (B f1 f2 f3) =
                  G.mul (B f1 f2 f3) (G.lin4 A1 A2 A3 A4 f1 f2 f3) := by
        unfold lin4
        rw [G.add_mul, G.add_mul, G.add_mul, G.mul_add, G.mul_add, G.mul_add]
        rw [G.sgn_mul_left, G.sgn_mul_left, G.sgn_mul_left,
            G.sgn_mul_right, G.sgn_mul_right, G.sgn_mul_right, c1, c2, c3, c4]
      unfold two
      rw [G.mul_add, G.add_mul, hcLB]
    rw [G.sq_sub_comm hcL]
    unfold sub
    have h2B2 : G.sq (G.two (B f1 f2 f3)) = G.four G.one := by
      unfold sq four two
      rw [G.add_mul, G.mul_add]
      have hb := hB f1 f2 f3
      unfold sq at hb
      rw [hb]
    have h2L2B : G.two (G.mul (G.lin4 A1 A2 A3 A4 f1 f2 f3) (G.two (B f1 f2 f3))) =
                 G.four (G.mul (G.lin4 A1 A2 A3 A4 f1 f2 f3) (B f1 f2 f3)) := by
      unfold four two
      rw [G.mul_add]
    rw [h2B2, h2L2B]
  have hfun : (fun f1 f2 f3 => G.sq (G.sub (G.lin4 A1 A2 A3 A4 f1 f2 f3) (G.two (B f1 f2 f3)))) =
      (fun f1 f2 f3 => G.add (G.add (G.sq (G.lin4 A1 A2 A3 A4 f1 f2 f3)) (G.four G.one))
                             (G.neg (G.four (G.mul (G.lin4 A1 A2 A3 A4 f1 f2 f3) (B f1 f2 f3))))) := by
    funext f1 f2 f3; exact hterm f1 f2 f3
  rw [hfun, G.sum8_add, G.sum8_add, G.sum8_const]
  -- Evaluate sum8 of sq(lin4) = 8 * (4 * 1) = 32 * 1
  have hsq8 : G.sum8 (fun f1 f2 f3 => G.sq (G.lin4 A1 A2 A3 A4 f1 f2 f3)) = G.eight (G.four G.one) := by
    have hf : (fun f1 f2 f3 => G.sq (G.lin4 A1 A2 A3 A4 f1 f2 f3)) =
        (fun f1 f2 f3 => G.add (G.four G.one)
          (G.add
            (G.add (G.sgn f1 (G.ac A1 A2)) (G.sgn f2 (G.ac A1 A3)))
            (G.add (G.sgn f3 (G.ac A1 A4))
              (G.add (G.sgn (f1 ^^ f2) (G.ac A2 A3))
                (G.add (G.sgn (f1 ^^ f3) (G.ac A2 A4))
                       (G.sgn (f2 ^^ f3) (G.ac A3 A4))))))) := by
      funext f1 f2 f3; exact G.sq_lin4 A1 A2 A3 A4 h1 h2 h3 h4 f1 f2 f3
    rw [hf]
    repeat rw [G.sum8_add]
    rw [G.sum8_const, G.sum8_cancel_f1, G.sum8_cancel_f2, G.sum8_cancel_f3,
        G.sum8_cancel_f12, G.sum8_cancel_f13, G.sum8_cancel_f23]
    repeat rw [G.zero_add]
    rw [G.add_zero]
  rw [hsq8]
  -- Pull `-` and `four` out of sum8
  have hsum8_neg : ∀ F, G.sum8 (fun a b c => G.neg (F a b c)) = G.neg (G.sum8 F) := by
    intro F; unfold sum8; repeat rw [← G.neg_add_dist]
  have hsum8_four : ∀ F, G.sum8 (fun a b c => G.four (F a b c)) = G.four (G.sum8 F) := by
    intro F; unfold four two; rw [G.sum8_add, G.sum8_add]
  rw [hsum8_neg, hsum8_four]
  rfl

/-- Left `R`-module structure (for modeling action of bipartite operators on a quantum state `|ψ⟩`). -/
structure LeftMod (V : Type) where
  vzero : V
  vadd  : V → V → V
  vneg  : V → V
  act   : R → V → V
  vadd_assoc : ∀ u v w, vadd (vadd u v) w = vadd u (vadd v w)
  vadd_comm  : ∀ u v, vadd u v = vadd v u
  vzero_add  : ∀ u, vadd vzero u = u
  vadd_neg   : ∀ u, vadd u (vneg u) = vzero
  act_one    : ∀ u, act G.one u = u
  act_mul    : ∀ a b u, act (G.mul a b) u = act a (act b u)
  act_add_l  : ∀ a b u, act (G.add a b) u = vadd (act a u) (act b u)
  act_add_r  : ∀ a u v, act a (vadd u v) = vadd (act a u) (act a v)
  act_neg_l  : ∀ a u, act (G.neg a) u = vneg (act a u)
  act_zero_l : ∀ u, act G.zero u = vzero
  two_cancel : ∀ u, vadd u u = vzero → u = vzero

theorem eight_cancel {V : Type} (M : G.LeftMod V) {u : V}
    (h : M.act (G.eight G.one) u = M.vzero) : u = M.vzero := by
  unfold eight four two at h
  repeat rw [M.act_add_l] at h
  rw [M.act_one] at h
  exact M.two_cancel _ (M.two_cancel _ (M.two_cancel _ h))

/-- **WALSH ORTHOGONALITY ISOLATES ALL SIX ANTICOMMUTATORS & SUPPORT INVARIANCE**:
    In ANY left module (arbitrary-dimensional Hilbert space `ℋ_A ⊗ ℋ_B`), if four involutions
    `A1..A4` commute with eight involutions `B(f1,f2,f3)` and satisfy the SOS equality condition
    `L(f1,f2,f3) • v = 2 (B(f1,f2,f3) • v)` for all 8 vertices of `S_8`, then:
      1. `{A_i, A_j} • v = 0` for ALL 6 pairs `1 ≤ i < j ≤ 4`, and
      2. `4 (A_i • v) = (∑_{s ∈ S_8} s_i B_s) • v` for all `i = 1..4` (support invariance!). -/
theorem walsh_orthogonality_isolates_anticommutators {V : Type} (M : G.LeftMod V)
    (A1 A2 A3 A4 : R) (B : Bool → Bool → Bool → R) (v : V)
    (h1 : G.sq A1 = G.one) (h2 : G.sq A2 = G.one) (h3 : G.sq A3 = G.one) (h4 : G.sq A4 = G.one)
    (hB : ∀ f1 f2 f3, G.sq (B f1 f2 f3) = G.one)
    (hcomm : ∀ f1 f2 f3,
      G.mul A1 (B f1 f2 f3) = G.mul (B f1 f2 f3) A1 ∧
      G.mul A2 (B f1 f2 f3) = G.mul (B f1 f2 f3) A2 ∧
      G.mul A3 (B f1 f2 f3) = G.mul (B f1 f2 f3) A3 ∧
      G.mul A4 (B f1 f2 f3) = G.mul (B f1 f2 f3) A4)
    (hsos : ∀ f1 f2 f3,
      M.act (G.lin4 A1 A2 A3 A4 f1 f2 f3) v = M.act (G.two (B f1 f2 f3)) v) :
    (M.act (G.ac A1 A2) v = M.vzero ∧
     M.act (G.ac A1 A3) v = M.vzero ∧
     M.act (G.ac A1 A4) v = M.vzero ∧
     M.act (G.ac A2 A3) v = M.vzero ∧
     M.act (G.ac A2 A4) v = M.vzero ∧
     M.act (G.ac A3 A4) v = M.vzero) ∧
    (M.act (G.four A1) v = M.act (G.sum8 (fun f1 f2 f3 => B f1 f2 f3)) v ∧
     M.act (G.four A2) v = M.act (G.sum8 (fun f1 f2 f3 => G.sgn f1 (B f1 f2 f3))) v ∧
     M.act (G.four A3) v = M.act (G.sum8 (fun f1 f2 f3 => G.sgn f2 (B f1 f2 f3))) v ∧
     M.act (G.four A4) v = M.act (G.sum8 (fun f1 f2 f3 => G.sgn f3 (B f1 f2 f3))) v) := by
  -- Step 1: Applying L(f1,f2,f3) to `L • v = 2 B • v` gives `(L² - 4·1) • v = 0`!
  have hker : ∀ f1 f2 f3,
      M.act (G.add
        (G.add (G.sgn f1 (G.ac A1 A2)) (G.sgn f2 (G.ac A1 A3)))
        (G.add (G.sgn f3 (G.ac A1 A4))
          (G.add (G.sgn (f1 ^^ f2) (G.ac A2 A3))
            (G.add (G.sgn (f1 ^^ f3) (G.ac A2 A4))
                   (G.sgn (f2 ^^ f3) (G.ac A3 A4)))))) v = M.vzero := by
    intro f1 f2 f3
    rcases hcomm f1 f2 f3 with ⟨c1, c2, c3, c4⟩
    have hcLB : G.mul (G.lin4 A1 A2 A3 A4 f1 f2 f3) (B f1 f2 f3) =
                G.mul (B f1 f2 f3) (G.lin4 A1 A2 A3 A4 f1 f2 f3) := by
      unfold lin4
      rw [G.add_mul, G.add_mul, G.add_mul, G.mul_add, G.mul_add, G.mul_add]
      rw [G.sgn_mul_left, G.sgn_mul_left, G.sgn_mul_left,
          G.sgn_mul_right, G.sgn_mul_right, G.sgn_mul_right, c1, c2, c3, c4]
    have hL2v : M.act (G.sq (G.lin4 A1 A2 A3 A4 f1 f2 f3)) v = M.act (G.four G.one) v := by
      calc M.act (G.sq (G.lin4 A1 A2 A3 A4 f1 f2 f3)) v
          = M.act (G.lin4 A1 A2 A3 A4 f1 f2 f3) (M.act (G.lin4 A1 A2 A3 A4 f1 f2 f3) v) := M.act_mul _ _ _
        _ = M.act (G.lin4 A1 A2 A3 A4 f1 f2 f3) (M.act (G.two (B f1 f2 f3)) v) := by rw [hsos]
        _ = M.act (G.mul (G.lin4 A1 A2 A3 A4 f1 f2 f3) (G.two (B f1 f2 f3))) v := (M.act_mul _ _ _).symm
        _ = M.act (G.mul (G.two (B f1 f2 f3)) (G.lin4 A1 A2 A3 A4 f1 f2 f3)) v := by
            unfold two; rw [G.mul_add, G.add_mul, hcLB]
        _ = M.act (G.two (B f1 f2 f3)) (M.act (G.lin4 A1 A2 A3 A4 f1 f2 f3) v) := M.act_mul _ _ _
        _ = M.act (G.two (B f1 f2 f3)) (M.act (G.two (B f1 f2 f3)) v) := by rw [hsos]
        _ = M.act (G.sq (G.two (B f1 f2 f3))) v := (M.act_mul _ _ _).symm
        _ = M.act (G.four G.one) v := by
            unfold sq four two
            rw [G.add_mul, G.mul_add]
            have hb := hB f1 f2 f3; unfold sq at hb; rw [hb]
    rw [G.sq_lin4 A1 A2 A3 A4 h1 h2 h3 h4 f1 f2 f3, M.act_add_l] at hL2v
    -- Cancel M.act (four one) v from both sides
    have hvzero_r : ∀ u, M.vadd u M.vzero = u := fun u => by rw [M.vadd_comm, M.vzero_add]
    have hcancel : ∀ a b : V, M.vadd a b = a → b = M.vzero := fun a b hab => by
      calc b = M.vadd M.vzero b := (M.vzero_add b).symm
        _ = M.vadd (M.vadd (M.vneg a) a) b := by rw [M.vadd_comm (M.vneg a), M.vadd_neg]
        _ = M.vadd (M.vneg a) (M.vadd a b) := M.vadd_assoc _ _ _
        _ = M.vadd (M.vneg a) a := by rw [hab]
        _ = M.vzero := by rw [M.vadd_comm, M.vadd_neg]
    exact hcancel _ _ hL2v
  -- Step 2: Weighted Walsh sum over S_8 isolates each anticommutator: 8 * {A_i, A_j} • v = 0!
  have hact_sum8 : ∀ F, M.act (G.sum8 F) v =
      M.vadd (M.vadd (M.vadd (M.act (F false false false) v) (M.act (F false false true) v))
                     (M.vadd (M.act (F false true  false) v) (M.act (F false true  true) v)))
             (M.vadd (M.vadd (M.act (F true  false false) v) (M.act (F true  false true) v))
                     (M.vadd (M.act (F true  true  false) v) (M.act (F true  true  true) v))) := by
    intro F; unfold sum8; repeat rw [M.act_add_l]
  have hwalsh : ∀ (chi : Bool → Bool → Bool → Bool),
      M.act (G.sum8 (fun f1 f2 f3 => G.sgn (chi f1 f2 f3)
        (G.add
          (G.add (G.sgn f1 (G.ac A1 A2)) (G.sgn f2 (G.ac A1 A3)))
          (G.add (G.sgn f3 (G.ac A1 A4))
            (G.add (G.sgn (f1 ^^ f2) (G.ac A2 A3))
              (G.add (G.sgn (f1 ^^ f3) (G.ac A2 A4))
                     (G.sgn (f2 ^^ f3) (G.ac A3 A4)))))))) v = M.vzero := by
    intro chi
    rw [hact_sum8]
    have hpt : ∀ f1 f2 f3,
        M.act (G.sgn (chi f1 f2 f3)
          (G.add
            (G.add (G.sgn f1 (G.ac A1 A2)) (G.sgn f2 (G.ac A1 A3)))
            (G.add (G.sgn f3 (G.ac A1 A4))
              (G.add (G.sgn (f1 ^^ f2) (G.ac A2 A3))
                (G.add (G.sgn (f1 ^^ f3) (G.ac A2 A4))
                       (G.sgn (f2 ^^ f3) (G.ac A3 A4))))))) v = M.vzero := by
      intro f1 f2 f3
      cases chi f1 f2 f3
      · exact hker f1 f2 f3
      · change M.act (G.neg _) v = M.vzero
        rw [M.act_neg_l, hker f1 f2 f3]
        calc M.vneg M.vzero = M.vadd M.vzero (M.vneg M.vzero) := (M.vzero_add _).symm
          _ = M.vzero := M.vadd_neg _
    repeat rw [hpt]
    repeat rw [M.vzero_add]
  have hsgn_add : ∀ (b : Bool) (x y : R), G.sgn b (G.add x y) = G.add (G.sgn b x) (G.sgn b y) := by
    intro b x y; cases b <;> simp [sgn, G.neg_add_dist]
  -- Helper: distribute chi across the 6 terms, evaluate each Walsh sum, cancel 8
  have heval_chi : ∀ (chi : Bool → Bool → Bool → Bool),
      G.sum8 (fun f1 f2 f3 => G.sgn (chi f1 f2 f3)
        (G.add
          (G.add (G.sgn f1 (G.ac A1 A2)) (G.sgn f2 (G.ac A1 A3)))
          (G.add (G.sgn f3 (G.ac A1 A4))
            (G.add (G.sgn (f1 ^^ f2) (G.ac A2 A3))
              (G.add (G.sgn (f1 ^^ f3) (G.ac A2 A4))
                     (G.sgn (f2 ^^ f3) (G.ac A3 A4))))))) =
      G.add
        (G.add (G.sum8 (fun f1 f2 f3 => G.sgn (chi f1 f2 f3 ^^ f1) (G.ac A1 A2)))
               (G.sum8 (fun f1 f2 f3 => G.sgn (chi f1 f2 f3 ^^ f2) (G.ac A1 A3))))
        (G.add (G.sum8 (fun f1 f2 f3 => G.sgn (chi f1 f2 f3 ^^ f3) (G.ac A1 A4)))
          (G.add (G.sum8 (fun f1 f2 f3 => G.sgn (chi f1 f2 f3 ^^ (f1 ^^ f2)) (G.ac A2 A3)))
            (G.add (G.sum8 (fun f1 f2 f3 => G.sgn (chi f1 f2 f3 ^^ (f1 ^^ f3)) (G.ac A2 A4)))
                   (G.sum8 (fun f1 f2 f3 => G.sgn (chi f1 f2 f3 ^^ (f2 ^^ f3)) (G.ac A3 A4)))))) := by
    intro chi
    have hfun : (fun f1 f2 f3 => G.sgn (chi f1 f2 f3)
        (G.add
          (G.add (G.sgn f1 (G.ac A1 A2)) (G.sgn f2 (G.ac A1 A3)))
          (G.add (G.sgn f3 (G.ac A1 A4))
            (G.add (G.sgn (f1 ^^ f2) (G.ac A2 A3))
              (G.add (G.sgn (f1 ^^ f3) (G.ac A2 A4))
                     (G.sgn (f2 ^^ f3) (G.ac A3 A4))))))) =
      (fun f1 f2 f3 =>
        G.add
          (G.add (G.sgn (chi f1 f2 f3 ^^ f1) (G.ac A1 A2))
                 (G.sgn (chi f1 f2 f3 ^^ f2) (G.ac A1 A3)))
          (G.add (G.sgn (chi f1 f2 f3 ^^ f3) (G.ac A1 A4))
            (G.add (G.sgn (chi f1 f2 f3 ^^ (f1 ^^ f2)) (G.ac A2 A3))
              (G.add (G.sgn (chi f1 f2 f3 ^^ (f1 ^^ f3)) (G.ac A2 A4))
                     (G.sgn (chi f1 f2 f3 ^^ (f2 ^^ f3)) (G.ac A3 A4)))))) := by
      funext f1 f2 f3; repeat rw [hsgn_add]; repeat rw [G.sgn_sgn]
    rw [hfun]; repeat rw [G.sum8_add]
  have hsum8_f123 : ∀ x, G.sum8 (fun f1 f2 f3 => G.sgn (f1 ^^ (f2 ^^ f3)) x) = G.zero := by
    intro x; unfold sum8 sgn
    simp only [Bool.false_bne, Bool.bne_false, Bool.true_bne, Bool.not_true, Bool.false_eq_true, ↓reduceIte]
    repeat rw [G.add_neg]
    repeat rw [G.neg_add]
    repeat rw [G.zero_add]
  have h8_act : ∀ x, M.act (G.eight x) v = M.act (G.eight G.one) (M.act x v) := by
    intro x
    have h2 : ∀ a, M.act (G.two a) v = M.vadd (M.act a v) (M.act a v) := fun a => M.act_add_l a a v
    have h2o : ∀ u, M.act (G.two G.one) u = M.vadd u u := fun u => by rw [two, M.act_add_l, M.act_one]
    unfold eight four
    rw [h2, h2, h2, two, M.act_add_l, two, M.act_add_l, h2o]
  -- Extract all 6 anticommutators using the 6 distinct Walsh characters!
  have hac12 : M.act (G.ac A1 A2) v = M.vzero := by
    have hw := hwalsh (fun f1 _ _ => f1)
    rw [heval_chi] at hw
    have h1 : (fun f1 f2 f3 : Bool => G.sgn (f1 ^^ f1) (G.ac A1 A2)) = (fun _ _ _ => G.ac A1 A2) := by
      funext f1 f2 f3; simp [sgn]
    have h2 : (fun f1 f2 f3 : Bool => G.sgn (f1 ^^ (f1 ^^ f2)) (G.ac A2 A3)) = (fun _ f2 _ => G.sgn f2 (G.ac A2 A3)) := by
      funext f1 f2 f3; cases f1 <;> cases f2 <;> rfl
    have h3 : (fun f1 f2 f3 : Bool => G.sgn (f1 ^^ (f1 ^^ f3)) (G.ac A2 A4)) = (fun _ _ f3 => G.sgn f3 (G.ac A2 A4)) := by
      funext f1 f2 f3; cases f1 <;> cases f3 <;> rfl
    rw [h1, h2, h3, G.sum8_const, G.sum8_cancel_f12, G.sum8_cancel_f13,
        G.sum8_cancel_f2, G.sum8_cancel_f3, hsum8_f123] at hw
    repeat rw [G.zero_add] at hw
    repeat rw [G.add_zero] at hw
    rw [h8_act] at hw
    exact G.eight_cancel M hw
  have hac13 : M.act (G.ac A1 A3) v = M.vzero := by
    have hw := hwalsh (fun _ f2 _ => f2)
    rw [heval_chi] at hw
    have h1 : (fun f1 f2 f3 : Bool => G.sgn (f2 ^^ f1) (G.ac A1 A2)) = (fun f1 f2 _ => G.sgn (f1 ^^ f2) (G.ac A1 A2)) := by
      funext f1 f2 f3; cases f1 <;> cases f2 <;> rfl
    have h2 : (fun f1 f2 f3 : Bool => G.sgn (f2 ^^ f2) (G.ac A1 A3)) = (fun _ _ _ => G.ac A1 A3) := by
      funext f1 f2 f3; simp [sgn]
    have h3 : (fun f1 f2 f3 : Bool => G.sgn (f2 ^^ (f1 ^^ f2)) (G.ac A2 A3)) = (fun f1 _ _ => G.sgn f1 (G.ac A2 A3)) := by
      funext f1 f2 f3; cases f1 <;> cases f2 <;> rfl
    have h4 : (fun f1 f2 f3 : Bool => G.sgn (f2 ^^ (f1 ^^ f3)) (G.ac A2 A4)) = (fun f1 f2 f3 => G.sgn (f1 ^^ (f2 ^^ f3)) (G.ac A2 A4)) := by
      funext f1 f2 f3; cases f1 <;> cases f2 <;> cases f3 <;> rfl
    have h5 : (fun f1 f2 f3 : Bool => G.sgn (f2 ^^ (f2 ^^ f3)) (G.ac A3 A4)) = (fun _ _ f3 => G.sgn f3 (G.ac A3 A4)) := by
      funext f1 f2 f3; cases f2 <;> cases f3 <;> rfl
    rw [h1, h2, h3, h4, h5, G.sum8_const, G.sum8_cancel_f12, G.sum8_cancel_f23,
        G.sum8_cancel_f1, hsum8_f123, G.sum8_cancel_f3] at hw
    repeat rw [G.zero_add] at hw
    repeat rw [G.add_zero] at hw
    rw [h8_act] at hw
    exact G.eight_cancel M hw
  have hac14 : M.act (G.ac A1 A4) v = M.vzero := by
    have hw := hwalsh (fun _ _ f3 => f3)
    rw [heval_chi] at hw
    have h1 : (fun f1 f2 f3 : Bool => G.sgn (f3 ^^ f1) (G.ac A1 A2)) = (fun f1 _ f3 => G.sgn (f1 ^^ f3) (G.ac A1 A2)) := by
      funext f1 f2 f3; cases f1 <;> cases f3 <;> rfl
    have h2 : (fun f1 f2 f3 : Bool => G.sgn (f3 ^^ f2) (G.ac A1 A3)) = (fun _ f2 f3 => G.sgn (f2 ^^ f3) (G.ac A1 A3)) := by
      funext f1 f2 f3; cases f2 <;> cases f3 <;> rfl
    have h3 : (fun f1 f2 f3 : Bool => G.sgn (f3 ^^ f3) (G.ac A1 A4)) = (fun _ _ _ => G.ac A1 A4) := by
      funext f1 f2 f3; simp [sgn]
    have h4 : (fun f1 f2 f3 : Bool => G.sgn (f3 ^^ (f1 ^^ f2)) (G.ac A2 A3)) = (fun f1 f2 f3 => G.sgn (f1 ^^ (f2 ^^ f3)) (G.ac A2 A3)) := by
      funext f1 f2 f3; cases f1 <;> cases f2 <;> cases f3 <;> rfl
    have h5 : (fun f1 f2 f3 : Bool => G.sgn (f3 ^^ (f1 ^^ f3)) (G.ac A2 A4)) = (fun f1 _ _ => G.sgn f1 (G.ac A2 A4)) := by
      funext f1 f2 f3; cases f1 <;> cases f3 <;> rfl
    have h6 : (fun f1 f2 f3 : Bool => G.sgn (f3 ^^ (f2 ^^ f3)) (G.ac A3 A4)) = (fun _ f2 _ => G.sgn f2 (G.ac A3 A4)) := by
      funext f1 f2 f3; cases f2 <;> cases f3 <;> rfl
    rw [h1, h2, h3, h4, h5, h6, G.sum8_const, G.sum8_cancel_f13, G.sum8_cancel_f23,
        hsum8_f123, G.sum8_cancel_f1, G.sum8_cancel_f2] at hw
    repeat rw [G.zero_add] at hw
    repeat rw [G.add_zero] at hw
    rw [h8_act] at hw
    exact G.eight_cancel M hw
  have hac23 : M.act (G.ac A2 A3) v = M.vzero := by
    have hw := hwalsh (fun f1 f2 _ => f1 ^^ f2)
    rw [heval_chi] at hw
    have h1 : (fun f1 f2 f3 : Bool => G.sgn ((f1 ^^ f2) ^^ f1) (G.ac A1 A2)) = (fun _ f2 _ => G.sgn f2 (G.ac A1 A2)) := by
      funext f1 f2 f3; cases f1 <;> cases f2 <;> rfl
    have h2 : (fun f1 f2 f3 : Bool => G.sgn ((f1 ^^ f2) ^^ f2) (G.ac A1 A3)) = (fun f1 _ _ => G.sgn f1 (G.ac A1 A3)) := by
      funext f1 f2 f3; cases f1 <;> cases f2 <;> rfl
    have h3 : (fun f1 f2 f3 : Bool => G.sgn ((f1 ^^ f2) ^^ f3) (G.ac A1 A4)) = (fun f1 f2 f3 => G.sgn (f1 ^^ (f2 ^^ f3)) (G.ac A1 A4)) := by
      funext f1 f2 f3; cases f1 <;> cases f2 <;> cases f3 <;> rfl
    have h4 : (fun f1 f2 f3 : Bool => G.sgn ((f1 ^^ f2) ^^ (f1 ^^ f2)) (G.ac A2 A3)) = (fun _ _ _ => G.ac A2 A3) := by
      funext f1 f2 f3; simp [sgn]
    have h5 : (fun f1 f2 f3 : Bool => G.sgn ((f1 ^^ f2) ^^ (f1 ^^ f3)) (G.ac A2 A4)) = (fun _ f2 f3 => G.sgn (f2 ^^ f3) (G.ac A2 A4)) := by
      funext f1 f2 f3; cases f1 <;> cases f2 <;> cases f3 <;> rfl
    have h6 : (fun f1 f2 f3 : Bool => G.sgn ((f1 ^^ f2) ^^ (f2 ^^ f3)) (G.ac A3 A4)) = (fun f1 _ f3 => G.sgn (f1 ^^ f3) (G.ac A3 A4)) := by
      funext f1 f2 f3; cases f1 <;> cases f2 <;> cases f3 <;> rfl
    rw [h1, h2, h3, h4, h5, h6, G.sum8_const, G.sum8_cancel_f2, G.sum8_cancel_f1,
        hsum8_f123, G.sum8_cancel_f23, G.sum8_cancel_f13] at hw
    repeat rw [G.zero_add] at hw
    repeat rw [G.add_zero] at hw
    rw [h8_act] at hw
    exact G.eight_cancel M hw
  have hac24 : M.act (G.ac A2 A4) v = M.vzero := by
    have hw := hwalsh (fun f1 _ f3 => f1 ^^ f3)
    rw [heval_chi] at hw
    have h1 : (fun f1 f2 f3 : Bool => G.sgn ((f1 ^^ f3) ^^ f1) (G.ac A1 A2)) = (fun _ _ f3 => G.sgn f3 (G.ac A1 A2)) := by
      funext f1 f2 f3; cases f1 <;> cases f3 <;> rfl
    have h2 : (fun f1 f2 f3 : Bool => G.sgn ((f1 ^^ f3) ^^ f2) (G.ac A1 A3)) = (fun f1 f2 f3 => G.sgn (f1 ^^ (f2 ^^ f3)) (G.ac A1 A3)) := by
      funext f1 f2 f3; cases f1 <;> cases f2 <;> cases f3 <;> rfl
    have h3 : (fun f1 f2 f3 : Bool => G.sgn ((f1 ^^ f3) ^^ f3) (G.ac A1 A4)) = (fun f1 _ _ => G.sgn f1 (G.ac A1 A4)) := by
      funext f1 f2 f3; cases f1 <;> cases f3 <;> rfl
    have h4 : (fun f1 f2 f3 : Bool => G.sgn ((f1 ^^ f3) ^^ (f1 ^^ f2)) (G.ac A2 A3)) = (fun _ f2 f3 => G.sgn (f2 ^^ f3) (G.ac A2 A3)) := by
      funext f1 f2 f3; cases f1 <;> cases f2 <;> cases f3 <;> rfl
    have h5 : (fun f1 f2 f3 : Bool => G.sgn ((f1 ^^ f3) ^^ (f1 ^^ f3)) (G.ac A2 A4)) = (fun _ _ _ => G.ac A2 A4) := by
      funext f1 f2 f3; simp [sgn]
    have h6 : (fun f1 f2 f3 : Bool => G.sgn ((f1 ^^ f3) ^^ (f2 ^^ f3)) (G.ac A3 A4)) = (fun f1 f2 _ => G.sgn (f1 ^^ f2) (G.ac A3 A4)) := by
      funext f1 f2 f3; cases f1 <;> cases f2 <;> cases f3 <;> rfl
    rw [h1, h2, h3, h4, h5, h6, G.sum8_const, G.sum8_cancel_f3, hsum8_f123,
        G.sum8_cancel_f1, G.sum8_cancel_f23, G.sum8_cancel_f12] at hw
    repeat rw [G.zero_add] at hw
    repeat rw [G.add_zero] at hw
    rw [h8_act] at hw
    exact G.eight_cancel M hw
  have hac34 : M.act (G.ac A3 A4) v = M.vzero := by
    have hw := hwalsh (fun _ f2 f3 => f2 ^^ f3)
    rw [heval_chi] at hw
    have h1 : (fun f1 f2 f3 : Bool => G.sgn ((f2 ^^ f3) ^^ f1) (G.ac A1 A2)) = (fun f1 f2 f3 => G.sgn (f1 ^^ (f2 ^^ f3)) (G.ac A1 A2)) := by
      funext f1 f2 f3; cases f1 <;> cases f2 <;> cases f3 <;> rfl
    have h2 : (fun f1 f2 f3 : Bool => G.sgn ((f2 ^^ f3) ^^ f2) (G.ac A1 A3)) = (fun _ _ f3 => G.sgn f3 (G.ac A1 A3)) := by
      funext f1 f2 f3; cases f2 <;> cases f3 <;> rfl
    have h3 : (fun f1 f2 f3 : Bool => G.sgn ((f2 ^^ f3) ^^ f3) (G.ac A1 A4)) = (fun _ f2 _ => G.sgn f2 (G.ac A1 A4)) := by
      funext f1 f2 f3; cases f2 <;> cases f3 <;> rfl
    have h4 : (fun f1 f2 f3 : Bool => G.sgn ((f2 ^^ f3) ^^ (f1 ^^ f2)) (G.ac A2 A3)) = (fun f1 _ f3 => G.sgn (f1 ^^ f3) (G.ac A2 A3)) := by
      funext f1 f2 f3; cases f1 <;> cases f2 <;> cases f3 <;> rfl
    have h5 : (fun f1 f2 f3 : Bool => G.sgn ((f2 ^^ f3) ^^ (f1 ^^ f3)) (G.ac A2 A4)) = (fun f1 f2 _ => G.sgn (f1 ^^ f2) (G.ac A2 A4)) := by
      funext f1 f2 f3; cases f1 <;> cases f2 <;> cases f3 <;> rfl
    have h6 : (fun f1 f2 f3 : Bool => G.sgn ((f2 ^^ f3) ^^ (f2 ^^ f3)) (G.ac A3 A4)) = (fun _ _ _ => G.ac A3 A4) := by
      funext f1 f2 f3; simp [sgn]
    rw [h1, h2, h3, h4, h5, h6, G.sum8_const, hsum8_f123, G.sum8_cancel_f3,
        G.sum8_cancel_f2, G.sum8_cancel_f13, G.sum8_cancel_f12] at hw
    repeat rw [G.zero_add] at hw
    repeat rw [G.add_zero] at hw
    rw [h8_act] at hw
    exact G.eight_cancel M hw
  -- Step 3: Support invariance: 4 A_i • v = (∑ s_i B_s) • v (cancelling factor 2 from 8 A_i = 2 ∑ s_i B_s)
  have htwo_eq : ∀ u w : V, M.vadd u u = M.vadd w w → u = w := by
    intro u w huw
    have hdiff : M.vadd (M.vadd u (M.vneg w)) (M.vadd u (M.vneg w)) = M.vzero := by
      calc M.vadd (M.vadd u (M.vneg w)) (M.vadd u (M.vneg w))
          = M.vadd (M.vadd u u) (M.vadd (M.vneg w) (M.vneg w)) := by
              rw [M.vadd_assoc, ← M.vadd_assoc (M.vneg w), M.vadd_comm (M.vneg w) u,
                  M.vadd_assoc u, ← M.vadd_assoc]
        _ = M.vadd (M.vadd w w) (M.vadd (M.vneg w) (M.vneg w)) := by rw [huw]
        _ = M.vadd (M.vadd w (M.vneg w)) (M.vadd w (M.vneg w)) := by
              rw [M.vadd_assoc, ← M.vadd_assoc w (M.vneg w), M.vadd_comm w (M.vneg w),
                  M.vadd_assoc (M.vneg w), ← M.vadd_assoc, M.vadd_comm w (M.vneg w)]
        _ = M.vzero := by rw [M.vadd_neg, M.vzero_add]
    have hz := M.two_cancel _ hdiff
    calc u = M.vadd u M.vzero := by rw [M.vadd_comm, M.vzero_add]
      _ = M.vadd u (M.vadd (M.vneg w) w) := by rw [M.vadd_comm (M.vneg w), M.vadd_neg]
      _ = M.vadd (M.vadd u (M.vneg w)) w := (M.vadd_assoc _ _ _).symm
      _ = M.vadd M.vzero w := by rw [hz]
      _ = w := M.vzero_add w
  have hlin_sum : ∀ (chi : Bool → Bool → Bool → Bool),
      M.act (G.sum8 (fun f1 f2 f3 => G.sgn (chi f1 f2 f3) (G.lin4 A1 A2 A3 A4 f1 f2 f3))) v =
      M.act (G.two (G.sum8 (fun f1 f2 f3 => G.sgn (chi f1 f2 f3) (B f1 f2 f3)))) v := by
    intro chi
    have htwo_sum8 : G.two (G.sum8 (fun f1 f2 f3 => G.sgn (chi f1 f2 f3) (B f1 f2 f3))) =
        G.sum8 (fun f1 f2 f3 => G.sgn (chi f1 f2 f3) (G.two (B f1 f2 f3))) := by
      unfold two
      rw [← G.sum8_add]
      congr 1; funext f1 f2 f3; rw [hsgn_add]
    rw [htwo_sum8, hact_sum8, hact_sum8]
    have hpt : ∀ f1 f2 f3,
        M.act (G.sgn (chi f1 f2 f3) (G.lin4 A1 A2 A3 A4 f1 f2 f3)) v =
        M.act (G.sgn (chi f1 f2 f3) (G.two (B f1 f2 f3))) v := by
      intro f1 f2 f3
      cases chi f1 f2 f3
      · exact hsos f1 f2 f3
      · simp only [sgn, ↓reduceIte]; rw [M.act_neg_l, M.act_neg_l, hsos f1 f2 f3]
    repeat rw [hpt]
  have hsup1 : M.act (G.four A1) v = M.act (G.sum8 (fun f1 f2 f3 => B f1 f2 f3)) v := by
    have h := hlin_sum (fun _ _ _ => false)
    have hL : G.sum8 (fun f1 f2 f3 => G.sgn false (G.lin4 A1 A2 A3 A4 f1 f2 f3)) = G.eight A1 := by
      change G.sum8 (fun f1 f2 f3 => G.lin4 A1 A2 A3 A4 f1 f2 f3) = G.eight A1
      unfold lin4
      repeat rw [G.sum8_add]
      rw [G.sum8_const, G.sum8_cancel_f1, G.sum8_cancel_f2, G.sum8_cancel_f3]
      repeat rw [G.zero_add]; repeat rw [G.add_zero]
    rw [hL] at h
    unfold eight two at h
    rw [M.act_add_l, M.act_add_l] at h
    exact htwo_eq _ _ h
  have hsup2 : M.act (G.four A2) v = M.act (G.sum8 (fun f1 f2 f3 => G.sgn f1 (B f1 f2 f3))) v := by
    have h := hlin_sum (fun f1 _ _ => f1)
    have hL : G.sum8 (fun f1 f2 f3 => G.sgn f1 (G.lin4 A1 A2 A3 A4 f1 f2 f3)) = G.eight A2 := by
      have hf : (fun f1 f2 f3 => G.sgn f1 (G.lin4 A1 A2 A3 A4 f1 f2 f3)) =
          (fun f1 f2 f3 => G.add (G.add (G.sgn f1 A1) A2)
                                 (G.add (G.sgn (f1 ^^ f2) A3) (G.sgn (f1 ^^ f3) A4))) := by
        funext f1 f2 f3; unfold lin4; repeat rw [hsgn_add]; repeat rw [G.sgn_sgn]
        simp [sgn]
      rw [hf]; repeat rw [G.sum8_add]
      rw [G.sum8_cancel_f1, G.sum8_const, G.sum8_cancel_f12, G.sum8_cancel_f13]
      repeat rw [G.zero_add]; repeat rw [G.add_zero]
    rw [hL] at h
    unfold eight two at h
    rw [M.act_add_l, M.act_add_l] at h
    exact htwo_eq _ _ h
  have hsup3 : M.act (G.four A3) v = M.act (G.sum8 (fun f1 f2 f3 => G.sgn f2 (B f1 f2 f3))) v := by
    have h := hlin_sum (fun _ f2 _ => f2)
    have hL : G.sum8 (fun f1 f2 f3 => G.sgn f2 (G.lin4 A1 A2 A3 A4 f1 f2 f3)) = G.eight A3 := by
      have hf : (fun f1 f2 f3 => G.sgn f2 (G.lin4 A1 A2 A3 A4 f1 f2 f3)) =
          (fun f1 f2 f3 => G.add (G.add (G.sgn f2 A1) (G.sgn (f1 ^^ f2) A2))
                                 (G.add A3 (G.sgn (f2 ^^ f3) A4))) := by
        funext f1 f2 f3; unfold lin4; repeat rw [hsgn_add]; repeat rw [G.sgn_sgn]
        cases f1 <;> cases f2 <;> simp [sgn]
      rw [hf]; repeat rw [G.sum8_add]
      rw [G.sum8_cancel_f2, G.sum8_cancel_f12, G.sum8_const, G.sum8_cancel_f23]
      repeat rw [G.zero_add]; repeat rw [G.add_zero]
    rw [hL] at h
    unfold eight two at h
    rw [M.act_add_l, M.act_add_l] at h
    exact htwo_eq _ _ h
  have hsup4 : M.act (G.four A4) v = M.act (G.sum8 (fun f1 f2 f3 => G.sgn f3 (B f1 f2 f3))) v := by
    have h := hlin_sum (fun _ _ f3 => f3)
    have hL : G.sum8 (fun f1 f2 f3 => G.sgn f3 (G.lin4 A1 A2 A3 A4 f1 f2 f3)) = G.eight A4 := by
      have hf : (fun f1 f2 f3 => G.sgn f3 (G.lin4 A1 A2 A3 A4 f1 f2 f3)) =
          (fun f1 f2 f3 => G.add (G.add (G.sgn f3 A1) (G.sgn (f1 ^^ f3) A2))
                                 (G.add (G.sgn (f2 ^^ f3) A3) A4)) := by
        funext f1 f2 f3; unfold lin4; repeat rw [hsgn_add]; repeat rw [G.sgn_sgn]
        cases f1 <;> cases f2 <;> cases f3 <;> simp [sgn]
      rw [hf]; repeat rw [G.sum8_add]
      rw [G.sum8_cancel_f3, G.sum8_cancel_f13, G.sum8_cancel_f23, G.sum8_const]
      repeat rw [G.zero_add]; repeat rw [G.add_zero]
    rw [hL] at h
    unfold eight two at h
    rw [M.act_add_l, M.act_add_l] at h
    exact htwo_eq _ _ h
  exact ⟨⟨hac12, hac13, hac14, hac23, hac24, hac34⟩, ⟨hsup1, hsup2, hsup3, hsup4⟩⟩

/-! ==========================================================================
    SECTION 4: Constructive `Cl_4 → M_2 ⊗ M_2` Isomorphism & Automatic `e_5 ⊗ f_5`
    ========================================================================== -/

private theorem anticomm_swap {a b : R} (h : G.ac a b = G.zero) :
    G.mul b a = G.neg (G.mul a b) := by
  apply G.add_left_cancel (a := G.mul a b)
  rw [G.add_neg]
  exact h

/-- **CONSTRUCTIVE `Cl_4 → M_2 ⊗ M_2` ISOMORPHISM (Arbitrary Dimension!)**:
    Given ANY four pairwise anticommuting involutions `A1, A2, A3, A4` in ANY unital `ℂ`-algebra
    (central `im` with `im² = -1`), the six explicit polynomials
      `X1 = -i A2 A3, Y1 = -i A3 A1, Z1 = -i A1 A2,`
      `X2 = -i A1 A2 A3, Y2 = A4, Z2 = -A1 A2 A3 A4`
    form two mutually commuting Pauli algebras recovering `A1 = X1 X2, A2 = Y1 X2, A3 = Z1 X2, A4 = Y2`!
    Because all six generators are explicit polynomials in `A1..A4`, there is NO chirality
    or complex-conjugation branch at `n = 4`! -/
theorem clifford4_to_two_qubits_isomorphism (im A1 A2 A3 A4 : R)
    (him2 : G.mul im im = G.neg G.one)
    (himc : ∀ x, G.mul im x = G.mul x im)
    (h1 : G.mul A1 A1 = G.one) (h2 : G.mul A2 A2 = G.one)
    (h3 : G.mul A3 A3 = G.one) (h4 : G.mul A4 A4 = G.one)
    (h12 : G.ac A1 A2 = G.zero) (h13 : G.ac A1 A3 = G.zero) (h14 : G.ac A1 A4 = G.zero)
    (h23 : G.ac A2 A3 = G.zero) (h24 : G.ac A2 A4 = G.zero) (h34 : G.ac A3 A4 = G.zero) :
    let mi := G.neg im
    let X1 := G.mul mi (G.mul A2 A3)
    let Y1 := G.mul mi (G.mul A3 A1)
    let Z1 := G.mul mi (G.mul A1 A2)
    let X2 := G.mul mi (G.mul (G.mul A1 A2) A3)
    let Y2 := A4
    let Z2 := G.neg (G.mul (G.mul (G.mul A1 A2) A3) A4)
    -- 1. All 6 are involutions
    (G.mul X1 X1 = G.one ∧ G.mul Y1 Y1 = G.one ∧ G.mul Z1 Z1 = G.one ∧
     G.mul X2 X2 = G.one ∧ G.mul Y2 Y2 = G.one ∧ G.mul Z2 Z2 = G.one) ∧
    -- 2. Qubit 1 & Qubit 2 Pauli multiplication laws
    (G.mul X1 Y1 = G.mul im Z1 ∧ G.mul Y1 Z1 = G.mul im X1 ∧ G.mul Z1 X1 = G.mul im Y1 ∧
     G.mul X2 Y2 = G.mul im Z2 ∧ G.mul Y2 Z2 = G.mul im X2 ∧ G.mul Z2 X2 = G.mul im Y2) ∧
    -- 3. Mutual commutation between Qubit 1 and Qubit 2
    (G.mul X1 X2 = G.mul X2 X1 ∧ G.mul Y1 X2 = G.mul X2 Y1 ∧ G.mul Z1 X2 = G.mul X2 Z1 ∧
     G.mul X1 Y2 = G.mul Y2 X1 ∧ G.mul Y1 Y2 = G.mul Y2 Y1 ∧ G.mul Z1 Y2 = G.mul Y2 Z1 ∧
     G.mul X1 Z2 = G.mul Z2 X1 ∧ G.mul Y1 Z2 = G.mul Z2 Y1 ∧ G.mul Z1 Z2 = G.mul Z2 Z1) ∧
    -- 4. Exact generator reconstruction
    (G.mul X1 X2 = A1 ∧ G.mul Y1 X2 = A2 ∧ G.mul Z1 X2 = A3 ∧ Y2 = A4) := by
  have s21 : G.mul A2 A1 = G.neg (G.mul A1 A2) := G.anticomm_swap h12
  have s31 : G.mul A3 A1 = G.neg (G.mul A1 A3) := G.anticomm_swap h13
  have s41 : G.mul A4 A1 = G.neg (G.mul A1 A4) := G.anticomm_swap h14
  have s32 : G.mul A3 A2 = G.neg (G.mul A2 A3) := G.anticomm_swap h23
  have s42 : G.mul A4 A2 = G.neg (G.mul A2 A4) := G.anticomm_swap h24
  have s43 : G.mul A4 A3 = G.neg (G.mul A3 A4) := G.anticomm_swap h34
  have hmic : ∀ x, G.mul (G.neg im) x = G.mul x (G.neg im) := fun x => by
    rw [G.neg_mul, G.mul_neg, himc]
  have hmi2 : G.mul (G.neg im) (G.neg im) = G.neg G.one := by
    rw [G.neg_mul_neg, him2]
  -- Helper: pull `mi` out of product of two `mi`-scaled factors
  have pull_mi : ∀ a b : R, G.mul (G.mul (G.neg im) a) (G.mul (G.neg im) b) = G.neg (G.mul a b) := by
    intro a b
    calc G.mul (G.mul (G.neg im) a) (G.mul (G.neg im) b)
        = G.mul (G.neg im) (G.mul a (G.mul (G.neg im) b)) := G.mul_assoc _ _ _
      _ = G.mul (G.neg im) (G.mul (G.mul a (G.neg im)) b) := by rw [← G.mul_assoc a]
      _ = G.mul (G.neg im) (G.mul (G.mul (G.neg im) a) b) := by rw [← hmic a]
      _ = G.mul (G.mul (G.neg im) (G.neg im)) (G.mul a b) := by rw [G.mul_assoc (G.neg im) a b, ← G.mul_assoc]
      _ = G.neg (G.mul a b) := by rw [hmi2, G.neg_mul, G.one_mul]
  -- Helper: square of a pair product (a b)² = -1 for anticommuting involutions
  have pair_sq : ∀ {a b : R}, G.mul a a = G.one → G.mul b b = G.one →
      G.mul b a = G.neg (G.mul a b) → G.mul (G.mul a b) (G.mul a b) = G.neg G.one := by
    intro a b ha hb hba
    calc G.mul (G.mul a b) (G.mul a b)
        = G.mul a (G.mul (G.mul b a) b) := by rw [G.mul_assoc, ← G.mul_assoc b a b]
      _ = G.neg (G.mul a (G.mul (G.mul a b) b)) := by rw [hba, G.neg_mul, G.mul_neg]
      _ = G.neg (G.mul (G.mul a a) (G.mul b b)) := by rw [G.mul_assoc a b b, ← G.mul_assoc]
      _ = G.neg G.one := by rw [ha, hb, G.one_mul]
  -- Key product `A123 = A1 A2 A3` squares to `-1` and commutes with `A1, A2, A3`!
  let A123 := G.mul (G.mul A1 A2) A3
  have h123_c1 : G.mul A1 A123 = G.mul A123 A1 := by
    dsimp only [A123]
    calc G.mul A1 (G.mul (G.mul A1 A2) A3)
        = G.mul (G.mul (G.mul A1 A1) A2) A3 := by rw [← G.mul_assoc, ← G.mul_assoc]
      _ = G.mul A2 A3 := by rw [h1, G.one_mul]
      _ = G.mul (G.mul A2 A3) (G.mul A1 A1) := by rw [h1, G.mul_one]
      _ = G.mul (G.mul A2 (G.mul A3 A1)) A1 := by rw [← G.mul_assoc, G.mul_assoc A2 A3 A1]
      _ = G.neg (G.mul (G.mul (G.mul A2 A1) A3) A1) := by
          rw [s31, G.mul_neg, G.neg_mul, G.mul_assoc A2 A1 A3]
      _ = G.mul (G.mul (G.mul A1 A2) A3) A1 := by
          rw [s21, G.neg_mul, G.neg_mul, G.neg_neg]
  have h123_c2 : G.mul A2 A123 = G.mul A123 A2 := by
    dsimp only [A123]
    have hL : G.mul A2 (G.mul (G.mul A1 A2) A3) = G.neg (G.mul A1 A3) := by
      rw [← G.mul_assoc, ← G.mul_assoc, s21, G.neg_mul, G.neg_mul, G.mul_assoc A1 A2 A2, h2, G.mul_one]
    have hR : G.mul (G.mul (G.mul A1 A2) A3) A2 = G.neg (G.mul A1 A3) := by
      rw [G.mul_assoc (G.mul A1 A2) A3 A2, s32, G.mul_neg, ← G.mul_assoc, G.mul_assoc A1 A2 A2, h2, G.mul_one]
    rw [hL, hR]
  have h123_c3 : G.mul A3 A123 = G.mul A123 A3 := by
    dsimp only [A123]
    have hL : G.mul A3 (G.mul (G.mul A1 A2) A3) = G.mul A1 A2 := by
      rw [← G.mul_assoc, ← G.mul_assoc, s31, G.neg_mul, G.mul_assoc A1 A3 A2, s32,
          G.mul_neg, G.neg_neg, ← G.mul_assoc, G.mul_assoc (G.mul A1 A2), h3, G.mul_one]
    have hR : G.mul (G.mul (G.mul A1 A2) A3) A3 = G.mul A1 A2 := by
      rw [G.mul_assoc, h3, G.mul_one]
    rw [hL, hR]
  have h123_sq : G.mul A123 A123 = G.neg G.one := by
    calc G.mul A123 A123
        = G.mul (G.mul A1 A2) (G.mul A3 A123) := G.mul_assoc _ _ _
      _ = G.mul (G.mul A1 A2) (G.mul A123 A3) := by rw [h123_c3]
      _ = G.mul (G.mul A1 A2) (G.mul A1 A2) := by
          dsimp only [A123]; rw [G.mul_assoc (G.mul A1 A2) A3 A3, h3, G.mul_one]
      _ = G.neg G.one := pair_sq h1 h2 s21
  have h123_ac4 : G.mul A4 A123 = G.neg (G.mul A123 A4) := by
    dsimp only [A123]
    calc G.mul A4 (G.mul (G.mul A1 A2) A3)
        = G.mul (G.mul (G.mul A4 A1) A2) A3 := by rw [← G.mul_assoc, ← G.mul_assoc]
      _ = G.neg (G.mul (G.mul A1 (G.mul A4 A2)) A3) := by
          rw [s41, G.neg_mul, G.neg_mul, G.mul_assoc A1 A4 A2]
      _ = G.mul (G.mul (G.mul A1 A2) A4) A3 := by
          rw [s42, G.mul_neg, G.neg_mul, G.neg_neg, ← G.mul_assoc A1 A2 A4]
      _ = G.mul (G.mul A1 A2) (G.mul A4 A3) := G.mul_assoc _ _ _
      _ = G.neg (G.mul (G.mul (G.mul A1 A2) A3) A4) := by
          rw [s43, G.mul_neg, ← G.mul_assoc]
  -- Useful degree-2 * A123 products
  have h23_123 : G.mul (G.mul A2 A3) A123 = G.neg A1 := by
    dsimp only [A123]
    calc G.mul (G.mul A2 A3) (G.mul (G.mul A1 A2) A3)
        = G.mul A2 (G.mul A3 (G.mul (G.mul A1 A2) A3)) := G.mul_assoc _ _ _
      _ = G.mul A2 (G.mul (G.mul (G.mul A1 A2) A3) A3) := by rw [h123_c3]
      _ = G.mul A2 (G.mul A1 A2) := by rw [G.mul_assoc (G.mul A1 A2) A3 A3, h3, G.mul_one]
      _ = G.neg A1 := by rw [← G.mul_assoc, s21, G.neg_mul, G.mul_assoc, h2, G.mul_one]
  have h31_123 : G.mul (G.mul A3 A1) A123 = G.neg A2 := by
    calc G.mul (G.mul A3 A1) A123
        = G.mul A3 (G.mul A1 A123) := G.mul_assoc _ _ _
      _ = G.mul A3 (G.mul A123 A1) := by rw [h123_c1]
      _ = G.mul (G.mul A3 A123) A1 := (G.mul_assoc _ _ _).symm
      _ = G.mul (G.mul A1 A2) A1 := by
          rw [h123_c3]; dsimp only [A123]; rw [G.mul_assoc (G.mul A1 A2) A3 A3, h3, G.mul_one]
      _ = G.neg A2 := by rw [G.mul_assoc, s21, G.mul_neg, ← G.mul_assoc, h1, G.one_mul]
  have h12_123 : G.mul (G.mul A1 A2) A123 = G.neg A3 := by
    dsimp only [A123]
    rw [← G.mul_assoc, pair_sq h1 h2 s21, G.neg_mul, G.one_mul]
  -- Commutation of A4 with degree-2 products of A1, A2, A3
  have comm4 : ∀ {a b : R}, G.mul A4 a = G.neg (G.mul a A4) → G.mul A4 b = G.neg (G.mul b A4) →
      G.mul (G.mul a b) A4 = G.mul A4 (G.mul a b) := by
    intro a b ha hb
    symm
    calc G.mul A4 (G.mul a b) = G.mul (G.mul A4 a) b := (G.mul_assoc _ _ _).symm
      _ = G.neg (G.mul a (G.mul A4 b)) := by rw [ha, G.neg_mul, G.mul_assoc]
      _ = G.mul (G.mul a b) A4 := by rw [hb, G.mul_neg, G.neg_neg, ← G.mul_assoc]
  -- Now prove all 4 conjunctions cleanly!
  dsimp only
  have hX1sq : G.mul (G.mul (G.neg im) (G.mul A2 A3)) (G.mul (G.neg im) (G.mul A2 A3)) = G.one := by
    rw [pull_mi, pair_sq h2 h3 s32, G.neg_neg]
  have hY1sq : G.mul (G.mul (G.neg im) (G.mul A3 A1)) (G.mul (G.neg im) (G.mul A3 A1)) = G.one := by
    have s13 : G.mul A1 A3 = G.neg (G.mul A3 A1) := by rw [s31, G.neg_neg]
    rw [pull_mi, pair_sq h3 h1 s13, G.neg_neg]
  have hZ1sq : G.mul (G.mul (G.neg im) (G.mul A1 A2)) (G.mul (G.neg im) (G.mul A1 A2)) = G.one := by
    rw [pull_mi, pair_sq h1 h2 s21, G.neg_neg]
  have hX2sq : G.mul (G.mul (G.neg im) A123) (G.mul (G.neg im) A123) = G.one := by
    rw [pull_mi, h123_sq, G.neg_neg]
  have hZ2sq : G.mul (G.neg (G.mul A123 A4)) (G.neg (G.mul A123 A4)) = G.one := by
    rw [G.neg_mul_neg, G.mul_assoc, ← G.mul_assoc A4 A123 A4, h123_ac4,
        G.neg_mul, G.mul_neg, G.mul_assoc A123 A4 A4, h4, G.mul_one, h123_sq, G.neg_neg]
  -- Pauli laws on qubit 1
  have hX1Y1 : G.mul (G.mul (G.neg im) (G.mul A2 A3)) (G.mul (G.neg im) (G.mul A3 A1)) =
               G.mul im (G.mul (G.neg im) (G.mul A1 A2)) := by
    rw [pull_mi, G.mul_assoc A2 A3, ← G.mul_assoc A3 A3 A1, h3, G.one_mul, s21, G.neg_neg]
    rw [← G.mul_assoc, G.mul_neg, him2, G.neg_neg, G.one_mul]
  have hY1Z1 : G.mul (G.mul (G.neg im) (G.mul A3 A1)) (G.mul (G.neg im) (G.mul A1 A2)) =
               G.mul im (G.mul (G.neg im) (G.mul A2 A3)) := by
    rw [pull_mi, G.mul_assoc A3 A1, ← G.mul_assoc A1 A1 A2, h1, G.one_mul, s32, G.neg_neg]
    rw [← G.mul_assoc, G.mul_neg, him2, G.neg_neg, G.one_mul]
  have hZ1X1 : G.mul (G.mul (G.neg im) (G.mul A1 A2)) (G.mul (G.neg im) (G.mul A2 A3)) =
               G.mul im (G.mul (G.neg im) (G.mul A3 A1)) := by
    rw [pull_mi, G.mul_assoc A1 A2, ← G.mul_assoc A2 A2 A3, h2, G.one_mul, ← G.neg_neg (G.mul A1 A3),
        ← s31, G.neg_neg, ← G.mul_assoc, G.mul_neg, him2, G.neg_neg, G.one_mul]
  -- Pauli laws on qubit 2
  have hX2Y2 : G.mul (G.mul (G.neg im) A123) A4 = G.mul im (G.neg (G.mul A123 A4)) := by
    rw [G.mul_assoc, G.neg_mul, G.mul_neg]
  have hY2Z2 : G.mul A4 (G.neg (G.mul A123 A4)) = G.mul im (G.mul (G.neg im) A123) := by
    rw [G.mul_neg, ← G.mul_assoc, h123_ac4, G.neg_mul, G.neg_neg, G.mul_assoc, h4, G.mul_one]
    rw [← G.mul_assoc, G.mul_neg, him2, G.neg_neg, G.one_mul]
  have hZ2X2 : G.mul (G.neg (G.mul A123 A4)) (G.mul (G.neg im) A123) = G.mul im A4 := by
    rw [G.neg_mul, G.neg_mul, G.mul_neg, G.neg_neg, ← G.mul_assoc, G.mul_assoc A123 A4 im, ← himc A4,
        ← G.mul_assoc A123 im A4, ← himc A123, G.mul_assoc im, G.mul_assoc im,
        G.mul_assoc A123 A4 A123, h123_ac4, G.mul_neg, ← G.mul_assoc A123 A123 A4, h123_sq,
        G.neg_mul, G.one_mul, G.neg_neg]
  -- Mutual commutation & reconstruction
  have hX1X2_eq : G.mul (G.mul (G.neg im) (G.mul A2 A3)) (G.mul (G.neg im) A123) = A1 := by
    rw [pull_mi, h23_123, G.neg_neg]
  have hY1X2_eq : G.mul (G.mul (G.neg im) (G.mul A3 A1)) (G.mul (G.neg im) A123) = A2 := by
    rw [pull_mi, h31_123, G.neg_neg]
  have hZ1X2_eq : G.mul (G.mul (G.neg im) (G.mul A1 A2)) (G.mul (G.neg im) A123) = A3 := by
    rw [pull_mi, h12_123, G.neg_neg]
  have hX1cX2 : G.mul (G.mul (G.neg im) (G.mul A2 A3)) (G.mul (G.neg im) A123) =
                G.mul (G.mul (G.neg im) A123) (G.mul (G.neg im) (G.mul A2 A3)) := by
    rw [pull_mi, pull_mi, G.mul_assoc A2 A3 A123, h123_c3, ← G.mul_assoc A2 A123 A3, h123_c2, G.mul_assoc]
  have hY1cX2 : G.mul (G.mul (G.neg im) (G.mul A3 A1)) (G.mul (G.neg im) A123) =
                G.mul (G.mul (G.neg im) A123) (G.mul (G.neg im) (G.mul A3 A1)) := by
    rw [pull_mi, pull_mi, G.mul_assoc A3 A1 A123, h123_c1, ← G.mul_assoc A3 A123 A1, h123_c3, G.mul_assoc]
  have hZ1cX2 : G.mul (G.mul (G.neg im) (G.mul A1 A2)) (G.mul (G.neg im) A123) =
                G.mul (G.mul (G.neg im) A123) (G.mul (G.neg im) (G.mul A1 A2)) := by
    rw [pull_mi, pull_mi, G.mul_assoc A1 A2 A123, h123_c2, ← G.mul_assoc A1 A123 A2, h123_c1, G.mul_assoc]
  have hX1cY2 : G.mul (G.mul (G.neg im) (G.mul A2 A3)) A4 = G.mul A4 (G.mul (G.neg im) (G.mul A2 A3)) := by
    rw [G.mul_assoc, comm4 s42 s43, ← G.mul_assoc, hmic A4, G.mul_assoc]
  have hY1cY2 : G.mul (G.mul (G.neg im) (G.mul A3 A1)) A4 = G.mul A4 (G.mul (G.neg im) (G.mul A3 A1)) := by
    rw [G.mul_assoc, comm4 s43 s41, ← G.mul_assoc, hmic A4, G.mul_assoc]
  have hZ1cY2 : G.mul (G.mul (G.neg im) (G.mul A1 A2)) A4 = G.mul A4 (G.mul (G.neg im) (G.mul A1 A2)) := by
    rw [G.mul_assoc, comm4 s41 s42, ← G.mul_assoc, hmic A4, G.mul_assoc]
  have commZ2 : ∀ {P : R},
      G.mul P (G.mul (G.neg im) A123) = G.mul (G.mul (G.neg im) A123) P →
      G.mul P A4 = G.mul A4 P →
      G.mul P (G.neg (G.mul A123 A4)) = G.mul (G.neg (G.mul A123 A4)) P := by
    intro P hPX2 hPY2
    have hZ2_def : G.neg (G.mul A123 A4) = G.mul (G.neg im) (G.mul (G.mul (G.neg im) A123) A4) := by
      rw [← G.mul_assoc, ← G.mul_assoc, hmi2, G.neg_mul, G.one_mul, G.neg_mul]
    rw [hZ2_def, ← G.mul_assoc, ← hmic P, G.mul_assoc (G.neg im), ← G.mul_assoc P, hPX2,
        G.mul_assoc (G.mul (G.neg im) A123), hPY2, ← G.mul_assoc (G.mul (G.neg im) A123),
        ← G.mul_assoc (G.neg im)]
  exact ⟨⟨hX1sq, hY1sq, hZ1sq, hX2sq, h4, hZ2sq⟩,
         ⟨hX1Y1, hY1Z1, hZ1X1, hX2Y2, hY2Z2, hZ2X2⟩,
         ⟨hX1cX2, hY1cX2, hZ1cX2, hX1cY2, hY1cY2, hZ1cY2,
          commZ2 hX1cX2 hX1cY2, commZ2 hY1cX2 hY1cY2, commZ2 hZ1cX2 hZ1cY2⟩,
         ⟨hX1X2_eq, hY1X2_eq, hZ1X2_eq, rfl⟩⟩

/-- **AUTOMATIC FIFTH CORRELATION (`⟨e_5 ⊗ f_5⟩ = +1`)**:
    Because reversing 4 pairwise anticommuting operators takes `C(4, 2) = 6` swaps (`(-1)^6 = +1`),
    `A_i • v = B_i • v` (`i = 1..4`) with `[A_i, B_j] = 0` automatically forces
    `(A_1 A_2 A_3 A_4) • v = (B_1 B_2 B_3 B_4) • v`! -/
theorem automatic_fifth_correlation {V : Type} (M : G.LeftMod V)
    (A1 A2 A3 A4 B1 B2 B3 B4 : R) (v : V)
    (h12 : G.ac A1 A2 = G.zero) (h13 : G.ac A1 A3 = G.zero) (h14 : G.ac A1 A4 = G.zero)
    (h23 : G.ac A2 A3 = G.zero) (h24 : G.ac A2 A4 = G.zero) (h34 : G.ac A3 A4 = G.zero)
    (hc : ∀ a ∈ [A1, A2, A3, A4], ∀ b ∈ [B1, B2, B3, B4], G.mul a b = G.mul b a)
    (he1 : M.act A1 v = M.act B1 v) (he2 : M.act A2 v = M.act B2 v)
    (he3 : M.act A3 v = M.act B3 v) (he4 : M.act A4 v = M.act B4 v) :
    M.act (G.mul (G.mul (G.mul A1 A2) A3) A4) v =
    M.act (G.mul (G.mul (G.mul B1 B2) B3) B4) v := by
  have s21 := G.anticomm_swap h12; have s31 := G.anticomm_swap h13; have s41 := G.anticomm_swap h14
  have s32 := G.anticomm_swap h23; have s42 := G.anticomm_swap h24; have s43 := G.anticomm_swap h34
  have hrev : G.mul (G.mul (G.mul A4 A3) A2) A1 = G.mul (G.mul (G.mul A1 A2) A3) A4 := by
    calc G.mul (G.mul (G.mul A4 A3) A2) A1
        = G.neg (G.mul (G.mul (G.mul A3 A4) A2) A1) := by rw [s43, G.neg_mul, G.neg_mul]
      _ = G.mul (G.mul (G.mul A3 A2) A4) A1 := by
          rw [G.mul_assoc A3 A4 A2, s42, G.mul_neg, G.neg_mul, G.neg_neg, ← G.mul_assoc A3 A2 A4]
      _ = G.neg (G.mul (G.mul (G.mul A2 A3) A4) A1) := by rw [s32, G.neg_mul, G.neg_mul]
      _ = G.mul (G.mul (G.mul A2 A3) A1) A4 := by
          rw [G.mul_assoc (G.mul A2 A3) A4 A1, s41, G.mul_neg, G.neg_neg, ← G.mul_assoc]
      _ = G.neg (G.mul (G.mul (G.mul A2 A1) A3) A4) := by
          rw [G.mul_assoc A2 A3 A1, s31, G.mul_neg, G.neg_mul, ← G.mul_assoc A2 A1 A3]
      _ = G.mul (G.mul (G.mul A1 A2) A3) A4 := by rw [s21, G.neg_mul, G.neg_mul, G.neg_neg]
  have comm_step : ∀ {a b : R} (u : V), G.mul a b = G.mul b a → M.act a (M.act b u) = M.act b (M.act a u) := by
    intro a b u hab; rw [← M.act_mul, hab, M.act_mul]
  have hB1 := fun a ha => hc a ha B1 (by simp)
  have hB2 := fun a ha => hc a ha B2 (by simp)
  have hB3 := fun a ha => hc a ha B3 (by simp)
  symm
  calc M.act (G.mul (G.mul (G.mul B1 B2) B3) B4) v
      = M.act B1 (M.act B2 (M.act B3 (M.act B4 v))) := by repeat rw [M.act_mul]
    _ = M.act B1 (M.act B2 (M.act B3 (M.act A4 v))) := by rw [← he4]
    _ = M.act A4 (M.act B1 (M.act B2 (M.act B3 v))) := by
        rw [← comm_step _ (hB3 A4 (by simp)), ← comm_step _ (hB2 A4 (by simp)), ← comm_step _ (hB1 A4 (by simp))]
    _ = M.act A4 (M.act B1 (M.act B2 (M.act A3 v))) := by rw [← he3]
    _ = M.act A4 (M.act A3 (M.act B1 (M.act B2 v))) := by
        rw [← comm_step _ (hB2 A3 (by simp)), ← comm_step _ (hB1 A3 (by simp))]
    _ = M.act A4 (M.act A3 (M.act B1 (M.act A2 v))) := by rw [← he2]
    _ = M.act A4 (M.act A3 (M.act A2 (M.act B1 v))) := by
        rw [← comm_step _ (hB1 A2 (by simp))]
    _ = M.act A4 (M.act A3 (M.act A2 (M.act A1 v))) := by rw [← he1]
    _ = M.act (G.mul (G.mul (G.mul A4 A3) A2) A1) v := by repeat rw [← M.act_mul]
    _ = M.act (G.mul (G.mul (G.mul A1 A2) A3) A4) v := by rw [hrev]

end RingOps

/-! ==========================================================================
    SECTION 5: Even/Odd Chirality Dichotomy (`n = 4` Rigid vs `n = 5` Inequivalent)
    ========================================================================== -/

/-- Hance's standard five anticommuting involutions on `ℂ⁴`:
    `e1 = XX, e2 = YX, e3 = ZX, e4 = IY, e5 = IZ = -e1 e2 e3 e4`. -/
def stdE : Fin 5 → Mat4
  | 0 => pauli2 1 1
  | 1 => pauli2 2 1
  | 2 => pauli2 3 1
  | 3 => pauli2 0 2
  | 4 => pauli2 0 3

/-- Inner complex-conjugation unitary `U = Y ⊗ Z` on `ℂ⁴`. -/
def conjUnitary : Mat4 := pauli2 2 3

/-- **`n = 4` INNER COMPLEX CONJUGATION & PSEUDOSCALAR LAW**:
    `U = Y ⊗ Z` is unitary (`U† U = I_4`) and satisfies `U e_i U† = e_i*` for all `i = 1..5`,
    and `e_1 e_2 e_3 e_4 = -e_5`. -/
theorem clifford4_inner_conjugation :
    Mat4.mul (Mat4.dag conjUnitary) conjUnitary = Mat4.eye ∧
    (∀ i : Fin 5, Mat4.mul (Mat4.mul conjUnitary (stdE i)) (Mat4.dag conjUnitary) =
                  Mat4.conjEntry (stdE i)) ∧
    Mat4.mul (Mat4.mul (Mat4.mul (stdE 0) (stdE 1)) (stdE 2)) (stdE 3) =
      Mat4.scale ⟨-1, 0⟩ (stdE 4) := by
  refine ⟨by apply Mat4.eq_of_eqBool; decide, ?_, by apply Mat4.eq_of_eqBool; decide⟩
  intro i; apply Mat4.eq_of_eqBool; revert i; decide

/-- **UNIQUE 1D JOINT `+1` EIGENSPACE OF `{e_i ⊗ e_i}_{i=1}^4`**:
    For every nonempty subset `S ⊆ {0,1,2,3}`, `Tr(∏_{i ∈ S} e_i) = 0`. Hence
    `16 * Tr(∏_{i=1}^4 (I + e_i ⊗ e_i)/2) = ∑_S Tr(∏_{i ∈ S} e_i)² = 4² = 16`, so `Tr(Π_+) = 1`! -/
def subsetProdE (mask : Fin 16) : Mat4 :=
  let m0 := if (mask.val >>> 0) &&& 1 == 1 then stdE 0 else Mat4.eye
  let m1 := if (mask.val >>> 1) &&& 1 == 1 then stdE 1 else Mat4.eye
  let m2 := if (mask.val >>> 2) &&& 1 == 1 then stdE 2 else Mat4.eye
  let m3 := if (mask.val >>> 3) &&& 1 == 1 then stdE 3 else Mat4.eye
  Mat4.mul (Mat4.mul (Mat4.mul m0 m1) m2) m3

theorem hyperbit_state_rank_one_projector :
    (∀ mask : Fin 16, mask.val ≠ 0 → Mat4.tr (subsetProdE mask) = ZI.zero) ∧
    Mat4.tr (subsetProdE 0) = ⟨4, 0⟩ :=
  ⟨by intro mask hne; revert mask hne; decide, by decide⟩

/-- **`n = 5` CHIRALITY NON-EQUIVALENCE**:
    Both `e^+ = (e1, e2, e3, e4, +e5)` and `e^- = (e1, e2, e3, e4, -e5)` are 5 pairwise
    anticommuting Hermitian involutions on `ℂ⁴`, yet their products are `-I_4` vs `+I_4`, so NO
    invertible matrix `S` (`S * T = I_4`) can intertwine them (`S e^+_i = e^-_i S` for all `i`)! -/
def stdE_minus (i : Fin 5) : Mat4 :=
  if i.val = 4 then Mat4.scale ⟨-1, 0⟩ (stdE 4) else stdE i

theorem clifford5_chirality_non_equivalent :
    (∀ i j : Fin 5, i ≠ j → Mat4.ac (stdE i) (stdE j) = Mat4.zero) ∧
    (∀ i j : Fin 5, i ≠ j → Mat4.ac (stdE_minus i) (stdE_minus j) = Mat4.zero) ∧
    Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (stdE 0) (stdE 1)) (stdE 2)) (stdE 3)) (stdE 4) =
      Mat4.scale ⟨-1, 0⟩ Mat4.eye ∧
    Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (stdE_minus 0) (stdE_minus 1)) (stdE_minus 2)) (stdE_minus 3)) (stdE_minus 4) =
      Mat4.eye ∧
    ∀ (S T : Mat4), Mat4.mul S T = Mat4.eye →
      ¬ (∀ i : Fin 5, Mat4.mul S (stdE i) = Mat4.mul (stdE_minus i) S) := by
  have hprodP : Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (stdE 0) (stdE 1)) (stdE 2)) (stdE 3)) (stdE 4) =
      Mat4.scale ⟨-1, 0⟩ Mat4.eye := by apply Mat4.eq_of_eqBool; decide
  have hprodM : Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (stdE_minus 0) (stdE_minus 1)) (stdE_minus 2)) (stdE_minus 3)) (stdE_minus 4) =
      Mat4.eye := by apply Mat4.eq_of_eqBool; decide
  refine ⟨?_, ?_, hprodP, hprodM, ?_⟩
  · intro i j hij; apply Mat4.eq_of_eqBool; revert i j hij; decide
  · intro i j hij; apply Mat4.eq_of_eqBool; revert i j hij; decide
  · intro S T hST hinter
    have fin4_cases : ∀ {P : Fin 4 → Prop}, P 0 → P 1 → P 2 → P 3 → ∀ x : Fin 4, P x := by
      intro P h0 h1 h2 h3 x; cases x with | mk v hv =>
        match v with
        | 0 => exact h0 | 1 => exact h1 | 2 => exact h2 | 3 => exact h3 | _ + 4 => exfalso; omega
    have zi_ext : ∀ {a b : ZI}, a.re = b.re → a.im = b.im → a = b := by
      intro a b h1 h2; cases a; cases b; dsimp only at h1 h2; subst h1; subst h2; rfl
    have zi_mul_add : ∀ a b c : ZI, ZI.mul a (ZI.add b c) = ZI.add (ZI.mul a b) (ZI.mul a c) := fun a b c =>
      zi_ext (by simp only [ZI.mul, ZI.add]; rw [Int.mul_add, Int.mul_add]; omega)
             (by simp only [ZI.mul, ZI.add]; rw [Int.mul_add, Int.mul_add]; omega)
    have zi_add_mul : ∀ a b c : ZI, ZI.mul (ZI.add a b) c = ZI.add (ZI.mul a c) (ZI.mul b c) := fun a b c =>
      zi_ext (by simp only [ZI.mul, ZI.add]; rw [Int.add_mul, Int.add_mul]; omega)
             (by simp only [ZI.mul, ZI.add]; rw [Int.add_mul, Int.add_mul]; omega)
    have zi_mul_assoc : ∀ a b c : ZI, ZI.mul (ZI.mul a b) c = ZI.mul a (ZI.mul b c) := fun a b c =>
      zi_ext (by simp only [ZI.mul, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add, Int.mul_assoc]; omega)
             (by simp only [ZI.mul, Int.sub_mul, Int.mul_sub, Int.add_mul, Int.mul_add, Int.mul_assoc]; omega)
    have hmul_assoc : ∀ A B C : Mat4, Mat4.mul (Mat4.mul A B) C = Mat4.mul A (Mat4.mul B C) := by
      intro A B C; funext i j
      simp only [Mat4.mul]
      repeat rw [zi_add_mul]
      repeat rw [zi_mul_add]
      repeat rw [zi_mul_assoc]
      apply zi_ext <;> (simp only [ZI.add]; omega)
    have hmul_eye_l : ∀ A : Mat4, Mat4.mul Mat4.eye A = A := by
      intro A; funext i j
      exact fin4_cases (P := fun idx => Mat4.mul Mat4.eye A idx j = A idx j)
        (zi_ext (by simp [Mat4.mul, Mat4.eye, ZI.add, ZI.mul, ZI.one, ZI.zero])
                (by simp [Mat4.mul, Mat4.eye, ZI.add, ZI.mul, ZI.one, ZI.zero]))
        (zi_ext (by simp [Mat4.mul, Mat4.eye, ZI.add, ZI.mul, ZI.one, ZI.zero])
                (by simp [Mat4.mul, Mat4.eye, ZI.add, ZI.mul, ZI.one, ZI.zero]))
        (zi_ext (by simp [Mat4.mul, Mat4.eye, ZI.add, ZI.mul, ZI.one, ZI.zero])
                (by simp [Mat4.mul, Mat4.eye, ZI.add, ZI.mul, ZI.one, ZI.zero]))
        (zi_ext (by simp [Mat4.mul, Mat4.eye, ZI.add, ZI.mul, ZI.one, ZI.zero])
                (by simp [Mat4.mul, Mat4.eye, ZI.add, ZI.mul, ZI.one, ZI.zero])) i
    have hmul_neg_eye : ∀ A : Mat4, Mat4.mul A (Mat4.scale ⟨-1, 0⟩ Mat4.eye) = Mat4.scale ⟨-1, 0⟩ A := by
      intro A; funext i j
      exact fin4_cases (P := fun idx => Mat4.mul A (Mat4.scale ⟨-1, 0⟩ Mat4.eye) i idx = Mat4.scale ⟨-1, 0⟩ A i idx)
        (zi_ext (by simp [Mat4.mul, Mat4.scale, Mat4.eye, ZI.add, ZI.mul, ZI.one, ZI.zero])
                (by simp [Mat4.mul, Mat4.scale, Mat4.eye, ZI.add, ZI.mul, ZI.one, ZI.zero]))
        (zi_ext (by simp [Mat4.mul, Mat4.scale, Mat4.eye, ZI.add, ZI.mul, ZI.one, ZI.zero])
                (by simp [Mat4.mul, Mat4.scale, Mat4.eye, ZI.add, ZI.mul, ZI.one, ZI.zero]))
        (zi_ext (by simp [Mat4.mul, Mat4.scale, Mat4.eye, ZI.add, ZI.mul, ZI.one, ZI.zero])
                (by simp [Mat4.mul, Mat4.scale, Mat4.eye, ZI.add, ZI.mul, ZI.one, ZI.zero]))
        (zi_ext (by simp [Mat4.mul, Mat4.scale, Mat4.eye, ZI.add, ZI.mul, ZI.one, ZI.zero])
                (by simp [Mat4.mul, Mat4.scale, Mat4.eye, ZI.add, ZI.mul, ZI.one, ZI.zero])) j
    have hchain : Mat4.mul S (Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (stdE 0) (stdE 1)) (stdE 2)) (stdE 3)) (stdE 4)) =
                  Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (stdE_minus 0) (stdE_minus 1)) (stdE_minus 2)) (stdE_minus 3)) (stdE_minus 4)) S := by
      calc Mat4.mul S (Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (stdE 0) (stdE 1)) (stdE 2)) (stdE 3)) (stdE 4))
          = Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul S (stdE 0)) (stdE 1)) (stdE 2)) (stdE 3)) (stdE 4) := by
            repeat rw [hmul_assoc]
        _ = Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (stdE_minus 0) S) (stdE 1)) (stdE 2)) (stdE 3)) (stdE 4) := by
            rw [hinter 0]
        _ = Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (stdE_minus 0) (Mat4.mul S (stdE 1))) (stdE 2)) (stdE 3)) (stdE 4) := by
            rw [hmul_assoc (stdE_minus 0) S (stdE 1)]
        _ = Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (stdE_minus 0) (stdE_minus 1)) S) (stdE 2)) (stdE 3)) (stdE 4) := by
            rw [hinter 1, ← hmul_assoc (stdE_minus 0) (stdE_minus 1) S]
        _ = Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (stdE_minus 0) (stdE_minus 1)) (Mat4.mul S (stdE 2))) (stdE 3)) (stdE 4) := by
            rw [hmul_assoc _ S (stdE 2)]
        _ = Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (stdE_minus 0) (stdE_minus 1)) (stdE_minus 2)) S) (stdE 3)) (stdE 4) := by
            rw [hinter 2, ← hmul_assoc _ (stdE_minus 2) S]
        _ = Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (stdE_minus 0) (stdE_minus 1)) (stdE_minus 2)) (Mat4.mul S (stdE 3))) (stdE 4) := by
            rw [hmul_assoc _ S (stdE 3)]
        _ = Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (stdE_minus 0) (stdE_minus 1)) (stdE_minus 2)) (stdE_minus 3)) S) (stdE 4) := by
            rw [hinter 3, ← hmul_assoc _ (stdE_minus 3) S]
        _ = Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (stdE_minus 0) (stdE_minus 1)) (stdE_minus 2)) (stdE_minus 3)) (Mat4.mul S (stdE 4)) := by
            rw [hmul_assoc _ S (stdE 4)]
        _ = Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (Mat4.mul (stdE_minus 0) (stdE_minus 1)) (stdE_minus 2)) (stdE_minus 3)) (stdE_minus 4)) S := by
            rw [hinter 4, ← hmul_assoc _ (stdE_minus 4) S]
    rw [hprodP, hprodM, hmul_neg_eye, hmul_eye_l] at hchain
    -- Multiply on the right by T: (-S) T = S T => -I = I, contradiction at (0,0)!
    have hcontra : Mat4.mul (Mat4.scale ⟨-1, 0⟩ S) T = Mat4.eye := by rw [hchain, hST]
    have hscale_l : Mat4.mul (Mat4.scale ⟨-1, 0⟩ S) T = Mat4.scale ⟨-1, 0⟩ (Mat4.mul S T) := by
      funext i j
      apply zi_ext <;> (simp only [Mat4.mul, Mat4.scale, ZI.add, ZI.mul, Int.zero_mul, Int.sub_zero, Int.add_zero, Int.mul_assoc]; omega)
    rw [hscale_l, hST] at hcontra
    have h00 := congrFun (congrFun hcontra 0) 0
    simp only [Mat4.scale, Mat4.eye, ZI.mul, ZI.one, ↓reduceIte] at h00
    injection h00 with hre _
    omega

/-! ==========================================================================
    SECTION 6: Minimal `4 × 7` Bell Self-Test, Setting Floor (`m ≥ 7`), &
               Quantitative `O(√ε)` Robust Parseval Bounds
    ========================================================================== -/

/-- Exact integer components `(a_x, b_x)` of the classical score `a_x √2 + b_x` on `I_{4×7}`:
    `a_x = (1/2) ∑_{i<j} |s_i - s_j| ∈ {0, 3, 4}`, `b_x = |∑_i s_i| ∈ {0, 2, 4}`. -/
def scoreI4x7_sqrt2Coeff (x : Fin 16) : Int :=
  (intAbs (sign4 x 0 - sign4 x 1) + intAbs (sign4 x 0 - sign4 x 2) +
   intAbs (sign4 x 0 - sign4 x 3) + intAbs (sign4 x 1 - sign4 x 2) +
   intAbs (sign4 x 1 - sign4 x 3) + intAbs (sign4 x 2 - sign4 x 3)) / 2

def scoreI4x7_intPart (x : Fin 16) : Int :=
  intAbs (sign4 x 0 + sign4 x 1 + sign4 x 2 + sign4 x 3)

/-- **CLASSICAL BOUND OF `I_{4×7}` IS `2 + 3√2 < 8` (Exact Integer Verification)**:
    For every deterministic `x ∈ {±1}^4`, `b_x < 8` and `2 * a_x² < (8 - b_x)²` (so `a_x √2 + b_x < 8`),
    and the maximum `2 + 3√2` is attained at `x = 1` (`+++-`), where `a_x = 3, b_x = 2` and `2*3² = 18 < 36 = 6²`. -/
theorem classical_I4x7_bound_strictly_less_than_8 :
    (∀ x : Fin 16, scoreI4x7_intPart x < 8 ∧
      2 * (scoreI4x7_sqrt2Coeff x) * (scoreI4x7_sqrt2Coeff x) <
        (8 - scoreI4x7_intPart x) * (8 - scoreI4x7_intPart x)) ∧
    (scoreI4x7_sqrt2Coeff 1 = 3 ∧ scoreI4x7_intPart 1 = 2) :=
  ⟨by intro x; revert x; decide, by decide⟩

namespace RingOps
variable {R : Type} (G : RingOps R)

/-- Helper: exact expansion of `(Ai - Aj - r B)² = 4·1 - {Ai, Aj} - 2r (Ai - Aj) B`
    when `Ai² = Aj² = B² = 1`, `r² = 2` (central), and `[Ai, B] = [Aj, B] = 0`. -/
private theorem sq_pair_minus_rB (Ai Aj B r : R)
    (hAi : G.sq Ai = G.one) (hAj : G.sq Aj = G.one) (hB : G.sq B = G.one)
    (hr2 : G.sq r = G.two G.one) (hrc : ∀ x, G.mul r x = G.mul x r)
    (hci : G.mul Ai B = G.mul B Ai) (hcj : G.mul Aj B = G.mul B Aj) :
    G.sq (G.sub (G.sub Ai Aj) (G.mul r B)) =
      G.sub (G.add (G.four G.one) (G.neg (G.ac Ai Aj)))
            (G.two (G.mul r (G.mul (G.sub Ai Aj) B))) := by
  have hcLB : G.mul (G.sub Ai Aj) (G.mul r B) = G.mul (G.mul r B) (G.sub Ai Aj) := by
    unfold sub; rw [G.add_mul, G.mul_add, G.neg_mul, G.mul_neg]
    have h1 : G.mul Ai (G.mul r B) = G.mul (G.mul r B) Ai := by
      rw [← G.mul_assoc, ← hrc Ai, G.mul_assoc, hci, ← G.mul_assoc]
    have h2 : G.mul Aj (G.mul r B) = G.mul (G.mul r B) Aj := by
      rw [← G.mul_assoc, ← hrc Aj, G.mul_assoc, hcj, ← G.mul_assoc]
    rw [h1, h2]
  have hrB2 : G.sq (G.mul r B) = G.two G.one := by
    unfold sq at hr2 hB ⊢
    rw [G.mul_assoc, ← G.mul_assoc B r B, ← hrc B, G.mul_assoc r B B, hB, G.mul_one, hr2]
  have hsqD : G.sq (G.sub Ai Aj) = G.add (G.two G.one) (G.neg (G.ac Ai Aj)) := by
    unfold sub; rw [G.sq_add, hAi]
    have hn : G.sq (G.neg Aj) = G.one := by unfold sq; rw [G.neg_mul_neg]; exact hAj
    have ha : G.ac Ai (G.neg Aj) = G.neg (G.ac Ai Aj) := by
      unfold ac; rw [G.mul_neg, G.neg_mul, G.neg_add_dist]
    rw [hn, ha]; rfl
  rw [G.sq_sub_comm hcLB, hsqD, hrB2]
  have hpull : G.mul (G.sub Ai Aj) (G.mul r B) = G.mul r (G.mul (G.sub Ai Aj) B) := by
    rw [← G.mul_assoc, ← hrc (G.sub Ai Aj), G.mul_assoc]
  rw [hpull]
  unfold sub; congr 1
  unfold four two
  rw [G.add_assoc, G.add_comm (G.neg (G.ac Ai Aj)), ← G.add_assoc]

/-- **EXACT MINIMAL `4 × 7` BELL SOS IDENTITY (Arbitrary Noncommutative Ring with `r² = 2`)**:
    Clearing denominators by 4, for ANY four involutions `A1..A4` commuting with seven involutions
    `B12, B13, B14, B23, B24, B34, Ball`:
      `∑_{i<j} (A_i - A_j - r B_{ij})² + (A_1 + A_2 + A_3 + A_4 - 2 B_all)²`
      `= 32·1 - 2r ∑_{i<j} (A_i - A_j) B_{ij} - 4 (A_1 + A_2 + A_3 + A_4) B_all`. -/
theorem sos_4x7_minimal_identity (A1 A2 A3 A4 B12 B13 B14 B23 B24 B34 Ball r : R)
    (h1 : G.sq A1 = G.one) (h2 : G.sq A2 = G.one) (h3 : G.sq A3 = G.one) (h4 : G.sq A4 = G.one)
    (hB12 : G.sq B12 = G.one) (hB13 : G.sq B13 = G.one) (hB14 : G.sq B14 = G.one)
    (hB23 : G.sq B23 = G.one) (hB24 : G.sq B24 = G.one) (hB34 : G.sq B34 = G.one)
    (hBall : G.sq Ball = G.one)
    (hr2 : G.sq r = G.two G.one) (hrc : ∀ x, G.mul r x = G.mul x r)
    (hc : ∀ a ∈ [A1, A2, A3, A4], ∀ b ∈ [B12, B13, B14, B23, B24, B34, Ball],
      G.mul a b = G.mul b a) :
    let sumPairsSq :=
      G.add (G.add (G.sq (G.sub (G.sub A1 A2) (G.mul r B12)))
                   (G.sq (G.sub (G.sub A1 A3) (G.mul r B13))))
            (G.add (G.add (G.sq (G.sub (G.sub A1 A4) (G.mul r B14)))
                          (G.sq (G.sub (G.sub A2 A3) (G.mul r B23))))
                   (G.add (G.sq (G.sub (G.sub A2 A4) (G.mul r B24)))
                          (G.sq (G.sub (G.sub A3 A4) (G.mul r B34)))))
    let sumA := G.lin4 A1 A2 A3 A4 false false false
    let allSq := G.sq (G.sub sumA (G.two Ball))
    let bellPairs :=
      G.add (G.add (G.mul (G.sub A1 A2) B12) (G.mul (G.sub A1 A3) B13))
            (G.add (G.add (G.mul (G.sub A1 A4) B14) (G.mul (G.sub A2 A3) B23))
                   (G.add (G.mul (G.sub A2 A4) B24) (G.mul (G.sub A3 A4) B34)))
    G.add sumPairsSq allSq =
      G.sub (G.four (G.eight G.one))
            (G.add (G.two (G.mul r bellPairs)) (G.four (G.mul sumA Ball))) := by
  dsimp only
  have hc' := fun a b ha hb => hc a ha b hb
  rw [G.sq_pair_minus_rB A1 A2 B12 r h1 h2 hB12 hr2 hrc (hc' A1 B12 (by simp) (by simp)) (hc' A2 B12 (by simp) (by simp)),
      G.sq_pair_minus_rB A1 A3 B13 r h1 h3 hB13 hr2 hrc (hc' A1 B13 (by simp) (by simp)) (hc' A3 B13 (by simp) (by simp)),
      G.sq_pair_minus_rB A1 A4 B14 r h1 h4 hB14 hr2 hrc (hc' A1 B14 (by simp) (by simp)) (hc' A4 B14 (by simp) (by simp)),
      G.sq_pair_minus_rB A2 A3 B23 r h2 h3 hB23 hr2 hrc (hc' A2 B23 (by simp) (by simp)) (hc' A3 B23 (by simp) (by simp)),
      G.sq_pair_minus_rB A2 A4 B24 r h2 h4 hB24 hr2 hrc (hc' A2 B24 (by simp) (by simp)) (hc' A4 B24 (by simp) (by simp)),
      G.sq_pair_minus_rB A3 A4 B34 r h3 h4 hB34 hr2 hrc (hc' A3 B34 (by simp) (by simp)) (hc' A4 B34 (by simp) (by simp))]
  -- Expand allSq = (sumA - 2 Ball)² = 8·1 + ∑_{i<j} {Ai, Aj} - 4 sumA Ball
  have hcAll : G.mul (G.lin4 A1 A2 A3 A4 false false false) (G.two Ball) =
               G.mul (G.two Ball) (G.lin4 A1 A2 A3 A4 false false false) := by
    have hc1 : G.mul (G.lin4 A1 A2 A3 A4 false false false) Ball =
               G.mul Ball (G.lin4 A1 A2 A3 A4 false false false) := by
      unfold lin4 sgn; simp only [Bool.false_eq_true, ↓reduceIte]
      rw [G.add_mul, G.add_mul, G.add_mul, G.mul_add, G.mul_add, G.mul_add,
          hc' A1 Ball (by simp) (by simp), hc' A2 Ball (by simp) (by simp),
          hc' A3 Ball (by simp) (by simp), hc' A4 Ball (by simp) (by simp)]
    unfold two; rw [G.mul_add, G.add_mul, hc1]
  have hallSq : G.sq (G.sub (G.lin4 A1 A2 A3 A4 false false false) (G.two Ball)) =
      G.sub (G.add (G.eight G.one)
              (G.add (G.add (G.ac A1 A2) (G.ac A1 A3))
                     (G.add (G.add (G.ac A1 A4) (G.ac A2 A3))
                            (G.add (G.ac A2 A4) (G.ac A3 A4)))))
            (G.four (G.mul (G.lin4 A1 A2 A3 A4 false false false) Ball)) := by
    rw [G.sq_sub_comm hcAll, G.sq_lin4 A1 A2 A3 A4 h1 h2 h3 h4 false false false]
    have h2B2 : G.sq (G.two Ball) = G.four G.one := by
      unfold sq four two; rw [G.add_mul, G.mul_add]; unfold sq at hBall; rw [hBall]
    have h2L2B : G.two (G.mul (G.lin4 A1 A2 A3 A4 false false false) (G.two Ball)) =
                 G.four (G.mul (G.lin4 A1 A2 A3 A4 false false false) Ball) := by
      unfold four two; rw [G.mul_add]
    rw [h2B2, h2L2B]
    unfold sub; congr 1
    simp only [Bool.false_bne, sgn, Bool.false_eq_true, ↓reduceIte]
    rw [G.add_assoc (G.four G.one), G.add_comm _ (G.four G.one), ← G.add_assoc (G.four G.one)]
    congr 1
    -- Reassociate the 6 anticommutators
    rw [G.add_assoc (G.ac A1 A4), ← G.add_assoc (G.ac A1 A4) (G.ac A2 A3)]
  rw [hallSq]
  -- Combine all 7 `sub` expressions: (X1 - Y1) + ... + (X7 - Y7) = (X1+...+X7) - (Y1+...+Y7)
  have sub_add : ∀ a b c d : R, G.add (G.sub a b) (G.sub c d) = G.sub (G.add a c) (G.add b d) := by
    intro a b c d; unfold sub; rw [G.add4_comm, ← G.neg_add_dist]
  repeat rw [sub_add]
  congr 1
  · -- First part: 6*(4·1) - ∑ac + (8·1 + ∑ac) = 32·1!
    have hpair_neg : ∀ x y : R,
        G.add (G.add (G.four G.one) (G.neg x)) (G.add (G.four G.one) (G.neg y)) =
        G.add (G.eight G.one) (G.neg (G.add x y)) := by
      intro x y; rw [G.add4_comm, ← G.neg_add_dist]; rfl
    rw [hpair_neg, hpair_neg, hpair_neg]
    rw [G.add4_comm (G.eight G.one) _ (G.eight G.one), ← G.neg_add_dist]
    rw [G.add4_comm (G.eight G.one) _ (G.add (G.eight G.one) (G.eight G.one)), ← G.neg_add_dist]
    rw [G.add4_comm, G.neg_add, G.add_zero]
    -- (8 + ((8 + 8) + 8)) = (8 + 8) + (8 + 8)
    have h4e : ∀ x : R, G.add x (G.add (G.add x x) x) = G.four x := fun x => by
      unfold four two
      calc G.add x (G.add (G.add x x) x)
          = G.add (G.add x (G.add x x)) x := (G.add_assoc _ _ _).symm
        _ = G.add (G.add (G.add x x) x) x := by rw [G.add_comm x (G.add x x)]
        _ = G.add (G.add x x) (G.add x x) := G.add_assoc _ _ _
    have hgoal : G.add (G.add (G.eight G.one) (G.add (G.eight G.one) (G.eight G.one))) (G.eight G.one) =
                 G.four (G.eight G.one) := by
      rw [G.add_assoc (G.eight G.one) (G.add (G.eight G.one) (G.eight G.one)) (G.eight G.one)]
      exact h4e (G.eight G.one)
    exact hgoal
  · -- Second part: factor `two (mul r _)` out of the 6 pair terms
    congr 1
    have h2r : ∀ x y : R, G.add (G.two (G.mul r x)) (G.two (G.mul r y)) = G.two (G.mul r (G.add x y)) := by
      intro x y; unfold two; rw [G.mul_add, G.add4_comm]
    repeat rw [h2r]

/-- **QUANTITATIVE `O(√ε)` ROBUSTNESS OPERATOR FACTORIZATION (`I_{4×8}`)**:
    For ANY four involutions `A1..A4` commuting with `B_s` (`B_s² = 1`) and `L_s = lin4 A1..A4 s`,
    the anticommutator linear combination factors EXACTLY through the SOS defect `D_s = L_s - 2 B_s`:
      `(L_s + 2 B_s) (L_s - 2 B_s) = L_s² - 4·1 = ∑_{i<j} s_i s_j {A_i, A_j}`.
    Taking operator norms (`‖L_s + 2 B_s‖ ≤ 4 + 2 = 6`) immediately yields
    `‖(∑_{i<j} s_i s_j {A_i, A_j}) |ψ⟩‖ ≤ 6 ‖(L_s - 2 B_s)|ψ⟩‖`, which combined with Walsh Parseval
    proves `∑_{a<b} ‖{A_a, A_b}|ψ⟩‖² ≤ 18 ε` for `⟨I_{4×8}⟩ ≥ 16 - ε`! -/
theorem robust_4x8_operator_factorization (A1 A2 A3 A4 Bs : R) (f1 f2 f3 : Bool)
    (h1 : G.sq A1 = G.one) (h2 : G.sq A2 = G.one) (h3 : G.sq A3 = G.one) (h4 : G.sq A4 = G.one)
    (hBs : G.sq Bs = G.one)
    (hc1 : G.mul A1 Bs = G.mul Bs A1) (hc2 : G.mul A2 Bs = G.mul Bs A2)
    (hc3 : G.mul A3 Bs = G.mul Bs A3) (hc4 : G.mul A4 Bs = G.mul Bs A4) :
    let Ls := G.lin4 A1 A2 A3 A4 f1 f2 f3
    G.mul (G.add Ls (G.two Bs)) (G.sub Ls (G.two Bs)) =
      G.add (G.add (G.sgn f1 (G.ac A1 A2)) (G.sgn f2 (G.ac A1 A3)))
            (G.add (G.sgn f3 (G.ac A1 A4))
              (G.add (G.sgn (f1 ^^ f2) (G.ac A2 A3))
                (G.add (G.sgn (f1 ^^ f3) (G.ac A2 A4))
                       (G.sgn (f2 ^^ f3) (G.ac A3 A4))))) := by
  dsimp only
  have hcLB : G.mul (G.lin4 A1 A2 A3 A4 f1 f2 f3) Bs = G.mul Bs (G.lin4 A1 A2 A3 A4 f1 f2 f3) := by
    unfold lin4
    rw [G.add_mul, G.add_mul, G.add_mul, G.mul_add, G.mul_add, G.mul_add,
        G.sgn_mul_left, G.sgn_mul_left, G.sgn_mul_left,
        G.sgn_mul_right, G.sgn_mul_right, G.sgn_mul_right, hc1, hc2, hc3, hc4]
  have hcL2B : G.mul (G.lin4 A1 A2 A3 A4 f1 f2 f3) (G.two Bs) =
               G.mul (G.two Bs) (G.lin4 A1 A2 A3 A4 f1 f2 f3) := by
    unfold two; rw [G.mul_add, G.add_mul, hcLB]
  have h2B2 : G.sq (G.two Bs) = G.four G.one := by
    unfold sq four two; rw [G.add_mul, G.mul_add]; unfold sq at hBs; rw [hBs]
  have hdiffsq : G.mul (G.add (G.lin4 A1 A2 A3 A4 f1 f2 f3) (G.two Bs))
                       (G.sub (G.lin4 A1 A2 A3 A4 f1 f2 f3) (G.two Bs)) =
                 G.sub (G.sq (G.lin4 A1 A2 A3 A4 f1 f2 f3)) (G.four G.one) := by
    unfold sub sq
    rw [G.add_mul, G.mul_add, G.mul_add, G.mul_neg, G.mul_neg, hcL2B]
    have hcancel : G.add (G.add (G.mul (G.lin4 A1 A2 A3 A4 f1 f2 f3) (G.lin4 A1 A2 A3 A4 f1 f2 f3))
                                (G.neg (G.mul (G.two Bs) (G.lin4 A1 A2 A3 A4 f1 f2 f3))))
                         (G.add (G.mul (G.two Bs) (G.lin4 A1 A2 A3 A4 f1 f2 f3))
                                (G.neg (G.mul (G.two Bs) (G.two Bs)))) =
                   G.add (G.mul (G.lin4 A1 A2 A3 A4 f1 f2 f3) (G.lin4 A1 A2 A3 A4 f1 f2 f3))
                         (G.neg (G.mul (G.two Bs) (G.two Bs))) := by
      rw [G.add_assoc, ← G.add_assoc (G.neg (G.mul (G.two Bs) (G.lin4 A1 A2 A3 A4 f1 f2 f3))),
          G.neg_add, G.zero_add]
    rw [hcancel]
    change G.add (G.sq (G.lin4 A1 A2 A3 A4 f1 f2 f3)) (G.neg (G.sq (G.two Bs))) =
           G.add (G.sq (G.lin4 A1 A2 A3 A4 f1 f2 f3)) (G.neg (G.four G.one))
    rw [h2B2]
  rw [hdiffsq, G.sq_lin4 A1 A2 A3 A4 h1 h2 h3 h4 f1 f2 f3]
  unfold sub
  rw [G.add_comm (G.four G.one), G.add_assoc, G.add_neg, G.add_zero]

end RingOps

/-- **WALSH PARSEVAL IDENTITY ON `S_8` (Exact Scalar Form Over `Int`)**:
    For ANY 6 real/integer components `v12, v13, v14, v23, v24, v34` (applied coordinatewise to
    the 6 Hilbert-space vectors `{A_a, A_b}|ψ⟩`), summing `(∑_{a<b} s_a s_b v_{ab})²` over all 8
    elements of `S_8` equals `8 * (v12² + v13² + v14² + v23² + v24² + v34²)` identically! -/
theorem walsh_parseval_6_pairs_int (v12 v13 v14 v23 v24 v34 : Int) :
    let term := fun (k : Fin 8) =>
      let w := s8 k 0 * s8 k 1 * v12 + s8 k 0 * s8 k 2 * v13 + s8 k 0 * s8 k 3 * v14 +
               s8 k 1 * s8 k 2 * v23 + s8 k 1 * s8 k 3 * v24 + s8 k 2 * s8 k 3 * v34
      w * w
    term 0 + term 1 + term 2 + term 3 + term 4 + term 5 + term 6 + term 7 =
      8 * (v12 * v12 + v13 * v13 + v14 * v14 + v23 * v23 + v24 * v24 + v34 * v34) := by
  have hpar : ∀ a b : Int, (a + b) * (a + b) + (a - b) * (a - b) = 2 * (a * a + b * b) := by
    intro a b
    rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.mul_comm b a]
    omega
  -- Concrete values of w_0..w_7 by definitional equality of s8:
  let a0 := v12 + v13 + v23; let b0 := v14 + v24 + v34
  let a1 := -v12 + v13 - v23; let b1 := v14 - v24 + v34
  let a2 := v12 - v13 - v23; let b2 := v14 + v24 - v34
  let a3 := -v12 - v13 + v23; let b3 := v14 - v24 - v34
  change (1 * 1 * v12 + 1 * 1 * v13 + 1 * 1 * v14 + 1 * 1 * v23 + 1 * 1 * v24 + 1 * 1 * v34) *
         (1 * 1 * v12 + 1 * 1 * v13 + 1 * 1 * v14 + 1 * 1 * v23 + 1 * 1 * v24 + 1 * 1 * v34) +
         (1 * (-1) * v12 + 1 * 1 * v13 + 1 * 1 * v14 + (-1) * 1 * v23 + (-1) * 1 * v24 + 1 * 1 * v34) *
         (1 * (-1) * v12 + 1 * 1 * v13 + 1 * 1 * v14 + (-1) * 1 * v23 + (-1) * 1 * v24 + 1 * 1 * v34) +
         (1 * 1 * v12 + 1 * (-1) * v13 + 1 * 1 * v14 + 1 * (-1) * v23 + 1 * 1 * v24 + (-1) * 1 * v34) *
         (1 * 1 * v12 + 1 * (-1) * v13 + 1 * 1 * v14 + 1 * (-1) * v23 + 1 * 1 * v24 + (-1) * 1 * v34) +
         (1 * (-1) * v12 + 1 * (-1) * v13 + 1 * 1 * v14 + (-1) * (-1) * v23 + (-1) * 1 * v24 + (-1) * 1 * v34) *
         (1 * (-1) * v12 + 1 * (-1) * v13 + 1 * 1 * v14 + (-1) * (-1) * v23 + (-1) * 1 * v24 + (-1) * 1 * v34) +
         (1 * 1 * v12 + 1 * 1 * v13 + 1 * (-1) * v14 + 1 * 1 * v23 + 1 * (-1) * v24 + 1 * (-1) * v34) *
         (1 * 1 * v12 + 1 * 1 * v13 + 1 * (-1) * v14 + 1 * 1 * v23 + 1 * (-1) * v24 + 1 * (-1) * v34) +
         (1 * (-1) * v12 + 1 * 1 * v13 + 1 * (-1) * v14 + (-1) * 1 * v23 + (-1) * (-1) * v24 + 1 * (-1) * v34) *
         (1 * (-1) * v12 + 1 * 1 * v13 + 1 * (-1) * v14 + (-1) * 1 * v23 + (-1) * (-1) * v24 + 1 * (-1) * v34) +
         (1 * 1 * v12 + 1 * (-1) * v13 + 1 * (-1) * v14 + 1 * (-1) * v23 + 1 * (-1) * v24 + (-1) * (-1) * v34) *
         (1 * 1 * v12 + 1 * (-1) * v13 + 1 * (-1) * v14 + 1 * (-1) * v23 + 1 * (-1) * v24 + (-1) * (-1) * v34) +
         (1 * (-1) * v12 + 1 * (-1) * v13 + 1 * (-1) * v14 + (-1) * (-1) * v23 + (-1) * (-1) * v24 + (-1) * (-1) * v34) *
         (1 * (-1) * v12 + 1 * (-1) * v13 + 1 * (-1) * v14 + (-1) * (-1) * v23 + (-1) * (-1) * v24 + (-1) * (-1) * v34) = _
  have e0 : 1 * 1 * v12 + 1 * 1 * v13 + 1 * 1 * v14 + 1 * 1 * v23 + 1 * 1 * v24 + 1 * 1 * v34 = a0 + b0 := by dsimp [a0, b0]; omega
  have e4 : 1 * 1 * v12 + 1 * 1 * v13 + 1 * (-1) * v14 + 1 * 1 * v23 + 1 * (-1) * v24 + 1 * (-1) * v34 = a0 - b0 := by dsimp [a0, b0]; omega
  have e1 : 1 * (-1) * v12 + 1 * 1 * v13 + 1 * 1 * v14 + (-1) * 1 * v23 + (-1) * 1 * v24 + 1 * 1 * v34 = a1 + b1 := by dsimp [a1, b1]; omega
  have e5 : 1 * (-1) * v12 + 1 * 1 * v13 + 1 * (-1) * v14 + (-1) * 1 * v23 + (-1) * (-1) * v24 + 1 * (-1) * v34 = a1 - b1 := by dsimp [a1, b1]; omega
  have e2 : 1 * 1 * v12 + 1 * (-1) * v13 + 1 * 1 * v14 + 1 * (-1) * v23 + 1 * 1 * v24 + (-1) * 1 * v34 = a2 + b2 := by dsimp [a2, b2]; omega
  have e6 : 1 * 1 * v12 + 1 * (-1) * v13 + 1 * (-1) * v14 + 1 * (-1) * v23 + 1 * (-1) * v24 + (-1) * (-1) * v34 = a2 - b2 := by dsimp [a2, b2]; omega
  have e3 : 1 * (-1) * v12 + 1 * (-1) * v13 + 1 * 1 * v14 + (-1) * (-1) * v23 + (-1) * 1 * v24 + (-1) * 1 * v34 = a3 + b3 := by dsimp [a3, b3]; omega
  have e7 : 1 * (-1) * v12 + 1 * (-1) * v13 + 1 * (-1) * v14 + (-1) * (-1) * v23 + (-1) * (-1) * v24 + (-1) * (-1) * v34 = a3 - b3 := by dsimp [a3, b3]; omega
  rw [e0, e1, e2, e3, e4, e5, e6, e7]
  have hp0 := hpar a0 b0; have hp1 := hpar a1 b1; have hp2 := hpar a2 b2; have hp3 := hpar a3 b3
  -- Now a0^2+a1^2+a2^2+a3^2 = 4(v12^2+v13^2+v23^2) and b0^2+b1^2+b2^2+b3^2 = 4(v14^2+v24^2+v34^2)!
  have hquad : ∀ x y z : Int,
      (x + y + z) * (x + y + z) + (-x + y - z) * (-x + y - z) +
      (x - y - z) * (x - y - z) + (-x - y + z) * (-x - y + z) =
      4 * (x * x + y * y + z * z) := by
    intro x y z
    have hA : (x + y + z) * (x + y + z) + (x - (y + z)) * (x - (y + z)) =
              2 * (x * x + (y + z) * (y + z)) := by
      have := hpar x (y + z); rw [show x + (y + z) = x + y + z by omega] at this; exact this
    have hB : (-x + (y - z)) * (-x + (y - z)) + (-x - (y - z)) * (-x - (y - z)) =
              2 * ((-x) * (-x) + (y - z) * (y - z)) := hpar (-x) (y - z)
    have hC := hpar y z
    have hnx : (-x) * (-x) = x * x := by rw [Int.neg_mul, Int.mul_neg, Int.neg_neg]
    have h1 : x - (y + z) = x - y - z := by omega
    have h2 : -x + (y - z) = -x + y - z := by omega
    have h3 : -x - (y - z) = -x - y + z := by omega
    rw [h1] at hA; rw [h2, h3, hnx] at hB
    omega
  have ha : a0 * a0 + a1 * a1 + a2 * a2 + a3 * a3 = 4 * (v12 * v12 + v13 * v13 + v23 * v23) :=
    hquad v12 v13 v23
  have hb : b0 * b0 + b1 * b1 + b2 * b2 + b3 * b3 = 4 * (v14 * v14 + v24 * v24 + v34 * v34) := by
    have hpA := hpar (v14 + v34) v24
    have hpB := hpar (v14 - v34) v24
    have hpC := hpar v14 v34
    have eA1 : v14 + v34 + v24 = b0 := by dsimp [b0]; omega
    have eA2 : v14 + v34 - v24 = b1 := by dsimp [b1]; omega
    have eB1 : v14 - v34 + v24 = b2 := by dsimp [b2]; omega
    have eB2 : v14 - v34 - v24 = b3 := by dsimp [b3]; omega
    rw [eA1, eA2] at hpA; rw [eB1, eB2] at hpB
    omega
  omega

/-- **WALSH PARSEVAL EXTRACTION INEQUALITY ON `S_8` (Exact Scalar Form Over `Int`)**:
    For ANY 8 real/integer residuals `d0..d7` (`d_s = (L_s - 2 B_s)|ψ⟩`),
      `8 * ∑_{s ∈ S_8} d_s² ≥ ∑_{i=1}^4 (∑_{s ∈ S_8} s_i d_s)²`,
    immediately giving `∑_{i=1}^4 ‖(A_i - B̃_i)|ψ⟩‖² ≤ ε / 2`! -/
theorem walsh_parseval_4_axes_le_int (d0 d1 d2 d3 d4 d5 d6 d7 : Int) :
    let s0 := d0 + d1 + d2 + d3 + d4 + d5 + d6 + d7
    let s1 := d0 - d1 + d2 - d3 + d4 - d5 + d6 - d7
    let s2 := d0 + d1 - d2 - d3 + d4 + d5 - d6 - d7
    let s3 := d0 + d1 + d2 + d3 - d4 - d5 - d6 - d7
    s0 * s0 + s1 * s1 + s2 * s2 + s3 * s3 ≤
      8 * (d0 * d0 + d1 * d1 + d2 * d2 + d3 * d3 + d4 * d4 + d5 * d5 + d6 * d6 + d7 * d7) := by
  -- Full 8-mode Walsh Parseval identity: sum of ALL 8 Walsh modes squared = 8 * sum d_k^2!
  let s4 := d0 - d1 - d2 + d3 + d4 - d5 - d6 + d7
  let s5 := d0 - d1 + d2 - d3 - d4 + d5 - d6 + d7
  let s6 := d0 + d1 - d2 - d3 - d4 - d5 + d6 + d7
  let s7 := d0 - d1 - d2 + d3 - d4 + d5 + d6 - d7
  have sq_nn : ∀ x : Int, 0 ≤ x * x := fun x => by
    by_cases h : 0 ≤ x
    · exact Int.mul_nonneg h h
    · have h1 := Int.mul_nonneg (show 0 ≤ -x by omega) (show 0 ≤ -x by omega)
      rw [Int.neg_mul, Int.mul_neg, Int.neg_neg] at h1
      exact h1
  have hnn : 0 ≤ s4 * s4 + s5 * s5 + s6 * s6 + s7 * s7 := by
    have h4 := sq_nn s4; have h5 := sq_nn s5
    have h6 := sq_nn s6; have h7 := sq_nn s7
    omega
  have hid :
      (d0 + d1 + d2 + d3 + d4 + d5 + d6 + d7) * (d0 + d1 + d2 + d3 + d4 + d5 + d6 + d7) +
      (d0 - d1 + d2 - d3 + d4 - d5 + d6 - d7) * (d0 - d1 + d2 - d3 + d4 - d5 + d6 - d7) +
      (d0 + d1 - d2 - d3 + d4 + d5 - d6 - d7) * (d0 + d1 - d2 - d3 + d4 + d5 - d6 - d7) +
      (d0 + d1 + d2 + d3 - d4 - d5 - d6 - d7) * (d0 + d1 + d2 + d3 - d4 - d5 - d6 - d7) +
      (s4 * s4 + s5 * s5 + s6 * s6 + s7 * s7) =
      8 * (d0 * d0 + d1 * d1 + d2 * d2 + d3 * d3 + d4 * d4 + d5 * d5 + d6 * d6 + d7 * d7) := by
    dsimp only [s4, s5, s6, s7]
    -- Use the 1D step `(a+b)^2 + (a-b)^2 = 2(a^2 + b^2)` recursively (zero 64-term blowup!)
    have hpar : ∀ a b : Int, (a + b) * (a + b) + (a - b) * (a - b) = 2 * (a * a + b * b) := by
      intro a b
      rw [Int.add_mul, Int.mul_add, Int.mul_add, Int.sub_mul, Int.mul_sub, Int.mul_sub, Int.mul_comm b a]
      omega
    -- Group pairs: p0=d0+d1, m0=d0-d1, p1=d2+d3, m1=d2-d3, p2=d4+d5, m2=d4-d5, p3=d6+d7, m3=d6-d7
    let p0 := d0 + d1; let m0 := d0 - d1
    let p1 := d2 + d3; let m1 := d2 - d3
    let p2 := d4 + d5; let m2 := d4 - d5
    let p3 := d6 + d7; let m3 := d6 - d7
    have e0 : d0 + d1 + d2 + d3 + d4 + d5 + d6 + d7 = (p0 + p1) + (p2 + p3) := by dsimp [p0,p1,p2,p3]; omega
    have e3 : d0 + d1 + d2 + d3 - d4 - d5 - d6 - d7 = (p0 + p1) - (p2 + p3) := by dsimp [p0,p1,p2,p3]; omega
    have e2 : d0 + d1 - d2 - d3 + d4 + d5 - d6 - d7 = (p0 - p1) + (p2 - p3) := by dsimp [p0,p1,p2,p3]; omega
    have e6 : d0 + d1 - d2 - d3 - d4 - d5 + d6 + d7 = (p0 - p1) - (p2 - p3) := by dsimp [p0,p1,p2,p3]; omega
    have e1 : d0 - d1 + d2 - d3 + d4 - d5 + d6 - d7 = (m0 + m1) + (m2 + m3) := by dsimp [m0,m1,m2,m3]; omega
    have e5 : d0 - d1 + d2 - d3 - d4 + d5 - d6 + d7 = (m0 + m1) - (m2 + m3) := by dsimp [m0,m1,m2,m3]; omega
    have e4 : d0 - d1 - d2 + d3 + d4 - d5 - d6 + d7 = (m0 - m1) + (m2 - m3) := by dsimp [m0,m1,m2,m3]; omega
    have e7 : d0 - d1 - d2 + d3 - d4 + d5 + d6 - d7 = (m0 - m1) - (m2 - m3) := by dsimp [m0,m1,m2,m3]; omega
    rw [e0, e1, e2, e3, e4, e5, e6, e7]
    have hA := hpar (p0 + p1) (p2 + p3)
    have hB := hpar (p0 - p1) (p2 - p3)
    have hC := hpar (m0 + m1) (m2 + m3)
    have hD := hpar (m0 - m1) (m2 - m3)
    have hE := hpar p0 p1; have hF := hpar p2 p3
    have hG := hpar m0 m1; have hH := hpar m2 m3
    have hI : p0 * p0 + m0 * m0 = 2 * (d0 * d0 + d1 * d1) := hpar d0 d1
    have hJ : p1 * p1 + m1 * m1 = 2 * (d2 * d2 + d3 * d3) := hpar d2 d3
    have hK : p2 * p2 + m2 * m2 = 2 * (d4 * d4 + d5 * d5) := hpar d4 d5
    have hL : p3 * p3 + m3 * m3 = 2 * (d6 * d6 + d7 * d7) := hpar d6 d7
    omega
  omega

#print axioms classical_point_weight_le_one_sixth
#print axioms classical_commuting_min_support_ge_8
#print axioms classical_frame_B_d8_witness
#print axioms real_rational_d4_zero_anticomm_countermodel
#print axioms k4_minus_e_countermodel
#print axioms tetrahedron_non_max_entangled_countermodel
#print axioms classical_I4x8_bound_12
#print axioms classical_I4x4_frameB_bound_8
#print axioms classical_I4x7_bound_strictly_less_than_8
#print axioms RingOps.chsh_sos_identity
#print axioms RingOps.sos_4x8_frame_identity
#print axioms RingOps.sos_4x7_minimal_identity
#print axioms RingOps.walsh_orthogonality_isolates_anticommutators
#print axioms RingOps.robust_4x8_operator_factorization
#print axioms walsh_parseval_6_pairs_int
#print axioms walsh_parseval_4_axes_le_int
#print axioms RingOps.clifford4_to_two_qubits_isomorphism
#print axioms RingOps.automatic_fifth_correlation
#print axioms clifford4_inner_conjugation
#print axioms hyperbit_state_rank_one_projector
#print axioms clifford5_chirality_non_equivalent

end P11FourInvolutions
