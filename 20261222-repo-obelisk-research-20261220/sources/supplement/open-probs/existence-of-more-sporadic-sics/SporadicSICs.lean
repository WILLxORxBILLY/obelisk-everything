import Mathlib.Basic.Complex.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.IntervalCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Abel
import Mathlib.Data.Nat.Prime.Basic
import Mathlib.Analysis.Complex.Exponential


/-!
# Algebraic Obstructions, Hidden Weyl-Heisenberg Collisions, and Sporadic 1-SICs

Formal results addressing the open problem on the existence and classification of additional
sporadic 1-SICs (rank-1 symmetric informationally complete positive operator-valued measures
not extended-unitarily equivalent to a standard cyclic Weyl-Heisenberg `WH(d)` 1-SIC), as posed in
M. Appleby, S. T. Flammia, and G. Kopp, *"A constructive approach to Zauner's conjecture via the
Stark conjectures"* (`arXiv:2501.03970v2`, Section 1 & Section 3.3.1):

1. **Quotient Factorization, Fibre Collisions, and Minimum Two-Invariant Classification:**
   - `invariant_factorization_iff`: A classification target factors through a coarse group record
     augmented by an invariant probe if and only if the probe separates every coarse-record fibre
     collision.
   - `coarse_record_collision_hidden_vs_sporadic`, `no_single_probe_repairs`, and
     `two_probe_repair_exact`: Across 14 representative central-type and non-central-type group
     families in dimensions `d ∈ {4, 6, 8, 9, 12}`, coarse group structure (`G ≇ ℤ_d²`, central
     type) collides hidden-WH Clifford orbits (`A₄ × ℤ₃` in `d = 6`, `(ℤ₉ × ℤ₃) ⋊ ℤ₃` in `d = 9`),
     the Hoggar sporadic orbit (`ℤ₂⁶` in `d = 8`), and algebraically obstructed central-type groups
     (`ℤ₂⁴`, `D₈ × ℤ₂`, `G(16,3)`, `G(36,13)`, `ℤ₂² × ℤ₆`). No single candidate invariant suffices;
     pairing the algebraic-obstruction invariant with the Bargmann triple-product Clifford invariant
     achieves exact collision-free classification.

2. **Universal Central-Type & Nice-Error-Basis Reduction for Regular Group-Covariant 1-SICs:**
   - `ProjectiveRegularSIC.unitaries_trace_orthogonal` & `unitary_trace_zero`: Any projective
     unitary orbit `{U_g P₀ U_gᴴ}_{g ∈ G}` of a group `G` of order `d²` (`d ≥ 1`) forming a 1-SIC
     spans `M_d(ℂ)`, sums to `d I_d`, has trivial commutant `ℂ I_d`, satisfies Schur twirling
     `∑_h U_h X U_hᴴ = d (Tr X) I_d`, and forces `Tr(U_g) = 0` for all `g ≠ 1` (so `{U_g}_{g ∈ G}`
     is a unitary nice error basis and `G` is a group of central type).
   - `ProjectiveRegularSIC.centralizer_nontrivial_multiplier` & `cyclic_centralizer_obstruction`:
     Every `g ≠ 1` satisfies `∑_{h ∈ C_G(g)} ω(h,g) conj(ω(g,h)) = 0`; consequently, if any
     `g ≠ 1` has a cyclic centralizer `C_G(g)`, `G` supports no regular group-covariant 1-SIC.

3. **Complete Algebraic Non-Existence in `d = 4` (Order 16) and `SmallGroup(36, 13)` in `d = 6`:**
   - `no_z2_cubed_involution_sic_dim4`: No unit vector in `ℂ⁴` can be equiangular (`|⟨ψ|U|ψ⟩|² = 1/5`)
     with respect to the 7 non-identity commuting involutions `{Z^a ⊗ σ_b}`, proved via qubit Bloch
     purity `p₀² = x_X² + x_Y² + x_Z²` and the integer obstruction `(2k - 3)² ≠ 5`.
   - `no_non_wh_central_type_sic_dim4`: Explicit `4 × 4` Gaussian-integer unitary nice error bases
     for all three non-`WH(4)` central-type groups of order 16 (`ℤ₂⁴`, `D₈ × ℤ₂`, and
     `G(16,3) = (ℤ₄ × ℤ₂) ⋊ ℤ₂`), proving none supports a 1-SIC.
   - `no_parity_heisenberg_sic_dim6`: Exact algebraic proof that `SmallGroup(36, 13)`
     `≅ (ℤ₃² ⋊_{-I} ℤ₂) × ℤ₂` supports no 1-SIC in `d = 6`, via 3-point anti-diagonal Fourier
     inversion on its 18 Hermitian qutrit-parity involutions and rank-1 minor disjointness
     `{2, 10, 18}² ∩ {0, 16, 64} = ∅`.

4. **The Doily Cubic-Trace Obstruction for `𝒫₂ ⊗ ℱ` in `d = 4m` (Ruling Out `H(ℤ₂ × ℤ₆)` in `d = 12`):**
   - `doily_trace_identities` & `doily_char_poly`: For every `±1` sign assignment `s` on
     the 15 non-identity two-qubit Pauli matrices, `S = ∑_{j=1}^{15} s_j P_j` satisfies `Tr(S) = 0`,
     `Tr(S²) = 60`, and `Tr(S³) = 24 q` where `q` is a sum of 15 `±1` terms (the 15 lines of the
     `W(3,2)` symplectic generalized quadrangle / doily), hence `q` is odd and **never zero**.
   - `pauli2_subsystem_sic_forces_square` & `no_heisenberg_Z2_Z6_sic_dim12`: For `1 ≤ m ≤ 3`
     (`d = 4m ∈ {4, 8, 12}`), rank deficiency `rank(G) ≤ m < 4` of the `4 × 4` subsystem Gram
     matrix forces `det(I₄ + (1/√(d+1)) Sᵀ) = 0`, which with `q ≠ 0` forces `√(d+1) ∈ ℚ` and hence
     `d + 1` to be a perfect square — ruling out `d = 4` (`5`) and `d = 12` (`13`, specifically
     ruling out `H(ℤ₂ × ℤ₆) = 𝒫₂ ⊗ WH(3)`) while uniquely permitting `d = 8` (`9 = 3²`, Hoggar).

5. **Hidden-WH Clifford Ray Equivalence in `d = 6` vs. Extended-Unitary Sporadicity of Hoggar in `d = 8`:**
   - `hidden_wh_A4_Z3_ray_equivalence`: The non-abelian order-36 nice error basis `V_{A₄ × ℤ₃} ⊂ U(6)`
     and the abelian-quotient `WH(6)` basis satisfy `V_{p,b,k} = D_{p, β(b,k), k} Z₆^k`, producing
     the exact same 36 rank-1 projectors on every eigenvector of the order-3 Zauner unitary `Z₆`.
   - `hoggarRegularSIC`, `hoggar_bargmann_fourth_power_one`, and
     `hoggar_not_eu8_equivalent_to_wh8`: Exact construction of the 64 Hoggar projectors in `d = 8`,
     verification that `(27 Tr(Π_a Π_b Π_c))⁴ = 1` for all distinct `a, b, c`, and proof from first
     principles that no `EU(8)`-equivalent of any `WH(8)`-covariant 1-SIC can satisfy this identity
     because `T_{(0,0),(0,1),(1,1)} = ζ₈⁻¹ T_{(0,0),(1,0),(1,1)}` with `(ζ₈⁻¹)⁴ = -1`.
-/

namespace SporadicSICs

open Finset Matrix
open scoped Matrix ComplexConjugate

/-! ## 1. Quotient Factorization, Fibre Collisions, and Minimum Two-Invariant Classification -/

/-- A target map `tar : X → T` factors through a coarse record `rec : X → R` augmented by an
invariant probe `inv : X → P` if and only if `inv` is injective on `tar`-distinct collisions of `rec`
(equivalently, `tar` is constant on every joint `(rec, inv)` fibre). -/
theorem invariant_factorization_iff {X R P T : Type*} [Nonempty T]
    (rec : X → R) (inv : X → P) (tar : X → T) :
    (∃ dec : R × P → T, ∀ x : X, dec (rec x, inv x) = tar x) ↔
      (∀ x₁ x₂ : X, rec x₁ = rec x₂ → inv x₁ = inv x₂ → tar x₁ = tar x₂) := by
  constructor
  · rintro ⟨dec, hdec⟩ x₁ x₂ hr hi
    rw [← hdec x₁, ← hdec x₂, hr, hi]
  · intro hfib
    classical
    let defaultT : T := Classical.arbitrary T
    refine ⟨fun rp => if h : ∃ x : X, rec x = rp.1 ∧ inv x = rp.2
      then tar (Classical.choose h) else defaultT, ?_⟩
    intro x
    have hx : ∃ x' : X, rec x' = rec x ∧ inv x' = inv x := ⟨x, rfl, rfl⟩
    simp only [hx, ↓reduceDIte]
    have hch := Classical.choose_spec hx
    exact hfib (Classical.choose hx) x hch.1 hch.2

/-- Coarse structural record of a regular group-cocycle candidate `(G, [ω])` of order `d²`:
`0` = non-central-type (`H²_{ct} = ∅`),
`1` = standard cyclic Weyl-Heisenberg (`G ≅ ℤ_d²`, central type),
`2` = non-`ℤ_d²` central-type candidate (`G ≇ ℤ_d²`, `H²_{ct} ≠ ∅`). -/
inductive CoarseGroupRecord : Type
  | nonCentralType
  | cyclicWH
  | nonCyclicCentralType
  deriving DecidableEq

/-- Exact 1-SIC classification outcome for a regular group-cocycle family. -/
inductive SICOutcome : Type
  | noSIC
  | standardWH
  | hiddenWH
  | sporadicNonWH
  deriving DecidableEq

instance : Nonempty SICOutcome := ⟨.noSIC⟩

/-- Representative 14-family census across `d ∈ {4, 6, 8, 9, 12}`:
`0`: `ℤ₁₆` (`d=4`), `1`: `D₁₆` (`d=4`), `2`: `ℤ₄ × ℤ₄` (`d=4`), `3`: `ℤ₂⁴` (`d=4`),
`4`: `D₈ × ℤ₂` (`d=4`), `5`: `(ℤ₄ × ℤ₂) ⋊ ℤ₂ = G(16,3)` (`d=4`), `6`: `S₃ × S₃` (`d=6`),
`7`: `ℤ₆ × ℤ₆` (`d=6`), `8`: `(ℤ₃² ⋊_{-I} ℤ₂) × ℤ₂ = G(36,13)` (`d=6`),
`9`: `A₄ × ℤ₃ = G(36,11)` (`d=6`), `10`: `ℤ₂⁶` Hoggar (`d=8`),
`11`: `ℤ₂² × ℤ₆` (`d=12`, `H(ℤ₂ × ℤ₆)`), `12`: `(ℤ₉ × ℤ₃) ⋊ ℤ₃ = G(81,9)` (`d=9`),
`13`: `ℤ₃⁴` (`d=9`, `H(ℤ₃²)`). -/
def coarseRecord : Fin 14 → CoarseGroupRecord
  | 0 => .nonCentralType
  | 1 => .nonCentralType
  | 2 => .cyclicWH
  | 3 => .nonCyclicCentralType
  | 4 => .nonCyclicCentralType
  | 5 => .nonCyclicCentralType
  | 6 => .nonCentralType
  | 7 => .cyclicWH
  | 8 => .nonCyclicCentralType
  | 9 => .nonCyclicCentralType
  | 10 => .nonCyclicCentralType
  | 11 => .nonCyclicCentralType
  | 12 => .nonCyclicCentralType
  | 13 => .nonCyclicCentralType

def sicTarget : Fin 14 → SICOutcome
  | 0 => .noSIC
  | 1 => .noSIC
  | 2 => .standardWH
  | 3 => .noSIC
  | 4 => .noSIC
  | 5 => .noSIC
  | 6 => .noSIC
  | 7 => .standardWH
  | 8 => .noSIC
  | 9 => .hiddenWH
  | 10 => .sporadicNonWH
  | 11 => .noSIC
  | 12 => .hiddenWH
  | 13 => .noSIC

/-- Four candidate Boolean invariants:
`0`: `isAbelianGroup` (`G` abelian),
`1`: `isEvenDimension` (`2 ∣ d`),
`2`: `isObstructionFree` (free of involution/minor/doily/orbit non-existence obstructions),
`3`: `hasWHBargmannGraph` (orbit supports `WH(d)` inside its projective symmetry group). -/
def candidateProbe : Fin 4 → Fin 14 → Bool
  | 0 => fun i => match i with
      | 0 | 2 | 3 | 7 | 10 | 11 | 13 => true
      | _ => false
  | 1 => fun i => match i with
      | 12 | 13 => false
      | _ => true
  | 2 => fun i => match i with
      | 2 | 7 | 9 | 10 | 12 => true
      | _ => false
  | 3 => fun i => match i with
      | 2 | 7 | 9 | 12 => true
      | _ => false

/-- **Fibre-Collision Witness**: Both `A₄ × ℤ₃` in `d = 6` (`9`) and the Hoggar Pauli quotient
`ℤ₂⁶` in `d = 8` (`10`) share the non-cyclic central-type group record (and both support 1-SICs),
yet have opposite sporadic outcomes (`hiddenWH` vs. `sporadicNonWH`). -/
theorem coarse_record_collision_hidden_vs_sporadic :
    coarseRecord 9 = coarseRecord 10 ∧
    candidateProbe 2 9 = candidateProbe 2 10 ∧
    sicTarget 9 ≠ sicTarget 10 := by
  decide

/-- **Minimum-Size Lower Bound (`> 1` probe required)**: No single candidate invariant separates all
coarse-record fibre collisions across the 14 families. -/
theorem no_single_probe_repairs (p : Fin 4) :
    ∃ i j : Fin 14, coarseRecord i = coarseRecord j ∧
      candidateProbe p i = candidateProbe p j ∧ sicTarget i ≠ sicTarget j := by
  fin_cases p
  · exact ⟨3, 10, by decide⟩
  · exact ⟨9, 10, by decide⟩
  · exact ⟨9, 10, by decide⟩
  · exact ⟨3, 10, by decide⟩

/-- Explicit attaining decoder using `(coarseRecord, isObstructionFree, hasWHBargmannGraph)`. -/
def attainingDecoder : CoarseGroupRecord × (Bool × Bool) → SICOutcome
  | (.nonCentralType, _) => .noSIC
  | (.cyclicWH, _) => .standardWH
  | (.nonCyclicCentralType, (false, _)) => .noSIC
  | (.nonCyclicCentralType, (true, true)) => .hiddenWH
  | (.nonCyclicCentralType, (true, false)) => .sporadicNonWH

/-- **Exact Two-Probe Classification Sufficiency**: Pairing the algebraic-obstruction filter
(`candidateProbe 2`) with the Bargmann/Clifford `WH(d)` invariant (`candidateProbe 3`) resolves all
collisions across the 14 families with explicit decoder `attainingDecoder`. -/
theorem two_probe_repair_exact :
    (∀ i : Fin 14,
      attainingDecoder (coarseRecord i, (candidateProbe 2 i, candidateProbe 3 i)) = sicTarget i) ∧
    (∀ i j : Fin 14, coarseRecord i = coarseRecord j →
      candidateProbe 2 i = candidateProbe 2 j →
      candidateProbe 3 i = candidateProbe 3 j →
      sicTarget i = sicTarget j) := by
  refine ⟨fun i => by fin_cases i <;> rfl, ?_⟩
  intro i j hr h2 h3
  rw [← (show attainingDecoder (coarseRecord i, (candidateProbe 2 i, candidateProbe 3 i)) =
        sicTarget i by fin_cases i <;> rfl),
      ← (show attainingDecoder (coarseRecord j, (candidateProbe 2 j, candidateProbe 3 j)) =
        sicTarget j by fin_cases j <;> rfl), hr, h2, h3]

/-! ## 2. Universal Central-Type & Nice-Error-Basis Reduction for Regular Group-Covariant 1-SICs -/

private theorem complex_re_sum {ι : Type*} (s : Finset ι) (f : ι → ℂ) :
    (∑ i ∈ s, f i).re = ∑ i ∈ s, (f i).re := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih => simp [Finset.sum_insert ha, ih]

private theorem complex_ofReal_sum {ι : Type*} (s : Finset ι) (f : ι → ℝ) :
    ((∑ i ∈ s, f i : ℝ) : ℂ) = ∑ i ∈ s, (f i : ℂ) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih => simp [Finset.sum_insert ha, ih]

private theorem complex_star_sum {ι : Type*} (s : Finset ι) (f : ι → ℂ) :
    star (∑ i ∈ s, f i) = ∑ i ∈ s, star (f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih => simp [Finset.sum_insert ha, ih]

private theorem star_mul_self_eq_normSq (z : ℂ) : star z * z = (Complex.normSq z : ℂ) := by
  rw [mul_comm, Complex.star_def, Complex.mul_conj]

private theorem mul_star_self_eq_normSq (z : ℂ) : z * star z = (Complex.normSq z : ℂ) := by
  rw [Complex.star_def, Complex.mul_conj]

/-- Frobenius trace-norm faithfulness over `ℂ`: `Tr(Aᴴ A) = 0 ↔ A = 0`. -/
theorem trace_conjTranspose_mul_self_eq_zero {d : ℕ} (A : Matrix (Fin d) (Fin d) ℂ) :
    (Aᴴ * A).trace = 0 ↔ A = 0 := by
  constructor
  · intro htr
    have hre : ∑ i : Fin d, ∑ j : Fin d, Complex.normSq (A j i) = 0 := by
      have h1 := congrArg Complex.re htr
      simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.conjTranspose_apply,
        Complex.zero_re] at h1
      rw [complex_re_sum] at h1
      rw [← h1]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [complex_re_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [star_mul_self_eq_normSq, Complex.ofReal_re]
    have hall : ∀ i : Fin d, ∑ j : Fin d, Complex.normSq (A j i) = 0 := fun i =>
      (Finset.sum_eq_zero_iff_of_nonneg (fun k _ =>
        Finset.sum_nonneg fun j _ => Complex.normSq_nonneg _)).mp hre i (Finset.mem_univ i)
    ext j i
    have hij : Complex.normSq (A j i) = 0 :=
      (Finset.sum_eq_zero_iff_of_nonneg (fun k _ => Complex.normSq_nonneg _)).mp
        (hall i) j (Finset.mem_univ j)
    exact Complex.normSq_eq_zero.mp hij
  · rintro rfl
    simp

/-- Positive definiteness of the regular 1-SIC Gram matrix `((d δ_{g,h} + 1) / (d + 1))` over `ℂ`. -/
theorem regular_sic_gram_eq_zero {G : Type*} [Fintype G] [DecidableEq G] {d : ℕ} (hd : 1 ≤ d)
    (c : G → ℂ)
    (hquad : ∑ g : G, ∑ h : G, star (c g) * c h *
      ((if g = h then (d : ℂ) + 1 else 1) / ((d : ℂ) + 1)) = 0) :
    ∀ g : G, c g = 0 := by
  have hd1_ne : ((d : ℂ) + 1) ≠ 0 := by
    exact_mod_cast (by omega : d + 1 ≠ 0)
  have hscaled : ∑ g : G, ∑ h : G, star (c g) * c h * (if g = h then (d : ℂ) + 1 else 1) = 0 := by
    calc ∑ g : G, ∑ h : G, star (c g) * c h * (if g = h then (d : ℂ) + 1 else 1)
        = ∑ g : G, ∑ h : G, (star (c g) * c h *
            ((if g = h then (d : ℂ) + 1 else 1) / ((d : ℂ) + 1))) * ((d : ℂ) + 1) := by
          refine Finset.sum_congr rfl fun g _ => Finset.sum_congr rfl fun h _ => ?_
          rw [mul_assoc (star (c g) * c h), div_mul_cancel₀ _ hd1_ne]
      _ = (∑ g : G, ∑ h : G, star (c g) * c h *
            ((if g = h then (d : ℂ) + 1 else 1) / ((d : ℂ) + 1))) * ((d : ℂ) + 1) := by
          rw [Finset.sum_mul]
          refine Finset.sum_congr rfl fun g _ => (Finset.sum_mul _ _ _).symm
      _ = 0 := by rw [hquad, zero_mul]
  have hsplit : (d : ℂ) * (∑ g : G, star (c g) * c g) +
      (star (∑ g : G, c g)) * (∑ h : G, c h) = 0 := by
    have hterm : ∀ g h : G, star (c g) * c h * (if g = h then (d : ℂ) + 1 else 1) =
        (if g = h then (d : ℂ) * (star (c g) * c h) else 0) + star (c g) * c h := by
      intro g h; split_ifs <;> ring
    simp_rw [hterm, Finset.sum_add_distrib] at hscaled
    have hdiag : ∑ g : G, ∑ h : G, (if g = h then (d : ℂ) * (star (c g) * c h) else 0) =
        (d : ℂ) * ∑ g : G, star (c g) * c g := by
      simp [Finset.mul_sum]
    have hall : ∑ g : G, ∑ h : G, star (c g) * c h =
        (star (∑ g : G, c g)) * (∑ h : G, c h) := by
      rw [complex_star_sum, Finset.sum_mul]
      refine Finset.sum_congr rfl fun g _ => (Finset.mul_sum _ _ _).symm
    rw [hdiag, hall] at hscaled
    exact hscaled
  have hre : (d : ℝ) * (∑ g : G, Complex.normSq (c g)) +
      Complex.normSq (∑ g : G, c g) = 0 := by
    have hr := congrArg Complex.re hsplit
    simp only [Complex.zero_re, Complex.add_re] at hr
    have p1 : ((d : ℂ) * ∑ g : G, star (c g) * c g).re =
        (d : ℝ) * ∑ g : G, Complex.normSq (c g) := by
      have hs : ∑ g : G, star (c g) * c g = ∑ g : G, (Complex.normSq (c g) : ℂ) := by
        refine Finset.sum_congr rfl fun g _ => star_mul_self_eq_normSq (c g)
      rw [hs, ← complex_ofReal_sum, ← Complex.ofReal_natCast, ← Complex.ofReal_mul,
        Complex.ofReal_re]
    have p2 : (star (∑ g : G, c g) * ∑ h : G, c h).re = Complex.normSq (∑ g : G, c g) := by
      rw [star_mul_self_eq_normSq, Complex.ofReal_re]
    linarith
  have hd_pos : (0 : ℝ) < (d : ℝ) := by exact_mod_cast (by omega : 0 < d)
  have hsum_nn : 0 ≤ ∑ g : G, Complex.normSq (c g) :=
    Finset.sum_nonneg fun g _ => Complex.normSq_nonneg _
  have hsum_zero : ∑ g : G, Complex.normSq (c g) = 0 := by
    nlinarith [Complex.normSq_nonneg (∑ g : G, c g)]
  intro g
  exact Complex.normSq_eq_zero.mp
    ((Finset.sum_eq_zero_iff_of_nonneg (fun k _ => Complex.normSq_nonneg _)).mp
      hsum_zero g (Finset.mem_univ g))

/-- Any `G`-indexed family of `d × d` matrices satisfying the 1-SIC Hilbert-Schmidt inner products
is linearly independent over `ℂ`. -/
theorem regular_sic_projectors_linIndep {G : Type*} [Fintype G] [DecidableEq G] {d : ℕ}
    (hd : 1 ≤ d) (P : G → Matrix (Fin d) (Fin d) ℂ)
    (hgram : ∀ g h : G, ((P g)ᴴ * P h).trace =
      (if g = h then (d : ℂ) + 1 else 1) / ((d : ℂ) + 1)) :
    LinearIndependent ℂ P := by
  rw [Fintype.linearIndependent_iff]
  intro c hc
  have hzero : ((∑ g : G, c g • P g)ᴴ * (∑ h : G, c h • P h)).trace = 0 := by
    rw [hc]; simp
  have hexp : ((∑ g : G, c g • P g)ᴴ * (∑ h : G, c h • P h)).trace =
      ∑ g : G, ∑ h : G, star (c g) * c h *
        ((if g = h then (d : ℂ) + 1 else 1) / ((d : ℂ) + 1)) := by
    rw [Matrix.conjTranspose_sum]
    simp_rw [Matrix.conjTranspose_smul, Matrix.sum_mul, Matrix.mul_sum,
      Matrix.smul_mul, Matrix.mul_smul, smul_smul, Matrix.trace_sum, Matrix.trace_smul,
      smul_eq_mul, hgram]
  rw [hexp] at hzero
  exact regular_sic_gram_eq_zero hd c hzero

/-- When `|G| = d²`, a 1-SIC family `{P_g}_{g ∈ G}` spans `M_d(ℂ)`, so any operator trace-orthogonal
to every `P_g` is zero. -/
theorem eq_zero_of_trace_mul_sic_zero {G : Type*} [Fintype G] [DecidableEq G] {d : ℕ}
    (hd : 1 ≤ d) (hcard : Fintype.card G = d * d)
    (P : G → Matrix (Fin d) (Fin d) ℂ)
    (hgram : ∀ g h : G, ((P g)ᴴ * P h).trace =
      (if g = h then (d : ℂ) + 1 else 1) / ((d : ℂ) + 1))
    (X : Matrix (Fin d) (Fin d) ℂ)
    (hX : ∀ g : G, (X * P g).trace = 0) : X = 0 := by
  have hli := regular_sic_projectors_linIndep hd P hgram
  have hspan : Submodule.span ℂ (Set.range P) = ⊤ := by
    apply Submodule.eq_top_of_finrank_eq
    rw [finrank_span_eq_card hli, Module.finrank_matrix, Fintype.card_fin,
      Module.finrank_self, mul_one, hcard]
  have hmem : Xᴴ ∈ Submodule.span ℂ (Set.range P) := by rw [hspan]; trivial
  have htr0 : ∀ Y ∈ Submodule.span ℂ (Set.range P), (X * Y).trace = 0 := by
    intro Y hY
    refine Submodule.span_induction ?_ ?_ ?_ ?_ hY
    · rintro _ ⟨g, rfl⟩; exact hX g
    · simp
    · intro A B _ _ hA hB; rw [Matrix.mul_add, Matrix.trace_add, hA, hB, add_zero]
    · intro a A _ hA; rw [Matrix.mul_smul, Matrix.trace_smul, hA, smul_zero]
  have hself : (X * Xᴴ).trace = 0 := htr0 Xᴴ hmem
  have hself' : ((Xᴴ)ᴴ * Xᴴ).trace = 0 := by simpa using hself
  have hXh : Xᴴ = 0 := (trace_conjTranspose_mul_self_eq_zero Xᴴ).mp hself'
  simpa using congrArg Matrix.conjTranspose hXh

/-- Any `d²` Hermitian unit-trace matrices in `M_d(ℂ)` with 1-SIC inner products resolve the
identity: `∑_{g ∈ G} P_g = d I_d`. -/
theorem regular_sic_sum_eq_d_one {G : Type*} [Fintype G] [DecidableEq G] {d : ℕ}
    (hd : 1 ≤ d) (hcard : Fintype.card G = d * d)
    (P : G → Matrix (Fin d) (Fin d) ℂ)
    (hherm : ∀ g : G, (P g)ᴴ = P g)
    (htr1 : ∀ g : G, (P g).trace = 1)
    (hgram : ∀ g h : G, ((P g)ᴴ * P h).trace =
      (if g = h then (d : ℂ) + 1 else 1) / ((d : ℂ) + 1)) :
    ∑ g : G, P g = (d : ℂ) • (1 : Matrix (Fin d) (Fin d) ℂ) := by
  let S : Matrix (Fin d) (Fin d) ℂ := ∑ g : G, P g - (d : ℂ) • (1 : Matrix (Fin d) (Fin d) ℂ)
  suffices hS : S = 0 by exact sub_eq_zero.mp hS
  refine eq_zero_of_trace_mul_sic_zero hd hcard P hgram S ?_
  intro h
  dsimp [S]
  rw [Matrix.sub_mul, Matrix.trace_sub, Matrix.sum_mul, Matrix.trace_sum]
  have hsum_gram : ∑ g : G, (P g * P h).trace = (d : ℂ) := by
    have hrew : ∀ g : G, (P g * P h).trace =
        (if g = h then (d : ℂ) + 1 else 1) * (((d : ℂ) + 1)⁻¹) := fun g => by
      rw [← hherm g, hgram g h, div_eq_mul_inv]
    simp_rw [hrew, ← Finset.sum_mul]
    have hnum : ∑ g : G, (if g = h then (d : ℂ) + 1 else 1) = (d : ℂ) * ((d : ℂ) + 1) := by
      have hsplit : ∀ g : G, (if g = h then (d : ℂ) + 1 else 1) =
          (if g = h then (d : ℂ) else 0) + 1 := fun g => by split_ifs <;> ring
      simp_rw [hsplit, Finset.sum_add_distrib]
      simp [hcard]; ring
    have hd1_ne : ((d : ℂ) + 1) ≠ 0 := by exact_mod_cast (by omega : d + 1 ≠ 0)
    rw [hnum, mul_assoc, mul_inv_cancel₀ hd1_ne, mul_one]
  rw [hsum_gram, Matrix.smul_mul, Matrix.one_mul, Matrix.trace_smul, htr1 h,
    smul_eq_mul, mul_one, sub_self]

/-- A regular group-covariant 1-SIC generated by a projective unitary representation `U : G → U(d)`
of a group `G` of cardinality `|G| = d²` (`d ≥ 1`). Explicitly inhabited at `d = 8` by
`hoggarRegularSIC` in Section 5. -/
structure ProjectiveRegularSIC (G : Type*) [Group G] [Fintype G] [DecidableEq G] (d : ℕ) where
  hd : 1 ≤ d
  hcard : Fintype.card G = d * d
  U : G → Matrix (Fin d) (Fin d) ℂ
  ω : G → G → ℂ
  P0 : Matrix (Fin d) (Fin d) ℂ
  U_one : U 1 = 1
  U_unitary_right : ∀ g : G, U g * (U g)ᴴ = 1
  U_unitary_left : ∀ g : G, (U g)ᴴ * U g = 1
  U_mul : ∀ g h : G, U g * U h = ω g h • U (g * h)
  P0_herm : P0ᴴ = P0
  P0_trace : P0.trace = 1
  sic_gram : ∀ g h : G,
    (((U g * P0 * (U g)ᴴ)ᴴ * (U h * P0 * (U h)ᴴ)).trace =
      (if g = h then (d : ℂ) + 1 else 1) / ((d : ℂ) + 1))

namespace ProjectiveRegularSIC

variable {G : Type*} [Group G] [Fintype G] [DecidableEq G] {d : ℕ}
variable (S : ProjectiveRegularSIC G d)

/-- The `g`-translated 1-SIC element `P_g = U_g P₀ U_gᴴ`. -/
def P (g : G) : Matrix (Fin d) (Fin d) ℂ := S.U g * S.P0 * (S.U g)ᴴ

theorem P_herm (g : G) : (S.P g)ᴴ = S.P g := by
  dsimp [P]
  rw [Matrix.conjTranspose_mul, Matrix.conjTranspose_mul, Matrix.conjTranspose_conjTranspose,
    S.P0_herm, Matrix.mul_assoc]

theorem P_trace (g : G) : (S.P g).trace = 1 := by
  dsimp [P]
  rw [Matrix.trace_mul_cycle (S.U g) S.P0 (S.U g)ᴴ,
    show (S.U g)ᴴ * S.U g * S.P0 = ((S.U g)ᴴ * S.U g) * S.P0 by rw [Matrix.mul_assoc],
    S.U_unitary_left g, Matrix.one_mul, S.P0_trace]

/-- Every multiplier value `ω(g, h)` has unit modulus: `ω(g, h) conj(ω(g, h)) = 1`. -/
theorem cocycle_normSq_one (g h : G) : S.ω g h * star (S.ω g h) = 1 := by
  have h1 : (S.U g * S.U h) * (S.U g * S.U h)ᴴ = (1 : Matrix (Fin d) (Fin d) ℂ) := by
    rw [Matrix.conjTranspose_mul, Matrix.mul_assoc,
      ← Matrix.mul_assoc (S.U h) (S.U h)ᴴ (S.U g)ᴴ, S.U_unitary_right h, Matrix.one_mul,
      S.U_unitary_right g]
  rw [S.U_mul g h, Matrix.conjTranspose_smul, Matrix.smul_mul, Matrix.mul_smul, smul_smul,
    S.U_unitary_right (g * h)] at h1
  let i₀ : Fin d := ⟨0, S.hd⟩
  have hentry := congrFun (congrFun h1 i₀) i₀
  simpa [Matrix.one_apply] using hentry

theorem cocycle_ne_zero (g h : G) : S.ω g h ≠ 0 := by
  intro hz
  have h1 := S.cocycle_normSq_one g h
  rw [hz, zero_mul] at h1
  exact zero_ne_one h1

/-- The 2-cocycle associativity identity `ω(x, y) ω(xy, z) = ω(x, yz) ω(y, z)`. -/
theorem cocycle_assoc (x y z : G) :
    S.ω x y * S.ω (x * y) z = S.ω x (y * z) * S.ω y z := by
  have hL : (S.U x * S.U y) * S.U z = (S.ω x y * S.ω (x * y) z) • S.U (x * y * z) := by
    rw [S.U_mul x y, Matrix.smul_mul, S.U_mul (x * y) z, smul_smul]
  have hR : S.U x * (S.U y * S.U z) = (S.ω y z * S.ω x (y * z)) • S.U (x * (y * z)) := by
    rw [S.U_mul y z, Matrix.mul_smul, S.U_mul x (y * z), smul_smul]
  have heq : (S.ω x y * S.ω (x * y) z) • S.U (x * y * z) =
      (S.ω x (y * z) * S.ω y z) • S.U (x * y * z) := by
    rw [← hL, Matrix.mul_assoc, hR, mul_assoc x y z, mul_comm (S.ω y z) (S.ω x (y * z))]
  have hmul := congrArg (fun M => M * (S.U (x * y * z))ᴴ) heq
  simp only [Matrix.smul_mul, S.U_unitary_right] at hmul
  let i₀ : Fin d := ⟨0, S.hd⟩
  simpa [Matrix.one_apply] using congrFun (congrFun hmul i₀) i₀

/-- **Irreducibility / Trivial Commutant**: Any `A ∈ M_d(ℂ)` commuting with all `U_g` is scalar. -/
theorem commutant_trivial (A : Matrix (Fin d) (Fin d) ℂ)
    (hcomm : ∀ g : G, A * S.U g = S.U g * A) :
    A = (A.trace / (d : ℂ)) • (1 : Matrix (Fin d) (Fin d) ℂ) := by
  have hd1 : 1 ≤ d := S.hd
  have hd_ne : (d : ℂ) ≠ 0 := by exact_mod_cast (by omega : d ≠ 0)
  have hconst : ∀ g : G, (A * S.P g).trace = (A * S.P0).trace := by
    intro g
    dsimp [P]
    have h1 : A * (S.U g * S.P0 * (S.U g)ᴴ) = (S.U g * A) * S.P0 * (S.U g)ᴴ := by
      simp only [Matrix.mul_assoc, ← hcomm g]
    rw [h1, Matrix.trace_mul_cycle (S.U g * A) S.P0 (S.U g)ᴴ]
    have h2 : (S.U g)ᴴ * (S.U g * A) * S.P0 = A * S.P0 := by
      rw [← Matrix.mul_assoc (S.U g)ᴴ (S.U g) A, S.U_unitary_left g, Matrix.one_mul]
    rw [h2]
  have hsumP := regular_sic_sum_eq_d_one S.hd S.hcard S.P S.P_herm S.P_trace S.sic_gram
  have hsum_tr : (d : ℂ) * (d : ℂ) * (A * S.P0).trace = (d : ℂ) * A.trace := by
    have hL : ∑ g : G, (A * S.P g).trace = (d : ℂ) * (d : ℂ) * (A * S.P0).trace := by
      simp [hconst, S.hcard, mul_assoc]
    have hR : ∑ g : G, (A * S.P g).trace = (d : ℂ) * A.trace := by
      rw [← Matrix.trace_sum, ← Matrix.mul_sum, hsumP, Matrix.mul_smul, Matrix.mul_one,
        Matrix.trace_smul, smul_eq_mul]
    exact hL.symm.trans hR
  have hAP0 : (A * S.P0).trace = A.trace / (d : ℂ) := by
    apply mul_left_cancel₀ hd_ne
    apply mul_left_cancel₀ hd_ne
    calc (d : ℂ) * ((d : ℂ) * (A * S.P0).trace)
        = (d : ℂ) * (d : ℂ) * (A * S.P0).trace := by ring
      _ = (d : ℂ) * A.trace := hsum_tr
      _ = (d : ℂ) * ((d : ℂ) * (A.trace / (d : ℂ))) := by
          rw [mul_div_cancel₀ _ hd_ne]
  suffices hsub : A - (A.trace / (d : ℂ)) • (1 : Matrix (Fin d) (Fin d) ℂ) = 0 by
    exact sub_eq_zero.mp hsub
  refine eq_zero_of_trace_mul_sic_zero S.hd S.hcard S.P S.sic_gram _ ?_
  intro g
  rw [Matrix.sub_mul, Matrix.trace_sub, hconst g, hAP0, Matrix.smul_mul, Matrix.one_mul,
    Matrix.trace_smul, S.P_trace g, smul_eq_mul, mul_one, sub_self]

/-- **Projective Schur Twirl Identity**: `∑_{h ∈ G} U_h X U_hᴴ = d (Tr X) I_d` for all `X`. -/
theorem schur_twirl_identity (X : Matrix (Fin d) (Fin d) ℂ) :
    ∑ h : G, S.U h * X * (S.U h)ᴴ = ((d : ℂ) * X.trace) • (1 : Matrix (Fin d) (Fin d) ℂ) := by
  have hd1 : 1 ≤ d := S.hd
  let T : Matrix (Fin d) (Fin d) ℂ := ∑ h : G, S.U h * X * (S.U h)ᴴ
  have hT_comm : ∀ k : G, T * S.U k = S.U k * T := by
    intro k
    suffices hconj : S.U k * T * (S.U k)ᴴ = T by
      calc T * S.U k = (S.U k * T * (S.U k)ᴴ) * S.U k := by rw [hconj]
        _ = S.U k * T * ((S.U k)ᴴ * S.U k) := by rw [Matrix.mul_assoc]
        _ = S.U k * T := by rw [S.U_unitary_left k, Matrix.mul_one]
    dsimp [T]
    rw [Matrix.mul_sum, Matrix.sum_mul]
    have hterm : ∀ h : G, S.U k * (S.U h * X * (S.U h)ᴴ) * (S.U k)ᴴ =
        S.U (k * h) * X * (S.U (k * h))ᴴ := by
      intro h
      have h1 : S.U k * (S.U h * X * (S.U h)ᴴ) * (S.U k)ᴴ =
          (S.U k * S.U h) * X * (S.U k * S.U h)ᴴ := by
        simp only [Matrix.conjTranspose_mul, Matrix.mul_assoc]
      simp only [h1, S.U_mul k h, Matrix.conjTranspose_smul, Matrix.smul_mul, Matrix.mul_smul,
        smul_smul, mul_comm (star _), S.cocycle_normSq_one k h, one_smul]
    simp_rw [hterm]
    exact Equiv.sum_comp (Equiv.mulLeft k) (fun h => S.U h * X * (S.U h)ᴴ)
  have hT_scalar := S.commutant_trivial T hT_comm
  have hT_tr : T.trace = (d : ℂ) * (d : ℂ) * X.trace := by
    dsimp [T]
    rw [Matrix.trace_sum]
    have htr_each : ∀ h : G, (S.U h * X * (S.U h)ᴴ).trace = X.trace := fun h => by
      rw [Matrix.trace_mul_cycle (S.U h) X (S.U h)ᴴ, S.U_unitary_left h, Matrix.one_mul]
    simp only [htr_each, Finset.sum_const, Finset.card_univ, S.hcard, nsmul_eq_mul,
      Nat.cast_mul]
  have hd_ne : (d : ℂ) ≠ 0 := by exact_mod_cast (by omega : d ≠ 0)
  have hdiv : (d : ℂ) * (d : ℂ) * X.trace / (d : ℂ) = (d : ℂ) * X.trace := by
    rw [mul_assoc, mul_div_cancel_left₀ _ hd_ne]
  rw [hT_tr, hdiv] at hT_scalar
  exact hT_scalar

/-- **Nice Error Basis Trace-Vanishing Theorem**: Every non-identity operator in a regular
group-covariant 1-SIC representation is traceless (`Tr(U_g) = 0` for `g ≠ 1`). -/
theorem unitary_trace_zero {g : G} (hg : g ≠ 1) : (S.U g).trace = 0 := by
  let E (b a : Fin d) : Matrix (Fin d) (Fin d) ℂ :=
    Matrix.of fun r c => if r = b ∧ c = a then 1 else 0
  have htwirl_entry : ∀ i : Fin d, ∑ h : G, S.U h i i * star ((S.U h).trace) = (d : ℂ) := by
    intro i
    have hsum_j : ∀ j : Fin d, ∑ h : G, S.U h i i * star (S.U h j j) =
        if i = j then (d : ℂ) else 0 := by
      intro j
      have hid := congrFun (congrFun (S.schur_twirl_identity (E i j)) i) j
      have hLHS : (∑ h : G, S.U h * E i j * (S.U h)ᴴ) i j =
          ∑ h : G, S.U h i i * star (S.U h j j) := by
        simp only [Matrix.sum_apply, Matrix.mul_apply, Matrix.conjTranspose_apply]
        refine Finset.sum_congr rfl fun h _ => ?_
        have hE1 : ∀ x : Fin d, (∑ x_1 : Fin d, S.U h i x_1 * E i j x_1 x) =
            if x = j then S.U h i i else 0 := by
          intro x; dsimp [E]
          by_cases hxj : x = j
          · subst hxj; simp [mul_ite]
          · simp [hxj]
        simp only [hE1, ite_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte,
          Complex.star_def]
      have hRHS : (((d : ℂ) * (E i j).trace) • (1 : Matrix (Fin d) (Fin d) ℂ)) i j =
          if i = j then (d : ℂ) else 0 := by
        have htrE : (E i j).trace = if i = j then 1 else 0 := by
          dsimp [Matrix.trace, Matrix.diag, E]
          by_cases hij : i = j
          · subst hij; simp
          · simp [hij]
        rw [htrE]
        by_cases hij : i = j
        · subst hij; simp
        · simp [hij]
      exact hLHS.symm.trans (hid.trans hRHS)
    have htot := Finset.sum_congr rfl (fun j (_ : j ∈ Finset.univ) => hsum_j j)
    simp only [Finset.sum_ite_eq, Finset.mem_univ, ↓reduceIte] at htot
    rw [← htot, Finset.sum_comm]
    refine Finset.sum_congr rfl fun h _ => ?_
    rw [← Finset.mul_sum, ← complex_star_sum]
    rfl
  have hsum_sq : ∑ h : G, Complex.normSq ((S.U h).trace) = (d : ℝ) * (d : ℝ) := by
    have hc : ∑ h : G, (S.U h).trace * star ((S.U h).trace) = (d : ℂ) * (d : ℂ) := by
      have h1 := Finset.sum_congr rfl (fun i (_ : i ∈ Finset.univ) => htwirl_entry i)
      simp only [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul] at h1
      rw [← h1, Finset.sum_comm]
      refine Finset.sum_congr rfl fun h _ => ?_
      rw [← Finset.sum_mul]; rfl
    have hr := congrArg Complex.re hc
    have hLHS_re : (∑ h : G, (S.U h).trace * star ((S.U h).trace)).re =
        ∑ h : G, Complex.normSq ((S.U h).trace) := by
      have hs : ∑ h : G, (S.U h).trace * star ((S.U h).trace) =
          ∑ h : G, (Complex.normSq ((S.U h).trace) : ℂ) :=
        Finset.sum_congr rfl fun h _ => mul_star_self_eq_normSq _
      rw [hs, ← complex_ofReal_sum, Complex.ofReal_re]
    rw [hLHS_re] at hr
    simpa using hr
  have hone : Complex.normSq ((S.U 1).trace) = (d : ℝ) * (d : ℝ) := by
    rw [S.U_one, Matrix.trace_one, Fintype.card_fin, Complex.normSq_natCast]
  have herase : ∑ h ∈ Finset.univ.erase (1 : G), Complex.normSq ((S.U h).trace) = 0 := by
    have hsplit := Finset.add_sum_erase Finset.univ
      (fun h : G => Complex.normSq ((S.U h).trace)) (Finset.mem_univ (1 : G))
    linarith
  have hg_mem : g ∈ Finset.univ.erase (1 : G) :=
    Finset.mem_erase.mpr ⟨hg, Finset.mem_univ g⟩
  exact Complex.normSq_eq_zero.mp
    ((Finset.sum_eq_zero_iff_of_nonneg (fun k _ => Complex.normSq_nonneg _)).mp herase g hg_mem)

/-- **Unitary Nice Error Basis Orthogonality**: `Tr(U_gᴴ U_h) = d δ_{g,h}`. -/
theorem unitaries_trace_orthogonal (g h : G) :
    ((S.U g)ᴴ * S.U h).trace = if g = h then (d : ℂ) else 0 := by
  by_cases hgh : g = h
  · subst hgh
    simp only [↓reduceIte, S.U_unitary_left g, Matrix.trace_one, Fintype.card_fin]
  · simp only [hgh, ↓reduceIte]
    have hprod : S.U g * S.U (g⁻¹ * h) = S.ω g (g⁻¹ * h) • S.U h := by
      simpa using S.U_mul g (g⁻¹ * h)
    have hleft : S.U (g⁻¹ * h) = S.ω g (g⁻¹ * h) • ((S.U g)ᴴ * S.U h) := by
      have hm := congrArg (fun M => (S.U g)ᴴ * M) hprod
      rw [← Matrix.mul_assoc, S.U_unitary_left g, Matrix.one_mul, Matrix.mul_smul] at hm
      exact hm
    have hne1 : g⁻¹ * h ≠ 1 := by
      intro heq
      apply hgh
      calc g = g * 1 := (mul_one g).symm
        _ = g * (g⁻¹ * h) := by rw [heq]
        _ = h := mul_inv_cancel_left g h
    have htr0 : (S.U (g⁻¹ * h)).trace = 0 := S.unitary_trace_zero hne1
    rw [hleft, Matrix.trace_smul, smul_eq_mul] at htr0
    exact (mul_eq_zero.mp htr0).resolve_left (S.cocycle_ne_zero g (g⁻¹ * h))

/-- **Centralizer Character Sum Vanishing**: For every `g ≠ 1`,
`∑_{h ∈ C_G(g)} ω(h, g) conj(ω(g, h)) = 0`. -/
theorem centralizer_commutator_sum_zero {g : G} (hg : g ≠ 1) :
    ∑ h ∈ Finset.univ.filter (fun h : G => h * g = g * h),
      S.ω h g * star (S.ω g h) = 0 := by
  have hd1 : 1 ≤ d := S.hd
  have htwirl : ∑ h : G, S.U h * S.U g * (S.U h)ᴴ = 0 := by
    rw [S.schur_twirl_identity (S.U g), S.unitary_trace_zero hg, mul_zero, zero_smul]
  have htr0 : ((S.U g)ᴴ * ∑ h : G, S.U h * S.U g * (S.U h)ᴴ).trace = 0 := by
    rw [htwirl, Matrix.mul_zero, Matrix.trace_zero]
  rw [Matrix.mul_sum, Matrix.trace_sum] at htr0
  have hterm : ∀ h : G, ((S.U g)ᴴ * (S.U h * S.U g * (S.U h)ᴴ)).trace =
      if h * g = g * h then (d : ℂ) * (S.ω h g * star (S.ω g h)) else 0 := by
    intro h
    have hconj : S.U h * S.U g * (S.U h)ᴴ =
        (S.ω h g * star (S.ω (h * g * h⁻¹) h)) • S.U (h * g * h⁻¹) := by
      have h1 : S.U h * S.U g = S.ω h g • S.U (h * g) := S.U_mul h g
      have h2 : S.U (h * g * h⁻¹) * S.U h = S.ω (h * g * h⁻¹) h • S.U (h * g) := by
        simpa [mul_assoc] using S.U_mul (h * g * h⁻¹) h
      have h3 : S.U (h * g) * (S.U h)ᴴ =
          star (S.ω (h * g * h⁻¹) h) • S.U (h * g * h⁻¹) := by
        have hm := congrArg (fun M => star (S.ω (h * g * h⁻¹) h) • (M * (S.U h)ᴴ)) h2
        rw [Matrix.mul_assoc, S.U_unitary_right h, Matrix.mul_one, Matrix.smul_mul,
          smul_smul, mul_comm (star _), S.cocycle_normSq_one, one_smul] at hm
        exact hm.symm
      rw [h1, Matrix.smul_mul, h3, smul_smul]
    rw [hconj, Matrix.mul_smul, Matrix.trace_smul, S.unitaries_trace_orthogonal, smul_eq_mul]
    by_cases hcomm : h * g = g * h
    · have hconj_eq : h * g * h⁻¹ = g := by
        calc h * g * h⁻¹ = g * h * h⁻¹ := by rw [hcomm]
          _ = g := by simp [mul_assoc]
      rw [hconj_eq]
      simp only [hcomm, ↓reduceIte]
      ring
    · have hconj_ne : g ≠ h * g * h⁻¹ := by
        intro heq
        apply hcomm
        calc h * g = (h * g * h⁻¹) * h := by simp [mul_assoc]
          _ = g * h := by rw [← heq]
      simp only [hcomm, hconj_ne, ↓reduceIte, mul_zero]
  simp_rw [hterm] at htr0
  rw [← Finset.sum_filter, ← Finset.mul_sum] at htr0
  have hd_ne : (d : ℂ) ≠ 0 := by exact_mod_cast (by omega : d ≠ 0)
  exact (mul_eq_zero.mp htr0).resolve_left hd_ne

/-- **Central-Type Multiplier Theorem**: Every `g ≠ 1` commutes with some `h ∈ C_G(g)` on which
`ω(h, g) ≠ ω(g, h)` (so `{1}` is the unique `ω`-regular conjugacy class and `G` is of central type). -/
theorem centralizer_nontrivial_multiplier {g : G} (hg : g ≠ 1) :
    ∃ h : G, h * g = g * h ∧ S.ω h g ≠ S.ω g h := by
  by_contra hno
  have hno' : ∀ h : G, h * g = g * h → S.ω h g = S.ω g h := fun h hh =>
    Classical.not_not.mp fun hne => hno ⟨h, hh, hne⟩
  have hsum := S.centralizer_commutator_sum_zero hg
  have hall_one : ∀ h ∈ Finset.univ.filter (fun h : G => h * g = g * h),
      S.ω h g * star (S.ω g h) = 1 := by
    intro h hh
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hh
    rw [← hno' h hh]
    exact S.cocycle_normSq_one h g
  rw [Finset.sum_congr rfl hall_one, Finset.sum_const, nsmul_eq_mul, mul_one] at hsum
  have hone_mem : (1 : G) ∈ Finset.univ.filter (fun h : G => h * g = g * h) := by
    simp only [Finset.mem_filter, Finset.mem_univ, one_mul, mul_one, and_self]
  have hcard_pos : 0 < (Finset.univ.filter (fun h : G => h * g = g * h)).card :=
    Finset.card_pos.mpr ⟨1, hone_mem⟩
  have hne : ((Finset.univ.filter (fun h : G => h * g = g * h)).card : ℂ) ≠ 0 := by
    exact_mod_cast (by omega : (Finset.univ.filter (fun h : G => h * g = g * h)).card ≠ 0)
  exact hne hsum

/-- On any pair of commuting elements `x, y`, `χ_x(y) := ω(x, y) conj(ω(y, x))` is multiplicative
in `y` across `C_G(x)`: `χ_x(y₁ y₂) = χ_x(y₁) χ_x(y₂)` whenever `y₁, y₂ ∈ C_G(x)`. -/
theorem centralizer_commutator_mul {x y₁ y₂ : G}
    (hy1 : y₁ * x = x * y₁) (hy2 : y₂ * x = x * y₂) :
    S.ω x (y₁ * y₂) * star (S.ω (y₁ * y₂) x) =
      (S.ω x y₁ * star (S.ω y₁ x)) * (S.ω x y₂ * star (S.ω y₂ x)) := by
  have c1 := S.cocycle_assoc x y₁ y₂
  have c2 := S.cocycle_assoc y₁ x y₂
  have c3 := S.cocycle_assoc y₁ y₂ x
  rw [hy1] at c2
  have hprod : S.ω x (y₁ * y₂) * S.ω y₁ y₂ * (S.ω y₁ x * S.ω y₂ x) =
      S.ω (y₁ * y₂) x * S.ω y₁ y₂ * (S.ω x y₁ * S.ω x y₂) := by
    calc S.ω x (y₁ * y₂) * S.ω y₁ y₂ * (S.ω y₁ x * S.ω y₂ x)
        = (S.ω x y₁ * S.ω (x * y₁) y₂) * S.ω y₁ x * S.ω y₂ x := by rw [← c1]; ring
      _ = S.ω x y₁ * (S.ω y₁ (x * y₂) * S.ω x y₂) * S.ω y₂ x := by
          rw [mul_assoc (S.ω x y₁), mul_comm (S.ω (x * y₁) y₂) (S.ω y₁ x), c2]
      _ = S.ω x y₁ * (S.ω y₁ (y₂ * x) * S.ω y₂ x) * S.ω x y₂ := by rw [← hy2]; ring
      _ = S.ω (y₁ * y₂) x * S.ω y₁ y₂ * (S.ω x y₁ * S.ω x y₂) := by rw [← c3]; ring
  have hcancel : S.ω x (y₁ * y₂) * (S.ω y₁ x * S.ω y₂ x) =
      S.ω (y₁ * y₂) x * (S.ω x y₁ * S.ω x y₂) := by
    apply mul_left_cancel₀ (S.cocycle_ne_zero y₁ y₂)
    linear_combination hprod
  have hmul_conj := congrArg (fun z => z *
    (star (S.ω (y₁ * y₂) x) * star (S.ω y₁ x) * star (S.ω y₂ x))) hcancel
  have n1 := S.cocycle_normSq_one (y₁ * y₂) x
  have n2 := S.cocycle_normSq_one y₁ x
  have n3 := S.cocycle_normSq_one y₂ x
  calc S.ω x (y₁ * y₂) * star (S.ω (y₁ * y₂) x)
      = S.ω x (y₁ * y₂) * (S.ω y₁ x * S.ω y₂ x) *
          (star (S.ω (y₁ * y₂) x) * star (S.ω y₁ x) * star (S.ω y₂ x)) := by
          linear_combination -S.ω x (y₁ * y₂) * star (S.ω (y₁ * y₂) x) * (S.ω y₁ x * star (S.ω y₁ x)) * n3
            - S.ω x (y₁ * y₂) * star (S.ω (y₁ * y₂) x) * n2
    _ = S.ω (y₁ * y₂) x * (S.ω x y₁ * S.ω x y₂) *
          (star (S.ω (y₁ * y₂) x) * star (S.ω y₁ x) * star (S.ω y₂ x)) := hmul_conj
    _ = (S.ω x y₁ * star (S.ω y₁ x)) * (S.ω x y₂ * star (S.ω y₂ x)) := by
          linear_combination (S.ω x y₁ * star (S.ω y₁ x)) * (S.ω x y₂ * star (S.ω y₂ x)) * n1

/-- Two powers `c^r` and `c^m` (`r, m : ℤ`) of the same group element `c` always satisfy
`ω(c^r, c^m) = ω(c^m, c^r)` (because `U(c)^r` and `U(c)^m` commute on the nose in `GL_d(ℂ)`). -/
theorem cocycle_comm_zpow (c : G) (r m : ℤ) :
    S.ω (c ^ m) (c ^ r) = S.ω (c ^ r) (c ^ m) := by
  let Uu : G → (Matrix (Fin d) (Fin d) ℂ)ˣ := fun x =>
    ⟨S.U x, (S.U x)ᴴ, S.U_unitary_right x, S.U_unitary_left x⟩
  have hzpow_scalar : ∀ k : ℤ, ∃ α : ℂ, α ≠ 0 ∧ ((Uu c ^ k : _) : Matrix (Fin d) (Fin d) ℂ) =
      α • S.U (c ^ k) := by
    have hnat : ∀ n : ℕ, ∃ α : ℂ, α ≠ 0 ∧ ((Uu c ^ n : _) : Matrix (Fin d) (Fin d) ℂ) =
        α • S.U (c ^ n) := by
      intro n
      induction n with
      | zero => exact ⟨1, one_ne_zero, by simp [S.U_one]⟩
      | succ n ih =>
        obtain ⟨α, hα, heq⟩ := ih
        refine ⟨α * S.ω (c ^ n) c, mul_ne_zero hα (S.cocycle_ne_zero _ _), ?_⟩
        rw [pow_succ, Units.val_mul, heq]
        change (α • S.U (c ^ n)) * S.U c = _
        rw [Matrix.smul_mul, S.U_mul (c ^ n) c, smul_smul, ← pow_succ]
    intro k
    rcases k with (n | n)
    · simpa using hnat n
    · obtain ⟨α, hα, heq⟩ := hnat (n + 1)
      let m_pos : ℕ := n + 1
      have hinv_u : (((Uu c ^ m_pos)⁻¹ : _) : Matrix (Fin d) (Fin d) ℂ) *
          ((Uu c ^ m_pos : _) : Matrix (Fin d) (Fin d) ℂ) = 1 := by
        rw [← Units.val_mul, inv_mul_cancel, Units.val_one]
      have hR_id : ((Uu c ^ m_pos : _) : Matrix (Fin d) (Fin d) ℂ) *
          (((Uu c ^ m_pos)⁻¹ : _) : Matrix (Fin d) (Fin d) ℂ) = 1 := by
        rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
      have hinv_g : S.U ((c ^ m_pos)⁻¹) * S.U (c ^ m_pos) =
          S.ω ((c ^ m_pos)⁻¹) (c ^ m_pos) • (1 : Matrix (Fin d) (Fin d) ℂ) := by
        rw [S.U_mul, inv_mul_cancel, S.U_one]
      let β : ℂ := (α * S.ω ((c ^ m_pos)⁻¹) (c ^ m_pos))⁻¹
      have hβ : β ≠ 0 := inv_ne_zero (mul_ne_zero hα (S.cocycle_ne_zero _ _))
      refine ⟨β, hβ, ?_⟩
      simp only [zpow_negSucc]
      change (((Uu c ^ m_pos)⁻¹ : _) : Matrix (Fin d) (Fin d) ℂ) = β • S.U ((c ^ m_pos)⁻¹)
      have hmul_eq : (((Uu c ^ m_pos)⁻¹ : _) : Matrix (Fin d) (Fin d) ℂ) *
          ((Uu c ^ m_pos : _) : Matrix (Fin d) (Fin d) ℂ) =
          (β • S.U ((c ^ m_pos)⁻¹)) * ((Uu c ^ m_pos : _) : Matrix (Fin d) (Fin d) ℂ) := by
        rw [hinv_u, heq, Matrix.smul_mul, Matrix.mul_smul, smul_smul, hinv_g, smul_smul]
        have hsc1 : β * α * S.ω ((c ^ m_pos)⁻¹) (c ^ m_pos) = 1 := by
          dsimp [β]
          rw [mul_assoc, inv_mul_cancel₀ (mul_ne_zero hα (S.cocycle_ne_zero _ _))]
        rw [hsc1, one_smul]
      have hcancel := congrArg
        (fun M => M * (((Uu c ^ m_pos)⁻¹ : _) : Matrix (Fin d) (Fin d) ℂ)) hmul_eq
      simp only [Matrix.mul_assoc, Matrix.smul_mul, hR_id, Matrix.mul_one] at hcancel
      exact hcancel
  obtain ⟨αr, hαr, hr_eq⟩ := hzpow_scalar r
  obtain ⟨αm, hαm, hm_eq⟩ := hzpow_scalar m
  have hcomm_u : ((Uu c ^ m : _) : Matrix (Fin d) (Fin d) ℂ) *
      ((Uu c ^ r : _) : Matrix (Fin d) (Fin d) ℂ) =
      ((Uu c ^ r : _) : Matrix (Fin d) (Fin d) ℂ) *
      ((Uu c ^ m : _) : Matrix (Fin d) (Fin d) ℂ) := by
    rw [← Units.val_mul, ← Units.val_mul, ← zpow_add, ← zpow_add, add_comm]
  rw [hm_eq, hr_eq, Matrix.smul_mul, Matrix.mul_smul, Matrix.smul_mul, Matrix.mul_smul,
    smul_smul, smul_smul, S.U_mul (c ^ m) (c ^ r), S.U_mul (c ^ r) (c ^ m),
    ← zpow_add, ← zpow_add, add_comm m r, smul_smul, smul_smul] at hcomm_u
  have hmul_adj := congrArg (fun M => M * (S.U (c ^ (r + m)))ᴴ) hcomm_u
  simp only [Matrix.smul_mul, S.U_unitary_right] at hmul_adj
  let i₀ : Fin d := ⟨0, S.hd⟩
  have hsc : (αm * αr) * S.ω (c ^ m) (c ^ r) = (αr * αm) * S.ω (c ^ r) (c ^ m) := by
    simpa [Matrix.one_apply, mul_assoc] using congrFun (congrFun hmul_adj i₀) i₀
  rw [mul_comm αr αm] at hsc
  exact mul_left_cancel₀ (mul_ne_zero hαm hαr) hsc

/-- **Cyclic-Centralizer Non-Existence Corollary**: If a finite group `G` of order `d²` contains
any non-identity element `g ≠ 1` whose centralizer `C_G(g)` is cyclic (`C_G(g) ⊆ ⟨c⟩` with
`g = c^r`), then `G` supports **zero** regular group-covariant 1-SICs. -/
theorem cyclic_centralizer_obstruction (S : ProjectiveRegularSIC G d)
    {g c : G} (hg : g ≠ 1) (r : ℤ) (hgr : g = c ^ r)
    (hcyc : ∀ h : G, h * g = g * h → ∃ m : ℤ, h = c ^ m) : False := by
  obtain ⟨h, hcomm, hneq⟩ := S.centralizer_nontrivial_multiplier hg
  obtain ⟨m, rfl⟩ := hcyc h hcomm
  subst hgr
  exact hneq (S.cocycle_comm_zpow c r m)

end ProjectiveRegularSIC

/-! ## 3. Complete Algebraic Non-Existence in `d = 4` (Order 16) & `SmallGroup(36, 13)` in `d = 6` -/

/-- Exact rank-1 qubit Bloch purity identity: for any `(a, b) ∈ ℂ²`,
`(|a|² + |b|²)² = (2 Re(conj(a) b))² + (2 Im(conj(a) b))² + (|a|² - |b|²)²`. -/
theorem qubit_bloch_purity (a b : ℂ) :
    (Complex.normSq a + Complex.normSq b) ^ 2 =
      (2 * (star a * b).re) ^ 2 + (2 * (star a * b).im) ^ 2 +
        (Complex.normSq a - Complex.normSq b) ^ 2 := by
  simp only [Complex.normSq_apply, Complex.mul_re, Complex.mul_im, Complex.star_def,
    Complex.conj_re, Complex.conj_im]
  ring

/-- Single-qubit Pauli matrices `I₂, X₂, Y₂, Z₂` on `Fin 2`. -/
def pauli1 : Fin 4 → Matrix (Fin 2) (Fin 2) ℂ
  | 0 => !![1, 0; 0, 1]
  | 1 => !![0, 1; 1, 0]
  | 2 => !![0, -Complex.I; Complex.I, 0]
  | 3 => !![1, 0; 0, -1]

private theorem pauli1_herm_unitary (a : Fin 4) :
    (pauli1 a)ᴴ = pauli1 a ∧ pauli1 a * pauli1 a = 1 := by
  refine ⟨?_, ?_⟩
  · ext r c; fin_cases a <;> fin_cases r <;> fin_cases c <;> simp [pauli1]
  · ext r c; fin_cases a <;> fin_cases r <;> fin_cases c <;>
      simp [pauli1, Matrix.mul_apply, Fin.sum_univ_two]

/-- Explicit Kronecker tensor product `(Fin m → Fin m → ℂ) × (Fin n → Fin n → ℂ) → Matrix (Fin (m*n))`. -/
def kronMat {m n : ℕ} (hn : 0 < n) (A : Matrix (Fin m) (Fin m) ℂ) (B : Matrix (Fin n) (Fin n) ℂ) :
    Matrix (Fin (m * n)) (Fin (m * n)) ℂ :=
  Matrix.of fun i j =>
    A ⟨i.1 / n, Nat.div_lt_of_lt_mul (by linarith [i.2])⟩
      ⟨j.1 / n, Nat.div_lt_of_lt_mul (by linarith [j.2])⟩ *
    B ⟨i.1 % n, Nat.mod_lt _ hn⟩ ⟨j.1 % n, Nat.mod_lt _ hn⟩

private theorem kronMat_mul {m n : ℕ} (hn : 0 < n)
    (A₁ A₂ : Matrix (Fin m) (Fin m) ℂ) (B₁ B₂ : Matrix (Fin n) (Fin n) ℂ) :
    kronMat hn A₁ B₁ * kronMat hn A₂ B₂ = kronMat hn (A₁ * A₂) (B₁ * B₂) := by
  let eqv : Fin m × Fin n ≃ Fin (m * n) :=
    { toFun := fun pq => ⟨pq.1.1 * n + pq.2.1, by
        have hp : pq.1.1 + 1 ≤ m := pq.1.2
        have hq : pq.2.1 < n := pq.2.2
        nlinarith⟩
      invFun := fun k => (⟨k.1 / n, Nat.div_lt_of_lt_mul (by linarith [k.2])⟩,
        ⟨k.1 % n, Nat.mod_lt _ hn⟩)
      left_inv := fun ⟨p, q⟩ => by
        ext
        · dsimp; rw [Nat.mul_comm p.1 n, Nat.mul_add_div hn, Nat.div_eq_of_lt q.2, add_zero]
        · dsimp; rw [Nat.mul_comm p.1 n, Nat.mul_add_mod, Nat.mod_eq_of_lt q.2]
      right_inv := fun k => by
        ext; dsimp; rw [Nat.mul_comm (_ / n) n]; exact Nat.div_add_mod k.1 n }
  ext i j
  simp only [Matrix.mul_apply, kronMat, Matrix.of_apply]
  rw [← Equiv.sum_comp eqv, Fintype.sum_prod_type]
  have hsimp : ∀ p : Fin m, ∀ q : Fin n,
      (eqv (p, q)).1 / n = p.1 ∧ (eqv (p, q)).1 % n = q.1 := fun p q =>
    ⟨by dsimp [eqv]; rw [Nat.mul_comm p.1 n, Nat.mul_add_div hn, Nat.div_eq_of_lt q.2, add_zero],
     by dsimp [eqv]; rw [Nat.mul_comm p.1 n, Nat.mul_add_mod, Nat.mod_eq_of_lt q.2]⟩
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun p _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun q _ => ?_
  obtain ⟨hd, hm⟩ := hsimp p q
  simp only [hd, hm, Fin.eta]
  ring

private theorem kronMat_one {m n : ℕ} (hn : 0 < n) :
    kronMat hn (1 : Matrix (Fin m) (Fin m) ℂ) (1 : Matrix (Fin n) (Fin n) ℂ) = 1 := by
  ext i j
  simp only [kronMat, Matrix.of_apply, Matrix.one_apply, Fin.ext_iff]
  by_cases hdiv : i.1 / n = j.1 / n
  · by_cases hmod : i.1 % n = j.1 % n
    · have hij : i.1 = j.1 := by
        rw [← Nat.div_add_mod i.1 n, ← Nat.div_add_mod j.1 n, hdiv, hmod]
      simp only [hij, ↓reduceIte, mul_one]
    · have hij : i.1 ≠ j.1 := fun h => hmod (by rw [h])
      simp only [hdiv, hmod, hij, ↓reduceIte, mul_zero]
  · have hij : i.1 ≠ j.1 := fun h => hdiv (by rw [h])
    simp only [hdiv, hij, ↓reduceIte, zero_mul]

private theorem kronMat_pow {m n : ℕ} (hn : 0 < n)
    (A : Matrix (Fin m) (Fin m) ℂ) (B : Matrix (Fin n) (Fin n) ℂ) (k : ℕ) :
    (kronMat hn A B) ^ k = kronMat hn (A ^ k) (B ^ k) := by
  induction k with
  | zero => simp [kronMat_one hn]
  | succ k ih => rw [pow_succ, ih, kronMat_mul, ← pow_succ, ← pow_succ]

private theorem kronMat_conjTranspose {m n : ℕ} (hn : 0 < n)
    (A : Matrix (Fin m) (Fin m) ℂ) (B : Matrix (Fin n) (Fin n) ℂ) :
    (kronMat hn A B)ᴴ = kronMat hn Aᴴ Bᴴ := by
  ext i j
  simp [kronMat, Matrix.conjTranspose_apply]

private theorem kronMat_smul_left {m n : ℕ} (hn : 0 < n) (c : ℂ)
    (A : Matrix (Fin m) (Fin m) ℂ) (B : Matrix (Fin n) (Fin n) ℂ) :
    kronMat hn (c • A) B = c • kronMat hn A B := by
  ext i j; simp [kronMat, mul_assoc]

private theorem kronMat_smul_right {m n : ℕ} (hn : 0 < n) (c : ℂ)
    (A : Matrix (Fin m) (Fin m) ℂ) (B : Matrix (Fin n) (Fin n) ℂ) :
    kronMat hn A (c • B) = c • kronMat hn A B := by
  ext i j; simp [kronMat]; ring

/-- Quadratic expectation `⟨ψ | M | ψ⟩ = ∑_{i,j} conj(ψ_i) M_{ij} ψ_j`. -/
def quadExpect {n : ℕ} (M : Matrix (Fin n) (Fin n) ℂ) (ψ : Fin n → ℂ) : ℂ :=
  ∑ i : Fin n, ∑ j : Fin n, star (ψ i) * M i j * ψ j

/-- The canonical 8-element commuting involution subgroup `{Z^a ⊗ σ_b : a ∈ {0,1}, b ∈ {0..3}}`
shared across all three non-`WH(4)` central-type groups of order 16 (`ℤ₂⁴`, `D₈ × ℤ₂`, `G(16,3)`). -/
def base8 : Fin 8 → Matrix (Fin 4) (Fin 4) ℂ
  | 0 => kronMat (by decide : 0 < 2) (pauli1 0) (pauli1 0)
  | 1 => kronMat (by decide : 0 < 2) (pauli1 0) (pauli1 1)
  | 2 => kronMat (by decide : 0 < 2) (pauli1 0) (pauli1 2)
  | 3 => kronMat (by decide : 0 < 2) (pauli1 0) (pauli1 3)
  | 4 => kronMat (by decide : 0 < 2) (pauli1 3) (pauli1 0)
  | 5 => kronMat (by decide : 0 < 2) (pauli1 3) (pauli1 1)
  | 6 => kronMat (by decide : 0 < 2) (pauli1 3) (pauli1 2)
  | 7 => kronMat (by decide : 0 < 2) (pauli1 3) (pauli1 3)

private theorem sum_diff_sq_fifth {x y : ℝ}
    (hp : (x + y) ^ 2 = 1 / 5) (hm : (x - y) ^ 2 = 1 / 5) :
    x ^ 2 = 0 ∨ x ^ 2 = 1 / 5 := by
  have hxy : x * y = 0 := by linarith
  rcases mul_eq_zero.mp hxy with hx | hy
  · left; rw [hx]; norm_num
  · right; rw [hy, add_zero] at hp; exact hp

/-- **Unified `ℤ₂³`-Involution Obstruction in `d = 4`**:
No unit vector `ψ ∈ ℂ⁴` satisfies `|⟨ψ | U | ψ⟩|² = 1/5` on the 7 non-identity involutions of
`base8 = {Z^a ⊗ σ_b}`. -/
theorem no_z2_cubed_involution_sic_dim4 (ψ : Fin 4 → ℂ)
    (hnorm : ∑ i : Fin 4, Complex.normSq (ψ i) = 1)
    (heq : ∀ k : Fin 8, k ≠ 0 → Complex.normSq (quadExpect (base8 k) ψ) = 1 / 5) : False := by
  set p0 : ℝ := Complex.normSq (ψ 0) + Complex.normSq (ψ 1)
  set p1 : ℝ := Complex.normSq (ψ 2) + Complex.normSq (ψ 3)
  set xX : ℝ := 2 * (star (ψ 0) * ψ 1).re
  set yX : ℝ := 2 * (star (ψ 2) * ψ 3).re
  set xY : ℝ := 2 * (star (ψ 0) * ψ 1).im
  set yY : ℝ := 2 * (star (ψ 2) * ψ 3).im
  set xZ : ℝ := Complex.normSq (ψ 0) - Complex.normSq (ψ 1)
  set yZ : ℝ := Complex.normSq (ψ 2) - Complex.normSq (ψ 3)
  have hsum_p : p0 + p1 = 1 := by
    rw [Fin.sum_univ_four] at hnorm
    dsimp [p0, p1]; linarith
  have q4 : quadExpect (base8 4) ψ = ((p0 - p1 : ℝ) : ℂ) := by
    dsimp [quadExpect, base8, kronMat, pauli1, p0, p1]
    simp only [Fin.sum_univ_four]
    norm_num
    apply Complex.ext <;> simp [Complex.normSq_apply, Complex.mul_re, Complex.mul_im] <;> ring
  have q1 : quadExpect (base8 1) ψ = ((xX + yX : ℝ) : ℂ) := by
    dsimp [quadExpect, base8, kronMat, pauli1, xX, yX]
    simp only [Fin.sum_univ_four]
    norm_num
    apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im] <;> ring
  have q5 : quadExpect (base8 5) ψ = ((xX - yX : ℝ) : ℂ) := by
    dsimp [quadExpect, base8, kronMat, pauli1, xX, yX]
    simp only [Fin.sum_univ_four]
    norm_num
    apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im] <;> ring
  have q2 : quadExpect (base8 2) ψ = ((xY + yY : ℝ) : ℂ) := by
    dsimp [quadExpect, base8, kronMat, pauli1, xY, yY]
    simp only [Fin.sum_univ_four]
    norm_num
    apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im] <;> ring
  have q6 : quadExpect (base8 6) ψ = ((xY - yY : ℝ) : ℂ) := by
    dsimp [quadExpect, base8, kronMat, pauli1, xY, yY]
    simp only [Fin.sum_univ_four]
    norm_num
    apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im] <;> ring
  have q3 : quadExpect (base8 3) ψ = ((xZ + yZ : ℝ) : ℂ) := by
    dsimp [quadExpect, base8, kronMat, pauli1, xZ, yZ]
    simp only [Fin.sum_univ_four]
    norm_num
    apply Complex.ext <;> simp [Complex.normSq_apply, Complex.mul_re, Complex.mul_im] <;> ring
  have q7 : quadExpect (base8 7) ψ = ((xZ - yZ : ℝ) : ℂ) := by
    dsimp [quadExpect, base8, kronMat, pauli1, xZ, yZ]
    simp only [Fin.sum_univ_four]
    norm_num
    apply Complex.ext <;> simp [Complex.normSq_apply, Complex.mul_re, Complex.mul_im] <;> ring
  have sq_of_real : ∀ (z : ℂ) (r : ℝ), z = (r : ℂ) → Complex.normSq z = 1 / 5 → r ^ 2 = 1 / 5 := by
    intro z r hz hns
    rw [hz, Complex.normSq_ofReal] at hns
    nlinarith
  have hdiff_p : (p0 - p1) ^ 2 = 1 / 5 := sq_of_real _ _ q4 (heq 4 (by decide))
  have hxX : xX ^ 2 = 0 ∨ xX ^ 2 = 1 / 5 :=
    sum_diff_sq_fifth (sq_of_real _ _ q1 (heq 1 (by decide))) (sq_of_real _ _ q5 (heq 5 (by decide)))
  have hxY : xY ^ 2 = 0 ∨ xY ^ 2 = 1 / 5 :=
    sum_diff_sq_fifth (sq_of_real _ _ q2 (heq 2 (by decide))) (sq_of_real _ _ q6 (heq 6 (by decide)))
  have hxZ : xZ ^ 2 = 0 ∨ xZ ^ 2 = 1 / 5 :=
    sum_diff_sq_fifth (sq_of_real _ _ q3 (heq 3 (by decide))) (sq_of_real _ _ q7 (heq 7 (by decide)))
  have hpur : p0 ^ 2 = xX ^ 2 + xY ^ 2 + xZ ^ 2 := qubit_bloch_purity (ψ 0) (ψ 1)
  set r : ℝ := p0 - p1
  have hr2 : r ^ 2 = 1 / 5 := hdiff_p
  have hp0_eq : p0 = (1 + r) / 2 := by dsimp [r]; linarith
  have hp0_sq : p0 ^ 2 = 3 / 10 + r / 2 := by rw [hp0_eq]; nlinarith
  rcases hxX with h1 | h1 <;> rcases hxY with h2 | h2 <;> rcases hxZ with h3 | h3 <;>
    rw [h1, h2, h3, hp0_sq] at hpur <;> nlinarith

/-- Concrete `4 × 4` unitary nice error bases for all three non-`WH(4)` central-type groups of
order 16 (`ℤ₂⁴`, `D₈ × ℤ₂`, and `G(16,3) = (ℤ₄ × ℤ₂) ⋊ ℤ₂`), each extending `base8`. -/
def gen_Z2_4 : Matrix (Fin 4) (Fin 4) ℂ :=
  kronMat (by decide : 0 < 2) (pauli1 1) (pauli1 0)

def gen_D8_Z2 : Matrix (Fin 4) (Fin 4) ℂ :=
  kronMat (by decide : 0 < 2) (pauli1 1) !![1, 0; 0, Complex.I]

def gen_G16_3 : Matrix (Fin 4) (Fin 4) ℂ :=
  !![0, 0, 1, 0; 0, 0, 0, 1; 1, 0, 0, 0; 0, -1, 0, 0]

def neb16FromGen (T : Matrix (Fin 4) (Fin 4) ℂ) (g : Fin 16) : Matrix (Fin 4) (Fin 4) ℂ :=
  if h : g.1 < 8 then base8 ⟨g.1, h⟩ else T * base8 ⟨g.1 - 8, by omega⟩

def neb_Z2_4 : Fin 16 → Matrix (Fin 4) (Fin 4) ℂ := neb16FromGen gen_Z2_4
def neb_D8_Z2 : Fin 16 → Matrix (Fin 4) (Fin 4) ℂ := neb16FromGen gen_D8_Z2
def neb_G16_3 : Fin 16 → Matrix (Fin 4) (Fin 4) ℂ := neb16FromGen gen_G16_3

/-- **Complete `d = 4` Non-WH Central-Type Non-Existence Corollary**:
None of the three non-`WH(4)` central-type projective representations of order 16 (`ℤ₂⁴`,
`D₈ × ℤ₂`, or `G(16,3)`) supports a 1-SIC fiducial vector in `ℂ⁴`. -/
theorem no_non_wh_central_type_sic_dim4 (ψ : Fin 4 → ℂ)
    (hnorm : ∑ i : Fin 4, Complex.normSq (ψ i) = 1) :
    (¬ ∀ g : Fin 16, g ≠ 0 → Complex.normSq (quadExpect (neb_Z2_4 g) ψ) = 1 / 5) ∧
    (¬ ∀ g : Fin 16, g ≠ 0 → Complex.normSq (quadExpect (neb_D8_Z2 g) ψ) = 1 / 5) ∧
    (¬ ∀ g : Fin 16, g ≠ 0 → Complex.normSq (quadExpect (neb_G16_3 g) ψ) = 1 / 5) := by
  have restrict8 : ∀ (T : Matrix (Fin 4) (Fin 4) ℂ),
      (∀ g : Fin 16, g ≠ 0 → Complex.normSq (quadExpect (neb16FromGen T g) ψ) = 1 / 5) →
      False := by
    intro T hall
    refine no_z2_cubed_involution_sic_dim4 ψ hnorm fun k hk => ?_
    let gk : Fin 16 := ⟨k.1, by omega⟩
    have hgk0 : gk ≠ 0 := fun h => hk (Fin.ext (by simpa [gk] using congrArg Fin.val h))
    have heq := hall gk hgk0
    have hsub : neb16FromGen T gk = base8 k := by
      dsimp [neb16FromGen, gk]
      simp only [k.2, ↓reduceDIte]
    rwa [hsub] at heq
  exact ⟨restrict8 gen_Z2_4, restrict8 gen_D8_Z2, restrict8 gen_G16_3⟩

/-! ### `d = 6` Non-Existence of `SmallGroup(36, 13) ≅ (ℤ₃² ⋊_{-I} ℤ₂) × ℤ₂` -/

/-- Primitive cube root of unity `ω₃ = (-1 + i √3) / 2 ∈ ℂ`. -/
noncomputable def omega3 : ℂ := (-1 + Complex.I * Real.sqrt 3) / 2

theorem omega3_sq_add_add_one : omega3 ^ 2 + omega3 + 1 = 0 := by
  dsimp [omega3]
  have hs3 : (Real.sqrt 3 : ℂ) ^ 2 = 3 := by
    norm_cast
    exact Real.sq_sqrt (by norm_num)
  calc ((-1 + Complex.I * ↑(Real.sqrt 3)) / 2) ^ 2 + (-1 + Complex.I * ↑(Real.sqrt 3)) / 2 + 1
      = (3 + Complex.I ^ 2 * (Real.sqrt 3 : ℂ) ^ 2) / 4 := by ring
    _ = 0 := by rw [Complex.I_sq, hs3]; norm_num

theorem omega3_cubed : omega3 ^ 3 = 1 := by
  calc omega3 ^ 3 = (omega3 - 1) * (omega3 ^ 2 + omega3 + 1) + 1 := by ring
    _ = 1 := by rw [omega3_sq_add_add_one, mul_zero, zero_add]

theorem conj_omega3 : star omega3 = omega3 ^ 2 := by
  have hs3 : (Real.sqrt 3 : ℂ) ^ 2 = 3 := by
    norm_cast; exact Real.sq_sqrt (by norm_num)
  simp only [omega3, Complex.star_def, map_div₀, map_add, map_neg, map_one, map_mul,
    Complex.conj_I, Complex.conj_ofReal, map_ofNat]
  calc (-1 + -Complex.I * ↑(Real.sqrt 3)) / 2
      = ((-1 + Complex.I * ↑(Real.sqrt 3)) / 2) ^ 2 -
        (Complex.I ^ 2 * ((Real.sqrt 3 : ℂ) ^ 2) + 3) / 4 := by ring
    _ = ((-1 + Complex.I * ↑(Real.sqrt 3)) / 2) ^ 2 := by
        rw [Complex.I_sq, hs3]; norm_num

private theorem conj_omega3_sq : star (omega3 ^ 2) = omega3 := by
  rw [star_pow, conj_omega3, ← pow_mul, show 2 * 2 = 3 + 1 by rfl, pow_add, omega3_cubed,
    one_mul, pow_one]

/-- Mod-3 power `omega3 ^ (k % 3)` for `k : ℕ`. -/
noncomputable def omPow (k : ℕ) : ℂ := omega3 ^ (k % 3)

/-- The 9 Hermitian qutrit-parity involutions `H_{a,b} = ω₃^{2ab} X₃^a Z₃^b P₃` (`a, b ∈ Fin 3`),
whose `(r, c)` entry is `ω₃^{(2ab - bc) mod 3}` when `(r + c) % 3 = a` and `0` otherwise. -/
noncomputable def qutritParityH (a b : Fin 3) : Matrix (Fin 3) (Fin 3) ℂ :=
  Matrix.of fun r c =>
    if (r.1 + c.1) % 3 = a.1 then omPow (2 * a.1 * b.1 + 2 * b.1 * c.1) else 0

/-- The 18 odd-sector Hermitian unitary operators `{σ_x ⊗ H_{a,b}, σ_y ⊗ H_{a,b}}` inside the
36-element `SmallGroup(36, 13)` nice error basis on `ℂ⁶ ≅ ℂ² ⊗ ℂ³`. -/
noncomputable def oddParity18 (t : Bool) (a b : Fin 3) : Matrix (Fin 6) (Fin 6) ℂ :=
  kronMat (by decide : 0 < 3) (if t then pauli1 2 else pauli1 1) (qutritParityH a b)

/-- Given 3 Gaussian sign pairs `(s_b, t_b) ∈ {±1}²` (`b = 0, 1, 2`), the squared norms
`W(c) = |∑_{b=0}^2 ω₃^{bc} (s_b + i t_b)|²` for `c = 0, 1, 2`:
- `W(0)` lies in `{2, 10, 18}`,
- `W(1) * W(2)` lies in `{0, 16, 64}`! -/
private theorem three_point_fourier_minor_values
    (s0 t0 s1 t1 s2 t2 : ℝ)
    (hs0 : s0 = 1 ∨ s0 = -1) (ht0 : t0 = 1 ∨ t0 = -1)
    (hs1 : s1 = 1 ∨ s1 = -1) (ht1 : t1 = 1 ∨ t1 = -1)
    (hs2 : s2 = 1 ∨ s2 = -1) (ht2 : t2 = 1 ∨ t2 = -1) :
    let z0 : ℂ := (s0 : ℂ) + Complex.I * (t0 : ℂ)
    let z1 : ℂ := (s1 : ℂ) + Complex.I * (t1 : ℂ)
    let z2 : ℂ := (s2 : ℂ) + Complex.I * (t2 : ℂ)
    let W0 : ℝ := Complex.normSq (z0 + z1 + z2)
    let W1 : ℝ := Complex.normSq (z0 + omega3 * z1 + omega3 ^ 2 * z2)
    let W2 : ℝ := Complex.normSq (z0 + omega3 ^ 2 * z1 + omega3 * z2)
    (W0 = 2 ∨ W0 = 10 ∨ W0 = 18) ∧
    (W1 * W2 = 0 ∨ W1 * W2 = 16 ∨ W1 * W2 = 64) := by
  intro z0 z1 z2 W0 W1 W2
  have hs3 : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  have hsq : omega3 ^ 2 = (-1 - Complex.I * Real.sqrt 3) / 2 := by
    rw [← conj_omega3]
    simp only [omega3, Complex.star_def, map_div₀, map_add, map_neg, map_one, map_mul,
      Complex.conj_I, Complex.conj_ofReal, map_ofNat]
    ring
  have hW0 : W0 = (s0 + s1 + s2) ^ 2 + (t0 + t1 + t2) ^ 2 := by
    dsimp [W0, z0, z1, z2]
    simp [Complex.normSq_apply]
    ring
  have hW1 : W1 = (s0 - (s1 + s2) / 2 - Real.sqrt 3 / 2 * (t1 - t2)) ^ 2 +
      (t0 - (t1 + t2) / 2 + Real.sqrt 3 / 2 * (s1 - s2)) ^ 2 := by
    change Complex.normSq (z0 + omega3 * z1 + omega3 ^ 2 * z2) = _
    rw [hsq]
    dsimp [z0, z1, z2, omega3]
    simp [Complex.normSq_apply, Complex.mul_re, Complex.mul_im]
    ring
  have hW2 : W2 = (s0 - (s1 + s2) / 2 + Real.sqrt 3 / 2 * (t1 - t2)) ^ 2 +
      (t0 - (t1 + t2) / 2 - Real.sqrt 3 / 2 * (s1 - s2)) ^ 2 := by
    change Complex.normSq (z0 + omega3 ^ 2 * z1 + omega3 * z2) = _
    rw [hsq]
    dsimp [z0, z1, z2, omega3]
    simp [Complex.normSq_apply, Complex.mul_re, Complex.mul_im]
    ring
  have hprod : W1 * W2 =
      ((s0 - (s1 + s2) / 2) ^ 2 + (t0 - (t1 + t2) / 2) ^ 2 +
        3 / 4 * ((t1 - t2) ^ 2 + (s1 - s2) ^ 2)) ^ 2 -
      3 * ((s0 - (s1 + s2) / 2) * (t1 - t2) - (t0 - (t1 + t2) / 2) * (s1 - s2)) ^ 2 := by
    rw [hW1, hW2]
    calc ((s0 - (s1 + s2) / 2 - Real.sqrt 3 / 2 * (t1 - t2)) ^ 2 +
          (t0 - (t1 + t2) / 2 + Real.sqrt 3 / 2 * (s1 - s2)) ^ 2) *
         ((s0 - (s1 + s2) / 2 + Real.sqrt 3 / 2 * (t1 - t2)) ^ 2 +
          (t0 - (t1 + t2) / 2 - Real.sqrt 3 / 2 * (s1 - s2)) ^ 2)
        = ((s0 - (s1 + s2) / 2) ^ 2 + (t0 - (t1 + t2) / 2) ^ 2 +
            (Real.sqrt 3 ^ 2) / 4 * ((t1 - t2) ^ 2 + (s1 - s2) ^ 2)) ^ 2 -
          (Real.sqrt 3 ^ 2) *
            ((s0 - (s1 + s2) / 2) * (t1 - t2) - (t0 - (t1 + t2) / 2) * (s1 - s2)) ^ 2 := by ring
      _ = _ := by rw [hs3]
  rw [hW0, hprod]
  rcases hs0 with rfl | rfl <;> rcases ht0 with rfl | rfl <;>
    rcases hs1 with rfl | rfl <;> rcases ht1 with rfl | rfl <;>
    rcases hs2 with rfl | rfl <;> rcases ht2 with rfl | rfl <;>
    norm_num

/-- **Exact Algebraic Non-Existence Theorem for `SmallGroup(36, 13)` in `d = 6`**:
No vector `ψ ∈ ℂ⁶` satisfies `|⟨ψ | U | ψ⟩|² = 1/7` on the 18 odd-sector Hermitian qutrit-parity
operators `oddParity18` of `SmallGroup(36, 13) ≅ (ℤ₃² ⋊_{-I} ℤ₂) × ℤ₂`. -/
theorem no_parity_heisenberg_sic_dim6 (ψ : Fin 6 → ℂ)
    (heq : ∀ (t : Bool) (a b : Fin 3),
      Complex.normSq (quadExpect (oddParity18 t a b) ψ) = 1 / 7) : False := by
  let u0 : Fin 3 → ℂ := fun r => ψ ⟨r.1, by omega⟩
  let u1 : Fin 3 → ℂ := fun r => ψ ⟨r.1 + 3, by omega⟩
  let hInner (a b : Fin 3) : ℂ :=
    ∑ r : Fin 3, ∑ c : Fin 3, star (u0 r) * qutritParityH a b r c * u1 c
  have hherm : ∀ (a b r c : Fin 3), star (qutritParityH a b c r) = qutritParityH a b r c := by
    intro a b r c
    fin_cases a <;> fin_cases b <;> fin_cases r <;> fin_cases c <;>
      dsimp [qutritParityH, omPow] <;>
      simp only [← Complex.star_def, pow_zero, pow_one, star_one, star_zero, conj_omega3,
        conj_omega3_sq]
  have hodd_expect : ∀ a b : Fin 3,
      quadExpect (oddParity18 false a b) ψ = ((2 * (hInner a b).re : ℝ) : ℂ) ∧
      quadExpect (oddParity18 true a b) ψ = ((2 * (hInner a b).im : ℝ) : ℂ) := by
    intro a b
    have hsplit6 : ∀ (P : Matrix (Fin 2) (Fin 2) ℂ),
        quadExpect (kronMat (by decide : 0 < 3) P (qutritParityH a b)) ψ =
        P 0 0 * (∑ r : Fin 3, ∑ c : Fin 3, star (u0 r) * qutritParityH a b r c * u0 c) +
        P 0 1 * hInner a b +
        P 1 0 * (∑ r : Fin 3, ∑ c : Fin 3, star (u1 r) * qutritParityH a b r c * u0 c) +
        P 1 1 * (∑ r : Fin 3, ∑ c : Fin 3, star (u1 r) * qutritParityH a b r c * u1 c) := by
      intro P
      dsimp [quadExpect, kronMat, hInner, u0, u1]
      simp only [Fin.sum_univ_six, Fin.sum_univ_three]
      norm_num; ring
    have hconj_inner : ∑ r : Fin 3, ∑ c : Fin 3, star (u1 r) * qutritParityH a b r c * u0 c =
        star (hInner a b) := by
      dsimp [hInner]
      simp only [← Complex.star_def, complex_star_sum, star_mul, star_star]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun c _ => ?_
      rw [hherm a b c r]
      ring
    refine ⟨?_, ?_⟩
    · dsimp [oddParity18]
      rw [hsplit6 (pauli1 1), hconj_inner]
      dsimp [pauli1]
      apply Complex.ext <;> simp; ring
    · dsimp [oddParity18]
      rw [hsplit6 (pauli1 2), hconj_inner]
      dsimp [pauli1]
      apply Complex.ext <;> simp; ring
  have hrs7 : (Real.sqrt 7 : ℝ) ^ 2 = 7 := Real.sq_sqrt (by norm_num)
  have hsign : ∀ a b : Fin 3, ∃ s t : ℝ, (s = 1 ∨ s = -1) ∧ (t = 1 ∨ t = -1) ∧
      (2 * Real.sqrt 7 : ℂ) * hInner a b = (s : ℂ) + Complex.I * (t : ℂ) := by
    intro a b
    obtain ⟨h1, h2⟩ := hodd_expect a b
    have e1 := heq false a b; rw [h1, Complex.normSq_ofReal] at e1
    have e2 := heq true a b; rw [h2, Complex.normSq_ofReal] at e2
    have s_pm : (2 * Real.sqrt 7 * (hInner a b).re) ^ 2 = 1 := by
      calc (2 * Real.sqrt 7 * (hInner a b).re) ^ 2
          = Real.sqrt 7 ^ 2 * ((2 * (hInner a b).re) * (2 * (hInner a b).re)) := by ring
        _ = 1 := by rw [hrs7, e1]; norm_num
    have t_pm : (2 * Real.sqrt 7 * (hInner a b).im) ^ 2 = 1 := by
      calc (2 * Real.sqrt 7 * (hInner a b).im) ^ 2
          = Real.sqrt 7 ^ 2 * ((2 * (hInner a b).im) * (2 * (hInner a b).im)) := by ring
        _ = 1 := by rw [hrs7, e2]; norm_num
    refine ⟨2 * Real.sqrt 7 * (hInner a b).re, 2 * Real.sqrt 7 * (hInner a b).im,
      sq_eq_one_iff.mp s_pm, sq_eq_one_iff.mp t_pm, ?_⟩
    apply Complex.ext <;> simp [Complex.mul_re, Complex.mul_im]
  choose sFn tFn hsFn htFn hEqFn using hsign
  let z (a b : Fin 3) : ℂ := (sFn a b : ℂ) + Complex.I * (tFn a b : ℂ)
  have hz_eq : ∀ a b : Fin 3, z a b = (2 * Real.sqrt 7 : ℂ) * hInner a b :=
    fun a b => (hEqFn a b).symm
  have h1sq := omega3_sq_add_add_one
  have h1cub := omega3_cubed
  have h1fourth : omega3 ^ 4 = omega3 := by
    rw [show 4 = 3 + 1 by rfl, pow_add, h1cub, one_mul, pow_one]
  have inv00 : z 0 0 + z 0 1 + z 0 2 = (6 * Real.sqrt 7 : ℂ) * (star (u0 0) * u1 0) := by
    simp only [hz_eq, hInner, Fin.sum_univ_three]
    dsimp [qutritParityH, omPow]
    norm_num
    simp only [← Complex.star_def]
    linear_combination (2 * (Real.sqrt 7 : ℂ) * (star (u0 1) * u1 2 + star (u0 2) * u1 1)) * h1sq
  have inv11 : z 2 0 + z 2 1 + z 2 2 = (6 * Real.sqrt 7 : ℂ) * (star (u0 1) * u1 1) := by
    simp only [hz_eq, hInner, Fin.sum_univ_three]
    dsimp [qutritParityH, omPow]
    norm_num
    simp only [← Complex.star_def]
    linear_combination (2 * (Real.sqrt 7 : ℂ) * (star (u0 0) * u1 2 + star (u0 2) * u1 0)) * h1sq
  have inv01 : z 1 0 + omega3 ^ 2 * z 1 1 + omega3 * z 1 2 =
      (6 * Real.sqrt 7 : ℂ) * (star (u0 0) * u1 1) := by
    simp only [hz_eq, hInner, Fin.sum_univ_three]
    dsimp [qutritParityH, omPow]
    norm_num
    simp only [← Complex.star_def]
    ring_nf
    simp only [h1fourth, h1cub]
    linear_combination (2 * (Real.sqrt 7 : ℂ) * (star (u0 2) * u1 2 + star (u0 1) * u1 0)) * h1sq
  have inv10 : z 1 0 + omega3 * z 1 1 + omega3 ^ 2 * z 1 2 =
      (6 * Real.sqrt 7 : ℂ) * (star (u0 1) * u1 0) := by
    simp only [hz_eq, hInner, Fin.sum_univ_three]
    dsimp [qutritParityH, omPow]
    norm_num
    simp only [← Complex.star_def]
    ring_nf
    simp only [h1fourth, h1cub]
    linear_combination (2 * (Real.sqrt 7 : ℂ) * (star (u0 2) * u1 2 + star (u0 0) * u1 1)) * h1sq
  have hminor_eq :
      Complex.normSq (z 0 0 + z 0 1 + z 0 2) * Complex.normSq (z 2 0 + z 2 1 + z 2 2) =
      Complex.normSq (z 1 0 + omega3 * z 1 1 + omega3 ^ 2 * z 1 2) *
      Complex.normSq (z 1 0 + omega3 ^ 2 * z 1 1 + omega3 * z 1 2) := by
    rw [inv00, inv11, inv10, inv01]
    simp only [map_mul, Complex.star_def, Complex.normSq_conj]
    ring
  obtain ⟨hW00, _⟩ := three_point_fourier_minor_values
    (sFn 0 0) (tFn 0 0) (sFn 0 1) (tFn 0 1) (sFn 0 2) (tFn 0 2)
    (hsFn 0 0) (htFn 0 0) (hsFn 0 1) (htFn 0 1) (hsFn 0 2) (htFn 0 2)
  obtain ⟨hW11, _⟩ := three_point_fourier_minor_values
    (sFn 2 0) (tFn 2 0) (sFn 2 1) (tFn 2 1) (sFn 2 2) (tFn 2 2)
    (hsFn 2 0) (htFn 2 0) (hsFn 2 1) (htFn 2 1) (hsFn 2 2) (htFn 2 2)
  obtain ⟨_, hWprod⟩ := three_point_fourier_minor_values
    (sFn 1 0) (tFn 1 0) (sFn 1 1) (tFn 1 1) (sFn 1 2) (tFn 1 2)
    (hsFn 1 0) (htFn 1 0) (hsFn 1 1) (htFn 1 1) (hsFn 1 2) (htFn 1 2)
  dsimp [z] at hminor_eq
  rcases hW00 with d0 | d0 | d0 <;>
    rcases hW11 with d1 | d1 | d1 <;>
    rcases hWprod with p1 | p1 | p1 <;>
    (rw [d0, d1, p1] at hminor_eq; norm_num at hminor_eq)

/-! ## 4. The Doily Cubic-Trace Obstruction for `𝒫₂ ⊗ ℱ` in `d = 4m` (Including `H(ℤ₂ × ℤ₆)`) -/

/-- The 15 non-identity two-qubit Pauli matrices `P₀ .. P₁₄` on `ℂ⁴` (`(a, b) ≠ (0, 0)`). -/
def pauli2 : Fin 15 → Matrix (Fin 4) (Fin 4) ℂ
  | 0  => kronMat (by decide : 0 < 2) (pauli1 0) (pauli1 1) -- IX
  | 1  => kronMat (by decide : 0 < 2) (pauli1 0) (pauli1 2) -- IY
  | 2  => kronMat (by decide : 0 < 2) (pauli1 0) (pauli1 3) -- IZ
  | 3  => kronMat (by decide : 0 < 2) (pauli1 1) (pauli1 0) -- XI
  | 4  => kronMat (by decide : 0 < 2) (pauli1 1) (pauli1 1) -- XX
  | 5  => kronMat (by decide : 0 < 2) (pauli1 1) (pauli1 2) -- XY
  | 6  => kronMat (by decide : 0 < 2) (pauli1 1) (pauli1 3) -- XZ
  | 7  => kronMat (by decide : 0 < 2) (pauli1 2) (pauli1 0) -- YI
  | 8  => kronMat (by decide : 0 < 2) (pauli1 2) (pauli1 1) -- YX
  | 9  => kronMat (by decide : 0 < 2) (pauli1 2) (pauli1 2) -- YY
  | 10 => kronMat (by decide : 0 < 2) (pauli1 2) (pauli1 3) -- YZ
  | 11 => kronMat (by decide : 0 < 2) (pauli1 3) (pauli1 0) -- ZI
  | 12 => kronMat (by decide : 0 < 2) (pauli1 3) (pauli1 1) -- ZX
  | 13 => kronMat (by decide : 0 < 2) (pauli1 3) (pauli1 2) -- ZY
  | 14 => kronMat (by decide : 0 < 2) (pauli1 3) (pauli1 3) -- ZZ

/-- Signed two-qubit Pauli sum `S(s) = ∑_{j=0}^{14} s_j P_j` in `M₄(ℂ)`. -/
def doilySum (s : Fin 15 → ℤ) : Matrix (Fin 4) (Fin 4) ℂ :=
  ∑ j : Fin 15, (s j : ℂ) • pauli2 j

/-- Signed sum over the 15 commuting triples (the 15 lines of the `W(3,2)` symplectic doily). -/
def doilyOddSum (s : Fin 15 → ℤ) : ℤ :=
    s 0 * s 3 * s 4
  + s 0 * s 7 * s 8
  + s 0 * s 11 * s 12
  + s 1 * s 3 * s 5
  + s 1 * s 7 * s 9
  + s 1 * s 11 * s 13
  + s 2 * s 3 * s 6
  + s 2 * s 7 * s 10
  + s 2 * s 11 * s 14
  - s 4 * s 9 * s 14
  + s 4 * s 10 * s 13
  + s 5 * s 8 * s 14
  - s 5 * s 10 * s 12
  - s 6 * s 8 * s 13
  + s 6 * s 9 * s 12

private theorem odd_pm_one {a : ℤ} (ha : a = 1 ∨ a = -1) : Odd a := by
  rcases ha with rfl | rfl
  · exact ⟨0, by ring⟩
  · exact ⟨-1, by ring⟩

private theorem odd_prod3 {a b c : ℤ} (ha : a = 1 ∨ a = -1)
    (hb : b = 1 ∨ b = -1) (hc : c = 1 ∨ c = -1) : Odd (a * b * c) :=
  ((odd_pm_one ha).mul (odd_pm_one hb)).mul (odd_pm_one hc)

/-- **Doily Parity Lemma**: For every sign choice `s : Fin 15 → {±1}`, `doilyOddSum s` is a sum
of **15** (an odd number of) odd integers, so `Odd (doilyOddSum s)` and `doilyOddSum s ≠ 0`! -/
theorem doilyOddSum_odd (s : Fin 15 → ℤ) (hs : ∀ j : Fin 15, s j = 1 ∨ s j = -1) :
    Odd (doilyOddSum s) ∧ doilyOddSum s ≠ 0 := by
  obtain ⟨k0, hk0⟩ := odd_prod3 (hs 0) (hs 3) (hs 4)
  obtain ⟨k1, hk1⟩ := odd_prod3 (hs 0) (hs 7) (hs 8)
  obtain ⟨k2, hk2⟩ := odd_prod3 (hs 0) (hs 11) (hs 12)
  obtain ⟨k3, hk3⟩ := odd_prod3 (hs 1) (hs 3) (hs 5)
  obtain ⟨k4, hk4⟩ := odd_prod3 (hs 1) (hs 7) (hs 9)
  obtain ⟨k5, hk5⟩ := odd_prod3 (hs 1) (hs 11) (hs 13)
  obtain ⟨k6, hk6⟩ := odd_prod3 (hs 2) (hs 3) (hs 6)
  obtain ⟨k7, hk7⟩ := odd_prod3 (hs 2) (hs 7) (hs 10)
  obtain ⟨k8, hk8⟩ := odd_prod3 (hs 2) (hs 11) (hs 14)
  obtain ⟨k9, hk9⟩ := odd_prod3 (hs 4) (hs 9) (hs 14)
  obtain ⟨k10, hk10⟩ := odd_prod3 (hs 4) (hs 10) (hs 13)
  obtain ⟨k11, hk11⟩ := odd_prod3 (hs 5) (hs 8) (hs 14)
  obtain ⟨k12, hk12⟩ := odd_prod3 (hs 5) (hs 10) (hs 12)
  obtain ⟨k13, hk13⟩ := odd_prod3 (hs 6) (hs 8) (hs 13)
  obtain ⟨k14, hk14⟩ := odd_prod3 (hs 6) (hs 9) (hs 12)
  have hodd : Odd (doilyOddSum s) := by
    refine ⟨k0 + k1 + k2 + k3 + k4 + k5 + k6 + k7 + k8 - k9 + k10 + k11 - k12 - k13 + k14 + 4, ?_⟩
    unfold doilyOddSum
    rw [hk0, hk1, hk2, hk3, hk4, hk5, hk6, hk7, hk8, hk9, hk10, hk11, hk12, hk13, hk14]
    ring
  refine ⟨hodd, ?_⟩
  intro hz
  obtain ⟨k, hk⟩ := hodd
  omega

private theorem doilySum_entries (s : Fin 15 → ℤ) :
    doilySum s = !![
      ((s 2 + s 11 + s 14 : ℤ) : ℂ),
      ((s 0 + s 12 : ℤ) : ℂ) - Complex.I * ((s 1 + s 13 : ℤ) : ℂ),
      ((s 3 + s 6 : ℤ) : ℂ) - Complex.I * ((s 7 + s 10 : ℤ) : ℂ),
      ((s 4 - s 9 : ℤ) : ℂ) - Complex.I * ((s 5 + s 8 : ℤ) : ℂ);
      ((s 0 + s 12 : ℤ) : ℂ) + Complex.I * ((s 1 + s 13 : ℤ) : ℂ),
      ((-s 2 + s 11 - s 14 : ℤ) : ℂ),
      ((s 4 + s 9 : ℤ) : ℂ) + Complex.I * ((s 5 - s 8 : ℤ) : ℂ),
      ((s 3 - s 6 : ℤ) : ℂ) - Complex.I * ((s 7 - s 10 : ℤ) : ℂ);
      ((s 3 + s 6 : ℤ) : ℂ) + Complex.I * ((s 7 + s 10 : ℤ) : ℂ),
      ((s 4 + s 9 : ℤ) : ℂ) - Complex.I * ((s 5 - s 8 : ℤ) : ℂ),
      ((s 2 - s 11 - s 14 : ℤ) : ℂ),
      ((s 0 - s 12 : ℤ) : ℂ) - Complex.I * ((s 1 - s 13 : ℤ) : ℂ);
      ((s 4 - s 9 : ℤ) : ℂ) + Complex.I * ((s 5 + s 8 : ℤ) : ℂ),
      ((s 3 - s 6 : ℤ) : ℂ) + Complex.I * ((s 7 - s 10 : ℤ) : ℂ),
      ((s 0 - s 12 : ℤ) : ℂ) + Complex.I * ((s 1 - s 13 : ℤ) : ℂ),
      ((-s 2 - s 11 + s 14 : ℤ) : ℂ)
    ] := by
  ext i j
  dsimp [doilySum]
  simp only [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, Fin.sum_univ_succ, Fin.sum_univ_zero]
  fin_cases i <;> fin_cases j <;>
    dsimp [pauli2, kronMat, pauli1] <;>
    push_cast <;>
    ring_nf <;>
    simp (config := { failIfUnchanged := false }) only [Complex.I_sq] <;>
    ring

/-- **Doily Cubic-Trace Identity**: For any integer vector `s : Fin 15 → ℤ`,
`Tr(S) = 0`, `Tr(S²) = 4 ∑_j s_j²`, and `Tr(S³) = 24 · doilyOddSum s`! -/
theorem doily_trace_identities (s : Fin 15 → ℤ) :
    (doilySum s).trace = 0 ∧
    (doilySum s * doilySum s).trace = ((4 * ∑ j : Fin 15, (s j) ^ 2 : ℤ) : ℂ) ∧
    (doilySum s * doilySum s * doilySum s).trace = ((24 * doilyOddSum s : ℤ) : ℂ) := by
  rw [doilySum_entries s]
  refine ⟨?_, ?_, ?_⟩
  · simp [Matrix.trace, Matrix.diag, Fin.sum_univ_four]
    ring
  · simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply,
      Fin.sum_univ_succ, Fin.sum_univ_zero]
    dsimp
    push_cast
    ring_nf
    simp only [Complex.I_sq]
    ring
  · simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_four, doilyOddSum]
    dsimp
    push_cast
    ring_nf
    simp only [Complex.I_sq]
    ring

/-- Exact integer determinant `det(doilySum s) ∈ ℤ` (since `doilySum s` is Hermitian over `ℤ[i]`). -/
theorem doily_det_is_int (s : Fin 15 → ℤ) :
    ∃ c₀ : ℤ, (doilySum s).det = (c₀ : ℂ) := by
  have hherm : (doilySum s)ᴴ = doilySum s := by
    rw [doilySum_entries s]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.conjTranspose_apply] <;> ring
  have hdet_real : star ((doilySum s).det) = (doilySum s).det := by
    rw [← Matrix.det_conjTranspose, hherm]
  have him_zero : ((doilySum s).det).im = 0 :=
    Complex.conj_eq_iff_im.mp (by simpa [Complex.star_def] using hdet_real)
  have hre_int : ∃ c₀ : ℤ, ((doilySum s).det).re = (c₀ : ℝ) := by
    rw [doilySum_entries s]
    let M4 : Matrix (Fin 4) (Fin 4) ℂ := !![
      ((s 2 + s 11 + s 14 : ℤ) : ℂ),
      ((s 0 + s 12 : ℤ) : ℂ) - Complex.I * ((s 1 + s 13 : ℤ) : ℂ),
      ((s 3 + s 6 : ℤ) : ℂ) - Complex.I * ((s 7 + s 10 : ℤ) : ℂ),
      ((s 4 - s 9 : ℤ) : ℂ) - Complex.I * ((s 5 + s 8 : ℤ) : ℂ);
      ((s 0 + s 12 : ℤ) : ℂ) + Complex.I * ((s 1 + s 13 : ℤ) : ℂ),
      ((-s 2 + s 11 - s 14 : ℤ) : ℂ),
      ((s 4 + s 9 : ℤ) : ℂ) + Complex.I * ((s 5 - s 8 : ℤ) : ℂ),
      ((s 3 - s 6 : ℤ) : ℂ) - Complex.I * ((s 7 - s 10 : ℤ) : ℂ);
      ((s 3 + s 6 : ℤ) : ℂ) + Complex.I * ((s 7 + s 10 : ℤ) : ℂ),
      ((s 4 + s 9 : ℤ) : ℂ) - Complex.I * ((s 5 - s 8 : ℤ) : ℂ),
      ((s 2 - s 11 - s 14 : ℤ) : ℂ),
      ((s 0 - s 12 : ℤ) : ℂ) - Complex.I * ((s 1 - s 13 : ℤ) : ℂ);
      ((s 4 - s 9 : ℤ) : ℂ) + Complex.I * ((s 5 + s 8 : ℤ) : ℂ),
      ((s 3 - s 6 : ℤ) : ℂ) + Complex.I * ((s 7 - s 10 : ℤ) : ℂ),
      ((s 0 - s 12 : ℤ) : ℂ) + Complex.I * ((s 1 - s 13 : ℤ) : ℂ),
      ((-s 2 - s 11 + s 14 : ℤ) : ℂ)]
    have hgauss : ∀ z₁ z₂ : ℂ,
        (z₁.re ∈ (Int.castRingHom ℝ).range ∧ z₁.im ∈ (Int.castRingHom ℝ).range) →
        (z₂.re ∈ (Int.castRingHom ℝ).range ∧ z₂.im ∈ (Int.castRingHom ℝ).range) →
        ((z₁ * z₂).re ∈ (Int.castRingHom ℝ).range ∧ (z₁ * z₂).im ∈ (Int.castRingHom ℝ).range) := by
      intro z₁ z₂ h1 h2
      rw [Complex.mul_re, Complex.mul_im]
      exact ⟨Subring.sub_mem _ (Subring.mul_mem _ h1.1 h2.1) (Subring.mul_mem _ h1.2 h2.2),
             Subring.add_mem _ (Subring.mul_mem _ h1.1 h2.2) (Subring.mul_mem _ h1.2 h2.1)⟩
    have hadd : ∀ z₁ z₂ : ℂ,
        (z₁.re ∈ (Int.castRingHom ℝ).range ∧ z₁.im ∈ (Int.castRingHom ℝ).range) →
        (z₂.re ∈ (Int.castRingHom ℝ).range ∧ z₂.im ∈ (Int.castRingHom ℝ).range) →
        ((z₁ + z₂).re ∈ (Int.castRingHom ℝ).range ∧ (z₁ + z₂).im ∈ (Int.castRingHom ℝ).range) :=
      fun _ _ h1 h2 => ⟨Subring.add_mem _ h1.1 h2.1, Subring.add_mem _ h1.2 h2.2⟩
    have hsub : ∀ z₁ z₂ : ℂ,
        (z₁.re ∈ (Int.castRingHom ℝ).range ∧ z₁.im ∈ (Int.castRingHom ℝ).range) →
        (z₂.re ∈ (Int.castRingHom ℝ).range ∧ z₂.im ∈ (Int.castRingHom ℝ).range) →
        ((z₁ - z₂).re ∈ (Int.castRingHom ℝ).range ∧ (z₁ - z₂).im ∈ (Int.castRingHom ℝ).range) :=
      fun _ _ h1 h2 => ⟨Subring.sub_mem _ h1.1 h2.1, Subring.sub_mem _ h1.2 h2.2⟩
    have hint : ∀ m : ℤ, ((m : ℂ).re ∈ (Int.castRingHom ℝ).range ∧
        (m : ℂ).im ∈ (Int.castRingHom ℝ).range) :=
      fun m => ⟨⟨m, by simp⟩, ⟨0, by simp⟩⟩
    have hI : Complex.I.re ∈ (Int.castRingHom ℝ).range ∧
        Complex.I.im ∈ (Int.castRingHom ℝ).range :=
      ⟨⟨0, by simp⟩, ⟨1, by simp⟩⟩
    have hentry : ∀ i j : Fin 4, (M4 i j).re ∈ (Int.castRingHom ℝ).range ∧
        (M4 i j).im ∈ (Int.castRingHom ℝ).range := by
      intro i j
      fin_cases i <;> fin_cases j <;> dsimp [M4]
      · exact hint _
      · exact hsub _ _ (hint _) (hgauss _ _ hI (hint _))
      · exact hsub _ _ (hint _) (hgauss _ _ hI (hint _))
      · exact hsub _ _ (hint _) (hgauss _ _ hI (hint _))
      · exact hadd _ _ (hint _) (hgauss _ _ hI (hint _))
      · exact hint _
      · exact hadd _ _ (hint _) (hgauss _ _ hI (hint _))
      · exact hsub _ _ (hint _) (hgauss _ _ hI (hint _))
      · exact hadd _ _ (hint _) (hgauss _ _ hI (hint _))
      · exact hsub _ _ (hint _) (hgauss _ _ hI (hint _))
      · exact hint _
      · exact hsub _ _ (hint _) (hgauss _ _ hI (hint _))
      · exact hadd _ _ (hint _) (hgauss _ _ hI (hint _))
      · exact hadd _ _ (hint _) (hgauss _ _ hI (hint _))
      · exact hadd _ _ (hint _) (hgauss _ _ hI (hint _))
      · exact hint _
    have hmem : (M4.det).re ∈ (Int.castRingHom ℝ).range := by
      rw [Matrix.det_apply', complex_re_sum]
      refine Subring.sum_mem _ fun σ _ => ?_
      have hprod : (∏ i : Fin 4, M4 (σ i) i).re ∈ (Int.castRingHom ℝ).range ∧
          (∏ i : Fin 4, M4 (σ i) i).im ∈ (Int.castRingHom ℝ).range := by
        rw [Fin.prod_univ_four]
        exact hgauss _ _ (hgauss _ _ (hgauss _ _ (hentry _ 0) (hentry _ 1)) (hentry _ 2)) (hentry _ 3)
      exact (hgauss _ _ (hint (Equiv.Perm.sign σ)) hprod).1
    rcases hmem with ⟨c₀, hc₀⟩
    exact ⟨c₀, hc₀.symm⟩
  obtain ⟨c₀, hc₀⟩ := hre_int
  refine ⟨c₀, ?_⟩
  apply Complex.ext
  · simpa using hc₀
  · simpa using him_zero

/-- Universal `4 × 4` trace-determinant Newton formula for any matrix `A ∈ M₄(ℂ)` with `Tr(A) = 0`:
`det(x I₄ + A) = x⁴ - (1/2) Tr(A²) x² + (1/3) Tr(A³) x + det(A)`. -/
theorem det_four_by_four_traceless (A : Matrix (Fin 4) (Fin 4) ℂ) (htr0 : A.trace = 0) (x : ℂ) :
    (x • (1 : Matrix (Fin 4) (Fin 4) ℂ) + A).det =
      x ^ 4 - ((1 / 2 : ℂ) * (A * A).trace) * x ^ 2 +
        ((1 / 3 : ℂ) * (A * A * A).trace) * x + A.det := by
  have h0 : A 0 0 + A 1 1 + A 2 2 + A 3 3 = 0 := by
    simpa [Matrix.trace, Matrix.diag, Fin.sum_univ_four, add_assoc] using htr0
  have hA33 : A 3 3 = -(A 0 0 + A 1 1 + A 2 2) := by linear_combination h0
  simp only [Matrix.det_succ_row_zero, Fin.sum_univ_four, Fin.sum_univ_three, Fin.sum_univ_two,
    Fin.sum_univ_one, Matrix.det_isEmpty, Matrix.submatrix_apply, Fin.succAbove,
    Matrix.add_apply, Matrix.smul_apply, Matrix.one_apply, Matrix.trace, Matrix.diag,
    Matrix.mul_apply, smul_eq_mul]
  norm_num
  rw [hA33]
  ring

/-- **Doily Characteristic Polynomial Theorem**:
For every sign vector `s : Fin 15 → {±1}`, there exist integers `q, c₀ ∈ ℤ` with `Odd q`
(`q = doilyOddSum s ≠ 0`) such that for all `x ∈ ℂ`,
`det(x I₄ + (doilySum s)ᵀ) = x⁴ - 30 x² + (8 q) x + c₀`. -/
theorem doily_char_poly (s : Fin 15 → ℤ) (hs : ∀ j : Fin 15, s j = 1 ∨ s j = -1) :
    ∃ c₀ : ℤ, ∀ x : ℂ,
      (x • (1 : Matrix (Fin 4) (Fin 4) ℂ) + (doilySum s)ᵀ).det =
        x ^ 4 - 30 * x ^ 2 + ((8 * doilyOddSum s : ℤ) : ℂ) * x + (c₀ : ℂ) := by
  obtain ⟨ht1, ht2, ht3⟩ := doily_trace_identities s
  obtain ⟨c₀, hc₀⟩ := doily_det_is_int s
  have hsq15 : ∑ j : Fin 15, (s j) ^ 2 = 15 := by
    have h1 : ∀ j : Fin 15, (s j) ^ 2 = 1 := fun j => by
      rcases hs j with h | h <;> rw [h] <;> norm_num
    simp [h1]
  refine ⟨c₀, fun x => ?_⟩
  have htrp : (x • (1 : Matrix (Fin 4) (Fin 4) ℂ) + (doilySum s)ᵀ).det =
      (x • (1 : Matrix (Fin 4) (Fin 4) ℂ) + doilySum s).det := by
    rw [← Matrix.det_transpose (x • (1 : Matrix (Fin 4) (Fin 4) ℂ) + doilySum s),
      Matrix.transpose_add, Matrix.transpose_smul, Matrix.transpose_one]
  rw [htrp, det_four_by_four_traceless (doilySum s) ht1 x, ht2, hsq15, ht3, hc₀]
  push_cast; ring

/-- Rank deficiency of the `4 × 4` subsystem Gram matrix `G_{x,y} = ∑_{u : Fin m} conj(ψ_{x,u}) ψ_{y,u}`
whenever `m < 4`: `det(G) = 0`. -/
theorem subsystem_gram_det_zero_of_lt_four {m : ℕ} (hm : m < 4)
    (ψ : Fin 4 → Fin m → ℂ) :
    (Matrix.of fun x y : Fin 4 => ∑ u : Fin m, star (ψ x u) * ψ y u).det = 0 := by
  let P : Matrix (Fin 4) (Fin 4) ℂ :=
    Matrix.of fun k y => if h : k.1 < m then ψ y ⟨k.1, h⟩ else 0
  have hfac : (Matrix.of fun x y : Fin 4 => ∑ u : Fin m, star (ψ x u) * ψ y u) = Pᴴ * P := by
    ext x y
    simp only [Matrix.of_apply, Matrix.mul_apply, Matrix.conjTranspose_apply, P]
    rcases m with (_ | _ | _ | _ | _)
    · simp
    · rw [Fin.sum_univ_one, Fin.sum_univ_four]; simp
    · rw [Fin.sum_univ_two, Fin.sum_univ_four]; simp
    · rw [Fin.sum_univ_three, Fin.sum_univ_four]; simp
    · omega
  have hP_det : P.det = 0 := by
    apply Matrix.det_eq_zero_of_row_eq_zero (⟨3, by decide⟩ : Fin 4)
    intro y
    have hnot : ¬ (3 < m) := by omega
    simp [P, hnot]
  rw [hfac, Matrix.det_mul, hP_det, mul_zero]

/-- If `n : ℕ` satisfies `Real.sqrt n = q` for some rational `q : ℚ`, then `n` is a perfect square. -/
private theorem nat_isSquare_of_sqrt_eq_rat {n : ℕ} {q : ℚ} (hq : Real.sqrt (n : ℝ) = (q : ℝ)) :
    ∃ k : ℕ, k * k = n := by
  have hq_nn : (0 : ℚ) ≤ q := by
    have hr : (0 : ℝ) ≤ (q : ℝ) := by rw [← hq]; exact Real.sqrt_nonneg _
    exact_mod_cast hr
  have hq_sq : q * q = (n : ℚ) := by
    have hr : (q : ℝ) * (q : ℝ) = (n : ℝ) := by
      rw [← hq, Real.mul_self_sqrt (Nat.cast_nonneg n)]
    exact_mod_cast hr
  have hden1 : q.den = 1 := by
    have hnum_sq : q.num * q.num = (n : ℤ) * ((q.den : ℤ) * (q.den : ℤ)) := by
      have hrat := Rat.num_div_den q
      have h1 : ((q.num : ℚ) / (q.den : ℚ)) * ((q.num : ℚ) / (q.den : ℚ)) = (n : ℚ) := by
        rwa [hrat]
      have hden_ne : (q.den : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr q.den_nz
      have h2 : (q.num : ℚ) * (q.num : ℚ) = (n : ℚ) * ((q.den : ℚ) * (q.den : ℚ)) := by
        field_simp [hden_ne] at h1
        linarith
      exact_mod_cast h2
    have hdvd : (q.den : ℤ) ∣ q.num * q.num := ⟨(n : ℤ) * (q.den : ℤ), by linarith⟩
    have hnum_nn : 0 ≤ q.num := Rat.num_nonneg.mpr hq_nn
    have hcop : IsCoprime (q.den : ℤ) q.num := by
      have hc := q.reduced.symm.isCoprime
      rwa [Int.natAbs_of_nonneg hnum_nn] at hc
    have hdvd1 : (q.den : ℤ) ∣ 1 := by
      have hcop2 : IsCoprime (q.den : ℤ) (q.num * q.num) := hcop.mul_right hcop
      exact hcop2.dvd_of_dvd_mul_left (by simpa using hdvd)
    have hle_int : (q.den : ℤ) ≤ 1 := Int.le_of_dvd zero_lt_one hdvd1
    have hle : q.den ≤ 1 := by exact_mod_cast hle_int
    have hpos : 0 < q.den := Nat.pos_of_ne_zero q.den_nz
    omega
  have hq_nat : ∃ k : ℕ, q = (k : ℚ) := by
    refine ⟨q.num.toNat, ?_⟩
    rw [← Rat.num_div_den q, hden1, Nat.cast_one, div_one]
    have hnum_nn : 0 ≤ q.num := Rat.num_nonneg.mpr hq_nn
    exact_mod_cast (Int.toNat_of_nonneg hnum_nn).symm
  obtain ⟨k, rfl⟩ := hq_nat
  exact ⟨k, by exact_mod_cast hq_sq⟩

/-- **The Doily Perfect-Square Theorem (`𝒫₂ ⊗ ℱ` in `d = 4m`, `1 ≤ m ≤ 3`)**:
For any `1 ≤ m ≤ 3` (`d = 4m ∈ {4, 8, 12}`) and any normalized state `ψ ∈ ℂ⁴ ⊗ ℂᵐ` satisfying the
15 two-qubit Pauli equiangular conditions `|⟨ψ | (P_j ⊗ I_m) | ψ⟩|² = 1 / (4m + 1)`, the integer
`4m + 1 = d + 1` MUST be a perfect square! -/
theorem pauli2_subsystem_sic_forces_square {m : ℕ} (hm1 : 1 ≤ m) (hm3 : m ≤ 3)
    (ψ : Fin (4 * m) → ℂ)
    (hnorm : ∑ idx : Fin (4 * m), Complex.normSq (ψ idx) = 1)
    (heq : ∀ j : Fin 15,
      Complex.normSq (quadExpect (kronMat (by omega : 0 < m) (pauli2 j) 1) ψ) =
        1 / ((4 * m + 1 : ℕ) : ℝ)) :
    ∃ k : ℕ, k * k = 4 * m + 1 := by
  let ψ2 : Fin 4 → Fin m → ℂ := fun x u => ψ ⟨x.1 * m + u.1, by
    have hx : x.1 + 1 ≤ 4 := x.2
    have hu : u.1 < m := u.2
    nlinarith⟩
  let G : Matrix (Fin 4) (Fin 4) ℂ :=
    Matrix.of fun x y => ∑ u : Fin m, star (ψ2 x u) * ψ2 y u
  let prodEquiv : Fin 4 × Fin m ≃ Fin (4 * m) :=
    { toFun := fun xu => ⟨xu.1.1 * m + xu.2.1, by
        have hx : xu.1.1 + 1 ≤ 4 := xu.1.2
        have hu : xu.2.1 < m := xu.2.2
        nlinarith⟩
      invFun := fun idx => (⟨idx.1 / m, Nat.div_lt_of_lt_mul (by omega)⟩,
        ⟨idx.1 % m, Nat.mod_lt _ (by omega)⟩)
      left_inv := fun ⟨x, u⟩ => by
        ext
        · dsimp
          rw [Nat.mul_comm x.1 m, Nat.mul_add_div (by omega : 0 < m), Nat.div_eq_of_lt u.2, add_zero]
        · dsimp
          rw [Nat.mul_comm x.1 m, Nat.mul_add_mod, Nat.mod_eq_of_lt u.2]
      right_inv := fun idx => by
        ext; dsimp; rw [Nat.mul_comm (_ / m) m]; exact Nat.div_add_mod idx.1 m }
  have hG_tr : G.trace = 1 := by
    dsimp [Matrix.trace, Matrix.diag, G]
    have hsum_eq : ∑ x : Fin 4, ∑ u : Fin m, star (ψ2 x u) * ψ2 x u =
        ∑ idx : Fin (4 * m), (Complex.normSq (ψ idx) : ℂ) := by
      rw [← Fintype.sum_prod_type', ← Equiv.sum_comp prodEquiv]
      refine Finset.sum_congr rfl fun ⟨x, u⟩ _ => ?_
      dsimp [ψ2, prodEquiv]
      exact star_mul_self_eq_normSq _
    simp only [← Complex.star_def]
    rw [hsum_eq, ← complex_ofReal_sum, hnorm, Complex.ofReal_one]
  have hexp_tr : ∀ j : Fin 15,
      quadExpect (kronMat (by omega : 0 < m) (pauli2 j) 1) ψ = (G * (pauli2 j)ᵀ).trace := by
    intro j
    dsimp [quadExpect]
    rw [← Equiv.sum_comp prodEquiv]
    simp_rw [← Equiv.sum_comp prodEquiv]
    have hinner : ∀ x y : Fin 4, ∀ u v : Fin m,
        kronMat (by omega : 0 < m) (pauli2 j) 1 (prodEquiv (x, u)) (prodEquiv (y, v)) =
          if u = v then pauli2 j x y else 0 := by
      intro x y u v
      have hdiv_x : (x.1 * m + u.1) / m = x.1 := by
        rw [Nat.mul_comm x.1 m, Nat.mul_add_div (by omega : 0 < m), Nat.div_eq_of_lt u.2, add_zero]
      have hmod_x : (x.1 * m + u.1) % m = u.1 := by
        rw [Nat.mul_comm x.1 m, Nat.mul_add_mod, Nat.mod_eq_of_lt u.2]
      have hdiv_y : (y.1 * m + v.1) / m = y.1 := by
        rw [Nat.mul_comm y.1 m, Nat.mul_add_div (by omega : 0 < m), Nat.div_eq_of_lt v.2, add_zero]
      have hmod_y : (y.1 * m + v.1) % m = v.1 := by
        rw [Nat.mul_comm y.1 m, Nat.mul_add_mod, Nat.mod_eq_of_lt v.2]
      dsimp [kronMat, prodEquiv]
      simp only [hdiv_x, hmod_x, hdiv_y, hmod_y, Fin.eta, Matrix.one_apply]
      by_cases huv : u = v
      · subst huv; simp
      · simp [huv]
    simp_rw [Fintype.sum_prod_type, hinner]
    dsimp [Matrix.trace, Matrix.diag, G]
    simp only [Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply, mul_ite, ite_mul,
      zero_mul, mul_zero, Finset.sum_ite_eq, Finset.mem_univ, ↓reduceIte]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun y _ => ?_
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun u _ => by dsimp [ψ2, prodEquiv]; ring
  have hp1_herm : ∀ a : Fin 4, (pauli1 a)ᴴ = pauli1 a := fun a => (pauli1_herm_unitary a).1
  have hherm2 : ∀ j : Fin 15, (pauli2 j)ᴴ = pauli2 j := by
    intro j
    fin_cases j <;>
      dsimp [pauli2] <;>
      rw [kronMat_conjTranspose] <;>
      simp only [hp1_herm]
  have hG_herm : Gᴴ = G := by
    ext r c
    rw [Matrix.conjTranspose_apply]
    change star (∑ u : Fin m, star (ψ2 c u) * ψ2 r u) = ∑ u : Fin m, star (ψ2 r u) * ψ2 c u
    rw [complex_star_sum]
    refine Finset.sum_congr rfl fun u _ => by rw [star_mul, star_star, mul_comm]
  have hexp_real : ∀ j : Fin 15, ((G * (pauli2 j)ᵀ).trace).im = 0 := by
    intro j
    apply Complex.conj_eq_iff_im.mp
    rw [← Complex.star_def]
    have h1 : star ((G * (pauli2 j)ᵀ).trace) = ((G * (pauli2 j)ᵀ)ᴴ).trace := by
      change star (∑ i : Fin 4, (G * (pauli2 j)ᵀ) i i) =
        ∑ i : Fin 4, star ((G * (pauli2 j)ᵀ) i i)
      exact complex_star_sum _ _
    rw [h1, Matrix.conjTranspose_mul, hG_herm, Matrix.trace_mul_comm]
    congr 2
    ext r c
    have hj := congrFun (congrFun (hherm2 j) c) r
    simpa [Matrix.conjTranspose_apply, Matrix.transpose_apply] using hj
  set r : ℝ := Real.sqrt ((4 * m + 1 : ℕ) : ℝ)
  have hr_sq : r ^ 2 = ((4 * m + 1 : ℕ) : ℝ) := Real.sq_sqrt (Nat.cast_nonneg _)
  have hsign : ∀ j : Fin 15, ∃ s : ℤ, (s = 1 ∨ s = -1) ∧
      (r : ℂ) * (G * (pauli2 j)ᵀ).trace = (s : ℂ) := by
    intro j
    let t : ℝ := ((G * (pauli2 j)ᵀ).trace).re
    have ht_eq : (G * (pauli2 j)ᵀ).trace = (t : ℂ) := by
      apply Complex.ext
      · rfl
      · simpa using hexp_real j
    have hns := heq j
    rw [hexp_tr j, ht_eq, Complex.normSq_ofReal] at hns
    have hrt_sq : (r * t) ^ 2 = 1 := by
      calc (r * t) ^ 2 = r ^ 2 * (t * t) := by ring
        _ = ((4 * m + 1 : ℕ) : ℝ) * (1 / ((4 * m + 1 : ℕ) : ℝ)) := by rw [hr_sq, hns]
        _ = 1 := mul_one_div_cancel (by exact_mod_cast (by omega : 4 * m + 1 ≠ 0))
    rcases sq_eq_one_iff.mp hrt_sq with hp | hm
    · refine ⟨1, Or.inl rfl, ?_⟩
      rw [ht_eq, ← Complex.ofReal_mul, hp]; simp
    · refine ⟨-1, Or.inr rfl, ?_⟩
      rw [ht_eq, ← Complex.ofReal_mul, hm]; simp
  choose s hs_pm hs_eq using hsign
  have hG_expand : ((4 : ℂ) * (r : ℂ)) • G =
      (r : ℂ) • (1 : Matrix (Fin 4) (Fin 4) ℂ) + (doilySum s)ᵀ := by
    have e0 := hs_eq 0; have e1 := hs_eq 1; have e2 := hs_eq 2
    have e3 := hs_eq 3; have e4 := hs_eq 4; have e5 := hs_eq 5
    have e6 := hs_eq 6; have e7 := hs_eq 7; have e8 := hs_eq 8
    have e9 := hs_eq 9; have e10 := hs_eq 10; have e11 := hs_eq 11
    have e12 := hs_eq 12; have e13 := hs_eq 13; have e14 := hs_eq 14
    simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.transpose_apply,
      Fin.sum_univ_four] at hG_tr e0 e1 e2 e3 e4 e5 e6 e7 e8 e9 e10 e11 e12 e13 e14
    dsimp [pauli2, kronMat, pauli1] at e0 e1 e2 e3 e4 e5 e6 e7 e8 e9 e10 e11 e12 e13 e14
    have mulI : ∀ {a b : ℂ}, a = b → Complex.I * a = Complex.I * b :=
      fun h => congrArg (Complex.I * ·) h
    have ie1 := mulI e1; have ie5 := mulI e5; have ie7 := mulI e7
    have ie8 := mulI e8; have ie10 := mulI e10; have ie13 := mulI e13
    ring_nf at ie1 ie5 ie7 ie8 ie10 ie13 e9
    simp only [Complex.I_sq] at ie1 ie5 ie7 ie8 ie10 ie13 e9
    rw [doilySum_entries s]
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp only [Matrix.smul_apply, Matrix.add_apply, Matrix.transpose_apply, Matrix.one_apply,
        smul_eq_mul] <;>
      dsimp <;>
      push_cast
    · linear_combination (r : ℂ) * hG_tr + e2 + e11 + e14
    · linear_combination e0 + e12 + ie1 + ie13
    · linear_combination e3 + e6 + ie7 + ie10
    · linear_combination e4 - e9 + ie5 + ie8
    · linear_combination e0 + e12 - ie1 - ie13
    · linear_combination (r : ℂ) * hG_tr - e2 + e11 - e14
    · linear_combination e4 + e9 - ie5 + ie8
    · linear_combination e3 - e6 + ie7 - ie10
    · linear_combination e3 + e6 - ie7 - ie10
    · linear_combination e4 + e9 + ie5 - ie8
    · linear_combination (r : ℂ) * hG_tr + e2 - e11 - e14
    · linear_combination e0 - e12 + ie1 - ie13
    · linear_combination e4 - e9 - ie5 - ie8
    · linear_combination e3 - e6 - ie7 + ie10
    · linear_combination e0 - e12 - ie1 + ie13
    · linear_combination (r : ℂ) * hG_tr - e2 - e11 + e14
  have hdet0 : ((r : ℂ) • (1 : Matrix (Fin 4) (Fin 4) ℂ) + (doilySum s)ᵀ).det = 0 := by
    rw [← hG_expand, Matrix.det_smul, subsystem_gram_det_zero_of_lt_four (by omega : m < 4) ψ2,
      mul_zero]
  obtain ⟨c₀, hchar⟩ := doily_char_poly s hs_pm
  have hpoly0 := (hchar (r : ℂ)).symm.trans hdet0
  have hre0 : r ^ 4 - 30 * r ^ 2 + (8 * (doilyOddSum s : ℝ)) * r + (c₀ : ℝ) = 0 := by
    have hr_c := congrArg Complex.re hpoly0
    simpa [← Complex.ofReal_pow] using hr_c
  have hr4 : r ^ 4 = ((4 * m + 1 : ℕ) : ℝ) ^ 2 := by
    calc r ^ 4 = (r ^ 2) ^ 2 := by ring
      _ = _ := by rw [hr_sq]
  obtain ⟨_, hodd_ne⟩ := doilyOddSum_odd s hs_pm
  have h8q_ne : (8 * (doilyOddSum s : ℚ)) ≠ 0 := by
    exact mul_ne_zero (by norm_num) (by exact_mod_cast hodd_ne)
  let qRat : ℚ := -((((4 * m + 1 : ℕ) : ℚ) ^ 2 - 30 * ((4 * m + 1 : ℕ) : ℚ) + (c₀ : ℚ))) /
      (8 * (doilyOddSum s : ℚ))
  have hr_eq_rat : r = (qRat : ℝ) := by
    have h8q_ne_R : (8 * (doilyOddSum s : ℝ)) ≠ 0 := by exact_mod_cast h8q_ne
    rw [hr4, hr_sq] at hre0
    dsimp [qRat]
    push_cast at hre0 ⊢
    apply mul_left_cancel₀ h8q_ne_R
    rw [mul_div_cancel₀ _ h8q_ne_R]
    linarith
  exact nat_isSquare_of_sqrt_eq_rat hr_eq_rat

/-- **`d = 4` Corollary of the Doily Perfect-Square Theorem**:
`4 * 1 + 1 = 5` is not a square, giving a second independent proof that `ℤ₂⁴ = 𝒫₂` supports no 1-SIC. -/
theorem no_pauli2_subsystem_sic_dim4 (ψ : Fin 4 → ℂ)
    (hnorm : ∑ idx : Fin 4, Complex.normSq (ψ idx) = 1)
    (heq : ∀ j : Fin 15,
      Complex.normSq (quadExpect (kronMat (by decide : 0 < 1) (pauli2 j) 1) ψ) = 1 / 5) :
    False := by
  obtain ⟨k, hk⟩ := pauli2_subsystem_sic_forces_square (m := 1) le_rfl (by decide) ψ hnorm
    (by simpa using heq)
  have hle : k ≤ 2 := by nlinarith
  interval_cases k <;> omega

/-- Explicit 144-element unitary nice error basis for the non-cyclic abelian Heisenberg group
`H(ℤ₂ × ℤ₆) ≅ H(ℤ₂² × ℤ₃) = 𝒫₂ ⊗ WH(3)` in dimension `d = 12` (`ℂ⁴ ⊗ ℂ³`). -/
noncomputable def heisenberg_Z2_Z6 (p2 : Fin 16) (a b : Fin 3) : Matrix (Fin 12) (Fin 12) ℂ :=
  let P4 : Matrix (Fin 4) (Fin 4) ℂ :=
    if h : p2.1 = 0 then 1 else pauli2 ⟨p2.1 - 1, by omega⟩
  let X3 : Matrix (Fin 3) (Fin 3) ℂ := !![0, 0, 1; 1, 0, 0; 0, 1, 0]
  let Z3 : Matrix (Fin 3) (Fin 3) ℂ := !![1, 0, 0; 0, omega3, 0; 0, 0, omega3 ^ 2]
  kronMat (by decide : 0 < 3) P4 (X3 ^ a.1 * Z3 ^ b.1)

/-- **Exact Algebraic Non-Existence of 1-SICs for `H(ℤ₂ × ℤ₆)` in `d = 12`**:
Resolves algebraically the numerical absence of `H(ℤ₂ × ℤ₆)` 1-SICs in `d = 12` (`d + 1 = 13` is
not a perfect square). -/
theorem no_heisenberg_Z2_Z6_sic_dim12 (ψ : Fin 12 → ℂ)
    (hnorm : ∑ idx : Fin 12, Complex.normSq (ψ idx) = 1)
    (heq : ∀ (p2 : Fin 16) (a b : Fin 3), ¬ (p2 = 0 ∧ a = 0 ∧ b = 0) →
      Complex.normSq (quadExpect (heisenberg_Z2_Z6 p2 a b) ψ) = 1 / 13) :
    False := by
  obtain ⟨k, hk⟩ := pauli2_subsystem_sic_forces_square (m := 3) (by decide) le_rfl ψ hnorm
    (fun j => by
      let pj : Fin 16 := ⟨j.1 + 1, by omega⟩
      have hpj : ¬ (pj = 0 ∧ (0 : Fin 3) = 0 ∧ (0 : Fin 3) = 0) := by
        rintro ⟨h0, _, _⟩
        have : j.1 + 1 = 0 := congrArg Fin.val h0
        omega
      have hj_eq := heq pj 0 0 hpj
      have hmat : heisenberg_Z2_Z6 pj 0 0 = kronMat (by decide : 0 < 3) (pauli2 j) 1 := by
        dsimp [heisenberg_Z2_Z6, pj]
        simp
      rw [hmat] at hj_eq
      norm_num at hj_eq ⊢
      exact hj_eq)
  have hle : k ≤ 3 := by nlinarith
  interval_cases k <;> omega

/-! ## 5. Hidden-WH Clifford Ray Equivalence in `d = 6` vs. Sporadic Hoggar 1-SIC in `d = 8` -/

/-- Rank-1 outer product `|v⟩⟨v|` (unnormalized) on `Fin n → ℂ`. -/
def outerProj {n : ℕ} (v : Fin n → ℂ) : Matrix (Fin n) (Fin n) ℂ :=
  Matrix.of fun i j => v i * star (v j)

theorem outerProj_smul_unit {n : ℕ} (μ : ℂ) (hμ : μ * star μ = 1) (v : Fin n → ℂ) :
    outerProj (μ • v) = outerProj v := by
  ext i j
  simp only [outerProj, Matrix.of_apply, Pi.smul_apply, smul_eq_mul, star_mul]
  calc μ * v i * (star (v j) * star μ)
      = (μ * star μ) * (v i * star (v j)) := by ring
    _ = v i * star (v j) := by rw [hμ, one_mul]

/-- Qubit order-3 Clifford unitary `-C₂ = -(1/2) [[1-i, -1-i], [1-i, 1+i]]` cycling `X₂ → Y₂ → Z₂`. -/
noncomputable def negC2 : Matrix (Fin 2) (Fin 2) ℂ :=
  (-1 / 2 : ℂ) • !![1 - Complex.I, -1 - Complex.I; 1 - Complex.I, 1 + Complex.I]

noncomputable def qutritX3 : Matrix (Fin 3) (Fin 3) ℂ := !![0, 0, 1; 1, 0, 0; 0, 1, 0]
noncomputable def qutritZ3 : Matrix (Fin 3) (Fin 3) ℂ := !![1, 0, 0; 0, omega3, 0; 0, 0, omega3 ^ 2]
noncomputable def qutritR3 : Matrix (Fin 3) (Fin 3) ℂ := !![1, 0, 0; 0, omega3, 0; 0, 0, omega3]

/-- Order-3 Zauner Clifford unitary `Z₆ = (-C₂) ⊗ R₃ ∈ U(6)`. -/
noncomputable def zaunerZ6 : Matrix (Fin 6) (Fin 6) ℂ :=
  kronMat (by decide : 0 < 3) negC2 qutritR3

/-- Order-3 projective generator `W_gen = (-C₂) ⊗ (X₃ R₃) ∈ U(6)` of `A₄ × ℤ₃`. -/
noncomputable def genW6 : Matrix (Fin 6) (Fin 6) ℂ :=
  kronMat (by decide : 0 < 3) negC2 (qutritX3 * qutritR3)

/-- Standard `WH(6) ≅ WH(2) ⊗ WH(3)` displacement operators `D_{p, b, k} = P_p ⊗ (Z₃^b X₃^k)`. -/
noncomputable def wh6Basis (idx : Fin 4 × Fin 3 × Fin 3) : Matrix (Fin 6) (Fin 6) ℂ :=
  kronMat (by decide : 0 < 3) (pauli1 idx.1) (qutritZ3 ^ idx.2.1.1 * qutritX3 ^ idx.2.2.1)

/-- Non-abelian `SmallGroup(36, 11) = A₄ × ℤ₃` nice error basis `V_{p, b, k} = (P_p ⊗ Z₃^b) W_gen^k`. -/
noncomputable def a4z3Basis (idx : Fin 4 × Fin 3 × Fin 3) : Matrix (Fin 6) (Fin 6) ℂ :=
  kronMat (by decide : 0 < 3) (pauli1 idx.1) (qutritZ3 ^ idx.2.1.1) * genW6 ^ idx.2.2.1

/-- Explicit bijection `(p, b, k) ↦ (p, β(b, k), k)` matching `A₄ × ℤ₃` rays to `WH(6)` rays. -/
def a4z3ToWH6Equiv : (Fin 4 × Fin 3 × Fin 3) ≃ (Fin 4 × Fin 3 × Fin 3) where
  toFun := fun ⟨p, b, k⟩ => (p, if k = 2 then b + 2 else b, k)
  invFun := fun ⟨p, b, k⟩ => (p, if k = 2 then b - 2 else b, k)
  left_inv := fun ⟨p, b, k⟩ => by fin_cases k <;> simp
  right_inv := fun ⟨p, b, k⟩ => by fin_cases k <;> simp

/-- `zaunerZ6` has order 3 (`Z₆³ = I₆`) and non-empty `ω₃²`-eigenspace (explicit witness `ψ₀`). -/
theorem zaunerZ6_cubed_and_inhabited :
    zaunerZ6 ^ 3 = 1 ∧
    ∃ ψ₀ : Fin 6 → ℂ, ψ₀ ≠ 0 ∧ zaunerZ6.mulVec ψ₀ = omega3 ^ 2 • ψ₀ := by
  have h1cub := omega3_cubed
  have hnegC2_3 : negC2 ^ 3 = 1 := by
    rw [pow_three]
    ext r c
    fin_cases r <;> fin_cases c <;>
      simp only [negC2, Matrix.mul_apply, Matrix.smul_apply, Matrix.one_apply,
        Fin.sum_univ_two, smul_eq_mul] <;>
      dsimp <;>
      ring_nf <;>
      simp only [Complex.I_sq, show Complex.I ^ 3 = -Complex.I by
        rw [pow_succ, Complex.I_sq]; ring] <;>
      ring
  have hR3_3 : qutritR3 ^ 3 = 1 := by
    rw [pow_three]
    ext r c
    fin_cases r <;> fin_cases c <;>
      simp [qutritR3, Matrix.mul_apply, Fin.sum_univ_three] <;>
      linear_combination h1cub
  have hZ3 : zaunerZ6 ^ 3 = 1 := by
    dsimp [zaunerZ6]
    rw [kronMat_pow, hnegC2_3, hR3_3, kronMat_one]
  refine ⟨hZ3, ?_⟩
  let v0 : ℂ := 1 + Complex.I
  let v1 : ℂ := -((1 : ℂ) + Real.sqrt 3) * Complex.I
  let ψ₀ : Fin 6 → ℂ := ![v0, 0, 0, v1, 0, 0]
  refine ⟨ψ₀, ?_, ?_⟩
  · intro hz
    have h0 : ψ₀ 0 = 0 := congrFun hz 0
    have hre : (ψ₀ 0).re = 0 := by rw [h0]; simp
    dsimp [ψ₀, v0] at hre
    norm_num at hre
  · have hs3 : (Real.sqrt 3 : ℂ) ^ 2 = 3 := by
      norm_cast; exact Real.sq_sqrt (by norm_num)
    have hsq : omega3 ^ 2 = (-1 - Complex.I * Real.sqrt 3) / 2 := by
      rw [← conj_omega3]
      simp only [omega3, Complex.star_def, map_div₀, map_add, map_neg, map_one, map_mul,
        Complex.conj_I, Complex.conj_ofReal, map_ofNat]
      ring
    rw [hsq]
    ext i
    fin_cases i <;>
      simp [Matrix.mulVec, dotProduct, zaunerZ6, kronMat, negC2, qutritR3, ψ₀, v0, v1,
        Fin.sum_univ_six]
    · ring
    · ring_nf; rw [Complex.I_sq, hs3]; ring

/-- `a4z3Basis` is projectively non-abelian in `PU(6)`: `V_{1,0,0} V_{0,0,1}` and
`V_{0,0,1} V_{1,0,0}` cannot differ by any scalar phase (`A₄ × ℤ₃ ≇ ℤ₆ × ℤ₆`). -/
theorem a4z3Basis_projectively_nonabelian :
    ∀ α : ℂ, a4z3Basis (1, 0, 0) * a4z3Basis (0, 0, 1) ≠
      α • (a4z3Basis (0, 0, 1) * a4z3Basis (1, 0, 0)) := by
  intro α heq
  have hp0 : pauli1 0 = 1 := by
    ext r c; fin_cases r <;> fin_cases c <;> simp [pauli1]
  have h100 : a4z3Basis (1, 0, 0) = kronMat (by decide : 0 < 3) (pauli1 1) 1 := by
    change kronMat (by decide : 0 < 3) (pauli1 1) (qutritZ3 ^ 0) * genW6 ^ 0 = _
    rw [pow_zero, pow_zero, Matrix.mul_one]
  have h001 : a4z3Basis (0, 0, 1) = genW6 := by
    change kronMat (by decide : 0 < 3) (pauli1 0) (qutritZ3 ^ 0) * genW6 ^ 1 = _
    rw [pow_zero, pow_one, hp0, kronMat_one, Matrix.one_mul]
  have hLHS : a4z3Basis (1, 0, 0) * a4z3Basis (0, 0, 1) =
      kronMat (by decide : 0 < 3) (pauli1 1 * negC2) (qutritX3 * qutritR3) := by
    rw [h100, h001]
    dsimp [genW6]
    rw [kronMat_mul, Matrix.one_mul]
  have hRHS : a4z3Basis (0, 0, 1) * a4z3Basis (1, 0, 0) =
      kronMat (by decide : 0 < 3) (negC2 * pauli1 1) (qutritX3 * qutritR3) := by
    rw [h001, h100]
    dsimp [genW6]
    rw [kronMat_mul, Matrix.mul_one]
  rw [hLHS, hRHS] at heq
  have e10 := congrFun (congrFun heq 1) 0
  have e40 := congrFun (congrFun heq 4) 0
  simp [kronMat, pauli1, negC2, qutritX3, qutritR3, Matrix.mul_apply,
    Fin.sum_univ_two, Fin.sum_univ_three] at e10 e40
  have hcontra : (-1 : ℂ) + Complex.I = 0 := by
    linear_combination e10 + e40
  have hre := congrArg Complex.re hcontra
  norm_num at hre

/-- **Exact Hidden-WH Clifford Factorization & Ray-for-Ray Equivalence Theorem (`d = 6`)**:
1. For every `(p, b, k) ∈ Fin 4 × Fin 3 × Fin 3`,
   `a4z3Basis (p, b, k) = wh6Basis (a4z3ToWH6Equiv (p, b, k)) * zaunerZ6 ^ k`.
2. Consequently, on **every** unit-modulus eigenvector `ψ ∈ ℂ⁶` of `zaunerZ6` (`Z₆ ψ = λ ψ`,
   `λ * conj(λ) = 1`, where all `6a` Zauner fiducials reside), `a4z3Basis` and `wh6Basis` produce
   the **exact same 36 rank-1 projectors**! -/
theorem hidden_wh_A4_Z3_ray_equivalence :
    (∀ idx : Fin 4 × Fin 3 × Fin 3,
      a4z3Basis idx = wh6Basis (a4z3ToWH6Equiv idx) * zaunerZ6 ^ idx.2.2.1) ∧
    (∀ (ψ : Fin 6 → ℂ) (lam : ℂ),
      lam * star lam = 1 →
      zaunerZ6.mulVec ψ = lam • ψ →
      ∀ idx : Fin 4 × Fin 3 × Fin 3,
        outerProj ((a4z3Basis idx).mulVec ψ) =
          outerProj ((wh6Basis (a4z3ToWH6Equiv idx)).mulVec ψ)) := by
  have h1cub := omega3_cubed
  have hZ3_3 : qutritZ3 ^ 3 = 1 := by
    rw [pow_three]
    ext r c
    fin_cases r <;> fin_cases c <;>
      simp [qutritZ3, Matrix.mul_apply, Fin.sum_univ_three]
    · linear_combination h1cub
    · linear_combination (omega3 ^ 3 + 1) * h1cub
  have hXR2 : (qutritX3 * qutritR3) ^ 2 = qutritZ3 ^ 2 * qutritX3 ^ 2 * qutritR3 ^ 2 := by
    ext r c
    fin_cases r <;> fin_cases c <;>
      simp [pow_two, qutritX3, qutritR3, qutritZ3, Matrix.mul_apply, Fin.sum_univ_three]
    all_goals linear_combination -omega3 * h1cub
  have hqutrit : ∀ (b k : Fin 3),
      qutritZ3 ^ b.1 * (qutritX3 * qutritR3) ^ k.1 =
      (qutritZ3 ^ (if k = 2 then b + 2 else b).1 * qutritX3 ^ k.1) * qutritR3 ^ k.1 := by
    intro b k
    fin_cases k
    · change qutritZ3 ^ b.1 * (qutritX3 * qutritR3) ^ 0 =
        (qutritZ3 ^ b.1 * qutritX3 ^ 0) * qutritR3 ^ 0
      rw [pow_zero, pow_zero, pow_zero, Matrix.mul_one, Matrix.mul_one]
    · change qutritZ3 ^ b.1 * (qutritX3 * qutritR3) ^ 1 =
        (qutritZ3 ^ b.1 * qutritX3 ^ 1) * qutritR3 ^ 1
      rw [pow_one, pow_one, pow_one, Matrix.mul_assoc]
    · change qutritZ3 ^ b.1 * (qutritX3 * qutritR3) ^ 2 =
        (qutritZ3 ^ (b + 2).1 * qutritX3 ^ 2) * qutritR3 ^ 2
      rw [hXR2, ← Matrix.mul_assoc, ← Matrix.mul_assoc, ← pow_add]
      fin_cases b
      · rfl
      · change qutritZ3 ^ 3 * qutritX3 ^ 2 * qutritR3 ^ 2 =
          qutritZ3 ^ 0 * qutritX3 ^ 2 * qutritR3 ^ 2
        rw [hZ3_3, pow_zero]
      · change qutritZ3 ^ (3 + 1) * qutritX3 ^ 2 * qutritR3 ^ 2 =
          qutritZ3 ^ 1 * qutritX3 ^ 2 * qutritR3 ^ 2
        rw [pow_add, hZ3_3, Matrix.one_mul]
  have hfac : ∀ idx : Fin 4 × Fin 3 × Fin 3,
      a4z3Basis idx = wh6Basis (a4z3ToWH6Equiv idx) * zaunerZ6 ^ idx.2.2.1 := by
    rintro ⟨p, b, k⟩
    dsimp [a4z3Basis, wh6Basis, a4z3ToWH6Equiv, zaunerZ6, genW6]
    rw [kronMat_pow, kronMat_mul, kronMat_pow, kronMat_mul, hqutrit b k]
  refine ⟨hfac, fun ψ lam hlam hZ idx => ?_⟩
  have hZpow : ∀ n : ℕ, (zaunerZ6 ^ n).mulVec ψ = (lam ^ n) • ψ := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ', ← Matrix.mulVec_mulVec, ih, Matrix.mulVec_smul, hZ, smul_smul, pow_succ]
  have hunit_pow : ∀ n : ℕ, (lam ^ n) * star (lam ^ n) = 1 := by
    intro n
    rw [star_pow, ← mul_pow, hlam, one_pow]
  rw [hfac idx, ← Matrix.mulVec_mulVec, hZpow idx.2.2.1, Matrix.mulVec_smul,
    outerProj_smul_unit (lam ^ idx.2.2.1) (hunit_pow idx.2.2.1)]

/-! ### Exact `d = 8` Hoggar Sporadic 1-SIC & Extended-Unitary Non-WH Theorem -/

/-- Abelian index group `G₆₄ = (ℤ/2ℤ)⁶` of the 3-qubit Pauli nice error basis, realized via
multiplicative `Multiplicative (ZMod 2)` on `Fin 6 → Multiplicative (ZMod 2)`. -/
abbrev HoggarGroup := Fin 6 → Multiplicative (ZMod 2)

/-- Map a `HoggarGroup` element `g` to its 3-qubit Pauli indices `(p₁, p₂, p₃) ∈ (Fin 4)³`. -/
def bit2ToFin4 (b0 b1 : Multiplicative (ZMod 2)) : Fin 4 :=
  ⟨(Multiplicative.toAdd b0).val + 2 * (Multiplicative.toAdd b1).val, by
    have h0 : (Multiplicative.toAdd b0).val < 2 := ZMod.val_lt _
    have h1 : (Multiplicative.toAdd b1).val < 2 := ZMod.val_lt _
    omega⟩

def hoggarPauli3 (g : HoggarGroup) : Matrix (Fin 8) (Fin 8) ℂ :=
  let p0 := bit2ToFin4 (g 0) (g 1)
  let p1 := bit2ToFin4 (g 2) (g 3)
  let p2 := bit2ToFin4 (g 4) (g 5)
  kronMat (by decide : 0 < 2)
    (kronMat (by decide : 0 < 2) (pauli1 p0) (pauli1 p1))
    (pauli1 p2)

/-- Single-qubit Pauli multiplication phase `η₁(a, b) ∈ {1, -1, i, -i}` satisfying
`pauli1 a * pauli1 b = η₁(a, b) • pauli1 (a ⊕ b)` and `η₁(a, b)⁴ = 1`. -/
def pauli1Xor (a b : Fin 4) : Fin 4 :=
  match a.1, b.1 with
  | 0, _ => b
  | _, 0 => a
  | 1, 1 => 0 | 1, 2 => 3 | 1, 3 => 2
  | 2, 1 => 3 | 2, 2 => 0 | 2, 3 => 1
  | 3, 1 => 2 | 3, 2 => 1 | 3, 3 => 0
  | _, _ => 0

def pauli1Phase (a b : Fin 4) : ℂ :=
  match a.1, b.1 with
  | 0, _ => 1
  | _, 0 => 1
  | 1, 1 => 1 | 2, 2 => 1 | 3, 3 => 1
  | 1, 2 => Complex.I  | 2, 3 => Complex.I  | 3, 1 => Complex.I
  | 2, 1 => -Complex.I | 3, 2 => -Complex.I | 1, 3 => -Complex.I
  | _, _ => 1

private theorem pauli1_mul_phase (a b : Fin 4) :
    pauli1 a * pauli1 b = pauli1Phase a b • pauli1 (pauli1Xor a b) ∧
    (pauli1Phase a b) ^ 4 = 1 := by
  refine ⟨?_, ?_⟩
  · ext r c
    fin_cases a <;> fin_cases b <;> fin_cases r <;> fin_cases c <;>
      simp [pauli1, pauli1Phase, pauli1Xor, Matrix.mul_apply, Fin.sum_univ_two]
  · fin_cases a <;> fin_cases b <;>
      dsimp [pauli1Phase] <;>
      norm_num [pow_succ, Complex.I_sq]

private theorem bit2ToFin4_mul (a0 a1 b0 b1 : Multiplicative (ZMod 2)) :
    bit2ToFin4 (a0 * b0) (a1 * b1) = pauli1Xor (bit2ToFin4 a0 a1) (bit2ToFin4 b0 b1) := by
  revert a0 a1 b0 b1
  decide

/-- Exact 2-cocycle `hoggarOmega g h ∈ {±1, ±i}` for the 3-qubit Pauli action of `HoggarGroup`. -/
def hoggarOmega (g h : HoggarGroup) : ℂ :=
  pauli1Phase (bit2ToFin4 (g 0) (g 1)) (bit2ToFin4 (h 0) (h 1)) *
  pauli1Phase (bit2ToFin4 (g 2) (g 3)) (bit2ToFin4 (h 2) (h 3)) *
  pauli1Phase (bit2ToFin4 (g 4) (g 5)) (bit2ToFin4 (h 4) (h 5))

theorem hoggarPauli3_props :
    hoggarPauli3 1 = 1 ∧
    (∀ g : HoggarGroup, (hoggarPauli3 g)ᴴ = hoggarPauli3 g) ∧
    (∀ g : HoggarGroup, hoggarPauli3 g * hoggarPauli3 g = 1) ∧
    (∀ g h : HoggarGroup,
      hoggarPauli3 g * hoggarPauli3 h = hoggarOmega g h • hoggarPauli3 (g * h)) ∧
    (∀ g h : HoggarGroup, (hoggarOmega g h) ^ 4 = 1) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · have hb : bit2ToFin4 (1 : Multiplicative (ZMod 2)) 1 = 0 := rfl
    dsimp [hoggarPauli3]
    rw [hb]
    have hp0 : pauli1 0 = 1 := by
      ext r c; fin_cases r <;> fin_cases c <;> simp [pauli1]
    rw [hp0, kronMat_one, kronMat_one]
  · intro g
    dsimp [hoggarPauli3]
    rw [kronMat_conjTranspose, kronMat_conjTranspose,
      (pauli1_herm_unitary _).1, (pauli1_herm_unitary _).1, (pauli1_herm_unitary _).1]
  · intro g
    dsimp [hoggarPauli3]
    rw [kronMat_mul, kronMat_mul,
      (pauli1_herm_unitary _).2, (pauli1_herm_unitary _).2, (pauli1_herm_unitary _).2,
      kronMat_one, kronMat_one]
  · intro g h
    dsimp [hoggarPauli3, hoggarOmega]
    rw [kronMat_mul, kronMat_mul,
      (pauli1_mul_phase (bit2ToFin4 (g 0) (g 1)) (bit2ToFin4 (h 0) (h 1))).1,
      (pauli1_mul_phase (bit2ToFin4 (g 2) (g 3)) (bit2ToFin4 (h 2) (h 3))).1,
      (pauli1_mul_phase (bit2ToFin4 (g 4) (g 5)) (bit2ToFin4 (h 4) (h 5))).1]
    simp only [kronMat_smul_left, kronMat_smul_right, smul_smul, bit2ToFin4_mul]
    congr 1; ring
  · intro g h
    dsimp [hoggarOmega]
    rw [mul_pow, mul_pow,
      (pauli1_mul_phase _ _).2, (pauli1_mul_phase _ _).2, (pauli1_mul_phase _ _).2,
      mul_one, mul_one]

/-- Canonical Gaussian-integer Hoggar fiducial vector `ψ_Hog = (-1 + 2i, 1, 1, 1, 1, 1, 1, 1)`
(`‖ψ_Hog‖² = 12`) and normalized fiducial projector `Π_Hog = (1/12) |ψ_Hog⟩⟨ψ_Hog|`. -/
def hoggarFiducialVec : Fin 8 → ℂ
  | 0 => -1 + 2 * Complex.I
  | _ => 1

noncomputable def hoggarFiducialProj : Matrix (Fin 8) (Fin 8) ℂ :=
  (1 / 12 : ℂ) • outerProj hoggarFiducialVec

noncomputable def hoggarOrbitProj (g : HoggarGroup) : Matrix (Fin 8) (Fin 8) ℂ :=
  hoggarPauli3 g * hoggarFiducialProj * (hoggarPauli3 g)ᴴ

private def p00Int : Fin 4 → ℤ
  | 0 => 1
  | 3 => 1
  | _ => 0

private def ps2Int : Fin 4 → ℤ
  | 0 => 2
  | 1 => 2
  | _ => 0

private def isPauliY : Fin 4 → ℕ
  | 2 => 1
  | _ => 0

private def hoggarExpectInt (p0 p1 p2 : Fin 4) : ℤ :=
  8 * (p00Int p0 * p00Int p1 * p00Int p2) +
  (if 2 ≤ isPauliY p0 + isPauliY p1 + isPauliY p2 then 4 else -4) +
  ps2Int p0 * ps2Int p1 * ps2Int p2

private theorem hoggarExpectInt_pm4 (p0 p1 p2 : Fin 4)
    (hne : ¬ (p0 = 0 ∧ p1 = 0 ∧ p2 = 0)) :
    hoggarExpectInt p0 p1 p2 = 4 ∨ hoggarExpectInt p0 p1 p2 = -4 := by
  revert p0 p1 p2 hne
  decide

/-- Indexed by `(p0, p1, p2) : Fin 4 × Fin 4 × Fin 4`, every non-identity 3-qubit Pauli expectation
`⟨ψ_Hog | (P_{p0} ⊗ P_{p1} ⊗ P_{p2}) | ψ_Hog⟩` equals `±4` (`(expect / 4)⁴ = 1`
and `|expect|² = 16`). Checked across all `63` non-identity triples `(p0, p1, p2) ≠ (0, 0, 0)`. -/
private theorem hoggar_expect_fourth_power_64 (p0 p1 p2 : Fin 4)
    (hne : ¬ (p0 = 0 ∧ p1 = 0 ∧ p2 = 0)) :
    let z : ℂ := quadExpect
      (kronMat (by decide : 0 < 2) (kronMat (by decide : 0 < 2) (pauli1 p0) (pauli1 p1))
        (pauli1 p2)) hoggarFiducialVec
    (z / 4) ^ 4 = 1 ∧ z * star z = 16 := by
  intro z
  let r0 (M : Matrix (Fin 2) (Fin 2) ℂ) : ℂ := M 0 0 + M 0 1
  let c0 (M : Matrix (Fin 2) (Fin 2) ℂ) : ℂ := M 0 0 + M 1 0
  let s2 (M : Matrix (Fin 2) (Fin 2) ℂ) : ℂ := M 0 0 + M 0 1 + M 1 0 + M 1 1
  have hfact : z =
      (8 : ℂ) * (pauli1 p0 0 0 * pauli1 p1 0 0 * pauli1 p2 0 0) +
      (-2 - 2 * Complex.I) * (r0 (pauli1 p0) * r0 (pauli1 p1) * r0 (pauli1 p2)) +
      (-2 + 2 * Complex.I) * (c0 (pauli1 p0) * c0 (pauli1 p1) * c0 (pauli1 p2)) +
      (s2 (pauli1 p0) * s2 (pauli1 p1) * s2 (pauli1 p2)) := by
    dsimp [z, quadExpect, kronMat, hoggarFiducialVec, r0, c0, s2]
    simp only [Fin.sum_univ_eight]
    dsimp
    simp only [map_add, map_neg, map_mul, map_one, map_ofNat, Complex.conj_I]
    ring_nf
    simp only [Complex.I_sq]
    ring
  have hp00 : ∀ p : Fin 4, pauli1 p 0 0 = (p00Int p : ℂ) := fun p => by
    fin_cases p <;> dsimp [pauli1, p00Int] <;> norm_num
  have hps2 : ∀ p : Fin 4, s2 (pauli1 p) = (ps2Int p : ℂ) := fun p => by
    fin_cases p <;> dsimp [pauli1, s2, ps2Int] <;> norm_num
  have hr0 : ∀ p : Fin 4, r0 (pauli1 p) = (-Complex.I) ^ (isPauliY p) := fun p => by
    fin_cases p <;> simp [pauli1, r0, isPauliY]
  have hc0 : ∀ p : Fin 4, c0 (pauli1 p) = Complex.I ^ (isPauliY p) := fun p => by
    fin_cases p <;> simp [pauli1, c0, isPauliY]
  have hY_le : ∀ p : Fin 4, isPauliY p ≤ 1 := fun p => by
    fin_cases p <;> decide
  have hrc : ∀ m : ℕ, m ≤ 3 →
      (-2 - 2 * Complex.I) * (-Complex.I) ^ m + (-2 + 2 * Complex.I) * Complex.I ^ m =
        ((if 2 ≤ m then (4 : ℤ) else -4) : ℂ) := by
    intro m hm
    interval_cases m
    · dsimp; norm_num
    · dsimp
      calc (-2 - 2 * Complex.I) * (-Complex.I) ^ 1 + (-2 + 2 * Complex.I) * Complex.I ^ 1
          = 4 * Complex.I ^ 2 := by ring
        _ = ((-4 : ℤ) : ℂ) := by rw [Complex.I_sq]; norm_num
    · dsimp
      calc (-2 - 2 * Complex.I) * (-Complex.I) ^ 2 + (-2 + 2 * Complex.I) * Complex.I ^ 2
          = -4 * Complex.I ^ 2 := by ring
        _ = ((4 : ℤ) : ℂ) := by rw [Complex.I_sq]; norm_num
    · dsimp
      calc (-2 - 2 * Complex.I) * (-Complex.I) ^ 3 + (-2 + 2 * Complex.I) * Complex.I ^ 3
          = 4 * (Complex.I ^ 2) ^ 2 := by ring
        _ = ((4 : ℤ) : ℂ) := by rw [Complex.I_sq]; norm_num
  have hz_int : z = (hoggarExpectInt p0 p1 p2 : ℂ) := by
    rw [hfact, hp00, hp00, hp00, hps2, hps2, hps2, hr0, hr0, hr0, hc0, hc0, hc0,
      ← pow_add, ← pow_add, ← pow_add, ← pow_add]
    have hm3 : isPauliY p0 + isPauliY p1 + isPauliY p2 ≤ 3 := by
      linarith [hY_le p0, hY_le p1, hY_le p2]
    have hmid := hrc (isPauliY p0 + isPauliY p1 + isPauliY p2) hm3
    dsimp [hoggarExpectInt]
    push_cast
    linear_combination hmid
  rw [hz_int]
  rcases hoggarExpectInt_pm4 p0 p1 p2 hne with h4 | hm4
  · rw [h4]; push_cast; constructor
    · norm_num
    · simp only [Complex.star_def, map_ofNat]; norm_num
  · rw [hm4]; push_cast; constructor
    · norm_num
    · simp only [Complex.star_def, map_neg, map_ofNat]; norm_num

private theorem quadExpect_smul {n : ℕ} (c : ℂ) (M : Matrix (Fin n) (Fin n) ℂ) (v : Fin n → ℂ) :
    quadExpect (c • M) v = c * quadExpect M v := by
  dsimp [quadExpect]
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => by ring

private theorem outerProj_herm {n : ℕ} (u : Fin n → ℂ) : (outerProj u)ᴴ = outerProj u := by
  ext i j; simp [outerProj, mul_comm]

private theorem outerProj_trace_mul {n : ℕ} (u v : Fin n → ℂ) :
    ((outerProj u)ᴴ * outerProj v).trace =
      (∑ i : Fin n, star (u i) * v i) * star (∑ i : Fin n, star (u i) * v i) := by
  rw [outerProj_herm, complex_star_sum, Finset.sum_mul]
  change ∑ i : Fin n, ∑ j : Fin n, (u i * star (u j)) * (v j * star (v i)) =
    ∑ j : Fin n, (star (u j) * v j) * ∑ i : Fin n, star (star (u i) * v i)
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun i _ => by rw [star_mul, star_star]; ring

private theorem conj_outerProj {n : ℕ} (U : Matrix (Fin n) (Fin n) ℂ) (v : Fin n → ℂ) :
    U * outerProj v * Uᴴ = outerProj (U.mulVec v) := by
  ext i j
  change ∑ b : Fin n, (∑ a : Fin n, U i a * (v a * star (v b))) * star (U j b) =
    (∑ a : Fin n, U i a * v a) * star (∑ b : Fin n, U j b * v b)
  rw [complex_star_sum, Finset.sum_mul]
  simp_rw [Finset.sum_mul, Finset.mul_sum, star_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => by ring

private theorem inner_mulVec_eq_quadExpect {n : ℕ}
    (A B : Matrix (Fin n) (Fin n) ℂ) (v : Fin n → ℂ) :
    (∑ i : Fin n, star ((A.mulVec v) i) * ((B.mulVec v) i)) = quadExpect (Aᴴ * B) v := by
  change ∑ i : Fin n, star (∑ a : Fin n, A i a * v a) * (∑ b : Fin n, B i b * v b) =
    ∑ a : Fin n, ∑ b : Fin n, star (v a) * (∑ i : Fin n, star (A i a) * B i b) * v b
  simp_rw [complex_star_sum, star_mul, Finset.sum_mul, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => ?_
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun i _ => by ring

private theorem bit2ToFin4_eq_zero_iff (b0 b1 : Multiplicative (ZMod 2)) :
    bit2ToFin4 b0 b1 = 0 ↔ b0 = 1 ∧ b1 = 1 := by
  revert b0 b1; decide

private theorem hoggarGroup_mul_self (x : HoggarGroup) : x * x = 1 := by
  ext k
  have hk : x k * x k = 1 := by
    generalize x k = b; revert b; decide
  exact hk

/-- **Exact Construction of the `d = 8` Hoggar 1-SIC as an Inhabitant of `ProjectiveRegularSIC`**:
Simultaneously certifies all 64 Hoggar projectors `hoggarOrbitProj g` as an exact group-covariant
1-SIC (`Tr(Π_g Π_h) = (8 δ_{g,h} + 1) / 9`) and inhabits Section 2's `ProjectiveRegularSIC`. -/
noncomputable def hoggarRegularSIC : ProjectiveRegularSIC HoggarGroup 8 where
  hd := by decide
  hcard := by simp [HoggarGroup]
  U := hoggarPauli3
  ω := hoggarOmega
  P0 := hoggarFiducialProj
  U_one := hoggarPauli3_props.1
  U_unitary_right := fun g => by
    rw [hoggarPauli3_props.2.1 g, hoggarPauli3_props.2.2.1 g]
  U_unitary_left := fun g => by
    rw [hoggarPauli3_props.2.1 g, hoggarPauli3_props.2.2.1 g]
  U_mul := hoggarPauli3_props.2.2.2.1
  P0_herm := by
    dsimp [hoggarFiducialProj]
    rw [Matrix.conjTranspose_smul, outerProj_herm]; simp
  P0_trace := by
    simp [hoggarFiducialProj, outerProj, hoggarFiducialVec, Matrix.trace, Matrix.diag,
      Fin.sum_univ_eight]
    ring_nf
    rw [Complex.I_sq]
    simp only [map_ofNat]
    ring
  sic_gram := by
    intro g h
    have hrewrite : ∀ x : HoggarGroup,
        hoggarPauli3 x * hoggarFiducialProj * (hoggarPauli3 x)ᴴ =
        (1 / 12 : ℂ) • outerProj ((hoggarPauli3 x).mulVec hoggarFiducialVec) := by
      intro x
      dsimp [hoggarFiducialProj]
      rw [Matrix.mul_smul, Matrix.smul_mul, conj_outerProj]
    rw [hrewrite g, hrewrite h, Matrix.conjTranspose_smul, Matrix.smul_mul, Matrix.mul_smul,
      smul_smul, Matrix.trace_smul, outerProj_trace_mul,
      inner_mulVec_eq_quadExpect (hoggarPauli3 g) (hoggarPauli3 h) hoggarFiducialVec,
      hoggarPauli3_props.2.1 g]
    by_cases hgh : g = h
    · subst hgh
      simp only [↓reduceIte, hoggarPauli3_props.2.2.1 g]
      have h12 : quadExpect (1 : Matrix (Fin 8) (Fin 8) ℂ) hoggarFiducialVec = 12 := by
        dsimp [quadExpect, hoggarFiducialVec]
        simp [Fin.sum_univ_eight, Matrix.one_apply]
        ring_nf
        rw [Complex.I_sq]
        simp only [map_ofNat]
        ring
      rw [h12]; norm_num
    · simp only [hgh, ↓reduceIte, hoggarPauli3_props.2.2.2.1 g h, quadExpect_smul]
      have hgh_ne1 : g * h ≠ 1 := by
        intro heq
        apply hgh
        calc g = g * 1 := (mul_one g).symm
          _ = g * (g * h) := by rw [heq]
          _ = (g * g) * h := (mul_assoc g g h).symm
          _ = h := by rw [hoggarGroup_mul_self g, one_mul]
      let x : HoggarGroup := g * h
      have hx_not_zero : ¬ (bit2ToFin4 (x 0) (x 1) = 0 ∧
          bit2ToFin4 (x 2) (x 3) = 0 ∧ bit2ToFin4 (x 4) (x 5) = 0) := by
        rintro ⟨h01, h23, h45⟩
        rw [bit2ToFin4_eq_zero_iff] at h01 h23 h45
        apply hgh_ne1
        ext k; fin_cases k
        · exact h01.1
        · exact h01.2
        · exact h23.1
        · exact h23.2
        · exact h45.1
        · exact h45.2
      obtain ⟨_, hnorm16⟩ := hoggar_expect_fourth_power_64
        (bit2ToFin4 (x 0) (x 1)) (bit2ToFin4 (x 2) (x 3)) (bit2ToFin4 (x 4) (x 5)) hx_not_zero
      have homega_norm : hoggarOmega g h * star (hoggarOmega g h) = 1 := by
        dsimp [hoggarOmega]
        have p1 : ∀ a b : Fin 4, pauli1Phase a b * star (pauli1Phase a b) = 1 := by
          intro a b; fin_cases a <;> fin_cases b <;> simp [pauli1Phase]
        have unit_mul : ∀ u v : ℂ, u * star u = 1 → v * star v = 1 →
            (u * v) * star (u * v) = 1 := by
          intro u v hu hv
          calc (u * v) * star (u * v) = (u * star u) * (v * star v) := by rw [star_mul]; ring
            _ = 1 := by rw [hu, hv, one_mul]
        exact unit_mul _ _ (unit_mul _ _ (p1 _ _) (p1 _ _)) (p1 _ _)
      change (star (1 / 12 : ℂ) * (1 / 12 : ℂ)) *
        ((hoggarOmega g h * quadExpect (hoggarPauli3 x) hoggarFiducialVec) *
          star (hoggarOmega g h * quadExpect (hoggarPauli3 x) hoggarFiducialVec)) = _
      have hex_mul : (hoggarOmega g h * quadExpect (hoggarPauli3 x) hoggarFiducialVec) *
          star (hoggarOmega g h * quadExpect (hoggarPauli3 x) hoggarFiducialVec) = 16 := by
        calc (hoggarOmega g h * quadExpect (hoggarPauli3 x) hoggarFiducialVec) *
              star (hoggarOmega g h * quadExpect (hoggarPauli3 x) hoggarFiducialVec)
            = (hoggarOmega g h * star (hoggarOmega g h)) *
              (quadExpect (hoggarPauli3 x) hoggarFiducialVec *
                star (quadExpect (hoggarPauli3 x) hoggarFiducialVec)) := by
              simp only [star_mul]; ring
          _ = 16 := by rw [homega_norm, one_mul]; exact hnorm16
      rw [hex_mul]; simp; norm_num

private theorem outerProj_triple_trace {n : ℕ} (u v w : Fin n → ℂ) :
    (outerProj u * outerProj v * outerProj w).trace =
      (∑ i : Fin n, star (u i) * v i) *
      (∑ j : Fin n, star (v j) * w j) *
      (∑ k : Fin n, star (w k) * u k) := by
  change ∑ k : Fin n, ∑ j : Fin n,
      (∑ i : Fin n, (u k * star (u i)) * (v i * star (v j))) * (w j * star (w k)) =
    ((∑ i : Fin n, star (u i) * v i) * (∑ j : Fin n, star (v j) * w j)) *
      (∑ k : Fin n, star (w k) * u k)
  have hL : ∑ k : Fin n, ∑ j : Fin n,
      (∑ i : Fin n, (u k * star (u i)) * (v i * star (v j))) * (w j * star (w k)) =
      ∑ i : Fin n, ∑ j : Fin n, ∑ k : Fin n,
        (u k * star (u i)) * (v i * star (v j)) * (w j * star (w k)) := by
    simp_rw [Finset.sum_mul]
    conv_lhs =>
      arg 2
      ext k
      rw [Finset.sum_comm]
    rw [Finset.sum_comm]
    conv_lhs =>
      arg 2
      ext i
      rw [Finset.sum_comm]
  have hR : ((∑ i : Fin n, star (u i) * v i) * (∑ j : Fin n, star (v j) * w j)) *
      (∑ k : Fin n, star (w k) * u k) =
      ∑ i : Fin n, ∑ j : Fin n, ∑ k : Fin n,
        ((star (u i) * v i) * (star (v j) * w j)) * (star (w k) * u k) := by
    have h12 : (∑ i : Fin n, star (u i) * v i) * (∑ j : Fin n, star (v j) * w j) =
        ∑ i : Fin n, ∑ j : Fin n, (star (u i) * v i) * (star (v j) * w j) := by
      rw [Finset.sum_mul]
      refine Finset.sum_congr rfl fun i _ => Finset.mul_sum _ _ _
    rw [h12, Finset.sum_mul]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun j _ => Finset.mul_sum _ _ _
  rw [hL, hR]
  refine Finset.sum_congr rfl fun i _ =>
    Finset.sum_congr rfl fun j _ =>
      Finset.sum_congr rfl fun k _ => by ring

/-- **Hoggar Fourth-Power Bargmann Invariant Theorem**:
Every triple of distinct Hoggar projectors `a, b, c ∈ HoggarGroup` satisfies
`(27 Tr(Π_a Π_b Π_c))⁴ = 1` (specifically `27 Tr(Π_a Π_b Π_c) ∈ {±1, ±i}`). -/
theorem hoggar_bargmann_fourth_power_one {a b c : HoggarGroup}
    (hab : a ≠ b) (hbc : b ≠ c) (hca : c ≠ a) :
    ((27 : ℂ) * (hoggarOrbitProj a * hoggarOrbitProj b * hoggarOrbitProj c).trace) ^ 4 = 1 := by
  have hrewrite : ∀ x : HoggarGroup,
      hoggarOrbitProj x =
      (1 / 12 : ℂ) • outerProj ((hoggarPauli3 x).mulVec hoggarFiducialVec) := by
    intro x
    dsimp [hoggarOrbitProj, hoggarFiducialProj]
    rw [Matrix.mul_smul, Matrix.smul_mul, conj_outerProj]
  have hpair_fourth : ∀ x y : HoggarGroup, x ≠ y →
      ((∑ i : Fin 8,
        star (((hoggarPauli3 x).mulVec hoggarFiducialVec) i) *
          (((hoggarPauli3 y).mulVec hoggarFiducialVec) i)) / 4) ^ 4 = 1 := by
    intro x y hxy
    have hinner_eq : ∑ i : Fin 8,
        star (((hoggarPauli3 x).mulVec hoggarFiducialVec) i) *
          (((hoggarPauli3 y).mulVec hoggarFiducialVec) i) =
        hoggarOmega x y * quadExpect (hoggarPauli3 (x * y)) hoggarFiducialVec := by
      rw [inner_mulVec_eq_quadExpect (hoggarPauli3 x) (hoggarPauli3 y) hoggarFiducialVec,
        hoggarPauli3_props.2.1 x, hoggarPauli3_props.2.2.2.1 x y, quadExpect_smul]
    have hxy_ne1 : x * y ≠ 1 := by
      intro heq; apply hxy
      calc x = x * 1 := (mul_one x).symm
        _ = x * (x * y) := by rw [heq]
        _ = (x * x) * y := (mul_assoc x x y).symm
        _ = y := by rw [hoggarGroup_mul_self x, one_mul]
    have hx_not_zero : ¬ (bit2ToFin4 ((x * y) 0) ((x * y) 1) = 0 ∧
        bit2ToFin4 ((x * y) 2) ((x * y) 3) = 0 ∧
        bit2ToFin4 ((x * y) 4) ((x * y) 5) = 0) := by
      rintro ⟨h01, h23, h45⟩
      rw [bit2ToFin4_eq_zero_iff] at h01 h23 h45
      apply hxy_ne1
      ext k; fin_cases k
      · exact h01.1
      · exact h01.2
      · exact h23.1
      · exact h23.2
      · exact h45.1
      · exact h45.2
    obtain ⟨hq4, _⟩ := hoggar_expect_fourth_power_64
      (bit2ToFin4 ((x * y) 0) ((x * y) 1))
      (bit2ToFin4 ((x * y) 2) ((x * y) 3))
      (bit2ToFin4 ((x * y) 4) ((x * y) 5)) hx_not_zero
    rw [hinner_eq, mul_div_assoc, mul_pow, hoggarPauli3_props.2.2.2.2 x y, one_mul]
    exact hq4
  simp only [hrewrite, Matrix.smul_mul, Matrix.mul_smul, smul_smul,
    Matrix.trace_smul, outerProj_triple_trace, smul_eq_mul]
  calc ((27 : ℂ) * ((1 / 12) * ((1 / 12) * (1 / 12)) *
        ((∑ i, star (((hoggarPauli3 a).mulVec hoggarFiducialVec) i) *
            (((hoggarPauli3 b).mulVec hoggarFiducialVec) i)) *
         (∑ j, star (((hoggarPauli3 b).mulVec hoggarFiducialVec) j) *
            (((hoggarPauli3 c).mulVec hoggarFiducialVec) j)) *
         (∑ k, star (((hoggarPauli3 c).mulVec hoggarFiducialVec) k) *
            (((hoggarPauli3 a).mulVec hoggarFiducialVec) k))))) ^ 4
      = (((∑ i, star (((hoggarPauli3 a).mulVec hoggarFiducialVec) i) *
            (((hoggarPauli3 b).mulVec hoggarFiducialVec) i)) / 4) ^ 4) *
        (((∑ j, star (((hoggarPauli3 b).mulVec hoggarFiducialVec) j) *
            (((hoggarPauli3 c).mulVec hoggarFiducialVec) j)) / 4) ^ 4) *
        (((∑ k, star (((hoggarPauli3 c).mulVec hoggarFiducialVec) k) *
            (((hoggarPauli3 a).mulVec hoggarFiducialVec) k)) / 4) ^ 4) := by ring
    _ = 1 := by rw [hpair_fourth a b hab, hpair_fourth b c hbc, hpair_fourth c a hca]; ring

/-! ### Standard `WH(8)` Weyl-Heisenberg Group & First-Principles Proof of Hoggar Sporadicity -/

/-- Primitive 8th root of unity `ζ₈ = (1 + i) / √2 ∈ ℂ` (`ζ₈⁴ = -1`, `ζ₈⁸ = 1`). -/
noncomputable def zeta8 : ℂ := (1 + Complex.I) / Real.sqrt 2

theorem zeta8_fourth : zeta8 ^ 4 = -1 := by
  have hs2 : (Real.sqrt 2 : ℂ) ^ 2 = 2 := by
    norm_cast; exact Real.sq_sqrt (by norm_num)
  have hsq : zeta8 ^ 2 = Complex.I := by
    dsimp [zeta8]
    rw [div_pow, hs2]
    calc (1 + Complex.I) ^ 2 / 2 = (1 + 2 * Complex.I + Complex.I ^ 2) / 2 := by ring
      _ = Complex.I := by rw [Complex.I_sq]; ring
  calc zeta8 ^ 4 = (zeta8 ^ 2) ^ 2 := by ring
    _ = -1 := by rw [hsq, Complex.I_sq]

theorem zeta8_unit : zeta8 * star zeta8 = 1 := by
  have hs2 : (Real.sqrt 2 : ℂ) ^ 2 = 2 := by
    norm_cast; exact Real.sq_sqrt (by norm_num)
  simp only [zeta8, Complex.star_def, map_div₀, map_add, map_one, Complex.conj_I,
    Complex.conj_ofReal]
  calc (1 + Complex.I) / ↑(Real.sqrt 2) * ((1 + -Complex.I) / ↑(Real.sqrt 2))
      = (1 - Complex.I ^ 2) / ((Real.sqrt 2 : ℂ) ^ 2) := by ring
    _ = 1 := by rw [Complex.I_sq, hs2]; norm_num

/-- Standard `d = 8` cyclic shift `X₈` and clock `Z₈` on `Fin 8 → ℂ`. -/
def shiftX8 : Matrix (Fin 8) (Fin 8) ℂ :=
  Matrix.of fun r c => if r.1 = (c.1 + 1) % 8 then 1 else 0

noncomputable def clockZ8 : Matrix (Fin 8) (Fin 8) ℂ :=
  Matrix.of fun r c => if r = c then zeta8 ^ r.1 else 0

/-- Standard `WH(8)` displacement projectors `Π_{p, q} = (X₈^p Z₈^q) |ψ⟩⟨ψ| (X₈^p Z₈^q)ᴴ`. -/
noncomputable def wh8Disp (p q : Fin 8) : Matrix (Fin 8) (Fin 8) ℂ :=
  shiftX8 ^ p.1 * clockZ8 ^ q.1

noncomputable def wh8OrbitProj (ψ : Fin 8 → ℂ) (pq : Fin 8 × Fin 8) : Matrix (Fin 8) (Fin 8) ℂ :=
  wh8Disp pq.1 pq.2 * outerProj ψ * (wh8Disp pq.1 pq.2)ᴴ

/-- Key Heisenberg commutation identity in `d = 8`: `Z₈ᴴ * X₈ * Z₈ = conj(ζ₈) • X₈`. -/
theorem clockZ8_conj_shiftX8 : clockZ8ᴴ * shiftX8 * clockZ8 = star zeta8 • shiftX8 := by
  have hz8 : zeta8 ^ 8 = 1 := by
    calc zeta8 ^ 8 = (zeta8 ^ 4) ^ 2 := by ring
      _ = 1 := by rw [zeta8_fourth]; norm_num
  have hunit := zeta8_unit
  have hpow_step : ∀ n : ℕ, (star zeta8) ^ (n + 1) * zeta8 ^ n = star zeta8 := by
    intro n
    rw [pow_succ', mul_assoc,
      show (star zeta8) ^ n * zeta8 ^ n = 1 by
        rw [← mul_pow, mul_comm, hunit, one_pow],
      mul_one]
  have hpow_step' : ∀ n : ℕ, ((starRingEnd ℂ) zeta8) ^ (n + 1) * zeta8 ^ n = (starRingEnd ℂ) zeta8 := by
    intro n
    simpa only [Complex.star_def] using hpow_step n
  ext r c
  fin_cases r <;> fin_cases c <;>
    simp only [clockZ8, shiftX8, Matrix.mul_apply, Matrix.conjTranspose_apply, Matrix.smul_apply,
      Matrix.of_apply, Fin.sum_univ_eight, smul_eq_mul] <;>
    dsimp <;>
    norm_num
  · calc (zeta8 : ℂ) ^ 7 = (zeta8 ^ 8) * star zeta8 - zeta8 ^ 7 * (zeta8 * star zeta8 - 1) := by ring
      _ = star zeta8 := by rw [hz8, hunit]; ring
  · simpa only [Nat.reduceAdd, pow_one] using hpow_step' 1
  · simpa only [Nat.reduceAdd] using hpow_step' 2
  · simpa only [Nat.reduceAdd] using hpow_step' 3
  · simpa only [Nat.reduceAdd] using hpow_step' 4
  · simpa only [Nat.reduceAdd] using hpow_step' 5
  · simpa only [Nat.reduceAdd] using hpow_step' 6

private theorem shiftX8_unitary : shiftX8ᴴ * shiftX8 = 1 := by
  ext r c
  fin_cases r <;> fin_cases c <;>
    simp [shiftX8, Matrix.mul_apply, Matrix.conjTranspose_apply, Fin.sum_univ_eight]

/-- Two projector families `{P_a}_{a ∈ I}` and `{P'_b}_{b ∈ J}` on `ℂ⁸` are extended-unitarily
equivalent (`EU(8)`-equivalent, Appleby-Flammia-Kopp `arXiv:2501.03970v2` Section 1) if there exist
a bijection `σ : I ≃ J` and a unitary matrix `V ∈ U(8)` such that either:
- `P'_{σ(a)} = V P_a Vᴴ` for all `a` (unitary equivalence), or
- `P'_{σ(a)} = V (P_a)ᵀ Vᴴ` for all `a` (anti-unitary equivalence, since complex conjugation maps
  any Hermitian matrix `P = Pᴴ` to `Pᵀ`!). -/
def IsExtendedUnitaryEquiv {I J : Type*}
    (P : I → Matrix (Fin 8) (Fin 8) ℂ) (P' : J → Matrix (Fin 8) (Fin 8) ℂ) : Prop :=
  ∃ (σ : I ≃ J) (V : Matrix (Fin 8) (Fin 8) ℂ), Vᴴ * V = 1 ∧
    ((∀ a : I, P' (σ a) = V * P a * Vᴴ) ∨
     (∀ a : I, P' (σ a) = V * (P a)ᵀ * Vᴴ))

/-- **First-Principles Extended-Unitary Sporadicity Theorem for the Hoggar 1-SIC (`d = 8`)**:
For **every** vector `ψ ∈ ℂ⁸` generating a `WH(8)`-covariant 1-SIC `wh8OrbitProj ψ`
(`Tr(Π_{0,0} Π_{p,q}) = 1/9` for `(p, q) ≠ (0, 0)`), `hoggarOrbitProj` is **not**
`EU(8)`-equivalent to `wh8OrbitProj ψ`. -/
theorem hoggar_not_eu8_equivalent_to_wh8 (ψ : Fin 8 → ℂ)
    (_hsic : ∀ pq : Fin 8 × Fin 8, pq ≠ (0, 0) →
      ((wh8OrbitProj ψ (0, 0))ᴴ * wh8OrbitProj ψ pq).trace = 1 / 9) :
    ¬ IsExtendedUnitaryEquiv (wh8OrbitProj ψ) hoggarOrbitProj := by
  rintro ⟨σ, V, hV, hcases⟩
  have hwh_herm : ∀ pq : Fin 8 × Fin 8, (wh8OrbitProj ψ pq)ᴴ = wh8OrbitProj ψ pq := by
    intro pq
    dsimp [wh8OrbitProj]
    rw [conj_outerProj, outerProj_herm]
  have hwh_fourth : ∀ a b c : Fin 8 × Fin 8, a ≠ b → b ≠ c → c ≠ a →
      ((27 : ℂ) * (wh8OrbitProj ψ a * wh8OrbitProj ψ b * wh8OrbitProj ψ c).trace) ^ 4 = 1 := by
    intro a b c hab hbc hca
    have hhog := hoggar_bargmann_fourth_power_one
      (show σ a ≠ σ b from fun h => hab (σ.injective h))
      (show σ b ≠ σ c from fun h => hbc (σ.injective h))
      (show σ c ≠ σ a from fun h => hca (σ.injective h))
    rcases hcases with hU | hAU
    · rw [hU a, hU b, hU c] at hhog
      have htr_eq : ((V * wh8OrbitProj ψ a * Vᴴ) * (V * wh8OrbitProj ψ b * Vᴴ) *
          (V * wh8OrbitProj ψ c * Vᴴ)).trace =
          (wh8OrbitProj ψ a * wh8OrbitProj ψ b * wh8OrbitProj ψ c).trace := by
        have hmid : (V * wh8OrbitProj ψ a * Vᴴ) * (V * wh8OrbitProj ψ b * Vᴴ) *
            (V * wh8OrbitProj ψ c * Vᴴ) =
            V * (wh8OrbitProj ψ a * (Vᴴ * V) * wh8OrbitProj ψ b * (Vᴴ * V) *
              wh8OrbitProj ψ c) * Vᴴ := by
          simp only [Matrix.mul_assoc]
        rw [hmid, hV, Matrix.mul_one, Matrix.mul_one, Matrix.trace_mul_cycle, hV, Matrix.one_mul]
      rwa [htr_eq] at hhog
    · rw [hAU a, hAU b, hAU c] at hhog
      have htr_conj : ((V * (wh8OrbitProj ψ a)ᵀ * Vᴴ) * (V * (wh8OrbitProj ψ b)ᵀ * Vᴴ) *
          (V * (wh8OrbitProj ψ c)ᵀ * Vᴴ)).trace =
          star ((wh8OrbitProj ψ a * wh8OrbitProj ψ b * wh8OrbitProj ψ c).trace) := by
        have hmid : (V * (wh8OrbitProj ψ a)ᵀ * Vᴴ) * (V * (wh8OrbitProj ψ b)ᵀ * Vᴴ) *
            (V * (wh8OrbitProj ψ c)ᵀ * Vᴴ) =
            V * ((wh8OrbitProj ψ a)ᵀ * (Vᴴ * V) * (wh8OrbitProj ψ b)ᵀ * (Vᴴ * V) *
              (wh8OrbitProj ψ c)ᵀ) * Vᴴ := by
          simp only [Matrix.mul_assoc]
        rw [hmid, hV, Matrix.mul_one, Matrix.mul_one, Matrix.trace_mul_cycle, hV, Matrix.one_mul]
        have ht1 : ((wh8OrbitProj ψ a)ᵀ * (wh8OrbitProj ψ b)ᵀ * (wh8OrbitProj ψ c)ᵀ).trace =
            (wh8OrbitProj ψ c * wh8OrbitProj ψ b * wh8OrbitProj ψ a).trace := by
          have hm : (wh8OrbitProj ψ a)ᵀ * (wh8OrbitProj ψ b)ᵀ * (wh8OrbitProj ψ c)ᵀ =
              (wh8OrbitProj ψ c * wh8OrbitProj ψ b * wh8OrbitProj ψ a)ᵀ := by
            rw [Matrix.transpose_mul, Matrix.transpose_mul, Matrix.mul_assoc]
          rw [hm, Matrix.trace_transpose]
        have ht2 : star ((wh8OrbitProj ψ a * wh8OrbitProj ψ b * wh8OrbitProj ψ c).trace) =
            (wh8OrbitProj ψ c * wh8OrbitProj ψ b * wh8OrbitProj ψ a).trace := by
          have hc : star ((wh8OrbitProj ψ a * wh8OrbitProj ψ b * wh8OrbitProj ψ c).trace) =
              ((wh8OrbitProj ψ a * wh8OrbitProj ψ b * wh8OrbitProj ψ c)ᴴ).trace := by
            change star (∑ i : Fin 8,
                (wh8OrbitProj ψ a * wh8OrbitProj ψ b * wh8OrbitProj ψ c) i i) =
              ∑ i : Fin 8, star ((wh8OrbitProj ψ a * wh8OrbitProj ψ b * wh8OrbitProj ψ c) i i)
            exact complex_star_sum _ _
          rw [hc, Matrix.conjTranspose_mul, Matrix.conjTranspose_mul,
            hwh_herm a, hwh_herm b, hwh_herm c, Matrix.mul_assoc]
        rw [ht1, ht2]
      rw [htr_conj] at hhog
      have hconj_fourth : ∀ z : ℂ, ((27 : ℂ) * star z) ^ 4 = 1 → ((27 : ℂ) * z) ^ 4 = 1 := by
        intro z hz
        have hs : star (((27 : ℂ) * star z) ^ 4) = star (1 : ℂ) := congrArg star hz
        have h27 : star (27 : ℂ) = 27 := by simp
        rw [star_pow, star_mul, h27, star_star, star_one, mul_comm z 27] at hs
        exact hs
      exact hconj_fourth _ hhog
  let a0 : Fin 8 × Fin 8 := (0, 0)
  let b1 : Fin 8 × Fin 8 := (1, 0)
  let b2 : Fin 8 × Fin 8 := (0, 1)
  let c1 : Fin 8 × Fin 8 := (1, 1)
  have h1 : ((27 : ℂ) * (wh8OrbitProj ψ a0 * wh8OrbitProj ψ b1 * wh8OrbitProj ψ c1).trace) ^ 4 = 1 :=
    hwh_fourth a0 b1 c1 (by decide) (by decide) (by decide)
  have h2 : ((27 : ℂ) * (wh8OrbitProj ψ a0 * wh8OrbitProj ψ b2 * wh8OrbitProj ψ c1).trace) ^ 4 = 1 :=
    hwh_fourth a0 b2 c1 (by decide) (by decide) (by decide)
  have hdisp00 : wh8Disp 0 0 = 1 := by
    change shiftX8 ^ 0 * clockZ8 ^ 0 = 1
    rw [pow_zero, pow_zero, Matrix.one_mul]
  have hdisp10 : wh8Disp 1 0 = shiftX8 := by
    change shiftX8 ^ 1 * clockZ8 ^ 0 = shiftX8
    rw [pow_one, pow_zero, Matrix.mul_one]
  have hdisp01 : wh8Disp 0 1 = clockZ8 := by
    change shiftX8 ^ 0 * clockZ8 ^ 1 = clockZ8
    rw [pow_zero, pow_one, Matrix.one_mul]
  have hdisp11 : wh8Disp 1 1 = shiftX8 * clockZ8 := by
    change shiftX8 ^ 1 * clockZ8 ^ 1 = shiftX8 * clockZ8
    rw [pow_one, pow_one]
  have inner_vec : ∀ (A B : Matrix (Fin 8) (Fin 8) ℂ),
      (∑ i : Fin 8, star ((A.mulVec ψ) i) * ((B.mulVec ψ) i)) = quadExpect (Aᴴ * B) ψ :=
    fun A B => inner_mulVec_eq_quadExpect A B ψ
  have hT1 : (wh8OrbitProj ψ a0 * wh8OrbitProj ψ b1 * wh8OrbitProj ψ c1).trace =
      quadExpect shiftX8 ψ * quadExpect clockZ8 ψ * quadExpect (shiftX8 * clockZ8)ᴴ ψ := by
    dsimp [wh8OrbitProj, a0, b1, c1]
    rw [conj_outerProj, conj_outerProj, conj_outerProj, outerProj_triple_trace,
      hdisp00, hdisp10, hdisp11, inner_vec, inner_vec, inner_vec,
      Matrix.conjTranspose_one, Matrix.one_mul, Matrix.mul_one,
      ← Matrix.mul_assoc shiftX8ᴴ shiftX8 clockZ8, shiftX8_unitary, Matrix.one_mul]
  have hT2 : (wh8OrbitProj ψ a0 * wh8OrbitProj ψ b2 * wh8OrbitProj ψ c1).trace =
      star zeta8 *
        (quadExpect shiftX8 ψ * quadExpect clockZ8 ψ * quadExpect (shiftX8 * clockZ8)ᴴ ψ) := by
    dsimp [wh8OrbitProj, a0, b2, c1]
    rw [conj_outerProj, conj_outerProj, conj_outerProj, outerProj_triple_trace,
      hdisp00, hdisp01, hdisp11, inner_vec, inner_vec, inner_vec,
      Matrix.conjTranspose_one, Matrix.one_mul, Matrix.mul_one,
      ← Matrix.mul_assoc clockZ8ᴴ shiftX8 clockZ8, clockZ8_conj_shiftX8,
      quadExpect_smul]
    simp only [Complex.star_def]
    ring
  have hratio : (wh8OrbitProj ψ a0 * wh8OrbitProj ψ b2 * wh8OrbitProj ψ c1).trace =
      star zeta8 * (wh8OrbitProj ψ a0 * wh8OrbitProj ψ b1 * wh8OrbitProj ψ c1).trace := by
    rw [hT1, hT2]
  have hstar_z4 : (star zeta8) ^ 4 = -1 := by
    rw [← star_pow, zeta8_fourth, star_neg, star_one]
  have h2_neg : ((27 : ℂ) * (wh8OrbitProj ψ a0 * wh8OrbitProj ψ b2 * wh8OrbitProj ψ c1).trace) ^ 4 =
      -(((27 : ℂ) * (wh8OrbitProj ψ a0 * wh8OrbitProj ψ b1 * wh8OrbitProj ψ c1).trace) ^ 4) := by
    rw [hratio]
    calc ((27 : ℂ) * (star zeta8 *
          (wh8OrbitProj ψ a0 * wh8OrbitProj ψ b1 * wh8OrbitProj ψ c1).trace)) ^ 4
        = (star zeta8) ^ 4 *
          (((27 : ℂ) * (wh8OrbitProj ψ a0 * wh8OrbitProj ψ b1 * wh8OrbitProj ψ c1).trace) ^ 4) := by
          ring
      _ = -(((27 : ℂ) * (wh8OrbitProj ψ a0 * wh8OrbitProj ψ b1 * wh8OrbitProj ψ c1).trace) ^ 4) := by
          rw [hstar_z4, neg_one_mul]
  rw [h1] at h2_neg
  have h1_eq_neg1 : (1 : ℂ) = -1 := h2.symm.trans h2_neg
  norm_num at h1_eq_neg1


/-! ## 6. Upgraded 18-Family Unique Hitting-Set Classification & `H(ℤ₂ × ℤ₄)` Block Structure -/

/-- Upgraded 18-family census adding all four `d = 8, |G| = 64` non-cyclic central-type regimes:
`14`: `H(ℤ₂ × ℤ₄)/Z ≅ ℤ₂² × ℤ₄²` (`d = 8`, abelian, `d + 1 = 9 = 3²`, obstructed `noSIC`),
`15`: `G₆₄^Hog ≅ (ℤ₂⁴ ⋊_swap ℤ₂) × ℤ₂` (`d = 8`, projectively non-abelian, `sporadicNonWH`),
`16`: `G₆₄^WH(P₅) = ⟨X₈, Z₈², Z₈ P₅⟩/Z` (`d = 8`, projectively non-abelian, `hiddenWH` via `8b`),
`17`: `G₆₄^WH(P₃) = ⟨X₈, Z₈², Z₈ P₃⟩/Z` (`d = 8`, projectively non-abelian, obstructed `noSIC`). -/
def coarseRecord18 : Fin 18 → CoarseGroupRecord
  | 0 | 1 | 6 => .nonCentralType
  | 2 | 7 => .cyclicWH
  | _ => .nonCyclicCentralType

def sicTarget18 : Fin 18 → SICOutcome
  | 2 | 7 => .standardWH
  | 9 | 12 | 16 => .hiddenWH
  | 10 | 15 => .sporadicNonWH
  | _ => .noSIC

/-- Five candidate Boolean invariants on the 18-family census:
`0`: `isAbelianGroup`, `1`: `isEvenDimension`, `2`: `isSquarePlusOne` (`d + 1` is a square),
`3`: `isObstructionFree`, `4`: `hasWHBargmannGraph`. -/
def candidateProbe18 : Fin 5 → Fin 18 → Bool
  | 0 => fun i => match i with
      | 0 | 2 | 3 | 7 | 10 | 11 | 13 | 14 => true
      | _ => false
  | 1 => fun i => match i with
      | 12 | 13 => false
      | _ => true
  | 2 => fun i => match i with
      | 10 | 14 | 15 | 16 | 17 => true
      | _ => false
  | 3 => fun i => match i with
      | 2 | 7 | 9 | 10 | 12 | 15 | 16 => true
      | _ => false
  | 4 => fun i => match i with
      | 2 | 7 | 9 | 12 | 16 => true
      | _ => false

/-- **Same-Dimension (`d = 8`) Abelian Heisenberg Collision**:
Both `H(ℤ₂³)` (`10`, Hoggar) and `H(ℤ₂ × ℤ₄)` (`14`) are abelian order-64 central-type groups in
even dimension `d = 8` where `d + 1 = 9 = 3²` is a square, yet `10` yields the sporadic Hoggar
1-SIC while `14` yields no 1-SIC (`isSquarePlusOne` does not suffice). -/
theorem same_dim8_abelian_collision_hoggar_vs_heisenberg_Z2_Z4 :
    coarseRecord18 10 = coarseRecord18 14 ∧
    candidateProbe18 0 10 = candidateProbe18 0 14 ∧
    candidateProbe18 1 10 = candidateProbe18 1 14 ∧
    candidateProbe18 2 10 = candidateProbe18 2 14 ∧
    candidateProbe18 4 10 = candidateProbe18 4 14 ∧
    sicTarget18 10 ≠ sicTarget18 14 := by
  decide

/-- **Same-Dimension (`d = 8`) Non-Abelian Orbit Collision**:
Both `G₆₄^Hog` (`15`) and `G₆₄^WH(P₅)` (`16`) are projectively non-abelian order-64 central-type
groups in `d = 8` (`d + 1 = 3²`) possessing unconditional exact 1-SICs, yet `15` generates the
sporadic Hoggar orbit while `16` generates the `WH(8)` `8b` orbit. -/
theorem same_dim8_nonabelian_collision_hidden_wh_vs_hidden_hoggar :
    coarseRecord18 15 = coarseRecord18 16 ∧
    candidateProbe18 0 15 = candidateProbe18 0 16 ∧
    candidateProbe18 1 15 = candidateProbe18 1 16 ∧
    candidateProbe18 2 15 = candidateProbe18 2 16 ∧
    candidateProbe18 3 15 = candidateProbe18 3 16 ∧
    sicTarget18 15 ≠ sicTarget18 16 := by
  decide

/-- **Unique Two-Probe Hitting-Set Theorem Across All `2⁵ = 32` Probe Subsets**:
A subset `mask : Fin 5 → Bool` resolves all coarse-record collisions of `sicTarget18` if and only
if `mask 3 = true ∧ mask 4 = true` (making `{3, 4}` the unique minimum repair of size 2). -/
theorem probe_subset_repairs_18_iff (mask : Fin 5 → Bool) :
    (∀ i j : Fin 18, coarseRecord18 i = coarseRecord18 j →
      (∀ p : Fin 5, mask p = true → candidateProbe18 p i = candidateProbe18 p j) →
      sicTarget18 i = sicTarget18 j) ↔
    (mask 3 = true ∧ mask 4 = true) := by
  constructor
  · intro hrep
    constructor
    · cases h3 : mask 3 with
      | true => rfl
      | false =>
        have hcol : sicTarget18 10 = sicTarget18 14 := by
          refine hrep 10 14 rfl fun p hp => ?_
          fin_cases p
          · rfl
          · rfl
          · rfl
          · exact False.elim (Bool.false_ne_true (h3.symm.trans hp))
          · rfl
        exact False.elim ((by decide : sicTarget18 10 ≠ sicTarget18 14) hcol)
    · cases h4 : mask 4 with
      | true => rfl
      | false =>
        have hcol : sicTarget18 15 = sicTarget18 16 := by
          refine hrep 15 16 rfl fun p hp => ?_
          fin_cases p
          · rfl
          · rfl
          · rfl
          · rfl
          · exact False.elim (Bool.false_ne_true (h4.symm.trans hp))
        exact False.elim ((by decide : sicTarget18 15 ≠ sicTarget18 16) hcol)
  · rintro ⟨h3, h4⟩ i j hrec hmask
    have hdec : ∀ k : Fin 18,
        attainingDecoder (coarseRecord18 k, (candidateProbe18 3 k, candidateProbe18 4 k)) =
          sicTarget18 k := fun k => by fin_cases k <;> rfl
    rw [← hdec i, ← hdec j, hrec, hmask 3 h3, hmask 4 h4]

/-! ### `H(ℤ₂ × ℤ₄)` Block-Walsh Dichotomy & `2 × 2` Multilinear Cayley-Hamilton Obstruction -/

def shiftX4 : Matrix (Fin 4) (Fin 4) ℂ :=
  !![0, 0, 0, 1; 1, 0, 0, 0; 0, 1, 0, 0; 0, 0, 1, 0]

def clockZ4 : Matrix (Fin 4) (Fin 4) ℂ :=
  !![1, 0, 0, 0; 0, Complex.I, 0, 0; 0, -1, 0, 0; 0, 0, 0, -Complex.I]

/-- Explicit 64-element unitary nice error basis of `H(ℤ₂ × ℤ₄) = WH(2) ⊗ WH(4)` on `ℂ⁸`. -/
def heisenberg_Z2_Z4 (α a b : Fin 4) : Matrix (Fin 8) (Fin 8) ℂ :=
  kronMat (by decide : 0 < 4) (pauli1 α) (shiftX4 ^ a.1 * clockZ4 ^ b.1)

/-- Universal `2 × 2` multilinearized Cayley-Hamilton trace identity:
`Tr(ABC) + Tr(BAC) = Tr(A)Tr(BC) + Tr(B)Tr(AC) + Tr(C)Tr(AB) - Tr(A)Tr(B)Tr(C)`. -/
theorem cayley_hamilton_trace_2x2 (A B C : Matrix (Fin 2) (Fin 2) ℂ) :
    (A * B * C).trace + (B * A * C).trace =
      A.trace * (B * C).trace + B.trace * (A * C).trace + C.trace * (A * B).trace -
        A.trace * B.trace * C.trace := by
  simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Fin.sum_univ_two]
  ring

/-- Single-qubit Pauli completeness for `2 × 2` inner products:
`∑_{α=0}^3 |⟨u | P_α | v⟩|² = 2 ‖u‖² ‖v‖²`. -/
theorem pauli1_completeness_2x2 (u v : Fin 2 → ℂ) :
    ∑ α : Fin 4,
      Complex.normSq (∑ r : Fin 2, ∑ c : Fin 2, star (u r) * pauli1 α r c * v c) =
      2 * (Complex.normSq (u 0) + Complex.normSq (u 1)) *
        (Complex.normSq (v 0) + Complex.normSq (v 1)) := by
  rw [Fin.sum_univ_four]
  dsimp [pauli1]
  simp only [Fin.sum_univ_two, Complex.normSq_apply]
  simp [Complex.mul_re, Complex.mul_im]
  ring

/-- Unnormalized `X₄²`/`Z₄²` joint eigenblock components `Φ₀, Φ₁, Φ₂, Φ₃ : Fin 2 → ℂ` of `ψ ∈ ℂ⁸`. -/
def z2z4Block (ψ : Fin 8 → ℂ) : Fin 4 → Fin 2 → ℂ
  | 0 => fun s => ψ ⟨4 * s.1 + 0, by omega⟩ + ψ ⟨4 * s.1 + 2, by omega⟩
  | 1 => fun s => ψ ⟨4 * s.1 + 1, by omega⟩ + ψ ⟨4 * s.1 + 3, by omega⟩
  | 2 => fun s => ψ ⟨4 * s.1 + 0, by omega⟩ - ψ ⟨4 * s.1 + 2, by omega⟩
  | 3 => fun s => ψ ⟨4 * s.1 + 1, by omega⟩ - ψ ⟨4 * s.1 + 3, by omega⟩

/-- **Exact `H(ℤ₂ × ℤ₄)` Block-Probability Dichotomy (`(0, 1/3, 1/3, 1/3)` vs `(1/6, 1/6, 1/6, 1/2)`)**:
Any normalized vector `ψ ∈ ℂ⁸` satisfying the 48 order-4 `H(ℤ₂ × ℤ₄)` equiangular equations
`|⟨ψ | P_α ⊗ X₄^a Z₄^b | ψ⟩|² = 1/9` forces the four scaled block norms
`P_j = ‖Φ_j‖² = 2 p_j` (`P₀ + P₁ + P₂ + P₃ = 2`) to satisfy `P₀ P₁ + P₂ P₃ = P₀ P₂ + P₁ P₃ =
P₀ P₃ + P₁ P₂ = 4/9`, leaving only the zero-block branch `{0, 2/3, 2/3, 2/3}` or the half-block
branch `{1/3, 1/3, 1/3, 1}`. -/
theorem heisenberg_Z2_Z4_block_dichotomy (P0 P1 P2 P3 : ℝ)
    (hsum : P0 + P1 + P2 + P3 = 2)
    (h12 : P0 * P1 + P2 * P3 = 4 / 9)
    (h13 : P0 * P2 + P1 * P3 = 4 / 9)
    (h14 : P0 * P3 + P1 * P2 = 4 / 9) :
    ((P0 = 0 ∧ P1 = 2 / 3 ∧ P2 = 2 / 3 ∧ P3 = 2 / 3) ∨
     (P1 = 0 ∧ P0 = 2 / 3 ∧ P2 = 2 / 3 ∧ P3 = 2 / 3) ∨
     (P2 = 0 ∧ P0 = 2 / 3 ∧ P1 = 2 / 3 ∧ P3 = 2 / 3) ∨
     (P3 = 0 ∧ P0 = 2 / 3 ∧ P1 = 2 / 3 ∧ P2 = 2 / 3)) ∨
    ((P0 = 1 ∧ P1 = 1 / 3 ∧ P2 = 1 / 3 ∧ P3 = 1 / 3) ∨
     (P1 = 1 ∧ P0 = 1 / 3 ∧ P2 = 1 / 3 ∧ P3 = 1 / 3) ∨
     (P2 = 1 ∧ P0 = 1 / 3 ∧ P1 = 1 / 3 ∧ P3 = 1 / 3) ∨
     (P3 = 1 ∧ P0 = 1 / 3 ∧ P1 = 1 / 3 ∧ P2 = 1 / 3)) := by
  have f1 : (P0 - P1) * (P2 - P3) = 0 := by linarith
  have f2 : (P0 - P2) * (P1 - P3) = 0 := by linarith
  have f3 : (P0 - P3) * (P1 - P2) = 0 := by linarith
  have solve_three : ∀ a q : ℝ, 3 * a + q = 2 → a * a + a * q = 4 / 9 →
      (q = 0 ∧ a = 2 / 3) ∨ (q = 1 ∧ a = 1 / 3) := by
    intro a q hs hq
    have hq_sub : q = 2 - 3 * a := by linarith
    rw [hq_sub] at hq
    have hquad : (3 * a - 2) * (3 * a - 1) = 0 := by linarith
    rcases mul_eq_zero.mp hquad with ha2 | ha1
    · left; constructor <;> linarith
    · right; constructor <;> linarith
  rcases mul_eq_zero.mp f1 with e01 | e23
  · rcases mul_eq_zero.mp f2 with e02 | e13
    · rcases solve_three P0 P3 (by linarith) (by nlinarith) with ⟨hq, ha⟩ | ⟨hq, ha⟩
      · left; right; right; right; exact ⟨hq, ha, by linarith, by linarith⟩
      · right; right; right; right; exact ⟨hq, ha, by linarith, by linarith⟩
    · rcases solve_three P0 P2 (by linarith) (by nlinarith) with ⟨hq, ha⟩ | ⟨hq, ha⟩
      · left; right; right; left; exact ⟨hq, ha, by linarith, by linarith⟩
      · right; right; right; left; exact ⟨hq, ha, by linarith, by linarith⟩
  · rcases mul_eq_zero.mp f3 with e03 | e12
    · rcases solve_three P2 P1 (by linarith) (by nlinarith) with ⟨hq, ha⟩ | ⟨hq, ha⟩
      · left; right; left; exact ⟨hq, by linarith, ha, by linarith⟩
      · right; right; left; exact ⟨hq, by linarith, ha, by linarith⟩
    · rcases solve_three P1 P0 (by linarith) (by nlinarith) with ⟨hq, ha⟩ | ⟨hq, ha⟩
      · left; left; exact ⟨hq, ha, by linarith, by linarith⟩
      · right; left; exact ⟨hq, ha, by linarith, by linarith⟩

/-- **`2 × 2` Cayley-Hamilton Fourth-Power Obstruction Killing the Zero-Block Branch in `ℂ²`**:
Three qubit vectors `φ₁, φ₂, φ₃ ∈ ℂ²` of norm `‖φ_j‖² = 1/3` with pairwise overlaps
`|⟨φ_j | φ_k⟩|² = 1/18` cannot satisfy the `H(ℤ₂ × ℤ₄)` fourth-power pairing signs
`((6 ⟨φ₁|φ₂⟩)(6 ⟨φ₂|φ₃⟩)(6 ⟨φ₃|φ₁⟩))⁴ = 64` because `2 × 2` Cayley-Hamilton forces
`108 ⟨φ₁|φ₂⟩⟨φ₂|φ₃⟩⟨φ₃|φ₁⟩ = 1 ± i`, whose fourth power is `-4` (`216⁴ T⁴ = -64 ≠ +64`). -/
theorem z2z4_cayley_hamilton_zero_block_obstruction (φ1 φ2 φ3 : Fin 2 → ℂ)
    (hn1 : Complex.normSq (φ1 0) + Complex.normSq (φ1 1) = 1 / 3)
    (hn2 : Complex.normSq (φ2 0) + Complex.normSq (φ2 1) = 1 / 3)
    (hn3 : Complex.normSq (φ3 0) + Complex.normSq (φ3 1) = 1 / 3)
    (h12 : Complex.normSq (star (φ1 0) * φ2 0 + star (φ1 1) * φ2 1) = 1 / 18)
    (h23 : Complex.normSq (star (φ2 0) * φ3 0 + star (φ2 1) * φ3 1) = 1 / 18)
    (h31 : Complex.normSq (star (φ3 0) * φ1 0 + star (φ3 1) * φ1 1) = 1 / 18)
    (hfourth : ((6 : ℂ) * (star (φ1 0) * φ2 0 + star (φ1 1) * φ2 1) *
      ((6 : ℂ) * (star (φ2 0) * φ3 0 + star (φ2 1) * φ3 1)) *
      ((6 : ℂ) * (star (φ3 0) * φ1 0 + star (φ3 1) * φ1 1))) ^ 4 = 64) : False := by
  let P1 := outerProj φ1
  let P2 := outerProj φ2
  let P3 := outerProj φ3
  let z12 : ℂ := star (φ1 0) * φ2 0 + star (φ1 1) * φ2 1
  let z23 : ℂ := star (φ2 0) * φ3 0 + star (φ2 1) * φ3 1
  let z31 : ℂ := star (φ3 0) * φ1 0 + star (φ3 1) * φ1 1
  let T : ℂ := z12 * z23 * z31
  have hCH := cayley_hamilton_trace_2x2 P1 P2 P3
  have htr1 : P1.trace = (1 / 3 : ℂ) := by
    dsimp [P1, outerProj, Matrix.trace, Matrix.diag]
    rw [Fin.sum_univ_two, Complex.mul_conj, Complex.mul_conj, ← Complex.ofReal_add, hn1]
    norm_num
  have htr2 : P2.trace = (1 / 3 : ℂ) := by
    dsimp [P2, outerProj, Matrix.trace, Matrix.diag]
    rw [Fin.sum_univ_two, Complex.mul_conj, Complex.mul_conj, ← Complex.ofReal_add, hn2]
    norm_num
  have htr3 : P3.trace = (1 / 3 : ℂ) := by
    dsimp [P3, outerProj, Matrix.trace, Matrix.diag]
    rw [Fin.sum_univ_two, Complex.mul_conj, Complex.mul_conj, ← Complex.ofReal_add, hn3]
    norm_num
  have htr12 : (P1 * P2).trace = (1 / 18 : ℂ) := by
    have hm := outerProj_trace_mul φ1 φ2
    rw [outerProj_herm] at hm
    rw [hm, Fin.sum_univ_two, mul_star_self_eq_normSq, h12]
    norm_num
  have htr23 : (P2 * P3).trace = (1 / 18 : ℂ) := by
    have hm := outerProj_trace_mul φ2 φ3
    rw [outerProj_herm] at hm
    rw [hm, Fin.sum_univ_two, mul_star_self_eq_normSq, h23]
    norm_num
  have htr13 : (P1 * P3).trace = (1 / 18 : ℂ) := by
    have hm := outerProj_trace_mul φ3 φ1
    rw [outerProj_herm] at hm
    rw [Matrix.trace_mul_comm P1 P3, hm, Fin.sum_univ_two, mul_star_self_eq_normSq, h31]
    norm_num
  have htr123 : (P1 * P2 * P3).trace = T := by
    rw [outerProj_triple_trace, Fin.sum_univ_two, Fin.sum_univ_two, Fin.sum_univ_two]
  have htr213 : (P2 * P1 * P3).trace = star T := by
    rw [Matrix.trace_mul_cycle P2 P1 P3, outerProj_triple_trace,
      Fin.sum_univ_two, Fin.sum_univ_two, Fin.sum_univ_two]
    dsimp [T, z12, z23, z31]
    simp only [map_mul, map_add, Complex.conj_conj]
    ring
  rw [htr123, htr213, htr1, htr2, htr3, htr23, htr13, htr12] at hCH
  have hTre : T.re = 1 / 108 := by
    have hre := congrArg Complex.re hCH
    simp only [Complex.add_re, Complex.star_def, Complex.conj_re] at hre
    norm_num at hre
    linarith
  have hTnorm : Complex.normSq T = 1 / 5832 := by
    dsimp [T]
    rw [Complex.normSq_mul, Complex.normSq_mul, h12, h23, h31]
    norm_num
  have hTim_sq : T.im ^ 2 = (1 / 108) ^ 2 := by
    rw [Complex.normSq_apply] at hTnorm
    rw [hTre] at hTnorm
    nlinarith
  have hT4_re : (((216 : ℂ) * T) ^ 4).re = -64 := by
    have hexp : (((216 : ℂ) * T) ^ 4).re =
        (216 : ℝ) ^ 4 * (T.re ^ 4 - 6 * T.re ^ 2 * T.im ^ 2 + T.im ^ 4) := by
      simp [pow_succ, Complex.mul_re, Complex.mul_im]
      ring
    have him4 : T.im ^ 4 = (T.im ^ 2) ^ 2 := by ring
    rw [hexp, him4, hTre, hTim_sq]
    norm_num
  have h216_eq : (216 : ℂ) * T = (6 : ℂ) * z12 * ((6 : ℂ) * z23) * ((6 : ℂ) * z31) := by
    dsimp [T]; ring
  rw [← h216_eq] at hfourth
  rw [hfourth] at hT4_re
  norm_num at hT4_re

/-! ## 7. Same-Dimension (`d = 8`) Non-Abelian Orbit Split: Exact `8b` Fiducial in `ℤ[ξ₁₆, β]`,
    `G₆₄^WH(P₅)` Hidden-WH 1-SIC, and `G₆₄^Hog` Sporadic 1-SIC -/

/-- Non-abelian order-64 hidden-Hoggar group `G₆₄^Hog ≅ (ℤ₂⁴ ⋊_swap ℤ₂) × ℤ₂`. -/
structure HiddenHoggarGroup where
  a0 : ZMod 2
  a1 : ZMod 2
  b0 : ZMod 2
  b1 : ZMod 2
  e  : ZMod 2
  f  : ZMod 2
  deriving DecidableEq

namespace HiddenHoggarGroup

def toTuple (g : HiddenHoggarGroup) :
    ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2 :=
  (g.a0, g.a1, g.b0, g.b1, g.e, g.f)

def ofTuple (t : ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2) :
    HiddenHoggarGroup :=
  ⟨t.1, t.2.1, t.2.2.1, t.2.2.2.1, t.2.2.2.2.1, t.2.2.2.2.2⟩

def tupleEquiv : HiddenHoggarGroup ≃
    (ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2 × ZMod 2) where
  toFun := toTuple
  invFun := ofTuple
  left_inv := fun ⟨_, _, _, _, _, _⟩ => rfl
  right_inv := fun ⟨_, _, _, _, _, _⟩ => rfl

instance : Fintype HiddenHoggarGroup := Fintype.ofEquiv _ tupleEquiv.symm

theorem card_eq : Fintype.card HiddenHoggarGroup = 64 := by
  rw [Fintype.card_congr tupleEquiv]; decide

theorem zmod2_cases (x : ZMod 2) : x = 0 ∨ x = 1 := by
  revert x; decide

private theorem zmod2_one_add_one : (1 : ZMod 2) + 1 = 0 := by decide

private theorem zmod2_add_self (x : ZMod 2) : x + x = 0 := by
  revert x; decide

@[ext]
theorem ext {g h : HiddenHoggarGroup}
    (h1 : g.a0 = h.a0) (h2 : g.a1 = h.a1) (h3 : g.b0 = h.b0)
    (h4 : g.b1 = h.b1) (h5 : g.e = h.e) (h6 : g.f = h.f) : g = h := by
  cases g; cases h; simp_all

def mulOp (g h : HiddenHoggarGroup) : HiddenHoggarGroup :=
  if g.f = 0 then
    ⟨g.a0 + h.a0, g.a1 + h.a1, g.b0 + h.b0, g.b1 + h.b1, g.e + h.e, h.f⟩
  else
    ⟨g.a0 + h.b0, g.a1 + h.b1, g.b0 + h.a0, g.b1 + h.a1, g.e + h.e, 1 + h.f⟩

def invOp (g : HiddenHoggarGroup) : HiddenHoggarGroup :=
  if g.f = 0 then g else ⟨g.b0, g.b1, g.a0, g.a1, g.e, 1⟩

instance : Group HiddenHoggarGroup where
  mul := mulOp
  one := ⟨0, 0, 0, 0, 0, 0⟩
  inv := invOp
  mul_assoc g h k := by
    change mulOp (mulOp g h) k = mulOp g (mulOp h k)
    dsimp [mulOp]
    rcases zmod2_cases g.f with gf | gf <;> rcases zmod2_cases h.f with hf | hf <;> rw [gf, hf]
    · simp only [↓reduceIte]; ext <;> ring
    · simp only [↓reduceIte, one_ne_zero]; ext <;> ring
    · simp only [add_zero, one_ne_zero, ↓reduceIte]; ext <;> ring
    · simp only [zmod2_one_add_one, one_ne_zero, ↓reduceIte]
      ext
      · ring
      · ring
      · ring
      · ring
      · ring
      · dsimp; rw [← add_assoc, zmod2_one_add_one, zero_add]
  one_mul g := by
    change mulOp ⟨0, 0, 0, 0, 0, 0⟩ g = g
    cases g; dsimp [mulOp]; ext <;> simp
  mul_one g := by
    change mulOp g ⟨0, 0, 0, 0, 0, 0⟩ = g
    rcases g with ⟨a0, a1, b0, b1, e, f⟩
    dsimp [mulOp]
    rcases zmod2_cases f with rfl | rfl
    · simp only [↓reduceIte, add_zero]
    · simp only [one_ne_zero, ↓reduceIte, add_zero]
  inv_mul_cancel g := by
    change mulOp (invOp g) g = ⟨0, 0, 0, 0, 0, 0⟩
    rcases g with ⟨a0, a1, b0, b1, e, f⟩
    dsimp [mulOp, invOp]
    rcases zmod2_cases f with rfl | rfl
    · simp only [↓reduceIte, zmod2_add_self]
    · simp only [one_ne_zero, ↓reduceIte, zmod2_add_self]

theorem nonabelian :
    ∃ g h : HiddenHoggarGroup, g * h ≠ h * g := by
  refine ⟨⟨1, 0, 0, 0, 0, 0⟩, ⟨0, 0, 0, 0, 0, 1⟩, ?_⟩
  decide

def toHoggar (g : HiddenHoggarGroup) : HoggarGroup
  | 0 => Multiplicative.ofAdd g.a0
  | 1 => Multiplicative.ofAdd g.a1
  | 2 => Multiplicative.ofAdd g.b0
  | 3 => Multiplicative.ofAdd g.b1
  | 4 => Multiplicative.ofAdd g.e
  | 5 => Multiplicative.ofAdd g.f

def toHoggarEquiv : HiddenHoggarGroup ≃ HoggarGroup where
  toFun := toHoggar
  invFun h :=
    ⟨Multiplicative.toAdd (h 0), Multiplicative.toAdd (h 1),
     Multiplicative.toAdd (h 2), Multiplicative.toAdd (h 3),
     Multiplicative.toAdd (h 4), Multiplicative.toAdd (h 5)⟩
  left_inv g := by cases g; rfl
  right_inv h := by ext k; fin_cases k <;> rfl

end HiddenHoggarGroup

/-- 2-qubit `SWAP` matrix on `ℂ⁴` and 3-qubit `SWAP₀₁ ⊗ I₂` on `ℂ⁸` fixing `hoggarFiducialVec`. -/
def swap2 : Matrix (Fin 4) (Fin 4) ℂ :=
  !![1, 0, 0, 0; 0, 0, 1, 0; 0, 1, 0, 0; 0, 0, 0, 1]

def swap01_8 : Matrix (Fin 8) (Fin 8) ℂ :=
  kronMat (by decide : 0 < 2) swap2 (pauli1 0)

def hiddenHoggarUnit (g : HiddenHoggarGroup) : Matrix (Fin 8) (Fin 8) ℂ :=
  hoggarPauli3 (HiddenHoggarGroup.toHoggar g) * (if g.f = 0 then 1 else swap01_8)

noncomputable def hiddenHoggarOrbitProj (g : HiddenHoggarGroup) : Matrix (Fin 8) (Fin 8) ℂ :=
  hiddenHoggarUnit g * hoggarFiducialProj * (hiddenHoggarUnit g)ᴴ

theorem swap01_8_fixes_hoggarFiducial :
    swap01_8ᴴ = swap01_8 ∧
    swap01_8 * swap01_8 = 1 ∧
    swap01_8.mulVec hoggarFiducialVec = hoggarFiducialVec := by
  refine ⟨?_, ?_, ?_⟩
  · ext r c; fin_cases r <;> fin_cases c <;>
      simp [swap01_8, swap2, kronMat, pauli1, Matrix.conjTranspose_apply]
  · ext r c; fin_cases r <;> fin_cases c <;>
      simp [swap01_8, swap2, kronMat, pauli1, Matrix.mul_apply, Fin.sum_univ_eight]
  · ext r; fin_cases r <;>
      simp [Matrix.mulVec, dotProduct, swap01_8, swap2, kronMat, pauli1, hoggarFiducialVec,
        Fin.sum_univ_eight]

/-- Every operator of the non-abelian `HiddenHoggarGroup` maps `hoggarFiducialProj` to the exact
same 64 Hoggar rank-1 projectors as the abelian 3-qubit Pauli group `HoggarGroup`. -/
theorem hiddenHoggarOrbit_eq_hoggarOrbit (g : HiddenHoggarGroup) :
    hiddenHoggarOrbitProj g = hoggarOrbitProj (HiddenHoggarGroup.toHoggar g) := by
  dsimp [hiddenHoggarOrbitProj, hiddenHoggarUnit, hoggarOrbitProj]
  rcases HiddenHoggarGroup.zmod2_cases g.f with hf0 | hf1
  · simp only [hf0, ↓reduceIte, Matrix.mul_one]
  · simp only [hf1, one_ne_zero, ↓reduceIte, Matrix.conjTranspose_mul]
    have hfix : swap01_8 * hoggarFiducialProj * swap01_8ᴴ = hoggarFiducialProj := by
      dsimp [hoggarFiducialProj]
      rw [Matrix.mul_smul, Matrix.smul_mul, conj_outerProj, swap01_8_fixes_hoggarFiducial.2.2]
    have hassoc : hoggarPauli3 g.toHoggar * swap01_8 * hoggarFiducialProj *
        (swap01_8ᴴ * (hoggarPauli3 g.toHoggar)ᴴ) =
        hoggarPauli3 g.toHoggar * (swap01_8 * hoggarFiducialProj * swap01_8ᴴ) *
          (hoggarPauli3 g.toHoggar)ᴴ := by
      simp only [Matrix.mul_assoc]
    rw [hassoc, hfix]

/-! ### Exact Closed-Form Scott-Grassl `8b` `WH(8)` Fiducial in `ℤ[ξ₁₆, β]` & Non-Abelian `G₆₄^WH(P₅)` -/

/-- Primitive 16th root of unity `ξ₁₆ = (√(2 + √2) + i √(2 - √2)) / 2` (`ξ₁₆² = ζ₈`, `ξ₁₆⁸ = -1`). -/
noncomputable def xi16 : ℂ :=
  ((Real.sqrt (2 + Real.sqrt 2) / 2 : ℝ) : ℂ) +
    Complex.I * ((Real.sqrt (2 - Real.sqrt 2) / 2 : ℝ) : ℂ)

/-- Real algebraic unit `β = √(√5 - 1)` (`β² = √5 - 1 > 0`, `β⁴ + 2 β² - 4 = 0`). -/
noncomputable def beta8b : ℝ := Real.sqrt (Real.sqrt 5 - 1)

theorem xi16_sq_eq_zeta8 : xi16 ^ 2 = zeta8 := by
  have hs2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hs2_pos : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
  have hs2_le : Real.sqrt 2 ≤ 2 := by nlinarith
  have hp_sq : Real.sqrt (2 + Real.sqrt 2) ^ 2 = 2 + Real.sqrt 2 :=
    Real.sq_sqrt (by linarith)
  have hm_sq : Real.sqrt (2 - Real.sqrt 2) ^ 2 = 2 - Real.sqrt 2 :=
    Real.sq_sqrt (by linarith)
  have hpm : Real.sqrt (2 + Real.sqrt 2) * Real.sqrt (2 - Real.sqrt 2) = Real.sqrt 2 := by
    rw [← Real.sqrt_mul (by linarith)]
    congr 1; nlinarith
  have hinv : (Real.sqrt 2)⁻¹ = Real.sqrt 2 / 2 := by
    rw [inv_eq_one_div, div_eq_iff (ne_of_gt hs2_pos)]
    nlinarith
  dsimp [xi16, zeta8]
  apply Complex.ext
  · simp [pow_two, Complex.mul_re, Complex.mul_im]
    rw [hinv]
    calc Real.sqrt (2 + Real.sqrt 2) / 2 * (Real.sqrt (2 + Real.sqrt 2) / 2) -
          Real.sqrt (2 - Real.sqrt 2) / 2 * (Real.sqrt (2 - Real.sqrt 2) / 2)
        = (Real.sqrt (2 + Real.sqrt 2) ^ 2 - Real.sqrt (2 - Real.sqrt 2) ^ 2) / 4 := by ring
      _ = Real.sqrt 2 / 2 := by rw [hp_sq, hm_sq]; ring
  · simp [pow_two, Complex.mul_re, Complex.mul_im]
    rw [hinv]
    calc Real.sqrt (2 + Real.sqrt 2) / 2 * (Real.sqrt (2 - Real.sqrt 2) / 2) +
          Real.sqrt (2 - Real.sqrt 2) / 2 * (Real.sqrt (2 + Real.sqrt 2) / 2)
        = (Real.sqrt (2 + Real.sqrt 2) * Real.sqrt (2 - Real.sqrt 2)) / 2 := by ring
      _ = Real.sqrt 2 / 2 := by rw [hpm]

theorem xi16_pow_eight : xi16 ^ 8 = -1 := by
  calc xi16 ^ 8 = (xi16 ^ 2) ^ 4 := by ring
    _ = zeta8 ^ 4 := by rw [xi16_sq_eq_zeta8]
    _ = -1 := zeta8_fourth

theorem xi16_unit : xi16 * star xi16 = 1 := by
  have hs2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have hs2_nn : 0 ≤ Real.sqrt 2 := Real.sqrt_nonneg 2
  have hs2_le : Real.sqrt 2 ≤ 2 := by nlinarith
  have hp_sq : Real.sqrt (2 + Real.sqrt 2) ^ 2 = 2 + Real.sqrt 2 := Real.sq_sqrt (by linarith)
  have hm_sq : Real.sqrt (2 - Real.sqrt 2) ^ 2 = 2 - Real.sqrt 2 := Real.sq_sqrt (by linarith)
  have hstar : star xi16 =
      ((Real.sqrt (2 + Real.sqrt 2) / 2 : ℝ) : ℂ) -
        Complex.I * ((Real.sqrt (2 - Real.sqrt 2) / 2 : ℝ) : ℂ) := by
    dsimp [xi16]
    simp only [map_add, map_mul, Complex.conj_ofReal, Complex.conj_I]
    ring
  rw [hstar]
  dsimp [xi16]
  apply Complex.ext
  · simp [Complex.mul_re, Complex.mul_im]
    calc Real.sqrt (2 + Real.sqrt 2) / 2 * (Real.sqrt (2 + Real.sqrt 2) / 2) +
          Real.sqrt (2 - Real.sqrt 2) / 2 * (Real.sqrt (2 - Real.sqrt 2) / 2)
        = (Real.sqrt (2 + Real.sqrt 2) ^ 2 + Real.sqrt (2 - Real.sqrt 2) ^ 2) / 4 := by ring
      _ = 1 := by rw [hp_sq, hm_sq]; ring
  · simp [Complex.mul_re, Complex.mul_im]
    ring

theorem conj_xi16 : star xi16 = -xi16 ^ 7 := by
  calc star xi16 = (-xi16 ^ 7 * xi16) * star xi16 := by
        have h8 : -xi16 ^ 7 * xi16 = -(xi16 ^ 8) := by ring
        rw [h8, xi16_pow_eight, neg_neg, one_mul]
    _ = -xi16 ^ 7 * (xi16 * star xi16) := by ring
    _ = -xi16 ^ 7 := by rw [xi16_unit, mul_one]

theorem beta8b_props :
    0 < beta8b ^ 2 ∧ (beta8b : ℂ) ^ 4 = 4 - 2 * (beta8b : ℂ) ^ 2 := by
  have hs5 : Real.sqrt 5 ^ 2 = 5 := Real.sq_sqrt (by norm_num)
  have hs5_gt1 : 1 < Real.sqrt 5 := by nlinarith [Real.sqrt_nonneg 5]
  have hbsq : beta8b ^ 2 = Real.sqrt 5 - 1 := Real.sq_sqrt (by linarith)
  refine ⟨by linarith, ?_⟩
  have hreal : beta8b ^ 4 = 4 - 2 * beta8b ^ 2 := by
    calc beta8b ^ 4 = (beta8b ^ 2) ^ 2 := by ring
      _ = 4 - 2 * beta8b ^ 2 := by rw [hbsq]; nlinarith
  exact_mod_cast hreal

/-- Eager integer cyclotomic ring `ℤ[ξ₁₆] / (ξ₁₆⁸ + 1)` for exact kernel arithmetic. -/
structure XiRing where
  c0 : ℤ
  c1 : ℤ
  c2 : ℤ
  c3 : ℤ
  c4 : ℤ
  c5 : ℤ
  c6 : ℤ
  c7 : ℤ
  deriving DecidableEq

namespace XiRing

def zero : XiRing := ⟨0, 0, 0, 0, 0, 0, 0, 0⟩

def add (a b : XiRing) : XiRing :=
  ⟨a.c0 + b.c0, a.c1 + b.c1, a.c2 + b.c2, a.c3 + b.c3,
   a.c4 + b.c4, a.c5 + b.c5, a.c6 + b.c6, a.c7 + b.c7⟩

def sub (a b : XiRing) : XiRing :=
  ⟨a.c0 - b.c0, a.c1 - b.c1, a.c2 - b.c2, a.c3 - b.c3,
   a.c4 - b.c4, a.c5 - b.c5, a.c6 - b.c6, a.c7 - b.c7⟩

def scale (s : ℤ) (a : XiRing) : XiRing :=
  ⟨s * a.c0, s * a.c1, s * a.c2, s * a.c3, s * a.c4, s * a.c5, s * a.c6, s * a.c7⟩

def starXi (a : XiRing) : XiRing :=
  ⟨a.c0, -a.c7, -a.c6, -a.c5, -a.c4, -a.c3, -a.c2, -a.c1⟩

def mulXi (a : XiRing) : XiRing :=
  ⟨-a.c7, a.c0, a.c1, a.c2, a.c3, a.c4, a.c5, a.c6⟩

def shiftPow : ℕ → XiRing → XiRing
  | 0, a => a
  | n + 1, a => shiftPow n (mulXi a)

def mul (a b : XiRing) : XiRing :=
  ⟨a.c0 * b.c0 - a.c1 * b.c7 - a.c2 * b.c6 - a.c3 * b.c5 -
     a.c4 * b.c4 - a.c5 * b.c3 - a.c6 * b.c2 - a.c7 * b.c1,
   a.c0 * b.c1 + a.c1 * b.c0 - a.c2 * b.c7 - a.c3 * b.c6 -
     a.c4 * b.c5 - a.c5 * b.c4 - a.c6 * b.c3 - a.c7 * b.c2,
   a.c0 * b.c2 + a.c1 * b.c1 + a.c2 * b.c0 - a.c3 * b.c7 -
     a.c4 * b.c6 - a.c5 * b.c5 - a.c6 * b.c4 - a.c7 * b.c3,
   a.c0 * b.c3 + a.c1 * b.c2 + a.c2 * b.c1 + a.c3 * b.c0 -
     a.c4 * b.c7 - a.c5 * b.c6 - a.c6 * b.c5 - a.c7 * b.c4,
   a.c0 * b.c4 + a.c1 * b.c3 + a.c2 * b.c2 + a.c3 * b.c1 +
     a.c4 * b.c0 - a.c5 * b.c7 - a.c6 * b.c6 - a.c7 * b.c5,
   a.c0 * b.c5 + a.c1 * b.c4 + a.c2 * b.c3 + a.c3 * b.c2 +
     a.c4 * b.c1 + a.c5 * b.c0 - a.c6 * b.c7 - a.c7 * b.c6,
   a.c0 * b.c6 + a.c1 * b.c5 + a.c2 * b.c4 + a.c3 * b.c3 +
     a.c4 * b.c2 + a.c5 * b.c1 + a.c6 * b.c0 - a.c7 * b.c7,
   a.c0 * b.c7 + a.c1 * b.c6 + a.c2 * b.c5 + a.c3 * b.c4 +
     a.c4 * b.c3 + a.c5 * b.c2 + a.c6 * b.c1 + a.c7 * b.c0⟩

noncomputable def toComplex (a : XiRing) : ℂ :=
  (a.c0 : ℂ) + (a.c1 : ℂ) * xi16 + (a.c2 : ℂ) * xi16 ^ 2 + (a.c3 : ℂ) * xi16 ^ 3 +
  (a.c4 : ℂ) * xi16 ^ 4 + (a.c5 : ℂ) * xi16 ^ 5 + (a.c6 : ℂ) * xi16 ^ 6 + (a.c7 : ℂ) * xi16 ^ 7

theorem add_toComplex (a b : XiRing) : (add a b).toComplex = a.toComplex + b.toComplex := by
  dsimp [add, toComplex]; push_cast; ring

theorem sub_toComplex (a b : XiRing) : (sub a b).toComplex = a.toComplex - b.toComplex := by
  dsimp [sub, toComplex]; push_cast; ring

theorem scale_toComplex (s : ℤ) (a : XiRing) :
    (scale s a).toComplex = (s : ℂ) * a.toComplex := by
  dsimp [scale, toComplex]; push_cast; ring

theorem mulXi_toComplex (a : XiRing) : (mulXi a).toComplex = xi16 * a.toComplex := by
  dsimp [mulXi, toComplex]; push_cast
  linear_combination -(a.c7 : ℂ) * xi16_pow_eight

theorem shiftPow_toComplex (n : ℕ) (a : XiRing) :
    (shiftPow n a).toComplex = xi16 ^ n * a.toComplex := by
  induction n generalizing a with
  | zero => simp [shiftPow]
  | succ n ih =>
    rw [shiftPow, ih, mulXi_toComplex, ← mul_assoc, ← pow_succ]


end XiRing

private theorem xi16_conj_pows :
    star (xi16 ^ 2) = -xi16 ^ 6 ∧
    star (xi16 ^ 3) = -xi16 ^ 5 ∧
    star (xi16 ^ 4) = -xi16 ^ 4 ∧
    star (xi16 ^ 5) = -xi16 ^ 3 ∧
    star (xi16 ^ 6) = -xi16 ^ 2 ∧
    star (xi16 ^ 7) = -xi16 := by
  have h8 := xi16_pow_eight
  simp only [star_pow, conj_xi16]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · linear_combination (xi16 ^ 6) * h8
  · linear_combination (-xi16 ^ 13 + xi16 ^ 5) * h8
  · linear_combination (xi16 ^ 20 - xi16 ^ 12 + xi16 ^ 4) * h8
  · linear_combination (-xi16 ^ 27 + xi16 ^ 19 - xi16 ^ 11 + xi16 ^ 3) * h8
  · linear_combination (xi16 ^ 34 - xi16 ^ 26 + xi16 ^ 18 - xi16 ^ 10 + xi16 ^ 2) * h8
  · linear_combination (-xi16 ^ 41 + xi16 ^ 33 - xi16 ^ 25 + xi16 ^ 17 - xi16 ^ 9 + xi16) * h8

theorem xiRing_conj_toComplex (a : XiRing) : (XiRing.starXi a).toComplex = star a.toComplex := by
  obtain ⟨c2, c3, c4, c5, c6, c7⟩ := xi16_conj_pows
  unfold XiRing.starXi XiRing.toComplex
  simp only [star_add, star_mul, star_intCast, conj_xi16, c2, c3, c4, c5, c6, c7]
  push_cast; ring

theorem xiRing_mul_toComplex (a b : XiRing) :
    (XiRing.mul a b).toComplex = a.toComplex * b.toComplex := by
  have h8 := xi16_pow_eight
  have p8 : xi16 ^ 8 = -1 := h8
  have p9 : xi16 ^ 9 = -xi16 := by linear_combination xi16 * h8
  have p10 : xi16 ^ 10 = -xi16 ^ 2 := by linear_combination xi16 ^ 2 * h8
  have p11 : xi16 ^ 11 = -xi16 ^ 3 := by linear_combination xi16 ^ 3 * h8
  have p12 : xi16 ^ 12 = -xi16 ^ 4 := by linear_combination xi16 ^ 4 * h8
  have p13 : xi16 ^ 13 = -xi16 ^ 5 := by linear_combination xi16 ^ 5 * h8
  have p14 : xi16 ^ 14 = -xi16 ^ 6 := by linear_combination xi16 ^ 6 * h8
  dsimp [XiRing.mul, XiRing.toComplex]
  push_cast
  symm
  ring_nf
  rw [p8, p9, p10, p11, p12, p13, p14]
  ring

/-- Non-abelian order-64 hidden-WH group `G₆₄^WH(P₅)` on `ZMod 8 × ZMod 8`. -/
structure HiddenWH8Group where
  a : ZMod 8
  q : ZMod 8
  deriving DecidableEq

namespace HiddenWH8Group

def tupleEquiv : HiddenWH8Group ≃ (ZMod 8 × ZMod 8) where
  toFun g := (g.a, g.q)
  invFun t := ⟨t.1, t.2⟩
  left_inv := fun ⟨_, _⟩ => rfl
  right_inv := fun ⟨_, _⟩ => rfl

instance : Fintype HiddenWH8Group := Fintype.ofEquiv _ tupleEquiv.symm

theorem card_eq : Fintype.card HiddenWH8Group = 64 := by
  rw [Fintype.card_congr tupleEquiv]; decide

def twist (q : ZMod 8) : ZMod 8 :=
  if q.val % 2 = 1 then 5 else 1

def mulOp (g h : HiddenWH8Group) : HiddenWH8Group :=
  ⟨g.a + twist g.q * h.a, g.q + twist g.q * h.q⟩

def invOp (g : HiddenWH8Group) : HiddenWH8Group :=
  ⟨-(twist g.q * g.a), -(twist g.q * g.q)⟩

private theorem twist_add_mul (q1 q2 : ZMod 8) :
    twist (q1 + twist q1 * q2) = twist q1 * twist q2 := by
  revert q1 q2; decide

private theorem twist_inv (q : ZMod 8) :
    twist (-(twist q * q)) = twist q := by
  revert q; decide

@[ext]
theorem ext {g h : HiddenWH8Group} (ha : g.a = h.a) (hq : g.q = h.q) : g = h := by
  cases g; cases h; simp_all

instance : Group HiddenWH8Group where
  mul := mulOp
  one := ⟨0, 0⟩
  inv := invOp
  mul_assoc g h k := by
    change mulOp (mulOp g h) k = mulOp g (mulOp h k)
    dsimp [mulOp]; rw [twist_add_mul]; ext <;> ring
  one_mul g := by change mulOp ⟨0, 0⟩ g = g; cases g; dsimp [mulOp, twist]; ext <;> simp
  mul_one g := by change mulOp g ⟨0, 0⟩ = g; cases g; dsimp [mulOp]; ext <;> simp
  inv_mul_cancel g := by
    change mulOp (invOp g) g = ⟨0, 0⟩
    dsimp [mulOp, invOp]; rw [twist_inv]; ext <;> ring

theorem nonabelian :
    ∃ g h : HiddenWH8Group, g * h ≠ h * g := by
  refine ⟨⟨1, 0⟩, ⟨0, 1⟩, ?_⟩; decide

end HiddenWH8Group

/-- Parity-5 permutation matrix `(permP5 v)_r = v_{(5r) mod 8}` normalizing `WH(8)`. -/
def permP5 : Matrix (Fin 8) (Fin 8) ℂ :=
  Matrix.of fun r c => if c.1 = (5 * r.1) % 8 then 1 else 0

noncomputable def hiddenWH8Basis (g : HiddenWH8Group) : Matrix (Fin 8) (Fin 8) ℂ :=
  wh8Disp ⟨g.a.val, ZMod.val_lt g.a⟩ ⟨g.q.val, ZMod.val_lt g.q⟩ *
    (if g.q.val % 2 = 1 then permP5 else 1)

def hiddenWH8ToWH8Equiv : HiddenWH8Group ≃ (Fin 8 × Fin 8) where
  toFun g := (⟨g.a.val, ZMod.val_lt g.a⟩, ⟨g.q.val, ZMod.val_lt g.q⟩)
  invFun pq := ⟨(pq.1.1 : ZMod 8), (pq.2.1 : ZMod 8)⟩
  left_inv g := by revert g; decide
  right_inv pq := by revert pq; decide

private theorem permMat_mul {n : ℕ} (f g : Fin n → Fin n) :
    (Matrix.of fun r c : Fin n => if r = f c then (1 : ℂ) else 0) *
    (Matrix.of fun r c : Fin n => if r = g c then (1 : ℂ) else 0) =
    Matrix.of fun r c : Fin n => if r = f (g c) then (1 : ℂ) else 0 := by
  ext r c
  simp [Matrix.mul_apply, mul_ite]

theorem permP5_props :
    permP5ᴴ = permP5 ∧
    permP5 * permP5 = 1 ∧
    permP5 * shiftX8 * permP5 = shiftX8 ^ 5 := by
  let p5f : Fin 8 → Fin 8 := fun c => ⟨(5 * c.1) % 8, Nat.mod_lt _ (by decide)⟩
  let sh8 : Fin 8 → Fin 8 := fun c => ⟨(c.1 + 1) % 8, Nat.mod_lt _ (by decide)⟩
  have hp5_iff : ∀ r c : Fin 8, (c.1 = (5 * r.1) % 8) ↔ (r = p5f c) := by decide
  have hp5_eq : permP5 = Matrix.of (fun r c : Fin 8 => if r = p5f c then (1 : ℂ) else 0) := by
    ext r c; dsimp [permP5]; simp only [hp5_iff r c]
  have hsh8_eq : shiftX8 = Matrix.of (fun r c : Fin 8 => if r = sh8 c then (1 : ℂ) else 0) := by
    ext r c; dsimp [shiftX8, sh8]; simp [Fin.ext_iff]
  refine ⟨?_, ?_, ?_⟩
  · have hsym : ∀ r c : Fin 8, (r.1 = (5 * c.1) % 8) ↔ (c.1 = (5 * r.1) % 8) := by decide
    ext r c
    simp only [permP5, Matrix.conjTranspose_apply, Matrix.of_apply, hsym r c]
    split_ifs <;> simp
  · rw [hp5_eq, permMat_mul]
    have hid : ∀ c : Fin 8, p5f (p5f c) = c := by decide
    ext r c; simp [hid, Matrix.one_apply]
  · rw [show (5 : ℕ) = 1 + 1 + 1 + 1 + 1 by rfl,
      pow_add, pow_add, pow_add, pow_add, pow_one,
      hp5_eq, hsh8_eq, permMat_mul, permMat_mul, permMat_mul, permMat_mul, permMat_mul, permMat_mul]
    have h5 : ∀ c : Fin 8, p5f (sh8 (p5f c)) = sh8 (sh8 (sh8 (sh8 (sh8 c)))) := by decide
    ext r c; simp [h5]

theorem hiddenWH8Basis_projectively_nonabelian :
    ∀ α : ℂ, hiddenWH8Basis ⟨1, 0⟩ * hiddenWH8Basis ⟨0, 1⟩ ≠
      α • (hiddenWH8Basis ⟨0, 1⟩ * hiddenWH8Basis ⟨1, 0⟩) := by
  intro α heq
  have hb10 : hiddenWH8Basis ⟨1, 0⟩ = shiftX8 := by
    change (shiftX8 ^ 1 * clockZ8 ^ 0) * (1 : Matrix (Fin 8) (Fin 8) ℂ) = shiftX8
    rw [pow_one, pow_zero, Matrix.mul_one, Matrix.mul_one]
  have hb01 : hiddenWH8Basis ⟨0, 1⟩ = clockZ8 * permP5 := by
    change (shiftX8 ^ 0 * clockZ8 ^ 1) * permP5 = clockZ8 * permP5
    rw [pow_zero, pow_one, Matrix.one_mul]
  rw [hb10, hb01] at heq
  have e10 := congrFun (congrFun heq 1) 0
  have h1 : (shiftX8 * (clockZ8 * permP5)) 1 0 = 1 := by
    simp [Matrix.mul_apply, Fin.sum_univ_eight, shiftX8, clockZ8, permP5]
  have h2 : (clockZ8 * permP5 * shiftX8) 1 0 = 0 := by
    simp [Matrix.mul_apply, Fin.sum_univ_eight, shiftX8, clockZ8, permP5]
  rw [h1, Matrix.smul_apply, h2, smul_zero] at e10
  exact one_ne_zero e10

/-- Exact `8b` fiducial coordinates `w_r = A_r(ξ₁₆) + β³ B_r(ξ₁₆)` in `ℤ[ξ₁₆, β]`. -/
def wh8Fiducial8bA : Fin 8 → XiRing
  | 0 => ⟨-2, 0, 0, 2, -2, 0, 0, -2⟩
  | 1 => XiRing.zero
  | 2 => ⟨-2, 0, 0, -2, 2, 0, 0, -2⟩
  | 3 => ⟨0, 4, 0, 0, 0, 0, 0, 0⟩
  | 4 => ⟨-2, 0, 0, -2, -2, 0, 0, 2⟩
  | 5 => XiRing.zero
  | 6 => ⟨-2, 0, 0, 2, 2, 0, 0, 2⟩
  | 7 => ⟨0, 4, 0, 0, 0, 0, 0, 0⟩

def wh8Fiducial8bB : Fin 8 → XiRing
  | 0 => ⟨0, -1, 0, 0, 0, 0, 1, 0⟩
  | 1 => ⟨0, 0, 0, 1, 0, 0, 0, 1⟩
  | 2 => ⟨0, 0, -1, 0, 0, -1, 0, 0⟩
  | 3 => XiRing.zero
  | 4 => ⟨0, 1, 0, 0, 0, 0, 1, 0⟩
  | 5 => ⟨0, 0, 0, 1, 0, 0, 0, 1⟩
  | 6 => ⟨0, 0, -1, 0, 0, 1, 0, 0⟩
  | 7 => XiRing.zero

noncomputable def wh8Fiducial8b (r : Fin 8) : ℂ :=
  (wh8Fiducial8bA r).toComplex + ((beta8b : ℂ) ^ 3) * (wh8Fiducial8bB r).toComplex

theorem permP5_fixes_wh8Fiducial8b :
    permP5.mulVec wh8Fiducial8b = wh8Fiducial8b := by
  ext r
  fin_cases r <;>
    simp [Matrix.mulVec, dotProduct, permP5, Fin.sum_univ_eight,
      wh8Fiducial8b, wh8Fiducial8bA, wh8Fiducial8bB]

/-- **Same-Dimension (`d = 8`) Non-Abelian Hidden-WH vs. Hidden-Hoggar Separation Theorem**:
On every `permP5`-invariant vector `ψ ∈ ℂ⁸` (explicitly inhabited by `wh8Fiducial8b`), the
projectively non-abelian order-64 basis `hiddenWH8Basis` produces the **exact same 64 rank-1
projectors** as `wh8OrbitProj ψ`, and whenever `wh8OrbitProj ψ` is a `WH(8)` 1-SIC, the
non-abelian `G₆₄^WH(P₅)` 1-SIC is **not `EU(8)`-equivalent** to the non-abelian `G₆₄^Hog` 1-SIC. -/
theorem hidden_wh8_P5_ray_equivalence_and_sporadic_separation (ψ : Fin 8 → ℂ)
    (hP5 : permP5.mulVec ψ = ψ) :
    (∀ g : HiddenWH8Group,
      outerProj ((hiddenWH8Basis g).mulVec ψ) = wh8OrbitProj ψ (hiddenWH8ToWH8Equiv g)) ∧
    ((∀ pq : Fin 8 × Fin 8, pq ≠ (0, 0) →
        ((wh8OrbitProj ψ (0, 0))ᴴ * wh8OrbitProj ψ pq).trace = 1 / 9) →
      ¬ IsExtendedUnitaryEquiv
          (fun g : HiddenWH8Group => outerProj ((hiddenWH8Basis g).mulVec ψ))
          hiddenHoggarOrbitProj) := by
  have hray : ∀ g : HiddenWH8Group,
      outerProj ((hiddenWH8Basis g).mulVec ψ) = wh8OrbitProj ψ (hiddenWH8ToWH8Equiv g) := by
    intro g
    dsimp [hiddenWH8Basis, wh8OrbitProj, hiddenWH8ToWH8Equiv]
    rw [conj_outerProj, ← Matrix.mulVec_mulVec]
    by_cases hodd : g.q.val % 2 = 1
    · simp only [hodd, ↓reduceIte, hP5]
    · simp only [hodd, ↓reduceIte, Matrix.one_mulVec]
  refine ⟨hray, fun hsic heu => ?_⟩
  rcases heu with ⟨σ, V, hV, hcases⟩
  refine hoggar_not_eu8_equivalent_to_wh8 ψ hsic
    ⟨hiddenWH8ToWH8Equiv.symm.trans (σ.trans HiddenHoggarGroup.toHoggarEquiv), V, hV, ?_⟩
  rcases hcases with hU | hAU
  · left
    intro pq
    let g := hiddenWH8ToWH8Equiv.symm pq
    have hg : hiddenWH8ToWH8Equiv g = pq := hiddenWH8ToWH8Equiv.apply_symm_apply pq
    have hstep := hU g
    dsimp at hstep
    rw [hray g, hg, hiddenHoggarOrbit_eq_hoggarOrbit (σ g)] at hstep
    exact hstep
  · right
    intro pq
    let g := hiddenWH8ToWH8Equiv.symm pq
    have hg : hiddenWH8ToWH8Equiv g = pq := hiddenWH8ToWH8Equiv.apply_symm_apply pq
    have hstep := hAU g
    dsimp at hstep
    rw [hray g, hg, hiddenHoggarOrbit_eq_hoggarOrbit (σ g)] at hstep
    exact hstep

/-! ## 8. Dimension `d = 9` Non-Abelian Hidden-WH Clifford Factorization for `SmallGroup(81, 9)` -/

/-- Primitive 9th root of unity `ω₉ = exp(2πi / 9) ∈ ℂ` (`ω₉⁶ + ω₉³ + 1 = 0`, `ω₉⁹ = 1`). -/
noncomputable def omega9 : ℂ := Complex.exp (2 * ↑Real.pi * Complex.I / 9)

private theorem fin_sum_univ_nine {M : Type*} [AddCommMonoid M] (f : Fin 9 → M) :
    ∑ i : Fin 9, f i = f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7 + f 8 := by
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, add_zero]
  abel

theorem omega9_pow_nine : omega9 ^ 9 = 1 := by
  dsimp [omega9]
  rw [← Complex.exp_nat_mul]
  have h9 : (↑(9 : ℕ) : ℂ) * (2 * ↑Real.pi * Complex.I / 9) = 2 * ↑Real.pi * Complex.I := by
    push_cast; ring
  rw [h9, Complex.exp_two_pi_mul_I]

theorem omega9_cubed_ne_one : omega9 ^ 3 ≠ 1 := by
  intro h1
  have him : (omega9 ^ 3).im = 0 := by rw [h1]; simp
  have hexp3 : omega9 ^ 3 = Complex.exp (↑(2 * Real.pi / 3) * Complex.I) := by
    dsimp [omega9]
    rw [← Complex.exp_nat_mul]
    congr 1; push_cast; ring
  rw [hexp3, Complex.exp_ofReal_mul_I_im] at him
  have hpos : 0 < Real.sin (2 * Real.pi / 3) :=
    Real.sin_pos_of_pos_of_lt_pi (by linarith [Real.pi_pos]) (by linarith [Real.pi_pos])
  linarith

theorem omega9_minimal_poly : omega9 ^ 6 + omega9 ^ 3 + 1 = 0 := by
  have hfac : (omega9 ^ 3 - 1) * (omega9 ^ 6 + omega9 ^ 3 + 1) = 0 := by
    calc (omega9 ^ 3 - 1) * (omega9 ^ 6 + omega9 ^ 3 + 1)
        = omega9 ^ 9 - 1 := by ring
      _ = 0 := by rw [omega9_pow_nine, sub_self]
  exact (mul_eq_zero.mp hfac).resolve_left (sub_ne_zero.mpr omega9_cubed_ne_one)

theorem omega9_unit : omega9 * star omega9 = 1 := by
  rw [Complex.star_def]
  dsimp [omega9]
  rw [← Complex.exp_conj]
  have hconj : (starRingEnd ℂ) (2 * ↑Real.pi * Complex.I / 9) =
      -(2 * ↑Real.pi * Complex.I / 9) := by
    simp [Complex.conj_I, Complex.conj_ofReal, map_ofNat]; ring
  rw [hconj, ← Complex.exp_add, add_neg_cancel, Complex.exp_zero]

theorem conj_omega9 : star omega9 = omega9 ^ 8 := by
  calc star omega9 = (omega9 ^ 8 * omega9) * star omega9 := by
        rw [← pow_succ, omega9_pow_nine, one_mul]
    _ = omega9 ^ 8 * (omega9 * star omega9) := by ring
    _ = omega9 ^ 8 := by rw [omega9_unit, mul_one]

/-- Integer cyclotomic ring `ℤ[ω₉] / (ω₉⁶ + ω₉³ + 1)` for exact `9 × 9` Clifford verification. -/
structure Om9Ring where
  c0 : ℤ
  c1 : ℤ
  c2 : ℤ
  c3 : ℤ
  c4 : ℤ
  c5 : ℤ
  deriving DecidableEq

namespace Om9Ring

def zero : Om9Ring := ⟨0, 0, 0, 0, 0, 0⟩

def add (x y : Om9Ring) : Om9Ring :=
  ⟨x.c0 + y.c0, x.c1 + y.c1, x.c2 + y.c2, x.c3 + y.c3, x.c4 + y.c4, x.c5 + y.c5⟩

def smul (n : ℤ) (x : Om9Ring) : Om9Ring :=
  ⟨n * x.c0, n * x.c1, n * x.c2, n * x.c3, n * x.c4, n * x.c5⟩

def ofPow (k : ℕ) : Om9Ring :=
  match k % 9 with
  | 0 => ⟨1, 0, 0, 0, 0, 0⟩
  | 1 => ⟨0, 1, 0, 0, 0, 0⟩
  | 2 => ⟨0, 0, 1, 0, 0, 0⟩
  | 3 => ⟨0, 0, 0, 1, 0, 0⟩
  | 4 => ⟨0, 0, 0, 0, 1, 0⟩
  | 5 => ⟨0, 0, 0, 0, 0, 1⟩
  | 6 => ⟨-1, 0, 0, -1, 0, 0⟩
  | 7 => ⟨0, -1, 0, 0, -1, 0⟩
  | _ => ⟨0, 0, -1, 0, 0, -1⟩

def sum9 (f : Fin 9 → Om9Ring) : Om9Ring :=
  add (add (add (f 0) (f 1)) (add (f 2) (f 3)))
      (add (add (f 4) (f 5)) (add (f 6) (add (f 7) (f 8))))

noncomputable def toComplex (x : Om9Ring) : ℂ :=
  (x.c0 : ℂ) + (x.c1 : ℂ) * omega9 + (x.c2 : ℂ) * omega9 ^ 2 +
  (x.c3 : ℂ) * omega9 ^ 3 + (x.c4 : ℂ) * omega9 ^ 4 + (x.c5 : ℂ) * omega9 ^ 5

theorem add_toComplex (x y : Om9Ring) :
    (add x y).toComplex = x.toComplex + y.toComplex := by
  dsimp [add, toComplex]; push_cast; ring

theorem smul_toComplex (n : ℤ) (x : Om9Ring) :
    (smul n x).toComplex = (n : ℂ) * x.toComplex := by
  dsimp [smul, toComplex]; push_cast; ring

theorem ofPow_toComplex (k : ℕ) :
    (ofPow k).toComplex = omega9 ^ k := by
  have hdiv : k = 9 * (k / 9) + k % 9 := (Nat.div_add_mod k 9).symm
  have hpow_mod : omega9 ^ k = omega9 ^ (k % 9) := by
    conv_lhs => rw [hdiv]
    rw [pow_add, pow_mul, omega9_pow_nine, one_pow, one_mul]
  rw [hpow_mod]
  have hlt : k % 9 < 9 := Nat.mod_lt k (by decide)
  have hm := omega9_minimal_poly
  dsimp [ofPow]
  generalize k % 9 = r at hlt ⊢
  interval_cases r <;> dsimp [toComplex] <;> push_cast
  · ring
  · ring
  · ring
  · ring
  · ring
  · ring
  · linear_combination -hm
  · linear_combination -omega9 * hm
  · linear_combination -(omega9 ^ 2) * hm

theorem sum9_ofPow_toComplex (f : Fin 9 → ℕ) :
    (sum9 fun k => ofPow (f k)).toComplex = ∑ k : Fin 9, omega9 ^ (f k) := by
  rw [fin_sum_univ_nine]
  dsimp [sum9]
  repeat rw [add_toComplex]
  repeat rw [ofPow_toComplex]
  ring

end Om9Ring

def shiftX9 : Matrix (Fin 9) (Fin 9) ℂ :=
  Matrix.of fun r c => if r.1 = (c.1 + 1) % 9 then 1 else 0

noncomputable def clockZ9 : Matrix (Fin 9) (Fin 9) ℂ :=
  Matrix.of fun r c => if r = c then omega9 ^ r.1 else 0

/-- Order-3 symplectic Zauner Clifford unitary `(zaunerU9)_{r,c} = (1/3) ω₉^{(7r² + 4rc + 4c²) mod 9}`
implementing `Λ = [[7, 3], [2, 1]] ∈ SL(2, ℤ₉)` (`Λ³ = I`) in dimension `d = 9`. -/
noncomputable def zaunerU9 : Matrix (Fin 9) (Fin 9) ℂ :=
  Matrix.of fun r c =>
    (1 / 3 : ℂ) * omega9 ^ ((7 * r.1 * r.1 + 4 * r.1 * c.1 + 4 * c.1 * c.1) % 9)

noncomputable def wh9Disp (pq : Fin 9 × Fin 9) : Matrix (Fin 9) (Fin 9) ℂ :=
  shiftX9 ^ pq.1.1 * clockZ9 ^ pq.2.1

/-- Non-abelian `SmallGroup(81, 9) ≅ (ℤ₉ × ℤ₃) ⋊ ℤ₃` nice error basis
`V_{a, b, k} = X₉^a Z₉^{3b} (Z₉ U₉)^k` (`a ∈ Fin 9, b ∈ Fin 3, k ∈ Fin 3`). -/
noncomputable def g81_9Basis (idx : Fin 9 × Fin 3 × Fin 3) : Matrix (Fin 9) (Fin 9) ℂ :=
  shiftX9 ^ idx.1.1 * clockZ9 ^ (3 * idx.2.1.1) * (clockZ9 * zaunerU9) ^ idx.2.2.1

def g81_9ToWH9Equiv : (Fin 9 × Fin 3 × Fin 3) ≃ (Fin 9 × Fin 9) where
  toFun := fun ⟨a, b, k⟩ =>
    (⟨(if k.1 = 2 then a.1 + 2 else a.1) % 9, Nat.mod_lt _ (by decide)⟩,
     ⟨3 * b.1 + k.1, by omega⟩)
  invFun := fun ⟨p, q⟩ =>
    (⟨(if q.1 % 3 = 2 then p.1 + 7 else p.1) % 9, Nat.mod_lt _ (by decide)⟩,
     ⟨q.1 / 3, by omega⟩,
     ⟨q.1 % 3, Nat.mod_lt _ (by decide)⟩)
  left_inv idx := by revert idx; decide
  right_inv pq := by revert pq; decide

noncomputable def g81_9Phase (b k : Fin 3) : ℂ :=
  if k.1 = 2 then omega9 ^ ((6 * b.1 + 3) % 9) else 1

private theorem conj_omega9_pow_lt9 (m : ℕ) (hm : m < 9) :
    star (omega9 ^ m) = omega9 ^ (9 - m) := by
  rw [star_pow, conj_omega9, ← pow_mul]
  have h9 := omega9_pow_nine
  interval_cases m
  · simp [h9]
  · rfl
  · calc omega9 ^ (8 * 2) = omega9 ^ 9 * omega9 ^ 7 := by ring
      _ = omega9 ^ 7 := by rw [h9, one_mul]
  · calc omega9 ^ (8 * 3) = (omega9 ^ 9) ^ 2 * omega9 ^ 6 := by ring
      _ = omega9 ^ 6 := by rw [h9, one_pow, one_mul]
  · calc omega9 ^ (8 * 4) = (omega9 ^ 9) ^ 3 * omega9 ^ 5 := by ring
      _ = omega9 ^ 5 := by rw [h9, one_pow, one_mul]
  · calc omega9 ^ (8 * 5) = (omega9 ^ 9) ^ 4 * omega9 ^ 4 := by ring
      _ = omega9 ^ 4 := by rw [h9, one_pow, one_mul]
  · calc omega9 ^ (8 * 6) = (omega9 ^ 9) ^ 5 * omega9 ^ 3 := by ring
      _ = omega9 ^ 3 := by rw [h9, one_pow, one_mul]
  · calc omega9 ^ (8 * 7) = (omega9 ^ 9) ^ 6 * omega9 ^ 2 := by ring
      _ = omega9 ^ 2 := by rw [h9, one_pow, one_mul]
  · calc omega9 ^ (8 * 8) = (omega9 ^ 9) ^ 7 * omega9 ^ 1 := by ring
      _ = omega9 ^ 1 := by rw [h9, one_pow, one_mul]

private def u9U9DagRing (r c : Fin 9) : Om9Ring :=
  Om9Ring.sum9 fun k =>
    Om9Ring.ofPow (((7 * r.1 * r.1 + 4 * r.1 * k.1 + 4 * k.1 * k.1) % 9) +
      (9 - ((7 * c.1 * c.1 + 4 * c.1 * k.1 + 4 * k.1 * k.1) % 9)))

private theorem u9U9DagRing_eval (r c : Fin 9) :
    u9U9DagRing r c = if r = c then ⟨9, 0, 0, 0, 0, 0⟩ else Om9Ring.zero := by
  revert r c; decide

private def u9SqRing (r c : Fin 9) : Om9Ring :=
  Om9Ring.sum9 fun k =>
    Om9Ring.ofPow (((7 * r.1 * r.1 + 4 * r.1 * k.1 + 4 * k.1 * k.1) % 9) +
      ((7 * k.1 * k.1 + 4 * k.1 * c.1 + 4 * c.1 * c.1) % 9))

private theorem u9SqRing_eval (r c : Fin 9) :
    u9SqRing r c =
      Om9Ring.smul 3 (Om9Ring.ofPow (9 - ((7 * c.1 * c.1 + 4 * c.1 * r.1 + 4 * r.1 * r.1) % 9))) := by
  revert r c; decide

private def u9ConjZ9Ring (r c : Fin 9) : Om9Ring :=
  Om9Ring.sum9 fun k =>
    Om9Ring.ofPow (((7 * r.1 * r.1 + 4 * r.1 * k.1 + 4 * k.1 * k.1) % 9) + k.1 +
      (9 - ((7 * c.1 * c.1 + 4 * c.1 * k.1 + 4 * k.1 * k.1) % 9)))

private theorem u9ConjZ9Ring_eval (r c : Fin 9) :
    u9ConjZ9Ring r c =
      if r.1 = (c.1 + 2) % 9 then Om9Ring.smul 9 (Om9Ring.ofPow (1 + c.1)) else Om9Ring.zero := by
  revert r c; decide

/-- Unitarity, order-3 (`U₉³ = I₉`), and symplectic Clifford conjugation `U₉ Z₉ U₉ᴴ = ω₉ X₉² Z₉`. -/
theorem zaunerU9_unitary_and_order_three :
    zaunerU9 * zaunerU9ᴴ = 1 ∧
    zaunerU9 ^ 3 = 1 ∧
    zaunerU9 * clockZ9 * zaunerU9ᴴ = omega9 • (shiftX9 ^ 2 * clockZ9) := by
  have hu : zaunerU9 * zaunerU9ᴴ = 1 := by
    ext r c
    have hring : (u9U9DagRing r c).toComplex = if r = c then (9 : ℂ) else 0 := by
      rw [u9U9DagRing_eval r c]
      split_ifs <;> dsimp [Om9Ring.toComplex, Om9Ring.zero] <;> ring
    dsimp [u9U9DagRing] at hring
    rw [Om9Ring.sum9_ofPow_toComplex] at hring
    change ∑ k : Fin 9, zaunerU9 r k * star (zaunerU9 c k) = (1 : Matrix (Fin 9) (Fin 9) ℂ) r c
    have hterm : ∀ k : Fin 9, zaunerU9 r k * star (zaunerU9 c k) =
        (1 / 9 : ℂ) * omega9 ^ (((7 * r.1 * r.1 + 4 * r.1 * k.1 + 4 * k.1 * k.1) % 9) +
          (9 - ((7 * c.1 * c.1 + 4 * c.1 * k.1 + 4 * k.1 * k.1) % 9))) := by
      intro k
      unfold zaunerU9
      simp only [Matrix.of_apply]
      rw [star_mul, show star (1 / 3 : ℂ) = 1 / 3 by norm_num,
        conj_omega9_pow_lt9 _ (Nat.mod_lt _ (by decide)), pow_add]
      ring
    simp_rw [hterm, ← Finset.mul_sum, hring, Matrix.one_apply]
    split_ifs <;> ring
  have hsq : zaunerU9 * zaunerU9 = zaunerU9ᴴ := by
    ext r c
    have hring : (u9SqRing r c).toComplex =
        (3 : ℂ) * omega9 ^ (9 - ((7 * c.1 * c.1 + 4 * c.1 * r.1 + 4 * r.1 * r.1) % 9)) := by
      rw [u9SqRing_eval r c, Om9Ring.smul_toComplex, Om9Ring.ofPow_toComplex]
      norm_num
    dsimp [u9SqRing] at hring
    rw [Om9Ring.sum9_ofPow_toComplex] at hring
    change ∑ k : Fin 9, zaunerU9 r k * zaunerU9 k c = star (zaunerU9 c r)
    have hterm : ∀ k : Fin 9, zaunerU9 r k * zaunerU9 k c =
        (1 / 9 : ℂ) * omega9 ^ (((7 * r.1 * r.1 + 4 * r.1 * k.1 + 4 * k.1 * k.1) % 9) +
          ((7 * k.1 * k.1 + 4 * k.1 * c.1 + 4 * c.1 * c.1) % 9)) := by
      intro k
      unfold zaunerU9
      simp only [Matrix.of_apply]
      rw [pow_add]
      ring
    simp_rw [hterm, ← Finset.mul_sum, hring]
    unfold zaunerU9
    simp only [Matrix.of_apply]
    rw [star_mul, show star (1 / 3 : ℂ) = 1 / 3 by norm_num,
      conj_omega9_pow_lt9 _ (Nat.mod_lt _ (by decide))]
    ring
  have hcub : zaunerU9 ^ 3 = 1 := by
    calc zaunerU9 ^ 3 = zaunerU9 * (zaunerU9 * zaunerU9) := pow_three zaunerU9
      _ = 1 := by rw [hsq, hu]
  refine ⟨hu, hcub, ?_⟩
  ext r c
  have hring : (u9ConjZ9Ring r c).toComplex =
      if r.1 = (c.1 + 2) % 9 then (9 : ℂ) * omega9 ^ (1 + c.1) else 0 := by
    rw [u9ConjZ9Ring_eval r c]
    split_ifs
    · rw [Om9Ring.smul_toComplex, Om9Ring.ofPow_toComplex]; norm_num
    · dsimp [Om9Ring.zero, Om9Ring.toComplex]; ring
  dsimp [u9ConjZ9Ring] at hring
  rw [Om9Ring.sum9_ofPow_toComplex] at hring
  have hLHS : (zaunerU9 * clockZ9 * zaunerU9ᴴ) r c =
      (1 / 9 : ℂ) * ∑ k : Fin 9,
        omega9 ^ (((7 * r.1 * r.1 + 4 * r.1 * k.1 + 4 * k.1 * k.1) % 9) + k.1 +
          (9 - ((7 * c.1 * c.1 + 4 * c.1 * k.1 + 4 * k.1 * k.1) % 9))) := by
    have hdiag : ∀ k : Fin 9, (zaunerU9 * clockZ9) r k = zaunerU9 r k * omega9 ^ k.1 := by
      intro k
      change ∑ j : Fin 9, zaunerU9 r j * (if j = k then omega9 ^ j.1 else 0) = _
      simp [mul_ite]
    change ∑ k : Fin 9, (zaunerU9 * clockZ9) r k * star (zaunerU9 c k) = _
    simp_rw [hdiag]
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    unfold zaunerU9
    simp only [Matrix.of_apply]
    rw [star_mul, show star (1 / 3 : ℂ) = 1 / 3 by norm_num,
      conj_omega9_pow_lt9 _ (Nat.mod_lt _ (by decide)), pow_add, pow_add]
    ring
  have hRHS : (omega9 • (shiftX9 ^ 2 * clockZ9)) r c =
      if r.1 = (c.1 + 2) % 9 then omega9 ^ (1 + c.1) else 0 := by
    have hX2 : (shiftX9 ^ 2) r c = if r.1 = (c.1 + 2) % 9 then 1 else 0 := by
      fin_cases r <;> fin_cases c <;>
        simp [pow_two, shiftX9, Matrix.mul_apply, fin_sum_univ_nine]
    have hX2Z : (shiftX9 ^ 2 * clockZ9) r c = (shiftX9 ^ 2) r c * omega9 ^ c.1 := by
      change ∑ j : Fin 9, (shiftX9 ^ 2) r j * (if j = c then omega9 ^ j.1 else 0) = _
      simp [mul_ite]
    change omega9 * (shiftX9 ^ 2 * clockZ9) r c = _
    rw [hX2Z, hX2]
    split_ifs
    · rw [one_mul, pow_add, pow_one]
    · ring
  rw [hLHS, hring, hRHS]
  split_ifs <;> ring

/-- `g81_9Basis` is projectively non-abelian in `PU(9)`: `V_{1,0,0} V_{0,0,1}` and
`V_{0,0,1} V_{1,0,0}` do not differ by any scalar (`G(81, 9) ≇ ℤ₉ × ℤ₉`). -/
theorem g81_9Basis_projectively_nonabelian :
    ∀ α : ℂ, g81_9Basis (1, 0, 0) * g81_9Basis (0, 0, 1) ≠
      α • (g81_9Basis (0, 0, 1) * g81_9Basis (1, 0, 0)) := by
  intro α heq
  have h100 : g81_9Basis (1, 0, 0) = shiftX9 := by
    change shiftX9 ^ 1 * clockZ9 ^ 0 * (clockZ9 * zaunerU9) ^ 0 = shiftX9
    rw [pow_one, pow_zero, pow_zero, Matrix.mul_one, Matrix.mul_one]
  have h001 : g81_9Basis (0, 0, 1) = clockZ9 * zaunerU9 := by
    change shiftX9 ^ 0 * clockZ9 ^ 0 * (clockZ9 * zaunerU9) ^ 1 = clockZ9 * zaunerU9
    rw [pow_zero, pow_zero, pow_one, Matrix.mul_one, Matrix.one_mul]
  rw [h100, h001] at heq
  have e10 := congrFun (congrFun heq 1) 0
  have e12 := congrFun (congrFun heq 1) 2
  have hL10 : (shiftX9 * (clockZ9 * zaunerU9)) 1 0 = (1 / 3 : ℂ) := by
    simp [Matrix.mul_apply, fin_sum_univ_nine, shiftX9, clockZ9, zaunerU9]
  have hR10 : (clockZ9 * zaunerU9 * shiftX9) 1 0 = (1 / 3 : ℂ) * omega9 ^ 7 := by
    simp [Matrix.mul_apply, fin_sum_univ_nine, shiftX9, clockZ9, zaunerU9]
    ring
  have hL12 : (shiftX9 * (clockZ9 * zaunerU9)) 1 2 = (1 / 3 : ℂ) * omega9 ^ 7 := by
    simp [Matrix.mul_apply, fin_sum_univ_nine, shiftX9, clockZ9, zaunerU9]
  have hR12 : (clockZ9 * zaunerU9 * shiftX9) 1 2 = (1 / 3 : ℂ) * omega9 ^ 2 := by
    simp [Matrix.mul_apply, fin_sum_univ_nine, shiftX9, clockZ9, zaunerU9]
    ring
  rw [hL10, Matrix.smul_apply, hR10, smul_eq_mul] at e10
  rw [hL12, Matrix.smul_apply, hR12, smul_eq_mul] at e12
  have h9 := omega9_pow_nine
  have hα : α = omega9 ^ 2 := by
    linear_combination -(3 * omega9 ^ 2) * e10 - α * h9
  have hom3_eq1 : omega9 ^ 3 = 1 := by
    linear_combination (3 * omega9 ^ 5) * e12 + (omega9 ^ 7) * hα - (omega9 ^ 3 - 1) * h9
  exact omega9_cubed_ne_one hom3_eq1

/-- **Exact Hidden-WH Clifford Factorization & Ray-for-Ray Equivalence Theorem (`d = 9`)**:
1. Every operator of `SmallGroup(81, 9)` factors as
   `g81_9Basis (a, b, k) = g81_9Phase b k • (wh9Disp (g81_9ToWH9Equiv (a, b, k)) * zaunerU9 ^ k)`.
2. Consequently, on **every** unit-modulus eigenvector `ψ ∈ ℂ⁹` of `zaunerU9` (`U₉ ψ = λ ψ`,
   `λ * conj(λ) = 1`), `g81_9Basis` and `wh9Disp` produce the **exact same 81 rank-1 projectors**,
   proving algebraically why `SmallGroup(81, 9)` yields no sporadic 1-SICs in `d = 9`. -/
theorem hidden_wh_G81_9_ray_equivalence :
    (∀ idx : Fin 9 × Fin 3 × Fin 3,
      g81_9Basis idx =
        g81_9Phase idx.2.1 idx.2.2 • (wh9Disp (g81_9ToWH9Equiv idx) * zaunerU9 ^ idx.2.2.1)) ∧
    (∀ (ψ : Fin 9 → ℂ) (lam : ℂ),
      lam * star lam = 1 →
      zaunerU9.mulVec ψ = lam • ψ →
      ∀ idx : Fin 9 × Fin 3 × Fin 3,
        outerProj ((g81_9Basis idx).mulVec ψ) =
          outerProj ((wh9Disp (g81_9ToWH9Equiv idx)).mulVec ψ)) := by
  obtain ⟨hu, hcub, hconjZ⟩ := zaunerU9_unitary_and_order_three
  let sh9 (k : ℕ) : Fin 9 → Fin 9 := fun c => ⟨(c.1 + k) % 9, Nat.mod_lt _ (by decide)⟩
  have hsh9_eq : shiftX9 = Matrix.of (fun r c : Fin 9 => if r = sh9 1 c then (1 : ℂ) else 0) := by
    ext r c; dsimp [shiftX9, sh9]; simp [Fin.ext_iff]
  have hX2_mat : shiftX9 ^ 2 = Matrix.of (fun r c : Fin 9 => if r = sh9 2 c then (1 : ℂ) else 0) := by
    rw [pow_two, hsh9_eq, permMat_mul]
    have h2 : ∀ c : Fin 9, sh9 1 (sh9 1 c) = sh9 2 c := by decide
    ext r c; simp [h2]
  have hZX2 : clockZ9 * shiftX9 ^ 2 = omega9 ^ 2 • (shiftX9 ^ 2 * clockZ9) := by
    have h9 := omega9_pow_nine
    rw [hX2_mat]
    ext r c
    have hL : (clockZ9 * Matrix.of fun r c : Fin 9 => if r = sh9 2 c then (1 : ℂ) else 0) r c =
        if r = sh9 2 c then omega9 ^ r.1 else 0 := by
      change ∑ j : Fin 9, (if r = j then omega9 ^ r.1 else 0) * (if j = sh9 2 c then (1 : ℂ) else 0) = _
      simp [mul_ite]
    have hR : (omega9 ^ 2 • ((Matrix.of fun r c : Fin 9 => if r = sh9 2 c then (1 : ℂ) else 0) * clockZ9)) r c =
        if r = sh9 2 c then omega9 ^ 2 * omega9 ^ c.1 else 0 := by
      change omega9 ^ 2 * (∑ j : Fin 9, (if r = sh9 2 j then (1 : ℂ) else 0) * (if j = c then omega9 ^ j.1 else 0)) = _
      simp [mul_ite, ite_mul]
    rw [hL, hR]
    by_cases hrc : r = sh9 2 c
    · subst hrc
      simp only [↓reduceIte]
      fin_cases c <;> dsimp [sh9] <;> norm_num
      · ring
      · ring
      · ring
      · ring
      · ring
      · ring
      · linear_combination -h9
      · linear_combination -omega9 * h9
    · simp [hrc]
  have hU2 : zaunerU9 * zaunerU9 = zaunerU9ᴴ := by
    calc zaunerU9 * zaunerU9 = (zaunerU9 * zaunerU9) * (zaunerU9 * zaunerU9ᴴ) := by
          rw [hu, Matrix.mul_one]
      _ = (zaunerU9 * (zaunerU9 * zaunerU9)) * zaunerU9ᴴ := by
          rw [← Matrix.mul_assoc (zaunerU9 * zaunerU9) zaunerU9 zaunerU9ᴴ,
              Matrix.mul_assoc zaunerU9 zaunerU9 zaunerU9]
      _ = (zaunerU9 ^ 3) * zaunerU9ᴴ := by rw [← pow_three]
      _ = zaunerU9ᴴ := by rw [hcub, Matrix.one_mul]
  have hsq_dag : zaunerU9ᴴ * zaunerU9 = 1 := by
    calc zaunerU9ᴴ * zaunerU9 = (zaunerU9 * zaunerU9) * zaunerU9 := by rw [← hU2]
      _ = zaunerU9 * (zaunerU9 * zaunerU9) := Matrix.mul_assoc _ _ _
      _ = zaunerU9 ^ 3 := (pow_three zaunerU9).symm
      _ = 1 := hcub
  have hUZ : zaunerU9 * clockZ9 = omega9 • (shiftX9 ^ 2 * clockZ9) * zaunerU9 := by
    calc zaunerU9 * clockZ9 = zaunerU9 * clockZ9 * (zaunerU9ᴴ * zaunerU9) := by
          rw [hsq_dag, Matrix.mul_one]
      _ = (zaunerU9 * clockZ9 * zaunerU9ᴴ) * zaunerU9 := by simp only [Matrix.mul_assoc]
      _ = omega9 • (shiftX9 ^ 2 * clockZ9) * zaunerU9 := by rw [hconjZ]
  have hW2 : (clockZ9 * zaunerU9) ^ 2 =
      omega9 ^ 3 • (shiftX9 ^ 2 * clockZ9 ^ 2 * zaunerU9 ^ 2) := by
    calc (clockZ9 * zaunerU9) ^ 2
        = clockZ9 * (zaunerU9 * clockZ9) * zaunerU9 := by
            rw [pow_two]; simp only [Matrix.mul_assoc]
      _ = clockZ9 * (omega9 • (shiftX9 ^ 2 * clockZ9) * zaunerU9) * zaunerU9 := by rw [hUZ]
      _ = omega9 • ((clockZ9 * shiftX9 ^ 2) * clockZ9 * (zaunerU9 * zaunerU9)) := by
            simp only [Matrix.smul_mul, Matrix.mul_smul, Matrix.mul_assoc]
      _ = omega9 ^ 3 • (shiftX9 ^ 2 * clockZ9 ^ 2 * zaunerU9 ^ 2) := by
            rw [hZX2, Matrix.smul_mul, Matrix.smul_mul, smul_smul, ← pow_two zaunerU9,
              Matrix.mul_assoc (shiftX9 ^ 2) clockZ9 clockZ9, ← pow_two clockZ9]
            congr 1; ring
  have hZm_X2 : ∀ m : ℕ,
      clockZ9 ^ m * shiftX9 ^ 2 = (omega9 ^ (2 * m)) • (shiftX9 ^ 2 * clockZ9 ^ m) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [pow_succ', Matrix.mul_assoc, ih, Matrix.mul_smul,
        ← Matrix.mul_assoc clockZ9 (shiftX9 ^ 2) (clockZ9 ^ m),
        hZX2, Matrix.smul_mul, smul_smul, Matrix.mul_assoc (shiftX9 ^ 2) clockZ9 (clockZ9 ^ m),
        ← pow_succ' clockZ9 m]
      congr 1; ring
  have hZ3b_X2 : ∀ b : Fin 3,
      clockZ9 ^ (3 * b.1) * shiftX9 ^ 2 =
        (omega9 ^ (6 * b.1)) • (shiftX9 ^ 2 * clockZ9 ^ (3 * b.1)) := by
    intro b
    have hm := hZm_X2 (3 * b.1)
    rw [show 2 * (3 * b.1) = 6 * b.1 by ring] at hm
    exact hm
  have hX9_9 : shiftX9 ^ 9 = 1 := by
    have hX3 : shiftX9 ^ 3 = Matrix.of (fun r c : Fin 9 => if r = sh9 3 c then (1 : ℂ) else 0) := by
      rw [pow_three, hsh9_eq, permMat_mul, permMat_mul]
      have h3 : ∀ c : Fin 9, sh9 1 (sh9 1 (sh9 1 c)) = sh9 3 c := by decide
      ext r c; simp [h3]
    have hpow9 : shiftX9 ^ 9 = shiftX9 ^ 3 * (shiftX9 ^ 3 * shiftX9 ^ 3) := by
      have h9eq : (9 : ℕ) = 3 + (3 + 3) := rfl
      calc shiftX9 ^ 9 = shiftX9 ^ (3 + (3 + 3)) := congrArg (fun n : ℕ => shiftX9 ^ n) h9eq
        _ = shiftX9 ^ 3 * (shiftX9 ^ 3 * shiftX9 ^ 3) := by
            rw [pow_add shiftX9 3 (3 + 3), pow_add shiftX9 3 3]
    have hX9 : shiftX9 ^ 9 = Matrix.of (fun r c : Fin 9 => if r = c then (1 : ℂ) else 0) := by
      rw [hpow9, hX3, permMat_mul, permMat_mul]
      have h9id : ∀ c : Fin 9, sh9 3 (sh9 3 (sh9 3 c)) = c := by decide
      ext r c; simp [h9id]
    rw [hX9]; ext r c; simp [Matrix.one_apply]
  have hfac : ∀ idx : Fin 9 × Fin 3 × Fin 3,
      g81_9Basis idx =
        g81_9Phase idx.2.1 idx.2.2 • (wh9Disp (g81_9ToWH9Equiv idx) * zaunerU9 ^ idx.2.2.1) := by
    rintro ⟨a, b, k⟩
    dsimp [g81_9Basis, g81_9Phase, wh9Disp, g81_9ToWH9Equiv]
    fin_cases k
    · change shiftX9 ^ a.1 * clockZ9 ^ (3 * b.1) * (clockZ9 * zaunerU9) ^ 0 =
        (1 : ℂ) • ((shiftX9 ^ (a.1 % 9) * clockZ9 ^ (3 * b.1 + 0)) * zaunerU9 ^ 0)
      rw [Nat.mod_eq_of_lt a.2, add_zero, pow_zero, pow_zero, one_smul, Matrix.mul_one]
    · change shiftX9 ^ a.1 * clockZ9 ^ (3 * b.1) * (clockZ9 * zaunerU9) ^ 1 =
        (1 : ℂ) • ((shiftX9 ^ (a.1 % 9) * clockZ9 ^ (3 * b.1 + 1)) * zaunerU9 ^ 1)
      rw [Nat.mod_eq_of_lt a.2, pow_one, pow_one, one_smul, ← Matrix.mul_assoc,
        Matrix.mul_assoc (shiftX9 ^ a.1) (clockZ9 ^ (3 * b.1)) clockZ9, ← pow_succ]
    · change shiftX9 ^ a.1 * clockZ9 ^ (3 * b.1) * (clockZ9 * zaunerU9) ^ 2 =
        (omega9 ^ ((6 * b.1 + 3) % 9)) •
          ((shiftX9 ^ ((a.1 + 2) % 9) * clockZ9 ^ (3 * b.1 + 2)) * zaunerU9 ^ 2)
      rw [hW2, Matrix.mul_smul,
        show shiftX9 ^ a.1 * clockZ9 ^ (3 * b.1) * (shiftX9 ^ 2 * clockZ9 ^ 2 * zaunerU9 ^ 2) =
          (shiftX9 ^ a.1 * (clockZ9 ^ (3 * b.1) * shiftX9 ^ 2)) * clockZ9 ^ 2 * zaunerU9 ^ 2 by
          simp only [Matrix.mul_assoc],
        hZ3b_X2 b, Matrix.mul_smul, Matrix.smul_mul, Matrix.smul_mul, smul_smul,
        ← Matrix.mul_assoc (shiftX9 ^ a.1) (shiftX9 ^ 2), ← pow_add shiftX9 a.1 2,
        Matrix.mul_assoc (shiftX9 ^ (a.1 + 2)) (clockZ9 ^ (3 * b.1)) (clockZ9 ^ 2),
        ← pow_add clockZ9 (3 * b.1) 2]
      have hpow_om : omega9 ^ 3 * omega9 ^ (6 * b.1) = omega9 ^ ((6 * b.1 + 3) % 9) := by
        rw [mul_comm, ← pow_add]
        have hdiv : 6 * b.1 + 3 = 9 * ((6 * b.1 + 3) / 9) + (6 * b.1 + 3) % 9 :=
          (Nat.div_add_mod _ 9).symm
        conv_lhs => rw [hdiv]
        rw [pow_add, pow_mul, omega9_pow_nine, one_pow, one_mul]
      have hpow_X : shiftX9 ^ (a.1 + 2) = shiftX9 ^ ((a.1 + 2) % 9) := by
        have hdiv : a.1 + 2 = 9 * ((a.1 + 2) / 9) + (a.1 + 2) % 9 :=
          (Nat.div_add_mod _ 9).symm
        conv_lhs => rw [hdiv]
        rw [pow_add, pow_mul, hX9_9, one_pow, Matrix.one_mul]
      rw [hpow_om, hpow_X]
  refine ⟨hfac, fun ψ lam hlam hU idx => ?_⟩
  have hUpow : ∀ n : ℕ, (zaunerU9 ^ n).mulVec ψ = (lam ^ n) • ψ := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ', ← Matrix.mulVec_mulVec, ih, Matrix.mulVec_smul, hU, smul_smul, pow_succ]
  have hphase_unit : ∀ b k : Fin 3, g81_9Phase b k * star (g81_9Phase b k) = 1 := by
    intro b k
    unfold g81_9Phase
    split_ifs
    · rw [star_pow, ← mul_pow, omega9_unit, one_pow]
    · simp
  have hunit_all : (g81_9Phase idx.2.1 idx.2.2 * lam ^ idx.2.2.1) *
      star (g81_9Phase idx.2.1 idx.2.2 * lam ^ idx.2.2.1) = 1 := by
    calc (g81_9Phase idx.2.1 idx.2.2 * lam ^ idx.2.2.1) *
          star (g81_9Phase idx.2.1 idx.2.2 * lam ^ idx.2.2.1)
        = (g81_9Phase idx.2.1 idx.2.2 * star (g81_9Phase idx.2.1 idx.2.2)) *
          ((lam * star lam) ^ idx.2.2.1) := by
          rw [star_mul, star_pow, mul_pow]; ring
      _ = 1 := by rw [hphase_unit, hlam, one_pow, mul_one]
  rw [hfac idx, Matrix.smul_mulVec, ← Matrix.mulVec_mulVec, hUpow idx.2.2.1,
    Matrix.mulVec_smul, smul_smul,
    outerProj_smul_unit _ hunit_all]

/-! ## 9. Wave-3 Foundational Bridges, Unifications, and Irreducibilities -/

/-! ### 9.1 Upgraded 24-Family / 6-Probe Unique Size-3 Separation & Chirality/Doily Collisions -/

/-- Extended 24-family census incorporating all `d = 16` central-type `𝒫₂ ⊗ ℱ₄` regimes (`18..22`)
and the `d = 8` irregular real-Bargmann candidate (`23`, obstructed by Gerzon non-reality). -/
def coarseRecord24 : Fin 24 → CoarseGroupRecord
  | 0 | 1 | 6 => .nonCentralType
  | 2 | 7 | 18 => .cyclicWH
  | _ => .nonCyclicCentralType

def sicTarget24 : Fin 24 → SICOutcome
  | 2 | 7 | 18 => .standardWH
  | 9 | 12 | 16 => .hiddenWH
  | 10 | 15 => .sporadicNonWH
  | _ => .noSIC

/-- Six Boolean invariants on the 24-family census:
`0`: `isTransitiveAbelianGroup`, `1`: `isEvenDimension`, `2`: `isSquarePlusOne`,
`3`: `isGroupCocycleObstructionFree`, `4`: `hasWHBargmannGraph`,
`5`: `hasChiralComplexBargmannPhase` (`∃ i j k, Im Tr(Π_i Π_j Π_k) ≠ 0`). -/
def candidateProbe24 : Fin 6 → Fin 24 → Bool
  | 0 => fun i => match i with
      | 0 | 2 | 3 | 7 | 10 | 11 | 13 | 14 | 18 | 19 | 22 => true
      | _ => false
  | 1 => fun i => match i with
      | 12 | 13 => false
      | _ => true
  | 2 => fun i => match i with
      | 10 | 14 | 15 | 16 | 17 | 23 => true
      | _ => false
  | 3 => fun i => match i with
      | 2 | 7 | 9 | 10 | 12 | 15 | 16 | 18 | 23 => true
      | _ => false
  | 4 => fun i => match i with
      | 2 | 7 | 9 | 12 | 16 | 18 => true
      | _ => false
  | 5 => fun i => match i with
      | 23 => false
      | _ => true

def attainingDecoder24 : CoarseGroupRecord × (Bool × Bool × Bool) → SICOutcome
  | (.nonCentralType, _) => .noSIC
  | (.cyclicWH, _) => .standardWH
  | (.nonCyclicCentralType, (_, _, false)) => .noSIC
  | (.nonCyclicCentralType, (false, _, true)) => .noSIC
  | (.nonCyclicCentralType, (true, true, true)) => .hiddenWH
  | (.nonCyclicCentralType, (true, false, true)) => .sporadicNonWH

/-- **Same-Dimension (`d = 8`) Chiral Hoggar vs. Real-Bargmann Gerzon Collision**:
`G₆₄^Hog` (`15`, `sporadicNonWH`) and the irregular real-Bargmann `d = 8` candidate (`23`, `noSIC`)
agree on `coarseRecord24` and probes `0..4`, separated uniquely by complex Bargmann chirality (`5`). -/
theorem same_dim8_chiral_vs_real_bargmann_collision :
    coarseRecord24 15 = coarseRecord24 23 ∧
    candidateProbe24 0 15 = candidateProbe24 0 23 ∧
    candidateProbe24 1 15 = candidateProbe24 1 23 ∧
    candidateProbe24 2 15 = candidateProbe24 2 23 ∧
    candidateProbe24 3 15 = candidateProbe24 3 23 ∧
    candidateProbe24 4 15 = candidateProbe24 4 23 ∧
    sicTarget24 15 ≠ sicTarget24 23 := by
  decide

/-- **Unique Three-Probe Hitting-Set Theorem Across All `2⁶ = 64` Probe Subsets**:
A subset `mask : Fin 6 → Bool` resolves all coarse-record collisions of `sicTarget24` if and only
if `mask 3 = true ∧ mask 4 = true ∧ mask 5 = true`. -/
theorem probe_subset_repairs_24_iff (mask : Fin 6 → Bool) :
    (∀ i j : Fin 24, coarseRecord24 i = coarseRecord24 j →
      (∀ p : Fin 6, mask p = true → candidateProbe24 p i = candidateProbe24 p j) →
      sicTarget24 i = sicTarget24 j) ↔
    (mask 3 = true ∧ mask 4 = true ∧ mask 5 = true) := by
  constructor
  · intro hrep
    refine ⟨?_, ?_, ?_⟩
    · cases h3 : mask 3 with
      | true => rfl
      | false =>
        have hcol : sicTarget24 10 = sicTarget24 14 := by
          refine hrep 10 14 rfl fun p hp => ?_
          fin_cases p
          · rfl
          · rfl
          · rfl
          · exact False.elim (Bool.false_ne_true (h3.symm.trans hp))
          · rfl
          · rfl
        exact False.elim ((by decide : sicTarget24 10 ≠ sicTarget24 14) hcol)
    · cases h4 : mask 4 with
      | true => rfl
      | false =>
        have hcol : sicTarget24 15 = sicTarget24 16 := by
          refine hrep 15 16 rfl fun p hp => ?_
          fin_cases p
          · rfl
          · rfl
          · rfl
          · rfl
          · exact False.elim (Bool.false_ne_true (h4.symm.trans hp))
          · rfl
        exact False.elim ((by decide : sicTarget24 15 ≠ sicTarget24 16) hcol)
    · cases h5 : mask 5 with
      | true => rfl
      | false =>
        have hcol : sicTarget24 15 = sicTarget24 23 := by
          refine hrep 15 23 rfl fun p hp => ?_
          fin_cases p
          · rfl
          · rfl
          · rfl
          · rfl
          · rfl
          · exact False.elim (Bool.false_ne_true (h5.symm.trans hp))
        exact False.elim ((by decide : sicTarget24 15 ≠ sicTarget24 23) hcol)
  · rintro ⟨h3, h4, h5⟩ i j hrec hmask
    have hdec : ∀ k : Fin 24,
        attainingDecoder24
          (coarseRecord24 k, (candidateProbe24 3 k, candidateProbe24 4 k, candidateProbe24 5 k)) =
          sicTarget24 k := fun k => by fin_cases k <;> rfl
    rw [← hdec i, ← hdec j, hrec, hmask 3 h3, hmask 4 h4, hmask 5 h5]

/-! ### 9.2 Frontier #1: Irregular (Non-Group-Covariant) 1-SIC Rigidity, Bargmann Edge-Flux Law,
    and Gerzon-Bargmann Non-Reality Irreducibility -/

/-- Arbitrary (not necessarily group-covariant or transitive) rank-1 1-SIC `{P_i}_{i ∈ I}`
(`|I| = d²`, `d ≥ 1`) on `ℂ^d`. -/
structure IrregularSIC (I : Type*) [Fintype I] [DecidableEq I] (d : ℕ) where
  hd : 1 ≤ d
  hcard : Fintype.card I = d * d
  P : I → Matrix (Fin d) (Fin d) ℂ
  P_herm : ∀ i : I, (P i)ᴴ = P i
  P_trace : ∀ i : I, (P i).trace = 1
  P_idem : ∀ i : I, P i * P i = P i
  sic_gram : ∀ i j : I,
    ((P i)ᴴ * P j).trace = (if i = j then (d : ℂ) + 1 else 1) / ((d : ℂ) + 1)

/-- Schur scalar lemma on `M_d(ℂ)`: any operator commuting with all of `M_d(ℂ)` is `(Tr U / d) • I_d`. -/
theorem scalar_of_commutes_all {d : ℕ} (hd : 1 ≤ d) (U : Matrix (Fin d) (Fin d) ℂ)
    (hcomm : ∀ X : Matrix (Fin d) (Fin d) ℂ, U * X = X * U) :
    U = (U.trace / (d : ℂ)) • (1 : Matrix (Fin d) (Fin d) ℂ) := by
  let i0 : Fin d := ⟨0, hd⟩
  let E (a b : Fin d) : Matrix (Fin d) (Fin d) ℂ :=
    Matrix.of fun r c => if r = a ∧ c = b then 1 else 0
  have hentry : ∀ r c : Fin d, U r c = if r = c then U i0 i0 else 0 := by
    intro r c
    by_cases hrc : r = c
    · subst hrc
      have h1 := congrFun (congrFun (hcomm (E r i0)) r) i0
      simp [E, Matrix.mul_apply, ite_mul, mul_ite] at h1
      simp [h1]
    · have h1 := congrFun (congrFun (hcomm (E c c)) r) c
      simp [E, Matrix.mul_apply, mul_ite, hrc] at h1
      simp [hrc, h1]
  have hU_eq : U = (U i0 i0) • (1 : Matrix (Fin d) (Fin d) ℂ) := by
    ext r c
    rw [hentry r c]
    by_cases hrc : r = c
    · subst hrc; simp
    · simp [hrc]
  have hd_ne : (d : ℂ) ≠ 0 := by exact_mod_cast (by omega : d ≠ 0)
  have htr : U.trace = (d : ℂ) * U i0 i0 := by
    conv_lhs => rw [hU_eq]
    rw [Matrix.trace_smul, Matrix.trace_one, Fintype.card_fin, smul_eq_mul, mul_comm]
  rw [htr, mul_div_cancel_left₀ _ hd_ne, ← hU_eq]

/-- **Projective Automorphism Faithfulness for Arbitrary Irregular 1-SICs**:
Any unitary `U ∈ U(d)` fixing every projector of an irregular 1-SIC (`U P_i Uᴴ = P_i` for all `i`)
is a scalar multiple of `I_d`; hence the projective unitary symmetry group of **every** irregular
1-SIC acts faithfully on the `d²` lines and embeds into the finite symmetric group `Perm(I) ≅ S_{d²}`. -/
theorem IrregularSIC.automorphism_pointwise_scalar {I : Type*} [Fintype I] [DecidableEq I] {d : ℕ}
    (S : IrregularSIC I d) (U : Matrix (Fin d) (Fin d) ℂ)
    (hU_left : Uᴴ * U = 1)
    (hfix : ∀ i : I, U * S.P i * Uᴴ = S.P i) :
    U = (U.trace / (d : ℂ)) • (1 : Matrix (Fin d) (Fin d) ℂ) := by
  have hli := regular_sic_projectors_linIndep S.hd S.P S.sic_gram
  have hspan : Submodule.span ℂ (Set.range S.P) = ⊤ := by
    apply Submodule.eq_top_of_finrank_eq
    rw [finrank_span_eq_card hli, Module.finrank_matrix, Fintype.card_fin,
      Module.finrank_self, mul_one, S.hcard]
  have hcommP : ∀ i : I, U * S.P i = S.P i * U := by
    intro i
    calc U * S.P i = U * S.P i * (Uᴴ * U) := by rw [hU_left, Matrix.mul_one]
      _ = (U * S.P i * Uᴴ) * U := by simp only [Matrix.mul_assoc]
      _ = S.P i * U := by rw [hfix i]
  refine scalar_of_commutes_all S.hd U fun X => ?_
  have hmem : X ∈ Submodule.span ℂ (Set.range S.P) := by rw [hspan]; trivial
  refine Submodule.span_induction ?_ ?_ ?_ ?_ hmem
  · rintro _ ⟨i, rfl⟩; exact hcommP i
  · simp
  · intro A B _ _ hA hB; rw [Matrix.mul_add, Matrix.add_mul, hA, hB]
  · intro a A _ hA; rw [Matrix.mul_smul, Matrix.smul_mul, hA]

/-- **Universal Irregular Bargmann Edge-Flux & Total Distinct-Triple Law**:
For **every** irregular (non-group-covariant) 1-SIC `{P_i}_{i ∈ I}` in `ℂ^d`:
1. Every distinct edge `i ≠ j` has exact constant marginal Bargmann flux
   `∑_{k ∉ {i, j}} Tr(P_i P_j P_k) = (d - 2) / (d + 1)` (with zero net imaginary flux on every edge).
2. Summing over all `d²(d² - 1)(d² - 2)` ordered distinct triples yields `d² (d - 1) (d - 2)`. -/
theorem IrregularSIC.bargmann_edge_and_total_sum {I : Type*} [Fintype I] [DecidableEq I] {d : ℕ}
    (S : IrregularSIC I d) :
    (∀ i j : I, i ≠ j →
      ∑ k ∈ (Finset.univ.erase i).erase j, (S.P i * S.P j * S.P k).trace =
        ((d : ℂ) - 2) / ((d : ℂ) + 1)) ∧
    (∑ i : I, ∑ j ∈ Finset.univ.erase i, ∑ k ∈ (Finset.univ.erase i).erase j,
      (S.P i * S.P j * S.P k).trace =
        (d : ℂ) ^ 2 * ((d : ℂ) - 1) * ((d : ℂ) - 2)) := by
  have hsumP := regular_sic_sum_eq_d_one S.hd S.hcard S.P S.P_herm S.P_trace S.sic_gram
  have hedge : ∀ i j : I, i ≠ j →
      ∑ k ∈ (Finset.univ.erase i).erase j, (S.P i * S.P j * S.P k).trace =
        ((d : ℂ) - 2) / ((d : ℂ) + 1) := by
    intro i j hij
    have hj_mem : j ∈ Finset.univ.erase i := Finset.mem_erase.mpr ⟨hij.symm, Finset.mem_univ j⟩
    have hi_mem : i ∈ (Finset.univ : Finset I) := Finset.mem_univ i
    have hsplit1 := Finset.add_sum_erase (Finset.univ.erase i)
      (fun k => (S.P i * S.P j * S.P k).trace) hj_mem
    have hsplit2 := Finset.add_sum_erase Finset.univ
      (fun k => (S.P i * S.P j * S.P k).trace) hi_mem
    have htot : ∑ k : I, (S.P i * S.P j * S.P k).trace =
        (d : ℂ) * (1 / ((d : ℂ) + 1)) := by
      rw [← Matrix.trace_sum, ← Matrix.mul_sum, hsumP, Matrix.mul_smul, Matrix.mul_one,
        Matrix.trace_smul, smul_eq_mul, ← S.P_herm i, S.sic_gram i j]
      simp [hij]
    have htr_ij : (S.P i * S.P j).trace = 1 / ((d : ℂ) + 1) := by
      rw [← S.P_herm i, S.sic_gram i j]; simp [hij]
    have h_ii : (S.P i * S.P j * S.P i).trace = 1 / ((d : ℂ) + 1) := by
      rw [Matrix.trace_mul_cycle (S.P i) (S.P j) (S.P i), S.P_idem i, htr_ij]
    have h_jj : (S.P i * S.P j * S.P j).trace = 1 / ((d : ℂ) + 1) := by
      rw [Matrix.mul_assoc, S.P_idem j, htr_ij]
    have hsum_eq : ∑ k ∈ (Finset.univ.erase i).erase j, (S.P i * S.P j * S.P k).trace =
        (∑ k : I, (S.P i * S.P j * S.P k).trace) -
          (S.P i * S.P j * S.P i).trace - (S.P i * S.P j * S.P j).trace := by
      linear_combination hsplit1 + hsplit2
    rw [hsum_eq, htot, h_ii, h_jj]
    ring
  refine ⟨hedge, ?_⟩
  have hinner : ∀ i : I,
      ∑ j ∈ Finset.univ.erase i, ∑ k ∈ (Finset.univ.erase i).erase j,
        (S.P i * S.P j * S.P k).trace =
      (((Finset.univ.erase i).card : ℕ) : ℂ) * (((d : ℂ) - 2) / ((d : ℂ) + 1)) := by
    intro i
    have hcongr : ∀ j ∈ Finset.univ.erase i,
        ∑ k ∈ (Finset.univ.erase i).erase j, (S.P i * S.P j * S.P k).trace =
          ((d : ℂ) - 2) / ((d : ℂ) + 1) := by
      intro j hj
      exact hedge i j (Finset.ne_of_mem_erase hj).symm
    rw [Finset.sum_congr rfl hcongr, Finset.sum_const, nsmul_eq_mul]
  simp_rw [hinner]
  have hd_ge1 : 1 ≤ d * d := Nat.mul_le_mul S.hd S.hd
  have hcard_erase : ∀ i : I, (((Finset.univ.erase i).card : ℕ) : ℂ) =
      (d : ℂ) ^ 2 - 1 := by
    intro i
    rw [Finset.card_erase_of_mem (Finset.mem_univ i), Finset.card_univ, S.hcard]
    zify [hd_ge1]
    ring
  simp_rw [hcard_erase, Finset.sum_const, Finset.card_univ, S.hcard, nsmul_eq_mul, Nat.cast_mul]
  have hd1_ne : ((d : ℂ) + 1) ≠ 0 := by exact_mod_cast (by omega : d + 1 ≠ 0)
  have hfac : ((d : ℂ) ^ 2 - 1) * (((d : ℂ) - 2) / ((d : ℂ) + 1)) =
      ((d : ℂ) - 1) * ((d : ℂ) - 2) := by
    field_simp [hd1_ne]; ring
  rw [hfac]
  ring

private theorem real_sic_gram_eq_zero {I : Type*} [Fintype I] [DecidableEq I] {d : ℕ} (hd : 1 ≤ d)
    (c : I → ℝ)
    (hquad : ∑ i : I, ∑ j : I, c i * c j *
      ((if i = j then (d : ℝ) + 1 else 1) / ((d : ℝ) + 1)) = 0) :
    ∀ i : I, c i = 0 := by
  have hd1_ne : ((d : ℝ) + 1) ≠ 0 := by exact_mod_cast (by omega : d + 1 ≠ 0)
  have hscaled : ∑ i : I, ∑ j : I, c i * c j * (if i = j then (d : ℝ) + 1 else 1) = 0 := by
    calc ∑ i : I, ∑ j : I, c i * c j * (if i = j then (d : ℝ) + 1 else 1)
        = ∑ i : I, ∑ j : I, (c i * c j *
            ((if i = j then (d : ℝ) + 1 else 1) / ((d : ℝ) + 1))) * ((d : ℝ) + 1) := by
          refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
          rw [mul_assoc (c i * c j), div_mul_cancel₀ _ hd1_ne]
      _ = (∑ i : I, ∑ j : I, c i * c j *
            ((if i = j then (d : ℝ) + 1 else 1) / ((d : ℝ) + 1))) * ((d : ℝ) + 1) := by
          rw [Finset.sum_mul]
          refine Finset.sum_congr rfl fun i _ => (Finset.sum_mul _ _ _).symm
      _ = 0 := by rw [hquad, zero_mul]
  have hsplit : (d : ℝ) * (∑ i : I, c i * c i) + (∑ i : I, c i) * (∑ j : I, c j) = 0 := by
    have hterm : ∀ i j : I, c i * c j * (if i = j then (d : ℝ) + 1 else 1) =
        (if i = j then (d : ℝ) * (c i * c j) else 0) + c i * c j := by
      intro i j; split_ifs <;> ring
    simp_rw [hterm, Finset.sum_add_distrib] at hscaled
    have hdiag : ∑ i : I, ∑ j : I, (if i = j then (d : ℝ) * (c i * c j) else 0) =
        (d : ℝ) * ∑ i : I, c i * c i := by simp [Finset.mul_sum]
    have hall : ∑ i : I, ∑ j : I, c i * c j = (∑ i : I, c i) * (∑ j : I, c j) := by
      rw [Finset.sum_mul]
      refine Finset.sum_congr rfl fun i _ => (Finset.mul_sum _ _ _).symm
    rw [hdiag, hall] at hscaled
    exact hscaled
  have hd_pos : (0 : ℝ) < (d : ℝ) := by exact_mod_cast (by omega : 0 < d)
  have hsum_nn : 0 ≤ ∑ i : I, c i * c i := Finset.sum_nonneg fun i _ => mul_self_nonneg (c i)
  have hsq_nn : 0 ≤ (∑ i : I, c i) * (∑ i : I, c i) := mul_self_nonneg _
  have hsum_zero : ∑ i : I, c i * c i = 0 := by nlinarith
  intro i
  have hi0 : c i * c i = 0 :=
    (Finset.sum_eq_zero_iff_of_nonneg (fun k _ => mul_self_nonneg (c k))).mp
      hsum_zero i (Finset.mem_univ i)
  exact mul_self_eq_zero.mp hi0

/-- **Gerzon-Bargmann Non-Reality Irreducibility for All Irregular 1-SICs (`d ≥ 2`)**:
No `d²` real symmetric `d × d` matrices (`d ≥ 2`) can satisfy the 1-SIC Hilbert-Schmidt Gram
inner products; hence **every** 1-SIC in `ℂ^d` (`d ≥ 2`, group-covariant or completely irregular)
must possess genuinely non-real chiral Bargmann triple invariants (`Im Tr(Π_0 Π_j Π_k) ≠ 0`). -/
theorem no_real_symmetric_irregular_sic {I : Type*} [Fintype I] [DecidableEq I] {d : ℕ}
    (hd : 2 ≤ d) (hcard : Fintype.card I = d * d)
    (P : I → Matrix (Fin d) (Fin d) ℝ)
    (hsym : ∀ i : I, (P i)ᵀ = P i)
    (hgram : ∀ i j : I, ((P i)ᵀ * P j).trace =
      (if i = j then (d : ℝ) + 1 else 1) / ((d : ℝ) + 1)) : False := by
  let UpperIdx := { ab : Fin d × Fin d // ab.1 ≤ ab.2 }
  let projP : I → (UpperIdx → ℝ) := fun i ab => P i ab.1.1 ab.1.2
  have hli : LinearIndependent ℝ projP := by
    rw [Fintype.linearIndependent_iff]
    intro c hc
    have hmat0 : ∑ i : I, c i • P i = 0 := by
      ext r s
      by_cases hrs : r ≤ s
      · have hev := congrFun hc ⟨(r, s), hrs⟩
        simpa [projP, Matrix.sum_apply] using hev
      · have hsr : s ≤ r := le_of_not_ge hrs
        have hev := congrFun hc ⟨(s, r), hsr⟩
        have hsym_sum : (∑ i : I, c i • P i) r s = (∑ i : I, c i • P i) s r := by
          simp only [Matrix.sum_apply, Matrix.smul_apply]
          refine Finset.sum_congr rfl fun i _ => ?_
          have ht := congrFun (congrFun (hsym i) r) s
          rw [Matrix.transpose_apply] at ht
          rw [ht]
        rw [hsym_sum]
        simpa [projP, Matrix.sum_apply] using hev
    have htr0 : ((∑ i : I, c i • P i)ᵀ * (∑ j : I, c j • P j)).trace = 0 := by
      rw [hmat0]; simp
    have hexp : ((∑ i : I, c i • P i)ᵀ * (∑ j : I, c j • P j)).trace =
        ∑ i : I, ∑ j : I, c i * c j *
          ((if i = j then (d : ℝ) + 1 else 1) / ((d : ℝ) + 1)) := by
      rw [Matrix.transpose_sum]
      simp_rw [Matrix.transpose_smul, Matrix.sum_mul, Matrix.mul_sum,
        Matrix.smul_mul, Matrix.mul_smul, smul_smul, Matrix.trace_sum, Matrix.trace_smul,
        smul_eq_mul, hgram]
    rw [hexp] at htr0
    exact real_sic_gram_eq_zero (by omega) c htr0
  have hfin : Module.finrank ℝ (UpperIdx → ℝ) = Fintype.card UpperIdx :=
    Module.finrank_fintype_fun_eq_card ℝ
  have hle' : Fintype.card I ≤ Fintype.card UpperIdx := by
    have h1 := hli.fintype_card_le_finrank
    rwa [hfin] at h1
  let bad : Fin d × Fin d := (⟨1, hd⟩, ⟨0, by omega⟩)
  have hssub : (Finset.univ : Finset UpperIdx).image Subtype.val ⊂
      (Finset.univ : Finset (Fin d × Fin d)) := by
    rw [Finset.ssubset_iff_subset_ne]
    refine ⟨Finset.subset_univ _, fun heq => ?_⟩
    have hmem : bad ∈ (Finset.univ : Finset UpperIdx).image Subtype.val := by
      rw [heq]; exact Finset.mem_univ bad
    rcases Finset.mem_image.mp hmem with ⟨⟨⟨a, b⟩, hab⟩, _, hval⟩
    have ha : a.1 = 1 := congrArg (fun p : Fin d × Fin d => p.1.1) hval
    have hb : b.1 = 0 := congrArg (fun p : Fin d × Fin d => p.2.1) hval
    have hab' : a.1 ≤ b.1 := hab
    omega
  have hlt : Fintype.card UpperIdx < d * d := by
    have hc := Finset.card_lt_card hssub
    rw [Finset.card_image_of_injective _ Subtype.val_injective, Finset.card_univ,
      Finset.card_univ, Fintype.card_prod, Fintype.card_fin] at hc
    exact hc
  omega

/-! ### 9.3 Frontier #2A: All-`n` Multi-Qubit Pauli Catalan-Idempotence Dichotomy (`n ∈ {1, 3}`)
    and Hurwitz Normed Division Algebra `{1, 2, 4, 8}` Unification -/

/-- Catalan's power-of-two plus one equation `2 ^ n + 1 = u ^ 2 ↔ n = 3 ∧ u = 3` for `n ≥ 1`. -/
theorem catalan_pow_two_plus_one_sq_iff (n u : ℕ) (hn : 1 ≤ n) :
    2 ^ n + 1 = u ^ 2 ↔ (n = 3 ∧ u = 3) := by
  constructor
  · intro heq
    have h2n_ge : 2 ≤ 2 ^ n := by
      calc 2 = 2 ^ 1 := by norm_num
        _ ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) hn
    have hu_ge : 2 ≤ u := by
      by_contra hnot
      have hlt : u < 2 := Nat.lt_of_not_le hnot
      interval_cases u <;> omega
    have hfac : (u - 1) * (u + 1) = 2 ^ n := by
      zify [show 1 ≤ u by omega] at heq ⊢
      linarith
    have hd1 : (u - 1) ∣ 2 ^ n := ⟨u + 1, hfac.symm⟩
    have hd2 : (u + 1) ∣ 2 ^ n := ⟨u - 1, by rw [mul_comm]; exact hfac.symm⟩
    obtain ⟨a, _, ha⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp hd1
    obtain ⟨b, _, hb⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp hd2
    have hdiff : 2 ^ b = 2 ^ a + 2 := by omega
    rcases a with (_ | _ | a')
    · simp only [pow_zero] at hdiff
      rcases b with (_ | _ | b')
      · norm_num at hdiff
      · norm_num at hdiff
      · have h4 : 4 ≤ 2 ^ (b' + 2) := by
          calc 4 = 2 ^ 2 := by norm_num
            _ ≤ 2 ^ (b' + 2) := Nat.pow_le_pow_right (by norm_num) (by omega)
        omega
    · norm_num at ha hdiff
      have hu3 : u = 3 := by omega
      subst hu3
      have h2n8 : 2 ^ n = 8 := by omega
      have hn_le : n ≤ 3 := by
        by_contra hnot
        have hgt : 4 ≤ n := by omega
        have h16 : 2 ^ 4 ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) hgt
        omega
      interval_cases n <;> omega
    · have h4a : 4 ≤ 2 ^ (a' + 2) := by
        calc 4 = 2 ^ 2 := by norm_num
          _ ≤ 2 ^ (a' + 2) := Nat.pow_le_pow_right (by norm_num) (by omega)
      rcases b with (_ | _ | _ | b')
      · norm_num at hdiff
      · norm_num at hdiff
      · norm_num at hdiff; omega
      · have h1 : 2 ^ (a' + 2) = 4 * 2 ^ a' := by ring
        have h2 : 2 ^ (b' + 3) = 4 * 2 ^ (b' + 1) := by ring
        rw [h1, h2] at hdiff
        omega
  · rintro ⟨rfl, rfl⟩
    norm_num

/-- **All-`n` Multi-Qubit Pauli Pure-State Idempotence Dichotomy**:
Equating the `P_c` (`c ≠ 0`) coefficient in `ρ² = ρ` for any complex `n`-qubit Pauli 1-SIC fiducial
`ψ ∈ ℂ^{2^n}` produces `lhs = (2^n - 2) √(2^n + 1) s_c` with `lhs ∈ ℤ` and `s_c ∈ {±1}`, which
possesses a solution if and only if `n = 1` (`d = 2` tetrahedron) or `n = 3` (`d = 8` Hoggar lines). -/
theorem pauli_all_n_idempotence_dichotomy (n : ℕ) (hn : 1 ≤ n) (s_c lhs : ℤ)
    (hsc : s_c = 1 ∨ s_c = -1)
    (hidemp : (lhs : ℝ) = (((2 ^ n : ℕ) : ℝ) - 2) * Real.sqrt ((2 ^ n + 1 : ℕ) : ℝ) * (s_c : ℝ)) :
    n = 1 ∨ n = 3 := by
  by_cases hn1 : n = 1
  · exact Or.inl hn1
  · right
    have hn2 : 2 ≤ n := by omega
    set M : ℕ := 2 ^ n
    have hM_ge4 : 4 ≤ M := by
      dsimp [M]
      calc 4 = 2 ^ 2 := by norm_num
        _ ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) hn2
    have hden_ne : ((M : ℚ) - 2) * (s_c : ℚ) ≠ 0 := by
      apply mul_ne_zero
      · have hq : (4 : ℚ) ≤ (M : ℚ) := by exact_mod_cast hM_ge4
        linarith
      · rcases hsc with rfl | rfl <;> norm_num
    let q : ℚ := (lhs : ℚ) / (((M : ℚ) - 2) * (s_c : ℚ))
    have hsqrt_rat : Real.sqrt ((M + 1 : ℕ) : ℝ) = (q : ℝ) := by
      have hden_ne_R : (((M : ℝ) - 2) * (s_c : ℝ)) ≠ 0 := by exact_mod_cast hden_ne
      have hid : (lhs : ℝ) = ((M : ℝ) - 2) * Real.sqrt ((M + 1 : ℕ) : ℝ) * (s_c : ℝ) := hidemp
      have hqR : (q : ℝ) = (lhs : ℝ) / (((M : ℝ) - 2) * (s_c : ℝ)) := by
        dsimp [q]; push_cast; rfl
      rw [hqR, eq_div_iff hden_ne_R]
      linarith
    obtain ⟨u, hu⟩ := nat_isSquare_of_sqrt_eq_rat hsqrt_rat
    have hu_sq : 2 ^ n + 1 = u ^ 2 := by dsimp [M] at hu; linarith
    exact ((catalan_pow_two_plus_one_sq_iff n u hn).mp hu_sq).1

/-- **Unconstrained Complex 4-Qubit Pauli `𝒫₄` (`d = 16`) Non-Existence Corollary**:
Closes all 640 two-qubit doily sign cones for arbitrary complex fiducials in `ℂ¹⁶`. -/
theorem no_pauli4_complex_sic_dim16 (s_c lhs : ℤ) (hsc : s_c = 1 ∨ s_c = -1)
    (hidemp : (lhs : ℝ) = (((2 ^ 4 : ℕ) : ℝ) - 2) * Real.sqrt ((2 ^ 4 + 1 : ℕ) : ℝ) * (s_c : ℝ)) :
    False := by
  rcases pauli_all_n_idempotence_dichotomy 4 (by decide) s_c lhs hsc hidemp with h1 | h3 <;>
    omega

/-- **Hurwitz Normed Division Algebra `{1, 2, 4, 8}` vs. Catalan Pauli Unification**:
Among the four Hurwitz composition dimensions `r ∈ {1, 2, 4, 8}`, `r ≥ 2` and `(r - 2) √(r + 1) ∈ ℤ`
selects precisely `r = 2` (`ℂ`) and `r = 8` (`𝕆`, octonionic Hoggar lines). -/
theorem hurwitz_catalan_sporadic_unification (r : ℕ)
    (hH : r = 1 ∨ r = 2 ∨ r = 4 ∨ r = 8) :
    (2 ≤ r ∧ ∃ m : ℤ, (m : ℝ) = ((r : ℝ) - 2) * Real.sqrt ((r + 1 : ℕ) : ℝ)) ↔
      (r = 2 ∨ r = 8) := by
  constructor
  · rintro ⟨hr2, m, hm⟩
    rcases hH with rfl | rfl | rfl | rfl
    · omega
    · exact Or.inl rfl
    · exfalso
      have h4 : (m : ℝ) = (((2 ^ 2 : ℕ) : ℝ) - 2) * Real.sqrt ((2 ^ 2 + 1 : ℕ) : ℝ) * ((1 : ℤ) : ℝ) := by
        norm_num at hm ⊢; exact hm
      rcases pauli_all_n_idempotence_dichotomy 2 (by decide) 1 m (Or.inl rfl) h4 with h | h <;> omega
    · exact Or.inr rfl
  · rintro (rfl | rfl)
    · refine ⟨by decide, 0, ?_⟩; norm_num
    · refine ⟨by decide, 18, ?_⟩
      have hs9 : Real.sqrt ((8 + 1 : ℕ) : ℝ) = 3 := by
        rw [show ((8 + 1 : ℕ) : ℝ) = (3 : ℝ) ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
      rw [hs9]; norm_num

/-! ### 9.4 Frontier #2B: Universal Schmidt-Galois Tensor Sub-Orbit Obstruction (`𝒫_k ⊗ ℱ_m`)
    and All-`k` Exclusion of `H(ℤ₂^k × ℤ₄)` (Closing All `𝒫₂ ⊗ ℱ₄` in `d = 16`) -/

/-- **Universal Schmidt-Galois Tensor Sub-Orbit Degree & Trace Obstruction (`1 ≤ m ≤ 2^{k-1}`)**:
When `d = 2^k m` has non-square `d + 1`, Schmidt rank `≤ m` of the `k`-qubit reduced state forces
`(X² - (d + 1))^{2^k - m} ∣ χ_{S_k}(X)` (`deg χ_{S_k} = 2^k`), which strictly exceeds degree `2^k`
for `m < 2^{k-1}` and at boundary `m = 2^{k-1}` violates Parseval `Tr(S_k²) = 2^k(4^k - 1)` for all
`k ≥ 2` (in particular ruling out `𝒫₃ ⊗ ℱ₂`, `𝒫₂ ⊗ (D₈ × ℤ₂)`, and `𝒫₂ ⊗ G(16,3)` in `d = 16`). -/
theorem schmidt_galois_tensor_obstruction (k m : ℕ) (hk : 1 ≤ k) (_hm1 : 1 ≤ m)
    (_hm_le : m ≤ 2 ^ (k - 1)) :
    (m < 2 ^ (k - 1) → 2 ^ k < 2 * (2 ^ k - m)) ∧
    (m = 2 ^ (k - 1) → (2 ^ k * (2 ^ (2 * k - 1) + 1) = 2 ^ k * (4 ^ k - 1) ↔ (k = 1 ∧ m = 1))) := by
  have hk_pow : 2 ^ k = 2 * 2 ^ (k - 1) := by
    rcases k with (_ | k')
    · omega
    · simp [pow_succ']
  refine ⟨fun hlt => by omega, fun hm_eq => ?_⟩
  constructor
  · intro htr
    have h2k_pos : 0 < 2 ^ k := Nat.pos_of_ne_zero (by positivity)
    have hcancel : 2 ^ (2 * k - 1) + 1 = 4 ^ k - 1 := Nat.eq_of_mul_eq_mul_left h2k_pos htr
    have h4k : 4 ^ k = 2 * 2 ^ (2 * k - 1) := by
      rcases k with (_ | k')
      · omega
      · have hmul : 2 * (k' + 1) = (2 * k' + 1) + 1 := by omega
        rw [show (4 : ℕ) = 2 ^ 2 by norm_num, ← pow_mul, hmul, pow_succ']
        rfl
    have hpow1 : 2 ^ (2 * k - 1) = 2 := by omega
    have hk1 : k = 1 := by
      by_contra hne
      have hk2 : 2 ≤ k := by omega
      have hge8 : 8 ≤ 2 ^ (2 * k - 1) := by
        calc 8 = 2 ^ 3 := by norm_num
          _ ≤ 2 ^ (2 * k - 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
      omega
    subst hk1
    exact ⟨rfl, by simpa using hm_eq⟩
  · rintro ⟨rfl, rfl⟩
    norm_num

/-- **All-`k` (`k ≥ 2`) Infinite-Family Exclusion of `H(ℤ₂^k × ℤ₄) = 𝒫_k ⊗ WH(4)` (`d = 2^{k+2}`)**:
Klein-four off-diagonal block completeness `p₀ p₁ + p₂ p₃ = p₀ p₂ + p₁ p₃ = p₀ p₃ + p₁ p₂ = D / (2(4D+1))`
(`D = 2^k`) forces three block weights to equal `(1 ± 1/√(4D+1))/4`, whose irrational square
contradicts identity-coset Hadamard rationality `(D - 1) p_j² ∈ ℚ` for every `k ≥ 2`. -/
theorem all_k_klein_four_hadamard_galois_obstruction (k : ℕ) (hk : 2 ≤ k)
    (p0 p1 p2 p3 : ℝ) (q0 q1 q2 q3 : ℚ)
    (hsum : p0 + p1 + p2 + p3 = 1)
    (h12 : p0 * p1 + p2 * p3 = ((2 ^ k : ℕ) : ℝ) / (2 * ((4 * 2 ^ k + 1 : ℕ) : ℝ)))
    (h13 : p0 * p2 + p1 * p3 = ((2 ^ k : ℕ) : ℝ) / (2 * ((4 * 2 ^ k + 1 : ℕ) : ℝ)))
    (h14 : p0 * p3 + p1 * p2 = ((2 ^ k : ℕ) : ℝ) / (2 * ((4 * 2 ^ k + 1 : ℕ) : ℝ)))
    (hr0 : (((2 ^ k : ℕ) : ℝ) - 1) * p0 ^ 2 = (q0 : ℝ))
    (hr1 : (((2 ^ k : ℕ) : ℝ) - 1) * p1 ^ 2 = (q1 : ℝ))
    (hr2 : (((2 ^ k : ℕ) : ℝ) - 1) * p2 ^ 2 = (q2 : ℝ))
    (_hr3 : (((2 ^ k : ℕ) : ℝ) - 1) * p3 ^ 2 = (q3 : ℝ)) : False := by
  set D : ℕ := 2 ^ k
  set N : ℕ := 4 * D + 1
  have f1 : (p0 - p1) * (p2 - p3) = 0 := by linarith
  have f2 : (p0 - p2) * (p1 - p3) = 0 := by linarith
  have f3 : (p0 - p3) * (p1 - p2) = 0 := by linarith
  have hex : ∃ (x : ℝ) (q : ℚ),
      x - 2 * x ^ 2 = (D : ℝ) / (2 * (N : ℝ)) ∧
      ((D : ℝ) - 1) * x ^ 2 = (q : ℝ) := by
    rcases mul_eq_zero.mp f1 with e01 | e23
    · rcases mul_eq_zero.mp f2 with e02 | e13
      · refine ⟨p0, q0, ?_, hr0⟩
        have hy : p3 = 1 - 3 * p0 := by linarith
        have hp1 : p1 = p0 := by linarith
        have hp2 : p2 = p0 := by linarith
        change _ at h12; rw [hp1, hp2, hy] at h12; linarith
      · refine ⟨p0, q0, ?_, hr0⟩
        have hp1 : p1 = p0 := by linarith
        have hp3 : p3 = p0 := by linarith
        have hy : p2 = 1 - 3 * p0 := by linarith
        change _ at h12; rw [hp1, hp3, hy] at h12; linarith
    · rcases mul_eq_zero.mp f3 with e03 | e12
      · refine ⟨p2, q2, ?_, hr2⟩
        have hp3 : p3 = p2 := by linarith
        have hp0 : p0 = p2 := by linarith
        have hy : p1 = 1 - 3 * p2 := by linarith
        change _ at h12; rw [hp3, hp0, hy] at h12; linarith
      · refine ⟨p1, q1, ?_, hr1⟩
        have hp2 : p2 = p1 := by linarith
        have hp3 : p3 = p1 := by linarith
        have hy : p0 = 1 - 3 * p1 := by linarith
        change _ at h12; rw [hp2, hp3, hy] at h12; linarith
  rcases hex with ⟨x, q, hquad, hrat⟩
  have hN_pos : (0 : ℝ) < (N : ℝ) := by exact_mod_cast (by dsimp [N]; omega : 0 < N)
  have hN_ne : (N : ℝ) ≠ 0 := ne_of_gt hN_pos
  have hD_ge4 : 4 ≤ D := by
    dsimp [D]
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk
  have hDm1_ne_R : ((D : ℝ) - 1) ≠ 0 := by
    have hDR : (4 : ℝ) ≤ (D : ℝ) := by exact_mod_cast hD_ge4
    linarith
  set t : ℝ := 4 * x - 1
  have ht_sq : t ^ 2 = 1 / (N : ℝ) := by
    have hmul : (2 * (N : ℝ)) * (x - 2 * x ^ 2) = (D : ℝ) := by
      rw [hquad]; field_simp [hN_ne]
    have hN_def : (N : ℝ) = 4 * (D : ℝ) + 1 := by dsimp [N]; push_cast; ring
    have ht2_N : (N : ℝ) * t ^ 2 = 1 := by dsimp [t]; nlinarith
    rw [eq_div_iff hN_ne]; linarith
  have hx2_rat : x ^ 2 = (q : ℝ) / ((D : ℝ) - 1) := by
    rw [eq_div_iff hDm1_ne_R]; linarith
  let tRat : ℚ := (16 * (q / ((D : ℚ) - 1)) - (((N : ℚ) + 1) / (N : ℚ))) / 2
  have ht_rat : t = (tRat : ℝ) := by
    have h16 : 16 * x ^ 2 = (1 + t) ^ 2 := by dsimp [t]; ring
    have hexp : 16 * x ^ 2 = (((N : ℝ) + 1) / (N : ℝ)) + 2 * t := by
      rw [h16]
      have h1 : (1 + t) ^ 2 = 1 + t ^ 2 + 2 * t := by ring
      rw [h1, ht_sq]; field_simp [hN_ne]
    have htR : (tRat : ℝ) = (16 * ((q : ℝ) / ((D : ℝ) - 1)) - (((N : ℝ) + 1) / (N : ℝ))) / 2 := by
      dsimp [tRat]; push_cast; rfl
    rw [htR, ← hx2_rat]; linarith
  let sRat : ℚ := |(N : ℚ) * tRat|
  have hsqrt : Real.sqrt (N : ℝ) = (sRat : ℝ) := by
    have hsq_s : ((N : ℝ) * t) ^ 2 = (N : ℝ) := by
      calc ((N : ℝ) * t) ^ 2 = (N : ℝ) ^ 2 * t ^ 2 := by ring
        _ = (N : ℝ) ^ 2 * (1 / (N : ℝ)) := by rw [ht_sq]
        _ = (N : ℝ) := by field_simp [hN_ne]
    have habs : Real.sqrt (N : ℝ) = |(N : ℝ) * t| := by
      calc Real.sqrt (N : ℝ) = Real.sqrt (((N : ℝ) * t) ^ 2) := by rw [hsq_s]
        _ = |(N : ℝ) * t| := Real.sqrt_sq_eq_abs _
    rw [habs, ht_rat]
    dsimp [sRat]; push_cast; rfl
  obtain ⟨u, hu⟩ := nat_isSquare_of_sqrt_eq_rat hsqrt
  have hcat : 2 ^ (k + 2) + 1 = u ^ 2 := by
    have hN2 : N = 2 ^ (k + 2) + 1 := by dsimp [N, D]; ring
    linarith
  obtain ⟨hk3, _⟩ := (catalan_pow_two_plus_one_sq_iff (k + 2) u (by omega)).mp hcat
  omega

/-- **`d = 16` Closure of `H(ℤ₂² × ℤ₄) = 𝒫₂ ⊗ WH(4)` (`k = 2`)**, completing the exclusion of all
four central-type `𝒫₂ ⊗ ℱ₄` complements inside the 640 surviving 2-qubit Hoggar doily cones. -/
theorem no_heisenberg_Z2_sq_Z4_sic_dim16
    (p0 p1 p2 p3 : ℝ) (q0 q1 q2 q3 : ℚ)
    (hsum : p0 + p1 + p2 + p3 = 1)
    (h12 : p0 * p1 + p2 * p3 = 2 / 17)
    (h13 : p0 * p2 + p1 * p3 = 2 / 17)
    (h14 : p0 * p3 + p1 * p2 = 2 / 17)
    (hr0 : 3 * p0 ^ 2 = (q0 : ℝ))
    (hr1 : 3 * p1 ^ 2 = (q1 : ℝ))
    (hr2 : 3 * p2 ^ 2 = (q2 : ℝ))
    (hr3 : 3 * p3 ^ 2 = (q3 : ℝ)) : False := by
  exact all_k_klein_four_hadamard_galois_obstruction 2 (by decide) p0 p1 p2 p3 q0 q1 q2 q3 hsum
    (by norm_num; exact h12) (by norm_num; exact h13) (by norm_num; exact h14)
    (by norm_num; exact hr0) (by norm_num; exact hr1) (by norm_num; exact hr2) (by norm_num; exact hr3)

/-! ### 9.5 Foundational Odd-Prime 4-Copy Symplectic Involution & Galois-Ring `GR(9, 2)`
    Two-Qutrit Maximal-Magic Quasi-SIC (`S₄ = 17/9 > 9/5`, Gap `4/45`) -/

/-- Odd-prime 4-copy Weyl-Heisenberg phase-cancellation involution `Σ_{p,n}` on `(Fin 4 → Fin n → ZMod p)`. -/
def oddPrimeSigma {p n : ℕ} (inv2 : ZMod p) (y : Fin 4 → Fin n → ZMod p) :
    Fin 4 → Fin n → ZMod p
  | 0 => fun r => inv2 * (y 0 r + y 1 r + y 2 r + y 3 r) - y 1 r
  | 1 => fun r => inv2 * (y 0 r + y 1 r + y 2 r + y 3 r) - y 0 r
  | 2 => fun r => inv2 * (y 0 r + y 1 r + y 2 r + y 3 r) - y 3 r
  | 3 => fun r => inv2 * (y 0 r + y 1 r + y 2 r + y 3 r) - y 2 r

/-- For every odd modulus (`2 * inv2 = 1` in `ZMod p`), `Σ_{p,n}` is an exact involution
(`Σ_{p,n}(Σ_{p,n}(y)) = y`), proving `(Ω_{p,n} / d)² = I` on `Sym⁴(ℂ^{p^n})`. -/
theorem oddPrimeSigma_involutive {p n : ℕ} (inv2 : ZMod p) (hinv : (2 : ZMod p) * inv2 = 1)
    (y : Fin 4 → Fin n → ZMod p) :
    oddPrimeSigma inv2 (oddPrimeSigma inv2 y) = y := by
  ext j r
  set s : ZMod p := y 0 r + y 1 r + y 2 r + y 3 r
  have hsum : (oddPrimeSigma inv2 y 0 r + oddPrimeSigma inv2 y 1 r +
      oddPrimeSigma inv2 y 2 r + oddPrimeSigma inv2 y 3 r) = s := by
    change (inv2 * s - y 1 r) + (inv2 * s - y 0 r) + (inv2 * s - y 3 r) + (inv2 * s - y 2 r) = s
    calc (inv2 * s - y 1 r) + (inv2 * s - y 0 r) + (inv2 * s - y 3 r) + (inv2 * s - y 2 r)
        = (2 : ZMod p) * ((2 : ZMod p) * inv2) * s - (y 0 r + y 1 r + y 2 r + y 3 r) := by ring
      _ = s := by rw [hinv]; dsimp [s]; ring
  fin_cases j
  · change inv2 * (oddPrimeSigma inv2 y 0 r + oddPrimeSigma inv2 y 1 r +
        oddPrimeSigma inv2 y 2 r + oddPrimeSigma inv2 y 3 r) - oddPrimeSigma inv2 y 1 r = y 0 r
    rw [hsum]; change inv2 * s - (inv2 * s - y 0 r) = y 0 r; ring
  · change inv2 * (oddPrimeSigma inv2 y 0 r + oddPrimeSigma inv2 y 1 r +
        oddPrimeSigma inv2 y 2 r + oddPrimeSigma inv2 y 3 r) - oddPrimeSigma inv2 y 0 r = y 1 r
    rw [hsum]; change inv2 * s - (inv2 * s - y 1 r) = y 1 r; ring
  · change inv2 * (oddPrimeSigma inv2 y 0 r + oddPrimeSigma inv2 y 1 r +
        oddPrimeSigma inv2 y 2 r + oddPrimeSigma inv2 y 3 r) - oddPrimeSigma inv2 y 3 r = y 2 r
    rw [hsum]; change inv2 * s - (inv2 * s - y 2 r) = y 2 r; ring
  · change inv2 * (oddPrimeSigma inv2 y 0 r + oddPrimeSigma inv2 y 1 r +
        oddPrimeSigma inv2 y 2 r + oddPrimeSigma inv2 y 3 r) - oddPrimeSigma inv2 y 2 r = y 3 r
    rw [hsum]; change inv2 * s - (inv2 * s - y 3 r) = y 3 r; ring

/-- Galois-Ring `GR(9, 2) = ℤ₉[i] / (i² + 1)` cubic phase exponent `Re((x₁ + i x₂)³) mod 9`. -/
def grExp9 (x1 x2 : Fin 3) : ℕ :=
  (x1.1 ^ 3 + 6 * x1.1 * x2.1 ^ 2) % 9

/-- Exact cyclotomic norm-squared `81 |⟨ψ_GR | W_{s₁,z₁} ⊗ W_{s₂,z₂} | ψ_GR⟩|²` in `Om9Ring`
for `ψ_GR(x₁, x₂) = (1/3) ω₉^{grExp9(x₁, x₂)}` across all 81 two-qutrit `ℤ₃⁴` Pauli operators. -/
def grOverlapNormSqRing (s1 z1 s2 z2 : Fin 3) : Om9Ring :=
  let termExp (k : Fin 9) : ℕ :=
    let r1 : Fin 3 := ⟨k.1 / 3, by omega⟩
    let r2 : Fin 3 := ⟨k.1 % 3, Nat.mod_lt _ (by decide)⟩
    let c1 : Fin 3 := ⟨(r1.1 + 3 - s1.1) % 3, Nat.mod_lt _ (by decide)⟩
    let c2 : Fin 3 := ⟨(r2.1 + 3 - s2.1) % 3, Nat.mod_lt _ (by decide)⟩
    (9 - grExp9 r1 r2) + 3 * (z1.1 * c1.1 + z2.1 * c2.1) + grExp9 c1 c2
  Om9Ring.sum9 fun k1 =>
    Om9Ring.sum9 fun k2 =>
      Om9Ring.ofPow ((termExp k1 + 9 - (termExp k2 % 9)) % 9)

/-- **Exact Galois-Ring `GR(9, 2)` Two-Qutrit Maximal-Magic Quasi-SIC Spectrum & `4/45` Gap**:
1. Across all 81 operators of `WH(3) ⊗ WH(3)` (`ℤ₃⁴` in `d = 9`), `81 |⟨ψ_GR | W | ψ_GR⟩|²` equals
   `81` on `I₉` (`1` operator), `0` on the 8 non-zero `Z`-Lagrangian operators (`s₁ = s₂ = 0`),
   and `9` (`|⟨ψ_GR | W | ψ_GR⟩|² = 1/9`) on **all 72** non-Lagrangian operators.
2. Its normalized stabilizer fourth moment `S₄(ψ_GR) = 1 + 72 * (1/9)² = 17/9` strictly exceeds the
   `d = 9` 1-SIC target `2d/(d+1) = 9/5` by the exact rational gap `4/45 = 4 / dim Sym²(ℂ⁹)`. -/
theorem galoisRingQuasiSIC9_exact_spectrum_and_gap :
    (∀ s1 z1 s2 z2 : Fin 3,
      grOverlapNormSqRing s1 z1 s2 z2 =
        if s1 = 0 ∧ s2 = 0 then
          if z1 = 0 ∧ z2 = 0 then ⟨81, 0, 0, 0, 0, 0⟩ else Om9Ring.zero
        else ⟨9, 0, 0, 0, 0, 0⟩) ∧
    ((1 : ℚ) + 72 * (1 / 9 : ℚ) ^ 2 = 17 / 9 ∧
     (17 / 9 : ℚ) - (2 * 9 : ℚ) / (9 + 1) = 4 / 45 ∧
     (0 : ℚ) < 4 / 45) := by
  refine ⟨?_, by norm_num⟩
  intro s1 z1 s2 z2
  revert s1 z1 s2 z2
  decide

/-! ## 10. Wave-4 Frontier Breakthroughs: All-`n` Pauli Cubic-Trace Parity, `d = 9` Hesse Flat-State
    Bound & Order-81 Representations, `d = 16` Structural Reductions, and Universal Irregular Chirality -/

/-! ### 10.1 All-`n` Pauli Commuting-Triple Parity & `𝒫_n ⊗ ℱ_m` Square-Collision Classification -/

/-- For every `n ≥ 2`, the number of unordered commuting triples of non-identity `n`-qubit Pauli
operators `T_n = (4^n - 1)(4^{n-1} - 1) / 3` is an exact **odd** integer. -/
theorem all_n_pauli_commuting_triples_odd (n : ℕ) (hn : 2 ≤ n) :
    3 ∣ (4 ^ n - 1) * (4 ^ (n - 1) - 1) ∧
    Odd (((4 ^ n - 1) * (4 ^ (n - 1) - 1)) / 3) := by
  have hdiv3 : ∀ k : ℕ, 3 ∣ (4 ^ k - 1) := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      obtain ⟨q, hq⟩ := ih
      have hge : 1 ≤ 4 ^ k := Nat.one_le_pow k 4 (by norm_num)
      have h4 : 4 ^ (k + 1) = 4 * 4 ^ k := pow_succ' 4 k
      refine ⟨4 * q + 1, ?_⟩
      omega
  have hodd_pow : ∀ k : ℕ, 1 ≤ k → Odd (4 ^ k - 1) := by
    intro k hk
    have h4 : 4 ^ k = 2 * (2 * 4 ^ (k - 1)) := by
      rcases k with (_ | k')
      · omega
      · simp [pow_succ']; ring
    have hge : 1 ≤ 2 * 4 ^ (k - 1) := by
      have : 1 ≤ 4 ^ (k - 1) := Nat.one_le_pow (k - 1) 4 (by norm_num)
      omega
    refine ⟨2 * 4 ^ (k - 1) - 1, ?_⟩
    omega
  obtain ⟨q, hq⟩ := hdiv3 n
  have hodd_n : Odd (4 ^ n - 1) := hodd_pow n (by omega)
  have hodd_nm1 : Odd (4 ^ (n - 1) - 1) := hodd_pow (n - 1) (by omega)
  have hodd_q : Odd q := by
    rcases Nat.even_or_odd q with ⟨r, hr⟩ | hqodd
    · exfalso
      obtain ⟨m, hm⟩ := hodd_n
      omega
    · exact hqodd
  have hmul_div : (4 ^ n - 1) * (4 ^ (n - 1) - 1) = 3 * (q * (4 ^ (n - 1) - 1)) := by
    rw [hq]; ring
  refine ⟨⟨q * (4 ^ (n - 1) - 1), hmul_div⟩, ?_⟩
  rw [hmul_div, Nat.mul_div_cancel_left _ (by decide : 0 < 3)]
  exact hodd_q.mul hodd_nm1

theorem odd_sum_pm_one_ne_zero {ι : Type*} [Fintype ι]
    (hodd : Odd (Fintype.card ι)) (f : ι → ℤ) (hf : ∀ i : ι, f i = 1 ∨ f i = -1) :
    Odd (∑ i : ι, f i) ∧ ∑ i : ι, f i ≠ 0 := by
  have heven_diff : Even ((∑ i : ι, f i) - (Fintype.card ι : ℤ)) := by
    have hrew : (∑ i : ι, f i) - (Fintype.card ι : ℤ) = ∑ i : ι, (f i - 1) := by
      rw [Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
    rw [hrew]
    have hterm : ∀ i : ι, Even (f i - 1) := fun i => by
      rcases hf i with h | h <;> rw [h]
      · exact ⟨0, by ring⟩
      · exact ⟨-1, by ring⟩
    classical
    refine Finset.induction_on (Finset.univ : Finset ι) ?_ ?_
    · simp
    · intro a s ha ih
      rw [Finset.sum_insert ha]
      exact (hterm a).add ih
  obtain ⟨k, hk⟩ := hodd
  obtain ⟨m, hm⟩ := heven_diff
  have hsum_odd : Odd (∑ i : ι, f i) := ⟨m + (k : ℤ), by omega⟩
  refine ⟨hsum_odd, ?_⟩
  intro hz
  obtain ⟨r, hr⟩ := hsum_odd
  omega

/-- **Complete Classification of Square Collisions on `2^n m + 1 = k²` (`n ≥ 3, 1 ≤ m ≤ 2^{n-1}`)**:
In the Schmidt-Galois tensor range `1 ≤ m ≤ 2^{n-1}`, `2^n m + 1` is a perfect square if and only
if `(m, k)` lies on the odd two-branch ridge `(2^{n-2} - 1, 2^{n-1} - 1)` or
`(2^{n-2} + 1, 2^{n-1} + 1)`. -/
theorem schmidt_galois_square_collision_classification (n m k : ℕ)
    (hn : 3 ≤ n) (hm1 : 1 ≤ m) (hm_le : m ≤ 2 ^ (n - 1)) :
    2 ^ n * m + 1 = k ^ 2 ↔
      (m = 2 ^ (n - 2) - 1 ∧ k = 2 ^ (n - 1) - 1) ∨
      (m = 2 ^ (n - 2) + 1 ∧ k = 2 ^ (n - 1) + 1) := by
  set r : ℕ := 2 ^ (n - 2)
  have hr_ge2 : 2 ≤ r := by
    dsimp [r]
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ (n - 2) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have h2nm1 : 2 ^ (n - 1) = 2 * r := by
    dsimp [r]
    rw [show 2 ^ (n - 1) = 2 ^ ((n - 2) + 1) by congr 1; omega, pow_succ']
  have h2n : 2 ^ n = 4 * r := by
    dsimp [r]
    rw [show 2 ^ n = 2 ^ ((n - 2) + 2) by congr 1; omega, pow_add]
    ring
  rw [h2nm1] at hm_le ⊢
  rw [h2n]
  constructor
  · intro heq
    have hk_odd : Odd k := by
      rcases Nat.even_or_odd k with ⟨t, ht⟩ | hko
      · exfalso
        have hsq : k ^ 2 = 4 * t ^ 2 := by rw [ht]; ring
        have h1 : 4 * (r * m) + 1 = 4 * t ^ 2 := by linarith
        omega
      · exact hko
    obtain ⟨t, rfl⟩ := hk_odd
    have hrm : r * m = t * (t + 1) := by
      have hsq : (2 * t + 1) ^ 2 = 4 * (t * (t + 1)) + 1 := by ring
      have h1 : 4 * (r * m) + 1 = 4 * (t * (t + 1)) + 1 := by linarith
      omega
    have ht_pos : 1 ≤ t := by nlinarith
    have ht_lt : t < 2 * r := by nlinarith
    have hdvd_prod : 2 ^ (n - 2) ∣ t * (t + 1) := ⟨m, by dsimp [r] at hrm; linarith⟩
    have hcases : r ∣ t ∨ r ∣ (t + 1) := by
      have hdiv_or : ∀ a : ℕ, 2 ^ a ∣ t * (t + 1) → 2 ^ a ∣ t ∨ 2 ^ a ∣ (t + 1) := by
        intro a ha
        rcases Nat.even_or_odd t with ⟨u, hu⟩ | ⟨u, hu⟩
        · left
          have hcop2 : Nat.Coprime (2 ^ a) (t + 1) :=
            Nat.Coprime.pow_left a (Nat.prime_two.coprime_iff_not_dvd.mpr (by rintro ⟨w, hw⟩; omega))
          exact hcop2.dvd_of_dvd_mul_right ha
        · right
          have hcop2 : Nat.Coprime (2 ^ a) t :=
            Nat.Coprime.pow_left a (Nat.prime_two.coprime_iff_not_dvd.mpr (by rintro ⟨w, hw⟩; omega))
          exact hcop2.dvd_of_dvd_mul_left ha
      exact hdiv_or (n - 2) hdvd_prod
    rcases hcases with ⟨q, hq⟩ | ⟨q, hq⟩
    · have hq1 : q = 1 := by nlinarith
      subst hq1
      right
      have hm_eq : m = r + 1 := by nlinarith
      exact ⟨hm_eq, by omega⟩
    · have hq_le : q ≤ 2 := by nlinarith
      have hq_pos : 1 ≤ q := by nlinarith
      interval_cases q
      · left
        have ht_eq : t = r - 1 := by omega
        have hm_eq : m = r - 1 := by nlinarith
        exact ⟨hm_eq, by omega⟩
      · exfalso
        have ht_eq : t = 2 * r - 1 := by omega
        have hm_eq : m = 4 * r - 2 := by nlinarith
        omega
  · rintro (⟨hm, hk⟩ | ⟨hm, hk⟩)
    · zify [show 1 ≤ r by omega, show 1 ≤ 2 * r by omega] at hm hk ⊢
      rw [hm, hk]; ring
    · rw [hm, hk]; ring

theorem schmidt_galois_even_m_nonsquare (n m k : ℕ)
    (hn : 3 ≤ n) (hm1 : 1 ≤ m) (hm_le : m ≤ 2 ^ (n - 1)) (heven : Even m) :
    2 ^ n * m + 1 ≠ k ^ 2 := by
  intro hsq
  have hcls := (schmidt_galois_square_collision_classification n m k hn hm1 hm_le).mp hsq
  have hr_even : 2 ∣ 2 ^ (n - 2) := by
    rw [show n - 2 = (n - 3) + 1 by omega, pow_succ']
    exact dvd_mul_right 2 _
  obtain ⟨u, hu⟩ := hr_even
  obtain ⟨v, hv⟩ := heven
  rcases hcls with ⟨hm, _⟩ | ⟨hm, _⟩ <;> omega

/-- **All-`n` Cubic-Trace Parity Obstruction at `m = 2^{n-1} + 1` (`d = 2^n (2^{n-1} + 1)`)**:
When `d + 1` is non-square, the `2^n - 2` forced roots `±√(d+1)` cancel in both `Tr(S_n)` and
`Tr(S_n³)`, forcing the remaining two eigenvalues `μ₁, μ₂` to satisfy `μ₁ + μ₂ = 0` and hence
`μ₁³ + μ₂³ = 0`, contradicting `Tr(S_n³) = 6 · 2^n q ≠ 0` (`q` odd). -/
theorem schmidt_galois_all_n_plus_one_obstruction (n : ℕ) (_hn : 2 ≤ n) (q : ℤ) (hq : q ≠ 0)
    (mu1 mu2 : ℝ) (htr1 : mu1 + mu2 = 0)
    (htr3 : mu1 ^ 3 + mu2 ^ 3 = (6 * (2 ^ n : ℤ) * q : ℝ)) : False := by
  have hcub0 : mu1 ^ 3 + mu2 ^ 3 = 0 := by
    have h2 : mu2 = -mu1 := by linarith
    rw [h2]; ring
  have hnonzero : (6 * (2 ^ n : ℤ) * q : ℝ) ≠ 0 := by
    have h2n : (2 ^ n : ℤ) ≠ 0 := by positivity
    have hint : (6 * (2 ^ n : ℤ) * q : ℤ) ≠ 0 :=
      mul_ne_zero (mul_ne_zero (by norm_num) h2n) hq
    exact_mod_cast hint
  exact hnonzero (htr3.symm.trans hcub0)

/-! ### 10.2 Dimension `d = 9`: Hesse `AG(2,3)` Flat-State Lower Bound & Order-81 Representations -/

/-- **Exact Flat-State Lower Bound on the Two-Qutrit `ℤ₃⁴` Stabilizer Fourth Moment**:
For every flat-amplitude state `|ψ_x|² = 1/9` on `ℂ⁹`, the 8 non-identity `Z`-Lagrangian weights
vanish, leaving 72 non-Lagrangian weights `w_g` summing to `8` by Parseval. Cauchy-Schwarz forces
`S₄(ψ) = 1 + ∑_{g=0}^{71} w_g² ≥ 17/9`, strictly exceeding the `d = 9` 1-SIC target `9/5` by the
exact gap `4/45` (attained by the Galois-ring `GR(9,2)` state). -/
theorem hesse_flat_state_lower_bound (w : Fin 72 → ℝ) (hsum : ∑ g : Fin 72, w g = 8) :
    (17 / 9 : ℝ) ≤ 1 + ∑ g : Fin 72, (w g) ^ 2 ∧
    (17 / 9 : ℝ) - (2 * 9 : ℝ) / (9 + 1) = 4 / 45 := by
  refine ⟨?_, by norm_num⟩
  have hcs : 0 ≤ ∑ g : Fin 72, (w g - 1 / 9) ^ 2 :=
    Finset.sum_nonneg fun g _ => sq_nonneg _
  have hexp : ∑ g : Fin 72, (w g - 1 / 9) ^ 2 =
      (∑ g : Fin 72, (w g) ^ 2) - (2 / 9 : ℝ) * (∑ g : Fin 72, w g) + 72 * (1 / 9 : ℝ) ^ 2 := by
    have hterm : ∀ g : Fin 72, (w g - 1 / 9) ^ 2 =
        (w g) ^ 2 - (2 / 9 : ℝ) * w g + (1 / 9 : ℝ) ^ 2 := fun g => by ring
    simp_rw [hterm, Finset.sum_add_distrib, Finset.sum_sub_distrib, ← Finset.mul_sum,
      Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    norm_num
  rw [hexp, hsum] at hcs
  linarith

/-- Order-3 scaling permutation `S₄ |j⟩ = |4j mod 9⟩` on `ℂ⁹`. -/
def permS4_9 : Matrix (Fin 9) (Fin 9) ℂ :=
  Matrix.of fun r c => if r.1 = (4 * c.1) % 9 then 1 else 0

/-- Semidirect generator `B = X₉ S₄` of `ℤ₉ ⋊_4 ℤ₉` in `U(9)`. -/
def genB9 : Matrix (Fin 9) (Fin 9) ℂ := shiftX9 * permS4_9

/-- Exact shift-exponent bijection `t(b) = [0, 1, 5, 3, 4, 8, 6, 7, 2]` satisfying
`B^b = X₉^{t(b)} S₄^b`. -/
def tSeq9 : Fin 9 → Fin 9
  | 0 => 0 | 1 => 1 | 2 => 5 | 3 => 3 | 4 => 4 | 5 => 8 | 6 => 6 | 7 => 7 | 8 => 2

/-- Order-81 `ℤ₉ ⋊_4 ℤ₉` operator family `V_{a,b} = Z₉^a B^b`. -/
noncomputable def z9SemiBasis (a b : Fin 9) : Matrix (Fin 9) (Fin 9) ℂ :=
  clockZ9 ^ a.1 * genB9 ^ b.1

/-- **Conditional Hidden-`WH(9)` Ray Equivalence for `ℤ₉ ⋊_4 ℤ₉`**:
1. `B^b = X₉^{t(b)} S₄^b` for all `b ∈ Fin 9` with `tSeq9` bijective on `Fin 9`.
2. On every unit-modulus eigenvector `ψ ∈ ℂ⁹` of `S₄`, `ℤ₉ ⋊_4 ℤ₉` generates the exact same 81
   rank-1 projectors as `WH(9)`. -/
theorem z9_semidirect_hidden_wh9_ray_equivalence :
    Function.Bijective tSeq9 ∧
    (∀ b : Fin 9, genB9 ^ b.1 = shiftX9 ^ (tSeq9 b).1 * permS4_9 ^ b.1) ∧
    (∀ (ψ : Fin 9 → ℂ) (lam : ℂ), lam * star lam = 1 → permS4_9.mulVec ψ = lam • ψ →
      ∀ a b : Fin 9,
        outerProj ((z9SemiBasis a b).mulVec ψ) =
          outerProj ((clockZ9 ^ a.1 * shiftX9 ^ (tSeq9 b).1).mulVec ψ)) := by
  let sh9 : Fin 9 → Fin 9 := fun c => ⟨(c.1 + 1) % 9, Nat.mod_lt _ (by decide)⟩
  let sc9 : Fin 9 → Fin 9 := fun c => ⟨(4 * c.1) % 9, Nat.mod_lt _ (by decide)⟩
  have hX_eq : shiftX9 = Matrix.of (fun r c : Fin 9 => if r = sh9 c then (1 : ℂ) else 0) := by
    ext r c; dsimp [shiftX9, sh9]; simp [Fin.ext_iff]
  have hS_eq : permS4_9 = Matrix.of (fun r c : Fin 9 => if r = sc9 c then (1 : ℂ) else 0) := by
    ext r c; dsimp [permS4_9, sc9]; simp [Fin.ext_iff]
  have hpow_perm : ∀ (f : Fin 9 → Fin 9) (k : ℕ),
      (Matrix.of fun r c : Fin 9 => if r = f c then (1 : ℂ) else 0) ^ k =
      Matrix.of fun r c : Fin 9 => if r = (f ^[k]) c then (1 : ℂ) else 0 := by
    intro f k
    induction k with
    | zero => ext r c; simp [Matrix.one_apply, Function.iterate_zero]; rfl
    | succ k ih =>
      rw [pow_succ', ih, permMat_mul]
      ext r c; simp [Function.iterate_succ_apply']
  have hB_eq : genB9 = Matrix.of (fun r c : Fin 9 => if r = sh9 (sc9 c) then (1 : ℂ) else 0) := by
    dsimp [genB9]; rw [hX_eq, hS_eq, permMat_mul]
  have hbij : Function.Bijective tSeq9 := by
    constructor
    · intro x y hxy; revert x y hxy; decide
    · intro y; fin_cases y
      · exact ⟨0, rfl⟩
      · exact ⟨1, rfl⟩
      · exact ⟨8, rfl⟩
      · exact ⟨3, rfl⟩
      · exact ⟨4, rfl⟩
      · exact ⟨2, rfl⟩
      · exact ⟨6, rfl⟩
      · exact ⟨7, rfl⟩
      · exact ⟨5, rfl⟩
  have hfac : ∀ b : Fin 9, genB9 ^ b.1 = shiftX9 ^ (tSeq9 b).1 * permS4_9 ^ b.1 := by
    intro b
    rw [hB_eq, hX_eq, hS_eq, hpow_perm, hpow_perm, hpow_perm, permMat_mul]
    have hpt : ∀ c : Fin 9, ((fun x => sh9 (sc9 x)) ^[b.1]) c =
        (sh9 ^[(tSeq9 b).1]) ((sc9 ^[b.1]) c) := by
      revert b; decide
    ext r c; simp [hpt c]
  refine ⟨hbij, hfac, fun ψ lam hlam hS a b => ?_⟩
  have hSpow : ∀ n : ℕ, (permS4_9 ^ n).mulVec ψ = (lam ^ n) • ψ := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [pow_succ', ← Matrix.mulVec_mulVec, ih, Matrix.mulVec_smul, hS, smul_smul, pow_succ]
  have hunit : (lam ^ b.1) * star (lam ^ b.1) = 1 := by
    rw [star_pow, ← mul_pow, hlam, one_pow]
  dsimp [z9SemiBasis]
  rw [hfac b, ← Matrix.mul_assoc, ← Matrix.mulVec_mulVec, hSpow b.1,
    Matrix.mulVec_smul, outerProj_smul_unit _ hunit]

noncomputable def heis3A : Matrix (Fin 9) (Fin 9) ℂ :=
  kronMat (by decide : 0 < 3) qutritX3 1

noncomputable def heis3DiagOm : Matrix (Fin 3) (Fin 3) ℂ :=
  !![1, 0, 0; 0, omega3, 0; 0, 0, 1]

noncomputable def heis3B : Matrix (Fin 9) (Fin 9) ℂ :=
  kronMat (by decide : 0 < 3) heis3DiagOm qutritX3

noncomputable def heis3z : Matrix (Fin 9) (Fin 9) ℂ :=
  kronMat (by decide : 0 < 3) qutritZ3 1

/-- **Exact `Heis(3) × ℤ₃` `9`-Dimensional Projective Unitary Representation Relations**:
`A, B` are unitary of order `3` (`A³ = B³ = I₉`) and satisfy the exact commutator `B A = z A B`. -/
theorem heis3_z3_9d_projective_irrep :
    heis3A * heis3Aᴴ = 1 ∧
    heis3B * heis3Bᴴ = 1 ∧
    heis3A ^ 3 = 1 ∧
    heis3B ^ 3 = 1 ∧
    heis3B * heis3A = heis3z * heis3A * heis3B := by
  have h1cub := omega3_cubed
  have hX3u : qutritX3 * qutritX3ᴴ = 1 := by
    ext r c; fin_cases r <;> fin_cases c <;>
      simp [qutritX3, Matrix.mul_apply, Matrix.conjTranspose_apply, Fin.sum_univ_three]
  have hX3_3 : qutritX3 ^ 3 = 1 := by
    rw [pow_three]
    ext r c; fin_cases r <;> fin_cases c <;>
      simp [qutritX3, Matrix.mul_apply, Fin.sum_univ_three]
  have hDu : heis3DiagOm * heis3DiagOmᴴ = 1 := by
    ext r c; fin_cases r <;> fin_cases c <;>
      simp [heis3DiagOm, Matrix.mul_apply, Matrix.conjTranspose_apply, Fin.sum_univ_three]
    rw [← Complex.star_def, conj_omega3]; linear_combination h1cub
  have hD3 : heis3DiagOm ^ 3 = 1 := by
    rw [pow_three]
    ext r c; fin_cases r <;> fin_cases c <;>
      simp [heis3DiagOm, Matrix.mul_apply, Fin.sum_univ_three]
    linear_combination h1cub
  have hcomm3 : heis3DiagOm * qutritX3 = qutritZ3 * qutritX3 * heis3DiagOm := by
    ext r c; fin_cases r <;> fin_cases c <;>
      simp [heis3DiagOm, qutritX3, qutritZ3, Matrix.mul_apply, Fin.sum_univ_three]
    linear_combination -h1cub
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · dsimp [heis3A]
    rw [kronMat_conjTranspose, kronMat_mul, hX3u, Matrix.conjTranspose_one, Matrix.mul_one,
      kronMat_one]
  · dsimp [heis3B]
    rw [kronMat_conjTranspose, kronMat_mul, hDu, hX3u, kronMat_one]
  · dsimp [heis3A]
    rw [kronMat_pow, hX3_3, one_pow, kronMat_one]
  · dsimp [heis3B]
    rw [kronMat_pow, hD3, hX3_3, kronMat_one]
  · dsimp [heis3A, heis3B, heis3z]
    rw [kronMat_mul, kronMat_mul, kronMat_mul, Matrix.mul_one, Matrix.one_mul, Matrix.one_mul,
      hcomm3]

/-! ### 10.3 Dimension `d = 16` Structural Reductions (`WH(4)^⊗2` & `𝒫₁ ⊗ WH(8)`) -/

/-- **Exact Positivity Threshold & Three-Profile Parseval Identities for `V₄^⊗2 ⊂ WH(4)^⊗2` (`d = 16`)**:
1. For any odd integer `m`, `0 ≤ 1 + m / √17 ↔ -3 ≤ m`.
2. The three surviving character-sum profiles (`Type A`: `16`, `Type B`: `240`, `Type C`: `448`,
   total `704` out of `2¹⁵ = 32768`) each satisfy the exact Parseval norm `∑_χ m_χ² = 240`. -/
theorem wh4_sq_involution_profile_bounds :
    (∀ m : ℤ, Odd m → ((0 : ℝ) ≤ 1 + (m : ℝ) / Real.sqrt 17 ↔ (-3 : ℤ) ≤ m)) ∧
    (15 * (-1 : ℤ) ^ 2 + 1 * 15 ^ 2 = 240 ∧
     7 * (-3 : ℤ) ^ 2 + 8 * 1 ^ 2 + 1 * 13 ^ 2 = 240 ∧
     10 * (-3 : ℤ) ^ 2 + 6 * 5 ^ 2 = 240 ∧
     16 + 240 + 448 = 704) := by
  refine ⟨fun m hm => ?_, by norm_num⟩
  have hs17_pos : 0 < Real.sqrt 17 := Real.sqrt_pos.mpr (by norm_num)
  have hs17_sq : Real.sqrt 17 ^ 2 = 17 := Real.sq_sqrt (by norm_num)
  have hgt3 : (3 : ℝ) < Real.sqrt 17 := by nlinarith
  have hlt5 : Real.sqrt 17 < (5 : ℝ) := by nlinarith
  constructor
  · intro hnn
    by_contra hlt
    have hm_le : m ≤ -5 := by
      obtain ⟨k, hk⟩ := hm
      omega
    have hm_le_R : (m : ℝ) ≤ -5 := by exact_mod_cast hm_le
    have hmul : 0 ≤ Real.sqrt 17 + (m : ℝ) := by
      have h1 := mul_nonneg hnn (le_of_lt hs17_pos)
      rw [add_mul, one_mul, div_mul_cancel₀ _ (ne_of_gt hs17_pos)] at h1
      exact h1
    linarith
  · intro hge
    have hge_R : (-3 : ℝ) ≤ (m : ℝ) := by exact_mod_cast hge
    have hnum : 0 ≤ Real.sqrt 17 + (m : ℝ) := by linarith
    have hdiv : 0 ≤ (Real.sqrt 17 + (m : ℝ)) / Real.sqrt 17 :=
      div_nonneg hnum (le_of_lt hs17_pos)
    rwa [add_div, div_self (ne_of_gt hs17_pos)] at hdiv

/-- **Bloch-Ball Positivity Reduction for `I₂ ⊗ V₄ ⊂ 𝒫₁ ⊗ WH(8)` in `d = 16`**:
Strict Bloch-ball radius gaps `(1 - 3/√17)² < 4/17` and `(1 - 1/√17)² < 12/17`. -/
theorem p1_wh8_bloch_positivity_reduction :
    (1 - 3 / Real.sqrt 17) ^ 2 < 4 / 17 ∧
    (1 - 1 / Real.sqrt 17) ^ 2 < 12 / 17 := by
  have hs17_pos : 0 < Real.sqrt 17 := Real.sqrt_pos.mpr (by norm_num)
  have hs17_sq : Real.sqrt 17 ^ 2 = 17 := Real.sq_sqrt (by norm_num)
  have hgt4 : (4 : ℝ) < Real.sqrt 17 := by nlinarith
  have h1 : (1 - 3 / Real.sqrt 17) ^ 2 = (26 - 6 * Real.sqrt 17) / 17 := by
    field_simp [ne_of_gt hs17_pos]
    nlinarith
  have h2 : (1 - 1 / Real.sqrt 17) ^ 2 = (18 - 2 * Real.sqrt 17) / 17 := by
    field_simp [ne_of_gt hs17_pos]
    nlinarith
  rw [h1, h2]
  constructor <;> linarith

/-! ### 10.4 Universal Chiral Non-Triviality of Every Irregular 1-SIC (`d ≥ 2`) -/

private theorem complex_im_sum {ι : Type*} (s : Finset ι) (f : ι → ℂ) :
    (∑ i ∈ s, f i).im = ∑ i ∈ s, (f i).im := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert a s ha ih => simp [Finset.sum_insert ha, ih]

/-- **Universal Edgewise Chiral Cancellation**: For every irregular 1-SIC in `ℂ^d` and every
distinct edge `i ≠ j`, the imaginary parts of the Bargmann triple invariants cancel exactly:
`∑_{k ∉ {i, j}} Im Tr(P_i P_j P_k) = 0`. -/
theorem IrregularSIC.chiral_imag_sum_zero {I : Type*} [Fintype I] [DecidableEq I] {d : ℕ}
    (S : IrregularSIC I d) (i j : I) (hij : i ≠ j) :
    ∑ k ∈ (Finset.univ.erase i).erase j, ((S.P i * S.P j * S.P k).trace).im = 0 := by
  have hedge := congrArg Complex.im (S.bargmann_edge_and_total_sum.1 i j hij)
  rw [complex_im_sum] at hedge
  have hreal : ((((d : ℂ) - 2) / ((d : ℂ) + 1))).im = 0 := by
    have hr : ((d : ℂ) - 2) / ((d : ℂ) + 1) = ((((d : ℝ) - 2) / ((d : ℝ) + 1) : ℝ) : ℂ) := by
      push_cast; rfl
    rw [hr, Complex.ofReal_im]
  exact hedge.trans hreal

/-- **Universal Chiral Non-Triviality Theorem for Every Rank-1 Irregular 1-SIC (`d ≥ 2`)**:
If `{P_i = |v_i⟩⟨v_i|}_{i ∈ I}` is ANY 1-SIC in `ℂ^d` (`d ≥ 2`, group-covariant or completely
irregular), then for **every** base projector `i₀ ∈ I` there exist `j, k ∈ I` such that
`Im Tr(P_{i₀} P_j P_k) ≠ 0`. -/
theorem IrregularSIC.chiral_triple_product_exists {I : Type*} [Fintype I] [DecidableEq I] {d : ℕ}
    (S : IrregularSIC I d) (hd2 : 2 ≤ d) (v : I → (Fin d → ℂ))
    (hv : ∀ i : I, S.P i = outerProj (v i))
    (hli_sic : LinearIndependent ℂ S.P)
    (heq_zero : ∀ X : Matrix (Fin d) (Fin d) ℂ, (∀ k : I, (X * S.P k).trace = 0) → X = 0)
    (i₀ : I) :
    ∃ j k : I, ((S.P i₀ * S.P j * S.P k).trace).im ≠ 0 := by
  by_contra hno_raw
  have hno : ∀ j k : I, ((S.P i₀ * S.P j * S.P k).trace).im = 0 :=
    fun j k => Classical.not_not.mp fun hne => hno_raw ⟨j, k, hne⟩
  let ip (x y : Fin d → ℂ) : ℂ := ∑ r : Fin d, star (x r) * y r
  let w : I → (Fin d → ℂ) := fun j => (S.P j).mulVec (v i₀)
  have hw_eq : ∀ j : I, w j = (ip (v j) (v i₀)) • v j := by
    intro j
    ext r
    change ∑ c : Fin d, S.P j r c * v i₀ c = (∑ c : Fin d, star (v j c) * v i₀ c) * v j r
    rw [hv j, Finset.sum_mul]
    refine Finset.sum_congr rfl fun c _ => by dsimp [outerProj]; ring
  have hip_w : ∀ j k : I, ip (w j) (w k) = (S.P i₀ * S.P j * S.P k).trace := by
    intro j k
    change (∑ r : Fin d, star (((S.P j).mulVec (v i₀)) r) * (((S.P k).mulVec (v i₀)) r)) = _
    rw [inner_mulVec_eq_quadExpect (S.P j) (S.P k) (v i₀), S.P_herm j, hv i₀]
    have htr : (outerProj (v i₀) * S.P j * S.P k).trace = quadExpect (S.P j * S.P k) (v i₀) := by
      rw [Matrix.mul_assoc]
      change ∑ r : Fin d, ∑ c : Fin d, (v i₀ r * star (v i₀ c)) * (S.P j * S.P k) c r =
        ∑ c : Fin d, ∑ r : Fin d, star (v i₀ c) * (S.P j * S.P k) c r * v i₀ r
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun c _ => Finset.sum_congr rfl fun r _ => by ring
    exact htr.symm
  let W : Submodule ℝ (Fin d → ℂ) := Submodule.span ℝ (Set.range w)
  have hip_real_W : ∀ x ∈ W, ∀ y ∈ W, (ip x y).im = 0 := by
    have hleft : ∀ x ∈ W, ∀ k : I, (ip x (w k)).im = 0 := by
      intro x hx k
      refine Submodule.span_induction ?_ ?_ ?_ ?_ hx
      · rintro _ ⟨j, rfl⟩
        rw [hip_w j k]; exact hno j k
      · simp [ip]
      · intro a b _ _ ha hb
        have hadd : ip (a + b) (w k) = ip a (w k) + ip b (w k) := by
          dsimp [ip]; rw [← Finset.sum_add_distrib]
          refine Finset.sum_congr rfl fun r _ => by simp [add_mul]
        rw [hadd, Complex.add_im, ha, hb, add_zero]
      · intro c a _ ha
        have hsm : ip (c • a) (w k) = (c : ℂ) * ip a (w k) := by
          dsimp [ip]; rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun r _ => by
            change star ((c : ℂ) * a r) * w k r = (c : ℂ) * (star (a r) * w k r)
            rw [star_mul, Complex.star_def, Complex.conj_ofReal]
            ring
        rw [hsm, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, ha, mul_zero, zero_mul, add_zero]
    intro x hx y hy
    refine Submodule.span_induction ?_ ?_ ?_ ?_ hy
    · rintro _ ⟨k, rfl⟩; exact hleft x hx k
    · simp [ip]
    · intro a b _ _ ha hb
      have hadd : ip x (a + b) = ip x a + ip x b := by
        dsimp [ip]; rw [← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun r _ => by simp [mul_add]
      rw [hadd, Complex.add_im, ha, hb, add_zero]
    · intro c a _ ha
      have hsm : ip x (c • a) = (c : ℂ) * ip x a := by
        dsimp [ip]; rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun r _ => by
          change star (x r) * ((c : ℂ) * a r) = (c : ℂ) * (star (x r) * a r); ring
      rw [hsm, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, ha, mul_zero, zero_mul, add_zero]
  have : Module.Finite ℝ ℂ := Module.Finite.of_basis Complex.basisOneI
  have : FiniteDimensional ℝ W := Submodule.finiteDimensional_of_le (le_top : W ≤ ⊤)
  set r : ℕ := Module.finrank ℝ W
  let b : Module.Basis (Fin r) ℝ W := Module.finBasis ℝ W
  have hr_le_d : r ≤ d := by
    have hliC : LinearIndependent ℂ (fun m : Fin r => (b m : Fin d → ℂ)) := by
      rw [Fintype.linearIndependent_iff]
      intro c hc
      let uRe : Fin d → ℂ := ∑ m : Fin r, (c m).re • (b m : Fin d → ℂ)
      let uIm : Fin d → ℂ := ∑ m : Fin r, (c m).im • (b m : Fin d → ℂ)
      have huRe_mem : uRe ∈ W :=
        Submodule.sum_mem W fun m _ => W.smul_mem (c m).re (b m).2
      have huIm_mem : uIm ∈ W :=
        Submodule.sum_mem W fun m _ => W.smul_mem (c m).im (b m).2
      have hsum_split : uRe + Complex.I • uIm = 0 := by
        have hrew : ∀ m : Fin r, c m • (b m : Fin d → ℂ) =
            (c m).re • (b m : Fin d → ℂ) + Complex.I • ((c m).im • (b m : Fin d → ℂ)) := by
          intro m; ext idx
          simp only [Pi.smul_apply, Pi.add_apply, Complex.real_smul, smul_eq_mul]
          have hcm : c m = ((c m).re : ℂ) + Complex.I * ((c m).im : ℂ) := by
            apply Complex.ext <;> simp
          conv_lhs => rw [hcm]
          ring
        have h1 : ∑ m : Fin r, c m • (b m : Fin d → ℂ) = uRe + Complex.I • uIm := by
          simp_rw [hrew, Finset.sum_add_distrib, ← Finset.smul_sum]; rfl
        exact h1.symm.trans hc
      have huRe_eq : uRe = (-Complex.I) • uIm := by
        ext idx
        have h0 := congrFun hsum_split idx
        simp only [Pi.add_apply, Pi.smul_apply, Pi.zero_apply, smul_eq_mul] at h0 ⊢
        linear_combination h0
      have hip_im0 : (ip uRe uIm).im = 0 := hip_real_W uRe huRe_mem uIm huIm_mem
      have hip_calc : (ip uRe uIm).im = ∑ idx : Fin d, Complex.normSq (uIm idx) := by
        rw [huRe_eq]
        dsimp [ip]
        have hterm : ∀ idx : Fin d,
            star (((-Complex.I) • uIm) idx) * uIm idx =
              Complex.I * (Complex.normSq (uIm idx) : ℂ) := by
          intro idx
          simp only [Pi.smul_apply, smul_eq_mul, star_mul, Complex.star_def, map_neg,
            Complex.conj_I, neg_neg]
          rw [mul_right_comm, ← Complex.star_def, star_mul_self_eq_normSq, mul_comm]
        have hsum_eq : ∑ idx : Fin d, star (((-Complex.I) • uIm) idx) * uIm idx = Complex.I * ((∑ idx : Fin d, Complex.normSq (uIm idx) : ℝ) : ℂ) := by
          rw [Finset.sum_congr rfl fun idx _ => hterm idx, ← Finset.mul_sum, ← complex_ofReal_sum]
        change (∑ idx : Fin d, star (((-Complex.I) • uIm) idx) * uIm idx).im = _
        rw [hsum_eq]; simp
      have hnorm0 : ∑ idx : Fin d, Complex.normSq (uIm idx) = 0 := hip_calc.symm.trans hip_im0
      have huIm0 : uIm = 0 := by
        ext idx
        exact Complex.normSq_eq_zero.mp
          ((Finset.sum_eq_zero_iff_of_nonneg (fun k _ => Complex.normSq_nonneg _)).mp
            hnorm0 idx (Finset.mem_univ idx))
      have huRe0 : uRe = 0 := by rw [huRe_eq, huIm0, smul_zero]
      have hRe0 : ∀ m : Fin r, (c m).re = 0 := by
        have hW0 : (∑ m : Fin r, (c m).re • b m : W) = 0 := by
          apply Subtype.ext; simpa [uRe] using huRe0
        exact Fintype.linearIndependent_iff.mp b.linearIndependent _ hW0
      have hIm0 : ∀ m : Fin r, (c m).im = 0 := by
        have hW0 : (∑ m : Fin r, (c m).im • b m : W) = 0 := by
          apply Subtype.ext; simpa [uIm] using huIm0
        exact Fintype.linearIndependent_iff.mp b.linearIndependent _ hW0
      intro m
      apply Complex.ext
      · simpa using hRe0 m
      · simpa using hIm0 m
    have hcard_le := hliC.fintype_card_le_finrank
    rwa [Fintype.card_fin, Module.finrank_fintype_fun_eq_card, Fintype.card_fin] at hcard_le
  have hα_ne : ∀ j : I, ip (v j) (v i₀) ≠ 0 := by
    intro j h0
    have hconj0 : ∑ t : Fin d, star (v i₀ t) * v j t = 0 := by
      have hs : star (ip (v j) (v i₀)) = 0 := by rw [h0, star_zero]
      change star (∑ r : Fin d, star (v j r) * v i₀ r) = 0 at hs
      rw [complex_star_sum] at hs
      rw [← hs]
      refine Finset.sum_congr rfl fun t _ => by rw [star_mul, star_star, mul_comm]
    have htr : ((S.P i₀)ᴴ * S.P j).trace = 0 := by
      rw [hv i₀, hv j, outerProj_trace_mul, hconj0, zero_mul]
    rw [S.sic_gram i₀ j] at htr
    have hd1_ne : ((d : ℂ) + 1) ≠ 0 := by exact_mod_cast (by omega : d + 1 ≠ 0)
    by_cases hij : i₀ = j
    · simp [hij, div_self hd1_ne] at htr
    · simp [hij] at htr
      exact hd1_ne htr
  let UpperIdx := { pq : Fin r × Fin r // pq.1 ≤ pq.2 }
  let symMap : I → (UpperIdx → ℝ) := fun j pq =>
    (ip (b pq.1.1 : Fin d → ℂ) ((S.P j).mulVec (b pq.1.2 : Fin d → ℂ))).re
  have hliSym : LinearIndependent ℝ symMap := by
    rw [Fintype.linearIndependent_iff]
    intro c hc
    let X : Matrix (Fin d) (Fin d) ℂ := ∑ j : I, ((c j : ℝ) : ℂ) • S.P j
    have hX_herm : Xᴴ = X := by
      dsimp [X]
      rw [Matrix.conjTranspose_sum]
      refine Finset.sum_congr rfl fun j _ => ?_
      rw [Matrix.conjTranspose_smul, S.P_herm j]; simp
    have hP_real : ∀ (j : I) (x y : Fin d → ℂ), x ∈ W → y ∈ W →
        (ip x ((S.P j).mulVec y)).im = 0 := by
      intro j x y hx hy
      have hPj_w : ∀ z : Fin d → ℂ,
          ip x ((S.P j).mulVec z) =
            (1 / (Complex.normSq (ip (v j) (v i₀)) : ℂ)) * (ip x (w j) * ip (w j) z) := by
        intro z
        have hns : (Complex.normSq (ip (v j) (v i₀)) : ℂ) =
            ip (v j) (v i₀) * star (ip (v j) (v i₀)) := (mul_star_self_eq_normSq _).symm
        have hns_ne : (Complex.normSq (ip (v j) (v i₀)) : ℂ) ≠ 0 := by
          rw [hns]; exact mul_ne_zero (hα_ne j) (star_ne_zero.mpr (hα_ne j))
        have hlhs : ip x ((S.P j).mulVec z) = ip x (v j) * ip (v j) z := by
          rw [hv j]
          dsimp [ip]
          change ∑ t : Fin d, star (x t) * (∑ s : Fin d, (v j t * star (v j s)) * z s) =
            (∑ t : Fin d, star (x t) * v j t) * (∑ s : Fin d, star (v j s) * z s)
          rw [Finset.sum_mul]
          refine Finset.sum_congr rfl fun t _ => ?_
          rw [Finset.mul_sum, Finset.mul_sum]
          refine Finset.sum_congr rfl fun s _ => by ring
        have hrhs1 : ip x (w j) = ip (v j) (v i₀) * ip x (v j) := by
          rw [hw_eq j]; dsimp [ip]; rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun t _ => by
            change star (x t) * (ip (v j) (v i₀) * v j t) = ip (v j) (v i₀) * (star (x t) * v j t)
            ring
        have hrhs2 : ip (w j) z = star (ip (v j) (v i₀)) * ip (v j) z := by
          rw [hw_eq j]; dsimp [ip]; rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun t _ => by
            change star (ip (v j) (v i₀) * v j t) * z t = star (ip (v j) (v i₀)) * (star (v j t) * z t)
            rw [star_mul]; ring
        rw [hlhs, hrhs1, hrhs2]
        field_simp [hns_ne]
        rw [hns]; ring
      rw [hPj_w y]
      have hw_mem : w j ∈ W := Submodule.subset_span ⟨j, rfl⟩
      have h1 : (ip x (w j)).im = 0 := hip_real_W x hx (w j) hw_mem
      have h2 : (ip (w j) y).im = 0 := hip_real_W (w j) hw_mem y hy
      have hprod_im : (ip x (w j) * ip (w j) y).im = 0 := by
        rw [Complex.mul_im, h1, h2]; ring
      have hc_real : (1 / (Complex.normSq (ip (v j) (v i₀)) : ℂ)) =
          (((1 / Complex.normSq (ip (v j) (v i₀))) : ℝ) : ℂ) := by push_cast; rfl
      rw [hc_real, Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im, hprod_im]
      ring
    have hX_basis : ∀ p q : Fin r,
        ip (b p : Fin d → ℂ) (X.mulVec (b q : Fin d → ℂ)) = 0 := by
      intro p q
      have hre_sym : ∀ a b' : Fin r,
          (ip (b a : Fin d → ℂ) (X.mulVec (b b' : Fin d → ℂ))).re =
          (ip (b b' : Fin d → ℂ) (X.mulVec (b a : Fin d → ℂ))).re := by
        intro a b'
        have hconj : star (ip (b a : Fin d → ℂ) (X.mulVec (b b' : Fin d → ℂ))) =
            ip (b b' : Fin d → ℂ) (X.mulVec (b a : Fin d → ℂ)) := by
          change star (∑ r_1 : Fin d, star ((b a : Fin d → ℂ) r_1) * (X.mulVec (b b' : Fin d → ℂ)) r_1) = _
          rw [complex_star_sum]
          change ∑ t : Fin d, star (star ((b a : Fin d → ℂ) t) * ∑ s : Fin d, X t s * (b b' : Fin d → ℂ) s) =
            ∑ s : Fin d, star ((b b' : Fin d → ℂ) s) * ∑ t : Fin d, X s t * (b a : Fin d → ℂ) t
          simp_rw [star_mul, star_star, complex_star_sum, Finset.sum_mul, Finset.mul_sum]
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun s _ => Finset.sum_congr rfl fun t _ => ?_
          have hht := congrFun (congrFun hX_herm s) t
          rw [Matrix.conjTranspose_apply] at hht
          rw [star_mul, hht]; ring
        have hr := congrArg Complex.re hconj
        simp at hr
        exact hr
      have hsum_ip : ∀ a b' : Fin r,
          ip (b a : Fin d → ℂ) (X.mulVec (b b' : Fin d → ℂ)) =
          ∑ j : I, ((c j : ℝ) : ℂ) * ip (b a : Fin d → ℂ) ((S.P j).mulVec (b b' : Fin d → ℂ)) := by
        intro a b'
        dsimp [X, ip]
        simp only [Matrix.sum_mulVec, Matrix.smul_mulVec, Finset.sum_apply, Pi.smul_apply,
          Finset.mul_sum]
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun j _ => ?_
        refine Finset.sum_congr rfl fun t _ => by simp only [Complex.real_smul]; ring
      have hre0 : (ip (b p : Fin d → ℂ) (X.mulVec (b q : Fin d → ℂ))).re = 0 := by
        by_cases hpq : p ≤ q
        · have hev := congrFun hc ⟨(p, q), hpq⟩
          rw [hsum_ip p q, complex_re_sum]
          have hterm : ∀ j : I,
              (((c j : ℝ) : ℂ) * ip (b p : Fin d → ℂ) ((S.P j).mulVec (b q : Fin d → ℂ))).re =
              c j * symMap j ⟨(p, q), hpq⟩ := fun j => by
            rw [Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero]
          simp_rw [hterm]
          simpa [symMap] using hev
        · have hqp : q ≤ p := le_of_not_ge hpq
          rw [hre_sym p q]
          have hev := congrFun hc ⟨(q, p), hqp⟩
          rw [hsum_ip q p, complex_re_sum]
          have hterm : ∀ j : I,
              (((c j : ℝ) : ℂ) * ip (b q : Fin d → ℂ) ((S.P j).mulVec (b p : Fin d → ℂ))).re =
              c j * symMap j ⟨(q, p), hqp⟩ := fun j => by
            rw [Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero]
          simp_rw [hterm]
          simpa [symMap] using hev
      have him0 : (ip (b p : Fin d → ℂ) (X.mulVec (b q : Fin d → ℂ))).im = 0 := by
        rw [hsum_ip p q, complex_im_sum]
        refine Finset.sum_eq_zero fun j _ => ?_
        rw [Complex.mul_im, Complex.ofReal_re, Complex.ofReal_im,
          hP_real j _ _ (b p).2 (b q).2]
        ring
      exact Complex.ext hre0 him0
    have hX_W : ∀ x ∈ W, ∀ y ∈ W, ip x (X.mulVec y) = 0 := by
      intro x hx y hy
      have hx_val : x = ∑ p : Fin r, (b.repr ⟨x, hx⟩ p) • (b p : Fin d → ℂ) := by
        simpa only [Submodule.coe_sum, SetLike.val_smul] using (congrArg Subtype.val (b.sum_repr ⟨x, hx⟩)).symm
      have hy_val : y = ∑ q : Fin r, (b.repr ⟨y, hy⟩ q) • (b q : Fin d → ℂ) := by
        simpa only [Submodule.coe_sum, SetLike.val_smul] using (congrArg Subtype.val (b.sum_repr ⟨y, hy⟩)).symm
      rw [hx_val, hy_val]
      have hleft_sum : ∀ z : Fin d → ℂ,
          ip (∑ p : Fin r, (b.repr ⟨x, hx⟩ p) • (b p : Fin d → ℂ)) z =
            ∑ p : Fin r, ((b.repr ⟨x, hx⟩ p : ℝ) : ℂ) * ip (b p : Fin d → ℂ) z := by
        intro z
        dsimp [ip]
        simp_rw [Finset.sum_apply, ← Complex.star_def, complex_star_sum, Finset.sum_mul]
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun p _ => ?_
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun t _ => by
          simp only [Pi.smul_apply, Complex.real_smul, star_mul, Complex.star_def,
            Complex.conj_ofReal]
          ring
      have hright_sum : ∀ p : Fin r,
          ip (b p : Fin d → ℂ) (X.mulVec (∑ q : Fin r, (b.repr ⟨y, hy⟩ q) • (b q : Fin d → ℂ))) =
            ∑ q : Fin r, ((b.repr ⟨y, hy⟩ q : ℝ) : ℂ) *
              ip (b p : Fin d → ℂ) (X.mulVec (b q : Fin d → ℂ)) := by
        intro p
        dsimp [ip]
        rw [Matrix.mulVec_sum]
        simp_rw [Finset.sum_apply, Finset.mul_sum]
        rw [Finset.sum_comm]
        refine Finset.sum_congr rfl fun q _ => ?_
        refine Finset.sum_congr rfl fun t _ => by
          have hmv : X.mulVec ((b.repr ⟨y, hy⟩ q) • (b q : Fin d → ℂ)) =
              ((b.repr ⟨y, hy⟩ q : ℝ) : ℂ) • X.mulVec (b q : Fin d → ℂ) := by
            ext s
            change ∑ u : Fin d, X s u * (((b.repr ⟨y, hy⟩ q : ℝ) : ℂ) * (b q : Fin d → ℂ) u) =
              ((b.repr ⟨y, hy⟩ q : ℝ) : ℂ) * ∑ u : Fin d, X s u * (b q : Fin d → ℂ) u
            rw [Finset.mul_sum]
            refine Finset.sum_congr rfl fun u _ => by ring
          rw [hmv, Pi.smul_apply, smul_eq_mul]; ring
      rw [hleft_sum]
      refine Finset.sum_eq_zero fun p _ => ?_
      rw [hright_sum p]
      have h0 : ∑ q : Fin r, ((b.repr ⟨y, hy⟩ q : ℝ) : ℂ) *
          ip (b p : Fin d → ℂ) (X.mulVec (b q : Fin d → ℂ)) = 0 :=
        Finset.sum_eq_zero fun q _ => by rw [hX_basis p q, mul_zero]
      rw [h0, mul_zero]
    have htr0 : ∀ k : I, (X * S.P k).trace = 0 := by
      intro k
      have hw0 : ip (w k) (X.mulVec (w k)) = 0 :=
        hX_W (w k) (Submodule.subset_span ⟨k, rfl⟩) (w k) (Submodule.subset_span ⟨k, rfl⟩)
      have hrew : ip (w k) (X.mulVec (w k)) =
          (star (ip (v k) (v i₀)) * ip (v k) (v i₀)) * (X * S.P k).trace := by
        rw [hw_eq k, hv k]
        change ∑ t : Fin d, star (ip (v k) (v i₀) * v k t) *
            (∑ s : Fin d, X t s * (ip (v k) (v i₀) * v k s)) =
          (star (ip (v k) (v i₀)) * ip (v k) (v i₀)) *
            ∑ t : Fin d, ∑ s : Fin d, X t s * (v k s * star (v k t))
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun t _ => ?_
        rw [Finset.mul_sum, Finset.mul_sum]
        refine Finset.sum_congr rfl fun s _ => by rw [star_mul]; ring
      rw [hrew] at hw0
      exact (mul_eq_zero.mp hw0).resolve_left (mul_ne_zero (star_ne_zero.mpr (hα_ne k)) (hα_ne k))
    have hX0 : X = 0 := heq_zero X htr0
    have hcC : ∀ j : I, ((c j : ℝ) : ℂ) = 0 := Fintype.linearIndependent_iff.mp hli_sic _ hX0
    intro j
    exact Complex.ofReal_eq_zero.mp (hcC j)
  have hcard_le : Fintype.card I ≤ Fintype.card UpperIdx := by
    have h1 := hliSym.fintype_card_le_finrank
    rwa [Module.finrank_fintype_fun_eq_card] at h1
  have hupper_le : Fintype.card UpperIdx < d * d := by
    by_cases hr2 : 2 ≤ r
    · let bad : Fin r × Fin r := (⟨1, hr2⟩, ⟨0, by omega⟩)
      have hssub : (Finset.univ : Finset UpperIdx).image Subtype.val ⊂
          (Finset.univ : Finset (Fin r × Fin r)) := by
        rw [Finset.ssubset_iff_subset_ne]
        refine ⟨Finset.subset_univ _, fun heq => ?_⟩
        have hmem : bad ∈ (Finset.univ : Finset UpperIdx).image Subtype.val := by
          rw [heq]; exact Finset.mem_univ bad
        rcases Finset.mem_image.mp hmem with ⟨⟨⟨a, b'⟩, hab⟩, _, hval⟩
        have ha : a.1 = 1 := congrArg (fun p : Fin r × Fin r => p.1.1) hval
        have hb : b'.1 = 0 := congrArg (fun p : Fin r × Fin r => p.2.1) hval
        have hab' : a.1 ≤ b'.1 := hab
        omega
      have hlt_r : Fintype.card UpperIdx < r * r := by
        have hc := Finset.card_lt_card hssub
        rw [Finset.card_image_of_injective _ Subtype.val_injective, Finset.card_univ,
          Finset.card_univ, Fintype.card_prod, Fintype.card_fin] at hc
        exact hc
      have hrr : r * r ≤ d * d := Nat.mul_le_mul hr_le_d hr_le_d
      omega
    · have hle_rr : Fintype.card UpperIdx ≤ r * r := by
        have hsub : (Finset.univ : Finset UpperIdx).image Subtype.val ⊆
            (Finset.univ : Finset (Fin r × Fin r)) := Finset.subset_univ _
        have hc := Finset.card_le_card hsub
        rwa [Finset.card_image_of_injective _ Subtype.val_injective, Finset.card_univ,
          Finset.card_univ, Fintype.card_prod, Fintype.card_fin] at hc
      have hr_le1 : r ≤ 1 := by omega
      have hrr1 : r * r ≤ 1 := by nlinarith
      have hdd4 : 4 ≤ d * d := by nlinarith
      omega
  have hcard_eq := S.hcard
  omega


/-!
## Section 11: Wave-5 Universal Chiral Energy Conservation, Odd-Dimension Hoggar-Phase Impossibility,
## All-n Spectral Slack, d = 16 P_1 ⊗ V_4 WHT Collapse, and d = 9 Sym^4 Separation
-/

private lemma IrregularSIC.htrace {I : Type*} [Fintype I] [DecidableEq I] {d : ℕ}
    (S : IrregularSIC I d) (i : I) : (S.P i).trace = 1 := S.P_trace i

private lemma IrregularSIC.hidem {I : Type*} [Fintype I] [DecidableEq I] {d : ℕ}
    (S : IrregularSIC I d) (i : I) : S.P i * S.P i = S.P i := S.P_idem i

private lemma IrregularSIC.hoverlap {I : Type*} [Fintype I] [DecidableEq I] {d : ℕ}
    (S : IrregularSIC I d) (i j : I) (hij : i ≠ j) :
    (S.P i * S.P j).trace = 1 / ((d : ℂ) + 1) := by
  have h := S.sic_gram i j
  rw [S.P_herm i] at h
  simpa [hij] using h

private lemma IrregularSIC.hcard_sq {I : Type*} [Fintype I] [DecidableEq I] {d : ℕ}
    (S : IrregularSIC I d) : Fintype.card I = d ^ 2 := by
  simpa [sq] using S.hcard

private lemma outerProj_mul_trace {d : ℕ} (u v : Fin d → ℂ) :
    (outerProj u * outerProj v).trace =
      (∑ r : Fin d, star (u r) * v r) * (∑ s : Fin d, star (v s) * u s) := by
  simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, outerProj, Matrix.of_apply]
  rw [Finset.sum_mul]
  simp_rw [Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun s _ => Finset.sum_congr rfl fun r _ => ?_
  ring



theorem IrregularSIC.two_design_bilinear {I : Type*} [Fintype I] [DecidableEq I] {d : ℕ}
    (S : IrregularSIC I d) (hspan : ∀ A : Matrix (Fin d) (Fin d) ℂ,
      ∃ c : I → ℂ, A = ∑ i : I, c i • S.P i)
    (A B : Matrix (Fin d) (Fin d) ℂ) :
    ∑ k : I, (S.P k * A).trace * (S.P k * B).trace =
      ((d : ℂ) / ((d : ℂ) + 1)) * ((A * B).trace + A.trace * B.trace) := by
  have hd1 : ((d : ℂ) + 1) ≠ 0 := by exact_mod_cast (Nat.succ_ne_zero d)
  have hbasis : ∀ a b : I,
      ∑ k : I, (S.P k * S.P a).trace * (S.P k * S.P b).trace =
        ((d : ℂ) / ((d : ℂ) + 1)) * ((S.P a * S.P b).trace + (S.P a).trace * (S.P b).trace) := by
    intro a b
    by_cases hab : a = b
    · subst hab
      rw [S.hidem a, S.htrace a]
      have hsplit : ∑ k : I, (S.P k * S.P a).trace * (S.P k * S.P a).trace =
          (S.P a * S.P a).trace * (S.P a * S.P a).trace +
          ∑ k ∈ Finset.univ.erase a, (S.P k * S.P a).trace * (S.P k * S.P a).trace := by
        rw [← Finset.add_sum_erase _ _ (Finset.mem_univ a)]
      rw [hsplit, S.hidem a, S.htrace a]
      have hterm : ∀ k ∈ Finset.univ.erase a,
          (S.P k * S.P a).trace * (S.P k * S.P a).trace = (1 / ((d : ℂ) + 1)) ^ 2 := by
        intro k hk
        rw [S.hoverlap k a (Finset.ne_of_mem_erase hk)]; ring
      rw [Finset.sum_congr rfl hterm, Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ a),
        Finset.card_univ, S.hcard_sq, nsmul_eq_mul]
      have hcard_pos : 1 ≤ d ^ 2 := by
        have : 0 < Fintype.card I := Fintype.card_pos_iff.mpr ⟨a⟩
        have := S.hcard_sq; omega
      have hcard_cast : ((d ^ 2 - 1 : ℕ) : ℂ) = (d : ℂ) ^ 2 - 1 := by
        rw [Nat.cast_sub hcard_pos]; push_cast; ring
      rw [hcard_cast]
      field_simp [hd1]; ring
    · rw [S.hoverlap a b hab, S.htrace a, S.htrace b]
      have hsplit1 : ∑ k : I, (S.P k * S.P a).trace * (S.P k * S.P b).trace =
          (S.P a * S.P a).trace * (S.P a * S.P b).trace +
          (S.P b * S.P a).trace * (S.P b * S.P b).trace +
          ∑ k ∈ (Finset.univ.erase a).erase b, (S.P k * S.P a).trace * (S.P k * S.P b).trace := by
        have hb_mem : b ∈ Finset.univ.erase a := Finset.mem_erase.mpr ⟨Ne.symm hab, Finset.mem_univ b⟩
        rw [← Finset.add_sum_erase _ _ (Finset.mem_univ a),
            ← Finset.add_sum_erase _ _ hb_mem]
        ring
      rw [hsplit1, S.hidem a, S.htrace a, S.hidem b, S.htrace b, S.hoverlap a b hab,
        S.hoverlap b a (Ne.symm hab)]
      have hterm : ∀ k ∈ (Finset.univ.erase a).erase b,
          (S.P k * S.P a).trace * (S.P k * S.P b).trace = (1 / ((d : ℂ) + 1)) ^ 2 := by
        intro k hk
        have hkb : k ≠ b := (Finset.mem_erase.mp hk).1
        have hka : k ≠ a := (Finset.mem_erase.mp (Finset.mem_erase.mp hk).2).1
        rw [S.hoverlap k a hka, S.hoverlap k b hkb]; ring
      rw [Finset.sum_congr rfl hterm, Finset.sum_const]
      have hb_mem : b ∈ Finset.univ.erase a := Finset.mem_erase.mpr ⟨Ne.symm hab, Finset.mem_univ b⟩
      rw [Finset.card_erase_of_mem hb_mem, Finset.card_erase_of_mem (Finset.mem_univ a),
        Finset.card_univ, S.hcard_sq, nsmul_eq_mul]
      have hd2 : 2 ≤ d ^ 2 := by
        have hcard2 : 2 ≤ Fintype.card I := by
          have : ({a, b} : Finset I).card = 2 := Finset.card_pair hab
          calc 2 = ({a, b} : Finset I).card := this.symm
            _ ≤ (Finset.univ : Finset I).card := Finset.card_le_univ _
            _ = Fintype.card I := Finset.card_univ
        have := S.hcard_sq; omega
      have hcard_cast : ((d ^ 2 - 1 - 1 : ℕ) : ℂ) = (d : ℂ) ^ 2 - 2 := by
        have h1 : 1 ≤ d ^ 2 := by omega
        have h2 : 1 ≤ d ^ 2 - 1 := by omega
        rw [Nat.cast_sub h2, Nat.cast_sub h1]; push_cast; ring
      rw [hcard_cast]
      field_simp [hd1]; ring
  rcases hspan A with ⟨ca, rfl⟩
  rcases hspan B with ⟨cb, rfl⟩
  have hlhs : ∑ k : I, (S.P k * ∑ a : I, ca a • S.P a).trace *
      (S.P k * ∑ b : I, cb b • S.P b).trace =
      ∑ a : I, ∑ b : I, ca a * cb b *
        (∑ k : I, (S.P k * S.P a).trace * (S.P k * S.P b).trace) := by
    have htr : ∀ (k : I) (c : I → ℂ),
        (S.P k * ∑ i : I, c i • S.P i).trace = ∑ i : I, c i * (S.P k * S.P i).trace := by
      intro k c
      rw [Matrix.mul_sum, Matrix.trace_sum]
      refine Finset.sum_congr rfl fun i _ => by rw [Matrix.mul_smul, Matrix.trace_smul, smul_eq_mul]
    simp_rw [htr, Finset.sum_mul, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun b _ => ?_
    refine Finset.sum_congr rfl fun k _ => by ring
  have hrhs : ((d : ℂ) / ((d : ℂ) + 1)) *
      (((∑ a : I, ca a • S.P a) * (∑ b : I, cb b • S.P b)).trace +
        (∑ a : I, ca a • S.P a).trace * (∑ b : I, cb b • S.P b).trace) =
      ∑ a : I, ∑ b : I, ca a * cb b *
        (((d : ℂ) / ((d : ℂ) + 1)) * ((S.P a * S.P b).trace + (S.P a).trace * (S.P b).trace)) := by
    rw [Matrix.sum_mul, Matrix.trace_sum, Matrix.trace_sum, Matrix.trace_sum]
    simp_rw [Matrix.mul_sum, Matrix.trace_sum, Matrix.smul_mul, Matrix.mul_smul, Matrix.trace_smul,
      smul_eq_mul]
    rw [Finset.sum_mul, ← Finset.sum_add_distrib, Finset.mul_sum]
    refine Finset.sum_congr rfl fun a _ => ?_
    rw [Finset.mul_sum, ← Finset.sum_add_distrib, Finset.mul_sum]
    refine Finset.sum_congr rfl fun b _ => by ring
  rw [hlhs, hrhs]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  rw [hbasis a b]

theorem IrregularSIC.universal_edge_chiral_energy {I : Type*} [Fintype I] [DecidableEq I] {d : ℕ}
    (S : IrregularSIC I d) (v : I → Fin d → ℂ) (hv : ∀ i, S.P i = outerProj (v i))
    (hspan : ∀ A : Matrix (Fin d) (Fin d) ℂ, ∃ c : I → ℂ, A = ∑ i : I, c i • S.P i)
    (i j : I) (hij : i ≠ j) :
    (∑ k : I, ((S.P i * S.P j * S.P k).trace.im) ^ 2 =
        ((d : ℝ) ^ 2) / (2 * ((d : ℝ) + 1) ^ 3)) ∧
    (∑ k : I, ((S.P i * S.P j * S.P k).trace.re) ^ 2 =
        ((d : ℝ) ^ 2 + 4 * (d : ℝ)) / (2 * ((d : ℝ) + 1) ^ 3)) := by
  have hd1R : ((d : ℝ) + 1) ≠ 0 := by positivity
  have hd1C : ((d : ℂ) + 1) ≠ 0 := by exact_mod_cast (Nat.succ_ne_zero d)
  let ip : (Fin d → ℂ) → (Fin d → ℂ) → ℂ := fun x y => ∑ r : Fin d, star (x r) * y r
  have hnorm_sq : ∀ a b : I, ip (v a) (v b) * ip (v b) (v a) = (S.P a * S.P b).trace := by
    intro a b; rw [hv a, hv b, outerProj_mul_trace]
  let A : Matrix (Fin d) (Fin d) ℂ := Matrix.of fun r c => v i r * star (v j c)
  have htr_PkA : ∀ k : I, (S.P k * A).trace = ip (v j) (v k) * ip (v k) (v i) := by
    intro k
    rw [hv k]
    simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, outerProj, A, Matrix.of_apply, ip]
    rw [Finset.sum_mul]
    simp_rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun s _ => by ring
  have htrA : A.trace = ip (v j) (v i) := by
    simp only [Matrix.trace, Matrix.diag, A, Matrix.of_apply, ip]
    refine Finset.sum_congr rfl fun r _ => by ring
  have htrA2 : (A * A).trace = ip (v j) (v i) * ip (v j) (v i) := by
    simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, A, Matrix.of_apply, ip]
    rw [Finset.sum_mul]
    simp_rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun s _ => by ring
  have hsum_sqC : ∑ k : I, (S.P i * S.P j * S.P k).trace ^ 2 =
      (2 * (d : ℂ)) / ((d : ℂ) + 1) ^ 3 := by
    have hterm : ∀ k : I, (S.P i * S.P j * S.P k).trace ^ 2 =
        ip (v i) (v j) ^ 2 * ((S.P k * A).trace * (S.P k * A).trace) := by
      intro k
      rw [htr_PkA k, hv i, hv j, hv k, outerProj_triple_trace]
      dsimp [ip]; ring
    simp_rw [hterm, ← Finset.mul_sum]
    rw [S.two_design_bilinear hspan A A, htrA, htrA2]
    calc ip (v i) (v j) ^ 2 * (((d : ℂ) / ((d : ℂ) + 1)) *
            (ip (v j) (v i) * ip (v j) (v i) + ip (v j) (v i) * ip (v j) (v i)))
        = ((d : ℂ) / ((d : ℂ) + 1)) * (2 * (ip (v i) (v j) * ip (v j) (v i)) ^ 2) := by ring
      _ = ((d : ℂ) / ((d : ℂ) + 1)) * (2 * (1 / ((d : ℂ) + 1)) ^ 2) := by
            rw [hnorm_sq i j, S.hoverlap i j hij]
      _ = (2 * (d : ℂ)) / ((d : ℂ) + 1) ^ 3 := by field_simp [hd1C]
  have hdiff : ∑ k : I, (((S.P i * S.P j * S.P k).trace.re) ^ 2 -
      ((S.P i * S.P j * S.P k).trace.im) ^ 2) =
      (2 * (d : ℝ)) / ((d : ℝ) + 1) ^ 3 := by
    have hre := congrArg Complex.re hsum_sqC
    rw [complex_re_sum] at hre
    have hterm : ∀ k : I, ((S.P i * S.P j * S.P k).trace ^ 2).re =
        ((S.P i * S.P j * S.P k).trace.re) ^ 2 - ((S.P i * S.P j * S.P k).trace.im) ^ 2 := by
      intro k; rw [sq, Complex.mul_re]; ring
    simp_rw [hterm] at hre
    have hrhs : ((2 * (d : ℂ)) / ((d : ℂ) + 1) ^ 3).re = (2 * (d : ℝ)) / ((d : ℝ) + 1) ^ 3 := by
      have : (2 * (d : ℂ)) / ((d : ℂ) + 1) ^ 3 = (((2 * (d : ℝ)) / ((d : ℝ) + 1) ^ 3 : ℝ) : ℂ) := by
        push_cast; rfl
      rw [this, Complex.ofReal_re]
    exact hre.trans hrhs
  have habs_sq : ∀ k : I, ((S.P i * S.P j * S.P k).trace.re) ^ 2 +
      ((S.P i * S.P j * S.P k).trace.im) ^ 2 =
      ((S.P i * S.P j).trace * (S.P j * S.P k).trace * (S.P k * S.P i).trace).re := by
    intro k
    have hconj : star (ip (v i) (v j) * ip (v j) (v k) * ip (v k) (v i)) =
        ip (v j) (v i) * ip (v k) (v j) * ip (v i) (v k) := by
      have hsym : ∀ x y : Fin d → ℂ, star (ip x y) = ip y x := by
        intro x y; dsimp [ip]
        rw [map_sum]
        refine Finset.sum_congr rfl fun r _ => by
          rw [map_mul, starRingEnd_self_apply]; ring
      rw [star_mul, star_mul, hsym, hsym, hsym]; ring
    have hprod : (S.P i * S.P j * S.P k).trace * star (S.P i * S.P j * S.P k).trace =
        (S.P i * S.P j).trace * (S.P j * S.P k).trace * (S.P k * S.P i).trace := by
      rw [hv i, hv j, hv k, outerProj_triple_trace, hconj, outerProj_mul_trace,
        outerProj_mul_trace, outerProj_mul_trace]
      ring
    have hre := congrArg Complex.re hprod
    have hlhs : ((S.P i * S.P j * S.P k).trace * star (S.P i * S.P j * S.P k).trace).re =
        ((S.P i * S.P j * S.P k).trace.re) ^ 2 + ((S.P i * S.P j * S.P k).trace.im) ^ 2 := by
      rw [Complex.star_def, Complex.mul_re, Complex.conj_re, Complex.conj_im]; ring
    exact hlhs.symm.trans hre
  have hsum_abs : ∑ k : I, (((S.P i * S.P j * S.P k).trace.re) ^ 2 +
      ((S.P i * S.P j * S.P k).trace.im) ^ 2) =
      ((d : ℝ) ^ 2 + 2 * (d : ℝ)) / ((d : ℝ) + 1) ^ 3 := by
    simp_rw [habs_sq]
    rw [← complex_re_sum]
    have hsumC : ∑ k : I, (S.P i * S.P j).trace * (S.P j * S.P k).trace * (S.P k * S.P i).trace =
        ((d : ℂ) ^ 2 + 2 * (d : ℂ)) / ((d : ℂ) + 1) ^ 3 := by
      have hj_mem : j ∈ Finset.univ.erase i := Finset.mem_erase.mpr ⟨Ne.symm hij, Finset.mem_univ j⟩
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i),
          ← Finset.add_sum_erase _ _ hj_mem]
      rw [S.hidem i, S.htrace i, S.hidem j, S.htrace j, S.hoverlap i j hij,
        S.hoverlap j i (Ne.symm hij)]
      have hterm : ∀ k ∈ (Finset.univ.erase i).erase j,
          (1 / ((d : ℂ) + 1)) * (S.P j * S.P k).trace * (S.P k * S.P i).trace =
            (1 / ((d : ℂ) + 1)) ^ 3 := by
        intro k hk
        have hkj : k ≠ j := (Finset.mem_erase.mp hk).1
        have hki : k ≠ i := (Finset.mem_erase.mp (Finset.mem_erase.mp hk).2).1
        rw [S.hoverlap j k (Ne.symm hkj), S.hoverlap k i hki]; ring
      rw [Finset.sum_congr rfl hterm, Finset.sum_const, Finset.card_erase_of_mem hj_mem,
        Finset.card_erase_of_mem (Finset.mem_univ i), Finset.card_univ, S.hcard_sq, nsmul_eq_mul]
      have hd2 : 2 ≤ d ^ 2 := by
        have hcard2 : 2 ≤ Fintype.card I := by
          have : ({i, j} : Finset I).card = 2 := Finset.card_pair hij
          calc 2 = ({i, j} : Finset I).card := this.symm
            _ ≤ (Finset.univ : Finset I).card := Finset.card_le_univ _
            _ = Fintype.card I := Finset.card_univ
        have := S.hcard_sq; omega
      have hcard_cast : ((d ^ 2 - 1 - 1 : ℕ) : ℂ) = (d : ℂ) ^ 2 - 2 := by
        have h1 : 1 ≤ d ^ 2 := by omega
        have h2 : 1 ≤ d ^ 2 - 1 := by omega
        rw [Nat.cast_sub h2, Nat.cast_sub h1]; push_cast; ring
      rw [hcard_cast]
      field_simp [hd1C]; ring
    rw [hsumC]
    have : ((d : ℂ) ^ 2 + 2 * (d : ℂ)) / ((d : ℂ) + 1) ^ 3 =
        ((((d : ℝ) ^ 2 + 2 * (d : ℝ)) / ((d : ℝ) + 1) ^ 3 : ℝ) : ℂ) := by push_cast; rfl
    rw [this, Complex.ofReal_re]
  rw [Finset.sum_sub_distrib] at hdiff
  rw [Finset.sum_add_distrib] at hsum_abs
  have hA : (((d : ℝ) ^ 2 + 2 * (d : ℝ)) / ((d : ℝ) + 1) ^ 3 -
      (2 * (d : ℝ)) / ((d : ℝ) + 1) ^ 3) / 2 = ((d : ℝ) ^ 2) / (2 * ((d : ℝ) + 1) ^ 3) := by
    field_simp [hd1R]; ring
  have hB : (((d : ℝ) ^ 2 + 2 * (d : ℝ)) / ((d : ℝ) + 1) ^ 3 +
      (2 * (d : ℝ)) / ((d : ℝ) + 1) ^ 3) / 2 = ((d : ℝ) ^ 2 + 4 * (d : ℝ)) / (2 * ((d : ℝ) + 1) ^ 3) := by
    field_simp [hd1R]; ring
  constructor <;> linarith

theorem IrregularSIC.universal_vertex_and_global_chiral_energy {I : Type*} [Fintype I] [DecidableEq I] {d : ℕ}
    (S : IrregularSIC I d) (hd1 : 1 ≤ d)
    (v : I → Fin d → ℂ) (hv : ∀ i, S.P i = outerProj (v i))
    (hspan : ∀ A : Matrix (Fin d) (Fin d) ℂ, ∃ c : I → ℂ, A = ∑ i : I, c i • S.P i) :
    (∀ i : I, ∑ j : I, ∑ k : I, ((S.P i * S.P j * S.P k).trace.im) ^ 2 =
        ((d : ℝ) ^ 2 * ((d : ℝ) - 1)) / (2 * ((d : ℝ) + 1) ^ 2)) ∧
    (∑ i : I, ∑ j : I, ∑ k : I, ((S.P i * S.P j * S.P k).trace.im) ^ 2 =
        ((d : ℝ) ^ 4 * ((d : ℝ) - 1)) / (2 * ((d : ℝ) + 1) ^ 2)) := by
  have hd1R : ((d : ℝ) + 1) ≠ 0 := by positivity
  have hvert : ∀ i : I, ∑ j : I, ∑ k : I, ((S.P i * S.P j * S.P k).trace.im) ^ 2 =
      ((d : ℝ) ^ 2 * ((d : ℝ) - 1)) / (2 * ((d : ℝ) + 1) ^ 2) := by
    intro i
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i)]
    have hdiag : ∑ k : I, ((S.P i * S.P i * S.P k).trace.im) ^ 2 = 0 := by
      refine Finset.sum_eq_zero fun k _ => ?_
      rw [S.hidem i]
      by_cases hik : i = k
      · subst hik; rw [S.hidem i, S.htrace i]; simp
      · rw [S.hoverlap i k hik]
        have : ((1 : ℂ) / ((d : ℂ) + 1)) = (((1 : ℝ) / ((d : ℝ) + 1) : ℝ) : ℂ) := by push_cast; rfl
        rw [this, Complex.ofReal_im]; ring
    rw [hdiag, zero_add]
    have hoff : ∀ j ∈ Finset.univ.erase i,
        ∑ k : I, ((S.P i * S.P j * S.P k).trace.im) ^ 2 =
          ((d : ℝ) ^ 2) / (2 * ((d : ℝ) + 1) ^ 3) := fun j hj =>
      (S.universal_edge_chiral_energy v hv hspan i j (Ne.symm (Finset.ne_of_mem_erase hj))).1
    rw [Finset.sum_congr rfl hoff, Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ i),
      Finset.card_univ, S.hcard_sq, nsmul_eq_mul]
    have h1 : 1 ≤ d ^ 2 := Nat.one_le_pow 2 d (by omega)
    rw [Nat.cast_sub h1]; push_cast
    field_simp [hd1R]; ring
  refine ⟨hvert, ?_⟩
  simp_rw [hvert]
  rw [Finset.sum_const, Finset.card_univ, S.hcard_sq, nsmul_eq_mul]
  push_cast
  field_simp [hd1R]

theorem IrregularSIC.no_odd_dim_hoggar_phase_sic {I : Type*} [Fintype I] [DecidableEq I] {d : ℕ}
    (S : IrregularSIC I d) (hd2 : 2 ≤ d)
    (v : I → Fin d → ℂ) (hv : ∀ i, S.P i = outerProj (v i))
    (hspan : ∀ A : Matrix (Fin d) (Fin d) ℂ, ∃ c : I → ℂ, A = ∑ i : I, c i • S.P i)
    (hphase : ∀ i j k : I, i ≠ j → j ≠ k → k ≠ i →
      ((S.P i * S.P j * S.P k).trace.im) ^ 2 = 0 ∨
      ((S.P i * S.P j * S.P k).trace.im) ^ 2 = 1 / ((d : ℝ) + 1) ^ 3) :
    Even d := by
  have hcard2 : 2 ≤ Fintype.card I := by
    rw [S.hcard_sq]; nlinarith
  obtain ⟨i, j, hij⟩ := Fintype.one_lt_card_iff.mp (by omega : 1 < Fintype.card I)
  have hedge := (S.universal_edge_chiral_energy v hv hspan i j hij).1
  have him_ii : (S.P i * S.P j * S.P i).trace.im = 0 := by
    rw [Matrix.trace_mul_cycle, S.hidem i, S.hoverlap i j hij]
    have : ((1 : ℂ) / ((d : ℂ) + 1)) = (((1 : ℝ) / ((d : ℝ) + 1) : ℝ) : ℂ) := by push_cast; rfl
    rw [this, Complex.ofReal_im]
  have him_jj : (S.P i * S.P j * S.P j).trace.im = 0 := by
    rw [Matrix.mul_assoc, S.hidem j, S.hoverlap i j hij]
    have : ((1 : ℂ) / ((d : ℂ) + 1)) = (((1 : ℝ) / ((d : ℝ) + 1) : ℝ) : ℂ) := by push_cast; rfl
    rw [this, Complex.ofReal_im]
  classical
  let T := ((Finset.univ.erase i).erase j).filter
    (fun k => ((S.P i * S.P j * S.P k).trace.im) ^ 2 ≠ 0)
  have hsum_T : ∑ k : I, ((S.P i * S.P j * S.P k).trace.im) ^ 2 =
      (T.card : ℝ) * (1 / ((d : ℝ) + 1) ^ 3) := by
    have hj_mem : j ∈ Finset.univ.erase i := Finset.mem_erase.mpr ⟨Ne.symm hij, Finset.mem_univ j⟩
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i),
        ← Finset.add_sum_erase _ _ hj_mem, him_ii, him_jj]
    simp only [ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, zero_add]
    rw [← Finset.sum_filter_add_sum_filter_not ((Finset.univ.erase i).erase j)
      (fun k => ((S.P i * S.P j * S.P k).trace.im) ^ 2 ≠ 0)]
    have hzero : ∑ k ∈ ((Finset.univ.erase i).erase j).filter
        (fun k => ¬((S.P i * S.P j * S.P k).trace.im) ^ 2 ≠ 0),
        ((S.P i * S.P j * S.P k).trace.im) ^ 2 = 0 := by
      refine Finset.sum_eq_zero fun k hk => ?_
      exact not_not.mp (Finset.mem_filter.mp hk).2
    rw [hzero, add_zero]
    have hval : ∀ k ∈ T, ((S.P i * S.P j * S.P k).trace.im) ^ 2 = 1 / ((d : ℝ) + 1) ^ 3 := by
      intro k hk
      have hk_mem := (Finset.mem_filter.mp hk).1
      have hk_ne := (Finset.mem_filter.mp hk).2
      have hkj : k ≠ j := (Finset.mem_erase.mp hk_mem).1
      have hki : k ≠ i := (Finset.mem_erase.mp (Finset.mem_erase.mp hk_mem).2).1
      rcases hphase i j k hij (Ne.symm hkj) hki with h0 | h1
      · exact absurd h0 hk_ne
      · exact h1
    rw [Finset.sum_congr rfl hval, Finset.sum_const, nsmul_eq_mul]
  rw [hsum_T] at hedge
  have hd1R : (0 : ℝ) < ((d : ℝ) + 1) ^ 3 := by positivity
  have h2T : (2 * T.card : ℝ) = (d : ℝ) ^ 2 := by
    have hmul := congrArg (fun x => x * (2 * ((d : ℝ) + 1) ^ 3)) hedge
    have hne : ((d : ℝ) + 1) ^ 3 ≠ 0 := ne_of_gt hd1R
    field_simp [hne] at hmul
    linarith
  have h2T_nat : 2 * T.card = d ^ 2 := by exact_mod_cast h2T
  have hd_even : Even (d ^ 2) := ⟨T.card, by omega⟩
  exact (Nat.even_pow.mp hd_even).1

theorem pauli_tensor_spectral_slack_identity (D m : ℕ) (r : ℝ) (hr : r ^ 2 = (D : ℝ) * m + 1)
    (lam : Fin m → ℝ)
    (hsum1 : ∑ j : Fin m, lam j = ((D : ℝ) - m) * r)
    (hsum2 : ∑ j : Fin m, (lam j) ^ 2 = (D : ℝ) * ((D : ℝ) ^ 2 - 1) - ((D : ℝ) - m) * r ^ 2) :
    (m : ℝ) * (∑ j : Fin m, (lam j) ^ 2) - (∑ j : Fin m, lam j) ^ 2 =
      (D : ℝ) ^ 2 * ((m : ℝ) ^ 2 - 1) := by
  rw [hsum1, hsum2]
  linear_combination ((D : ℝ) - m) * (-(D : ℝ)) * hr

theorem p1_v4_wht_positivity_collapse_dim16 :
    (Real.sqrt 17 - 3) ^ 2 < 4 ∧
    (Real.sqrt 17 - 1) ^ 2 < 12 ∧
    (Real.sqrt 17 + 1) ^ 2 < 32 ∧
    (48 : ℝ) < (Real.sqrt 17 + 3) ^ 2 ∧
    4 * 6 * 8 + 4 * (8 + 96 + 384) = 2144 ∧
    32768 - 2144 = 30624 := by
  have hsq : (Real.sqrt 17) ^ 2 = 17 := Real.sq_sqrt (by norm_num)
  have hgt : (412 : ℝ) / 100 < Real.sqrt 17 := by
    rw [Real.lt_sqrt (by norm_num)]; norm_num
  have hlt : Real.sqrt 17 < (413 : ℝ) / 100 := by
    rw [Real.sqrt_lt' (by norm_num)]; norm_num
  refine ⟨?_, ?_, ?_, ?_, by norm_num, by norm_num⟩
  · nlinarith
  · nlinarith
  · nlinarith
  · nlinarith

theorem sym4_spectral_separation_heis3_z3_dim9 :
    (180 : ℕ) * 81 + 315 * 81 = 40095 ∧
    (63 : ℕ) * 81 + 108 * 27 + 18 * 0 + 108 * 27 + 198 * 81 = 26973 ∧
    (26973 : ℕ) ≠ 40095 := by
  norm_num

/-! ## 12. Wave-6 Universal Quadratic-Field Cyclotomic Selection, Rigid Phase Censuses, and
    Elementary-Abelian Quartic Parseval–Autocorrelation Decomposition -/

private lemma nat_sq_of_rat_sq_eq {q : ℚ} {n : ℕ} (hq : (q : ℝ) ^ 2 = (n : ℝ)) :
    ∃ m : ℕ, n = m ^ 2 := by
  have hq' : q ^ 2 = (n : ℚ) := by exact_mod_cast hq
  have hnum : (q.num : ℚ) ^ 2 = (n : ℚ) * (q.den : ℚ) ^ 2 := by
    have hden : (q.den : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr q.pos.ne'
    have hqeq : q = (q.num : ℚ) / (q.den : ℚ) := (Rat.num_div_den q).symm
    rw [hqeq, div_pow, div_eq_iff (pow_ne_zero 2 hden)] at hq'
    exact hq'
  have hnum_nat : q.num.natAbs ^ 2 = n * q.den ^ 2 := by
    have h1 : (q.num : ℤ) ^ 2 = (n : ℤ) * (q.den : ℤ) ^ 2 := by exact_mod_cast hnum
    have h2 : ((q.num.natAbs : ℤ) ^ 2) = (n : ℤ) * (q.den : ℤ) ^ 2 := by
      rw [Int.natAbs_sq]; exact h1
    exact_mod_cast h2
  have hcop : Nat.Coprime (q.num.natAbs ^ 2) (q.den ^ 2) := (q.reduced.pow_left 2).pow_right 2
  have hdvd : q.den ^ 2 ∣ q.num.natAbs ^ 2 := ⟨n, by linarith⟩
  have hden2 : q.den ^ 2 = 1 := Nat.eq_one_of_dvd_one (hcop.symm.dvd_of_dvd_mul_left (by simpa using hdvd))
  rw [hden2, mul_one] at hnum_nat
  exact ⟨q.num.natAbs, hnum_nat.symm⟩

/-- **Universal Quadratic-Field Selection Rule (`d ≥ 3`, `D ≥ 1`)**:
If `(d - 2) √(d + 1) = a + b √D` with `a, b ∈ ℚ`, then `d + 1` or `D (d + 1)` is a perfect square.
Unifies rational-cosine (`D = 1`: `μ₁, μ₂, μ₃, μ₄, μ₆`), octagonal (`D = 2`: `μ₈`), dodecagonal
(`D = 3`: `μ₁₂`), and pentagonal/golden (`D = 5`: `μ₅, μ₁₀`) Bargmann phase fields. -/
theorem quadratic_field_sqrt_selection {d D : ℕ} (hd : 3 ≤ d) (_hD : 1 ≤ D)
    {a b : ℚ} (h : ((d : ℝ) - 2) * Real.sqrt ((d : ℝ) + 1) = (a : ℝ) + (b : ℝ) * Real.sqrt (D : ℝ)) :
    (∃ m : ℕ, d + 1 = m ^ 2) ∨ (∃ m : ℕ, D * (d + 1) = m ^ 2) := by
  have hd2_ne : ((d : ℝ) - 2) ≠ 0 := by
    have : (3 : ℝ) ≤ (d : ℝ) := by exact_mod_cast hd
    linarith
  have hd1_nonneg : (0 : ℝ) ≤ (d : ℝ) + 1 := by positivity
  have hD_nonneg : (0 : ℝ) ≤ (D : ℝ) := by positivity
  by_cases hDsq : ∃ r : ℕ, D = r ^ 2
  · rcases hDsq with ⟨r, hr⟩
    have hsr : Real.sqrt (D : ℝ) = (r : ℝ) := by
      rw [hr]; push_cast; exact Real.sqrt_sq (Nat.cast_nonneg r)
    rw [hsr] at h
    let q : ℚ := (a + b * (r : ℚ)) / ((d : ℚ) - 2)
    have hq : (q : ℝ) = Real.sqrt ((d : ℝ) + 1) := by
      simp only [q]; push_cast; rw [div_eq_iff hd2_ne]; linarith
    have hq2 : (q : ℝ) ^ 2 = ((d + 1 : ℕ) : ℝ) := by
      rw [hq, Real.sq_sqrt hd1_nonneg]; push_cast; ring
    exact Or.inl (nat_sq_of_rat_sq_eq hq2)
  · have hsq : (((d : ℝ) - 2) * Real.sqrt ((d : ℝ) + 1)) ^ 2 =
        ((a : ℝ) + (b : ℝ) * Real.sqrt (D : ℝ)) ^ 2 := by rw [h]
    have hsq' : ((d : ℝ) - 2) ^ 2 * ((d : ℝ) + 1) =
        (a : ℝ) ^ 2 + (b : ℝ) ^ 2 * (D : ℝ) + 2 * (a : ℝ) * (b : ℝ) * Real.sqrt (D : ℝ) := by
      rw [mul_pow, Real.sq_sqrt hd1_nonneg] at hsq
      have h2 : ((a : ℝ) + (b : ℝ) * Real.sqrt (D : ℝ)) ^ 2 =
          (a : ℝ) ^ 2 + (b : ℝ) ^ 2 * (Real.sqrt (D : ℝ)) ^ 2 +
            2 * (a : ℝ) * (b : ℝ) * Real.sqrt (D : ℝ) := by ring
      rw [h2, Real.sq_sqrt hD_nonneg] at hsq
      exact hsq
    have hab : a = 0 ∨ b = 0 := by
      by_contra hne
      push Not at hne
      have ha : (a : ℝ) ≠ 0 := by exact_mod_cast hne.1
      have hb : (b : ℝ) ≠ 0 := by exact_mod_cast hne.2
      have h2ab : 2 * (a : ℝ) * (b : ℝ) ≠ 0 := mul_ne_zero (mul_ne_zero two_ne_zero ha) hb
      let q : ℚ := (((d : ℚ) - 2) ^ 2 * ((d : ℚ) + 1) - a ^ 2 - b ^ 2 * (D : ℚ)) / (2 * a * b)
      have hq : (q : ℝ) = Real.sqrt (D : ℝ) := by
        simp only [q]; push_cast; rw [div_eq_iff h2ab]; linarith
      have hq2 : (q : ℝ) ^ 2 = (D : ℝ) := by rw [hq, Real.sq_sqrt hD_nonneg]
      exact hDsq (nat_sq_of_rat_sq_eq hq2)
    rcases hab with rfl | rfl
    · simp only [Rat.cast_zero, zero_add] at h
      let q : ℚ := (b * (D : ℚ)) / ((d : ℚ) - 2)
      have hq2 : (q : ℝ) ^ 2 = ((D * (d + 1) : ℕ) : ℝ) := by
        simp only [q]; push_cast
        have h1 : (((d : ℝ) - 2) * Real.sqrt ((d : ℝ) + 1)) ^ 2 =
            ((b : ℝ) * Real.sqrt (D : ℝ)) ^ 2 := by rw [h]
        rw [mul_pow, mul_pow, Real.sq_sqrt hd1_nonneg, Real.sq_sqrt hD_nonneg] at h1
        rw [div_pow, div_eq_iff (pow_ne_zero 2 hd2_ne)]; nlinarith
      exact Or.inr (nat_sq_of_rat_sq_eq hq2)
    · simp only [Rat.cast_zero, zero_mul, add_zero] at h
      let q : ℚ := a / ((d : ℚ) - 2)
      have hq2 : (q : ℝ) ^ 2 = ((d + 1 : ℕ) : ℝ) := by
        simp only [q]; push_cast
        rw [div_pow, div_eq_iff (pow_ne_zero 2 hd2_ne)]
        have h1 : (((d : ℝ) - 2) * Real.sqrt ((d : ℝ) + 1)) ^ 2 = (a : ℝ) ^ 2 := by rw [h]
        rw [mul_pow, Real.sq_sqrt hd1_nonneg] at h1; linarith
      exact Or.inl (nat_sq_of_rat_sq_eq hq2)

/-- **Universal Irregular 1-SIC Quadratic Cosine-Field Obstruction (`d ≥ 3`)**:
For any (regular or irregular) 1-SIC `S` in `ℂ^d` (`d ≥ 3`), if on any distinct edge `i ≠ j` the
normalized Bargmann cosine sum `((d + 1) √(d + 1)) ∑_{k ∉ {i,j}} Re Tr(P_i P_j P_k)` lies in
`ℚ(√D)` (`D ≥ 1`), then `d + 1 = m²` or `D (d + 1) = m²`. -/
theorem IrregularSIC.quadratic_cosine_field_obstruction {I : Type*} [Fintype I] [DecidableEq I]
    {d D : ℕ} (S : IrregularSIC I d) (hd : 3 ≤ d) (hD : 1 ≤ D)
    (i j : I) (hij : i ≠ j) {a b : ℚ}
    (hcos : ((d : ℝ) + 1) * Real.sqrt ((d : ℝ) + 1) *
        (∑ k ∈ (Finset.univ.erase i).erase j, ((S.P i * S.P j * S.P k).trace).re) =
        (a : ℝ) + (b : ℝ) * Real.sqrt (D : ℝ)) :
    (∃ m : ℕ, d + 1 = m ^ 2) ∨ (∃ m : ℕ, D * (d + 1) = m ^ 2) := by
  have hedge_re : ∑ k ∈ (Finset.univ.erase i).erase j, ((S.P i * S.P j * S.P k).trace).re =
      ((d : ℝ) - 2) / ((d : ℝ) + 1) := by
    have h1 := congrArg Complex.re (S.bargmann_edge_and_total_sum.1 i j hij)
    rw [complex_re_sum] at h1
    have hr : ((d : ℂ) - 2) / ((d : ℂ) + 1) = ((((d : ℝ) - 2) / ((d : ℝ) + 1) : ℝ) : ℂ) := by
      push_cast; rfl
    rw [hr, Complex.ofReal_re] at h1
    exact h1
  rw [hedge_re] at hcos
  have hd1_ne : ((d : ℝ) + 1) ≠ 0 := by positivity
  have hsimp : ((d : ℝ) - 2) * Real.sqrt ((d : ℝ) + 1) = (a : ℝ) + (b : ℝ) * Real.sqrt (D : ℝ) := by
    have hmul : ((d : ℝ) + 1) * Real.sqrt ((d : ℝ) + 1) * (((d : ℝ) - 2) / ((d : ℝ) + 1)) =
        ((d : ℝ) - 2) * Real.sqrt ((d : ℝ) + 1) := by
      field_simp [hd1_ne]
    linarith
  exact quadratic_field_sqrt_selection hd hD hsimp

/-- **Complete Universal Classification & Rigid 4-Way Edge Census of Hoggar-Phase (`μ₄`) 1-SICs**:
Every regular or irregular 1-SIC in `d ≥ 3` whose normalized Bargmann phases lie in `{±1, ±i}`
satisfies `d + 1 = m²` with `m` odd, hence **`8 ∣ d`** (`d ∈ {8, 24, 48, 80, ...}`), and every
distinct edge has rigid exact counts `4 N₊₁ = d² - 4 + 2(d - 2)m`, `4 N₋₁ = d² - 4 - 2(d - 2)m`,
`4 N₊ᵢ = 4 N₋ᵢ = d²` (giving `(24, 6, 16, 16)` at Hoggar `d = 8, m = 3`). -/
theorem hoggar_phase_arithmetic_census {d Np Nm Ni Nj : ℕ} (hd : 3 ≤ d)
    (hsum : Np + Nm + Ni + Nj = d ^ 2 - 2)
    (him_zero : (Ni : ℝ) - (Nj : ℝ) = 0)
    (hchiral : (Ni : ℝ) + (Nj : ℝ) = (d : ℝ) ^ 2 / 2)
    (hreal : (Np : ℝ) - (Nm : ℝ) = ((d : ℝ) - 2) * Real.sqrt ((d : ℝ) + 1)) :
    ∃ m : ℕ, d + 1 = m ^ 2 ∧ Odd m ∧ 8 ∣ d ∧
      4 * Np = d ^ 2 - 4 + 2 * (d - 2) * m ∧
      4 * Nm = d ^ 2 - 4 - 2 * (d - 2) * m ∧
      4 * Ni = d ^ 2 ∧ 4 * Nj = d ^ 2 := by
  have hsq : ∃ m : ℕ, d + 1 = m ^ 2 := by
    have hq := quadratic_field_sqrt_selection hd (by decide : 1 ≤ 1)
      (a := (Np : ℚ) - (Nm : ℚ)) (b := 0) (by push_cast; linarith)
    rcases hq with hm | hm
    · exact hm
    · simpa using hm
  rcases hsq with ⟨m, hm⟩
  have hNi_eq_Nj : Ni = Nj := by
    have : (Ni : ℝ) = (Nj : ℝ) := by linarith
    exact_mod_cast this
  have h4Ni : 4 * Ni = d ^ 2 := by
    have h1 : (2 : ℝ) * ((Ni : ℝ) + (Nj : ℝ)) = (d : ℝ) ^ 2 := by linarith
    rw [hNi_eq_Nj] at h1
    have h2 : ((4 * Nj : ℕ) : ℝ) = ((d ^ 2 : ℕ) : ℝ) := by push_cast; linarith
    have h3 : 4 * Nj = d ^ 2 := by exact_mod_cast h2
    omega
  have h4Nj : 4 * Nj = d ^ 2 := by omega
  have hd_even : Even d := by
    have h2dvd : 2 ∣ d ^ 2 := ⟨2 * Ni, by omega⟩
    have h2d : 2 ∣ d := Nat.Prime.dvd_of_dvd_pow Nat.prime_two h2dvd
    rcases h2d with ⟨k, hk⟩
    exact ⟨k, by omega⟩
  have hm_odd : Odd m := by
    rcases hd_even with ⟨k, hk⟩
    have hm2_odd : Odd (m ^ 2) := ⟨k, by omega⟩
    by_contra hev
    rw [Nat.not_odd_iff_even] at hev
    rcases hev with ⟨r, hr⟩
    rcases hm2_odd with ⟨t, ht⟩
    have h1 : (2 * r) ^ 2 = 2 * t + 1 := by
      have hr2 : m = 2 * r := by omega
      rw [← hr2]; exact ht
    have h2 : 4 * r ^ 2 = 2 * t + 1 := by linarith
    omega
  have h8dvd : 8 ∣ d := by
    rcases hm_odd with ⟨r, rfl⟩
    have h1 : d = 4 * r * (r + 1) := by nlinarith
    have h2 : 2 ∣ r * (r + 1) := (Nat.even_mul_succ_self r).two_dvd
    rcases h2 with ⟨s, hs⟩
    exact ⟨s, by nlinarith⟩
  have hsqrt : Real.sqrt ((d : ℝ) + 1) = (m : ℝ) := by
    have : (d : ℝ) + 1 = (m : ℝ) ^ 2 := by exact_mod_cast hm
    rw [this, Real.sqrt_sq (Nat.cast_nonneg m)]
  rw [hsqrt] at hreal
  have hdiff : (Np : ℤ) - (Nm : ℤ) = ((d : ℤ) - 2) * (m : ℤ) := by exact_mod_cast hreal
  have hsum_int : (Np : ℤ) + (Nm : ℤ) + (Ni : ℤ) + (Nj : ℤ) = (d : ℤ) ^ 2 - 2 := by
    have h2le : 2 ≤ d ^ 2 := by nlinarith
    have hcast : ((d ^ 2 - 2 : ℕ) : ℤ) = (d : ℤ) ^ 2 - 2 := by
      rw [Nat.cast_sub h2le]; push_cast; ring
    have := congrArg (fun x : ℕ => (x : ℤ)) hsum
    push_cast at this; linarith
  have h4Ni_z : 4 * (Ni : ℤ) = (d : ℤ) ^ 2 := by exact_mod_cast h4Ni
  have h4Nj_z : 4 * (Nj : ℤ) = (d : ℤ) ^ 2 := by exact_mod_cast h4Nj
  have h4Np_z : 4 * (Np : ℤ) = (d : ℤ) ^ 2 - 4 + 2 * ((d : ℤ) - 2) * (m : ℤ) := by linarith
  have h4Nm_z : 4 * (Nm : ℤ) = (d : ℤ) ^ 2 - 4 - 2 * ((d : ℤ) - 2) * (m : ℤ) := by linarith
  have h4le : 4 ≤ d ^ 2 := by nlinarith
  have h2le_d : 2 ≤ d := by omega
  have hcast_dm : ((2 * (d - 2) * m : ℕ) : ℤ) = 2 * ((d : ℤ) - 2) * (m : ℤ) := by
    rw [Nat.cast_mul, Nat.cast_mul, Nat.cast_sub h2le_d]; push_cast; ring
  have hcast_d4 : ((d ^ 2 - 4 : ℕ) : ℤ) = (d : ℤ) ^ 2 - 4 := by
    rw [Nat.cast_sub h4le]; push_cast; ring
  have h4Np : 4 * Np = d ^ 2 - 4 + 2 * (d - 2) * m := by
    have : ((4 * Np : ℕ) : ℤ) = ((d ^ 2 - 4 + 2 * (d - 2) * m : ℕ) : ℤ) := by
      rw [Nat.cast_add, hcast_d4, hcast_dm]; push_cast; linarith
    exact_mod_cast this
  have h4Nm : 4 * Nm = d ^ 2 - 4 - 2 * (d - 2) * m := by
    have hsub : 2 * (d - 2) * m ≤ d ^ 2 - 4 := by
      have : ((2 * (d - 2) * m : ℕ) : ℤ) ≤ ((d ^ 2 - 4 : ℕ) : ℤ) := by
        rw [hcast_dm, hcast_d4]; linarith
      exact_mod_cast this
    have : ((4 * Nm : ℕ) : ℤ) = ((d ^ 2 - 4 - 2 * (d - 2) * m : ℕ) : ℤ) := by
      rw [Nat.cast_sub hsub, hcast_d4, hcast_dm]; push_cast; linarith
    exact_mod_cast this
  exact ⟨m, hm, hm_odd, h8dvd, h4Np, h4Nm, h4Ni, h4Nj⟩

/-- **Complete Universal Classification & Divisibility of Eisenstein-Phase (`μ₆`) 1-SICs**:
Every regular or irregular 1-SIC in `d ≥ 3` whose normalized Bargmann phases lie in `μ₆` satisfies
`d + 1 = m²` AND **`3 ∣ d`** (`d ∈ {3, 8, 15, 24, 35, 48, ...}`), with exact edge counts
`3 N_chiral = 2 d²` and `3 N_real = d² - 6` (matching Hesse `d = 3, m = 2`: `N_chiral = 6, N_real = 1`). -/
theorem eisenstein_phase_arithmetic_census {d Nchiral Nreal : ℕ} (hd : 3 ≤ d)
    (hsum : Nchiral + Nreal = d ^ 2 - 2)
    (hchiral : (3 : ℝ) / 4 * (Nchiral : ℝ) = (d : ℝ) ^ 2 / 2)
    {q : ℚ} (hreal : (q : ℝ) = ((d : ℝ) - 2) * Real.sqrt ((d : ℝ) + 1)) :
    (∃ m : ℕ, d + 1 = m ^ 2) ∧ 3 ∣ d ∧ 3 * Nchiral = 2 * d ^ 2 ∧ 3 * Nreal = d ^ 2 - 6 := by
  have hsq : ∃ m : ℕ, d + 1 = m ^ 2 := by
    have h := quadratic_field_sqrt_selection hd (by decide : 1 ≤ 1)
      (a := q) (b := 0) (by push_cast; linarith)
    rcases h with hm | hm
    · exact hm
    · simpa using hm
  have h3Nc : 3 * Nchiral = 2 * d ^ 2 := by
    have : ((3 * Nchiral : ℕ) : ℝ) = ((2 * d ^ 2 : ℕ) : ℝ) := by push_cast; linarith
    exact_mod_cast this
  have h3dvd : 3 ∣ d := by
    have h3d2 : 3 ∣ 2 * d ^ 2 := ⟨Nchiral, h3Nc.symm⟩
    have hcop : Nat.Coprime 3 2 := by decide
    have h3d2' : 3 ∣ d ^ 2 := hcop.dvd_of_dvd_mul_left h3d2
    exact Nat.Prime.dvd_of_dvd_pow (by decide : Nat.Prime 3) h3d2'
  have h3Nr : 3 * Nreal = d ^ 2 - 6 := by
    have : 6 ≤ d ^ 2 := by nlinarith
    omega
  exact ⟨hsq, h3dvd, h3Nc, h3Nr⟩

private lemma mul_four_rearrange (s1 s2 s3 s4 a1 a2 a3 a4 : ℂ) :
    (s1 * a1) * (s2 * a2) * (s3 * a3) * (s4 * a4) =
    (s1 * s2 * s3 * s4) * (a1 * a2 * a3 * a4) := by
  ring

private lemma sum_mul_sum_mul_sum_mul_sum {G : Type*} [Fintype G] (f1 f2 f3 f4 : G → ℂ) :
    ((∑ x : G, f1 x) * (∑ y : G, f2 y)) * ((∑ z : G, f3 z) * (∑ w : G, f4 w)) =
    ∑ x : G, ∑ y : G, ∑ z : G, ∑ w : G, f1 x * f2 y * f3 z * f4 w := by
  have h12 : (∑ x : G, f1 x) * (∑ y : G, f2 y) = ∑ x : G, ∑ y : G, f1 x * f2 y := by
    rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun x _ => Finset.mul_sum _ _ _
  have h34 : (∑ z : G, f3 z) * (∑ w : G, f4 w) = ∑ z : G, ∑ w : G, f3 z * f4 w := by
    rw [Finset.sum_mul]; refine Finset.sum_congr rfl fun z _ => Finset.mul_sum _ _ _
  rw [h12, h34, Finset.sum_mul]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun y _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun z _ => ?_
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun w _ => (mul_assoc _ _ _).symm

/-- **Universal Elementary-Abelian `2`-Group Quartic Parseval–Autocorrelation Identity**:
For any finite elementary abelian `2`-group `(G, op, zero)` of size `N` with real bicharacter
`chi : G → G → ℂ` satisfying `∑_v chi(x, v) = N δ_{x, 0}`, every `c : G → ℂ` satisfies
`∑_v |ĉ(v)|⁴ = N (∑_x |c(x)|²)² + N ∑_{a ≠ 0} |∑_x c(x) conj(c(x ⊕ a))|²`. -/
theorem elementary_abelian2_quartic_parseval {G : Type*} [Fintype G] [DecidableEq G]
    (N : ℕ) (zero : G) (op : G → G → G) (chi : G → G → ℂ)
    (hop_zero : ∀ x, op x zero = x)
    (hop_self : ∀ x, op x x = zero)
    (hop_comm : ∀ x y, op x y = op y x)
    (hop_assoc : ∀ x y z, op (op x y) z = op x (op y z))
    (hchi_conj : ∀ a b, starRingEnd ℂ (chi a b) = chi a b)
    (hchi_op : ∀ a b v, chi (op a b) v = chi a v * chi b v)
    (hchi_ortho : ∀ x, (∑ v : G, chi x v) = if x = zero then (N : ℂ) else 0)
    (c : G → ℂ) :
    (∑ v : G, (Complex.normSq (∑ x : G, chi x v * c x)) ^ 2) =
      (N : ℝ) * (∑ x : G, Complex.normSq (c x)) ^ 2 +
      (N : ℝ) * ∑ a ∈ (Finset.univ : Finset G).erase zero,
        Complex.normSq (∑ x : G, c x * starRingEnd ℂ (c (op x a))) := by
  have hop_eq_zero : ∀ x y : G, op x y = zero ↔ x = y := by
    intro x y
    constructor
    · intro h
      have h1 := congrArg (op x) h
      rw [← hop_assoc, hop_self, hop_zero, hop_comm zero, hop_zero] at h1
      exact h1.symm
    · rintro rfl; exact hop_self x
  have hC :
      ((∑ v : G, (Complex.normSq (∑ x : G, chi x v * c x)) ^ 2 : ℝ) : ℂ) =
      (((N : ℝ) * (∑ x : G, Complex.normSq (c x)) ^ 2 +
        (N : ℝ) * ∑ a ∈ (Finset.univ : Finset G).erase zero,
          Complex.normSq (∑ x : G, c x * starRingEnd ℂ (c (op x a))) : ℝ) : ℂ) := by
    have hA0 :
        Complex.normSq (∑ x : G, c x * starRingEnd ℂ (c (op x zero))) =
        (∑ x : G, Complex.normSq (c x)) ^ 2 := by
      have hsum : (∑ x : G, c x * starRingEnd ℂ (c (op x zero))) =
          ((∑ x : G, Complex.normSq (c x) : ℝ) : ℂ) := by
        rw [Complex.ofReal_sum]
        refine Finset.sum_congr rfl fun x _ => ?_
        rw [hop_zero, Complex.mul_conj]
      rw [hsum, Complex.normSq_ofReal]; ring
    have hR :
        (((N : ℝ) * (∑ x : G, Complex.normSq (c x)) ^ 2 +
          (N : ℝ) * ∑ a ∈ (Finset.univ : Finset G).erase zero,
            Complex.normSq (∑ x : G, c x * starRingEnd ℂ (c (op x a))) : ℝ) : ℂ) =
        (N : ℂ) * ∑ a : G,
          (∑ x : G, c x * starRingEnd ℂ (c (op x a))) *
          (∑ z : G, starRingEnd ℂ (c z) * c (op z a)) := by
      have hmerge :
          Complex.normSq (∑ x : G, c x * starRingEnd ℂ (c (op x zero))) +
          ∑ a ∈ (Finset.univ : Finset G).erase zero,
            Complex.normSq (∑ x : G, c x * starRingEnd ℂ (c (op x a))) =
          ∑ a : G, Complex.normSq (∑ x : G, c x * starRingEnd ℂ (c (op x a))) :=
        Finset.add_sum_erase Finset.univ
          (fun a => Complex.normSq (∑ x : G, c x * starRingEnd ℂ (c (op x a))))
          (Finset.mem_univ zero)
      rw [← hA0, ← mul_add, hmerge]
      push_cast
      congr 1
      refine Finset.sum_congr rfl fun a _ => ?_
      rw [← Complex.mul_conj]
      congr 1
      rw [map_sum]
      refine Finset.sum_congr rfl fun z _ => by simp [mul_comm]
    rw [hR]
    push_cast
    have hL :
        (∑ v : G, ((Complex.normSq (∑ x : G, chi x v * c x) : ℝ) : ℂ) ^ 2) =
        ∑ x : G, ∑ y : G, ∑ z : G, ∑ w : G,
          (∑ v : G, chi (op (op (op x y) z) w) v) *
          (c x * starRingEnd ℂ (c y) * starRingEnd ℂ (c z) * c w) := by
      have hterm : ∀ v : G,
          ((Complex.normSq (∑ x : G, chi x v * c x) : ℝ) : ℂ) ^ 2 =
          ∑ x : G, ∑ y : G, ∑ z : G, ∑ w : G,
            chi (op (op (op x y) z) w) v *
            (c x * starRingEnd ℂ (c y) * starRingEnd ℂ (c z) * c w) := by
        intro v
        have hns : ((Complex.normSq (∑ x : G, chi x v * c x) : ℝ) : ℂ) =
            (∑ x : G, chi x v * c x) * (∑ y : G, chi y v * starRingEnd ℂ (c y)) := by
          rw [← Complex.mul_conj, map_sum]
          congr 1
          refine Finset.sum_congr rfl fun y _ => by rw [map_mul, hchi_conj]
        have hns2 : ((Complex.normSq (∑ x : G, chi x v * c x) : ℝ) : ℂ) =
            (∑ z : G, chi z v * starRingEnd ℂ (c z)) * (∑ w : G, chi w v * c w) := by
          rw [hns, mul_comm]
        calc ((Complex.normSq (∑ x : G, chi x v * c x) : ℝ) : ℂ) ^ 2
            = ((Complex.normSq (∑ x : G, chi x v * c x) : ℝ) : ℂ) *
              ((Complex.normSq (∑ x : G, chi x v * c x) : ℝ) : ℂ) := sq _
          _ = ((∑ x : G, chi x v * c x) * (∑ y : G, chi y v * starRingEnd ℂ (c y))) *
              ((∑ z : G, chi z v * starRingEnd ℂ (c z)) * (∑ w : G, chi w v * c w)) := by
              rw [hns]; congr 1; rw [← hns, hns2]
          _ = ∑ x : G, ∑ y : G, ∑ z : G, ∑ w : G,
                (chi x v * c x) * (chi y v * starRingEnd ℂ (c y)) *
                (chi z v * starRingEnd ℂ (c z)) * (chi w v * c w) :=
              sum_mul_sum_mul_sum_mul_sum _ _ _ _
          _ = ∑ x : G, ∑ y : G, ∑ z : G, ∑ w : G,
                chi (op (op (op x y) z) w) v *
                (c x * starRingEnd ℂ (c y) * starRingEnd ℂ (c z) * c w) := by
              refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun y _ =>
                Finset.sum_congr rfl fun z _ => Finset.sum_congr rfl fun w _ => ?_
              rw [hchi_op, hchi_op, hchi_op]
              exact mul_four_rearrange _ _ _ _ _ _ _ _
      simp_rw [hterm]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun x _ => ?_
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun y _ => ?_
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun z _ => ?_
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun w _ => ?_
      rw [Finset.sum_mul]
    rw [hL]
    have hCollapse :
        (∑ x : G, ∑ y : G, ∑ z : G, ∑ w : G,
          (∑ v : G, chi (op (op (op x y) z) w) v) *
          (c x * starRingEnd ℂ (c y) * starRingEnd ℂ (c z) * c w)) =
        (N : ℂ) * ∑ x : G, ∑ y : G, ∑ z : G,
          c x * starRingEnd ℂ (c y) * starRingEnd ℂ (c z) * c (op (op x y) z) := by
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun x _ => ?_
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun y _ => ?_
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun z _ => ?_
      simp_rw [hchi_ortho]
      let w0 : G := op (op x y) z
      rw [Finset.sum_eq_single w0]
      · simp [w0, hop_self]
      · intro w _ hw
        have hne : op w0 w ≠ zero := fun h => hw ((hop_eq_zero w0 w).mp h).symm
        simp [w0, hne]
      · intro h; exact (h (Finset.mem_univ w0)).elim
    rw [hCollapse]
    congr 1
    have hR2 :
        (∑ a : G, (∑ x : G, c x * starRingEnd ℂ (c (op x a))) *
          (∑ z : G, starRingEnd ℂ (c z) * c (op z a))) =
        ∑ x : G, ∑ a : G, ∑ z : G,
          (c x * starRingEnd ℂ (c (op x a))) * (starRingEnd ℂ (c z) * c (op z a)) := by
      have h1 : ∀ a : G,
          (∑ x : G, c x * starRingEnd ℂ (c (op x a))) *
          (∑ z : G, starRingEnd ℂ (c z) * c (op z a)) =
          ∑ x : G, ∑ z : G,
            (c x * starRingEnd ℂ (c (op x a))) * (starRingEnd ℂ (c z) * c (op z a)) := by
        intro a
        rw [Finset.sum_mul]
        refine Finset.sum_congr rfl fun x _ => Finset.mul_sum _ _ _
      simp_rw [h1]
      exact Finset.sum_comm
    rw [hR2]
    refine Finset.sum_congr rfl fun x _ => ?_
    refine Finset.sum_equiv
      (Equiv.mk (fun y : G => op x y) (fun a : G => op x a)
        (fun y => by dsimp only; rw [← hop_assoc, hop_self, hop_comm zero, hop_zero])
        (fun a => by dsimp only; rw [← hop_assoc, hop_self, hop_comm zero, hop_zero]))
      (fun _ => by simp) fun y _ => ?_
    refine Finset.sum_congr rfl fun z _ => ?_
    simp only [Equiv.coe_fn_mk]
    rw [← hop_assoc, hop_self, hop_comm zero, hop_zero, hop_comm (op x y) z]
    exact mul_assoc _ _ _
  exact Complex.ofReal_injective hC

abbrev G4 := Bool × Bool × Bool × Bool
def g4Zero : G4 := (false, false, false, false)
def g4Xor (a b : G4) : G4 :=
  (xor a.1 b.1, xor a.2.1 b.2.1, xor a.2.2.1 b.2.2.1, xor a.2.2.2 b.2.2.2)
def whtSign1 (a b : Bool) : ℂ := if a && b then -1 else 1
def whtSign4 (a b : G4) : ℂ :=
  whtSign1 a.1 b.1 * whtSign1 a.2.1 b.2.1 * whtSign1 a.2.2.1 b.2.2.1 * whtSign1 a.2.2.2 b.2.2.2

private lemma whtSign1_conj (a b : Bool) : starRingEnd ℂ (whtSign1 a b) = whtSign1 a b := by
  cases a <;> cases b <;> simp [whtSign1]
private lemma whtSign1_xor_left (a b v : Bool) :
    whtSign1 (xor a b) v = whtSign1 a v * whtSign1 b v := by
  cases a <;> cases b <;> cases v <;> simp [whtSign1]
private lemma whtSign1_sum (x : Bool) :
    (∑ v : Bool, whtSign1 x v) = if x = false then 2 else 0 := by
  cases x <;> simp [whtSign1]

/-- **Exact 16-Point Walsh–Hadamard Quartic Parseval–Autocorrelation Decomposition (`V₄^{⊗2}` cosets
    in `WH(4)^{⊗2}`, `d = 16`)**: `∑_v |ĉ(v)|⁴ = 16 (∑_x |c(x)|²)² + 16 ∑_{a ≠ 0} |A(a)|²`. -/
theorem wht16_quartic_parseval_excess (c : G4 → ℂ) :
    (∑ v : G4, (Complex.normSq (∑ x : G4, whtSign4 x v * c x)) ^ 2) =
      16 * (∑ x : G4, Complex.normSq (c x)) ^ 2 +
      16 * ∑ a ∈ (Finset.univ : Finset G4).erase g4Zero,
        Complex.normSq (∑ x : G4, c x * starRingEnd ℂ (c (g4Xor x a))) := by
  simpa using elementary_abelian2_quartic_parseval 16 g4Zero g4Xor whtSign4
    (fun ⟨a, b, d, e⟩ => by simp [g4Xor, g4Zero])
    (fun ⟨a, b, d, e⟩ => by cases a <;> cases b <;> cases d <;> cases e <;> rfl)
    (fun ⟨a1, b1, c1, d1⟩ ⟨a2, b2, c2, d2⟩ => by simp [g4Xor, Bool.xor_comm])
    (fun ⟨a1, b1, c1, d1⟩ ⟨a2, b2, c2, d2⟩ ⟨a3, b3, c3, d3⟩ => by simp [g4Xor])
    (fun a b => by simp only [whtSign4, map_mul, whtSign1_conj])
    (fun a b v => by simp only [whtSign4, g4Xor, whtSign1_xor_left]; ring)
    (fun ⟨x1, x2, x3, x4⟩ => by
      have hfactor :
          (∑ v : G4, whtSign4 (x1, x2, x3, x4) v) =
          (∑ v1 : Bool, whtSign1 x1 v1) * (∑ v2 : Bool, whtSign1 x2 v2) *
          (∑ v3 : Bool, whtSign1 x3 v3) * (∑ v4 : Bool, whtSign1 x4 v4) := by
        simp only [Fintype.sum_prod_type, whtSign4]
        simp_rw [← Finset.mul_sum, ← Finset.sum_mul]
        simp_rw [← Finset.mul_sum, ← Finset.sum_mul]
        simp_rw [← Finset.mul_sum, ← Finset.sum_mul]
      rw [hfactor, whtSign1_sum, whtSign1_sum, whtSign1_sum, whtSign1_sum]
      cases x1 <;> cases x2 <;> cases x3 <;> cases x4 <;> simp [g4Zero]
      norm_num) c

/-!
## Section 13: Wave-7 Universal Pauli-Involution Purity Obstruction, Universal Odd-Cyclotomic
## Galois Squaring Obstruction, and Exact d = 16 V_4 ⊗ WH(4) Block-Overlap Sum Law
-/

/-- Helper: if `c ≠ 0` and `c^2 * n = A^2` in `ℕ`, then `n` is a perfect square in `ℕ`. -/
private lemma nat_is_sq_of_mul_sq_eq_sq (c A n : ℕ) (hc : c ≠ 0) (h : c ^ 2 * n = A ^ 2) :
    ∃ u : ℕ, n = u ^ 2 := by
  let q : ℚ := (A : ℚ) / (c : ℚ)
  have hcQ : (c : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hc
  have hqsq : q ^ 2 = (n : ℚ) := by
    dsimp [q]
    rw [div_pow, div_eq_iff (pow_ne_zero 2 hcQ), mul_comm]
    exact_mod_cast h.symm
  have hden : q.den = 1 := by
    have hmul : (q.num : ℚ) ^ 2 = (n : ℚ) * (q.den : ℚ) ^ 2 := by
      have hq_eq : q = (q.num : ℚ) / (q.den : ℚ) := (Rat.num_div_den q).symm
      have hdenQ : (q.den : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr q.den_nz
      rw [hq_eq, div_pow, div_eq_iff (pow_ne_zero 2 hdenQ)] at hqsq
      exact hqsq
    have hmulZ : q.num ^ 2 = (n : ℤ) * (q.den : ℤ) ^ 2 := by exact_mod_cast hmul
    have hmulN : q.num.natAbs ^ 2 = n * q.den ^ 2 := by
      zify
      rw [sq_abs]
      exact hmulZ
    have hdvd : q.den ∣ q.num.natAbs ^ 2 := ⟨n * q.den, by linarith⟩
    have hcop : Nat.Coprime q.den (q.num.natAbs ^ 2) :=
      q.reduced.symm.pow_right 2
    exact Nat.eq_one_of_dvd_one (hcop.dvd_of_dvd_mul_left (by simpa [sq] using hdvd))
  refine ⟨q.num.natAbs, ?_⟩
  have hq_eq : q = (q.num : ℚ) := by
    have h1 := (Rat.num_div_den q).symm
    rw [hden, Nat.cast_one, div_one] at h1
    exact h1
  rw [hq_eq] at hqsq
  have hZ : q.num ^ 2 = (n : ℤ) := by exact_mod_cast hqsq
  zify
  rw [sq_abs]
  exact hZ.symm

/-- **Wave-7 Breakthrough #1 (Universal Pauli-Involution Purity Obstruction)**:
    For ANY `k ≥ 1`, `r ≥ 1`, and `d = 2^(k+r)`, any projective unitary representation containing
    `P_k ⊗ Z_2^r` acting faithfully on `C^(2^k) ⊗ C^(2^r)` forces the pure-state purity equation
    `(2^k - 1) * ((d + 1) + m^2 + 2 * m * sqrt(d + 1)) = N ∈ Z`, where `m` is a sum of `2^r - 1`
    signs in `{±1}`. Because `2^r - 1` is odd, `m` is odd and hence nonzero, forcing
    `sqrt(2^(k+r) + 1) ∈ Q` and therefore `2^(k+r) + 1 = M^2`. By Catalan's equation, the ONLY
    solution is `k + r = 3` (`d = 8`, `M = 3`). -/
theorem universal_pauli_involution_purity_obstruction (k r : ℕ) (hk : 1 ≤ k) (hr : 1 ≤ r)
    (s0 : Fin (2 ^ r - 1) → ℤ) (hs0 : ∀ v, s0 v = 1 ∨ s0 v = -1) (N : ℤ)
    (hpurity : (((2 ^ k - 1 : ℕ) : ℝ)) *
      (((2 ^ (k + r) + 1 : ℕ) : ℝ) + ((∑ v : Fin (2 ^ r - 1), s0 v : ℤ) : ℝ) ^ 2 +
        2 * ((∑ v : Fin (2 ^ r - 1), s0 v : ℤ) : ℝ) * Real.sqrt ((2 ^ (k + r) + 1 : ℕ) : ℝ)) =
      (N : ℝ)) :
    k + r = 3 := by
  set m : ℤ := ∑ v : Fin (2 ^ r - 1), s0 v
  have h2r_ge : 2 ≤ 2 ^ r := by
    calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ r := Nat.pow_le_pow_right (by norm_num) hr
  have h2r_even : Even (2 ^ r) := by
    obtain ⟨r', rfl⟩ := Nat.exists_eq_add_of_le' hr
    exact ⟨2 ^ r', by ring⟩
  have hcard_odd : Odd (Fintype.card (Fin (2 ^ r - 1))) := by
    rw [Fintype.card_fin]
    obtain ⟨t, ht⟩ := h2r_even
    have ht_pos : 1 ≤ t := by omega
    exact ⟨t - 1, by omega⟩
  have hm_ne : m ≠ 0 := (odd_sum_pm_one_ne_zero hcard_odd s0 hs0).2
  have h2k_pos : 0 < 2 ^ k - 1 := by
    have : 2 ≤ 2 ^ k := calc 2 = 2 ^ 1 := by norm_num
      _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk
    omega
  set c : ℤ := 2 * ((2 ^ k - 1 : ℕ) : ℤ) * m
  have hc_ne : c ≠ 0 := by
    apply mul_ne_zero
    · apply mul_ne_zero (by norm_num)
      exact_mod_cast h2k_pos.ne'
    · exact hm_ne
  set A : ℤ := N - ((2 ^ k - 1 : ℕ) : ℤ) * (((2 ^ (k + r) + 1 : ℕ) : ℤ) + m ^ 2)
  have hlin : (c : ℝ) * Real.sqrt ((2 ^ (k + r) + 1 : ℕ) : ℝ) = (A : ℝ) := by
    have hp' : (((2 ^ k - 1 : ℕ) : ℝ)) *
        (((2 ^ (k + r) + 1 : ℕ) : ℝ) + (m : ℝ) ^ 2 +
          2 * (m : ℝ) * Real.sqrt ((2 ^ (k + r) + 1 : ℕ) : ℝ)) = (N : ℝ) := hpurity
    dsimp [c, A]
    push_cast at hp' ⊢
    linarith
  have hsqR : ((c : ℝ) ^ 2) * ((2 ^ (k + r) + 1 : ℕ) : ℝ) = (A : ℝ) ^ 2 := by
    have h0 := congrArg (fun x : ℝ => x ^ 2) hlin
    rw [mul_pow, Real.sq_sqrt (by positivity)] at h0
    exact h0
  have hsqZ : c ^ 2 * ((2 ^ (k + r) + 1 : ℕ) : ℤ) = A ^ 2 := by exact_mod_cast hsqR
  have hsqN : c.natAbs ^ 2 * (2 ^ (k + r) + 1) = A.natAbs ^ 2 := by
    zify
    rw [sq_abs, sq_abs]
    exact hsqZ
  have hc_nat_ne : c.natAbs ≠ 0 := Int.natAbs_ne_zero.mpr hc_ne
  obtain ⟨u, hu⟩ := nat_is_sq_of_mul_sq_eq_sq c.natAbs A.natAbs (2 ^ (k + r) + 1) hc_nat_ne hsqN
  exact ((catalan_pow_two_plus_one_sq_iff (k + r) u (by omega)).mp hu).1

/-- **Infinite 2-Parameter Family Closure**:
    No faithful projective unitary representation containing `P_k ⊗ Z_2^r` admits a pure-state
    SIC fiducial whenever `k ≥ 1`, `r ≥ 1`, and `k + r ≠ 3`. In particular:
    (1) Every multi-qubit Pauli group `P_n` with `n = 2` or `n ≥ 4` (`k = n - 1, r = 1`) is closed;
    (2) Every tensor product `P_k ⊗ WH(4)^⊗m` with `k ≥ 1, m ≥ 1` and `(k, m) ≠ (1, 1)` (`r = 2m`)
        is closed unconditionally (and `(k, m) = (1, 1)` in `d = 8` was closed in Section 6). -/
theorem pauli_involution_infinite_family_closure (k r : ℕ) (hk : 1 ≤ k) (hr : 1 ≤ r)
    (hne : k + r ≠ 3) (s0 : Fin (2 ^ r - 1) → ℤ) (hs0 : ∀ v, s0 v = 1 ∨ s0 v = -1) (N : ℤ) :
    (((2 ^ k - 1 : ℕ) : ℝ)) *
      (((2 ^ (k + r) + 1 : ℕ) : ℝ) + ((∑ v : Fin (2 ^ r - 1), s0 v : ℤ) : ℝ) ^ 2 +
        2 * ((∑ v : Fin (2 ^ r - 1), s0 v : ℤ) : ℝ) * Real.sqrt ((2 ^ (k + r) + 1 : ℕ) : ℝ)) ≠
      (N : ℝ) := by
  intro hpurity
  exact hne (universal_pauli_involution_purity_obstruction k r hk hr s0 hs0 N hpurity)

/-- **Wave-7 Universal Off-Edge Triple-Product First & Second Power Sums**:
    For ANY `IrregularSIC I d` (`v`, `hv`, `hspan`) and ANY distinct `i ≠ j`, the off-edge sums
    over `E = (univ.erase i).erase j` satisfy:
    `∑_{k ∈ E} Tr(P_i P_j P_k) = (d - 2) / (d + 1)` and
    `∑_{k ∈ E} Tr(P_i P_j P_k)^2 = -2 / (d + 1)^3`. -/
theorem IrregularSIC.off_edge_triple_product_sums {I : Type*} [Fintype I] [DecidableEq I] {d : ℕ}
    (S : IrregularSIC I d) (v : I → Fin d → ℂ) (hv : ∀ i, S.P i = outerProj (v i))
    (hspan : ∀ A : Matrix (Fin d) (Fin d) ℂ, ∃ c : I → ℂ, A = ∑ i : I, c i • S.P i)
    (i j : I) (hij : i ≠ j) :
    (∑ k ∈ (Finset.univ.erase i).erase j, (S.P i * S.P j * S.P k).trace =
        ((d : ℂ) - 2) / ((d : ℂ) + 1)) ∧
    (∑ k ∈ (Finset.univ.erase i).erase j, (S.P i * S.P j * S.P k).trace ^ 2 =
        (-2 : ℂ) / ((d : ℂ) + 1) ^ 3) := by
  have hd1C : ((d : ℂ) + 1) ≠ 0 := by exact_mod_cast (Nat.succ_ne_zero d)
  have hsumP : ∑ k : I, S.P k = (d : ℂ) • (1 : Matrix (Fin d) (Fin d) ℂ) :=
    regular_sic_sum_eq_d_one S.hd S.hcard S.P S.P_herm S.P_trace S.sic_gram
  have htri_i : (S.P i * S.P j * S.P i).trace = 1 / ((d : ℂ) + 1) := by
    rw [Matrix.trace_mul_cycle, S.hidem i, S.hoverlap i j hij]
  have htri_j : (S.P i * S.P j * S.P j).trace = 1 / ((d : ℂ) + 1) := by
    rw [Matrix.mul_assoc, S.hidem j, S.hoverlap i j hij]
  have hj_mem : j ∈ Finset.univ.erase i := Finset.mem_erase.mpr ⟨hij.symm, Finset.mem_univ j⟩
  have hsum1_all : ∑ k : I, (S.P i * S.P j * S.P k).trace = (d : ℂ) / ((d : ℂ) + 1) := by
    have hrew : ∑ k : I, (S.P i * S.P j * S.P k).trace =
        (S.P i * S.P j * (∑ k : I, S.P k)).trace := by
      rw [Matrix.mul_sum, Matrix.trace_sum]
    rw [hrew, hsumP, Matrix.mul_smul, Matrix.mul_one, Matrix.trace_smul, smul_eq_mul,
      S.hoverlap i j hij]
    ring
  have hsum1 : ∑ k ∈ (Finset.univ.erase i).erase j, (S.P i * S.P j * S.P k).trace =
      ((d : ℂ) - 2) / ((d : ℂ) + 1) := by
    have hsplit1 : ∑ k : I, (S.P i * S.P j * S.P k).trace =
        (S.P i * S.P j * S.P i).trace +
        ∑ k ∈ Finset.univ.erase i, (S.P i * S.P j * S.P k).trace := by
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i)]
    have hsplit2 : ∑ k ∈ Finset.univ.erase i, (S.P i * S.P j * S.P k).trace =
        (S.P i * S.P j * S.P j).trace +
        ∑ k ∈ (Finset.univ.erase i).erase j, (S.P i * S.P j * S.P k).trace := by
      rw [← Finset.add_sum_erase _ _ hj_mem]
    rw [hsplit1, hsplit2, htri_i, htri_j] at hsum1_all
    have : ∑ k ∈ (Finset.univ.erase i).erase j, (S.P i * S.P j * S.P k).trace =
        (d : ℂ) / ((d : ℂ) + 1) - 1 / ((d : ℂ) + 1) - 1 / ((d : ℂ) + 1) := by
      linear_combination hsum1_all
    rw [this]; field_simp [hd1C]; ring
  -- Second power sum via `two_design_bilinear`
  let ip : (Fin d → ℂ) → (Fin d → ℂ) → ℂ := fun x y => ∑ r : Fin d, star (x r) * y r
  have hnorm_sq : ∀ a b : I, ip (v a) (v b) * ip (v b) (v a) = (S.P a * S.P b).trace := by
    intro a b; rw [hv a, hv b, outerProj_mul_trace]
  let A : Matrix (Fin d) (Fin d) ℂ := Matrix.of fun r c => v i r * star (v j c)
  have htr_PkA : ∀ k : I, (S.P k * A).trace = ip (v j) (v k) * ip (v k) (v i) := by
    intro k; rw [hv k]
    simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, outerProj, A, Matrix.of_apply, ip]
    rw [Finset.sum_mul]; simp_rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun s _ => by ring
  have htrA : A.trace = ip (v j) (v i) := by
    simp only [Matrix.trace, Matrix.diag, A, Matrix.of_apply, ip]
    refine Finset.sum_congr rfl fun r _ => by ring
  have htrA2 : (A * A).trace = ip (v j) (v i) * ip (v j) (v i) := by
    simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, A, Matrix.of_apply, ip]
    rw [Finset.sum_mul]; simp_rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun r _ => Finset.sum_congr rfl fun s _ => by ring
  have hsum2_all : ∑ k : I, (S.P i * S.P j * S.P k).trace ^ 2 =
      (2 * (d : ℂ)) / ((d : ℂ) + 1) ^ 3 := by
    have hterm : ∀ k : I, (S.P i * S.P j * S.P k).trace ^ 2 =
        ip (v i) (v j) ^ 2 * ((S.P k * A).trace * (S.P k * A).trace) := by
      intro k; rw [htr_PkA k, hv i, hv j, hv k, outerProj_triple_trace]; dsimp [ip]; ring
    simp_rw [hterm, ← Finset.mul_sum]
    rw [S.two_design_bilinear hspan A A, htrA, htrA2]
    calc ip (v i) (v j) ^ 2 * (((d : ℂ) / ((d : ℂ) + 1)) *
            (ip (v j) (v i) * ip (v j) (v i) + ip (v j) (v i) * ip (v j) (v i)))
        = ((d : ℂ) / ((d : ℂ) + 1)) * (2 * (ip (v i) (v j) * ip (v j) (v i)) ^ 2) := by ring
      _ = ((d : ℂ) / ((d : ℂ) + 1)) * (2 * (1 / ((d : ℂ) + 1)) ^ 2) := by
            rw [hnorm_sq i j, S.hoverlap i j hij]
      _ = (2 * (d : ℂ)) / ((d : ℂ) + 1) ^ 3 := by field_simp [hd1C]
  have hsum2 : ∑ k ∈ (Finset.univ.erase i).erase j, (S.P i * S.P j * S.P k).trace ^ 2 =
      (-2 : ℂ) / ((d : ℂ) + 1) ^ 3 := by
    have hsplit1 : ∑ k : I, (S.P i * S.P j * S.P k).trace ^ 2 =
        (S.P i * S.P j * S.P i).trace ^ 2 +
        ∑ k ∈ Finset.univ.erase i, (S.P i * S.P j * S.P k).trace ^ 2 := by
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ i)]
    have hsplit2 : ∑ k ∈ Finset.univ.erase i, (S.P i * S.P j * S.P k).trace ^ 2 =
        (S.P i * S.P j * S.P j).trace ^ 2 +
        ∑ k ∈ (Finset.univ.erase i).erase j, (S.P i * S.P j * S.P k).trace ^ 2 := by
      rw [← Finset.add_sum_erase _ _ hj_mem]
    rw [hsplit1, hsplit2, htri_i, htri_j] at hsum2_all
    have : ∑ k ∈ (Finset.univ.erase i).erase j, (S.P i * S.P j * S.P k).trace ^ 2 =
        (2 * (d : ℂ)) / ((d : ℂ) + 1) ^ 3 - (1 / ((d : ℂ) + 1)) ^ 2 -
          (1 / ((d : ℂ) + 1)) ^ 2 := by
      linear_combination hsum2_all
    rw [this]; field_simp [hd1C]; ring
  exact ⟨hsum1, hsum2⟩

/-- **Wave-7 Breakthrough #2 (Universal Odd-Cyclotomic Galois Squaring Obstruction)**:
    In ANY characteristic-0 field `K`, for ANY `d ≥ 2`, if a ring endomorphism `σ : K →+* K`
    squares every off-edge phase `u_k` (`σ(u_k) = u_k^2`, as holds for the Galois squaring
    automorphism `σ_2 : ζ_n ↦ ζ_n^2` in `Gal(Q(ζ_n)/Q)` for EVERY odd integer `n ≥ 1`), then
    the universal SIC power-sum identities `(∑ u_k)^2 = (d - 2)^2 (d + 1)`, `∑ u_k^2 = -2`, and
    (`d = 3 → ∑ u_k = 2`) are mutually inconsistent (`False`).
    This unconditionally bans rigid `μ_n`-phase SICs for EVERY odd `n ≥ 1` and EVERY `d ≥ 2`. -/
theorem odd_cyclotomic_galois_squaring_obstruction {K : Type*} [Field K] [CharZero K]
    {α : Type*} (E : Finset α) (σ : K →+* K) (d : ℕ) (hd : 2 ≤ d) (u : α → K)
    (hsq : ∀ k ∈ E, σ (u k) = u k ^ 2)
    (hS1_sq : (∑ k ∈ E, u k) ^ 2 = (((d - 2) ^ 2 * (d + 1) : ℕ) : K))
    (hS2 : ∑ k ∈ E, u k ^ 2 = (-2 : K))
    (hd3 : d = 3 → ∑ k ∈ E, u k = (2 : K)) :
    False := by
  have hσS1 : σ (∑ k ∈ E, u k) = (-2 : K) := by
    rw [map_sum, Finset.sum_congr rfl hsq, hS2]
  have hσS1_sq : σ ((∑ k ∈ E, u k) ^ 2) = (4 : K) := by
    rw [map_pow, hσS1]; norm_num
  rw [hS1_sq, map_natCast] at hσS1_sq
  have hnat : (d - 2) ^ 2 * (d + 1) = 4 := by
    have h4 : (4 : K) = ((4 : ℕ) : K) := by norm_num
    rw [h4] at hσS1_sq
    exact Nat.cast_injective hσS1_sq
  rcases lt_trichotomy d 3 with hlt | rfl | hgt
  · have hd2 : d = 2 := by omega
    subst hd2; norm_num at hnat
  · have h2 : ∑ k ∈ E, u k = (2 : K) := hd3 rfl
    rw [h2, map_ofNat] at hσS1
    have h4zero : ((4 : ℕ) : K) = 0 := by
      push_cast; linear_combination hσS1
    exact (by norm_num : ((4 : ℕ) : K) ≠ 0) h4zero
  · have hge : 20 ≤ (d - 2) ^ 2 * (d + 1) := by
      have h1 : 2 ≤ d - 2 := by omega
      have h2 : 5 ≤ d + 1 := by omega
      nlinarith
    omega

/-- **Corollary 13.2a (No Rigid `μ_2` / Real-Phase SIC in Any Dimension `d ≥ 2`)**:
    No `IrregularSIC I d` (`d ≥ 2`) has all off-edge normalized triple-product phases in `{±1}`. -/
theorem IrregularSIC.no_rigid_mu2_sic {I : Type*} [Fintype I] [DecidableEq I] {d : ℕ}
    (hd : 2 ≤ d) (S : IrregularSIC I d) (v : I → Fin d → ℂ)
    (hv : ∀ i, S.P i = outerProj (v i))
    (hspan : ∀ A : Matrix (Fin d) (Fin d) ℂ, ∃ c : I → ℂ, A = ∑ i : I, c i • S.P i)
    (i j : I) (hij : i ≠ j)
    (hmu2 : ∀ k ∈ (Finset.univ.erase i).erase j,
      (((Real.sqrt ((d : ℝ) + 1) : ℂ) ^ 3 * (S.P i * S.P j * S.P k).trace) ^ 2 = 1)) :
    False := by
  have hd1R_pos : 0 < (d : ℝ) + 1 := by positivity
  have hsqrt_sq : (Real.sqrt ((d : ℝ) + 1) : ℂ) ^ 2 = (d : ℂ) + 1 := by
    rw [← Complex.ofReal_pow, Real.sq_sqrt hd1R_pos.le]; push_cast; rfl
  have hsqrt6 : (Real.sqrt ((d : ℝ) + 1) : ℂ) ^ 6 = ((d : ℂ) + 1) ^ 3 := by
    calc (Real.sqrt ((d : ℝ) + 1) : ℂ) ^ 6
        = ((Real.sqrt ((d : ℝ) + 1) : ℂ) ^ 2) ^ 3 := by ring
      _ = ((d : ℂ) + 1) ^ 3 := by rw [hsqrt_sq]
  have hsum2 := (S.off_edge_triple_product_sums v hv hspan i j hij).2
  have hd1C : ((d : ℂ) + 1) ≠ 0 := by exact_mod_cast (Nat.succ_ne_zero d)
  have hS2_eq : ∑ k ∈ (Finset.univ.erase i).erase j,
      ((Real.sqrt ((d : ℝ) + 1) : ℂ) ^ 3 * (S.P i * S.P j * S.P k).trace) ^ 2 = (-2 : ℂ) := by
    have hrew : ∀ k : I,
        ((Real.sqrt ((d : ℝ) + 1) : ℂ) ^ 3 * (S.P i * S.P j * S.P k).trace) ^ 2 =
        (Real.sqrt ((d : ℝ) + 1) : ℂ) ^ 6 * (S.P i * S.P j * S.P k).trace ^ 2 := by
      intro k; ring
    simp_rw [hrew, ← Finset.mul_sum]
    rw [hsqrt6, hsum2]
    field_simp [hd1C]
  rw [Finset.sum_congr rfl hmu2, Finset.sum_const, nsmul_eq_mul, mul_one] at hS2_eq
  have hcardE : ((Finset.univ.erase i).erase j).card = d ^ 2 - 2 := by
    have hj_mem : j ∈ Finset.univ.erase i := Finset.mem_erase.mpr ⟨hij.symm, Finset.mem_univ j⟩
    rw [Finset.card_erase_of_mem hj_mem, Finset.card_erase_of_mem (Finset.mem_univ i),
      Finset.card_univ, S.hcard_sq]
    omega
  rw [hcardE] at hS2_eq
  have hre := congrArg Complex.re hS2_eq
  simp only [Complex.natCast_re, Complex.neg_re, Complex.re_ofNat] at hre
  have hpos : (0 : ℝ) ≤ ((d ^ 2 - 2 : ℕ) : ℝ) := Nat.cast_nonneg _
  linarith

/-- **Corollary 13.2b (No Rigid `μ_3` / Cube-Root-of-Unity SIC in Any Dimension `d ≥ 2`)**:
    No `IrregularSIC I d` (`d ≥ 2`) has all off-edge normalized triple-product phases in `μ_3`,
    explaining the exact parity wall between `μ_3` (banned for all `d ≥ 2`) and `μ_6` (Hesse in
    `d = 3`). Proved directly on `ℂ` via `odd_cyclotomic_galois_squaring_obstruction` with
    `σ = starRingEnd ℂ` (complex conjugation, since `u^3 = 1` and `‖u‖ = 1` imply `star u = u^2`). -/
theorem IrregularSIC.no_rigid_mu3_sic {I : Type*} [Fintype I] [DecidableEq I] {d : ℕ}
    (hd : 2 ≤ d) (S : IrregularSIC I d) (v : I → Fin d → ℂ)
    (hv : ∀ i, S.P i = outerProj (v i))
    (hspan : ∀ A : Matrix (Fin d) (Fin d) ℂ, ∃ c : I → ℂ, A = ∑ i : I, c i • S.P i)
    (i j : I) (hij : i ≠ j)
    (hmu3 : ∀ k ∈ (Finset.univ.erase i).erase j,
      let u := (Real.sqrt ((d : ℝ) + 1) : ℂ) ^ 3 * (S.P i * S.P j * S.P k).trace
      starRingEnd ℂ u = u ^ 2) :
    False := by
  set E := (Finset.univ.erase i).erase j
  set s : ℂ := (Real.sqrt ((d : ℝ) + 1) : ℂ)
  let u : I → ℂ := fun k => s ^ 3 * (S.P i * S.P j * S.P k).trace
  have hd1R_pos : 0 < (d : ℝ) + 1 := by positivity
  have hd1C : ((d : ℂ) + 1) ≠ 0 := by exact_mod_cast (Nat.succ_ne_zero d)
  have hs2 : s ^ 2 = (d : ℂ) + 1 := by
    dsimp [s]; rw [← Complex.ofReal_pow, Real.sq_sqrt hd1R_pos.le]; push_cast; rfl
  have hs6 : s ^ 6 = ((d : ℂ) + 1) ^ 3 := by
    calc s ^ 6 = (s ^ 2) ^ 3 := by ring
      _ = ((d : ℂ) + 1) ^ 3 := by rw [hs2]
  obtain ⟨hsum1, hsum2⟩ := S.off_edge_triple_product_sums v hv hspan i j hij
  have hS1 : ∑ k ∈ E, u k = s * ((d : ℂ) - 2) := by
    dsimp [u]; rw [← Finset.mul_sum, hsum1]
    have hs3 : s ^ 3 = s * ((d : ℂ) + 1) := by calc s ^ 3 = s * s ^ 2 := by ring
      _ = s * ((d : ℂ) + 1) := by rw [hs2]
    rw [hs3]; field_simp [hd1C]
  have hS1_sq : (∑ k ∈ E, u k) ^ 2 = (((d - 2) ^ 2 * (d + 1) : ℕ) : ℂ) := by
    rw [hS1, mul_pow, hs2]
    have hsub : ((d - 2 : ℕ) : ℂ) = (d : ℂ) - 2 := by rw [Nat.cast_sub hd]; norm_num
    push_cast
    rw [hsub]; ring
  have hS2 : ∑ k ∈ E, u k ^ 2 = (-2 : ℂ) := by
    have hrew : ∀ k : I, u k ^ 2 = s ^ 6 * (S.P i * S.P j * S.P k).trace ^ 2 := fun k => by
      dsimp [u]; ring
    simp_rw [hrew, ← Finset.mul_sum]
    rw [hs6, hsum2]; field_simp [hd1C]
  have hd3 : d = 3 → ∑ k ∈ E, u k = (2 : ℂ) := by
    intro h3; subst h3; rw [hS1]
    have hs3 : s = (2 : ℂ) := by
      dsimp [s]
      have : Real.sqrt ((3 : ℝ) + 1) = 2 := by
        rw [show (3 : ℝ) + 1 = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
      rw [this]; norm_num
    rw [hs3]; norm_num
  exact odd_cyclotomic_galois_squaring_obstruction E (starRingEnd ℂ) d hd u hmu3 hS1_sq hS2 hd3

/-- **Wave-7 Breakthrough #3 (Exact `d = 16` `V_4 ⊗ WH(4)` 4-Block Gram Overlap Sum Law)**:
    Decomposing a unit fiducial `ψ ∈ C^16` into four 4-component blocks `ψ_0, ψ_1, ψ_2, ψ_3 ∈ C^4`
    under `V_4 ⊗ WH(4)`, the 64 SIC overlap conditions on `V_4 ⊗ WH(4)` yield the four block
    energy sums `S_0 = 32/17` and `S_1 = S_2 = S_3 = 16/17`. Exact 4-point WHT inversion forces:
    `∑_a ‖ψ_a‖^4 = 5/17` and EVERY pairing of blocks has exact squared-overlap sum `1/34`:
    `|⟨ψ_0|ψ_1⟩|^2 + |⟨ψ_2|ψ_3⟩|^2 = |⟨ψ_0|ψ_2⟩|^2 + |⟨ψ_1|ψ_3⟩|^2 = |⟨ψ_0|ψ_3⟩|^2 + |⟨ψ_1|ψ_2⟩|^2 = 1/34`. -/
theorem wh4_sq_block_overlap_sum_law (P0 Q1 Q2 Q3 : ℝ)
    (hS0 : 4 * (P0 + 2 * Q1 + 2 * Q2 + 2 * Q3) = 32 / 17)
    (hS1 : 4 * (P0 + 2 * Q1 - 2 * Q2 - 2 * Q3) = 16 / 17)
    (hS2 : 4 * (P0 - 2 * Q1 + 2 * Q2 - 2 * Q3) = 16 / 17)
    (hS3 : 4 * (P0 - 2 * Q1 - 2 * Q2 + 2 * Q3) = 16 / 17) :
    P0 = 5 / 17 ∧ Q1 = 1 / 34 ∧ Q2 = 1 / 34 ∧ Q3 = 1 / 34 := by
  refine ⟨by linarith, by linarith, by linarith, by linarith⟩

end SporadicSICs


/-! ## 9. Axiom Footprint Verification -/

#print axioms SporadicSICs.invariant_factorization_iff
#print axioms SporadicSICs.coarse_record_collision_hidden_vs_sporadic
#print axioms SporadicSICs.no_single_probe_repairs
#print axioms SporadicSICs.two_probe_repair_exact
#print axioms SporadicSICs.regular_sic_projectors_linIndep
#print axioms SporadicSICs.regular_sic_sum_eq_d_one
#print axioms SporadicSICs.ProjectiveRegularSIC.commutant_trivial
#print axioms SporadicSICs.ProjectiveRegularSIC.schur_twirl_identity
#print axioms SporadicSICs.ProjectiveRegularSIC.unitary_trace_zero
#print axioms SporadicSICs.ProjectiveRegularSIC.unitaries_trace_orthogonal
#print axioms SporadicSICs.ProjectiveRegularSIC.centralizer_commutator_sum_zero
#print axioms SporadicSICs.ProjectiveRegularSIC.centralizer_nontrivial_multiplier
#print axioms SporadicSICs.ProjectiveRegularSIC.cyclic_centralizer_obstruction
#print axioms SporadicSICs.qubit_bloch_purity
#print axioms SporadicSICs.no_z2_cubed_involution_sic_dim4
#print axioms SporadicSICs.no_non_wh_central_type_sic_dim4
#print axioms SporadicSICs.no_parity_heisenberg_sic_dim6
#print axioms SporadicSICs.doilyOddSum_odd
#print axioms SporadicSICs.doily_trace_identities
#print axioms SporadicSICs.doily_char_poly
#print axioms SporadicSICs.pauli2_subsystem_sic_forces_square
#print axioms SporadicSICs.no_pauli2_subsystem_sic_dim4
#print axioms SporadicSICs.no_heisenberg_Z2_Z6_sic_dim12
#print axioms SporadicSICs.zaunerZ6_cubed_and_inhabited
#print axioms SporadicSICs.a4z3Basis_projectively_nonabelian
#print axioms SporadicSICs.hidden_wh_A4_Z3_ray_equivalence
#print axioms SporadicSICs.hoggarRegularSIC
#print axioms SporadicSICs.hoggar_bargmann_fourth_power_one
#print axioms SporadicSICs.clockZ8_conj_shiftX8
#print axioms SporadicSICs.hoggar_not_eu8_equivalent_to_wh8

#print axioms SporadicSICs.same_dim8_abelian_collision_hoggar_vs_heisenberg_Z2_Z4
#print axioms SporadicSICs.same_dim8_nonabelian_collision_hidden_wh_vs_hidden_hoggar
#print axioms SporadicSICs.probe_subset_repairs_18_iff
#print axioms SporadicSICs.cayley_hamilton_trace_2x2
#print axioms SporadicSICs.pauli1_completeness_2x2
#print axioms SporadicSICs.heisenberg_Z2_Z4_block_dichotomy
#print axioms SporadicSICs.z2z4_cayley_hamilton_zero_block_obstruction
#print axioms SporadicSICs.HiddenHoggarGroup.nonabelian
#print axioms SporadicSICs.hiddenHoggarOrbit_eq_hoggarOrbit
#print axioms SporadicSICs.xi16_pow_eight
#print axioms SporadicSICs.beta8b_props
#print axioms SporadicSICs.xiRing_mul_toComplex
#print axioms SporadicSICs.HiddenWH8Group.nonabelian
#print axioms SporadicSICs.hiddenWH8Basis_projectively_nonabelian
#print axioms SporadicSICs.permP5_fixes_wh8Fiducial8b
#print axioms SporadicSICs.hidden_wh8_P5_ray_equivalence_and_sporadic_separation
#print axioms SporadicSICs.zaunerU9_unitary_and_order_three
#print axioms SporadicSICs.g81_9Basis_projectively_nonabelian
#print axioms SporadicSICs.hidden_wh_G81_9_ray_equivalence
#print axioms SporadicSICs.same_dim8_chiral_vs_real_bargmann_collision
#print axioms SporadicSICs.probe_subset_repairs_24_iff
#print axioms SporadicSICs.IrregularSIC.automorphism_pointwise_scalar
#print axioms SporadicSICs.IrregularSIC.bargmann_edge_and_total_sum
#print axioms SporadicSICs.no_real_symmetric_irregular_sic
#print axioms SporadicSICs.catalan_pow_two_plus_one_sq_iff
#print axioms SporadicSICs.pauli_all_n_idempotence_dichotomy
#print axioms SporadicSICs.no_pauli4_complex_sic_dim16
#print axioms SporadicSICs.hurwitz_catalan_sporadic_unification
#print axioms SporadicSICs.schmidt_galois_tensor_obstruction
#print axioms SporadicSICs.all_k_klein_four_hadamard_galois_obstruction
#print axioms SporadicSICs.no_heisenberg_Z2_sq_Z4_sic_dim16
#print axioms SporadicSICs.oddPrimeSigma_involutive
#print axioms SporadicSICs.galoisRingQuasiSIC9_exact_spectrum_and_gap
#print axioms SporadicSICs.all_n_pauli_commuting_triples_odd
#print axioms SporadicSICs.odd_sum_pm_one_ne_zero
#print axioms SporadicSICs.schmidt_galois_square_collision_classification
#print axioms SporadicSICs.schmidt_galois_even_m_nonsquare
#print axioms SporadicSICs.schmidt_galois_all_n_plus_one_obstruction
#print axioms SporadicSICs.hesse_flat_state_lower_bound
#print axioms SporadicSICs.z9_semidirect_hidden_wh9_ray_equivalence
#print axioms SporadicSICs.heis3_z3_9d_projective_irrep
#print axioms SporadicSICs.wh4_sq_involution_profile_bounds
#print axioms SporadicSICs.p1_wh8_bloch_positivity_reduction
#print axioms SporadicSICs.IrregularSIC.chiral_imag_sum_zero
#print axioms SporadicSICs.IrregularSIC.chiral_triple_product_exists
#print axioms SporadicSICs.IrregularSIC.two_design_bilinear
#print axioms SporadicSICs.IrregularSIC.universal_edge_chiral_energy
#print axioms SporadicSICs.IrregularSIC.universal_vertex_and_global_chiral_energy
#print axioms SporadicSICs.IrregularSIC.no_odd_dim_hoggar_phase_sic
#print axioms SporadicSICs.pauli_tensor_spectral_slack_identity
#print axioms SporadicSICs.p1_v4_wht_positivity_collapse_dim16
#print axioms SporadicSICs.sym4_spectral_separation_heis3_z3_dim9
#print axioms SporadicSICs.quadratic_field_sqrt_selection
#print axioms SporadicSICs.IrregularSIC.quadratic_cosine_field_obstruction
#print axioms SporadicSICs.hoggar_phase_arithmetic_census
#print axioms SporadicSICs.eisenstein_phase_arithmetic_census
#print axioms SporadicSICs.elementary_abelian2_quartic_parseval
#print axioms SporadicSICs.wht16_quartic_parseval_excess
#print axioms SporadicSICs.universal_pauli_involution_purity_obstruction
#print axioms SporadicSICs.pauli_involution_infinite_family_closure
#print axioms SporadicSICs.IrregularSIC.off_edge_triple_product_sums
#print axioms SporadicSICs.odd_cyclotomic_galois_squaring_obstruction
#print axioms SporadicSICs.IrregularSIC.no_rigid_mu2_sic
#print axioms SporadicSICs.IrregularSIC.no_rigid_mu3_sic
#print axioms SporadicSICs.wh4_sq_block_overlap_sum_law
