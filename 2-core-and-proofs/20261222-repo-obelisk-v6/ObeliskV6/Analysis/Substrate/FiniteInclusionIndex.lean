import ObeliskV6.Analysis.Substrate.CliffordCompleteIndex

/-!
# Trace-dependent complete index of finite multi-matrix inclusions

Mathlib (`ObeliskV6.Analysis.Substrate`).

Given finite multi-matrix inclusion data `D : InclusionData I J` (subalgebra blocks `i : I` of
matrix size `m i`, ambient blocks `j : J`, inclusion multiplicities `a i j`, and ambient trace
weights `t j > 0` inducing `s i = Σ_j a i j * t j`), constructs the trace-preserving conditional
expectation `condExpFull D` and proves the exact complete-index formula:

`finiteCompleteIndex D = sup_{j ∈ J} Σ_{i ∈ I} a i j * (s i / t j)`.

**Proved.**
* `condExpFull_trace`, `condExpBlock_cp`: `condExpFull D` preserves the faithful trace `tau D`
  and every block map `condExpBlock D j k` is completely positive.
* `finiteCompleteIndex_bound_iff`, `finiteCompleteIndex_eq`: exact complete index via weighted
  Cauchy–Schwarz (sufficiency) and the rank-one maximally entangled witness on `r = 0` (sharpness).
* `classical_two_block_index`: forgetting a classical two-block algebra with weights `p, 1 - p`
  gives `(min p (1 - p))⁻¹`, which equals `2` iff `p = 1 / 2`.
* `single_matrix_index`, `dephasing_index`, `ancilla_trace_index`: exact values `n²`, `n`, `a²`.
-/

namespace Obelisk.Substrate.FiniteInclusionIndex

open Obelisk.Substrate.CliffordCarrier
open Obelisk.Substrate.CliffordSign
open Matrix
open scoped BigOperators ComplexOrder

noncomputable section

universe u

/-! ## Multi-matrix inclusion data and block conditional expectation -/

structure InclusionData (I J : Type u) [Fintype I] [DecidableEq I]
    [Fintype J] [DecidableEq J] where
  m : I → Nat
  m_pos : ∀ i, 0 < m i
  a : I → J → Nat
  col_nonempty : ∀ j, ∃ i, 0 < a i j
  row_nonempty : ∀ i, ∃ j, 0 < a i j
  t : J → ℝ
  t_pos : ∀ j, 0 < t j

section Inclusion

variable {I J : Type u} [Fintype I] [DecidableEq I] [Fintype J] [DecidableEq J]
variable (D : InclusionData I J)

def s (i : I) : ℝ := ∑ j : J, (D.a i j : ℝ) * D.t j

theorem s_pos (i : I) : 0 < s D i := by
  obtain ⟨j, hj⟩ := D.row_nonempty i
  unfold s
  apply Finset.sum_pos'
  · intro k _
    exact mul_nonneg (Nat.cast_nonneg _) (D.t_pos k).le
  · refine ⟨j, Finset.mem_univ j, ?_⟩
    exact mul_pos (Nat.cast_pos.mpr hj) (D.t_pos j)

abbrev BlockIdx (j : J) := (i : I) × Fin (D.m i) × Fin (D.a i j)
abbrev BlockAlg := ∀ j : J, Mat (BlockIdx D j)

def tau (X : BlockAlg D) : ℝ := ∑ j : J, D.t j * (X j).trace.re

def condExpBlock (j k : J) : Mat (BlockIdx D k) →ₗ[ℂ] Mat (BlockIdx D j) where
  toFun A := Matrix.of fun u v =>
    if h : u.1 = v.1 then
      if _ : (u.2.2 : ℕ) = v.2.2 then
        ((D.t k / s D u.1 : ℝ) : ℂ) * ∑ c : Fin (D.a u.1 k),
          A ⟨u.1, u.2.1, c⟩ ⟨v.1, v.2.1, h ▸ c⟩
      else 0
    else 0
  map_add' A B := by
    ext u v
    simp only [Matrix.of_apply, Matrix.add_apply]
    split_ifs <;> simp [Finset.sum_add_distrib, mul_add]
  map_smul' r A := by
    ext u v
    simp only [Matrix.of_apply, Matrix.smul_apply, smul_eq_mul, RingHom.id_apply]
    split_ifs
    · simp only [Finset.mul_sum]
      ring_nf
    all_goals simp

def condExpFull (X : BlockAlg D) : BlockAlg D :=
  fun j => ∑ k : J, condExpBlock D j k (X k)

theorem condExpFull_trace (X : BlockAlg D) :
    tau D (condExpFull D X) = tau D X := by
  unfold tau condExpFull
  simp_rw [Matrix.trace_sum, Complex.re_sum, Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro k _
  have htr : ∀ j : J, (condExpBlock D j k (X k)).trace.re =
      ∑ u : BlockIdx D j,
        (D.t k / s D u.1) * ∑ c : Fin (D.a u.1 k), (X k ⟨u.1, u.2.1, c⟩ ⟨u.1, u.2.1, c⟩).re := by
    intro j
    simp only [Matrix.trace, Matrix.diag_apply, Complex.re_sum, condExpBlock, LinearMap.coe_mk,
      AddHom.coe_mk, Matrix.of_apply, ↓reduceDIte, Complex.mul_re, Complex.ofReal_re,
      Complex.ofReal_im, zero_mul, sub_zero]
  simp_rw [htr]
  have hre : (X k).trace.re =
      ∑ i : I, ∑ r : Fin (D.m i), ∑ c : Fin (D.a i k),
        (X k ⟨i, r, c⟩ ⟨i, r, c⟩).re := by
    simp only [Matrix.trace, Matrix.diag_apply, Complex.re_sum]
    rw [Fintype.sum_sigma]
    apply Finset.sum_congr rfl
    intro i _
    rw [Fintype.sum_prod_type]
  rw [hre, Finset.mul_sum]
  have hsplit : ∀ j : J,
      D.t j * ∑ u : BlockIdx D j, (D.t k / s D u.1) *
        ∑ c : Fin (D.a u.1 k), (X k ⟨u.1, u.2.1, c⟩ ⟨u.1, u.2.1, c⟩).re =
      ∑ i : I, ((D.a i j : ℝ) * D.t j) * (D.t k / s D i) *
        ∑ r : Fin (D.m i), ∑ c : Fin (D.a i k), (X k ⟨i, r, c⟩ ⟨i, r, c⟩).re := by
    intro j
    rw [Fintype.sum_sigma, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro i _
    rw [Fintype.sum_prod_type]
    have hconst : ∀ r : Fin (D.m i),
        (∑ _ : Fin (D.a i j), (D.t k / s D i) *
          ∑ c : Fin (D.a i k), (X k ⟨i, r, c⟩ ⟨i, r, c⟩).re) =
        (D.a i j : ℝ) * ((D.t k / s D i) *
          ∑ c : Fin (D.a i k), (X k ⟨i, r, c⟩ ⟨i, r, c⟩).re) := by
      intro r
      simp [Finset.sum_const, nsmul_eq_mul]
    simp_rw [hconst]
    simp_rw [← Finset.mul_sum]
    ring
  simp_rw [hsplit]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro i _
  have hpull : (∑ x : J, (D.a i x : ℝ) * D.t x * (D.t k / s D i) *
        ∑ r : Fin (D.m i), ∑ c : Fin (D.a i k), (X k ⟨i, r, c⟩ ⟨i, r, c⟩).re) =
      (∑ x : J, (D.a i x : ℝ) * D.t x) * ((D.t k / s D i) *
        ∑ r : Fin (D.m i), ∑ c : Fin (D.a i k), (X k ⟨i, r, c⟩ ⟨i, r, c⟩).re) := by
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun x _ => by ring
  rw [hpull]
  have hs : ∑ x : J, (D.a i x : ℝ) * D.t x = s D i := rfl
  rw [hs]
  have hsi : s D i ≠ 0 := ne_of_gt (s_pos D i)
  rw [← mul_assoc]
  have hcancel : s D i * (D.t k / s D i) = D.t k := by field_simp [hsi]
  rw [hcancel, Finset.mul_sum]

/-! ## Heterogeneous amplification and complete positivity -/

def amplifyHet {α β κ : Type u} [Fintype α] [Fintype β]
    (L : Mat α →ₗ[ℂ] Mat β) (X : Mat (κ × α)) : Mat (κ × β) :=
  Matrix.of fun p q => L (Matrix.of fun a b => X (p.1, a) (q.1, b)) p.2 q.2

theorem amplifyHet_add {α β κ : Type u} [Fintype α] [Fintype β]
    (L M : Mat α →ₗ[ℂ] Mat β) (X : Mat (κ × α)) :
    amplifyHet (L + M) X = amplifyHet L X + amplifyHet M X := by
  ext p q
  simp [amplifyHet]

theorem amplifyHet_rsmul {α β κ : Type u} [Fintype α] [Fintype β]
    (r : ℝ) (L : Mat α →ₗ[ℂ] Mat β) (X : Mat (κ × α)) :
    amplifyHet ((r : ℂ) • L) X = r • amplifyHet L X := by
  ext p q
  simp [amplifyHet, Complex.real_smul]

theorem amplifyHet_id {α κ : Type u} [Fintype α] (X : Mat (κ × α)) :
    amplifyHet (LinearMap.id : Mat α →ₗ[ℂ] Mat α) X = X := by
  ext p q
  simp [amplifyHet]

theorem amplifyHet_eq_amplify {α κ : Type u} [Fintype α]
    (L : Mat α →ₗ[ℂ] Mat α) (X : Mat (κ × α)) :
    amplifyHet L X = amplify L X := rfl

private theorem condExpBlock_hermitian (j k : J) {κ : Type u} [Fintype κ] [DecidableEq κ]
    {X : Mat (κ × BlockIdx D k)} (hX : X.IsHermitian) :
    (amplifyHet (condExpBlock D j k) X).IsHermitian := by
  ext ⟨p1, pi, pr, pc⟩ ⟨q1, qi, qr, qc⟩
  simp only [Matrix.conjTranspose_apply, amplifyHet, Matrix.of_apply, condExpBlock,
    LinearMap.coe_mk, AddHom.coe_mk]
  by_cases h1 : pi = qi
  · subst h1
    by_cases h2 : (qc : ℕ) = pc
    · simp only [↓reduceDIte]
      rw [dif_pos h2, dif_pos h2.symm]
      simp only [star_mul', star_sum, Complex.star_def, Complex.conj_ofReal]
      congr 1
      apply Finset.sum_congr rfl
      intro c _
      have hXc := congrArg (fun M : Mat (κ × BlockIdx D k) =>
        M (p1, ⟨pi, pr, c⟩) (q1, ⟨pi, qr, c⟩)) hX.eq
      simpa [Matrix.conjTranspose_apply] using hXc
    · have h2' : ¬ (pc : ℕ) = qc := fun h => h2 h.symm
      simp [h2, h2']
  · have h1' : qi ≠ pi := fun h => h1 h.symm
    simp [h1, h1']

private theorem dotProduct_amplifyHet_condExpBlock {j k : J} {κ : Type u}
    [Fintype κ] [DecidableEq κ] (X : Mat (κ × BlockIdx D k)) (v : κ × BlockIdx D j → ℂ) :
    (star v ⬝ᵥ (amplifyHet (condExpBlock D j k) X *ᵥ v)).re =
      ∑ i : I, (D.t k / s D i) * ∑ cj : Fin (D.a i j), ∑ ck : Fin (D.a i k),
        let w : κ × BlockIdx D k → ℂ := fun p =>
          if h : p.2.1 = i then
            if p.2.2.2 = h ▸ ck then v (p.1, ⟨i, h ▸ p.2.2.1, cj⟩) else 0
          else 0
        (star w ⬝ᵥ (X *ᵥ w)).re := by
  classical
  let core : ℂ :=
    ∑ i : I, ((D.t k / s D i : ℝ) : ℂ) * ∑ cj : Fin (D.a i j), ∑ ck : Fin (D.a i k),
      ∑ p : κ, ∑ q : κ, ∑ r₁ : Fin (D.m i), ∑ r₂ : Fin (D.m i),
        star (v (p, ⟨i, r₁, cj⟩)) *
          (X (p, ⟨i, r₁, ck⟩) (q, ⟨i, r₂, ck⟩) * v (q, ⟨i, r₂, cj⟩))
  have hL : star v ⬝ᵥ (amplifyHet (condExpBlock D j k) X *ᵥ v) = core := by
    simp only [dotProduct, Matrix.mulVec, Fintype.sum_prod_type]
    have hsigma : ∀ f : BlockIdx D j → ℂ,
        (∑ u : BlockIdx D j, f u) =
          ∑ i : I, ∑ r : Fin (D.m i), ∑ c : Fin (D.a i j), f ⟨i, r, c⟩ := by
      intro f
      rw [Fintype.sum_sigma]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Fintype.sum_prod_type]
    simp_rw [hsigma]
    have hinner : ∀ (p q : κ) (i₁ : I) (r₁ : Fin (D.m i₁)) (c₁ : Fin (D.a i₁ j)),
        (∑ i₂ : I, ∑ r₂ : Fin (D.m i₂), ∑ c₂ : Fin (D.a i₂ j),
          amplifyHet (condExpBlock D j k) X (p, ⟨i₁, r₁, c₁⟩) (q, ⟨i₂, r₂, c₂⟩) *
            v (q, ⟨i₂, r₂, c₂⟩)) =
        ((D.t k / s D i₁ : ℝ) : ℂ) * ∑ ck : Fin (D.a i₁ k), ∑ r₂ : Fin (D.m i₁),
          X (p, ⟨i₁, r₁, ck⟩) (q, ⟨i₁, r₂, ck⟩) * v (q, ⟨i₁, r₂, c₁⟩) := by
      intro p q i₁ r₁ c₁
      rw [Finset.sum_eq_single i₁]
      · simp only [amplifyHet, Matrix.of_apply, condExpBlock, LinearMap.coe_mk, AddHom.coe_mk,
          Matrix.of_apply, ↓reduceDIte]
        rw [Finset.sum_comm]
        rw [Finset.sum_eq_single c₁]
        · simp only [↓reduceDIte, Fin.val_eq_val, Finset.mul_sum, Finset.sum_mul]
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun ck _ => Finset.sum_congr rfl fun r₂ _ => ?_
          ring
        · intro c₂ _ hc₂
          have hne : (c₁ : ℕ) ≠ c₂ := fun h => hc₂ (Fin.ext h.symm)
          simp only [dite_eq_right_iff.mpr (fun h => absurd h hne), zero_mul, Finset.sum_const_zero]
        · intro hc1
          exact False.elim (hc1 (Finset.mem_univ c₁))
      · intro i₂ _ hi₂
        apply Finset.sum_eq_zero
        intro r₂ _
        apply Finset.sum_eq_zero
        intro c₂ _
        simp [amplifyHet, condExpBlock, Ne.symm hi₂]
      · intro hi1
        exact False.elim (hi1 (Finset.mem_univ i₁))
    calc
      ∑ p : κ, ∑ i₁ : I, ∑ r₁ : Fin (D.m i₁), ∑ c₁ : Fin (D.a i₁ j),
          star (v (p, ⟨i₁, r₁, c₁⟩)) *
            ∑ q : κ, ∑ i₂ : I, ∑ r₂ : Fin (D.m i₂), ∑ c₂ : Fin (D.a i₂ j),
              amplifyHet (condExpBlock D j k) X (p, ⟨i₁, r₁, c₁⟩) (q, ⟨i₂, r₂, c₂⟩) *
                v (q, ⟨i₂, r₂, c₂⟩) =
        ∑ p : κ, ∑ i₁ : I, ∑ r₁ : Fin (D.m i₁), ∑ c₁ : Fin (D.a i₁ j),
          star (v (p, ⟨i₁, r₁, c₁⟩)) *
            ∑ q : κ, ((D.t k / s D i₁ : ℝ) : ℂ) * ∑ ck : Fin (D.a i₁ k), ∑ r₂ : Fin (D.m i₁),
              X (p, ⟨i₁, r₁, ck⟩) (q, ⟨i₁, r₂, ck⟩) * v (q, ⟨i₁, r₂, c₁⟩) := by
          refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun i₁ _ =>
            Finset.sum_congr rfl fun r₁ _ => Finset.sum_congr rfl fun c₁ _ => ?_
          congr 1
          refine Finset.sum_congr rfl fun q _ => hinner p q i₁ r₁ c₁
      _ = core := by
          dsimp only [core]
          simp_rw [Finset.mul_sum]
          rw [Finset.sum_comm]
          -- Reorder `(i, p, r₁, cj, q, ck, r₂)` to `(i, cj, ck, p, q, r₁, r₂)`
          refine Finset.sum_congr rfl fun i _ => ?_
          conv_lhs =>
            enter [2, p]
            rw [Finset.sum_comm]
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun cj _ => ?_
          conv_lhs =>
            enter [2, p, 2, r₁]
            rw [Finset.sum_comm]
          conv_lhs =>
            enter [2, p]
            rw [Finset.sum_comm]
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun ck _ => ?_
          refine Finset.sum_congr rfl fun p _ => ?_
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun q _ => ?_
          refine Finset.sum_congr rfl fun r₁ _ => ?_
          refine Finset.sum_congr rfl fun r₂ _ => ?_
          ring
  have hR : (∑ i : I, ((D.t k / s D i : ℝ) : ℂ) * ∑ cj : Fin (D.a i j), ∑ ck : Fin (D.a i k),
      let w : κ × BlockIdx D k → ℂ := fun p =>
        if h : p.2.1 = i then
          if p.2.2.2 = h ▸ ck then v (p.1, ⟨i, h ▸ p.2.2.1, cj⟩) else 0
        else 0
      (star w ⬝ᵥ (X *ᵥ w))) = core := by
    refine Finset.sum_congr rfl fun i _ => ?_
    congr 1
    refine Finset.sum_congr rfl fun cj _ => ?_
    refine Finset.sum_congr rfl fun ck _ => ?_
    dsimp only
    simp only [dotProduct, Matrix.mulVec, Fintype.sum_prod_type]
    have hsigmaK : ∀ f : BlockIdx D k → ℂ,
        (∑ u : BlockIdx D k, f u) =
          ∑ i' : I, ∑ r : Fin (D.m i'), ∑ c : Fin (D.a i' k), f ⟨i', r, c⟩ := by
      intro f
      rw [Fintype.sum_sigma]
      refine Finset.sum_congr rfl fun i' _ => ?_
      rw [Fintype.sum_prod_type]
    simp_rw [hsigmaK]
    have hterm : ∀ p : κ,
        (∑ i₁ : I, ∑ r₁ : Fin (D.m i₁), ∑ c₁ : Fin (D.a i₁ k),
          star (if h : i₁ = i then if c₁ = h ▸ ck then v (p, ⟨i, h ▸ r₁, cj⟩) else 0 else 0) *
            ∑ q : κ, ∑ i₂ : I, ∑ r₂ : Fin (D.m i₂), ∑ c₂ : Fin (D.a i₂ k),
              X (p, ⟨i₁, r₁, c₁⟩) (q, ⟨i₂, r₂, c₂⟩) *
                (if h : i₂ = i then if c₂ = h ▸ ck then v (q, ⟨i, h ▸ r₂, cj⟩) else 0 else 0)) =
        ∑ q : κ, ∑ r₁ : Fin (D.m i), ∑ r₂ : Fin (D.m i),
          star (v (p, ⟨i, r₁, cj⟩)) *
            (X (p, ⟨i, r₁, ck⟩) (q, ⟨i, r₂, ck⟩) * v (q, ⟨i, r₂, cj⟩)) := by
      intro p
      rw [Finset.sum_eq_single i]
      · simp only [↓reduceDIte]
        rw [Finset.sum_comm]
        rw [Finset.sum_eq_single ck]
        · simp only [↓reduceIte, Finset.mul_sum]
          rw [Finset.sum_comm]
          refine Finset.sum_congr rfl fun q _ => Finset.sum_congr rfl fun r₁ _ => ?_
          rw [Finset.sum_eq_single i]
          · simp only [↓reduceDIte]
            rw [Finset.sum_comm]
            rw [Finset.sum_eq_single ck]
            · simp only [↓reduceIte]
            · intro c₂ _ hc₂; simp [hc₂]
            · intro hck; exact False.elim (hck (Finset.mem_univ ck))
          · intro i₂ _ hi₂; simp [hi₂]
          · intro hi; exact False.elim (hi (Finset.mem_univ i))
        · intro c₁ _ hc₁
          apply Finset.sum_eq_zero; intro r₁ _
          simp [hc₁]
        · intro hck; exact False.elim (hck (Finset.mem_univ ck))
      · intro i₁ _ hi₁
        apply Finset.sum_eq_zero; intro r₁ _
        apply Finset.sum_eq_zero; intro c₁ _
        simp [hi₁]
      · intro hi; exact False.elim (hi (Finset.mem_univ i))
    exact Finset.sum_congr rfl fun p _ => hterm p
  rw [hL, ← hR, Complex.re_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero,
    Complex.re_sum]
  congr 1
  refine Finset.sum_congr rfl fun cj _ => ?_
  rw [Complex.re_sum]

private theorem dotProduct_mulVec_conj_self {α : Type*} [Fintype α]
    {X : Mat α} (hX : X.IsHermitian) (v : α → ℂ) :
    star (star v ⬝ᵥ (X *ᵥ v)) = star v ⬝ᵥ (X *ᵥ v) := by
  simp only [dotProduct, Matrix.mulVec, star_sum, star_mul', Pi.star_apply, star_star,
    Finset.mul_sum, Finset.sum_mul]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
  have hba := congrArg (fun M : Mat α => M a b) hX.eq
  simp only [Matrix.conjTranspose_apply] at hba
  rw [hba]
  ring

private theorem dotProduct_mulVec_nonneg_of_re {α : Type*} [Fintype α]
    {X : Mat α} (hX : X.IsHermitian) (v : α → ℂ)
    (hre : 0 ≤ (star v ⬝ᵥ (X *ᵥ v)).re) :
    0 ≤ star v ⬝ᵥ (X *ᵥ v) := by
  rw [Complex.nonneg_iff]
  refine ⟨hre, ?_⟩
  have hconj := congrArg Complex.im (dotProduct_mulVec_conj_self hX v)
  simp only [Complex.star_def, Complex.conj_im] at hconj
  linarith

theorem condExpBlock_cp (j k : J) :
    ∀ (κ : Type u) [Fintype κ] [DecidableEq κ] (X : Mat (κ × BlockIdx D k)),
      X.PosSemidef → (amplifyHet (condExpBlock D j k) X).PosSemidef := by
  intro κ _ _ X hX
  rw [Matrix.posSemidef_iff_dotProduct_mulVec]
  have hH := condExpBlock_hermitian D j k hX.1
  refine ⟨hH, fun v => dotProduct_mulVec_nonneg_of_re hH v ?_⟩
  rw [dotProduct_amplifyHet_condExpBlock D X v]
  apply Finset.sum_nonneg
  intro i _
  apply mul_nonneg (div_nonneg (D.t_pos k).le (s_pos D i).le)
  apply Finset.sum_nonneg
  intro cj _
  apply Finset.sum_nonneg
  intro ck _
  exact (Complex.nonneg_iff.mp ((Matrix.posSemidef_iff_dotProduct_mulVec.mp hX).2 _)).1

/-! ## Weighted Cauchy–Schwarz for PSD matrices and exact inclusion index -/

private theorem dotProduct_mulVec_re_symm {α : Type*} [Fintype α]
    {X : Mat α} (hX : X.IsHermitian) (u v : α → ℂ) :
    (star u ⬝ᵥ (X *ᵥ v)).re = (star v ⬝ᵥ (X *ᵥ u)).re := by
  have hconj : star (star u ⬝ᵥ (X *ᵥ v)) = star v ⬝ᵥ (X *ᵥ u) := by
    simp only [dotProduct, Matrix.mulVec, star_sum, star_mul', Pi.star_apply, star_star,
      Finset.mul_sum, Finset.sum_mul]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun b _ => Finset.sum_congr rfl fun a _ => ?_
    have hba := congrArg (fun M : Mat α => M b a) hX.eq
    simp only [Matrix.conjTranspose_apply] at hba
    rw [hba]
    ring
  have := congrArg Complex.re hconj
  simpa using this

private theorem dotProduct_mulVec_re_add_left {α : Type*} [Fintype α]
    (X : Mat α) (u₁ u₂ v : α → ℂ) :
    (star (u₁ + u₂) ⬝ᵥ (X *ᵥ v)).re =
      (star u₁ ⬝ᵥ (X *ᵥ v)).re + (star u₂ ⬝ᵥ (X *ᵥ v)).re := by
  simp [dotProduct, Pi.add_apply, add_mul, Finset.sum_add_distrib]

private theorem dotProduct_mulVec_re_add_right {α : Type*} [Fintype α]
    (X : Mat α) (u v₁ v₂ : α → ℂ) :
    (star u ⬝ᵥ (X *ᵥ (v₁ + v₂))).re =
      (star u ⬝ᵥ (X *ᵥ v₁)).re + (star u ⬝ᵥ (X *ᵥ v₂)).re := by
  simp [dotProduct, Matrix.mulVec_add, mul_add, Finset.sum_add_distrib]

private theorem dotProduct_mulVec_re_smul_left {α : Type*} [Fintype α]
    (X : Mat α) (r : ℝ) (u v : α → ℂ) :
    (star ((r : ℂ) • u) ⬝ᵥ (X *ᵥ v)).re = r * (star u ⬝ᵥ (X *ᵥ v)).re := by
  have h : star ((r : ℂ) • u) ⬝ᵥ (X *ᵥ v) = (r : ℂ) * (star u ⬝ᵥ (X *ᵥ v)) := by
    simp [dotProduct, Pi.smul_apply, smul_eq_mul, Finset.mul_sum, mul_assoc]
  rw [h, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero]

private theorem dotProduct_mulVec_re_smul_right {α : Type*} [Fintype α]
    (X : Mat α) (r : ℝ) (u v : α → ℂ) :
    (star u ⬝ᵥ (X *ᵥ ((r : ℂ) • v))).re = r * (star u ⬝ᵥ (X *ᵥ v)).re := by
  have h : star u ⬝ᵥ (X *ᵥ ((r : ℂ) • v)) = (r : ℂ) * (star u ⬝ᵥ (X *ᵥ v)) := by
    simp [dotProduct, Matrix.mulVec_smul, smul_eq_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun a _ => by ring
  rw [h, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im, zero_mul, sub_zero]

private theorem weighted_cauchy_schwarz_psd {α β : Type*} [Fintype α] [Fintype β]
    {X : Mat α} (hX : X.PosSemidef) (w : β → ℝ) (hw : ∀ b, 0 < w b)
    (x : β → α → ℂ) :
    (star (∑ b, x b) ⬝ᵥ (X *ᵥ (∑ b, x b))).re ≤
      (∑ b, (w b)⁻¹) * ∑ b, w b * (star (x b) ⬝ᵥ (X *ᵥ x b)).re := by
  let Q : (α → ℂ) → (α → ℂ) → ℝ := fun u v => (star u ⬝ᵥ (X *ᵥ v)).re
  have hQ_nonneg : ∀ a b : β,
      0 ≤ (w a)⁻¹ * (w b)⁻¹ *
        Q ((w a : ℂ) • x a - (w b : ℂ) • x b) ((w a : ℂ) • x a - (w b : ℂ) • x b) := by
    intro a b
    apply mul_nonneg (mul_nonneg (inv_nonneg.mpr (hw a).le) (inv_nonneg.mpr (hw b).le))
    exact (Complex.nonneg_iff.mp ((Matrix.posSemidef_iff_dotProduct_mulVec.mp hX).2 _)).1
  have hsum_nonneg : 0 ≤ ∑ a : β, ∑ b : β,
      (w a)⁻¹ * (w b)⁻¹ *
        Q ((w a : ℂ) • x a - (w b : ℂ) • x b) ((w a : ℂ) • x a - (w b : ℂ) • x b) :=
    Finset.sum_nonneg fun a _ => Finset.sum_nonneg fun b _ => hQ_nonneg a b
  have hexp : ∀ a b : β,
      (w a)⁻¹ * (w b)⁻¹ *
        Q ((w a : ℂ) • x a - (w b : ℂ) • x b) ((w a : ℂ) • x a - (w b : ℂ) • x b) =
      (w b)⁻¹ * (w a * Q (x a) (x a)) - 2 * Q (x a) (x b) + (w a)⁻¹ * (w b * Q (x b) (x b)) := by
    intro a b
    have hwa : w a ≠ 0 := ne_of_gt (hw a)
    have hwb : w b ≠ 0 := ne_of_gt (hw b)
    have hsub : ((w a : ℂ) • x a - (w b : ℂ) • x b) =
        (w a : ℂ) • x a + ((-w b : ℝ) : ℂ) • x b := by
      simp [sub_eq_add_neg, neg_smul]
    have hQ : Q ((w a : ℂ) • x a + ((-w b : ℝ) : ℂ) • x b)
        ((w a : ℂ) • x a + ((-w b : ℝ) : ℂ) • x b) =
        w a * w a * Q (x a) (x a) - 2 * (w a * w b) * Q (x a) (x b) +
          w b * w b * Q (x b) (x b) := by
      dsimp only [Q]
      rw [dotProduct_mulVec_re_add_left, dotProduct_mulVec_re_add_right,
        dotProduct_mulVec_re_add_right, dotProduct_mulVec_re_smul_left,
        dotProduct_mulVec_re_smul_left, dotProduct_mulVec_re_smul_right,
        dotProduct_mulVec_re_smul_right, dotProduct_mulVec_re_smul_left,
        dotProduct_mulVec_re_smul_right, dotProduct_mulVec_re_smul_left,
        dotProduct_mulVec_re_smul_right,
        dotProduct_mulVec_re_symm hX.1 (x b) (x a)]
      ring
    rw [hsub, hQ]
    field_simp [hwa, hwb]
  simp_rw [hexp] at hsum_nonneg
  have hsplit : (∑ a : β, ∑ b : β,
      ((w b)⁻¹ * (w a * Q (x a) (x a)) - 2 * Q (x a) (x b) +
        (w a)⁻¹ * (w b * Q (x b) (x b)))) =
      2 * ((∑ b, (w b)⁻¹) * (∑ a, w a * Q (x a) (x a)) -
        ∑ a, ∑ b, Q (x a) (x b)) := by
    have h1 : (∑ a : β, ∑ b : β, (w b)⁻¹ * (w a * Q (x a) (x a))) =
        (∑ b, (w b)⁻¹) * ∑ a, w a * Q (x a) (x a) := by
      simp_rw [← Finset.sum_mul, ← Finset.mul_sum]
    have h3 : (∑ a : β, ∑ b : β, (w a)⁻¹ * (w b * Q (x b) (x b))) =
        (∑ b, (w b)⁻¹) * ∑ a, w a * Q (x a) (x a) := by
      simp_rw [← Finset.mul_sum, ← Finset.sum_mul]
    simp_rw [Finset.sum_add_distrib, Finset.sum_sub_distrib, h1, h3, ← Finset.mul_sum]
    ring
  rw [hsplit] at hsum_nonneg
  have hQsum : Q (∑ b, x b) (∑ b, x b) = ∑ a, ∑ b, Q (x a) (x b) := by
    dsimp only [Q]
    simp only [dotProduct, Matrix.mulVec, Finset.sum_apply, star_sum, Finset.sum_mul,
      Finset.mul_sum, Complex.re_sum]
    conv_lhs =>
      enter [2, x₁, 2, y]
      rw [Finset.sum_comm]
    conv_lhs =>
      enter [2, x₁]
      rw [Finset.sum_comm]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun a _ => ?_
    conv_lhs =>
      enter [2, x₁]
      rw [Finset.sum_comm]
    rw [Finset.sum_comm]
  change Q (∑ b, x b) (∑ b, x b) ≤ _
  rw [hQsum]
  linarith

private theorem dotProduct_omegaMatrix_mulVec {α : Type*} [Fintype α] [DecidableEq α]
    (w : α × α → ℂ) :
    (star w ⬝ᵥ (omegaMatrix (ι := α) *ᵥ w)).re =
      Complex.normSq (∑ u : α, w (u, u)) := by
  have hdot : star w ⬝ᵥ (omegaMatrix (ι := α) *ᵥ w) =
      star (∑ u : α, w (u, u)) * (∑ v : α, w (v, v)) := by
    simp only [dotProduct, Matrix.mulVec, Fintype.sum_prod_type, omegaMatrix,
      Matrix.vecMulVec_apply, omegaVector]
    have hcol : ∀ _ : α,
        (∑ p : α, ∑ q : α, (star (if p = q then (1 : ℂ) else 0)) * w (p, q)) =
          ∑ p : α, w (p, p) := by
      intro _
      refine Finset.sum_congr rfl fun p _ => ?_
      rw [Finset.sum_eq_single p]
      · simp
      · intro q _ hq; simp [Ne.symm hq]
      · intro hp; exact False.elim (hp (Finset.mem_univ p))
    have hrow : (∑ p : α, ∑ q : α,
        star (w (p, q)) * ((if p = q then (1 : ℂ) else 0) * ∑ v : α, w (v, v))) =
        star (∑ p : α, w (p, p)) * (∑ v : α, w (v, v)) := by
      rw [star_sum, Finset.sum_mul]
      refine Finset.sum_congr rfl fun p _ => ?_
      rw [Finset.sum_eq_single p]
      · simp
      · intro q _ hq; simp [Ne.symm hq]
      · intro hp; exact False.elim (hp (Finset.mem_univ p))
    calc
      ∑ p : α, ∑ q : α, star (w (p, q)) *
          ∑ p' : α, ∑ q' : α,
            ((if p = q then (1 : ℂ) else 0) * star (if p' = q' then (1 : ℂ) else 0)) *
              w (p', q') =
        ∑ p : α, ∑ q : α, star (w (p, q)) *
          ((if p = q then (1 : ℂ) else 0) * ∑ p' : α, w (p', p')) := by
          refine Finset.sum_congr rfl fun p _ => Finset.sum_congr rfl fun q _ => ?_
          congr 1
          simp_rw [mul_assoc, ← Finset.mul_sum]
          congr 1
          exact hcol p
      _ = star (∑ p : α, w (p, p)) * (∑ v : α, w (v, v)) := hrow
  rw [hdot, Complex.star_def, Complex.conj_mul']
  norm_cast
  simp [Complex.normSq_eq_norm_sq]

def blockIndex (j : J) : ℝ :=
  ∑ i : I, (D.a i j : ℝ) * (s D i / D.t j)

theorem blockIndex_pos (j : J) : 0 < blockIndex D j := by
  obtain ⟨i, hi⟩ := D.col_nonempty j
  unfold blockIndex
  apply Finset.sum_pos'
  · intro i' _
    exact mul_nonneg (Nat.cast_nonneg _) (div_nonneg (s_pos D i').le (D.t_pos j).le)
  · refine ⟨i, Finset.mem_univ i, ?_⟩
    exact mul_pos (Nat.cast_pos.mpr hi) (div_pos (s_pos D i) (D.t_pos j))

def inclusionIndex [Nonempty J] : ℝ :=
  Finset.univ.sup' Finset.univ_nonempty (blockIndex D)

def IsInclusionIndexBound (r : ℝ) : Prop :=
  0 ≤ r ∧ ∀ (κ : Type u) [Fintype κ] [DecidableEq κ]
    (X : ∀ j : J, Mat (κ × BlockIdx D j)),
    (∀ j, (X j).PosSemidef) →
      ∀ j : J, (r • (∑ k : J, amplifyHet (condExpBlock D j k) (X k)) - X j).PosSemidef

def finiteCompleteIndex : ℝ := sInf {r : ℝ | IsInclusionIndexBound D r}

theorem diag_block_cp_iff (j : J) (r : ℝ) :
    (0 ≤ r ∧ ∀ (κ : Type u) [Fintype κ] [DecidableEq κ] (X : Mat (κ × BlockIdx D j)),
      X.PosSemidef → (r • amplifyHet (condExpBlock D j j) X - X).PosSemidef) ↔
      blockIndex D j ≤ r := by
  constructor
  · rintro ⟨_, hbound⟩
    let X : Mat (BlockIdx D j × BlockIdx D j) := omegaMatrix (ι := BlockIdx D j)
    have hXpsd : X.PosSemidef := omegaMatrix_psd
    have hpsd := hbound (BlockIdx D j) X hXpsd
    let z : BlockIdx D j × BlockIdx D j → ℂ := fun p =>
      if h : p.1 = p.2 then
        if p.1.2.1.val = 0 then ((s D p.1.1 / D.t j : ℝ) : ℂ) else 0
      else 0
    have hz_nonneg := (Complex.nonneg_iff.mp ((Matrix.posSemidef_iff_dotProduct_mulVec.mp hpsd).2 z)).1
    simp only [Matrix.sub_mulVec, Matrix.smul_mulVec, dotProduct_sub, dotProduct_smul,
      Complex.sub_re, Complex.real_smul, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      zero_mul, sub_zero] at hz_nonneg
    have hX_val : (star z ⬝ᵥ (X *ᵥ z)).re = (blockIndex D j) ^ 2 := by
      have hsum : (∑ u : BlockIdx D j, z (u, u)) = (blockIndex D j : ℂ) := by
        rw [Fintype.sum_sigma]
        unfold blockIndex
        push_cast
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [Fintype.sum_prod_type]
        let r₀ : Fin (D.m i) := ⟨0, D.m_pos i⟩
        rw [Finset.sum_eq_single r₀]
        · simp [z, r₀, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
        · intro r' _ hr'
          apply Finset.sum_eq_zero; intro c _
          have hr0 : r'.val ≠ 0 := fun hv => hr' (Fin.ext hv)
          simp [z, hr0]
        · intro hr0; exact False.elim (hr0 (Finset.mem_univ r₀))
      rw [dotProduct_omegaMatrix_mulVec z, hsum]
      simp [Complex.normSq_ofReal, sq]
    have hamp_val : (star z ⬝ᵥ (amplifyHet (condExpBlock D j j) X *ᵥ z)).re = blockIndex D j := by
      rw [dotProduct_amplifyHet_condExpBlock D X z]
      have hterm : ∀ (i : I) (cj ck : Fin (D.a i j)),
          let w : BlockIdx D j × BlockIdx D j → ℂ := fun p =>
            if h : p.2.1 = i then
              if p.2.2.2 = h ▸ ck then z (p.1, ⟨i, h ▸ p.2.2.1, cj⟩) else 0
            else 0
          (star w ⬝ᵥ (X *ᵥ w)).re =
            if cj = ck then (s D i / D.t j) ^ 2 else 0 := by
        intro i cj ck w
        have hw_sum : (∑ u : BlockIdx D j, w (u, u)) =
            if cj = ck then ((s D i / D.t j : ℝ) : ℂ) else 0 := by
          rw [Fintype.sum_sigma]
          rw [Finset.sum_eq_single i]
          · simp only [w, ↓reduceDIte]
            rw [Fintype.sum_prod_type]
            let r₀ : Fin (D.m i) := ⟨0, D.m_pos i⟩
            rw [Finset.sum_eq_single r₀]
            · rw [Finset.sum_eq_single ck]
              · by_cases hcj : cj = ck
                · subst hcj
                  simp [z, r₀]
                · have hne : (⟨i, r₀, ck⟩ : BlockIdx D j) ≠ ⟨i, r₀, cj⟩ := by
                    intro h; apply hcj; cases h; rfl
                  simp [z, r₀, hcj, hne]
              · intro c _ hc; simp [hc]
              · intro hck; exact False.elim (hck (Finset.mem_univ ck))
            · intro r' _ hr'
              apply Finset.sum_eq_zero; intro c _
              split_ifs with hc
              · have hr0 : r'.val ≠ 0 := fun hv => hr' (Fin.ext hv)
                simp [z, hr0]
              · rfl
            · intro hr0; exact False.elim (hr0 (Finset.mem_univ r₀))
          · intro i' _ hi'; apply Finset.sum_eq_zero; intro rc _; simp [w, hi']
          · intro hi; exact False.elim (hi (Finset.mem_univ i))
        rw [dotProduct_omegaMatrix_mulVec w, hw_sum]
        split_ifs <;> simp [Complex.normSq_ofReal, sq] <;> ring
      have hsum_amp : (∑ i : I, (D.t j / s D i) *
          ∑ cj : Fin (D.a i j), ∑ ck : Fin (D.a i j),
            (star (fun p : BlockIdx D j × BlockIdx D j =>
              if h : p.2.1 = i then
                if p.2.2.2 = h ▸ ck then z (p.1, ⟨i, h ▸ p.2.2.1, cj⟩) else 0
              else 0) ⬝ᵥ (X *ᵥ (fun p : BlockIdx D j × BlockIdx D j =>
              if h : p.2.1 = i then
                if p.2.2.2 = h ▸ ck then z (p.1, ⟨i, h ▸ p.2.2.1, cj⟩) else 0
              else 0))).re) = blockIndex D j := by
        unfold blockIndex
        refine Finset.sum_congr rfl fun i _ => ?_
        have hinner : (∑ cj : Fin (D.a i j), ∑ ck : Fin (D.a i j),
            (star (fun p : BlockIdx D j × BlockIdx D j =>
              if h : p.2.1 = i then
                if p.2.2.2 = h ▸ ck then z (p.1, ⟨i, h ▸ p.2.2.1, cj⟩) else 0
              else 0) ⬝ᵥ (X *ᵥ (fun p : BlockIdx D j × BlockIdx D j =>
              if h : p.2.1 = i then
                if p.2.2.2 = h ▸ ck then z (p.1, ⟨i, h ▸ p.2.2.1, cj⟩) else 0
              else 0))).re) = (D.a i j : ℝ) * (s D i / D.t j) ^ 2 := by
          have h1 : ∀ cj : Fin (D.a i j), (∑ ck : Fin (D.a i j),
              (star (fun p : BlockIdx D j × BlockIdx D j =>
                if h : p.2.1 = i then
                  if p.2.2.2 = h ▸ ck then z (p.1, ⟨i, h ▸ p.2.2.1, cj⟩) else 0
                else 0) ⬝ᵥ (X *ᵥ (fun p : BlockIdx D j × BlockIdx D j =>
                if h : p.2.1 = i then
                  if p.2.2.2 = h ▸ ck then z (p.1, ⟨i, h ▸ p.2.2.1, cj⟩) else 0
                else 0))).re) = (s D i / D.t j) ^ 2 := by
            intro cj
            simp_rw [hterm i cj]
            simp
          simp_rw [h1]
          simp [Finset.sum_const, nsmul_eq_mul]
        rw [hinner]
        have hs0 : s D i ≠ 0 := (s_pos D i).ne'
        have ht0 : D.t j ≠ 0 := (D.t_pos j).ne'
        field_simp [hs0, ht0]
      exact hsum_amp
    rw [hX_val, hamp_val] at hz_nonneg
    nlinarith [blockIndex_pos D j]
  · intro hr
    have hr0 : 0 ≤ r := le_trans (blockIndex_pos D j).le hr
    refine ⟨hr0, fun κ _ _ X hX => ?_⟩
    rw [Matrix.posSemidef_iff_dotProduct_mulVec]
    have hH : (r • amplifyHet (condExpBlock D j j) X - X).IsHermitian :=
      ((condExpBlock_hermitian D j j hX.1).smul (star_trivial r)).sub hX.1
    refine ⟨hH, fun v => dotProduct_mulVec_nonneg_of_re hH v ?_⟩
    -- Let `x ⟨i, c⟩` be the restriction of `v` to `(i, c)`.
    let β := (i : I) × Fin (D.a i j)
    let w : β → ℝ := fun ⟨i, _⟩ => D.t j / s D i
    have hw : ∀ b : β, 0 < w b := fun ⟨i, _⟩ => div_pos (D.t_pos j) (s_pos D i)
    let x : β → κ × BlockIdx D j → ℂ := fun ⟨i, cj⟩ p =>
      if h : p.2.1 = i then
        if p.2.2.2 = h ▸ cj then v (p.1, ⟨i, h ▸ p.2.2.1, cj⟩) else 0
      else 0
    have hv : v = ∑ b : β, x b := by
      ext ⟨p, ⟨i, r', c⟩⟩
      simp only [Finset.sum_apply, x]
      rw [Fintype.sum_sigma, Finset.sum_eq_single i]
      · simp only [↓reduceDIte]
        rw [Finset.sum_eq_single c]
        · simp
        · intro c' _ hc'; simp [Ne.symm hc']
        · intro hc; exact False.elim (hc (Finset.mem_univ c))
      · intro i' _ hi'; apply Finset.sum_eq_zero; intro c' _; simp [Ne.symm hi']
      · intro hi; exact False.elim (hi (Finset.mem_univ i))
    have hcs := weighted_cauchy_schwarz_psd hX w hw x
    rw [← hv] at hcs
    have hsum_w : (∑ b : β, (w b)⁻¹) = blockIndex D j := by
      rw [Fintype.sum_sigma]
      unfold blockIndex
      refine Finset.sum_congr rfl fun i _ => ?_
      simp [w, Finset.sum_const, nsmul_eq_mul, inv_div]
    have hle_amp : (∑ b : β, w b * (star (x b) ⬝ᵥ (X *ᵥ x b)).re) ≤
        (star v ⬝ᵥ (amplifyHet (condExpBlock D j j) X *ᵥ v)).re := by
      rw [dotProduct_amplifyHet_condExpBlock D X v, Fintype.sum_sigma]
      refine Finset.sum_le_sum fun i _ => ?_
      rw [← Finset.mul_sum]
      apply mul_le_mul_of_nonneg_left _ (div_nonneg (D.t_pos j).le (s_pos D i).le)
      refine Finset.sum_le_sum fun c _ => ?_
      refine le_trans (le_of_eq ?_) (Finset.single_le_sum
        (fun ck _ => (Complex.nonneg_iff.mp ((Matrix.posSemidef_iff_dotProduct_mulVec.mp hX).2 _)).1)
        (Finset.mem_univ c))
      congr 2
    have hamp_nonneg : 0 ≤ (star v ⬝ᵥ (amplifyHet (condExpBlock D j j) X *ᵥ v)).re :=
      (Complex.nonneg_iff.mp ((Matrix.posSemidef_iff_dotProduct_mulVec.mp (condExpBlock_cp D j j κ X hX)).2 v)).1
    have hbound' : (star v ⬝ᵥ (X *ᵥ v)).re ≤
        r * (star v ⬝ᵥ (amplifyHet (condExpBlock D j j) X *ᵥ v)).re := by
      calc
        (star v ⬝ᵥ (X *ᵥ v)).re ≤ blockIndex D j * ∑ b : β, w b * (star (x b) ⬝ᵥ (X *ᵥ x b)).re := by
          rwa [hsum_w] at hcs
        _ ≤ blockIndex D j * (star v ⬝ᵥ (amplifyHet (condExpBlock D j j) X *ᵥ v)).re :=
          mul_le_mul_of_nonneg_left hle_amp (blockIndex_pos D j).le
        _ ≤ r * (star v ⬝ᵥ (amplifyHet (condExpBlock D j j) X *ᵥ v)).re :=
          mul_le_mul_of_nonneg_right hr hamp_nonneg
    simp only [Matrix.sub_mulVec, Matrix.smul_mulVec, dotProduct_sub, dotProduct_smul,
      Complex.sub_re, Complex.real_smul, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      zero_mul, sub_zero]
    linarith

private theorem amplifyHet_zero {α β κ : Type u} [Fintype α] [DecidableEq α]
    [Fintype β] [DecidableEq β] [Fintype κ] [DecidableEq κ]
    (Φ : Mat α →ₗ[ℂ] Mat β) :
    amplifyHet (κ := κ) Φ 0 = 0 := by
  ext ⟨p, u⟩ ⟨q, v⟩
  have h0 : (Matrix.of fun (_ _ : α) => (0 : ℂ)) = 0 := rfl
  simp [amplifyHet, h0]

theorem finiteCompleteIndex_bound_iff [Nonempty J] (r : ℝ) :
    IsInclusionIndexBound D r ↔ inclusionIndex D ≤ r := by
  constructor
  · rintro ⟨hr0, hbound⟩
    apply Finset.sup'_le
    intro j _
    rw [← diag_block_cp_iff D j r]
    refine ⟨hr0, fun κ _ _ X hX => ?_⟩
    let Y : ∀ k : J, Mat (κ × BlockIdx D k) := fun k => if hk : k = j then hk ▸ X else 0
    have hY : ∀ k, (Y k).PosSemidef := by
      intro k
      by_cases hk : k = j
      · subst hk; simpa [Y] using hX
      · simp [Y, hk, Matrix.PosSemidef.zero]
    have hres := hbound κ Y hY j
    have hsum : (∑ k : J, amplifyHet (condExpBlock D j k) (Y k)) =
        amplifyHet (condExpBlock D j j) X := by
      rw [Finset.sum_eq_single j]
      · simp [Y]
      · intro k _ hk; simp [Y, hk, amplifyHet_zero]
      · intro hj; exact False.elim (hj (Finset.mem_univ j))
    simpa [Y, hsum] using hres
  · intro hr
    have hr0 : 0 ≤ r := by
      obtain ⟨j₀⟩ := ‹Nonempty J›
      exact le_trans (blockIndex_pos D j₀).le (le_trans (Finset.le_sup' (blockIndex D) (Finset.mem_univ j₀)) hr)
    refine ⟨hr0, fun κ _ _ X hX j => ?_⟩
    have hj_le : blockIndex D j ≤ r :=
      le_trans (Finset.le_sup' (blockIndex D) (Finset.mem_univ j)) hr
    have hdiag : (r • amplifyHet (condExpBlock D j j) (X j) - X j).PosSemidef :=
      ((diag_block_cp_iff D j r).mpr hj_le).2 κ (X j) (hX j)
    have hoff : (∑ k ∈ Finset.univ.erase j,
        r • amplifyHet (condExpBlock D j k) (X k)).PosSemidef := by
      apply Finset.sum_induction (fun k => r • amplifyHet (condExpBlock D j k) (X k))
        (fun A => A.PosSemidef) (fun _ _ ha hb => ha.add hb) Matrix.PosSemidef.zero
      intro k _
      exact (condExpBlock_cp D j k κ (X k) (hX k)).smul hr0
    have hdecomp : r • (∑ k : J, amplifyHet (condExpBlock D j k) (X k)) - X j =
        (r • amplifyHet (condExpBlock D j j) (X j) - X j) +
          ∑ k ∈ Finset.univ.erase j, r • amplifyHet (condExpBlock D j k) (X k) := by
      rw [Finset.smul_sum, ← Finset.add_sum_erase Finset.univ _ (Finset.mem_univ j)]
      abel
    rw [hdecomp]
    exact hdiag.add hoff

theorem finiteCompleteIndex_eq [Nonempty J] :
    finiteCompleteIndex D = inclusionIndex D := by
  unfold finiteCompleteIndex
  have hset : {r : ℝ | IsInclusionIndexBound D r} = {r : ℝ | inclusionIndex D ≤ r} := by
    ext r; exact finiteCompleteIndex_bound_iff D r
  rw [hset]
  exact csInf_Ici

end Inclusion

/-! ## Concrete specializations -/

section Specializations

def classicalTwoBlockData (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) :
    InclusionData Unit (Fin 2) where
  m := fun _ => 1
  m_pos := fun _ => Nat.zero_lt_one
  a := fun _ _ => 1
  col_nonempty := fun _ => ⟨(), Nat.zero_lt_one⟩
  row_nonempty := fun _ => ⟨0, Nat.zero_lt_one⟩
  t := fun j => if j = 0 then p else 1 - p
  t_pos := fun j => by fin_cases j <;> simp [hp0, sub_pos.mpr hp1]

theorem classical_two_block_index (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) :
    finiteCompleteIndex (classicalTwoBlockData p hp0 hp1) = (min p (1 - p))⁻¹ := by
  let D := classicalTwoBlockData p hp0 hp1
  rw [finiteCompleteIndex_eq D]
  have hs : s D () = 1 := by
    simp [s, D, classicalTwoBlockData, Fin.sum_univ_two]
  have hb0 : blockIndex D 0 = p⁻¹ := by
    simp only [blockIndex, Fintype.sum_unique, hs]
    simp [D, classicalTwoBlockData]
  have hb1 : blockIndex D 1 = (1 - p)⁻¹ := by
    simp only [blockIndex, Fintype.sum_unique, hs]
    simp [D, classicalTwoBlockData]
  have hsup : inclusionIndex D = max (blockIndex D 0) (blockIndex D 1) := by
    unfold inclusionIndex
    have h2 : (Finset.univ : Finset (Fin 2)) = {0, 1} := by decide
    simp [h2, Finset.sup'_insert, Finset.sup'_singleton]
  rw [hsup, hb0, hb1]
  rcases le_total p (1 - p) with h | h
  · rw [min_eq_left h, max_eq_left]
    exact inv_anti₀ hp0 h
  · rw [min_eq_right h, max_eq_right]
    exact inv_anti₀ (sub_pos.mpr hp1) h

theorem classical_two_block_index_eq_two_iff (p : ℝ) (hp0 : 0 < p) (hp1 : p < 1) :
    finiteCompleteIndex (classicalTwoBlockData p hp0 hp1) = 2 ↔ p = 1 / 2 := by
  rw [classical_two_block_index p hp0 hp1]
  have hm : 0 < min p (1 - p) := lt_min hp0 (sub_pos.mpr hp1)
  constructor
  · intro h
    have hmin : min p (1 - p) = 1 / 2 := by
      have := congrArg Inv.inv h
      simpa using this
    rcases min_cases p (1 - p) with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> linarith
  · intro hp
    subst hp
    norm_num

def singleMatrixData (n : ℕ) (hn : 0 < n) : InclusionData Unit Unit where
  m := fun _ => 1
  m_pos := fun _ => Nat.zero_lt_one
  a := fun _ _ => n
  col_nonempty := fun _ => ⟨(), hn⟩
  row_nonempty := fun _ => ⟨(), hn⟩
  t := fun _ => 1
  t_pos := fun _ => zero_lt_one

theorem single_matrix_index (n : ℕ) (hn : 0 < n) :
    finiteCompleteIndex (singleMatrixData n hn) = (n : ℝ) ^ 2 := by
  let D := singleMatrixData n hn
  rw [finiteCompleteIndex_eq D]
  have hsup : inclusionIndex D = blockIndex D () :=
    le_antisymm (Finset.sup'_le _ _ fun j _ => by cases j; exact le_rfl)
      (Finset.le_sup' (blockIndex D) (Finset.mem_univ ()))
  have hs : s D () = n := by simp [s, D, singleMatrixData]
  rw [hsup, blockIndex, Fintype.sum_unique, hs]
  simp [D, singleMatrixData, sq]

def dephasingData (n : ℕ) (hn : 0 < n) : InclusionData (Fin n) Unit where
  m := fun _ => 1
  m_pos := fun _ => Nat.zero_lt_one
  a := fun _ _ => 1
  col_nonempty := fun _ => ⟨⟨0, hn⟩, Nat.zero_lt_one⟩
  row_nonempty := fun _ => ⟨(), Nat.zero_lt_one⟩
  t := fun _ => 1
  t_pos := fun _ => zero_lt_one

theorem dephasing_index (n : ℕ) (hn : 0 < n) :
    finiteCompleteIndex (dephasingData n hn) = (n : ℝ) := by
  let D := dephasingData n hn
  rw [finiteCompleteIndex_eq D]
  have hsup : inclusionIndex D = blockIndex D () :=
    le_antisymm (Finset.sup'_le _ _ fun j _ => by cases j; exact le_rfl)
      (Finset.le_sup' (blockIndex D) (Finset.mem_univ ()))
  have hs : ∀ i, s D i = 1 := fun i => by simp [s, D, dephasingData]
  rw [hsup, blockIndex]
  simp only [hs]
  simp [D, dephasingData]

def ancillaTraceData (m a : ℕ) (hm : 0 < m) (ha : 0 < a) : InclusionData Unit Unit where
  m := fun _ => m
  m_pos := fun _ => hm
  a := fun _ _ => a
  col_nonempty := fun _ => ⟨(), ha⟩
  row_nonempty := fun _ => ⟨(), ha⟩
  t := fun _ => 1
  t_pos := fun _ => zero_lt_one

theorem ancilla_trace_index (m a : ℕ) (hm : 0 < m) (ha : 0 < a) :
    finiteCompleteIndex (ancillaTraceData m a hm ha) = (a : ℝ) ^ 2 := by
  let D := ancillaTraceData m a hm ha
  rw [finiteCompleteIndex_eq D]
  have hsup : inclusionIndex D = blockIndex D () :=
    le_antisymm (Finset.sup'_le _ _ fun j _ => by cases j; exact le_rfl)
      (Finset.le_sup' (blockIndex D) (Finset.mem_univ ()))
  have hs : s D () = a := by simp [s, D, ancillaTraceData]
  rw [hsup, blockIndex, Fintype.sum_unique, hs]
  simp [D, ancillaTraceData, sq]

end Specializations

end
end Obelisk.Substrate.FiniteInclusionIndex

