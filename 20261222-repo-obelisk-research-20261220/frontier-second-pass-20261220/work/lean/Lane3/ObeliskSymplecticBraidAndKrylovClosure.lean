import Mathlib.Tactic
import Mathlib.Data.ZMod.Basic
import DynamicPortMediatedWitnessing
import NoisyUseSynthesisAndImpurityBounds
import StatefulApprovalAutomaton
import ObeliskAlgorithmForcedSynthesis
import ObeliskFrontierDualityAndTransvection

set_option autoImplicit false

namespace Lane3.ObeliskSymplecticBraid

/-!
# Breakthrough 11 (Wave 7): Symplectic Common-Scalar Turn vs Obstruction, Centralizer Word-Code Compression, Gaussian-Rational Link Transport, Pooled-Row Krylov Flat-vs-Curved Dichotomy, Six-Strand Modular Fibonacci Artin Braid Laws, & Odd×Odd Binary Otherness Grid Recovery

Kernelizes six Wave-7 theorems uncovered by forcibly driving `obelisk-local`'s `witness_scalar`
(`_native/duality/scalar.py`), `witness_compiler` (`_native/duality/compiler.py`),
`core_link_transport` (`links.py`), `core_krylov` (`source_adapters.py:pair_readout`/`krylov`),
`dynamics` (`dynamics.py:_observability`), `core_fibonacci` (`source_adapters.py:fibonacci`),
`core_grid` (`source_adapters.py:grid`), and `core_compile`/`core_apply` (`core.py`) alongside
`obelisk-core` Steps 45–49:

1. **Symplectic Common-Scalar Turn vs Certified Subspace Obstruction
   (`symplectic_common_scalar_turn_and_obstruction_duality`):**
   Over `(Fin m → ZMod 2)` with a symmetric bilinear comparison form `B`:
   - Every valid common-scalar turn `(u, v)` (`⟨d, u⟩_B = 0`, `u ⊥ C`, `⟨d, v⟩_B = 0`, `v ⊥ M`, `⟨u, v⟩_B = 1`)
     defines `T(t) = t + u + ⟨v, t⟩_B • d` satisfying `T(T(t)) = t + d` (exact affine square root of
     `d`-translation), `T(t) ≠ t` (strictly fixed-point-free), `T(t + mv) = T(t) + mv` for all `mv ∈ M`,
     and `⟨c, T(t)⟩_B = ⟨c, t⟩_B` for all `c ∈ C` (when `C ⊆ d^⊥`).
   - Whenever every `u` silent on `{d} ∪ C` lies in `inF2Span (d :: moves)`, **no** valid common-scalar
     turn exists (`scalar.Obstruction`), certified concretely on the 4-bit symplectic space `rows = [2, 1, 8, 4]`.
2. **Strongly-Transitive Centralizer Word-Code Compression & Two-Slot Update Biconditional
   (`centralizer_word_code_compression_and_two_slot_update_iff`):**
   - On any finite nonempty set `X`, every self-map `f : X → X` commuting with a strongly transitive gate
     menu `G` is uniquely determined by a single value `f x₀` (free action) and is automatically a bijection.
   - For any quotient alphabet `Q` and commutative phase group `A`, `WordCode Q A = List Q × A` compresses
     `Fin L → (Q × A)` to `|A| · |Q|^L` states with associative concatenation, and a local gate `g`
     descends to slot-0 updates on length-2 words **iff** `g` commutes with every transfer `a₀ : A`,
     matching `witness_compiler` on `V₄` (`capacity = 4` vs CNOT collision `((2, 0), (0, 2))`).
3. **Gaussian-Rational `ℚ(i)` Determinant-Dual Link Transport & Unit-Modulus Hermitian Biconditional
   (`gaussian_link_determinant_dual_and_hermitian_biconditional`):**
   Over the exact Gaussian rationals `QGauss` (`a + b i`), proves `linkDual (A * B) = linkDual A * linkDual B`,
   `linkDual (linkDual M) = M`, Hermiticity preservation, exact `|det M|²` scaling between primal and dual
   Hermitian records, and the sharp biconditional `linkTransport (linkDual M) R = linkTransport M R ↔ |det M|² = 1`
   for every invertible `M` and nonzero `R`, instantiated on the Pythagorean link `diag((3 + 4i)/5, 1)`.
4. **Pooled-Row Krylov Lumpability & `pair_size = 2` Flat-vs-Curved Observability Dichotomy
   (`krylov_flat_vs_curved_pair_readout_observability`):**
   - Universal all-horizon indistinguishability whenever `S * P = P_read * S` (`closed_on_readings = true`).
   - On the 6-site `pair_size = 2` space, flat rates trap `pair2MuPlus = (1/2, 0, 1/2, 0, 0, 0)` and
     `pair2MuMinus = (0, 1, 0, 0, 0, 0)` at identical `(1/2, 1/2)` readings for **all** `m : ℕ`, whereas
     curved ring-pair rates separate them in `1` step (`(7/16, 9/16) ≠ (13/24, 11/24)`) and achieve full
     `6 × 6` Krylov invertibility over `ZMod 11` (`det = 4`).
5. **Six-Strand Modular Fibonacci Artin Braid Representation (`modular_fibonacci_six_strand_artin_braid_laws`):**
   Over **any** commutative ring `R` with `ψ ^ 2 + ψ = 1` and `r ^ 2 + ψ * r + 1 = 0` (realized over any
   field `𝔽` at `ψ = z + z⁻¹`, `r = -z⁻¹` for `z ≠ 1, z ^ 5 = 1`), proves exact generator inversion
   (`r_inv = -r - ψ`), `r ^ 5 = -1`, `r ^ 10 = 1`, all `6` far-commutativity relations, and all `4`
   Yang-Baxter braid identities `σ_i ∘ σ_{i+1} ∘ σ_i = σ_{i+1} ∘ σ_i ∘ σ_{i+1}`, plus concrete `(𝔽_{11}, z = 3)` match.
6. **Rectangular Endpoint Mismatch & Parity Otherness Grid Recovery Iff Odd×Odd & Compiled DAG Decoder
   (`binary_otherness_grid_parity_recovery_iff_odd_and_dag_eval`):**
   Proves for all `R ≥ 2, C ≥ 2` that binary endpoint mismatch grids `M_{i, j} = a_i + b_j` are uniquely
   determined by their row & column parities **iff** both `R` and `C` are odd (via the universal closed-form
   decoder `ρ_i + γ_j + ∑_k ρ_k = M_{i, j}`), exhibits the `3 × 3` ternary (`Fin 3`) collision, and certifies
   `core_compile` / `core_apply`'s compiled binary decision-DAG decoder across all `6` `Comp10.Approval` states.
-/

/-! ## Section 1: Symplectic Common-Scalar Turn vs Certified Subspace Obstruction (`witness_scalar`) -/

/-- Affine common-scalar turn `T(t) = t + u + ⟨v, t⟩_B • d` (`_native/duality/scalar.py:70`). -/
def commonScalarApply {m : ℕ} (B : Fin m → Fin m → ZMod 2)
    (d u v t : Fin m → ZMod 2) : Fin m → ZMod 2 :=
  fun i => t i + u i + ObeliskFrontier.sympForm B v t * d i

/-- Validity conditions for a common-scalar turn `(u, v)` with active shift `d`, move set `M`, and control set `C`. -/
def isValidCommonScalar {m : ℕ} (B : Fin m → Fin m → ZMod 2)
    (d : Fin m → ZMod 2) (M C : Set (Fin m → ZMod 2)) (u v : Fin m → ZMod 2) : Prop :=
  ObeliskFrontier.sympForm B d u = 0 ∧
  (∀ c ∈ C, ObeliskFrontier.sympForm B c u = 0) ∧
  ObeliskFrontier.sympForm B d v = 0 ∧
  (∀ mv ∈ M, ObeliskFrontier.sympForm B mv v = 0) ∧
  ObeliskFrontier.sympForm B u v = 1

/-- Explicit `𝔽₂`-linear span predicate `u = ∑_k coeff_k • gens[k]`. -/
def inF2Span {m : ℕ} (gens : List (Fin m → ZMod 2)) (u : Fin m → ZMod 2) : Prop :=
  ∃ coeff : Fin gens.length → ZMod 2,
    ∀ i : Fin m, u i = ∑ k : Fin gens.length, coeff k * (gens.get k) i

private lemma zmod2_add_self_w7 (a : ZMod 2) : a + a = 0 := by
  fin_cases a <;> decide

private lemma sympForm_symm_w7 {m : ℕ} (B : Fin m → Fin m → ZMod 2)
    (hB : ∀ i j : Fin m, B i j = B j i) (u v : Fin m → ZMod 2) :
    ObeliskFrontier.sympForm B u v = ObeliskFrontier.sympForm B v u := by
  unfold ObeliskFrontier.sympForm
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl ?_
  intro j _
  refine Finset.sum_congr rfl ?_
  intro i _
  rw [hB i j]
  ring

private lemma sympForm_add_left_w7 {m : ℕ} (B : Fin m → Fin m → ZMod 2)
    (u₁ u₂ v : Fin m → ZMod 2) :
    ObeliskFrontier.sympForm B (u₁ + u₂) v =
      ObeliskFrontier.sympForm B u₁ v + ObeliskFrontier.sympForm B u₂ v := by
  unfold ObeliskFrontier.sympForm
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl ?_
  intro i _
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl ?_
  intro j _
  dsimp
  ring

private lemma sympForm_add_right_w7 {m : ℕ} (B : Fin m → Fin m → ZMod 2)
    (u v₁ v₂ : Fin m → ZMod 2) :
    ObeliskFrontier.sympForm B u (v₁ + v₂) =
      ObeliskFrontier.sympForm B u v₁ + ObeliskFrontier.sympForm B u v₂ := by
  unfold ObeliskFrontier.sympForm
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl ?_
  intro i _
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl ?_
  intro j _
  dsimp
  ring

private lemma sympForm_smul_left_w7 {m : ℕ} (B : Fin m → Fin m → ZMod 2)
    (α : ZMod 2) (u v : Fin m → ZMod 2) :
    ObeliskFrontier.sympForm B (fun i => α * u i) v = α * ObeliskFrontier.sympForm B u v := by
  unfold ObeliskFrontier.sympForm
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl ?_
  intro i _
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl ?_
  intro j _
  ring

private lemma sympForm_smul_right_w7 {m : ℕ} (B : Fin m → Fin m → ZMod 2)
    (α : ZMod 2) (u v : Fin m → ZMod 2) :
    ObeliskFrontier.sympForm B u (fun j => α * v j) = α * ObeliskFrontier.sympForm B u v := by
  unfold ObeliskFrontier.sympForm
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl ?_
  intro i _
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl ?_
  intro j _
  ring

private lemma sympForm_sum_left_w7 {m n : ℕ} (B : Fin m → Fin m → ZMod 2)
    (f : Fin n → Fin m → ZMod 2) (v : Fin m → ZMod 2) :
    ObeliskFrontier.sympForm B (fun i => ∑ k : Fin n, f k i) v =
      ∑ k : Fin n, ObeliskFrontier.sympForm B (f k) v := by
  unfold ObeliskFrontier.sympForm
  trans (∑ i : Fin m, ∑ k : Fin n, ∑ j : Fin m, f k i * B i j * v j)
  · refine Finset.sum_congr rfl ?_
    intro i _
    trans (∑ j : Fin m, ∑ k : Fin n, f k i * B i j * v j)
    · refine Finset.sum_congr rfl ?_
      intro j _
      rw [Finset.sum_mul, Finset.sum_mul]
    · exact Finset.sum_comm
  · exact Finset.sum_comm

/-- Standard 4-bit symplectic form `rows = [2, 1, 8, 4]` from `witness_scalar` (`B = J₂ ⊕ J₂`). -/
def symp4Form : Fin 4 → Fin 4 → ZMod 2
  | 0 => ![0, 1, 0, 0]
  | 1 => ![1, 0, 0, 0]
  | 2 => ![0, 0, 0, 1]
  | 3 => ![0, 0, 1, 0]

/-- **Wave-7 Theorem 1 — Symplectic Common-Scalar Turn vs Certified Obstruction (`witness_scalar`)**:
    1. **Exact Affine Square Root of `+ d`, No Fixed Points, Move Commutation, & Control Preservation:**
       Every valid common-scalar turn `(u, v)` satisfies `T(T(t)) = t + d`, `T(t) ≠ t`,
       `T(t + mv) = T(t) + mv` (`mv ∈ M`), and `⟨c, T(t)⟩_B = ⟨c, t⟩_B` (`c ∈ C` with `⟨c, d⟩_B = 0`).
    2. **Certified Subspace Obstruction Soundness:** Whenever every `u` silent on `{d} ∪ C` lies in
       `inF2Span (d :: moves)`, no valid common-scalar turn `(u, v)` exists.
    3. **Concrete 4-Bit `obelisk-local` `witness_scalar` Receipts:**
       On `symp4Form` with `d = ![1,0,0,0]`, `M = {![0,0,1,0]}`, `C = {![0,0,0,1]}` yields the exact turn
       `(u = ![0,0,0,1], v = ![0,0,1,0])` mapping `[0,1,2,3] ↦ [8,9,10,11]`, whereas `moves = [e₂, e₃]`
       with `C = ∅` satisfies the subspace obstruction and has no common-scalar turn. -/
theorem symplectic_common_scalar_turn_and_obstruction_duality :
    (∀ {m : ℕ} (B : Fin m → Fin m → ZMod 2)
      (_hB_symm : ∀ i j : Fin m, B i j = B j i)
      (d : Fin m → ZMod 2) (M C : Set (Fin m → ZMod 2))
      (_hCd : ∀ c ∈ C, ObeliskFrontier.sympForm B c d = 0)
      (u v : Fin m → ZMod 2),
      isValidCommonScalar B d M C u v →
      (∀ t : Fin m → ZMod 2,
        commonScalarApply B d u v (commonScalarApply B d u v t) = t + d) ∧
      (∀ t : Fin m → ZMod 2, commonScalarApply B d u v t ≠ t) ∧
      (∀ mv ∈ M, ∀ t : Fin m → ZMod 2,
        commonScalarApply B d u v (t + mv) = commonScalarApply B d u v t + mv) ∧
      (∀ c ∈ C, ∀ t : Fin m → ZMod 2,
        ObeliskFrontier.sympForm B c (commonScalarApply B d u v t) =
          ObeliskFrontier.sympForm B c t)) ∧
    (∀ {m : ℕ} (B : Fin m → Fin m → ZMod 2)
      (d : Fin m → ZMod 2) (moves : List (Fin m → ZMod 2)) (C : Set (Fin m → ZMod 2)),
      (∀ u : Fin m → ZMod 2,
        ObeliskFrontier.sympForm B d u = 0 →
        (∀ c ∈ C, ObeliskFrontier.sympForm B c u = 0) →
        inF2Span (d :: moves) u) →
      ¬ ∃ u v : Fin m → ZMod 2,
        isValidCommonScalar B d {mv | mv ∈ moves} C u v) ∧
    (isValidCommonScalar symp4Form ![1, 0, 0, 0] {![0, 0, 1, 0]} {![0, 0, 0, 1]}
        ![0, 0, 0, 1] ![0, 0, 1, 0] ∧
     commonScalarApply symp4Form ![1, 0, 0, 0] ![0, 0, 0, 1] ![0, 0, 1, 0] ![0, 0, 0, 0] = ![0, 0, 0, 1] ∧
     commonScalarApply symp4Form ![1, 0, 0, 0] ![0, 0, 0, 1] ![0, 0, 1, 0] ![1, 0, 0, 0] = ![1, 0, 0, 1] ∧
     commonScalarApply symp4Form ![1, 0, 0, 0] ![0, 0, 0, 1] ![0, 0, 1, 0] ![0, 1, 0, 0] = ![0, 1, 0, 1] ∧
     commonScalarApply symp4Form ![1, 0, 0, 0] ![0, 0, 0, 1] ![0, 0, 1, 0] ![1, 1, 0, 0] = ![1, 1, 0, 1] ∧
     ¬ ∃ u v : Fin 4 → ZMod 2,
       isValidCommonScalar symp4Form ![1, 0, 0, 0] {![0, 0, 1, 0], ![0, 0, 0, 1]} ∅ u v) := by
  refine ⟨?_, ?_, ?_⟩
  · intro m B hB_symm d M C hCd u v hval
    rcases hval with ⟨hdu, hCu, hdv, hMv, huv⟩
    have hvu : ObeliskFrontier.sympForm B v u = 1 := by
      rw [sympForm_symm_w7 B hB_symm v u, huv]
    have hvd : ObeliskFrontier.sympForm B v d = 0 := by
      rw [sympForm_symm_w7 B hB_symm v d, hdv]
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro t
      have hvt : ObeliskFrontier.sympForm B v (commonScalarApply B d u v t) =
          ObeliskFrontier.sympForm B v t + 1 := by
        have hsplit : commonScalarApply B d u v t =
            (t + u) + (fun i => ObeliskFrontier.sympForm B v t * d i) := rfl
        rw [hsplit, sympForm_add_right_w7, sympForm_add_right_w7, sympForm_smul_right_w7]
        rw [hvu, hvd, mul_zero, add_zero]
      funext i
      dsimp [commonScalarApply]
      rw [hvt]
      calc t i + u i + ObeliskFrontier.sympForm B v t * d i + u i +
              (ObeliskFrontier.sympForm B v t + 1) * d i
          = t i + (u i + u i) + (ObeliskFrontier.sympForm B v t * d i +
              ObeliskFrontier.sympForm B v t * d i) + d i := by ring
        _ = t i + d i := by
            rw [zmod2_add_self_w7 (u i), zmod2_add_self_w7 (ObeliskFrontier.sympForm B v t * d i)]
            ring
    · intro t hfix
      have hu_eq : u = fun i => ObeliskFrontier.sympForm B v t * d i := by
        funext i
        have hi := congrFun hfix i
        dsimp [commonScalarApply] at hi
        calc u i = (t i + u i + ObeliskFrontier.sympForm B v t * d i) + t i +
                ObeliskFrontier.sympForm B v t * d i := by
              have h1 : t i + t i = 0 := zmod2_add_self_w7 (t i)
              have h2 : ObeliskFrontier.sympForm B v t * d i +
                  ObeliskFrontier.sympForm B v t * d i = 0 := zmod2_add_self_w7 _
              calc u i = u i + (t i + t i) + (ObeliskFrontier.sympForm B v t * d i +
                      ObeliskFrontier.sympForm B v t * d i) := by rw [h1, h2]; ring
                _ = (t i + u i + ObeliskFrontier.sympForm B v t * d i) + t i +
                      ObeliskFrontier.sympForm B v t * d i := by ring
          _ = t i + t i + ObeliskFrontier.sympForm B v t * d i := by rw [hi]
          _ = ObeliskFrontier.sympForm B v t * d i := by rw [zmod2_add_self_w7 (t i), zero_add]
      have h10 : (1 : ZMod 2) = 0 := by
        calc (1 : ZMod 2) = ObeliskFrontier.sympForm B u v := huv.symm
          _ = ObeliskFrontier.sympForm B (fun i => ObeliskFrontier.sympForm B v t * d i) v := by
              rw [← hu_eq]
          _ = ObeliskFrontier.sympForm B v t * ObeliskFrontier.sympForm B d v :=
              sympForm_smul_left_w7 B _ d v
          _ = 0 := by rw [hdv, mul_zero]
      exact absurd h10 (by decide)
    · intro mv hmv t
      have hvm : ObeliskFrontier.sympForm B v mv = 0 := by
        rw [sympForm_symm_w7 B hB_symm v mv, hMv mv hmv]
      have hvt : ObeliskFrontier.sympForm B v (t + mv) = ObeliskFrontier.sympForm B v t := by
        rw [sympForm_add_right_w7, hvm, add_zero]
      funext i
      dsimp [commonScalarApply]
      rw [hvt]
      ring
    · intro c hc t
      have hsplit : commonScalarApply B d u v t =
          (t + u) + (fun i => ObeliskFrontier.sympForm B v t * d i) := rfl
      rw [hsplit, sympForm_add_right_w7, sympForm_add_right_w7, sympForm_smul_right_w7]
      rw [hCu c hc, hCd c hc, mul_zero, add_zero, add_zero]
  · intro m B d moves C hspan ⟨u, v, hdu, hCu, hdv, hMv, huv⟩
    rcases hspan u hdu hCu with ⟨coeff, hu_eq⟩
    have hu_fun : u = fun i => ∑ k : Fin (d :: moves).length, coeff k * ((d :: moves).get k) i :=
      funext hu_eq
    have h0 : ObeliskFrontier.sympForm B u v = 0 := by
      rw [hu_fun, sympForm_sum_left_w7]
      refine Finset.sum_eq_zero ?_
      intro ⟨k, hk⟩ _
      rw [sympForm_smul_left_w7]
      cases k with
      | zero =>
        change coeff ⟨0, hk⟩ * ObeliskFrontier.sympForm B d v = 0
        rw [hdv, mul_zero]
      | succ k' =>
        have hmem : moves.get ⟨k', Nat.lt_of_succ_lt_succ hk⟩ ∈ {mv | mv ∈ moves} :=
          List.get_mem moves ⟨k', Nat.lt_of_succ_lt_succ hk⟩
        change coeff ⟨k' + 1, hk⟩ *
            ObeliskFrontier.sympForm B (moves.get ⟨k', Nat.lt_of_succ_lt_succ hk⟩) v = 0
        rw [hMv _ hmem, mul_zero]
    rw [huv] at h0
    exact absurd h0 (by decide)
  · refine ⟨?_, by decide, by decide, by decide, by decide, ?_⟩
    · refine ⟨by decide, ?_, by decide, ?_, by decide⟩
      · intro c hc; rw [Set.mem_singleton_iff.mp hc]; decide
      · intro mv hmv; rw [Set.mem_singleton_iff.mp hmv]; decide
    · intro ⟨u, v, hdu, _, hdv, hMv, huv⟩
      have hu1 : u 1 = 0 := by
        simpa [ObeliskFrontier.sympForm, symp4Form, Fin.sum_univ_four] using hdu
      have hv1 : v 1 = 0 := by
        simpa [ObeliskFrontier.sympForm, symp4Form, Fin.sum_univ_four] using hdv
      have hv3 : v 3 = 0 := by
        have hm1 := hMv ![0, 0, 1, 0] (Or.inl rfl)
        simpa [ObeliskFrontier.sympForm, symp4Form, Fin.sum_univ_four] using hm1
      have hv2 : v 2 = 0 := by
        have hm2 := hMv ![0, 0, 0, 1] (Or.inr rfl)
        simpa [ObeliskFrontier.sympForm, symp4Form, Fin.sum_univ_four] using hm2
      have hpair : ObeliskFrontier.sympForm symp4Form u v = 0 := by
        simp [ObeliskFrontier.sympForm, symp4Form, Fin.sum_univ_four, hu1, hv1, hv2, hv3]
      rw [huv] at hpair
      exact absurd hpair (by decide)

/-! ## Section 2: Strongly-Transitive Centralizer Word-Code Compression & Two-Slot Update Iff (`witness_compiler`) -/

/-- Left-to-right evaluation of a word of local gate indices (`_native/duality/compiler.py`). -/
def gateWordEval {X : Type*} {k : ℕ} (G : Fin k → X → X) : List (Fin k) → X → X
  | [] => id
  | i :: ws => fun x => gateWordEval G ws (G i x)

/-- Strong transitivity of a gate menu `G`: every pair `(x, y)` is connected by a finite word in `G`. -/
def isStronglyTransitive {X : Type*} {k : ℕ} (G : Fin k → X → X) : Prop :=
  ∀ x y : X, ∃ w : List (Fin k), gateWordEval G w x = y

/-- Membership in the centralizer `Cent(G)` of a gate menu `G`. -/
def inCentralizer {X : Type*} {k : ℕ} (G : Fin k → X → X) (f : X → X) : Prop :=
  ∀ (i : Fin k) (x : X), f (G i x) = G i (f x)

private lemma inCentralizer_word {X : Type*} {k : ℕ} {G : Fin k → X → X} {f : X → X}
    (hf : inCentralizer G f) :
    ∀ (w : List (Fin k)) (x : X), f (gateWordEval G w x) = gateWordEval G w (f x)
  | [], _ => rfl
  | i :: ws, x => by
    simp only [gateWordEval]
    rw [inCentralizer_word hf ws (G i x), hf i x]

/-- Compressed quotient-phase codeword `(digits, totalPhase)` (`compiler.py:Code`). -/
abbrev WordCode (Q A : Type*) := List Q × A

/-- Encode a word over `Q × A` into its quotient digits and summed abelian transfer phase. -/
def encodeWord {Q A : Type*} [AddCommGroup A] : List (Q × A) → WordCode Q A
  | [] => ([], 0)
  | (q, a) :: tl =>
    let r := encodeWord tl
    (q :: r.1, a + r.2)

/-- Associative codeword concatenation without expanding the product state space (`compiler.py:compose`). -/
def composeCode {Q A : Type*} [AddCommGroup A] (c₁ c₂ : WordCode Q A) : WordCode Q A :=
  (c₁.1 ++ c₂.1, c₁.2 + c₂.2)

/-- Concrete `V₄` Klein-4 Pauli gate menu on `Unit × (ZMod 2 × ZMod 2)` (`capacity = 4 · 1^L = 4`). -/
def v4CommutingGate (x : Unit × (ZMod 2 × ZMod 2)) : Unit × (ZMod 2 × ZMod 2) :=
  ((), (1 + x.2.1, 1 + x.2.2))

/-- Non-commuting CNOT gate `[0, 1, 3, 2]` (`(a, b) ↦ (a, a + b)`) witnessing `two_slot_collision = ((2,0),(0,2))`. -/
def v4CnotGate (x : Unit × (ZMod 2 × ZMod 2)) : Unit × (ZMod 2 × ZMod 2) :=
  ((), (x.2.1, x.2.1 + x.2.2))

/-- **Wave-7 Theorem 2 — Centralizer Word-Code Compression & Two-Slot Update Biconditional (`witness_compiler`)**:
    1. **Universal Centralizer Freeness & Automatic Bijectivity:** For any strongly transitive gate menu `G`
       on a finite nonempty type `X`, every `f ∈ Cent(G)` is uniquely determined by `f x₀` at any single point
       `x₀ : X` (`f₁ x₀ = f₂ x₀ → f₁ = f₂`) and is automatically a bijection (`Function.Bijective f`).
    2. **Exact Associative Quotient-Phase Compression:** `encodeWord (u ++ v) = composeCode (encodeWord u) (encodeWord v)`
       with fixed-length state count `Fintype.card ((Fin L → Q) × A) = Fintype.card A * (Fintype.card Q) ^ L`.
    3. **Universal Two-Slot Update Commutation Iff (`compiler.py:conflict`):** A local gate `g : Q × A → Q × A`
       preserves `encodeWord` on slot-0 updates of length-2 words **iff** `g` commutes with every transfer `a₀ : A`,
       certified on `V₄` (`v4CommutingGate` preserves codes; `v4CnotGate` collides `((1,0),(0,0))` vs `((0,0),(1,0))`). -/
theorem centralizer_word_code_compression_and_two_slot_update_iff.{u} :
    (∀ {X : Type u} [Fintype X] {k : ℕ} (G : Fin k → X → X),
      isStronglyTransitive G →
      (∀ (f₁ f₂ : X → X), inCentralizer G f₁ → inCentralizer G f₂ →
        ∀ x₀ : X, f₁ x₀ = f₂ x₀ → f₁ = f₂) ∧
      (∀ [Nonempty X] (f : X → X), inCentralizer G f → Function.Bijective f)) ∧
    (∀ {Q A : Type u} [AddCommGroup A] (u v : List (Q × A)),
      encodeWord (u ++ v) = composeCode (encodeWord u) (encodeWord v)) ∧
    (∀ {Q A : Type u} [Fintype Q] [Fintype A] (L : ℕ),
      Fintype.card ((Fin L → Q) × A) = Fintype.card A * (Fintype.card Q) ^ L) ∧
    (∀ {Q A : Type u} [AddCommGroup A] (g : Q × A → Q × A),
      (∀ w₁ w₂ : (Q × A) × (Q × A),
        encodeWord [w₁.1, w₁.2] = encodeWord [w₂.1, w₂.2] →
        encodeWord [g w₁.1, w₁.2] = encodeWord [g w₂.1, w₂.2]) ↔
      (∀ (a₀ : A) (x : Q × A), g (x.1, a₀ + x.2) = ((g x).1, a₀ + (g x).2))) ∧
    ((∀ (a₀ : ZMod 2 × ZMod 2) (x : Unit × (ZMod 2 × ZMod 2)),
        v4CommutingGate (x.1, a₀ + x.2) = ((v4CommutingGate x).1, a₀ + (v4CommutingGate x).2)) ∧
     encodeWord [((), ((1 : ZMod 2), (0 : ZMod 2))), ((), (0, 0))] =
       encodeWord [((), ((0 : ZMod 2), (0 : ZMod 2))), ((), (1, 0))] ∧
     encodeWord [v4CnotGate ((), ((1 : ZMod 2), (0 : ZMod 2))), ((), (0, 0))] ≠
       encodeWord [v4CnotGate ((), ((0 : ZMod 2), (0 : ZMod 2))), ((), (1, 0))]) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro X _ k G htrans
    refine ⟨?_, ?_⟩
    · intro f₁ f₂ hf1 hf2 x₀ h0
      funext y
      rcases htrans x₀ y with ⟨w, rfl⟩
      rw [inCentralizer_word hf1 w x₀, inCentralizer_word hf2 w x₀, h0]
    · intro hne f hf
      rcases hne with ⟨x₀⟩
      have hsurj : Function.Surjective f := by
        intro y
        rcases htrans (f x₀) y with ⟨w, hw⟩
        refine ⟨gateWordEval G w x₀, ?_⟩
        rw [inCentralizer_word hf w x₀, hw]
      exact (Fintype.bijective_iff_surjective_and_card f).mpr ⟨hsurj, rfl⟩
  · intro Q A _ u v
    induction u with
    | nil =>
      simp [encodeWord, composeCode]
    | cons hd tl ih =>
      rcases hd with ⟨q, a⟩
      simp only [List.cons_append, encodeWord, ih, composeCode, add_assoc]
  · intro Q A _ _ L
    rw [Fintype.card_prod, Fintype.card_fun, Fintype.card_fin, mul_comm]
  · intro Q A _ g
    constructor
    · intro hupd a₀ ⟨q, a⟩
      have heq : encodeWord [(q, a₀ + a), (q, a)] = encodeWord [(q, a), (q, a₀ + a)] := by
        simp [encodeWord, add_comm, add_left_comm]
      have hg := hupd ((q, a₀ + a), (q, a)) ((q, a), (q, a₀ + a)) heq
      simp only [encodeWord, add_zero, Prod.mk.injEq, List.cons.injEq, and_true] at hg
      rcases hg with ⟨hq_eq, ha_eq⟩
      have ha2 : (g (q, a₀ + a)).2 = a₀ + (g (q, a)).2 := by
        have h1 : (g (q, a₀ + a)).2 + a = (a₀ + (g (q, a)).2) + a := by
          calc (g (q, a₀ + a)).2 + a = (g (q, a)).2 + (a₀ + a) := ha_eq
            _ = (a₀ + (g (q, a)).2) + a := by abel
        exact add_right_cancel h1
      exact Prod.ext hq_eq ha2
    · intro hcomm ⟨⟨q₁, a₁⟩, ⟨q₂, a₂⟩⟩ ⟨⟨q₁', a₁'⟩, ⟨q₂', a₂'⟩⟩ heq
      simp only [encodeWord, add_zero, Prod.mk.injEq, List.cons.injEq, and_true] at heq ⊢
      rcases heq with ⟨⟨rfl, rfl⟩, hsum⟩
      have hshift : g (q₁, a₁') = ((g (q₁, a₁)).1, (a₁' - a₁) + (g (q₁, a₁)).2) := by
        have hrew : a₁' = (a₁' - a₁) + a₁ := (sub_add_cancel a₁' a₁).symm
        conv_lhs => rw [hrew]
        exact hcomm (a₁' - a₁) (q₁, a₁)
      rw [hshift]
      dsimp
      refine ⟨⟨rfl, rfl⟩, ?_⟩
      symm
      calc (a₁' - a₁ + (g (q₁, a₁)).2) + a₂'
          = (g (q₁, a₁)).2 + ((a₁' + a₂') - a₁) := by abel
        _ = (g (q₁, a₁)).2 + ((a₁ + a₂) - a₁) := by rw [← hsum]
        _ = (g (q₁, a₁)).2 + a₂ := by abel
  · refine ⟨?_, by decide, by decide⟩
    intro ⟨a₁, a₂⟩ ⟨⟨⟩, ⟨x₁, x₂⟩⟩
    (ext <;> dsimp [v4CommutingGate]) <;> ring

/-! ## Section 3: Gaussian-Rational `ℚ(i)` Determinant-Dual Link Transport (`core_link_transport`) -/

/-- Exact Gaussian rationals `ℚ(i)` (`re + im · i`, `links.py:Gaussian`). -/
@[ext]
structure QGauss where
  re : ℚ
  im : ℚ
  deriving DecidableEq, Repr

namespace QGauss

instance : Zero QGauss := ⟨⟨0, 0⟩⟩
instance : One QGauss := ⟨⟨1, 0⟩⟩
instance : Add QGauss := ⟨fun x y => ⟨x.re + y.re, x.im + y.im⟩⟩
instance : Neg QGauss := ⟨fun x => ⟨-x.re, -x.im⟩⟩
instance : Sub QGauss := ⟨fun x y => ⟨x.re - y.re, x.im - y.im⟩⟩
instance : Mul QGauss := ⟨fun x y => ⟨x.re * y.re - x.im * y.im, x.re * y.im + x.im * y.re⟩⟩

@[simp] lemma zero_re : (0 : QGauss).re = 0 := rfl
@[simp] lemma zero_im : (0 : QGauss).im = 0 := rfl
@[simp] lemma one_re : (1 : QGauss).re = 1 := rfl
@[simp] lemma one_im : (1 : QGauss).im = 0 := rfl
@[simp] lemma add_re (x y : QGauss) : (x + y).re = x.re + y.re := rfl
@[simp] lemma add_im (x y : QGauss) : (x + y).im = x.im + y.im := rfl
@[simp] lemma neg_re (x : QGauss) : (-x).re = -x.re := rfl
@[simp] lemma neg_im (x : QGauss) : (-x).im = -x.im := rfl
@[simp] lemma sub_re (x y : QGauss) : (x - y).re = x.re - y.re := rfl
@[simp] lemma sub_im (x y : QGauss) : (x - y).im = x.im - y.im := rfl
@[simp] lemma mul_re (x y : QGauss) : (x * y).re = x.re * y.re - x.im * y.im := rfl
@[simp] lemma mul_im (x y : QGauss) : (x * y).im = x.re * y.im + x.im * y.re := rfl

instance : CommRing QGauss where
  zero := 0
  one := 1
  add := (· + ·)
  neg := Neg.neg
  sub := (· - ·)
  mul := (· * ·)
  add_assoc := fun x y z => by ext <;> simp <;> ring
  zero_add := fun x => by ext <;> simp
  add_zero := fun x => by ext <;> simp
  nsmul := nsmulRec
  zsmul := zsmulRec
  neg_add_cancel := fun x => by ext <;> simp
  add_comm := fun x y => by ext <;> simp <;> ring
  sub_eq_add_neg := fun x y => by ext <;> simp <;> ring
  mul_assoc := fun x y z => by ext <;> simp <;> ring
  one_mul := fun x => by ext <;> simp
  mul_one := fun x => by ext <;> simp
  zero_mul := fun x => by ext <;> simp
  mul_zero := fun x => by ext <;> simp
  left_distrib := fun x y z => by ext <;> simp <;> ring
  right_distrib := fun x y z => by ext <;> simp <;> ring
  mul_comm := fun x y => by ext <;> simp <;> ring

/-- Gaussian conjugation `a + b i ↦ a - b i`. -/
def conj (z : QGauss) : QGauss := ⟨z.re, -z.im⟩

/-- Squared Euclidean modulus `|a + b i|² = a² + b² ∈ ℚ`. -/
def normSq (z : QGauss) : ℚ := z.re ^ 2 + z.im ^ 2

/-- Multiplicative inverse `(a - b i) / (a² + b²)` for `z ≠ 0`. -/
def inv (z : QGauss) : QGauss := ⟨z.re / z.normSq, -z.im / z.normSq⟩

lemma normSq_eq_zero_iff (z : QGauss) : z.normSq = 0 ↔ z = 0 := by
  unfold normSq
  constructor
  · intro h
    have hre : z.re = 0 := by nlinarith [sq_nonneg z.re, sq_nonneg z.im]
    have him : z.im = 0 := by nlinarith [sq_nonneg z.re, sq_nonneg z.im]
    ext
    · exact hre
    · exact him
  · rintro rfl
    norm_num

lemma mul_inv_cancel_of_ne_zero {z : QGauss} (hz : z ≠ 0) : z * z.inv = 1 := by
  have hn : z.normSq ≠ 0 := fun h => hz ((normSq_eq_zero_iff z).mp h)
  ext
  · simp only [mul_re, inv, one_re]
    unfold normSq at hn ⊢
    field_simp [hn]
    ring
  · simp only [mul_im, inv, one_im]
    unfold normSq at hn ⊢
    field_simp [hn]
    ring

lemma inv_mul_eq_inv_mul (z w : QGauss) (hz : z ≠ 0) (hw : w ≠ 0) :
    (z * w).inv = z.inv * w.inv := by
  have hzw_norm : (z * w).normSq = z.normSq * w.normSq := by
    unfold normSq; simp; ring
  have hzn : z.normSq ≠ 0 := fun h => hz ((normSq_eq_zero_iff z).mp h)
  have hwn : w.normSq ≠ 0 := fun h => hw ((normSq_eq_zero_iff w).mp h)
  ext
  · simp only [inv, hzw_norm, mul_re]
    field_simp [hzn, hwn]
  · simp only [inv, hzw_norm, mul_im]
    field_simp [hzn, hwn]
    ring

lemma inv_inv_of_ne_zero {z : QGauss} (hz : z ≠ 0) : z.inv.inv = z := by
  have h1 : z * z.inv = 1 := mul_inv_cancel_of_ne_zero hz
  have hinv_ne : z.inv ≠ 0 := by
    intro h0; rw [h0, mul_zero] at h1; exact absurd h1 (by decide)
  have h2 : z.inv * z.inv.inv = 1 := mul_inv_cancel_of_ne_zero hinv_ne
  calc z.inv.inv = (z * z.inv) * z.inv.inv := by rw [h1, one_mul]
    _ = z * (z.inv * z.inv.inv) := by ring
    _ = z := by rw [h2, mul_one]

lemma inv_conj (z : QGauss) : z.inv.conj = z.conj.inv := by
  ext
  · dsimp [inv, conj, normSq]; ring
  · dsimp [inv, conj, normSq]; ring

end QGauss

/-- `2 × 2` Gaussian-rational link matrix (`links.py`). -/
abbrev Mat2G := Fin 2 → Fin 2 → QGauss

def mat2GMul (A B : Mat2G) : Mat2G :=
  fun i j => A i 0 * B 0 j + A i 1 * B 1 j

def mat2GId : Mat2G :=
  fun i j => if i = j then 1 else 0

def mat2GDet (M : Mat2G) : QGauss :=
  M 0 0 * M 1 1 - M 0 1 * M 1 0

def mat2GDagger (M : Mat2G) : Mat2G :=
  fun i j => (M j i).conj

def mat2GScale (c : QGauss) (M : Mat2G) : Mat2G :=
  fun i j => c * M i j

/-- Determinant-phase dual link `(det M)⁻¹ • M` (`links.py:dual`). -/
def linkDual (M : Mat2G) : Mat2G :=
  mat2GScale (mat2GDet M).inv M

/-- Hermitian record transport `M R M†` (`links.py:104`). -/
def linkTransport (M R : Mat2G) : Mat2G :=
  mat2GMul (mat2GMul M R) (mat2GDagger M)

/-- Pythagorean unit-modulus link `diag((3 + 4i)/5, 1)` from `obelisk-core` Step 47 & `core_link_transport`. -/
def pythLink : Mat2G
  | 0 => ![⟨3 / 5, 4 / 5⟩, 0]
  | 1 => ![0, 1]

/-- Sample Hermitian record `[[2, 1 + i], [1 - i, 3]]`. -/
def sampleHermRecord : Mat2G
  | 0 => ![⟨2, 0⟩, ⟨1, 1⟩]
  | 1 => ![⟨1, -1⟩, ⟨3, 0⟩]

private lemma mat2GMul_assoc (A B C : Mat2G) :
    mat2GMul (mat2GMul A B) C = mat2GMul A (mat2GMul B C) := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    { dsimp [mat2GMul]; ring }

private lemma mat2GMul_id_left (M : Mat2G) : mat2GMul mat2GId M = M := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [mat2GMul, mat2GId]

private lemma mat2GMul_id_right (M : Mat2G) : mat2GMul M mat2GId = M := by
  funext i j
  fin_cases i <;> fin_cases j <;> simp [mat2GMul, mat2GId]

/-- **Wave-7 Theorem 3 — Gaussian-Rational Determinant-Dual Link Transport & Unit-Modulus Biconditional (`core_link_transport`)**:
    1. **Multiplicative Homomorphism & Involution:** For nonsingular `A, B : Mat2G`,
       `linkDual (A * B) = linkDual A * linkDual B`, `det (linkDual M) = (det M)⁻¹`, and `linkDual (linkDual M) = M`.
    2. **Hermiticity Preservation:** `R† = R → (M R M†)† = M R M†`.
    3. **Exact `|det M|²` Scaling & Unit-Modulus Biconditional:** For every nonsingular `M` and `R : Mat2G`,
       `|det M|² • (linkDual M · R · (linkDual M)†) = M R M†`, and whenever `R ≠ 0`,
       `linkTransport (linkDual M) R = linkTransport M R ↔ (mat2GDet M).normSq = 1`.
    4. **Concrete Pythagorean Receipt Match:** `pythLink` has `|det|² = 1` and transports `sampleHermRecord`
       identically under primal and dual links to `[[2, (-1 + 7i)/5], [(-1 - 7i)/5, 3]]`. -/
theorem gaussian_link_determinant_dual_and_hermitian_biconditional :
    (∀ A B : Mat2G, mat2GDet A ≠ 0 → mat2GDet B ≠ 0 →
      linkDual (mat2GMul A B) = mat2GMul (linkDual A) (linkDual B)) ∧
    (∀ M : Mat2G, mat2GDet M ≠ 0 →
      mat2GDet (linkDual M) = (mat2GDet M).inv ∧ linkDual (linkDual M) = M) ∧
    (∀ M R : Mat2G, mat2GDagger R = R →
      mat2GDagger (linkTransport M R) = linkTransport M R) ∧
    (∀ M R : Mat2G, mat2GDet M ≠ 0 →
      mat2GScale ⟨(mat2GDet M).normSq, 0⟩ (linkTransport (linkDual M) R) = linkTransport M R ∧
      ((∃ i j : Fin 2, R i j ≠ 0) →
        (linkTransport (linkDual M) R = linkTransport M R ↔ (mat2GDet M).normSq = 1))) ∧
    ((mat2GDet pythLink).normSq = 1 ∧
     linkTransport (linkDual pythLink) sampleHermRecord = linkTransport pythLink sampleHermRecord ∧
     linkTransport pythLink sampleHermRecord 0 1 = ⟨-1 / 5, 7 / 5⟩) := by
  have hdet_mul : ∀ A B : Mat2G, mat2GDet (mat2GMul A B) = mat2GDet A * mat2GDet B := by
    intro A B; dsimp [mat2GDet, mat2GMul]; ring
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro A B hA hB
    unfold linkDual
    rw [hdet_mul A B, QGauss.inv_mul_eq_inv_mul _ _ hA hB]
    funext i j
    fin_cases i <;> fin_cases j <;>
      { dsimp [mat2GScale, mat2GMul]; ring }
  · intro M hM
    have hdet_dual : mat2GDet (linkDual M) = (mat2GDet M).inv := by
      have hmul : mat2GDet M * (mat2GDet M).inv = 1 := QGauss.mul_inv_cancel_of_ne_zero hM
      calc mat2GDet (linkDual M)
          = ((mat2GDet M).inv * (mat2GDet M).inv) * mat2GDet M := by
              dsimp [mat2GDet, linkDual, mat2GScale]; ring
        _ = (mat2GDet M).inv * (mat2GDet M * (mat2GDet M).inv) := by ring
        _ = (mat2GDet M).inv := by rw [hmul, mul_one]
    refine ⟨hdet_dual, ?_⟩
    change mat2GScale (mat2GDet (linkDual M)).inv (linkDual M) = M
    rw [hdet_dual, QGauss.inv_inv_of_ne_zero hM]
    unfold linkDual
    funext i j
    dsimp [mat2GScale]
    have hmul : mat2GDet M * (mat2GDet M).inv = 1 := QGauss.mul_inv_cancel_of_ne_zero hM
    calc mat2GDet M * ((mat2GDet M).inv * M i j)
        = (mat2GDet M * (mat2GDet M).inv) * M i j := by ring
      _ = M i j := by rw [hmul, one_mul]
  · intro M R hR
    funext i j
    have hR00 : (R 0 0).conj = R 0 0 := congrFun (congrFun hR 0) 0
    have hR01 : (R 1 0).conj = R 0 1 := congrFun (congrFun hR 0) 1
    have hR10 : (R 0 1).conj = R 1 0 := congrFun (congrFun hR 1) 0
    have hR11 : (R 1 1).conj = R 1 1 := congrFun (congrFun hR 1) 1
    have hc_add : ∀ x y : QGauss, (x + y).conj = x.conj + y.conj := fun x y => by
      ext <;> simp [QGauss.conj]; ring
    have hc_mul : ∀ x y : QGauss, (x * y).conj = x.conj * y.conj := fun x y => by
      ext <;> simp [QGauss.conj]; ring
    have hc_conj : ∀ x : QGauss, x.conj.conj = x := fun x => by
      ext <;> simp [QGauss.conj]
    fin_cases i <;> fin_cases j <;>
      { dsimp [mat2GDagger, linkTransport, mat2GMul]
        simp only [hc_add, hc_mul, hc_conj, hR00, hR01, hR10, hR11]
        ring }
  · intro M R hM
    have hscale : mat2GScale ⟨(mat2GDet M).normSq, 0⟩ (linkTransport (linkDual M) R) =
        linkTransport M R := by
      have hd_norm : (mat2GDet M).normSq ≠ 0 :=
        fun h => hM ((QGauss.normSq_eq_zero_iff _).mp h)
      have hprod_one : (⟨(mat2GDet M).normSq, 0⟩ : QGauss) *
          ((mat2GDet M).inv * (mat2GDet M).inv.conj) = 1 := by
        ext
        · dsimp [QGauss.inv, QGauss.conj, QGauss.normSq] at hd_norm ⊢
          field_simp [hd_norm]
          ring
        · dsimp [QGauss.inv, QGauss.conj, QGauss.normSq] at hd_norm ⊢
          field_simp [hd_norm]
          ring
      funext i j
      have hc_mul : ∀ x y : QGauss, (x * y).conj = x.conj * y.conj := fun x y => by
        ext <;> simp [QGauss.conj]; ring
      fin_cases i <;> fin_cases j <;>
        { dsimp [mat2GScale, linkTransport, linkDual, mat2GMul, mat2GDagger]
          simp only [hc_mul]
          calc (⟨(mat2GDet M).normSq, 0⟩ : QGauss) *
                ((((mat2GDet M).inv * M _ 0 * R 0 0 + (mat2GDet M).inv * M _ 1 * R 1 0) *
                  ((mat2GDet M).inv.conj * (M _ 0).conj)) +
                 (((mat2GDet M).inv * M _ 0 * R 0 1 + (mat2GDet M).inv * M _ 1 * R 1 1) *
                  ((mat2GDet M).inv.conj * (M _ 1).conj)))
              = (⟨(mat2GDet M).normSq, 0⟩ * ((mat2GDet M).inv * (mat2GDet M).inv.conj)) *
                ((M _ 0 * R 0 0 + M _ 1 * R 1 0) * (M _ 0).conj +
                 (M _ 0 * R 0 1 + M _ 1 * R 1 1) * (M _ 1).conj) := by ring
            _ = (M _ 0 * R 0 0 + M _ 1 * R 1 0) * (M _ 0).conj +
                (M _ 0 * R 0 1 + M _ 1 * R 1 1) * (M _ 1).conj := by
                rw [hprod_one, one_mul] }
    refine ⟨hscale, ?_⟩
    intro ⟨i₀, j₀, hRne⟩
    constructor
    · intro heq
      rw [heq] at hscale
      let Minv : Mat2G := fun i j =>
        (mat2GDet M).inv * (![![M 1 1, -M 0 1], ![-M 1 0, M 0 0]] : Mat2G) i j
      have hMinv_left : mat2GMul Minv M = mat2GId := by
        have hmul : (mat2GDet M).inv * mat2GDet M = 1 := by
          rw [mul_comm]; exact QGauss.mul_inv_cancel_of_ne_zero hM
        funext i j
        fin_cases i <;> fin_cases j
        · dsimp [mat2GMul, Minv, mat2GId]
          calc (mat2GDet M).inv * M 1 1 * M 0 0 + (mat2GDet M).inv * (-M 0 1) * M 1 0
              = (mat2GDet M).inv * mat2GDet M := by dsimp [mat2GDet]; ring
            _ = 1 := hmul
        · dsimp [mat2GMul, Minv, mat2GId]; ring
        · dsimp [mat2GMul, Minv, mat2GId]; ring
        · dsimp [mat2GMul, Minv, mat2GId]
          calc (mat2GDet M).inv * (-M 1 0) * M 0 1 + (mat2GDet M).inv * M 0 0 * M 1 1
              = (mat2GDet M).inv * mat2GDet M := by dsimp [mat2GDet]; ring
            _ = 1 := hmul
      have hMinv_dag_right : mat2GMul (mat2GDagger M) (mat2GDagger Minv) = mat2GId := by
        have hdag_mul : ∀ X Y : Mat2G,
            mat2GDagger (mat2GMul X Y) = mat2GMul (mat2GDagger Y) (mat2GDagger X) := by
          intro X Y; funext a b
          have hc_add : ∀ x y : QGauss, (x + y).conj = x.conj + y.conj := fun x y => by
            ext <;> simp [QGauss.conj]; ring
          have hc_mul : ∀ x y : QGauss, (x * y).conj = x.conj * y.conj := fun x y => by
            ext <;> simp [QGauss.conj]; ring
          fin_cases a <;> fin_cases b <;>
            { dsimp [mat2GDagger, mat2GMul]; simp only [hc_add, hc_mul]; ring }
        rw [← hdag_mul Minv M, hMinv_left]
        funext a b
        fin_cases a <;> fin_cases b <;> rfl
      have hT_ne : ∃ a b : Fin 2, linkTransport M R a b ≠ 0 := by
        by_contra hzero
        apply hRne
        have hTall : linkTransport M R = fun _ _ => 0 := by
          funext a b
          by_contra hab
          exact hzero ⟨a, b, hab⟩
        have hrec : mat2GMul (mat2GMul Minv (linkTransport M R)) (mat2GDagger Minv) = R := by
          unfold linkTransport
          rw [← mat2GMul_assoc Minv (mat2GMul M R) (mat2GDagger M),
              ← mat2GMul_assoc Minv M R, hMinv_left, mat2GMul_id_left,
              mat2GMul_assoc R (mat2GDagger M) (mat2GDagger Minv), hMinv_dag_right, mat2GMul_id_right]
        rw [hTall] at hrec
        have hz0 : mat2GMul (mat2GMul Minv (fun _ _ => 0)) (mat2GDagger Minv) i₀ j₀ = 0 := by
          fin_cases i₀ <;> fin_cases j₀ <;> simp [mat2GMul]
        rw [hrec] at hz0
        exact hz0
      rcases hT_ne with ⟨a, b, hab⟩
      have hent := congrFun (congrFun hscale a) b
      dsimp [mat2GScale] at hent
      by_contra hne1
      apply hab
      have hre : ((mat2GDet M).normSq - 1) * (linkTransport M R a b).re = 0 := by
        have hr := congrArg QGauss.re hent
        simp at hr
        linarith
      have him : ((mat2GDet M).normSq - 1) * (linkTransport M R a b).im = 0 := by
        have hi := congrArg QGauss.im hent
        simp at hi
        linarith
      have hsub : (mat2GDet M).normSq - 1 ≠ 0 := sub_ne_zero.mpr hne1
      ext
      · exact (mul_eq_zero.mp hre).resolve_left hsub
      · exact (mul_eq_zero.mp him).resolve_left hsub
    · intro hnorm1
      rw [hnorm1] at hscale
      have h1 : (⟨(1 : ℚ), 0⟩ : QGauss) = 1 := rfl
      rw [h1] at hscale
      funext i j
      have hij := congrFun (congrFun hscale i) j
      dsimp [mat2GScale] at hij
      rw [one_mul] at hij
      exact hij
  · refine ⟨?_, ?_, ?_⟩
    · simp [pythLink, mat2GDet, QGauss.normSq]; norm_num
    · funext i j
      (fin_cases i <;> fin_cases j <;>
        ext <;>
        simp [linkTransport, linkDual, mat2GScale, mat2GMul, mat2GDagger, mat2GDet,
          pythLink, sampleHermRecord, QGauss.inv, QGauss.conj, QGauss.normSq]) <;>
        norm_num
    · ext <;>
        simp [linkTransport, mat2GMul, mat2GDagger, pythLink, sampleHermRecord, QGauss.conj] <;>
        norm_num

/-! ## Section 4: Pooled-Row Krylov Lumpability & `pair_size = 2` Flat-vs-Curved Dichotomy (`core_krylov` & `dynamics`) -/

/-- Matrix-matrix multiplication `(r × n) · (n × k)`. -/
def matMulGen {R : Type*} [CommRing R] {r n k : ℕ}
    (A : Fin r → Fin n → R) (B : Fin n → Fin k → R) : Fin r → Fin k → R :=
  fun i j => ∑ s : Fin n, A i s * B s j

/-- Matrix-vector application `(r × n) · n`. -/
def matVecGen {R : Type*} [CommRing R] {r n : ℕ}
    (A : Fin r → Fin n → R) (v : Fin n → R) : Fin r → R :=
  fun i => ∑ s : Fin n, A i s * v s

/-- `m`-step square matrix power `P^m`. -/
def matPowGen {R : Type*} [CommRing R] {n : ℕ}
    (P : Fin n → Fin n → R) : ℕ → (Fin n → Fin n → R)
  | 0 => fun i j => if i = j then 1 else 0
  | m + 1 => matMulGen (matPowGen P m) P

private lemma matVecGen_mul {R : Type*} [CommRing R] {r n k : ℕ}
    (A : Fin r → Fin n → R) (B : Fin n → Fin k → R) (v : Fin k → R) :
    matVecGen (matMulGen A B) v = matVecGen A (matVecGen B v) := by
  funext i
  unfold matVecGen matMulGen
  trans (∑ s : Fin n, ∑ t : Fin k, A i s * B s t * v t)
  · rw [Finset.sum_comm]
    refine Finset.sum_congr rfl ?_
    intro t _
    rw [Finset.sum_mul]
  · refine Finset.sum_congr rfl ?_
    intro s _
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl ?_
    intro t _
    ring

private lemma matMulGen_assoc {R : Type*} [CommRing R] {a b c d : ℕ}
    (A : Fin a → Fin b → R) (B : Fin b → Fin c → R) (C : Fin c → Fin d → R) :
    matMulGen (matMulGen A B) C = matMulGen A (matMulGen B C) := by
  funext i j
  unfold matMulGen
  trans (∑ s : Fin b, ∑ t : Fin c, A i s * B s t * C t j)
  · rw [Finset.sum_comm]
    refine Finset.sum_congr rfl ?_
    intro t _
    rw [Finset.sum_mul]
  · refine Finset.sum_congr rfl ?_
    intro s _
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl ?_
    intro t _
    ring

/-- 6-site `pair_size = 2` pooled 1D marginal sensor `R` (`source_adapters.py:pair_readout(2)` scaled by `1/2`). -/
def pair2Sensor : Fin 2 → Fin 6 → ℚ
  | 0 => ![1, 1 / 2, 0, 1, 1 / 2, 0]
  | 1 => ![0, 1 / 2, 1, 0, 1 / 2, 1]

/-- 6-site flat Markov step `P_flat = I + (1/8) L_flat` (`ring = false`). -/
def pair2FlatStep : Fin 6 → Fin 6 → ℚ
  | 0 => ![3 / 4, 1 / 8, 0, 0, 0, 0]
  | 1 => ![1 / 4, 3 / 4, 1 / 4, 0, 0, 0]
  | 2 => ![0, 1 / 8, 3 / 4, 0, 0, 0]
  | 3 => ![0, 0, 0, 3 / 4, 1 / 8, 0]
  | 4 => ![0, 0, 0, 1 / 4, 3 / 4, 1 / 4]
  | 5 => ![0, 0, 0, 0, 1 / 8, 3 / 4]

/-- Closed 2-state marginal reading Markov step `[[7/8, 1/8], [1/8, 7/8]]` for `pair2FlatStep`. -/
def pair2FlatReadStep : Fin 2 → Fin 2 → ℚ
  | 0 => ![7 / 8, 1 / 8]
  | 1 => ![1 / 8, 7 / 8]

/-- 6-site curved ring-pair Markov step `P_ring = I + (1/8) L_ring` (`ring = true`, radial `1/(2i+1)` weights). -/
def pair2RingStep : Fin 6 → Fin 6 → ℚ
  | 0 => ![1 / 2, 1 / 12, 0, 0, 0, 0]
  | 1 => ![1 / 2, 3 / 4, 1 / 4, 0, 0, 0]
  | 2 => ![0, 1 / 6, 3 / 4, 0, 0, 0]
  | 3 => ![0, 0, 0, 3 / 4, 1 / 8, 0]
  | 4 => ![0, 0, 0, 1 / 4, 5 / 8, 1 / 3]
  | 5 => ![0, 0, 0, 0, 1 / 4, 2 / 3]

/-- Correlated equal-pair distribution `μ_+ = (1/2) δ_{(0,0)} + (1/2) δ_{(1,1)}` vs distinct-pair `μ_- = δ_{(1,0)}`. -/
def pair2MuPlus : Fin 6 → ℚ := ![1 / 2, 0, 1 / 2, 0, 0, 0]
def pair2MuMinus : Fin 6 → ℚ := ![0, 1, 0, 0, 0, 0]

/-- `pair_size = 2, ring = true` pooled Krylov pivot rows `[0, 1, 2, 4, 6, 8]` over `ZMod 11` (`det = 4`). -/
def pair2RingKrylovMod11 : Fin 6 → Fin 6 → ZMod 11
  | 0 => ![2, 1, 0, 2, 1, 0]
  | 1 => ![0, 1, 2, 0, 1, 2]
  | 2 => ![7, 7, 2, 9, 10, 5]
  | 3 => ![0, 6, 10, 2, 0, 3]
  | 4 => ![2, 0, 3, 7, 8, 7]
  | 5 => ![3, 8, 5, 2, 8, 5]

/-- Exact `GL₆(ZMod 11)` inverse of `pair2RingKrylovMod11`. -/
def pair2RingKrylovMod11Inv : Fin 6 → Fin 6 → ZMod 11
  | 0 => ![6, 8, 10, 1, 8, 8]
  | 1 => ![3, 4, 9, 6, 1, 2]
  | 2 => ![7, 2, 5, 9, 9, 7]
  | 3 => ![2, 6, 7, 4, 10, 5]
  | 4 => ![4, 1, 1, 6, 7, 5]
  | 5 => ![6, 7, 1, 7, 9, 6]

/-- Raw `pair_size = 2, ring = true` sensor & generator over `ZMod 11` (`source_adapters.py:pair_readout(2, 11, True)`). -/
def pair2SensMod11 : Fin 2 → Fin 6 → ZMod 11
  | 0 => ![2, 1, 0, 2, 1, 0]
  | 1 => ![0, 1, 2, 0, 1, 2]

def pair2RingGenMod11 : Fin 6 → Fin 6 → ZMod 11
  | 0 => ![7, 8, 0, 0, 0, 0]
  | 1 => ![4, 2, 2, 0, 0, 0]
  | 2 => ![0, 1, 9, 0, 0, 0]
  | 3 => ![0, 0, 0, 9, 1, 0]
  | 4 => ![0, 0, 0, 2, 8, 5]
  | 5 => ![0, 0, 0, 0, 2, 6]

private lemma matMulGen_pow_lump {R : Type*} [CommRing R] {r n : ℕ}
    (S : Fin r → Fin n → R) (P : Fin n → Fin n → R) (P_read : Fin r → Fin r → R)
    (hcomm : matMulGen S P = matMulGen P_read S) :
    ∀ m : ℕ, matMulGen S (matPowGen P m) = matMulGen (matPowGen P_read m) S := by
  intro m
  induction m with
  | zero =>
    funext i j
    unfold matMulGen matPowGen
    simp
  | succ m ih =>
    unfold matPowGen
    rw [← matMulGen_assoc S (matPowGen P m) P, ih,
        matMulGen_assoc (matPowGen P_read m) S P, hcomm,
        ← matMulGen_assoc (matPowGen P_read m) P_read S]

/-- **Wave-7 Theorem 4 — Pooled-Row Krylov Lumpability & Flat-vs-Curved Pair-Readout Dichotomy (`core_krylov` & `dynamics`)**:
    1. **Universal All-Horizon Lumpability Indistinguishability:** Over any commutative ring `R`, if
       `S * P = P_read * S`, then `S * P^m = P_read^m * S` for **all** `m : ℕ`, so any `μ₁, μ₂` with
       `S μ₁ = S μ₂` produce identical readings at every time horizon `m : ℕ`.
    2. **Flat `pair_size = 2` All-Horizon Blindness (`blind_dimension = 4`):**
       `pair2Sensor * pair2FlatStep = pair2FlatReadStep * pair2Sensor`, `pair2MuPlus ≠ pair2MuMinus`,
       yet `(pair2Sensor * pair2FlatStep^m) pair2MuPlus = (pair2Sensor * pair2FlatStep^m) pair2MuMinus`
       for **all** `m : ℕ`.
    3. **Curved Ring `pair_size = 2` 1-Step Separation & Full `6 × 6` Krylov Rank (`blind_dimension = 0`):**
       `pair2RingStep` separates `pair2MuPlus` (`![7/16, 9/16]`) from `pair2MuMinus` (`![11/24, 13/24]`)
       at `m = 1`, and over `ZMod 11` the pooled Krylov pivot rows `[0, 1, 2, 4, 6, 8]` form `pair2RingKrylovMod11`
       with exact inverse `pair2RingKrylovMod11Inv`, forcing `v = 0` whenever `(S · L_ring^k) v = 0` for `k ≤ 4`. -/
theorem krylov_flat_vs_curved_pair_readout_observability.{u} :
    (∀ {R : Type u} [CommRing R] {r n : ℕ}
      (S : Fin r → Fin n → R) (P : Fin n → Fin n → R) (P_read : Fin r → Fin r → R),
      matMulGen S P = matMulGen P_read S →
      (∀ m : ℕ, matMulGen S (matPowGen P m) = matMulGen (matPowGen P_read m) S) ∧
      (∀ (μ₁ μ₂ : Fin n → R), matVecGen S μ₁ = matVecGen S μ₂ →
        ∀ m : ℕ, matVecGen (matMulGen S (matPowGen P m)) μ₁ =
                 matVecGen (matMulGen S (matPowGen P m)) μ₂)) ∧
    (matMulGen pair2Sensor pair2FlatStep = matMulGen pair2FlatReadStep pair2Sensor ∧
     pair2MuPlus ≠ pair2MuMinus ∧
     ∀ m : ℕ,
       matVecGen (matMulGen pair2Sensor (matPowGen pair2FlatStep m)) pair2MuPlus =
       matVecGen (matMulGen pair2Sensor (matPowGen pair2FlatStep m)) pair2MuMinus) ∧
    (matVecGen (matMulGen pair2Sensor pair2RingStep) pair2MuPlus = ![7 / 16, 9 / 16] ∧
     matVecGen (matMulGen pair2Sensor pair2RingStep) pair2MuMinus = ![11 / 24, 13 / 24] ∧
     matMulGen pair2RingKrylovMod11Inv pair2RingKrylovMod11 = matPowGen pair2RingGenMod11 0 ∧
     (∀ v : Fin 6 → ZMod 11,
       (∀ k : Fin 5, matVecGen (matMulGen pair2SensMod11 (matPowGen pair2RingGenMod11 k.val)) v = 0) →
       v = 0)) := by
  refine ⟨?_, ?_, ?_⟩
  · intro R _ r n S P P_read hcomm
    refine ⟨matMulGen_pow_lump S P P_read hcomm, ?_⟩
    intro μ₁ μ₂ hμ m
    rw [matMulGen_pow_lump S P P_read hcomm m, matVecGen_mul, matVecGen_mul, hμ]
  · have hflat_comm : matMulGen pair2Sensor pair2FlatStep = matMulGen pair2FlatReadStep pair2Sensor := by
      funext i j
      (fin_cases i <;> fin_cases j <;>
        simp [matMulGen, pair2Sensor, pair2FlatStep, pair2FlatReadStep, Fin.sum_univ_six, Fin.sum_univ_two]) <;>
        norm_num
    have hmu_ne : pair2MuPlus ≠ pair2MuMinus := by
      intro h
      have h0 := congrFun h 0
      simp [pair2MuPlus, pair2MuMinus] at h0
    have hmu_eq : matVecGen pair2Sensor pair2MuPlus = matVecGen pair2Sensor pair2MuMinus := by
      funext i
      fin_cases i <;> simp [matVecGen, pair2Sensor, pair2MuPlus, pair2MuMinus, Fin.sum_univ_six]
    refine ⟨hflat_comm, hmu_ne, ?_⟩
    intro m
    rw [matMulGen_pow_lump pair2Sensor pair2FlatStep pair2FlatReadStep hflat_comm m,
        matVecGen_mul, matVecGen_mul, hmu_eq]
  · have hring_plus : matVecGen (matMulGen pair2Sensor pair2RingStep) pair2MuPlus = ![7 / 16, 9 / 16] := by
      funext i
      (fin_cases i <;>
        simp [matVecGen, matMulGen, pair2Sensor, pair2RingStep, pair2MuPlus, Fin.sum_univ_six]) <;>
        norm_num
    have hring_minus : matVecGen (matMulGen pair2Sensor pair2RingStep) pair2MuMinus = ![11 / 24, 13 / 24] := by
      funext i
      (fin_cases i <;>
        simp [matVecGen, matMulGen, pair2Sensor, pair2RingStep, pair2MuMinus, Fin.sum_univ_six]) <;>
        norm_num
    have hinv_k6 : matMulGen pair2RingKrylovMod11Inv pair2RingKrylovMod11 =
        matPowGen pair2RingGenMod11 0 := by
      funext i j
      (fin_cases i <;> fin_cases j <;>
        simp [matMulGen, matPowGen, pair2RingKrylovMod11Inv, pair2RingKrylovMod11, Fin.sum_univ_six]) <;>
        decide
    refine ⟨hring_plus, hring_minus, hinv_k6, ?_⟩
    intro v hv
    have hk_rows :
        pair2RingKrylovMod11 0 = matMulGen pair2SensMod11 (matPowGen pair2RingGenMod11 0) 0 ∧
        pair2RingKrylovMod11 1 = matMulGen pair2SensMod11 (matPowGen pair2RingGenMod11 0) 1 ∧
        pair2RingKrylovMod11 2 = matMulGen pair2SensMod11 (matPowGen pair2RingGenMod11 1) 0 ∧
        pair2RingKrylovMod11 3 = matMulGen pair2SensMod11 (matPowGen pair2RingGenMod11 2) 0 ∧
        pair2RingKrylovMod11 4 = matMulGen pair2SensMod11 (matPowGen pair2RingGenMod11 3) 0 ∧
        pair2RingKrylovMod11 5 = matMulGen pair2SensMod11 (matPowGen pair2RingGenMod11 4) 0 := by
      refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
        { funext j
          (fin_cases j <;>
            simp [matMulGen, matPowGen, pair2RingKrylovMod11, pair2SensMod11, pair2RingGenMod11,
              Fin.sum_univ_six]) <;>
            decide }
    have hKv : matVecGen pair2RingKrylovMod11 v = 0 := by
      funext r
      fin_cases r
      · change ∑ s : Fin 6, pair2RingKrylovMod11 0 s * v s = 0
        rw [hk_rows.1]; exact congrFun (hv 0) 0
      · change ∑ s : Fin 6, pair2RingKrylovMod11 1 s * v s = 0
        rw [hk_rows.2.1]; exact congrFun (hv 0) 1
      · change ∑ s : Fin 6, pair2RingKrylovMod11 2 s * v s = 0
        rw [hk_rows.2.2.1]; exact congrFun (hv 1) 0
      · change ∑ s : Fin 6, pair2RingKrylovMod11 3 s * v s = 0
        rw [hk_rows.2.2.2.1]; exact congrFun (hv 2) 0
      · change ∑ s : Fin 6, pair2RingKrylovMod11 4 s * v s = 0
        rw [hk_rows.2.2.2.2.1]; exact congrFun (hv 3) 0
      · change ∑ s : Fin 6, pair2RingKrylovMod11 5 s * v s = 0
        rw [hk_rows.2.2.2.2.2]; exact congrFun (hv 4) 0
    have hv_rec : matVecGen (matMulGen pair2RingKrylovMod11Inv pair2RingKrylovMod11) v = v := by
      rw [hinv_k6]
      funext i
      unfold matVecGen matPowGen
      simp
    rw [← hv_rec, matVecGen_mul, hKv]
    funext i
    simp [matVecGen]

/-! ## Section 5: Six-Strand Modular Fibonacci Artin Braid Representation (`core_fibonacci`) -/

/-- Exact linear six-strand Fibonacci braid step `σ_{g+1}` on `(Fin 5 → R)` (`source_adapters.py:197-213`). -/
def fibBraidStep {R : Type*} [CommRing R] (ψ r : R) (g : Fin 5) (v : Fin 5 → R) : Fin 5 → R :=
  match g with
  | 0 => ![r * v 0, r * v 1, v 2, v 3, v 4]
  | 1 =>
    let t03 := (ψ * v 0 + v 3) * ψ * (r - 1)
    let t14 := (ψ * v 1 + v 4) * ψ * (r - 1)
    ![v 0 + t03, v 1 + t14, v 2, v 3 + t03, v 4 + t14]
  | 2 =>
    let t24 := (ψ * v 2 + v 4) * ψ * (r - 1)
    ![r * v 0, v 1, v 2 + t24, v 3, v 4 + t24]
  | 3 =>
    let t01 := (ψ * v 0 + v 1) * ψ * (r - 1)
    let t34 := (ψ * v 3 + v 4) * ψ * (r - 1)
    ![v 0 + t01, v 1 + t01, v 2, v 3 + t34, v 4 + t34]
  | 4 => ![r * v 0, v 1, v 2, r * v 3, v 4]

private lemma fib_mix2_comp {R : Type*} [CommRing R] {ψ : R} (hpsi : ψ ^ 2 + ψ - 1 = 0)
    (r₁ r₂ x y : R) :
    let t₁ := (ψ * x + y) * ψ * (r₁ - 1)
    let x₁ := x + t₁
    let y₁ := y + t₁
    let t₂ := (ψ * x₁ + y₁) * ψ * (r₂ - 1)
    (x₁ + t₂ = x + (ψ * x + y) * ψ * (r₁ * r₂ - 1)) ∧
    (y₁ + t₂ = y + (ψ * x + y) * ψ * (r₁ * r₂ - 1)) := by
  dsimp
  constructor
  · linear_combination (ψ * (ψ * x + y) * (r₁ - 1) * (r₂ - 1)) * hpsi
  · linear_combination (ψ * (ψ * x + y) * (r₁ - 1) * (r₂ - 1)) * hpsi

private lemma fib_yb_block2 {R : Type*} [CommRing R] {ψ r : R}
    (hpsi : ψ ^ 2 + ψ - 1 = 0) (hr : r ^ 2 + ψ * r + 1 = 0) (x y : R) :
    let m := fun a b : R =>
      let t := (ψ * a + b) * ψ * (r - 1)
      (a + t, b + t)
    let lhs1 := m (r * x) y
    let lhs := (r * lhs1.1, lhs1.2)
    let rhs0 := m x y
    let rhs := m (r * rhs0.1) rhs0.2
    lhs.1 = rhs.1 ∧ lhs.2 = rhs.2 := by
  dsimp
  constructor
  · linear_combination
      (x * (1 - 3 * ψ ^ 2 - 2 * ψ ^ 3 + 2 * ψ ^ 4 + ψ ^ 5 + r * ψ ^ 2 - r * ψ ^ 4) +
       y * (-ψ ^ 2 + 2 * ψ ^ 3 + ψ ^ 4 - r * ψ ^ 3)) * hr +
      (x * (1 + ψ - ψ ^ 2 - ψ ^ 3 + r + 2 * r * ψ + 2 * r * ψ ^ 2 - r * ψ ^ 3 - r * ψ ^ 4) +
       y * (-ψ - ψ ^ 2 + r * ψ - r * ψ ^ 2 - r * ψ ^ 3)) * hpsi
  · linear_combination
      (x * (-ψ ^ 3 + 2 * ψ ^ 4 + ψ ^ 5 - r * ψ ^ 4) +
       y * (-ψ ^ 2 + 2 * ψ ^ 3 + ψ ^ 4 - r * ψ ^ 3)) * hr +
      (x * (-ψ ^ 2 - ψ ^ 3 + r * ψ ^ 2 - r * ψ ^ 3 - r * ψ ^ 4) +
       y * (-ψ - ψ ^ 2 + r * ψ - r * ψ ^ 2 - r * ψ ^ 3)) * hpsi

private lemma fib_yb_block3 {R : Type*} [CommRing R] {ψ r : R}
    (hpsi : ψ ^ 2 + ψ - 1 = 0) (hr : r ^ 2 + ψ * r + 1 = 0) (x y z : R) :
    let mA := fun a b c : R =>
      let t := (ψ * a + c) * ψ * (r - 1)
      (a + t, b, c + t)
    let mB := fun a b c : R =>
      let t := (ψ * b + c) * ψ * (r - 1)
      (a, b + t, c + t)
    let a1 := mA x y z
    let a2 := mB a1.1 a1.2.1 a1.2.2
    let lhs := mA a2.1 a2.2.1 a2.2.2
    let b1 := mB x y z
    let b2 := mA b1.1 b1.2.1 b1.2.2
    let rhs := mB b2.1 b2.2.1 b2.2.2
    lhs.1 = rhs.1 ∧ lhs.2.1 = rhs.2.1 ∧ lhs.2.2 = rhs.2.2 := by
  dsimp
  refine ⟨?_, ?_, ?_⟩
  · linear_combination
      (x * (ψ ^ 3 - 2 * ψ ^ 4 - ψ ^ 5 + r * ψ ^ 4) +
       z * (ψ ^ 2 - 2 * ψ ^ 3 - ψ ^ 4 + r * ψ ^ 3)) * hr +
      (x * (ψ ^ 2 + ψ ^ 3 - r * ψ ^ 2 + r * ψ ^ 3 + r * ψ ^ 4) +
       z * (ψ + ψ ^ 2 - r * ψ + r * ψ ^ 2 + r * ψ ^ 3)) * hpsi
  · linear_combination
      (y * (-ψ ^ 3 + 2 * ψ ^ 4 + ψ ^ 5 - r * ψ ^ 4) +
       z * (-ψ ^ 2 + 2 * ψ ^ 3 + ψ ^ 4 - r * ψ ^ 3)) * hr +
      (y * (-ψ ^ 2 - ψ ^ 3 + r * ψ ^ 2 - r * ψ ^ 3 - r * ψ ^ 4) +
       z * (-ψ - ψ ^ 2 + r * ψ - r * ψ ^ 2 - r * ψ ^ 3)) * hpsi
  · linear_combination
      (x * (ψ ^ 3 - 2 * ψ ^ 4 - ψ ^ 5 + r * ψ ^ 4) +
       y * (-ψ ^ 3 + 2 * ψ ^ 4 + ψ ^ 5 - r * ψ ^ 4)) * hr +
      (x * (ψ ^ 2 + ψ ^ 3 - r * ψ ^ 2 + r * ψ ^ 3 + r * ψ ^ 4) +
       y * (-ψ ^ 2 - ψ ^ 3 + r * ψ ^ 2 - r * ψ ^ 3 - r * ψ ^ 4)) * hpsi

/-- Fast table multiplicative inverse on `ZMod 11` (`∀ x ≠ 0, x * zmod11Inv x = 1`). -/
def zmod11Inv (x : ZMod 11) : ZMod 11 :=
  if x = 1 then 1 else if x = 2 then 6 else if x = 3 then 4 else if x = 4 then 3
  else if x = 5 then 9 else if x = 6 then 2 else if x = 7 then 8 else if x = 8 then 7
  else if x = 9 then 5 else if x = 10 then 10 else 0

/-- Projective pivot normalization from `source_adapters.py:214-217` over `ZMod 11`. -/
def fibNormalizeMod11 (v : Fin 5 → ZMod 11) : Fin 5 → ZMod 11 :=
  if v 0 ≠ 0 then fun i => v i * zmod11Inv (v 0)
  else if v 1 ≠ 0 then fun i => v i * zmod11Inv (v 1)
  else if v 2 ≠ 0 then fun i => v i * zmod11Inv (v 2)
  else if v 3 ≠ 0 then fun i => v i * zmod11Inv (v 3)
  else fun i => v i * zmod11Inv (v 4)

/-- **Wave-7 Theorem 5 — Six-Strand Modular Fibonacci Artin Braid Representation (`core_fibonacci`)**:
    1. **Cyclotomic Golden-Ratio Realization over Any Field:** For every field `𝔽` and `z : 𝔽` with
       `z ≠ 1 ∧ z ^ 5 = 1`, `ψ = z + z⁻¹` and `r = -z⁻¹` satisfy `ψ ^ 2 + ψ = 1`, `r ^ 2 + ψ * r + 1 = 0`,
       `r ^ 5 = -1`, and `r ^ 10 = 1`.
    2. **Universal Exact Inverses & Artin `B₆` Braid Group Laws over Any Commutative Ring:**
       Whenever `ψ ^ 2 + ψ = 1` and `r ^ 2 + ψ * r + 1 = 0` (`r_inv = -r - ψ`), every generator `g : Fin 5`
       satisfies `σ_g(r_inv) ∘ σ_g(r) = id`, all `6` non-adjacent pairs commute (`|i - j| ≥ 2`), and all `4`
       adjacent pairs satisfy the exact linear Yang-Baxter braid identity `σ_i ∘ σ_{i+1} ∘ σ_i = σ_{i+1} ∘ σ_i ∘ σ_{i+1}`!
    3. **Concrete `(𝔽_{11}, z = 3)` Receipt Match:** Evaluating word `[1, 2, 3]` (`σ₁` then `σ₂` then `σ₃`)
       on seed `![0, 0, 1, 0, 0]` and functional `![0, 0, 1, 0, -1]` yields normalized residues `(5, 4)`
       for `(z = 3, z⁻¹ = 4)` and `(4, 3)`, matching `obelisk-local` `core_fibonacci_artin_b6_mod11`. -/
theorem modular_fibonacci_six_strand_artin_braid_laws.{u} :
    (∀ {𝔽 : Type u} [Field 𝔽] (z : 𝔽), z ≠ 1 → z ^ 5 = 1 →
      let ψ := z + z⁻¹
      let r := -z⁻¹
      ψ ^ 2 + ψ = 1 ∧ r ^ 2 + ψ * r + 1 = 0 ∧ r ^ 5 = -1 ∧ r ^ 10 = 1) ∧
    (∀ {R : Type u} [CommRing R] (ψ r : R),
      ψ ^ 2 + ψ = 1 → r ^ 2 + ψ * r + 1 = 0 →
      (∀ (g : Fin 5) (v : Fin 5 → R),
        fibBraidStep ψ (-r - ψ) g (fibBraidStep ψ r g v) = v) ∧
      (∀ v : Fin 5 → R,
        fibBraidStep ψ r 0 (fibBraidStep ψ r 2 v) = fibBraidStep ψ r 2 (fibBraidStep ψ r 0 v) ∧
        fibBraidStep ψ r 0 (fibBraidStep ψ r 3 v) = fibBraidStep ψ r 3 (fibBraidStep ψ r 0 v) ∧
        fibBraidStep ψ r 0 (fibBraidStep ψ r 4 v) = fibBraidStep ψ r 4 (fibBraidStep ψ r 0 v) ∧
        fibBraidStep ψ r 1 (fibBraidStep ψ r 3 v) = fibBraidStep ψ r 3 (fibBraidStep ψ r 1 v) ∧
        fibBraidStep ψ r 1 (fibBraidStep ψ r 4 v) = fibBraidStep ψ r 4 (fibBraidStep ψ r 1 v) ∧
        fibBraidStep ψ r 2 (fibBraidStep ψ r 4 v) = fibBraidStep ψ r 4 (fibBraidStep ψ r 2 v)) ∧
      (∀ v : Fin 5 → R,
        fibBraidStep ψ r 0 (fibBraidStep ψ r 1 (fibBraidStep ψ r 0 v)) =
          fibBraidStep ψ r 1 (fibBraidStep ψ r 0 (fibBraidStep ψ r 1 v)) ∧
        fibBraidStep ψ r 1 (fibBraidStep ψ r 2 (fibBraidStep ψ r 1 v)) =
          fibBraidStep ψ r 2 (fibBraidStep ψ r 1 (fibBraidStep ψ r 2 v)) ∧
        fibBraidStep ψ r 2 (fibBraidStep ψ r 3 (fibBraidStep ψ r 2 v)) =
          fibBraidStep ψ r 3 (fibBraidStep ψ r 2 (fibBraidStep ψ r 3 v)) ∧
        fibBraidStep ψ r 3 (fibBraidStep ψ r 4 (fibBraidStep ψ r 3 v)) =
          fibBraidStep ψ r 4 (fibBraidStep ψ r 3 (fibBraidStep ψ r 4 v)))) ∧
    (let ψ11 : ZMod 11 := (3 : ZMod 11) + (4 : ZMod 11)
     let w_fwd := fibNormalizeMod11 (fibBraidStep ψ11 (-4) 2
       (fibNormalizeMod11 (fibBraidStep ψ11 (-4) 1
         (fibNormalizeMod11 (fibBraidStep ψ11 (-4) 0 ![0, 0, 1, 0, 0])))))
     let w_rev := fibNormalizeMod11 (fibBraidStep ψ11 (-3) 2
       (fibNormalizeMod11 (fibBraidStep ψ11 (-3) 1
         (fibNormalizeMod11 (fibBraidStep ψ11 (-3) 0 ![0, 0, 1, 0, 0])))))
     w_fwd 2 - w_fwd 4 = 5 ∧ w_rev 2 - w_rev 4 = 4) := by
  refine ⟨?_, ?_, ?_⟩
  · intro 𝔽 _ z hz1 hz5
    have hz0 : z ≠ 0 := by
      intro h0
      rw [h0] at hz5
      norm_num at hz5
    have hcyc : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0 := by
      have hfac : (z - 1) * (z ^ 4 + z ^ 3 + z ^ 2 + z + 1) = 0 := by
        calc (z - 1) * (z ^ 4 + z ^ 3 + z ^ 2 + z + 1) = z ^ 5 - 1 := by ring
          _ = 0 := by rw [hz5, sub_self]
      exact (mul_eq_zero.mp hfac).resolve_left (sub_ne_zero.mpr hz1)
    have hzz : (z + z⁻¹) * z = z ^ 2 + 1 := by
      rw [add_mul, inv_mul_cancel₀ hz0]
      ring
    have hpsi : (z + z⁻¹) ^ 2 + (z + z⁻¹) = 1 := by
      have hmul : ((z + z⁻¹) ^ 2 + (z + z⁻¹) - 1) * z ^ 2 = 0 := by
        calc ((z + z⁻¹) ^ 2 + (z + z⁻¹) - 1) * z ^ 2
            = ((z + z⁻¹) * z) ^ 2 + ((z + z⁻¹) * z) * z - z ^ 2 := by ring
          _ = (z ^ 2 + 1) ^ 2 + (z ^ 2 + 1) * z - z ^ 2 := by rw [hzz]
          _ = z ^ 4 + z ^ 3 + z ^ 2 + z + 1 := by ring
          _ = 0 := hcyc
      have hsub := (mul_eq_zero.mp hmul).resolve_right (pow_ne_zero 2 hz0)
      exact sub_eq_zero.mp hsub
    have hr : (-z⁻¹) ^ 2 + (z + z⁻¹) * (-z⁻¹) + 1 = 0 := by
      have hzi : z * z⁻¹ = 1 := mul_inv_cancel₀ hz0
      calc (-z⁻¹) ^ 2 + (z + z⁻¹) * (-z⁻¹) + 1
          = -(z * z⁻¹) + 1 := by ring
        _ = 0 := by rw [hzi]; ring
    have hr5 : (-z⁻¹) ^ 5 = -1 := by
      have hzi5 : (z⁻¹) ^ 5 = 1 := by rw [inv_pow, hz5, inv_one]
      calc (-z⁻¹) ^ 5 = -((z⁻¹) ^ 5) := by ring
        _ = -1 := by rw [hzi5]
    have hr10 : (-z⁻¹) ^ 10 = 1 := by
      calc (-z⁻¹) ^ 10 = ((-z⁻¹) ^ 5) ^ 2 := by ring
        _ = (-1) ^ 2 := by rw [hr5]
        _ = 1 := by ring
    exact ⟨hpsi, hr, hr5, hr10⟩
  · intro R _ ψ r hpsi_eq hr
    have hpsi : ψ ^ 2 + ψ - 1 = 0 := by
      rw [hpsi_eq, sub_self]
    have hrinv : r * (-r - ψ) = 1 := by
      calc r * (-r - ψ) = 1 - (r ^ 2 + ψ * r + 1) := by ring
        _ = 1 := by rw [hr, sub_zero]
    have hrinv' : (-r - ψ) * r = 1 := by rw [mul_comm, hrinv]
    refine ⟨?_, ?_, ?_⟩
    · intro g v
      fin_cases g
      · funext i
        (fin_cases i <;> simp [fibBraidStep]) <;>
          rw [← mul_assoc, hrinv', one_mul]
      · have h03 := fib_mix2_comp hpsi r (-r - ψ) (v 0) (v 3)
        have h14 := fib_mix2_comp hpsi r (-r - ψ) (v 1) (v 4)
        rw [hrinv, sub_self] at h03 h14
        funext i; fin_cases i
        · dsimp [fibBraidStep]; rw [h03.1]; ring
        · dsimp [fibBraidStep]; rw [h14.1]; ring
        · rfl
        · dsimp [fibBraidStep]; rw [h03.2]; ring
        · dsimp [fibBraidStep]; rw [h14.2]; ring
      · have h24 := fib_mix2_comp hpsi r (-r - ψ) (v 2) (v 4)
        rw [hrinv, sub_self] at h24
        funext i; fin_cases i
        · dsimp [fibBraidStep]; rw [← mul_assoc, hrinv', one_mul]
        · rfl
        · dsimp [fibBraidStep]; rw [h24.1]; ring
        · rfl
        · dsimp [fibBraidStep]; rw [h24.2]; ring
      · have h01 := fib_mix2_comp hpsi r (-r - ψ) (v 0) (v 1)
        have h34 := fib_mix2_comp hpsi r (-r - ψ) (v 3) (v 4)
        rw [hrinv, sub_self] at h01 h34
        funext i; fin_cases i
        · dsimp [fibBraidStep]; rw [h01.1]; ring
        · dsimp [fibBraidStep]; rw [h01.2]; ring
        · rfl
        · dsimp [fibBraidStep]; rw [h34.1]; ring
        · dsimp [fibBraidStep]; rw [h34.2]; ring
      · funext i
        (fin_cases i <;> simp [fibBraidStep]) <;>
          rw [← mul_assoc, hrinv', one_mul]
    · intro v
      (refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩ <;>
        funext i <;> fin_cases i <;> dsimp [fibBraidStep]) <;>
        ring
    · intro v
      refine ⟨?_, ?_, ?_, ?_⟩
      · have h03 := fib_yb_block2 hpsi hr (v 0) (v 3)
        have h14 := fib_yb_block2 hpsi hr (v 1) (v 4)
        funext i; fin_cases i
        · exact h03.1
        · exact h14.1
        · rfl
        · exact h03.2
        · exact h14.2
      · have h03 := fib_yb_block2 hpsi hr (v 0) (v 3)
        have h124 := fib_yb_block3 hpsi hr (v 1) (v 2) (v 4)
        funext i; fin_cases i
        · exact h03.1.symm
        · exact h124.1
        · exact h124.2.1
        · exact h03.2.symm
        · exact h124.2.2
      · have h01 := fib_yb_block2 hpsi hr (v 0) (v 1)
        have h234 := fib_yb_block3 hpsi hr (v 2) (v 3) (v 4)
        funext i; fin_cases i
        · exact h01.1
        · exact h01.2
        · exact h234.1
        · exact h234.2.1
        · exact h234.2.2
      · have h01 := fib_yb_block2 hpsi hr (v 0) (v 1)
        have h34 := fib_yb_block2 hpsi hr (v 3) (v 4)
        funext i; fin_cases i
        · exact h01.1.symm
        · exact h01.2.symm
        · rfl
        · exact h34.1.symm
        · exact h34.2.symm
  · dsimp only
    have hf1 : fibNormalizeMod11 (fibBraidStep ((3 : ZMod 11) + 4) (-4) 0 ![0, 0, 1, 0, 0]) =
        ![0, 0, 1, 0, 0] := by
      funext i; fin_cases i <;> decide
    rw [hf1]
    have hf2 : fibNormalizeMod11 (fibBraidStep ((3 : ZMod 11) + 4) (-4) 1 ![0, 0, 1, 0, 0]) =
        ![0, 0, 1, 0, 0] := by
      funext i; fin_cases i <;> decide
    rw [hf2]
    have hr1 : fibNormalizeMod11 (fibBraidStep ((3 : ZMod 11) + 4) (-3) 0 ![0, 0, 1, 0, 0]) =
        ![0, 0, 1, 0, 0] := by
      funext i; fin_cases i <;> decide
    rw [hr1]
    have hr2 : fibNormalizeMod11 (fibBraidStep ((3 : ZMod 11) + 4) (-3) 1 ![0, 0, 1, 0, 0]) =
        ![0, 0, 1, 0, 0] := by
      funext i; fin_cases i <;> decide
    rw [hr2]
    decide

/-! ## Section 6: Rectangular Endpoint Mismatch & Parity Otherness Grid Recovery Iff Odd×Odd & Compiled DAG (`core_grid` & `core_compile`) -/

/-- Binary endpoint mismatch matrix `M_{i, j} = a_i + b_j ∈ ZMod 2` (`source_adapters.py:grid`). -/
def binMismatch {R C : ℕ} (a : Fin R → ZMod 2) (b : Fin C → ZMod 2) : Fin R → Fin C → ZMod 2 :=
  fun i j => a i + b j

/-- Row parity vector `ρ_i = ∑_j M_{i, j} ∈ ZMod 2`. -/
def gridRowParity {R C : ℕ} (M : Fin R → Fin C → ZMod 2) (i : Fin R) : ZMod 2 :=
  ∑ j : Fin C, M i j

/-- Column parity vector `γ_j = ∑_i M_{i, j} ∈ ZMod 2`. -/
def gridColParity {R C : ℕ} (M : Fin R → Fin C → ZMod 2) (j : Fin C) : ZMod 2 :=
  ∑ i : Fin R, M i j

/-- Ternary (`Fin 3`) endpoint mismatch matrix `M_{i, j} = (a_i ≠ b_j)` on `3 × 3` (`core_grid` 3-label case). -/
def ternMismatch3 (a b : Fin 3 → Fin 3) : Fin 3 → Fin 3 → ZMod 2 :=
  fun i j => if a i = b j then 0 else 1

/-- Binary decision-DAG node evaluator matching `core.py:apply_program` (`0 => 0`, `1 => 1`, `2 + idx => branch`). -/
def evalDAGNode (branches : List (ℕ × ℕ × ℕ)) : ℕ → ℕ → ℕ → ℕ
  | 0, _, node => node % 2
  | fuel + 1, key, node =>
    if node < 2 then node
    else
      match branches.drop (node - 2) with
      | [] => 0
      | (q, yesN, noN) :: _ =>
        if key.testBit q then evalDAGNode branches fuel key yesN
        else evalDAGNode branches fuel key noN

/-- Multi-root binary decision-DAG evaluator `∑_b eval(root_b) · 2^b` (`core_apply`). -/
def evalDAGProgram (branches : List (ℕ × ℕ × ℕ)) (roots : List ℕ) (key : ℕ) : ℕ :=
  let rec go : List ℕ → ℕ → ℕ
    | [], _ => 0
    | r :: rs, shift =>
      evalDAGNode branches (branches.length + 1) key r * (2 ^ shift) + go rs (shift + 1)
  go roots 0

/-- Exact compiled 6-state `Approval` BDD branches `[[0,1,0],[1,1,0],[2,1,0],[1,0,4]]` from `core_compile_approval_dag`. -/
def approvalCompiledBranches : List (ℕ × ℕ × ℕ) :=
  [(0, 1, 0), (1, 1, 0), (2, 1, 0), (1, 0, 4)]

/-- Exact compiled 6-state `Approval` BDD roots `[2, 3, 5]` from `core_compile_approval_dag`. -/
def approvalCompiledRoots : List ℕ :=
  [2, 3, 5]

/-- **Wave-7 Theorem 6 — Rectangular Endpoint Mismatch Grid Parity Recovery Iff Odd×Odd & Compiled DAG (`core_grid` & `core_apply`)**:
    1. **Universal Odd×Odd Closed-Form Decoder:** Whenever `(R : ZMod 2) = 1` and `(C : ZMod 2) = 1`,
       every binary mismatch grid entry equals `ρ_i + γ_j + ∑_k ρ_k = M_{i, j}`.
    2. **Universal Parity Recovery Biconditional (`2 ≤ R, 2 ≤ C`):** Binary mismatch grids `binMismatch a b`
       are uniquely determined by `(gridRowParity, gridColParity)` **iff** `(R : ZMod 2) = 1 ∧ (C : ZMod 2) = 1`!
    3. **Ternary `3 × 3` Parity Collision (`Fin 3` labels):** `ternMismatch3 ![0,1,2] ![0,1,2]` and
       `ternMismatch3 ![0,0,0] ![0,0,0]` are distinct yet share identical row and column parities `(0, 0, 0)`.
    4. **Compiled `Approval` Decision-DAG Soundness (`core_compile` + `core_apply`):**
       `evalDAGProgram approvalCompiledBranches approvalCompiledRoots` recovers `(encodeApproval s).val`
       across all `6 / 6` `Comp10.Approval` states. -/
theorem binary_otherness_grid_parity_recovery_iff_odd_and_dag_eval :
    (∀ {R C : ℕ}, (R : ZMod 2) = 1 → (C : ZMod 2) = 1 →
      ∀ (a : Fin R → ZMod 2) (b : Fin C → ZMod 2) (i : Fin R) (j : Fin C),
        gridRowParity (binMismatch a b) i + gridColParity (binMismatch a b) j +
          (∑ k : Fin R, gridRowParity (binMismatch a b) k) = binMismatch a b i j) ∧
    (∀ {R C : ℕ}, 2 ≤ R → 2 ≤ C →
      ((∀ (a₁ a₂ : Fin R → ZMod 2) (b₁ b₂ : Fin C → ZMod 2),
          gridRowParity (binMismatch a₁ b₁) = gridRowParity (binMismatch a₂ b₂) →
          gridColParity (binMismatch a₁ b₁) = gridColParity (binMismatch a₂ b₂) →
          binMismatch a₁ b₁ = binMismatch a₂ b₂) ↔
       ((R : ZMod 2) = 1 ∧ (C : ZMod 2) = 1))) ∧
    (ternMismatch3 ![0, 1, 2] ![0, 1, 2] ≠ ternMismatch3 ![0, 0, 0] ![0, 0, 0] ∧
     gridRowParity (ternMismatch3 ![0, 1, 2] ![0, 1, 2]) =
       gridRowParity (ternMismatch3 ![0, 0, 0] ![0, 0, 0]) ∧
     gridColParity (ternMismatch3 ![0, 1, 2] ![0, 1, 2]) =
       gridColParity (ternMismatch3 ![0, 0, 0] ![0, 0, 0])) ∧
    (∀ s : Comp10.Approval,
      evalDAGProgram approvalCompiledBranches approvalCompiledRoots
        (StatefulApproval.encodeApproval s).val = (StatefulApproval.encodeApproval s).val) := by
  have hrow_formula : ∀ {R C : ℕ} (a : Fin R → ZMod 2) (b : Fin C → ZMod 2) (i : Fin R),
      gridRowParity (binMismatch a b) i = (C : ZMod 2) * a i + ∑ j : Fin C, b j := by
    intro R C a b i
    unfold gridRowParity binMismatch
    rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  have hcol_formula : ∀ {R C : ℕ} (a : Fin R → ZMod 2) (b : Fin C → ZMod 2) (j : Fin C),
      gridColParity (binMismatch a b) j = (∑ i : Fin R, a i) + (R : ZMod 2) * b j := by
    intro R C a b j
    unfold gridColParity binMismatch
    rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  have hodd_dec : ∀ {R C : ℕ}, (R : ZMod 2) = 1 → (C : ZMod 2) = 1 →
      ∀ (a : Fin R → ZMod 2) (b : Fin C → ZMod 2) (i : Fin R) (j : Fin C),
        gridRowParity (binMismatch a b) i + gridColParity (binMismatch a b) j +
          (∑ k : Fin R, gridRowParity (binMismatch a b) k) = binMismatch a b i j := by
    intro R C hR hC a b i j
    have hr := hrow_formula a b i
    have hc := hcol_formula a b j
    rw [hC, one_mul] at hr
    rw [hR, one_mul] at hc
    have htot : ∑ k : Fin R, gridRowParity (binMismatch a b) k =
        (∑ k : Fin R, a k) + (∑ l : Fin C, b l) := by
      have hk : ∀ k : Fin R, gridRowParity (binMismatch a b) k = a k + ∑ l : Fin C, b l := by
        intro k; rw [hrow_formula a b k, hC, one_mul]
      simp_rw [hk]
      rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
          nsmul_eq_mul, hR, one_mul]
    rw [hr, hc, htot]
    unfold binMismatch
    calc (a i + ∑ l : Fin C, b l) + ((∑ k : Fin R, a k) + b j) +
            ((∑ k : Fin R, a k) + ∑ l : Fin C, b l)
        = (a i + b j) + ((∑ k : Fin R, a k) + ∑ k : Fin R, a k) +
            ((∑ l : Fin C, b l) + ∑ l : Fin C, b l) := by ring
      _ = a i + b j := by
          rw [zmod2_add_self_w7 (∑ k : Fin R, a k), zmod2_add_self_w7 (∑ l : Fin C, b l)]
          ring
  refine ⟨hodd_dec, ?_, ?_, ?_⟩
  · intro R C hR2 hC2
    constructor
    · intro hinj
      have hz2_dich : ∀ x : ZMod 2, x = 0 ∨ x = 1 := by
        intro x; fin_cases x
        · exact Or.inl rfl
        · exact Or.inr rfl
      refine ⟨?_, ?_⟩
      · rcases hz2_dich (R : ZMod 2) with hR0 | hR1
        · let j₀ : Fin C := ⟨0, by omega⟩
          let j₁ : Fin C := ⟨1, by omega⟩
          have hj01 : j₀ ≠ j₁ := by
            intro h; have hv := congrArg Fin.val h; dsimp [j₀, j₁] at hv; omega
          let b₂ : Fin C → ZMod 2 := fun j =>
            (if j = j₀ then (1 : ZMod 2) else 0) + (if j = j₁ then (1 : ZMod 2) else 0)
          have hsum_b2 : ∑ j : Fin C, b₂ j = 0 := by
            dsimp [b₂]
            rw [Finset.sum_add_distrib]
            simp
            decide
          have hrow_eq : gridRowParity (binMismatch (fun _ : Fin R => (0 : ZMod 2)) (fun _ : Fin C => 0)) =
              gridRowParity (binMismatch (fun _ : Fin R => 0) b₂) := by
            funext i
            rw [hrow_formula, hrow_formula, hsum_b2]
            simp
          have hcol_eq : gridColParity (binMismatch (fun _ : Fin R => (0 : ZMod 2)) (fun _ : Fin C => 0)) =
              gridColParity (binMismatch (fun _ : Fin R => 0) b₂) := by
            funext j
            rw [hcol_formula, hcol_formula, hR0]
            simp
          have hm_eq := hinj _ _ _ _ hrow_eq hcol_eq
          have hcell := congrFun (congrFun hm_eq ⟨0, by omega⟩) j₀
          simp [binMismatch, b₂, hj01] at hcell
        · exact hR1
      · rcases hz2_dich (C : ZMod 2) with hC0 | hC1
        · let i₀ : Fin R := ⟨0, by omega⟩
          let i₁ : Fin R := ⟨1, by omega⟩
          have hi01 : i₀ ≠ i₁ := by
            intro h; have hv := congrArg Fin.val h; dsimp [i₀, i₁] at hv; omega
          let a₂ : Fin R → ZMod 2 := fun i =>
            (if i = i₀ then (1 : ZMod 2) else 0) + (if i = i₁ then (1 : ZMod 2) else 0)
          have hsum_a2 : ∑ i : Fin R, a₂ i = 0 := by
            dsimp [a₂]
            rw [Finset.sum_add_distrib]
            simp
            decide
          have hrow_eq : gridRowParity (binMismatch (fun _ : Fin R => (0 : ZMod 2)) (fun _ : Fin C => 0)) =
              gridRowParity (binMismatch a₂ (fun _ : Fin C => 0)) := by
            funext i
            rw [hrow_formula, hrow_formula, hC0]
            simp
          have hcol_eq : gridColParity (binMismatch (fun _ : Fin R => (0 : ZMod 2)) (fun _ : Fin C => 0)) =
              gridColParity (binMismatch a₂ (fun _ : Fin C => 0)) := by
            funext j
            rw [hcol_formula, hcol_formula, hsum_a2]
            simp
          have hm_eq := hinj _ _ _ _ hrow_eq hcol_eq
          have hcell := congrFun (congrFun hm_eq i₀) ⟨0, by omega⟩
          simp [binMismatch, a₂, hi01] at hcell
        · exact hC1
    · rintro ⟨hR1, hC1⟩ a₁ a₂ b₁ b₂ hrow hcol
      funext i j
      rw [← hodd_dec hR1 hC1 a₁ b₁ i j, ← hodd_dec hR1 hC1 a₂ b₂ i j, hrow, hcol]
  · refine ⟨?_, ?_, ?_⟩
    · intro h
      have h01 := congrFun (congrFun h 0) 1
      revert h01
      decide
    · (funext i; fin_cases i <;> simp [gridRowParity, ternMismatch3, Fin.sum_univ_three]) <;> decide
    · (funext j; fin_cases j <;> simp [gridColParity, ternMismatch3, Fin.sum_univ_three]) <;> decide
  · intro s
    cases s <;> decide

/-! ## Axiom Audit -/

#print axioms symplectic_common_scalar_turn_and_obstruction_duality
#print axioms centralizer_word_code_compression_and_two_slot_update_iff
#print axioms gaussian_link_determinant_dual_and_hermitian_biconditional
#print axioms krylov_flat_vs_curved_pair_readout_observability
#print axioms modular_fibonacci_six_strand_artin_braid_laws
#print axioms binary_otherness_grid_parity_recovery_iff_odd_and_dag_eval

end Lane3.ObeliskSymplecticBraid
