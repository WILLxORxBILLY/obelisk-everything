import Mathlib.Data.ZMod.Basic
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Matrix.Adjugate
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Dimension.RankNullity
import Mathlib.LinearAlgebra.Dimension.DivisionRing
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Quotient.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

set_option autoImplicit false

/-!
# Track 4: Vector-Valued Quadratic Boolean Reuse (P15) and Barg–Zémor Rank-1 Distance Matrix (P14)

Self-contained Mathlib-only Lean 4.36.0 formalization of:
1. Part A (P15):
   - General algebraic framework for unrestricted XOR-AND DAGs over `𝔽₂` (nonlinear feedback
     and Boolean idempotence allowed), First-Gate Decomposability (`first_gate_decomposable`),
     Zero-Defect First-Gate Theorem (`zero_defect_first_gate_mem`), and Zero-Defect Obstruction
     (`zero_defect_obstruction`).
   - Second discrete derivative (`altForm`, `altMatrix`, `altMatrixQ`) and the universal rank
     bound `matRank (altMatrix f) ≤ 2` for every decomposable quadratic form
     (`altMatrix_decomposable_rank_le_two`).
   - Kernel-verified certificates for `GFMul_3 : 𝔽₈ × 𝔽₈ → 𝔽₈` (mod `z³ + z + 1`, `n = 6, m = 3`):
     all 7 nonzero forms have full alternating rank 6 (explicit `6 × 6` inverses), `c_and(GFMul_3) ≥ 4`
     (`gfmul3_no_three_and_dag`), and an explicit 6-AND Karatsuba quadratic circuit
     (`gfmul3_six_and_quadratic_witness`).
   - Kernel-verified certificates for `n = 5` `Gr(3, 10)` Orbit 3 (`rep = [70, 34, 24]`):
     all 7 nonzero forms have alternating rank ≥ 4 (`#decomp = 0`), `c_and ≥ 4`
     (`orbit3_no_three_and_dag`), and an explicit 5-AND quadratic circuit
     (`orbit3_five_and_quadratic_witness`).
2. Part B (P14):
   - General symmetry (`bzMatrix_transpose`), injectivity of `v ↦ v vᵀ` (`outerProd_injective`),
     exact support cardinality `2^m` (`bzIndicator_support_card`), universal nilpotency
     `(M^(m))² = 0` (`bzMatrix_sq_eq_zero`), and universal half-space rank upper bound
     `2 * rank(M^(m)) ≤ 2^{m(m+1)/2}` (`bzMatrix_rank_le_half`) for all `m ≥ 1`.
   - Exact kernel-verified `𝔽₂`-ranks `rank(M^(1)) = 1`, `rank(M^(2)) = 4`, `rank(M^(3)) = 28`
     via explicit matrix factorizations and invertible minors (no `native_decide`).
   - General nilpotency `μ * μ = 0` in the exterior-like algebra `O_E = 𝔽₂[Y_0,…,Y_{E-1}]/(Y_e²)`
     (`exterior_mul_self_eq_zero`) and exact `m = 4` Perfect-Matching cochain complex slice ranks
     `[1, 6, 14, 6, 1]` (total rank `28`) and cohomology `dim H³(O_4, μ_{PM,4}) = 8`.
-/

namespace ObeliskP4

open Matrix Finset

abbrev Bit := ZMod 2

instance : Field Bit where
  inv x := x
  mul_inv_cancel x hx := by
    fin_cases x
    · exact (hx rfl).elim
    · rfl
  inv_zero := rfl
  qsmul := _
  nnqsmul := _

lemma bit_mul_self (x : Bit) : x * x = x := by
  fin_cases x <;> rfl

lemma bit_add_self (x : Bit) : x + x = 0 := by
  fin_cases x <;> rfl

/-! ## Matrix Rank Infrastructure over `𝔽₂` -/

/-- Exact `𝔽₂`-rank of a matrix `M`, defined as `finrank (range M.mulVecLin)`. -/
noncomputable def matRank {m n : Type*} [Fintype m] [Fintype n] [DecidableEq n]
    (M : Matrix m n Bit) : ℕ :=
  Module.finrank Bit (LinearMap.range M.mulVecLin)

lemma matRank_le_cols {m n : Type*} [Fintype m] [Fintype n] [DecidableEq n]
    (M : Matrix m n Bit) : matRank M ≤ Fintype.card n := by
  unfold matRank
  calc Module.finrank Bit (LinearMap.range M.mulVecLin)
      ≤ Module.finrank Bit (n → Bit) := LinearMap.finrank_range_le M.mulVecLin
    _ = Fintype.card n := Module.finrank_pi Bit

lemma matRank_mul_le_left {l m n : Type*} [Fintype l] [Fintype m] [Fintype n]
    [DecidableEq m] [DecidableEq n] (A : Matrix l m Bit) (B : Matrix m n Bit) :
    matRank (A * B) ≤ matRank A := by
  unfold matRank
  apply Submodule.finrank_mono
  rintro _ ⟨v, rfl⟩
  exact ⟨B.mulVec v, by simp [Matrix.mulVec_mulVec]⟩

lemma matRank_add_le {m n : Type*} [Fintype m] [Fintype n] [DecidableEq n]
    (A B : Matrix m n Bit) : matRank (A + B) ≤ matRank A + matRank B := by
  unfold matRank
  have hle : LinearMap.range (A + B).mulVecLin ≤
      LinearMap.range A.mulVecLin ⊔ LinearMap.range B.mulVecLin := by
    rintro _ ⟨v, rfl⟩
    have h1 : A.mulVec v ∈ LinearMap.range A.mulVecLin := ⟨v, rfl⟩
    have h2 : B.mulVec v ∈ LinearMap.range B.mulVecLin := ⟨v, rfl⟩
    have hsum : (A + B).mulVec v = A.mulVec v + B.mulVec v := Matrix.add_mulVec A B v
    simpa [Matrix.mulVecLin_apply, hsum] using Submodule.add_mem_sup h1 h2
  have hsup := Submodule.finrank_sup_add_finrank_inf_eq
    (LinearMap.range A.mulVecLin) (LinearMap.range B.mulVecLin)
  have hmono := Submodule.finrank_mono hle
  omega

lemma matRank_ge_of_submatrix_inv {m n k : Type*} [Fintype m] [Fintype n] [Fintype k]
    [DecidableEq m] [DecidableEq n] [DecidableEq k]
    (M : Matrix m n Bit) (r : k → m) (c : k → n) (V : Matrix k k Bit)
    (hinv : M.submatrix r c * V = 1) :
    Fintype.card k ≤ matRank M := by
  let P : Matrix k m Bit := Matrix.of fun i a => if a = r i then 1 else 0
  let Q : Matrix n k Bit := Matrix.of fun b j => if b = c j then 1 else 0
  have hPMQ : P * M * Q = M.submatrix r c := by
    ext i j
    simp [P, Q, Matrix.mul_apply, Matrix.submatrix_apply]
  have hid : (P * M) * (Q * V) = 1 := by
    calc (P * M) * (Q * V) = (P * M * Q) * V := by simp [Matrix.mul_assoc]
      _ = M.submatrix r c * V := by rw [hPMQ]
      _ = 1 := hinv
  have hsurj : LinearMap.range ((P * M) * (Q * V)).mulVecLin = ⊤ := by
    rw [hid]
    ext v
    simp only [Submodule.mem_top, iff_true, LinearMap.mem_range, Matrix.mulVecLin_apply,
      Matrix.one_mulVec]
    exact ⟨v, rfl⟩
  have hk : Fintype.card k = matRank ((P * M) * (Q * V)) := by
    unfold matRank
    rw [hsurj, finrank_top, Module.finrank_pi]
  have hle1 : matRank ((P * M) * (Q * V)) ≤ matRank (P * M) := matRank_mul_le_left _ _
  have hle2 : matRank (P * M) ≤ matRank M := by
    unfold matRank
    have hcomp : (P * M).mulVecLin = P.mulVecLin.comp M.mulVecLin :=
      LinearMap.ext fun v => funext fun i => by simp [Matrix.mulVec_mulVec]
    rw [hcomp, LinearMap.range_comp]
    exact Submodule.finrank_map_le P.mulVecLin (LinearMap.range M.mulVecLin)
  omega

lemma matRank_eq_of_factorization_and_inv {m n k : Type*} [Fintype m] [Fintype n] [Fintype k]
    [DecidableEq m] [DecidableEq n] [DecidableEq k]
    (M : Matrix m n Bit) (A : Matrix m k Bit) (B : Matrix k n Bit)
    (hfac : M = A * B) (r : k → m) (c : k → n) (V : Matrix k k Bit)
    (hinv : M.submatrix r c * V = 1) :
    matRank M = Fintype.card k := by
  have hle : matRank M ≤ Fintype.card k := by
    rw [hfac]
    exact le_trans (matRank_mul_le_left A B) (matRank_le_cols A)
  have hge : Fintype.card k ≤ matRank M := matRank_ge_of_submatrix_inv M r c V hinv
  omega

lemma matRank_eq_card_of_mul_eq_one {n : Type*} [Fintype n] [DecidableEq n]
    (M V : Matrix n n Bit) (hinv : M * V = 1) :
    matRank M = Fintype.card n := by
  have hge := matRank_ge_of_submatrix_inv M id id V (by simpa [Matrix.submatrix_id_id] using hinv)
  have hle := matRank_le_cols M
  omega

lemma two_mul_matRank_le_of_sq_zero {m : Type*} [Fintype m] [DecidableEq m]
    (M : Matrix m m Bit) (hsq : M * M = 0) :
    2 * matRank M ≤ Fintype.card m := by
  unfold matRank
  have hle : LinearMap.range M.mulVecLin ≤ LinearMap.ker M.mulVecLin := by
    rintro _ ⟨v, rfl⟩
    rw [LinearMap.mem_ker, Matrix.mulVecLin_apply, Matrix.mulVecLin_apply,
      Matrix.mulVec_mulVec, hsq, Matrix.zero_mulVec]
  have hdim_le : Module.finrank Bit (LinearMap.range M.mulVecLin) ≤
      Module.finrank Bit (LinearMap.ker M.mulVecLin) := Submodule.finrank_mono hle
  have hq : Module.finrank Bit ((m → Bit) ⧸ LinearMap.ker M.mulVecLin) =
      Module.finrank Bit (LinearMap.range M.mulVecLin) :=
    LinearEquiv.finrank_eq M.mulVecLin.quotKerEquivRange
  have hrn : Module.finrank Bit ((m → Bit) ⧸ LinearMap.ker M.mulVecLin) +
      Module.finrank Bit (LinearMap.ker M.mulVecLin) = Fintype.card m := by
    rw [Submodule.finrank_quotient_add_finrank, Module.finrank_pi]
  omega

lemma matRank_reindex {m n m' n' : Type*} [Fintype m] [Fintype n] [Fintype m'] [Fintype n']
    [DecidableEq m] [DecidableEq n] [DecidableEq m'] [DecidableEq n']
    (e₁ : m ≃ m') (e₂ : n ≃ n') (M : Matrix m n Bit) :
    matRank (M.reindex e₁ e₂) = matRank M := by
  unfold matRank
  have hle1 : Module.finrank Bit (LinearMap.range (M.reindex e₁ e₂).mulVecLin) ≤
      Module.finrank Bit (LinearMap.range M.mulVecLin) := by
    let f₁ : (m → Bit) →ₗ[Bit] (m' → Bit) := LinearEquiv.funCongrLeft Bit Bit e₁.symm
    let f₂ : (n' → Bit) →ₗ[Bit] (n → Bit) := LinearEquiv.funCongrLeft Bit Bit e₂
    have hcomp : (M.reindex e₁ e₂).mulVecLin = f₁.comp (M.mulVecLin.comp f₂) := by
      refine LinearMap.ext fun v => funext fun i => ?_
      change (∑ j : n', M (e₁.symm i) (e₂.symm j) * v j) =
        ∑ j : n, M (e₁.symm i) j * v (e₂ j)
      exact (Equiv.sum_comp e₂ (fun j => M (e₁.symm i) (e₂.symm j) * v j)).symm.trans
        (Finset.sum_congr rfl fun j _ => by simp)
    rw [hcomp, LinearMap.range_comp, LinearMap.range_comp]
    calc Module.finrank Bit (Submodule.map f₁ (Submodule.map M.mulVecLin (LinearMap.range f₂)))
        ≤ Module.finrank Bit (Submodule.map M.mulVecLin (LinearMap.range f₂)) :=
          Submodule.finrank_map_le _ _
      _ ≤ Module.finrank Bit (LinearMap.range M.mulVecLin) := by
          apply Submodule.finrank_mono
          rintro _ ⟨x, _, rfl⟩
          exact ⟨x, rfl⟩
  have hle2 : Module.finrank Bit (LinearMap.range M.mulVecLin) ≤
      Module.finrank Bit (LinearMap.range (M.reindex e₁ e₂).mulVecLin) := by
    let f₁ : (m' → Bit) →ₗ[Bit] (m → Bit) := LinearEquiv.funCongrLeft Bit Bit e₁
    let f₂ : (n → Bit) →ₗ[Bit] (n' → Bit) := LinearEquiv.funCongrLeft Bit Bit e₂.symm
    have hcomp : M.mulVecLin = f₁.comp ((M.reindex e₁ e₂).mulVecLin.comp f₂) := by
      refine LinearMap.ext fun v => funext fun i => ?_
      change (∑ j : n, M i j * v j) =
        ∑ j : n', M (e₁.symm (e₁ i)) (e₂.symm j) * v (e₂.symm j)
      rw [Equiv.symm_apply_apply]
      exact (Equiv.sum_comp e₂.symm (fun j => M i j * v j)).symm
    rw [hcomp, LinearMap.range_comp, LinearMap.range_comp]
    calc Module.finrank Bit (Submodule.map f₁ (Submodule.map (M.reindex e₁ e₂).mulVecLin (LinearMap.range f₂)))
        ≤ Module.finrank Bit (Submodule.map (M.reindex e₁ e₂).mulVecLin (LinearMap.range f₂)) :=
          Submodule.finrank_map_le _ _
      _ ≤ Module.finrank Bit (LinearMap.range (M.reindex e₁ e₂).mulVecLin) := by
          apply Submodule.finrank_mono
          rintro _ ⟨x, _, rfl⟩
          exact ⟨x, rfl⟩
  omega

/-! ## Fast Bitmask Matrix Multiplication Bridge (Kernel-Checked, Zero `native_decide`) -/

def bitAt (mask : ℕ) (k : ℕ) : Bit :=
  if mask.testBit k then 1 else 0

lemma bitAt_xor (a b k : ℕ) : bitAt (a ^^^ b) k = bitAt a k + bitAt b k := by
  unfold bitAt
  rw [Nat.testBit_xor]
  cases a.testBit k <;> cases b.testBit k <;> rfl

lemma bitAt_zero (k : ℕ) : bitAt 0 k = 0 := by
  simp [bitAt]

def xorFold {m : ℕ} (a : ℕ) (B : Fin m → ℕ) : ℕ :=
  (List.finRange m).foldl (fun acc k => if a.testBit k.1 then acc ^^^ B k else acc) 0

lemma bitAt_foldl_xor {α : Type*} (l : List α) (f : α → ℕ) (p : α → Bool) (init j : ℕ) :
    bitAt (l.foldl (fun acc x => if p x then acc ^^^ f x else acc) init) j =
      bitAt init j + (l.map (fun x => if p x then bitAt (f x) j else 0)).sum := by
  induction l generalizing init with
  | nil => simp
  | cons x xs ih =>
    simp only [List.foldl_cons, List.map_cons, List.sum_cons]
    rw [ih]
    cases hpx : p x
    · simp
    · simp [bitAt_xor, add_assoc]

lemma sum_fin_eq_list_finRange_sum {m : ℕ} (f : Fin m → Bit) :
    ∑ k : Fin m, f k = ((List.finRange m).map f).sum := by
  have hnodup : (List.finRange m).Nodup := List.nodup_finRange m
  have hset : (List.finRange m).toFinset = Finset.univ := by
    ext x; simp
  rw [← hset, List.sum_toFinset f hnodup]

lemma bitAt_xorFold {m : ℕ} (a : ℕ) (B : Fin m → ℕ) (j : ℕ) :
    bitAt (xorFold a B) j = ∑ k : Fin m, bitAt a k.1 * bitAt (B k) j := by
  unfold xorFold
  rw [bitAt_foldl_xor, bitAt_zero, zero_add, sum_fin_eq_list_finRange_sum]
  congr 1
  apply List.map_congr_left
  intro k _
  unfold bitAt
  cases a.testBit k.1 <;> simp

lemma matrix_mul_eq_of_xorFold {l m n : ℕ}
    (M : Matrix (Fin l) (Fin n) Bit)
    (Arow : Fin l → ℕ) (Brow : Fin m → ℕ) (Mrow : Fin l → ℕ)
    (hM : ∀ i j, M i j = bitAt (Mrow i) j.1)
    (hcheck : ∀ i : Fin l, xorFold (Arow i) Brow = Mrow i) :
    M = (Matrix.of fun i (k : Fin m) => bitAt (Arow i) k.1) *
        (Matrix.of fun (k : Fin m) j => bitAt (Brow k) j.1) := by
  ext i j
  rw [hM i j, ← hcheck i, bitAt_xorFold]
  rfl

/-! ## Part A.1: Unrestricted XOR-AND DAGs, First-Gate Decomposability, and Zero-Defect Obstruction -/

abbrev BoolFn (n : ℕ) := (Fin n → Bit) → Bit

def isAffine {n : ℕ} (f : BoolFn n) : Prop :=
  ∃ (c : Bit) (w : Fin n → Bit), ∀ x, f x = c + ∑ i, w i * x i

def affineSubmodule (n : ℕ) : Submodule Bit (BoolFn n) where
  carrier := { f | isAffine f }
  add_mem' := by
    rintro f g ⟨cf, wf, hf⟩ ⟨cg, wg, hg⟩
    refine ⟨cf + cg, wf + wg, fun x => ?_⟩
    simp only [Pi.add_apply, hf x, hg x, add_mul, Finset.sum_add_distrib]
    ring
  zero_mem' := ⟨0, 0, fun _ => by simp⟩
  smul_mem' := by
    rintro a f ⟨cf, wf, hf⟩
    refine ⟨a * cf, a • wf, fun x => ?_⟩
    simp only [Pi.smul_apply, smul_eq_mul, hf x, mul_add, Finset.mul_sum, mul_assoc]

def isDecomposable {n : ℕ} (f : BoolFn n) : Prop :=
  ∃ u v : BoolFn n, isAffine u ∧ isAffine v ∧ ∀ x, f x = u x * v x

structure AndGateDAG (n s : ℕ) where
  linU : Fin s → BoolFn n
  linV : Fin s → BoolFn n
  linU_aff : ∀ i, isAffine (linU i)
  linV_aff : ∀ i, isAffine (linV i)
  fbU : Fin s → Fin s → Bit
  fbV : Fin s → Fin s → Bit

def AndGateDAG.evalGate {n s : ℕ} (dag : AndGateDAG n s) (i : Fin s) : BoolFn n :=
  fun x =>
    let u := dag.linU i x +
      ∑ j : Fin s, if _ : j.1 < i.1 then dag.fbU i j * dag.evalGate j x else 0
    let v := dag.linV i x +
      ∑ j : Fin s, if _ : j.1 < i.1 then dag.fbV i j * dag.evalGate j x else 0
    u * v
termination_by i.1

theorem first_gate_decomposable {n s : ℕ} (hs : 0 < s) (dag : AndGateDAG n s) :
    isDecomposable (dag.evalGate ⟨0, hs⟩) := by
  refine ⟨dag.linU ⟨0, hs⟩, dag.linV ⟨0, hs⟩, dag.linU_aff ⟨0, hs⟩, dag.linV_aff ⟨0, hs⟩, fun x => ?_⟩
  rw [AndGateDAG.evalGate]
  simp

theorem zero_defect_first_gate_mem {n s : ℕ} (hs : 0 < s) (dag : AndGateDAG n s)
    (Q : Submodule Bit (BoolFn n ⧸ affineSubmodule n))
    (hdim : Module.finrank Bit Q = s)
    (hQ : Q ≤ Submodule.span Bit (Set.range (fun i : Fin s =>
      (affineSubmodule n).mkQ (dag.evalGate i)))) :
    (affineSubmodule n).mkQ (dag.evalGate ⟨0, hs⟩) ∈ Q ∧
    (affineSubmodule n).mkQ (dag.evalGate ⟨0, hs⟩) ≠ 0 := by
  set g : Fin s → BoolFn n ⧸ affineSubmodule n :=
    fun i => (affineSubmodule n).mkQ (dag.evalGate i)
  set S : Submodule Bit (BoolFn n ⧸ affineSubmodule n) := Submodule.span Bit (Set.range g)
  have hS_le : Module.finrank Bit S ≤ s := by
    calc Module.finrank Bit S
        ≤ Fintype.card (Fin s) := finrank_range_le_card g
      _ = s := Fintype.card_fin s
  have hQ_eq_S : Q = S := Submodule.eq_of_le_of_finrank_le hQ (by omega)
  refine ⟨?_, ?_⟩
  · rw [hQ_eq_S]
    exact Submodule.subset_span ⟨⟨0, hs⟩, rfl⟩
  · intro hg0
    -- If `g 0 = 0`, then `S` is spanned by the remaining `s - 1` gates, contradicting `finrank S = s`.
    let gTail : Fin (s - 1) → BoolFn n ⧸ affineSubmodule n :=
      fun j => g ⟨j.1 + 1, by omega⟩
    have hS_sub : S ≤ Submodule.span Bit (Set.range gTail) := by
      rw [Submodule.span_le]
      rintro _ ⟨i, rfl⟩
      by_cases hi : i.1 = 0
      · have hi0 : i = ⟨0, hs⟩ := Fin.ext hi
        have hg0' : g ⟨0, hs⟩ = 0 := hg0
        rw [hi0, hg0']
        exact Submodule.zero_mem _
      · exact Submodule.subset_span ⟨⟨i.1 - 1, by omega⟩, by
          show g ⟨i.1 - 1 + 1, _⟩ = g i
          congr 1; apply Fin.ext; dsimp; omega⟩
    have hle_tail : Module.finrank Bit S ≤ s - 1 := by
      calc Module.finrank Bit S
          ≤ Module.finrank Bit (Submodule.span Bit (Set.range gTail)) := Submodule.finrank_mono hS_sub
        _ ≤ Fintype.card (Fin (s - 1)) := finrank_range_le_card gTail
        _ = s - 1 := Fintype.card_fin (s - 1)
    rw [← hQ_eq_S, hdim] at hle_tail
    omega

theorem zero_defect_obstruction {n s : ℕ} (hs : 0 < s)
    (Q : Submodule Bit (BoolFn n ⧸ affineSubmodule n))
    (hdim : Module.finrank Bit Q = s)
    (hnodec : ∀ f : BoolFn n, isDecomposable f →
      (affineSubmodule n).mkQ f ∈ Q → (affineSubmodule n).mkQ f = 0) :
    ¬ ∃ dag : AndGateDAG n s,
      Q ≤ Submodule.span Bit (Set.range (fun i : Fin s =>
        (affineSubmodule n).mkQ (dag.evalGate i))) := by
  rintro ⟨dag, hQ⟩
  obtain ⟨hmem, hne⟩ := zero_defect_first_gate_mem hs dag Q hdim hQ
  exact hne (hnodec _ (first_gate_decomposable hs dag) hmem)

/-! ## Part A.2: Alternating 2-Forms and Rank ≤ 2 for Decomposable Quadratics -/

def altForm {n : ℕ} (f : BoolFn n) (x y : Fin n → Bit) : Bit :=
  f (x + y) + f x + f y + f 0

def altMatrix {n : ℕ} (f : BoolFn n) : Matrix (Fin n) (Fin n) Bit :=
  Matrix.of fun i j => altForm f (Pi.single i 1) (Pi.single j 1)

lemma altForm_affine {n : ℕ} {f : BoolFn n} (hf : isAffine f) (x y : Fin n → Bit) :
    altForm f x y = 0 := by
  rcases hf with ⟨c, w, h⟩
  unfold altForm
  simp only [h, Pi.add_apply, Pi.zero_apply, mul_add, mul_zero, Finset.sum_add_distrib,
    Finset.sum_const_zero, add_zero]
  have h2 : ∀ z : Bit, z + z = 0 := bit_add_self
  calc (c + (∑ i, w i * x i + ∑ i, w i * y i)) + (c + ∑ i, w i * x i) + (c + ∑ i, w i * y i) + c
      = ((c + c) + (c + c)) +
          ((∑ i, w i * x i + ∑ i, w i * x i) + (∑ i, w i * y i + ∑ i, w i * y i)) := by ring
    _ = 0 := by simp [h2]

lemma altMatrix_affine {n : ℕ} {f : BoolFn n} (hf : isAffine f) :
    altMatrix f = 0 := by
  ext i j
  exact altForm_affine hf _ _

lemma altMatrix_add {n : ℕ} (f g : BoolFn n) :
    altMatrix (f + g) = altMatrix f + altMatrix g := by
  ext i j
  simp only [altMatrix, altForm, Matrix.of_apply, Matrix.add_apply, Pi.add_apply]
  ring

lemma altMatrix_smul {n : ℕ} (a : Bit) (f : BoolFn n) :
    altMatrix (a • f) = a • altMatrix f := by
  ext i j
  simp only [altMatrix, altForm, Matrix.of_apply, Matrix.smul_apply, Pi.smul_apply, smul_eq_mul]
  ring

def altMatrixLM (n : ℕ) : BoolFn n →ₗ[Bit] Matrix (Fin n) (Fin n) Bit where
  toFun := altMatrix
  map_add' := altMatrix_add
  map_smul' := altMatrix_smul

def altMatrixQ (n : ℕ) : (BoolFn n ⧸ affineSubmodule n) →ₗ[Bit] Matrix (Fin n) (Fin n) Bit :=
  (affineSubmodule n).liftQ (altMatrixLM n) (fun _ hf => altMatrix_affine hf)

lemma altForm_prod_affine {n : ℕ} {u v : BoolFn n}
    (cu cv : Bit) (wu wv : Fin n → Bit)
    (hu : ∀ x, u x = cu + ∑ i, wu i * x i)
    (hv : ∀ x, v x = cv + ∑ i, wv i * x i)
    (x y : Fin n → Bit) :
    altForm (fun z => u z * v z) x y =
      (∑ i, wu i * x i) * (∑ j, wv j * y j) + (∑ i, wu i * y i) * (∑ j, wv j * x j) := by
  unfold altForm
  dsimp only
  have huxy : u (x + y) = cu + (∑ i, wu i * x i + ∑ i, wu i * y i) := by
    rw [hu]; simp [mul_add, Finset.sum_add_distrib]
  have hvxy : v (x + y) = cv + (∑ i, wv i * x i + ∑ i, wv i * y i) := by
    rw [hv]; simp [mul_add, Finset.sum_add_distrib]
  have hu0 : u 0 = cu := by rw [hu]; simp
  have hv0 : v 0 = cv := by rw [hv]; simp
  rw [huxy, hvxy, hu x, hv x, hu y, hv y, hu0, hv0]
  set ax := ∑ i, wu i * x i
  set ay := ∑ i, wu i * y i
  set bx := ∑ i, wv i * x i
  set by_ := ∑ i, wv i * y i
  have h2 : ∀ z : Bit, z + z = 0 := bit_add_self
  calc (cu + (ax + ay)) * (cv + (bx + by_)) + (cu + ax) * (cv + bx) +
          (cu + ay) * (cv + by_) + cu * cv
      = ((cu * cv + cu * cv) + (cu * cv + cu * cv)) +
        ((cu * bx + cu * bx) + (cu * by_ + cu * by_)) +
        ((ax * cv + ax * cv) + (ay * cv + ay * cv)) +
        ((ax * bx + ax * bx) + (ay * by_ + ay * by_)) +
        (ax * by_ + ay * bx) := by ring
    _ = ax * by_ + ay * bx := by simp [h2]

theorem altMatrix_decomposable_rank_le_two {n : ℕ} {f : BoolFn n} (hf : isDecomposable f) :
    matRank (altMatrix f) ≤ 2 := by
  rcases hf with ⟨u, v, ⟨cu, wu, hu⟩, ⟨cv, wv, hv⟩, hfv⟩
  have hmat : altMatrix f =
      Matrix.of (fun i j => wu i * wv j) + Matrix.of (fun i j => wv i * wu j) := by
    ext i j
    have hfn : f = fun z => u z * v z := funext hfv
    rw [hfn]
    simp only [altMatrix, Matrix.of_apply, Matrix.add_apply]
    rw [altForm_prod_affine cu cv wu wv hu hv]
    simp [Pi.single_apply, mul_comm]
  rw [hmat]
  have hr1 : ∀ a b : Fin n → Bit, matRank (Matrix.of fun i j => a i * b j) ≤ 1 := by
    intro a b
    have hfac : Matrix.of (fun i j => a i * b j) =
        Matrix.of (fun i (_ : Fin 1) => a i) * Matrix.of (fun (_ : Fin 1) j => b j) := by
      ext i j; simp [Matrix.mul_apply]
    rw [hfac]
    calc matRank (Matrix.of (fun i (_ : Fin 1) => a i) * Matrix.of (fun (_ : Fin 1) j => b j))
        ≤ matRank (Matrix.of (fun i (_ : Fin 1) => a i)) := matRank_mul_le_left _ _
      _ ≤ Fintype.card (Fin 1) := matRank_le_cols _
      _ = 1 := Fintype.card_fin 1
  calc matRank (Matrix.of (fun i j => wu i * wv j) + Matrix.of (fun i j => wv i * wu j))
      ≤ matRank (Matrix.of fun i j => wu i * wv j) +
          matRank (Matrix.of fun i j => wv i * wu j) := matRank_add_le _ _
    _ ≤ 1 + 1 := Nat.add_le_add (hr1 wu wv) (hr1 wv wu)
    _ = 2 := rfl

theorem zero_defect_obstruction_of_rank_gt_two {n s : ℕ} (hs : 0 < s)
    (Q : Submodule Bit (BoolFn n ⧸ affineSubmodule n))
    (hdim : Module.finrank Bit Q = s)
    (hrk : ∀ q ∈ Q, q ≠ 0 → 2 < matRank (altMatrixQ n q)) :
    ¬ ∃ dag : AndGateDAG n s,
      Q ≤ Submodule.span Bit (Set.range (fun i : Fin s =>
        (affineSubmodule n).mkQ (dag.evalGate i))) := by
  refine zero_defect_obstruction hs Q hdim (fun f hf hmem => ?_)
  by_contra hne
  have hgt := hrk _ hmem hne
  have hle : matRank (altMatrixQ n ((affineSubmodule n).mkQ f)) ≤ 2 := by
    simpa [altMatrixQ, altMatrixLM] using altMatrix_decomposable_rank_le_two hf
  omega

/-! ## Part A.3: `GFMul_3 : 𝔽₈ × 𝔽₈ → 𝔽₈` (mod `z³ + z + 1`, `n = 6, m = 3`) -/

def gfmul3_c0 : BoolFn 6 := fun x => x 0 * x 3 + x 1 * x 5 + x 2 * x 4
def gfmul3_c1 : BoolFn 6 := fun x => x 0 * x 4 + x 1 * x 3 + x 1 * x 5 + x 2 * x 4 + x 2 * x 5
def gfmul3_c2 : BoolFn 6 := fun x => x 0 * x 5 + x 1 * x 4 + x 2 * x 3 + x 2 * x 5

def gfmul3Basis : Fin 3 → BoolFn 6 := ![gfmul3_c0, gfmul3_c1, gfmul3_c2]

def gfmul3Subspace : Submodule Bit (BoolFn 6 ⧸ affineSubmodule 6) :=
  Submodule.span Bit (Set.range fun i : Fin 3 => (affineSubmodule 6).mkQ (gfmul3Basis i))

def gfmul3InvRows (k0 k1 k2 : Bit) : Fin 6 → ℕ :=
  if k0 = 1 ∧ k1 = 0 ∧ k2 = 0 then ![8, 32, 16, 1, 4, 2]
  else if k0 = 0 ∧ k1 = 1 ∧ k2 = 0 then ![56, 8, 40, 7, 1, 5]
  else if k0 = 1 ∧ k1 = 1 ∧ k2 = 0 then ![16, 24, 32, 2, 3, 4]
  else if k0 = 0 ∧ k1 = 0 ∧ k2 = 1 then ![40, 16, 8, 5, 2, 1]
  else if k0 = 1 ∧ k1 = 0 ∧ k2 = 1 then ![48, 40, 56, 6, 5, 7]
  else if k0 = 0 ∧ k1 = 1 ∧ k2 = 1 then ![24, 56, 48, 3, 7, 6]
  else ![32, 48, 24, 4, 6, 3]

def gfmul3InvMat (k0 k1 k2 : Bit) : Matrix (Fin 6) (Fin 6) Bit :=
  Matrix.of fun i j => bitAt (gfmul3InvRows k0 k1 k2 i) j.1

/-- Every nonzero linear combination of the `GFMul_3` alternating matrices has an explicit
    `6 × 6` inverse over `𝔽₂` (hence full alternating rank 6). -/
theorem gfmul3_all_nonzero_inv :
    ∀ k0 k1 k2 : Bit, (k0 ≠ 0 ∨ k1 ≠ 0 ∨ k2 ≠ 0) →
      (k0 • altMatrix gfmul3_c0 + k1 • altMatrix gfmul3_c1 + k2 • altMatrix gfmul3_c2) *
        gfmul3InvMat k0 k1 k2 = 1 := by
  decide

lemma span_three_mem {V : Type*} [AddCommGroup V] [Module Bit V] (v : Fin 3 → V)
    {x : V} (hx : x ∈ Submodule.span Bit (Set.range v)) :
    ∃ k0 k1 k2 : Bit, x = k0 • v 0 + k1 • v 1 + k2 • v 2 := by
  rw [Submodule.mem_span_range_iff_exists_fun] at hx
  rcases hx with ⟨c, rfl⟩
  exact ⟨c 0, c 1, c 2, by simp [Fin.sum_univ_three, add_assoc]⟩

theorem gfmul3_all_nonzero_rank_six :
    ∀ q ∈ gfmul3Subspace, q ≠ 0 → matRank (altMatrixQ 6 q) = 6 := by
  intro q hq hne
  rcases span_three_mem _ hq with ⟨k0, k1, k2, rfl⟩
  have hknz : k0 ≠ 0 ∨ k1 ≠ 0 ∨ k2 ≠ 0 := by
    by_contra h
    have h0 : k0 = 0 ∧ k1 = 0 ∧ k2 = 0 := by tauto
    rcases h0 with ⟨rfl, rfl, rfl⟩
    exact hne (by simp)
  have hmap : altMatrixQ 6 (k0 • (affineSubmodule 6).mkQ (gfmul3Basis 0) +
      k1 • (affineSubmodule 6).mkQ (gfmul3Basis 1) +
      k2 • (affineSubmodule 6).mkQ (gfmul3Basis 2)) =
      k0 • altMatrix gfmul3_c0 + k1 • altMatrix gfmul3_c1 + k2 • altMatrix gfmul3_c2 := by
    simp [map_add, map_smul, altMatrixQ, altMatrixLM, gfmul3Basis]
  rw [hmap]
  simpa using matRank_eq_card_of_mul_eq_one _ (gfmul3InvMat k0 k1 k2)
    (gfmul3_all_nonzero_inv k0 k1 k2 hknz)

theorem gfmul3_finrank_eq_three : Module.finrank Bit gfmul3Subspace = 3 := by
  have hli : LinearIndependent Bit (fun i : Fin 3 => (affineSubmodule 6).mkQ (gfmul3Basis i)) := by
    rw [Fintype.linearIndependent_iff]
    intro c hc
    have hmap : altMatrixQ 6 (∑ i : Fin 3, c i • (affineSubmodule 6).mkQ (gfmul3Basis i)) = 0 := by
      rw [hc, map_zero]
    have hcomb : altMatrixQ 6 (∑ i : Fin 3, c i • (affineSubmodule 6).mkQ (gfmul3Basis i)) =
        c 0 • altMatrix gfmul3_c0 + c 1 • altMatrix gfmul3_c1 + c 2 • altMatrix gfmul3_c2 := by
      rw [Fin.sum_univ_three]
      simp [map_add, map_smul, altMatrixQ, altMatrixLM, gfmul3Basis, add_assoc]
    rw [hcomb] at hmap
    have hzero : c 0 = 0 ∧ c 1 = 0 ∧ c 2 = 0 := by
      by_contra h
      have hknz : c 0 ≠ 0 ∨ c 1 ≠ 0 ∨ c 2 ≠ 0 := by tauto
      have hinv := gfmul3_all_nonzero_inv (c 0) (c 1) (c 2) hknz
      rw [hmap, Matrix.zero_mul] at hinv
      have h01 : (0 : Bit) = 1 := congr_fun (congr_fun hinv 0) 0
      exact (by decide : (0 : Bit) ≠ 1) h01
    intro i
    fin_cases i <;> simp [hzero]
  have hcard : Module.finrank Bit gfmul3Subspace = Fintype.card (Fin 3) :=
    finrank_span_eq_card hli
  exact hcard

/-- **`GFMul_3` Zero-Defect Lower Bound**: no unrestricted 3-AND DAG can compute `GFMul_3`
    (`c_and(GFMul_3) ≥ 4`). -/
theorem gfmul3_no_three_and_dag :
    ¬ ∃ dag : AndGateDAG 6 3,
      gfmul3Subspace ≤ Submodule.span Bit (Set.range (fun i : Fin 3 =>
        (affineSubmodule 6).mkQ (dag.evalGate i))) :=
  zero_defect_obstruction_of_rank_gt_two (by decide) gfmul3Subspace gfmul3_finrank_eq_three
    (fun q hq hne => by rw [gfmul3_all_nonzero_rank_six q hq hne]; decide)

/-- **`GFMul_3` 6-AND Karatsuba Quadratic Witness**: explicit 6-product quadratic circuit
    computing `(c₀, c₁, c₂)` identically on all `𝔽₂⁶` (`c_and^(2)(GFMul_3) ≤ 6`). -/
theorem gfmul3_six_and_quadratic_witness (x : Fin 6 → Bit) :
    let p0 := x 0 * x 3
    let p1 := x 1 * x 4
    let p2 := x 2 * x 5
    let p3 := (x 0 + x 1) * (x 3 + x 4)
    let p4 := (x 0 + x 2) * (x 3 + x 5)
    let p5 := (x 1 + x 2) * (x 4 + x 5)
    gfmul3_c0 x = p0 + p1 + p2 + p5 ∧
    gfmul3_c1 x = p0 + p3 + p5 ∧
    gfmul3_c2 x = p0 + p1 + p4 := by
  dsimp only [gfmul3_c0, gfmul3_c1, gfmul3_c2]
  have h2 : ∀ z : Bit, z + z = 0 := bit_add_self
  refine ⟨?_, ?_, ?_⟩
  · calc x 0 * x 3 + x 1 * x 5 + x 2 * x 4
        = x 0 * x 3 + (x 1 * x 4 + x 1 * x 4) + (x 2 * x 5 + x 2 * x 5) +
            x 1 * x 5 + x 2 * x 4 := by simp [h2]
      _ = x 0 * x 3 + x 1 * x 4 + x 2 * x 5 + (x 1 + x 2) * (x 4 + x 5) := by ring
  · calc x 0 * x 4 + x 1 * x 3 + x 1 * x 5 + x 2 * x 4 + x 2 * x 5
        = (x 0 * x 3 + x 0 * x 3) + (x 1 * x 4 + x 1 * x 4) +
            x 0 * x 4 + x 1 * x 3 + x 1 * x 5 + x 2 * x 4 + x 2 * x 5 := by simp [h2]
      _ = x 0 * x 3 + (x 0 + x 1) * (x 3 + x 4) + (x 1 + x 2) * (x 4 + x 5) := by ring
  · calc x 0 * x 5 + x 1 * x 4 + x 2 * x 3 + x 2 * x 5
        = (x 0 * x 3 + x 0 * x 3) + x 0 * x 5 + x 1 * x 4 + x 2 * x 3 + x 2 * x 5 := by simp [h2]
      _ = x 0 * x 3 + x 1 * x 4 + (x 0 + x 2) * (x 3 + x 5) := by ring

/-! ## Part A.4: `n = 5` `Gr(3, 10)` Unique `c_and^(2) = 5` Orbit (Orbit 3, `rep = [70, 34, 24]`) -/

def orbit3_q0 : BoolFn 5 := fun x => x 0 * x 2 + x 0 * x 3 + x 1 * x 4
def orbit3_q1 : BoolFn 5 := fun x => x 0 * x 2 + x 1 * x 3
def orbit3_q2 : BoolFn 5 := fun x => x 0 * x 4 + x 1 * x 2

def orbit3Basis : Fin 3 → BoolFn 5 := ![orbit3_q0, orbit3_q1, orbit3_q2]

def orbit3Subspace : Submodule Bit (BoolFn 5 ⧸ affineSubmodule 5) :=
  Submodule.span Bit (Set.range fun i : Fin 3 => (affineSubmodule 5).mkQ (orbit3Basis i))

/-- Every nonzero linear combination in `n = 5` Orbit 3 has a `4 × 4` principal submatrix
    with determinant 1 (hence alternating rank 4, so `#decomp = 0`). -/
theorem orbit3_all_nonzero_subdet_one :
    ∀ k0 k1 k2 : Bit, (k0 ≠ 0 ∨ k1 ≠ 0 ∨ k2 ≠ 0) →
      ∃ dropIdx : Fin 5,
        let M := k0 • altMatrix orbit3_q0 + k1 • altMatrix orbit3_q1 + k2 • altMatrix orbit3_q2
        (M.submatrix dropIdx.succAbove dropIdx.succAbove).det = 1 := by
  decide

theorem orbit3_all_nonzero_rank_ge_four :
    ∀ q ∈ orbit3Subspace, q ≠ 0 → 4 ≤ matRank (altMatrixQ 5 q) := by
  intro q hq hne
  rcases span_three_mem _ hq with ⟨k0, k1, k2, rfl⟩
  have hknz : k0 ≠ 0 ∨ k1 ≠ 0 ∨ k2 ≠ 0 := by
    by_contra h
    have h0 : k0 = 0 ∧ k1 = 0 ∧ k2 = 0 := by tauto
    rcases h0 with ⟨rfl, rfl, rfl⟩
    exact hne (by simp)
  have hmap : altMatrixQ 5 (k0 • (affineSubmodule 5).mkQ (orbit3Basis 0) +
      k1 • (affineSubmodule 5).mkQ (orbit3Basis 1) +
      k2 • (affineSubmodule 5).mkQ (orbit3Basis 2)) =
      k0 • altMatrix orbit3_q0 + k1 • altMatrix orbit3_q1 + k2 • altMatrix orbit3_q2 := by
    simp [map_add, map_smul, altMatrixQ, altMatrixLM, orbit3Basis]
  rw [hmap]
  rcases orbit3_all_nonzero_subdet_one k0 k1 k2 hknz with ⟨dropIdx, hdet⟩
  set M := k0 • altMatrix orbit3_q0 + k1 • altMatrix orbit3_q1 + k2 • altMatrix orbit3_q2
  have hinv : M.submatrix dropIdx.succAbove dropIdx.succAbove *
      (M.submatrix dropIdx.succAbove dropIdx.succAbove).adjugate = 1 := by
    simpa [hdet] using Matrix.mul_adjugate (M.submatrix dropIdx.succAbove dropIdx.succAbove)
  simpa using matRank_ge_of_submatrix_inv M dropIdx.succAbove dropIdx.succAbove _ hinv

theorem orbit3_finrank_eq_three : Module.finrank Bit orbit3Subspace = 3 := by
  have hli : LinearIndependent Bit (fun i : Fin 3 => (affineSubmodule 5).mkQ (orbit3Basis i)) := by
    rw [Fintype.linearIndependent_iff]
    intro c hc
    have hmap : altMatrixQ 5 (∑ i : Fin 3, c i • (affineSubmodule 5).mkQ (orbit3Basis i)) = 0 := by
      rw [hc, map_zero]
    have hcomb : altMatrixQ 5 (∑ i : Fin 3, c i • (affineSubmodule 5).mkQ (orbit3Basis i)) =
        c 0 • altMatrix orbit3_q0 + c 1 • altMatrix orbit3_q1 + c 2 • altMatrix orbit3_q2 := by
      rw [Fin.sum_univ_three]
      simp [map_add, map_smul, altMatrixQ, altMatrixLM, orbit3Basis, add_assoc]
    rw [hcomb] at hmap
    have hzero : c 0 = 0 ∧ c 1 = 0 ∧ c 2 = 0 := by
      by_contra h
      have hknz : c 0 ≠ 0 ∨ c 1 ≠ 0 ∨ c 2 ≠ 0 := by tauto
      rcases orbit3_all_nonzero_subdet_one (c 0) (c 1) (c 2) hknz with ⟨dropIdx, hdet⟩
      dsimp only at hdet
      rw [hmap] at hdet
      have hz : ((0 : Matrix (Fin 5) (Fin 5) Bit).submatrix dropIdx.succAbove dropIdx.succAbove).det = 0 := by
        simp
      rw [hz] at hdet
      exact (by decide : (0 : Bit) ≠ 1) hdet
    intro i
    fin_cases i <;> simp [hzero]
  have hcard : Module.finrank Bit orbit3Subspace = Fintype.card (Fin 3) :=
    finrank_span_eq_card hli
  exact hcard

/-- **`n = 5` Orbit 3 Zero-Defect Lower Bound**: no unrestricted 3-AND DAG computes Orbit 3. -/
theorem orbit3_no_three_and_dag :
    ¬ ∃ dag : AndGateDAG 5 3,
      orbit3Subspace ≤ Submodule.span Bit (Set.range (fun i : Fin 3 =>
        (affineSubmodule 5).mkQ (dag.evalGate i))) :=
  zero_defect_obstruction_of_rank_gt_two (by decide) orbit3Subspace orbit3_finrank_eq_three
    (fun q hq hne => lt_of_lt_of_le (by decide) (orbit3_all_nonzero_rank_ge_four q hq hne))

/-- **`n = 5` Orbit 3 5-AND Quadratic Circuit Witness**: `c_and^(2)(Orbit 3) ≤ 5`. -/
theorem orbit3_five_and_quadratic_witness (x : Fin 5 → Bit) :
    let p0 := x 0 * (x 2 + x 3)
    let p1 := x 1 * x 4
    let p2 := (x 0 + x 1) * x 2
    let p3 := x 1 * (x 2 + x 3)
    let p4 := x 0 * (x 2 + x 4)
    orbit3_q0 x = p0 + p1 ∧
    orbit3_q1 x = p2 + p3 ∧
    orbit3_q2 x = p2 + p4 := by
  dsimp only [orbit3_q0, orbit3_q1, orbit3_q2]
  have h2 : ∀ z : Bit, z + z = 0 := bit_add_self
  refine ⟨by ring, ?_, ?_⟩
  · calc x 0 * x 2 + x 1 * x 3
        = x 0 * x 2 + (x 1 * x 2 + x 1 * x 2) + x 1 * x 3 := by simp [h2]
      _ = (x 0 + x 1) * x 2 + x 1 * (x 2 + x 3) := by ring
  · calc x 0 * x 4 + x 1 * x 2
        = (x 0 * x 2 + x 0 * x 2) + x 0 * x 4 + x 1 * x 2 := by simp [h2]
      _ = (x 0 + x 1) * x 2 + x 0 * (x 2 + x 4) := by ring

/-! ## Part B.1: Barg–Zémor Symmetric Rank-1 Distance Matrix `M^(m)` (General `m`) -/

abbrev SymIdx (m : ℕ) := { p : Fin m × Fin m // p.1 ≤ p.2 }
abbrev SymSpace (m : ℕ) := SymIdx m → Bit

def outerProd {m : ℕ} (v : Fin m → Bit) : SymSpace m :=
  fun p => v p.1.1 * v p.1.2

/-- Over `𝔽₂`, the outer product map `v ↦ v vᵀ` is injective because `v_i² = v_i` recovers `v`
    from the diagonal. -/
theorem outerProd_injective (m : ℕ) : Function.Injective (@outerProd m) := by
  intro u v huv
  funext i
  have h := congr_fun huv ⟨(i, i), le_rfl⟩
  simpa [outerProd, bit_mul_self] using h

/-- Indicator `f_m(A) = 1_{rank(A) ≤ 1}` on `Sym_m(𝔽₂)`. Since `v = 0` maps to `0`,
    `∃ v, v vᵀ = A` holds iff `rank_{𝔽₂}(A) ≤ 1`. -/
def bzIndicator (m : ℕ) (A : SymSpace m) : Bit :=
  if ∃ v : Fin m → Bit, outerProd v = A then 1 else 0

/-- Exact support cardinality `|{A ∈ Sym_m(𝔽₂) : rank(A) ≤ 1}| = 2^m`. -/
theorem bzIndicator_support_card (m : ℕ) :
    (Finset.univ.filter (fun A : SymSpace m => bzIndicator m A = 1)).card = 2 ^ m := by
  have heq : Finset.univ.filter (fun A : SymSpace m => bzIndicator m A = 1) =
      Finset.univ.image (@outerProd m) := by
    ext A
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image]
    unfold bzIndicator
    split_ifs with h
    · exact ⟨fun _ => h, fun _ => rfl⟩
    · exact ⟨fun h01 => ((by decide : (0 : Bit) ≠ 1) h01).elim, fun h' => (h h').elim⟩
  rw [heq, Finset.card_image_of_injective _ (outerProd_injective m), Finset.card_univ,
    Fintype.card_fun, Fintype.card_fin, ZMod.card]

/-- The Barg–Zémor convolution matrix `M^(m)_{A, B} = 1_{rank(A + B) ≤ 1}` over `𝔽₂`. -/
def bzMatrix (m : ℕ) : Matrix (SymSpace m) (SymSpace m) Bit :=
  Matrix.of fun A B => bzIndicator m (A + B)

theorem bzMatrix_transpose (m : ℕ) : (bzMatrix m)ᵀ = bzMatrix m := by
  ext A B
  simp [bzMatrix, add_comm]

/-- Helper: a sum of a function invariant under a fixed-point-free involution vanishes over `𝔽₂`. -/
lemma sum_involution_eq_zero {α : Type*} [Fintype α] [DecidableEq α]
    (g : α → Bit) (σ : α → α) (hinv : ∀ x, σ (σ x) = x) (hfix : ∀ x, σ x ≠ x)
    (hpres : ∀ x, g (σ x) = g x) :
    ∑ x : α, g x = 0 := by
  have hcard : Even (Finset.univ.filter (fun x : α => g x = 1)).card := by
    let S := Finset.univ.filter (fun x : α => g x = 1)
    have hmem : ∀ x ∈ S, σ x ∈ S := by
      intro x hx
      simp only [S, Finset.mem_filter, Finset.mem_univ, true_and] at hx ⊢
      rw [hpres x, hx]
    suffices ∀ (T : Finset α), (∀ x ∈ T, σ x ∈ T) → Even T.card from this S hmem
    intro T
    induction hn : T.card using Nat.strong_induction_on generalizing T with
    | ind n ih =>
      subst hn
      intro hT
      by_cases hne : T.Nonempty
      · rcases hne with ⟨x, hx⟩
        let T' := (T.erase x).erase (σ x)
        have hx' : σ x ∈ T.erase x := Finset.mem_erase.mpr ⟨hfix x, hT x hx⟩
        have hcard' : T'.card + 2 = T.card := by
          have h1 : (T.erase x).card + 1 = T.card := Finset.card_erase_add_one hx
          have h2 : T'.card + 1 = (T.erase x).card := Finset.card_erase_add_one hx'
          omega
        have hT' : ∀ y ∈ T', σ y ∈ T' := by
          intro y hy
          simp only [T', Finset.mem_erase] at hy ⊢
          rcases hy with ⟨hy1, hy2, hyT⟩
          refine ⟨?_, ?_, hT y hyT⟩
          · intro hEq; exact hy2 (by rw [← hinv y, hEq, hinv x])
          · intro hEq; exact hy1 (by rw [← hinv y, hEq])
        have hev' : Even T'.card := ih T'.card (by omega) T' rfl hT'
        rw [← hcard']
        exact hev'.add ⟨1, rfl⟩
      · rw [Finset.not_nonempty_iff_eq_empty.mp hne]
        exact ⟨0, rfl⟩
  have hsum : (∑ x : α, g x) = ((Finset.univ.filter (fun x : α => g x = 1)).card : Bit) := by
    have hsplit : ∑ x : α, g x = ∑ x ∈ Finset.univ.filter (fun x : α => g x = 1), (1 : Bit) := by
      rw [Finset.sum_filter]
      refine Finset.sum_congr rfl fun x _ => ?_
      have h01 : g x = 0 ∨ g x = 1 := by
        generalize g x = b; fin_cases b
        · exact Or.inl rfl
        · exact Or.inr rfl
      rcases h01 with h | h <;> simp [h]
    rw [hsplit, Finset.sum_const, nsmul_eq_mul, mul_one]
  rw [hsum]
  rcases hcard with ⟨k, hk⟩
  rw [hk]
  push_cast
  exact bit_add_self _

/-- **Universal Nilpotency of the Barg–Zémor Matrix**: for all `m ≥ 1`, `(M^(m))² = 0` over `𝔽₂`. -/
theorem bzMatrix_sq_eq_zero (m : ℕ) (hm : 1 ≤ m) :
    bzMatrix m * bzMatrix m = 0 := by
  ext A C
  simp only [Matrix.mul_apply, bzMatrix, Matrix.of_apply, Matrix.zero_apply]
  by_cases hAC : A = C
  · subst hAC
    have hre : (∑ B : SymSpace m, bzIndicator m (A + B) * bzIndicator m (B + A)) =
        ∑ X : SymSpace m, bzIndicator m X := by
      have h1 : ∀ B : SymSpace m, bzIndicator m (A + B) * bzIndicator m (B + A) =
          bzIndicator m (A + B) := fun B => by rw [add_comm B A, bit_mul_self]
      simp_rw [h1]
      exact Equiv.sum_comp (Equiv.addLeft A) (fun X => bzIndicator m X)
    rw [hre]
    have hsum : (∑ X : SymSpace m, bzIndicator m X) =
        ((Finset.univ.filter (fun X : SymSpace m => bzIndicator m X = 1)).card : Bit) := by
      have hsplit : ∑ X : SymSpace m, bzIndicator m X =
          ∑ X ∈ Finset.univ.filter (fun X : SymSpace m => bzIndicator m X = 1), (1 : Bit) := by
        rw [Finset.sum_filter]
        refine Finset.sum_congr rfl fun X _ => ?_
        unfold bzIndicator
        by_cases h : ∃ v : Fin m → Bit, outerProd v = X <;> simp [h]
      rw [hsplit, Finset.sum_const, nsmul_eq_mul, mul_one]
    rw [hsum, bzIndicator_support_card]
    obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le' hm
    rw [pow_succ]
    push_cast
    have h2 : (2 : Bit) = 0 := rfl
    rw [h2, mul_zero]
  · set D : SymSpace m := A + C
    have hD : D ≠ 0 := by
      intro h0
      apply hAC
      funext p
      have hp := congr_fun h0 p
      simp only [D, Pi.add_apply, Pi.zero_apply] at hp
      have hsub : A p + C p = 0 := hp
      calc A p = A p + (C p + C p) := by rw [bit_add_self, add_zero]
        _ = (A p + C p) + C p := by rw [add_assoc]
        _ = C p := by rw [hsub, zero_add]
    have hre : (∑ B : SymSpace m, bzIndicator m (A + B) * bzIndicator m (B + C)) =
        ∑ X : SymSpace m, bzIndicator m X * bzIndicator m (X + D) := by
      have hcongr : (∑ B : SymSpace m, bzIndicator m (A + B) * bzIndicator m (B + C)) =
          ∑ B : SymSpace m, bzIndicator m (A + B) * bzIndicator m ((A + B) + D) := by
        refine Finset.sum_congr rfl fun B _ => ?_
        congr 2
        funext p
        simp only [D, Pi.add_apply]
        calc B p + C p = (A p + A p) + (B p + C p) := by rw [bit_add_self, zero_add]
          _ = A p + B p + (A p + C p) := by ring
      rw [hcongr]
      exact Equiv.sum_comp (Equiv.addLeft A) (fun X => bzIndicator m X * bzIndicator m (X + D))
    rw [hre]
    refine sum_involution_eq_zero
      (fun X => bzIndicator m X * bzIndicator m (X + D))
      (fun X => X + D) ?_ ?_ ?_
    · intro X; funext p; simp only [Pi.add_apply]
      rw [add_assoc, bit_add_self, add_zero]
    · intro X hEq
      apply hD
      funext p
      have hp := congr_fun hEq p
      simp only [Pi.add_apply] at hp
      calc D p = (X p + X p) + D p := by rw [bit_add_self, zero_add]
        _ = X p + (X p + D p) := by rw [add_assoc]
        _ = X p + X p := by rw [hp]
        _ = 0 := bit_add_self _
    · intro X
      have hXD : X + D + D = X := by
        funext p; simp only [Pi.add_apply]
        rw [add_assoc, bit_add_self, add_zero]
      rw [hXD, mul_comm]

/-- **Universal Half-Space Rank Bound (Nilpotent Bound)**: for all `m ≥ 1`,
    `2 * rank_{𝔽₂}(M^(m)) ≤ 2^{m(m+1)/2}`. -/
theorem bzMatrix_rank_le_half (m : ℕ) (hm : 1 ≤ m) :
    2 * matRank (bzMatrix m) ≤ Fintype.card (SymSpace m) :=
  two_mul_matRank_le_of_sq_zero (bzMatrix m) (bzMatrix_sq_eq_zero m hm)

/-! ## Part B.2: Exact Kernel-Verified Barg–Zémor Ranks for `m = 1, 2, 3` -/

/-- Exact rank for `m = 1` (`D = 1`, `2 × 2` matrix): `rank_{𝔽₂}(M^(1)) = 1`. -/
theorem bzMatrix1_rank : matRank (bzMatrix 1) = 1 := by
  have hle := bzMatrix_rank_le_half 1 le_rfl
  have hcard : Fintype.card (SymSpace 1) = 2 := by decide
  have hge : 1 ≤ matRank (bzMatrix 1) := by
    have hinv : (bzMatrix 1).submatrix (fun _ : Fin 1 => (0 : SymSpace 1))
        (fun _ : Fin 1 => (0 : SymSpace 1)) * (1 : Matrix (Fin 1) (Fin 1) Bit) = 1 := by
      decide
    simpa using matRank_ge_of_submatrix_inv (bzMatrix 1)
      (fun _ : Fin 1 => (0 : SymSpace 1)) (fun _ : Fin 1 => (0 : SymSpace 1)) 1 hinv
  omega

/-- Exact rank for `m = 2` (`D = 3`, `8 × 8` matrix): `rank_{𝔽₂}(M^(2)) = 4`. -/
def sym2IdxList : Fin 3 → SymIdx 2 :=
  ![⟨(0, 0), by decide⟩, ⟨(0, 1), by decide⟩, ⟨(1, 1), by decide⟩]

def sym2OfFin (k : Fin 8) : SymSpace 2 :=
  fun p =>
    if p = sym2IdxList 0 then bitAt k.1 0
    else if p = sym2IdxList 1 then bitAt k.1 1
    else bitAt k.1 2

def finOfSym2 (A : SymSpace 2) : Fin 8 :=
  ⟨(if A (sym2IdxList 0) = 1 then 1 else 0) +
   (if A (sym2IdxList 1) = 1 then 2 else 0) +
   (if A (sym2IdxList 2) = 1 then 4 else 0), by
    split_ifs <;> omega⟩

def sym2Equiv : SymSpace 2 ≃ Fin 8 where
  toFun := finOfSym2
  invFun := sym2OfFin
  left_inv := by
    intro A
    have hbit : ∀ (b0 b1 b2 : Bit), ∀ idx : Fin 3,
        bitAt ((if b0 = 1 then 1 else 0) + (if b1 = 1 then 2 else 0) +
          (if b2 = 1 then 4 else 0)) idx.1 = ![b0, b1, b2] idx := by decide
    funext p
    rcases p with ⟨⟨i, j⟩, hij⟩
    fin_cases i <;> fin_cases j
    · exact hbit _ _ _ 0
    · exact hbit _ _ _ 1
    · exact (by decide : ¬ ((1 : Fin 2) ≤ 0)) hij |>.elim
    · exact hbit _ _ _ 2
  right_inv := by decide

theorem bzMatrix2_rank : matRank (bzMatrix 2) = 4 := by
  have hle := bzMatrix_rank_le_half 2 (by decide)
  have hcard : Fintype.card (SymSpace 2) = 8 := by
    rw [Fintype.card_congr sym2Equiv, Fintype.card_fin]
  let r : Fin 4 → SymSpace 2 := fun i => sym2OfFin (![0, 1, 2, 4] i)
  let V : Matrix (Fin 4) (Fin 4) Bit :=
    !![1, 1, 0, 1;
       1, 0, 0, 1;
       0, 0, 1, 0;
       1, 1, 0, 0]
  have hinv : (bzMatrix 2).submatrix r r * V = 1 := by decide
  have hge : 4 ≤ matRank (bzMatrix 2) := by
    simpa using matRank_ge_of_submatrix_inv (bzMatrix 2) r r V hinv
  omega

/-- Exact rank for `m = 3` (`D = 6`, `64 × 64` matrix): `rank_{𝔽₂}(M^(3)) = 28`. -/
def sym3IdxList : Fin 6 → SymIdx 3 :=
  ![⟨(0, 0), by decide⟩, ⟨(0, 1), by decide⟩, ⟨(0, 2), by decide⟩,
    ⟨(1, 1), by decide⟩, ⟨(1, 2), by decide⟩, ⟨(2, 2), by decide⟩]

def sym3OfFin (k : Fin 64) : SymSpace 3 :=
  fun p =>
    if p = sym3IdxList 0 then bitAt k.1 0
    else if p = sym3IdxList 1 then bitAt k.1 1
    else if p = sym3IdxList 2 then bitAt k.1 2
    else if p = sym3IdxList 3 then bitAt k.1 3
    else if p = sym3IdxList 4 then bitAt k.1 4
    else bitAt k.1 5

def finOfSym3 (A : SymSpace 3) : Fin 64 :=
  ⟨(if A (sym3IdxList 0) = 1 then 1 else 0) +
   (if A (sym3IdxList 1) = 1 then 2 else 0) +
   (if A (sym3IdxList 2) = 1 then 4 else 0) +
   (if A (sym3IdxList 3) = 1 then 8 else 0) +
   (if A (sym3IdxList 4) = 1 then 16 else 0) +
   (if A (sym3IdxList 5) = 1 then 32 else 0), by
    split_ifs <;> omega⟩

def sym3Equiv : SymSpace 3 ≃ Fin 64 where
  toFun := finOfSym3
  invFun := sym3OfFin
  left_inv := by
    intro A
    have hbit : ∀ (b0 b1 b2 b3 b4 b5 : Bit),
        ∀ idx : Fin 6,
          bitAt ((if b0 = 1 then 1 else 0) + (if b1 = 1 then 2 else 0) +
            (if b2 = 1 then 4 else 0) + (if b3 = 1 then 8 else 0) +
            (if b4 = 1 then 16 else 0) + (if b5 = 1 then 32 else 0)) idx.1 =
          ![b0, b1, b2, b3, b4, b5] idx := by decide
    funext p
    rcases p with ⟨⟨i, j⟩, hij⟩
    fin_cases i <;> fin_cases j
    · exact hbit _ _ _ _ _ _ 0
    · exact hbit _ _ _ _ _ _ 1
    · exact hbit _ _ _ _ _ _ 2
    · exact (by decide : ¬ ((1 : Fin 3) ≤ 0)) hij |>.elim
    · exact hbit _ _ _ _ _ _ 3
    · exact hbit _ _ _ _ _ _ 4
    · exact (by decide : ¬ ((2 : Fin 3) ≤ 0)) hij |>.elim
    · exact (by decide : ¬ ((2 : Fin 3) ≤ 1)) hij |>.elim
    · exact hbit _ _ _ _ _ _ 5
  right_inv := by decide

def bz3SupportMask : ℕ :=
  (1 <<< 0) ||| (1 <<< 1) ||| (1 <<< 8) ||| (1 <<< 11) |||
  (1 <<< 32) ||| (1 <<< 37) ||| (1 <<< 56) ||| (1 <<< 63)

def bz3RowMask (i : Fin 64) : ℕ :=
  (1 <<< (i.1 ^^^ 0)) ||| (1 <<< (i.1 ^^^ 1)) ||| (1 <<< (i.1 ^^^ 8)) ||| (1 <<< (i.1 ^^^ 11)) |||
  (1 <<< (i.1 ^^^ 32)) ||| (1 <<< (i.1 ^^^ 37)) ||| (1 <<< (i.1 ^^^ 56)) ||| (1 <<< (i.1 ^^^ 63))

def bz3ArowArr : Array ℕ :=
  #[1, 2, 4, 8, 16, 32, 64, 127, 128, 256, 512, 1024, 2048, 4096, 3418, 4826,
    8192, 16384, 32768, 59264, 65536, 131072, 262144, 460672, 524288, 1048576, 565893, 1090186,
    2097152, 4119014, 2426122, 3923171, 4194304, 8388608, 16777216, 29588992, 33554432, 46358528,
    54747238, 58949222, 67108864, 92555520, 91311128, 83090626, 120631526, 112336896, 105331522,
    130249342, 134217728, 161124566, 157911188, 150323608, 172040209, 198947060, 187590838,
    179446153, 207685648, 211947536, 221891740, 234465948, 259633270, 263893494, 237114131,
    249719955]

def bz3Arow (i : Fin 64) : ℕ := bz3ArowArr.getD i.1 0

def bz3BrowArr : Array ℕ :=
  #[9295429772626626819, 4755801283812656643, 2594073952301090316, 1729382566147918092,
    1729382334219718704, 2594073527099351088, 4755801515740913856, 36346555879392009,
    18597139672204038, 10278234696453126, 6834564278258697, 6775190650368144,
    10169383045312608, 9430511382626304, 5139117449084928, 37194279445856256,
    5092940278923264, 9328258263810048, 20338767713796096, 2377901157353324544,
    1297036976201269248, 1297036796576661504, 9910653812769, 6611061964818,
    6649213354116, 158536235483154, 3337198051584, 649362771273679104]

def bz3Brow (k : Fin 28) : ℕ := bz3BrowArr.getD k.1 0

def bz3PivRows : Fin 28 → Fin 64 :=
  ![0, 1, 2, 3, 4, 5, 6, 8, 9, 10, 11, 12, 13, 16, 17, 18, 20, 21, 22, 24, 25, 28,
    32, 33, 34, 36, 40, 48]

def bz3PivCols : Fin 28 → Fin 64 :=
  ![0, 8, 2, 32, 4, 12, 6, 1, 33, 34, 40, 5, 48, 16, 24, 18, 20, 28, 22, 17, 36, 21,
    3, 9, 10, 25, 11, 13]

def bz3SubRow (i : Fin 28) : ℕ :=
  (List.finRange 28).foldl
    (fun acc j => if bz3SupportMask.testBit ((bz3PivRows i).1 ^^^ (bz3PivCols j).1)
      then acc ||| (1 <<< j.1) else acc) 0

def bz3InvRowArr : Array ℕ :=
  #[249719955, 137476963, 16777996, 1545, 2867, 205111737, 205112010, 35377625,
    1623561, 780, 7785, 205115280, 6633, 549257, 42171754, 42179306, 3922666, 203241,
    262144, 42679139, 1622787, 3785475, 234469446, 187328694, 131322100, 42146538,
    80216097, 205111946]

def bz3InvRow (k : Fin 28) : ℕ := bz3InvRowArr.getD k.1 0

lemma testBit_one_shiftLeft (a b : ℕ) : (1 <<< a).testBit b = decide (a = b) := by
  rw [Nat.testBit_shiftLeft]
  by_cases h : a = b
  · subst h; simp
  · by_cases hle : a ≤ b
    · have hne : b - a ≠ 0 := by omega
      have htb : (1 : ℕ).testBit (b - a) = false := by
        cases hba : b - a with
        | zero => exact (hne hba).elim
        | succ k => simp [Nat.testBit_succ]
      simp [hle, h, htb]
    · simp [hle, h]

lemma nat_xor_eq_iff (a b c : ℕ) : (a ^^^ b = c) ↔ (a ^^^ c = b) := by
  constructor <;> intro h <;> rw [← h, ← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]

lemma bz3RowMask_testBit (i j : Fin 64) :
    (bz3RowMask i).testBit j.1 = bz3SupportMask.testBit (i.1 ^^^ j.1) := by
  unfold bz3RowMask bz3SupportMask
  simp only [Nat.testBit_or, testBit_one_shiftLeft]
  have hiff : ∀ s : ℕ, decide (i.1 ^^^ s = j.1) = decide (s = i.1 ^^^ j.1) := by
    intro s
    have h1 : (i.1 ^^^ s = j.1) ↔ (s = i.1 ^^^ j.1) := by
      rw [eq_comm (a := s)]; exact nat_xor_eq_iff i.1 s j.1
    simp [h1]
  simp only [hiff]

lemma bz3_reindex_eq_bitAt :
    ∀ i j : Fin 64,
      (bzMatrix 3).reindex sym3Equiv sym3Equiv i j = bitAt (bz3RowMask i) j.1 := by
  have h0 : ∀ k : Fin 64, bzIndicator 3 (sym3OfFin k) = bitAt bz3SupportMask k.1 := by decide
  have hadd : ∀ i j : Fin 64, sym3OfFin i + sym3OfFin j = sym3OfFin ⟨i.1 ^^^ j.1, by
      exact Nat.xor_lt_two_pow (n := 6) i.2 j.2⟩ := by
    intro i j
    funext p
    rcases p with ⟨⟨a, b⟩, hab⟩
    fin_cases a <;> fin_cases b
    · simp [sym3OfFin, sym3IdxList, bitAt_xor, Pi.add_apply]
    · simp [sym3OfFin, sym3IdxList, bitAt_xor, Pi.add_apply]
    · simp [sym3OfFin, sym3IdxList, bitAt_xor, Pi.add_apply]
    · exact (by decide : ¬ ((1 : Fin 3) ≤ 0)) hab |>.elim
    · simp [sym3OfFin, sym3IdxList, bitAt_xor, Pi.add_apply]
    · simp [sym3OfFin, sym3IdxList, bitAt_xor, Pi.add_apply]
    · exact (by decide : ¬ ((2 : Fin 3) ≤ 0)) hab |>.elim
    · exact (by decide : ¬ ((2 : Fin 3) ≤ 1)) hab |>.elim
    · simp [sym3OfFin, sym3IdxList, bitAt_xor, Pi.add_apply]
  intro i j
  have hmask : bitAt (bz3RowMask i) j.1 = bitAt bz3SupportMask (i.1 ^^^ j.1) := by
    unfold bitAt; rw [bz3RowMask_testBit]
  rw [hmask]
  simp only [Matrix.reindex_apply, Matrix.submatrix_apply, bzMatrix, Matrix.of_apply,
    sym3Equiv, Equiv.coe_fn_symm_mk]
  rw [hadd i j, h0]

lemma forall_fin64_of_fin8 {P : Fin 64 → Prop}
    (h : ∀ q r : Fin 8, P ⟨8 * q.1 + r.1, by omega⟩) : ∀ i : Fin 64, P i := by
  intro i
  have hqr := h ⟨i.1 / 8, by omega⟩ ⟨i.1 % 8, by omega⟩
  have heq : (⟨8 * (i.1 / 8) + i.1 % 8, by omega⟩ : Fin 64) = i := by
    apply Fin.ext; dsimp; omega
  rwa [heq] at hqr

theorem bzMatrix3_rank : matRank (bzMatrix 3) = 28 := by
  rw [← matRank_reindex sym3Equiv sym3Equiv]
  let M3 : Matrix (Fin 64) (Fin 64) Bit := (bzMatrix 3).reindex sym3Equiv sym3Equiv
  have hM3 : ∀ i j : Fin 64, M3 i j = bitAt (bz3RowMask i) j.1 := bz3_reindex_eq_bitAt
  have hfac_check : ∀ i : Fin 64, xorFold (bz3Arow i) bz3Brow = bz3RowMask i :=
    forall_fin64_of_fin8 (by decide)
  have hfac : M3 = (Matrix.of fun i (k : Fin 28) => bitAt (bz3Arow i) k.1) *
      (Matrix.of fun (k : Fin 28) j => bitAt (bz3Brow k) j.1) :=
    matrix_mul_eq_of_xorFold M3 bz3Arow bz3Brow bz3RowMask hM3 hfac_check
  have hsub_eq : ∀ i j : Fin 28, M3.submatrix bz3PivRows bz3PivCols i j = bitAt (bz3SubRow i) j.1 := by
    have hchk : ∀ i j : Fin 28,
        bitAt (bz3RowMask (bz3PivRows i)) (bz3PivCols j).1 = bitAt (bz3SubRow i) j.1 := by decide
    intro i j
    rw [Matrix.submatrix_apply, hM3, hchk]
  have hinv_check : ∀ i : Fin 28, xorFold (bz3SubRow i) bz3InvRow = (1 <<< i.1) := by decide
  have hinv : M3.submatrix bz3PivRows bz3PivCols *
      (Matrix.of fun (k : Fin 28) (j : Fin 28) => bitAt (bz3InvRow k) j.1) = 1 := by
    have hid := matrix_mul_eq_of_xorFold (1 : Matrix (Fin 28) (Fin 28) Bit)
      bz3SubRow bz3InvRow (fun i : Fin 28 => 1 <<< i.1)
      (by
        intro (i : Fin 28) (j : Fin 28)
        simp only [Matrix.one_apply, bitAt, testBit_one_shiftLeft]
        by_cases h : i = j
        · subst h; simp
        · have hval : i.1 ≠ j.1 := fun hv => h (Fin.ext hv)
          simp [h, hval])
      hinv_check
    have hsubM : M3.submatrix bz3PivRows bz3PivCols =
        Matrix.of fun i (k : Fin 28) => bitAt (bz3SubRow i) k.1 := by
      ext i j; exact hsub_eq i j
    rw [hsubM, ← hid]
  exact matRank_eq_of_factorization_and_inv M3 _ _ hfac bz3PivRows bz3PivCols _ hinv

/-! ## Part B.3: Perfect-Matching Cochain Complex `(O_{2r}, μ_{PM, 2r})` -/

/-- The truncated polynomial / exterior-like `𝔽₂`-algebra `O_E = 𝔽₂[Y_0, …, Y_{E-1}] / (Y_e²)`
    with basis indexed by subsets `S : Finset (Fin E)` and disjoint-union multiplication. -/
def extMul {E : ℕ} (f g : Finset (Fin E) → Bit) (S : Finset (Fin E)) : Bit :=
  ∑ A ∈ S.powerset, f A * g (S \ A)

/-- **General Nilpotency in `O_E`**: for any `E` and any `μ ∈ O_E` with zero constant term
    (`μ ∅ = 0`), `μ * μ = 0`. In particular, `(O_{2r}, μ_{PM, 2r})` is a cochain complex
    for every `r ≥ 1`. -/
theorem exterior_mul_self_eq_zero {E : ℕ} (μ : Finset (Fin E) → Bit) (h0 : μ ∅ = 0) :
    extMul μ μ = 0 := by
  funext S
  simp only [extMul, Pi.zero_apply]
  by_cases hS : S = ∅
  · subst hS
    simp [h0]
  · let g : { A : Finset (Fin E) // A ∈ S.powerset } → Bit :=
      fun A => μ A.1 * μ (S \ A.1)
    let σ : { A : Finset (Fin E) // A ∈ S.powerset } → { A : Finset (Fin E) // A ∈ S.powerset } :=
      fun A => ⟨S \ A.1, Finset.mem_powerset.mpr Finset.sdiff_subset⟩
    have hsum_eq : (∑ A ∈ S.powerset, μ A * μ (S \ A)) =
        ∑ A : { A : Finset (Fin E) // A ∈ S.powerset }, g A :=
      (Finset.sum_attach S.powerset (fun A => μ A * μ (S \ A))).symm
    rw [hsum_eq]
    refine sum_involution_eq_zero g σ ?_ ?_ ?_
    · intro A
      ext x
      have hsub : A.1 ⊆ S := Finset.mem_powerset.mp A.2
      simp only [σ, Finset.mem_sdiff]
      constructor
      · rintro ⟨hxS, hnot⟩; by_contra hxA; exact hnot ⟨hxS, hxA⟩
      · intro hxA; exact ⟨hsub hxA, fun h => h.2 hxA⟩
    · intro A hEq
      have h1 : S \ A.1 = A.1 := congr_arg Subtype.val hEq
      apply hS
      ext x
      simp only [Finset.notMem_empty, iff_false]
      intro hxS
      by_cases hxA : x ∈ A.1
      · have : x ∈ S \ A.1 := h1.symm ▸ hxA
        exact (Finset.mem_sdiff.mp this).2 hxA
      · have : x ∈ S \ A.1 := Finset.mem_sdiff.mpr ⟨hxS, hxA⟩
        exact hxA (h1 ▸ this)
    · intro A
      have hsub : A.1 ⊆ S := Finset.mem_powerset.mp A.2
      have hss : S \ (S \ A.1) = A.1 := Finset.sdiff_sdiff_eq_self hsub
      simp only [g, σ, hss, mul_comm]

/-- Concrete `m = 4` (`E = 6`, 3 perfect matchings `{0,5}=33`, `{1,4}=18`, `{2,3}=12`)
    differential matrix on `O_4` (`64 × 64`) and its exact graded slices. -/
def pm4Diff (a b : Fin 64) : Bit :=
  if ((a.1 &&& 33 = 0) ∧ (a.1 ||| 33 = b.1)) ∨
     ((a.1 &&& 18 = 0) ∧ (a.1 ||| 18 = b.1)) ∨
     ((a.1 &&& 12 = 0) ∧ (a.1 ||| 12 = b.1)) then 1 else 0

def pm4DiffMat : Matrix (Fin 64) (Fin 64) Bit := Matrix.of pm4Diff

def pm4DiffRow (a : Fin 64) : ℕ :=
  (if a.1 &&& 33 = 0 then (1 <<< (a.1 ||| 33)) else 0) |||
  (if a.1 &&& 18 = 0 then (1 <<< (a.1 ||| 18)) else 0) |||
  (if a.1 &&& 12 = 0 then (1 <<< (a.1 ||| 12)) else 0)

lemma pm4Diff_eq_bitAt (a b : Fin 64) : pm4DiffMat a b = bitAt (pm4DiffRow a) b.1 := by
  change pm4Diff a b = bitAt (pm4DiffRow a) b.1
  unfold pm4Diff bitAt pm4DiffRow
  simp only [Nat.testBit_or]
  have h1 : (if a.1 &&& 33 = 0 then 1 <<< (a.1 ||| 33) else 0).testBit b.1 =
      decide (a.1 &&& 33 = 0 ∧ a.1 ||| 33 = b.1) := by
    split_ifs with h
    · rw [testBit_one_shiftLeft]; simp [h]
    · simp [h]
  have h2 : (if a.1 &&& 18 = 0 then 1 <<< (a.1 ||| 18) else 0).testBit b.1 =
      decide (a.1 &&& 18 = 0 ∧ a.1 ||| 18 = b.1) := by
    split_ifs with h
    · rw [testBit_one_shiftLeft]; simp [h]
    · simp [h]
  have h3 : (if a.1 &&& 12 = 0 then 1 <<< (a.1 ||| 12) else 0).testBit b.1 =
      decide (a.1 &&& 12 = 0 ∧ a.1 ||| 12 = b.1) := by
    split_ifs with h
    · rw [testBit_one_shiftLeft]; simp [h]
    · simp [h]
  rw [h1, h2, h3]
  by_cases p1 : a.1 &&& 33 = 0 ∧ a.1 ||| 33 = b.1 <;>
  by_cases p2 : a.1 &&& 18 = 0 ∧ a.1 ||| 18 = b.1 <;>
  by_cases p3 : a.1 &&& 12 = 0 ∧ a.1 ||| 12 = b.1 <;>
  simp [p1, p2, p3]

theorem pm4_diff_sq_zero : pm4DiffMat * pm4DiffMat = 0 := by
  have hchk : ∀ a : Fin 64, xorFold (pm4DiffRow a) pm4DiffRow = 0 :=
    forall_fin64_of_fin8 (by decide)
  have h0 := matrix_mul_eq_of_xorFold (0 : Matrix (Fin 64) (Fin 64) Bit)
    pm4DiffRow pm4DiffRow (fun _ => 0)
    (by intro (i : Fin 64) (j : Fin 64); simp [bitAt_zero]) hchk
  have hM : pm4DiffMat = Matrix.of fun a (b : Fin 64) => bitAt (pm4DiffRow a) b.1 := by
    ext a b; exact pm4Diff_eq_bitAt a b
  rw [hM, ← h0]

-- Graded basis lists of `O_4` by edge weight `j = 0..6` (sizes 1, 6, 15, 20, 15, 6, 1):
def pm4W0 : Fin 1 → Fin 64 := ![0]
def pm4W1 : Fin 6 → Fin 64 := ![1, 2, 4, 8, 16, 32]
def pm4W2 : Fin 15 → Fin 64 := ![3, 5, 6, 9, 10, 12, 17, 18, 20, 24, 33, 34, 36, 40, 48]
def pm4W3 : Fin 20 → Fin 64 :=
  ![7, 11, 13, 14, 19, 21, 22, 25, 26, 28, 35, 37, 38, 41, 42, 44, 49, 50, 52, 56]
def pm4W4 : Fin 15 → Fin 64 := ![15, 23, 27, 29, 30, 39, 43, 45, 46, 51, 53, 54, 57, 58, 60]
def pm4W5 : Fin 6 → Fin 64 := ![31, 47, 55, 59, 61, 62]
def pm4W6 : Fin 1 → Fin 64 := ![63]

def pm4_d0 : Matrix (Fin 1) (Fin 15) Bit := pm4DiffMat.submatrix pm4W0 pm4W2
def pm4_d1 : Matrix (Fin 6) (Fin 20) Bit := pm4DiffMat.submatrix pm4W1 pm4W3
def pm4_d2 : Matrix (Fin 15) (Fin 15) Bit := pm4DiffMat.submatrix pm4W2 pm4W4
def pm4_d3 : Matrix (Fin 20) (Fin 6) Bit := pm4DiffMat.submatrix pm4W3 pm4W5
def pm4_d4 : Matrix (Fin 15) (Fin 1) Bit := pm4DiffMat.submatrix pm4W4 pm4W6

theorem pm4_slice0_rank : matRank pm4_d0 = 1 := by
  have hle1 : matRank pm4_d0 ≤ 1 := by
    have hfac : pm4_d0 = (1 : Matrix (Fin 1) (Fin 1) Bit) * pm4_d0 := by simp
    rw [hfac]
    exact le_trans (matRank_mul_le_left _ _) (by simpa using matRank_le_cols (1 : Matrix (Fin 1) (Fin 1) Bit))
  have hge : 1 ≤ matRank pm4_d0 := by
    have hinv : pm4_d0.submatrix (fun _ : Fin 1 => (0 : Fin 1)) (fun _ : Fin 1 => (5 : Fin 15)) *
        (1 : Matrix (Fin 1) (Fin 1) Bit) = 1 := by decide
    simpa using matRank_ge_of_submatrix_inv pm4_d0 _ _ 1 hinv
  omega

theorem pm4_slice1_rank : matRank pm4_d1 = 6 := by
  have hle : matRank pm4_d1 ≤ 6 := by
    have hfac : pm4_d1 = (1 : Matrix (Fin 6) (Fin 6) Bit) * pm4_d1 := by simp
    rw [hfac]
    exact le_trans (matRank_mul_le_left _ _) (by simpa using matRank_le_cols (1 : Matrix (Fin 6) (Fin 6) Bit))
  let c : Fin 6 → Fin 20 := ![2, 3, 6, 8, 9, 15]
  have hinv : pm4_d1.submatrix id c * (1 : Matrix (Fin 6) (Fin 6) Bit) = 1 := by decide
  have hge : 6 ≤ matRank pm4_d1 := by
    simpa using matRank_ge_of_submatrix_inv pm4_d1 id c 1 hinv
  omega

theorem pm4_slice2_rank : matRank pm4_d2 = 14 := by
  let omit5 : Fin 14 → Fin 15 := (5 : Fin 15).succAbove
  let omit4 : Fin 14 → Fin 15 := (4 : Fin 15).succAbove
  let A : Matrix (Fin 15) (Fin 14) Bit :=
    Matrix.of fun i k =>
      if i = 5 then (if omit5 k = 7 ∨ omit5 k = 10 then 1 else 0)
      else if omit5 k = i then 1 else 0
  let B : Matrix (Fin 14) (Fin 15) Bit := Matrix.of fun k j => pm4_d2 (omit5 k) j
  have hfac : pm4_d2 = A * B := by
    ext i j
    simp only [Matrix.mul_apply, A, B, pm4_d2, pm4DiffMat, Matrix.submatrix_apply, Matrix.of_apply]
    revert i j
    decide
  let inv14Row : Fin 14 → ℕ :=
    ![1, 2, 8, 32, 4, 16, 576, 1024, 64, 128, 2048, 256, 4096, 8192]
  let V : Matrix (Fin 14) (Fin 14) Bit := Matrix.of fun i j => bitAt (inv14Row i) j.1
  have hinv : pm4_d2.submatrix omit5 omit4 * V = 1 := by
    ext i j
    simp only [Matrix.mul_apply, Matrix.submatrix_apply, pm4_d2, pm4DiffMat, V, Matrix.of_apply, Matrix.one_apply]
    revert i j
    decide
  simpa using matRank_eq_of_factorization_and_inv pm4_d2 A B hfac omit5 omit4 V hinv

theorem pm4_slice3_rank : matRank pm4_d3 = 6 := by
  have hle : matRank pm4_d3 ≤ 6 := by simpa using matRank_le_cols pm4_d3
  let r : Fin 6 → Fin 20 := ![2, 3, 6, 8, 9, 15]
  have hinv : pm4_d3.submatrix r id * (1 : Matrix (Fin 6) (Fin 6) Bit) = 1 := by decide
  have hge : 6 ≤ matRank pm4_d3 := by
    simpa using matRank_ge_of_submatrix_inv pm4_d3 r id 1 hinv
  omega

theorem pm4_slice4_rank : matRank pm4_d4 = 1 := by
  have hle : matRank pm4_d4 ≤ 1 := by simpa using matRank_le_cols pm4_d4
  have hinv : pm4_d4.submatrix (fun _ : Fin 1 => (4 : Fin 15)) (fun _ : Fin 1 => (0 : Fin 1)) *
      (1 : Matrix (Fin 1) (Fin 1) Bit) = 1 := by decide
  have hge : 1 ≤ matRank pm4_d4 := by
    simpa using matRank_ge_of_submatrix_inv pm4_d4 _ _ 1 hinv
  omega

/-- Total rank of `μ_{PM, 4}` on `O_4` is `1 + 6 + 14 + 6 + 1 = 28`, and the unique
    nonvanishing cohomology group is `H³(O_4, μ_{PM, 4})` of dimension `20 - 6 - 6 = 8`. -/
theorem pm4_total_rank_and_cohomology :
    matRank pm4_d0 + matRank pm4_d1 + matRank pm4_d2 + matRank pm4_d3 + matRank pm4_d4 = 28 ∧
    (1 - matRank pm4_d0 = 0) ∧
    (6 - matRank pm4_d1 = 0) ∧
    (15 - matRank pm4_d2 - matRank pm4_d0 = 0) ∧
    (20 - matRank pm4_d3 - matRank pm4_d1 = 8) ∧
    (15 - matRank pm4_d4 - matRank pm4_d2 = 0) ∧
    (6 - matRank pm4_d3 = 0) ∧
    (1 - matRank pm4_d4 = 0) := by
  rw [pm4_slice0_rank, pm4_slice1_rank, pm4_slice2_rank, pm4_slice3_rank, pm4_slice4_rank]
  decide

/-! ## Axiom Verification -/

#print axioms first_gate_decomposable
#print axioms zero_defect_first_gate_mem
#print axioms zero_defect_obstruction
#print axioms altMatrix_decomposable_rank_le_two
#print axioms zero_defect_obstruction_of_rank_gt_two
#print axioms gfmul3_all_nonzero_inv
#print axioms gfmul3_all_nonzero_rank_six
#print axioms gfmul3_finrank_eq_three
#print axioms gfmul3_no_three_and_dag
#print axioms gfmul3_six_and_quadratic_witness
#print axioms orbit3_all_nonzero_subdet_one
#print axioms orbit3_all_nonzero_rank_ge_four
#print axioms orbit3_finrank_eq_three
#print axioms orbit3_no_three_and_dag
#print axioms orbit3_five_and_quadratic_witness
#print axioms outerProd_injective
#print axioms bzIndicator_support_card
#print axioms bzMatrix_transpose
#print axioms bzMatrix_sq_eq_zero
#print axioms bzMatrix_rank_le_half
#print axioms bzMatrix1_rank
#print axioms bzMatrix2_rank
#print axioms bzMatrix3_rank
#print axioms exterior_mul_self_eq_zero
#print axioms pm4_diff_sq_zero
#print axioms pm4_slice0_rank
#print axioms pm4_slice1_rank
#print axioms pm4_slice2_rank
#print axioms pm4_slice3_rank
#print axioms pm4_slice4_rank
#print axioms pm4_total_rank_and_cohomology

end ObeliskP4
