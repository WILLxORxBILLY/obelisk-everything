import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

set_option autoImplicit false
set_option maxHeartbeats 1600000

namespace Orbit9222Walsh

open Matrix Module

abbrev Bit := ZMod 2

/-!
## Part 1: General Active/Inactive Symplectic Dimension, Cubic Isotropy, and Bordered Rank Theorems
-/

/-- Binary dot product `s · c` as a `Bool` (`true` iff `s ⬝ᵥ c = 1`). -/
def isActive {d g : ℕ} (c : Fin g → Fin d → Bit) (s : Fin d → Bit) (i : Fin g) : Bool :=
  decide (dotProduct s (c i) = 1)

/-- Number of active gates `w_s = #{i | s · c_i = 1}`. -/
def activeCount {d g : ℕ} (c : Fin g → Fin d → Bit) (s : Fin d → Bit) : ℕ :=
  (Finset.univ.filter (fun i : Fin g => isActive c s i = true)).card

/-- Number of inactive gates `g - w_s = #{i | s · c_i = 0}`. -/
def inactiveCount {d g : ℕ} (c : Fin g → Fin d → Bit) (s : Fin d → Bit) : ℕ :=
  (Finset.univ.filter (fun i : Fin g => isActive c s i = false)).card

theorem activeCount_add_inactiveCount {d g : ℕ} (c : Fin g → Fin d → Bit) (s : Fin d → Bit) :
    activeCount c s + inactiveCount c s = g := by
  unfold activeCount inactiveCount
  have h := Finset.card_filter_add_card_filter_not (s := (Finset.univ : Finset (Fin g)))
    (p := fun i : Fin g => isActive c s i = true)
  have hnot : (Finset.univ.filter (fun i : Fin g => ¬(isActive c s i = true))) =
      (Finset.univ.filter (fun i : Fin g => isActive c s i = false)) := by
    ext i
    simp
  rw [← hnot, h, Finset.card_univ, Fintype.card_fin]

private lemma bit_eq_zero_or_one (x : Bit) : x = 0 ∨ x = 1 := by
  fin_cases x
  · exact Or.inl rfl
  · exact Or.inr rfl

private lemma isActive_true_iff {d g : ℕ} (c : Fin g → Fin d → Bit) (s : Fin d → Bit) (i : Fin g) :
    isActive c s i = true ↔ dotProduct s (c i) = 1 := by
  simp [isActive]

private lemma isActive_false_iff {d g : ℕ} (c : Fin g → Fin d → Bit) (s : Fin d → Bit) (i : Fin g) :
    isActive c s i = false ↔ dotProduct s (c i) = 0 := by
  unfold isActive
  rcases bit_eq_zero_or_one (dotProduct s (c i)) with h0 | h1
  · simp [h0]
  · simp [h1]

private lemma sum_subtype_eq_sum_filter {α β : Type*} [Fintype α] [AddCommMonoid β]
    (p : α → Prop) [DecidablePred p] (f : α → β) :
    (∑ i : {a : α // p a}, f i.1) = ∑ i ∈ Finset.univ.filter p, f i := by
  exact (Finset.sum_subtype (Finset.univ.filter p) (fun x => by simp) f).symm

/-- Exterior pair bracket matrix `M_s(x, y) = ∑_i (s · c_i) (u_{i,0}(x) u_{i,1}(y) + u_{i,1}(x) u_{i,0}(y))`. -/
def pairMatrix {d g n : ℕ} (c : Fin g → Fin d → Bit)
    (u0 u1 : Fin g → Fin n → Bit) (s : Fin d → Bit) : Matrix (Fin n) (Fin n) Bit :=
  Matrix.of fun x y =>
    ∑ i : Fin g, dotProduct s (c i) * (u0 i x * u1 i y + u1 i x * u0 i y)

/-- Subspace `K_s^0` of exterior vectors whose active-gate operand projections vanish. -/
def activeVanishingSubspace {d g n : ℕ} (c : Fin g → Fin d → Bit)
    (u0 u1 : Fin g → Fin n → Bit) (s : Fin d → Bit) : Submodule Bit (Fin n → Bit) where
  carrier := {k | ∀ i : Fin g, isActive c s i = true → dotProduct (u0 i) k = 0 ∧ dotProduct (u1 i) k = 0}
  add_mem' := by
    intro a b ha hb i hi
    obtain ⟨ha0, ha1⟩ := ha i hi
    obtain ⟨hb0, hb1⟩ := hb i hi
    simp [dotProduct_add, ha0, ha1, hb0, hb1]
  zero_mem' := by
    intro i _
    simp
  smul_mem' := by
    intro r a ha i hi
    obtain ⟨ha0, ha1⟩ := ha i hi
    simp [dotProduct_smul, ha0, ha1]

private def activeOperandMatrix {d g n : ℕ} (c : Fin g → Fin d → Bit)
    (u0 u1 : Fin g → Fin n → Bit) (s : Fin d → Bit) :
    Matrix ({i : Fin g // isActive c s i = true} × Fin 2) (Fin n) Bit :=
  Matrix.of fun p x =>
    if p.2 = 0 then u0 p.1.1 x else u1 p.1.1 x

private def activeSwapEquiv {T : Type} : (T × Fin 2) ≃ (T × Fin 2) where
  toFun p := (p.1, if p.2 = 0 then 1 else 0)
  invFun p := (p.1, if p.2 = 0 then 1 else 0)
  left_inv := by
    rintro ⟨i, b⟩
    fin_cases b <;> rfl
  right_inv := by
    rintro ⟨i, b⟩
    fin_cases b <;> rfl

private lemma activeSwapEquiv_self {T : Type} (p : T × Fin 2) :
    activeSwapEquiv (activeSwapEquiv p) = p :=
  activeSwapEquiv.left_inv p

private lemma activeSwapEquiv_symm {T : Type} (p : T × Fin 2) :
    activeSwapEquiv.symm p = activeSwapEquiv p :=
  rfl

private lemma ker_activeOperandMatrix {d g n : ℕ} (c : Fin g → Fin d → Bit)
    (u0 u1 : Fin g → Fin n → Bit) (s : Fin d → Bit) :
    LinearMap.ker (activeOperandMatrix c u0 u1 s).mulVecLin = activeVanishingSubspace c u0 u1 s := by
  ext k
  simp only [LinearMap.mem_ker, mulVecLin_apply]
  change (activeOperandMatrix c u0 u1 s *ᵥ k = 0) ↔
    ∀ i : Fin g, isActive c s i = true → dotProduct (u0 i) k = 0 ∧ dotProduct (u1 i) k = 0
  constructor
  · intro hk i hi
    have h0 := congrFun hk (⟨i, hi⟩, (0 : Fin 2))
    have h1 := congrFun hk (⟨i, hi⟩, (1 : Fin 2))
    simpa [activeOperandMatrix, mulVec] using And.intro h0 h1
  · intro hk
    ext ⟨⟨i, hi⟩, b⟩
    obtain ⟨h0, h1⟩ := hk i hi
    fin_cases b
    · simpa [activeOperandMatrix, mulVec] using h0
    · simpa [activeOperandMatrix, mulVec] using h1

private lemma pairMatrix_eq_active_prod {d g n : ℕ} (c : Fin g → Fin d → Bit)
    (u0 u1 : Fin g → Fin n → Bit) (s : Fin d → Bit) :
    let A := activeOperandMatrix c u0 u1 s
    let B := Aᵀ.submatrix id activeSwapEquiv
    pairMatrix c u0 u1 s = B * A := by
  intro A B
  ext x y
  have hrhs : (B * A) x y =
      ∑ i ∈ Finset.univ.filter (fun i : Fin g => isActive c s i = true),
        (u0 i x * u1 i y + u1 i x * u0 i y) := by
    simp only [B, A, Matrix.mul_apply, Fintype.sum_prod_type, Fin.sum_univ_two,
      submatrix_apply, transpose_apply, id_eq, activeSwapEquiv, Equiv.coe_fn_mk,
      activeOperandMatrix, of_apply]
    have h10 : ((1 : Fin 2) = 0) = False := by decide
    simp only [↓reduceIte, h10]
    rw [sum_subtype_eq_sum_filter (fun i : Fin g => isActive c s i = true)
      (fun i => u1 i x * u0 i y + u0 i x * u1 i y)]
    refine Finset.sum_congr rfl fun i _ => ?_
    ring
  rw [hrhs, pairMatrix, of_apply]
  symm
  calc ∑ i ∈ Finset.univ.filter (fun i : Fin g => isActive c s i = true),
          (u0 i x * u1 i y + u1 i x * u0 i y)
      = ∑ i ∈ Finset.univ.filter (fun i : Fin g => isActive c s i = true),
          dotProduct s (c i) * (u0 i x * u1 i y + u1 i x * u0 i y) := by
        refine Finset.sum_congr rfl fun i hi => ?_
        simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi
        rw [(isActive_true_iff c s i).mp hi, one_mul]
    _ = ∑ i : Fin g, dotProduct s (c i) * (u0 i x * u1 i y + u1 i x * u0 i y) := by
        apply Finset.sum_subset (Finset.subset_univ _)
        intro i _ hi
        simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi
        have hzero : dotProduct s (c i) = 0 := by
          cases hb : isActive c s i
          · exact (isActive_false_iff c s i).mp hb
          · exact (hi hb).elim
        simp [hzero]

theorem activeVanishing_le_ker_pairMatrix {d g n : ℕ} (c : Fin g → Fin d → Bit)
    (u0 u1 : Fin g → Fin n → Bit) (s : Fin d → Bit) :
    activeVanishingSubspace c u0 u1 s ≤ LinearMap.ker (pairMatrix c u0 u1 s).mulVecLin := by
  rw [← ker_activeOperandMatrix, pairMatrix_eq_active_prod]
  intro k hk
  simp only [LinearMap.mem_ker, mulVecLin_apply] at hk ⊢
  rw [← Matrix.mulVec_mulVec, hk, Matrix.mulVec_zero]

/-- General symplectic active-kernel dimension theorem (without assuming evenness in hypotheses):
    `2 * dim K_s^0 + 2 * w_s ≥ 2 * dim ker(M_s) + rank(M_s)`. -/
theorem activeVanishing_two_finrank_bound {d g n : ℕ} (c : Fin g → Fin d → Bit)
    (u0 u1 : Fin g → Fin n → Bit) (s : Fin d → Bit) :
    2 * Module.finrank Bit (activeVanishingSubspace c u0 u1 s) + 2 * activeCount c s ≥
      2 * Module.finrank Bit (LinearMap.ker (pairMatrix c u0 u1 s).mulVecLin) +
        (pairMatrix c u0 u1 s).rank := by
  let Act := {i : Fin g // isActive c s i = true}
  let A : Matrix (Act × Fin 2) (Fin n) Bit := activeOperandMatrix c u0 u1 s
  let B : Matrix (Fin n) (Act × Fin 2) Bit := Aᵀ.submatrix id activeSwapEquiv
  have hcard : Fintype.card (Act × Fin 2) = 2 * activeCount c s := by
    rw [Fintype.card_prod, Fintype.card_fin, Fintype.card_subtype]
    unfold activeCount
    omega
  have hBrank : B.rank = A.rank := by
    have heq : LinearMap.range B.mulVecLin = LinearMap.range Aᵀ.mulVecLin := by
      ext y
      simp only [LinearMap.mem_range, mulVecLin_apply]
      constructor
      · rintro ⟨v, rfl⟩
        refine ⟨v ∘ activeSwapEquiv.symm, ?_⟩
        ext x
        simp only [B, mulVec, dotProduct, submatrix_apply, id_eq]
        exact Fintype.sum_equiv activeSwapEquiv _ _ (fun p => by
          simp only [Function.comp_apply, activeSwapEquiv_self, activeSwapEquiv_symm])
      · rintro ⟨v, rfl⟩
        refine ⟨v ∘ activeSwapEquiv, ?_⟩
        ext x
        simp only [B, mulVec, dotProduct, submatrix_apply, id_eq]
        exact (Fintype.sum_equiv activeSwapEquiv _ _ (fun p => by
          simp only [Function.comp_apply, activeSwapEquiv_self])).symm
    calc B.rank = Module.finrank Bit (LinearMap.range B.mulVecLin) := rfl
      _ = Module.finrank Bit (LinearMap.range Aᵀ.mulVecLin) := by rw [heq]
      _ = Aᵀ.rank := rfl
      _ = A.rank := Matrix.rank_transpose A
  let W := LinearMap.range A.mulVecLin
  let f := B.mulVecLin.domRestrict W
  have hfrange : LinearMap.range f = LinearMap.range (pairMatrix c u0 u1 s).mulVecLin := by
    rw [pairMatrix_eq_active_prod]
    ext y
    simp only [f, W, LinearMap.mem_range, LinearMap.domRestrict_apply, mulVecLin_apply]
    constructor
    · rintro ⟨⟨_, ⟨x, rfl⟩⟩, rfl⟩
      exact ⟨x, (Matrix.mulVec_mulVec x B A).symm⟩
    · rintro ⟨x, rfl⟩
      exact ⟨⟨A *ᵥ x, x, rfl⟩, Matrix.mulVec_mulVec x B A⟩
  have hfker : Module.finrank Bit (LinearMap.ker f) ≤ Module.finrank Bit (LinearMap.ker B.mulVecLin) := by
    have hsub : (LinearMap.ker f).map W.subtype ≤ LinearMap.ker B.mulVecLin := by
      rintro _ ⟨w, hw, rfl⟩
      simpa [f] using hw
    calc Module.finrank Bit (LinearMap.ker f)
        = Module.finrank Bit ((LinearMap.ker f).map W.subtype) :=
          (Submodule.finrank_map_subtype_eq W (LinearMap.ker f)).symm
      _ ≤ Module.finrank Bit (LinearMap.ker B.mulVecLin) := Submodule.finrank_mono hsub
  have hrn_f := LinearMap.finrank_range_add_finrank_ker f
  have hrn_A := LinearMap.finrank_range_add_finrank_ker A.mulVecLin
  have hrn_B := LinearMap.finrank_range_add_finrank_ker B.mulVecLin
  have hrn_M := LinearMap.finrank_range_add_finrank_ker (pairMatrix c u0 u1 s).mulVecLin
  rw [hfrange] at hrn_f
  change (pairMatrix c u0 u1 s).rank + Module.finrank Bit (LinearMap.ker f) = A.rank at hrn_f
  rw [ker_activeOperandMatrix] at hrn_A
  change A.rank + Module.finrank Bit (activeVanishingSubspace c u0 u1 s) =
    Module.finrank Bit (Fin n → Bit) at hrn_A
  change B.rank + Module.finrank Bit (LinearMap.ker B.mulVecLin) =
    Module.finrank Bit ((Act × Fin 2) → Bit) at hrn_B
  change (pairMatrix c u0 u1 s).rank +
    Module.finrank Bit (LinearMap.ker (pairMatrix c u0 u1 s).mulVecLin) =
    Module.finrank Bit (Fin n → Bit) at hrn_M
  simp only [Module.finrank_pi, Fintype.card_fin, hcard] at hrn_A hrn_B hrn_M
  omega

/-- Exact dimension formula when `rank(M_s) = 2 * d_s`: `dim K_s^0 ≥ dim ker(M_s) + d_s - w_s`. -/
theorem activeVanishing_dim_ge {d g n : ℕ} (c : Fin g → Fin d → Bit)
    (u0 u1 : Fin g → Fin n → Bit) (s : Fin d → Bit) (ds : ℕ)
    (hrank : (pairMatrix c u0 u1 s).rank = 2 * ds) :
    Module.finrank Bit (activeVanishingSubspace c u0 u1 s) + activeCount c s ≥
      Module.finrank Bit (LinearMap.ker (pairMatrix c u0 u1 s).mulVecLin) + ds := by
  have h := activeVanishing_two_finrank_bound c u0 u1 s
  omega

/-- Same-gate Boolean cubic coefficient on gate `m`. -/
def sameGateCubic {g n : ℕ} (u0 u1 : Fin g → Fin n → Bit) (m : Fin g)
    (x y z : Fin n → Bit) : Bit :=
  let a0 := dotProduct (u0 m) x
  let a1 := dotProduct (u1 m) x
  let b0 := dotProduct (u0 m) y
  let b1 := dotProduct (u1 m) y
  let d0 := dotProduct (u0 m) z
  let d1 := dotProduct (u1 m) z
  (a0 + a1) * (b0 + b1) * (d0 + d1) + a0 * b0 * d0 + a1 * b1 * d1

/-- Single-gate symplectic pairing `ω_i(x, y)`. -/
def gateOmega {g n : ℕ} (u0 u1 : Fin g → Fin n → Bit) (i : Fin g)
    (x y : Fin n → Bit) : Bit :=
  dotProduct (u0 i) x * dotProduct (u1 i) y + dotProduct (u1 i) x * dotProduct (u0 i) y

/-- Formal-chart cross-gate linear substitution `λ_{i,m}(z)`. -/
def graphSubstLin {g n : ℕ} (u0 u1 : Fin g → Fin n → Bit)
    (gamma : Fin g → Fin g → Fin 2 → Bit) (i m : Fin g) (z : Fin n → Bit) : Bit :=
  gamma i m 1 * dotProduct (u0 m) z + gamma i m 0 * dotProduct (u1 m) z

/-- Recovered exterior third-bracket slope `T_s(x, y, z) = s · T(x, y, z)` from `g` formal gates. -/
def cubicSlope {d g n : ℕ} (c : Fin g → Fin d → Bit)
    (u0 u1 : Fin g → Fin n → Bit) (gamma : Fin g → Fin g → Fin 2 → Bit)
    (s : Fin d → Bit) (x y z : Fin n → Bit) : Bit :=
  ∑ m : Fin g, dotProduct s (c m) *
    (sameGateCubic u0 u1 m x y z +
      ∑ i : Fin g, if i = m then 0 else
        (gateOmega u0 u1 i x y * graphSubstLin u0 u1 gamma i m z +
         gateOmega u0 u1 i x z * graphSubstLin u0 u1 gamma i m y +
         gateOmega u0 u1 i y z * graphSubstLin u0 u1 gamma i m x))

/-- Cubic isotropy on `K_s^0`: `T_s` vanishes identically on `(K_s^0)^3`. -/
theorem cubicSlope_vanishes_on_activeVanishing {d g n : ℕ} (c : Fin g → Fin d → Bit)
    (u0 u1 : Fin g → Fin n → Bit) (gamma : Fin g → Fin g → Fin 2 → Bit)
    (s : Fin d → Bit) {k1 k2 k3 : Fin n → Bit}
    (h1 : k1 ∈ activeVanishingSubspace c u0 u1 s)
    (h2 : k2 ∈ activeVanishingSubspace c u0 u1 s)
    (h3 : k3 ∈ activeVanishingSubspace c u0 u1 s) :
    cubicSlope c u0 u1 gamma s k1 k2 k3 = 0 := by
  unfold cubicSlope
  apply Finset.sum_eq_zero
  intro m _
  cases hact : isActive c s m
  · have hz := (isActive_false_iff c s m).mp hact
    simp [hz]
  · obtain ⟨h10, h11⟩ := h1 m hact
    obtain ⟨h20, h21⟩ := h2 m hact
    obtain ⟨h30, h31⟩ := h3 m hact
    have hsg : sameGateCubic u0 u1 m k1 k2 k3 = 0 := by
      simp [sameGateCubic, h10, h11]
    have hsum : (∑ i : Fin g, if i = m then 0 else
        (gateOmega u0 u1 i k1 k2 * graphSubstLin u0 u1 gamma i m k3 +
         gateOmega u0 u1 i k1 k3 * graphSubstLin u0 u1 gamma i m k2 +
         gateOmega u0 u1 i k2 k3 * graphSubstLin u0 u1 gamma i m k1)) = 0 := by
      apply Finset.sum_eq_zero
      intro i _
      simp [graphSubstLin, h10, h11, h20, h21, h30, h31]
    simp [hsg, hsum]

/-- Tight-weight corollary (`w_s = d_s`): `K_s^0 = ker(M_s)` and `T_s|_{ker(M_s)^3} = 0`. -/
theorem cubicSlope_vanishes_on_ker_when_eq_half_rank {d g n : ℕ} (c : Fin g → Fin d → Bit)
    (u0 u1 : Fin g → Fin n → Bit) (gamma : Fin g → Fin g → Fin 2 → Bit)
    (s : Fin d → Bit) (ds : ℕ)
    (hrank : (pairMatrix c u0 u1 s).rank = 2 * ds)
    (htight : activeCount c s = ds) :
    ∀ k1 ∈ LinearMap.ker (pairMatrix c u0 u1 s).mulVecLin,
    ∀ k2 ∈ LinearMap.ker (pairMatrix c u0 u1 s).mulVecLin,
    ∀ k3 ∈ LinearMap.ker (pairMatrix c u0 u1 s).mulVecLin,
      cubicSlope c u0 u1 gamma s k1 k2 k3 = 0 := by
  have hle := activeVanishing_le_ker_pairMatrix c u0 u1 s
  have hdim := activeVanishing_dim_ge c u0 u1 s ds hrank
  have heq : activeVanishingSubspace c u0 u1 s = LinearMap.ker (pairMatrix c u0 u1 s).mulVecLin := by
    apply Submodule.eq_of_le_of_finrank_eq hle
    have hmono := Submodule.finrank_mono hle
    omega
  rw [← heq]
  intro k1 h1 k2 h2 k3 h3
  exact cubicSlope_vanishes_on_activeVanishing c u0 u1 gamma s h1 h2 h3

/-- Standard-basis contraction matrix `P_{s,k}(y, z) = T_s(k, e_y, e_z)`. -/
def cubicContractionMatrix {d g n : ℕ} (c : Fin g → Fin d → Bit)
    (u0 u1 : Fin g → Fin n → Bit) (gamma : Fin g → Fin g → Fin 2 → Bit)
    (s : Fin d → Bit) (k : Fin n → Bit) : Matrix (Fin n) (Fin n) Bit :=
  Matrix.of fun y z =>
    cubicSlope c u0 u1 gamma s k (Pi.single y 1) (Pi.single z 1)

/-- Pair-response bank `(V_k)_{r, y} = (M_{t_r} k)_y` for an arbitrary family of coefficient directions `dirs`. -/
def pairResponseBank {d g n r : ℕ} (c : Fin g → Fin d → Bit)
    (u0 u1 : Fin g → Fin n → Bit) (dirs : Fin r → Fin d → Bit)
    (k : Fin n → Bit) : Matrix (Fin r) (Fin n) Bit :=
  Matrix.of fun j y => ((pairMatrix c u0 u1 (dirs j)).mulVec k) y

private lemma dotProduct_single_one {n : ℕ} (v : Fin n → Bit) (y : Fin n) :
    dotProduct v (Pi.single y (1 : Bit)) = v y := by
  simp [dotProduct, Pi.single_apply]

/-- The General Active/Inactive Bordered Rank Theorem over `ZMod 2`:
    For every `k ∈ K_s^0`, the bordered matrix `[[P_{s,k}, V_kᵀ], [V_k, 0]]` is supplied purely by
    the `g - w_s` inactive gates and therefore has rank at most `2 * (g - w_s)`. -/
theorem inactive_bordered_rank_le {d g n r : ℕ} (c : Fin g → Fin d → Bit)
    (u0 u1 : Fin g → Fin n → Bit) (gamma : Fin g → Fin g → Fin 2 → Bit)
    (s : Fin d → Bit) (dirs : Fin r → Fin d → Bit)
    {k : Fin n → Bit} (hk : k ∈ activeVanishingSubspace c u0 u1 s) :
    let Psk := cubicContractionMatrix c u0 u1 gamma s k
    let Vk := pairResponseBank c u0 u1 dirs k
    (Matrix.fromBlocks Psk Vkᵀ Vk (0 : Matrix (Fin r) (Fin r) Bit)).rank ≤
      2 * (g - activeCount c s) := by
  intro Psk Vk
  let Inact := {i : Fin g // isActive c s i = false}
  have hcard : Fintype.card (Inact ⊕ Inact) = 2 * (g - activeCount c s) := by
    have hsum := activeCount_add_inactiveCount c s
    rw [Fintype.card_sum, Fintype.card_subtype]
    unfold inactiveCount at hsum
    omega
  let Q : Matrix Inact (Fin n) Bit := Matrix.of fun i y =>
    dotProduct (u0 i.1) k * u1 i.1 y + dotProduct (u1 i.1) k * u0 i.1 y
  let L : Matrix Inact (Fin n) Bit := Matrix.of fun i z =>
    ∑ m : Fin g, dotProduct s (c m) *
      (if i.1 = m then 0 else (gamma i.1 m 1 * u0 m z + gamma i.1 m 0 * u1 m z))
  let C : Matrix (Fin r) Inact Bit := Matrix.of fun j i => dotProduct (dirs j) (c i.1)
  have hVk : Vk = C * Q := by
    ext j y
    change (∑ x : Fin n, (∑ i : Fin g, dotProduct (dirs j) (c i) * (u0 i y * u1 i x + u1 i y * u0 i x)) * k x) =
      ∑ i : Inact, dotProduct (dirs j) (c i.1) * (dotProduct (u0 i.1) k * u1 i.1 y + dotProduct (u1 i.1) k * u0 i.1 y)
    simp_rw [Finset.sum_mul]
    rw [Finset.sum_comm]
    have hterm : ∀ i : Fin g,
        (∑ x : Fin n, dotProduct (dirs j) (c i) * (u0 i y * u1 i x + u1 i y * u0 i x) * k x) =
        dotProduct (dirs j) (c i) * (dotProduct (u0 i) k * u1 i y + dotProduct (u1 i) k * u0 i y) := by
      intro i
      simp only [dotProduct, mul_add, Finset.sum_mul, Finset.mul_sum, ← Finset.sum_add_distrib]
      refine Finset.sum_congr rfl fun x _ => ?_
      refine Finset.sum_congr rfl fun a _ => ?_
      ring
    simp_rw [hterm]
    dsimp only [Inact]
    rw [sum_subtype_eq_sum_filter (fun i : Fin g => isActive c s i = false)
      (fun i => dotProduct (dirs j) (c i) * (dotProduct (u0 i) k * u1 i y + dotProduct (u1 i) k * u0 i y))]
    symm
    apply Finset.sum_subset (Finset.subset_univ _)
    intro i _ hi
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi
    have hact : isActive c s i = true := by
      cases hb : isActive c s i
      · exact (hi hb).elim
      · rfl
    obtain ⟨hk0, hk1⟩ := hk i hact
    rw [hk0, hk1]
    ring
  have hPsk : Psk = Qᵀ * L + Lᵀ * Q := by
    ext y z
    simp only [Psk, cubicContractionMatrix, cubicSlope, of_apply, Matrix.add_apply,
      Matrix.mul_apply, transpose_apply, Q, L]
    have houter : ∀ m : Fin g, dotProduct s (c m) *
        (sameGateCubic u0 u1 m k (Pi.single y 1) (Pi.single z 1) +
          ∑ i : Fin g, if i = m then 0 else
            (gateOmega u0 u1 i k (Pi.single y 1) * graphSubstLin u0 u1 gamma i m (Pi.single z 1) +
             gateOmega u0 u1 i k (Pi.single z 1) * graphSubstLin u0 u1 gamma i m (Pi.single y 1) +
             gateOmega u0 u1 i (Pi.single y 1) (Pi.single z 1) * graphSubstLin u0 u1 gamma i m k)) =
        ∑ i : Inact, dotProduct s (c m) *
          ((dotProduct (u0 i.1) k * u1 i.1 y + dotProduct (u1 i.1) k * u0 i.1 y) *
            (if i.1 = m then 0 else (gamma i.1 m 1 * u0 m z + gamma i.1 m 0 * u1 m z)) +
           (if i.1 = m then 0 else (gamma i.1 m 1 * u0 m y + gamma i.1 m 0 * u1 m y)) *
            (dotProduct (u0 i.1) k * u1 i.1 z + dotProduct (u1 i.1) k * u0 i.1 z)) := by
      intro m
      cases hact : isActive c s m
      · have hz := (isActive_false_iff c s m).mp hact
        simp [hz]
      · obtain ⟨hm0, hm1⟩ := hk m hact
        have hsg : sameGateCubic u0 u1 m k (Pi.single y 1) (Pi.single z 1) = 0 := by
          simp [sameGateCubic, hm0, hm1]
        have hgk : ∀ i : Fin g, graphSubstLin u0 u1 gamma i m k = 0 := fun i => by
          simp [graphSubstLin, hm0, hm1]
        rw [hsg, zero_add]
        rw [Finset.mul_sum]
        dsimp only [Inact]
        rw [sum_subtype_eq_sum_filter (fun i : Fin g => isActive c s i = false)
          (fun i => dotProduct s (c m) *
            ((dotProduct (u0 i) k * u1 i y + dotProduct (u1 i) k * u0 i y) *
              (if i = m then 0 else (gamma i m 1 * u0 m z + gamma i m 0 * u1 m z)) +
             (if i = m then 0 else (gamma i m 1 * u0 m y + gamma i m 0 * u1 m y)) *
              (dotProduct (u0 i) k * u1 i z + dotProduct (u1 i) k * u0 i z)))]
        symm
        refine (Finset.sum_subset (Finset.subset_univ _) ?_).trans ?_
        · intro i _ hi
          simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hi
          have hi_act : isActive c s i = true := by
            cases hb : isActive c s i
            · exact (hi hb).elim
            · rfl
          obtain ⟨hi0, hi1⟩ := hk i hi_act
          simp [hi0, hi1]
        · refine Finset.sum_congr rfl fun i _ => ?_
          rw [hgk i, mul_zero, add_zero]
          simp only [gateOmega, graphSubstLin, dotProduct_single_one]
          split_ifs
          · ring
          · ring
    simp_rw [houter]
    rw [Finset.sum_comm]
    rw [← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [Finset.mul_sum, Finset.sum_mul, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun m _ => ?_
    ring
  let LeftFactor : Matrix (Fin n ⊕ Fin r) (Inact ⊕ Inact) Bit :=
    Matrix.fromBlocks Qᵀ Lᵀ (0 : Matrix (Fin r) Inact Bit) C
  let RightFactor : Matrix (Inact ⊕ Inact) (Fin n ⊕ Fin r) Bit :=
    Matrix.fromBlocks L Cᵀ Q (0 : Matrix Inact (Fin r) Bit)
  have hfac : Matrix.fromBlocks Psk Vkᵀ Vk (0 : Matrix (Fin r) (Fin r) Bit) =
      LeftFactor * RightFactor := by
    simp only [LeftFactor, RightFactor, Matrix.fromBlocks_multiply, hPsk, hVk,
      Matrix.transpose_mul]
    ext (x | x) (y | y) <;> simp
  rw [hfac]
  calc (LeftFactor * RightFactor).rank
      ≤ RightFactor.rank := Matrix.rank_mul_le_right LeftFactor RightFactor
    _ ≤ Fintype.card (Inact ⊕ Inact) := Matrix.rank_le_card_height RightFactor
    _ = 2 * (g - activeCount c s) := hcard

/-!
## Part 2: 5-Bit Label Multiplicity, Parity, and Walsh Integrality Theorems
-/

/-- 5-bit binary inner product `s · c` over `Fin 32` (`true` iff odd bitwise intersection). -/
def dot5 (s c : Fin 32) : Bool :=
  (((s.val &&& c.val) &&& 1) ^^^ (((s.val &&& c.val) >>> 1) &&& 1) ^^^
   (((s.val &&& c.val) >>> 2) &&& 1) ^^^ (((s.val &&& c.val) >>> 3) &&& 1) ^^^
   (((s.val &&& c.val) >>> 4) &&& 1)) == 1

/-- XOR addition of two 5-bit labels in `Fin 32`. -/
def xor5 (a b : Fin 32) : Fin 32 :=
  ⟨(a.val ^^^ b.val) % 32, Nat.mod_lt _ (by decide)⟩

private instance : Std.Commutative xor5 where
  comm := by
    have h : ∀ a b : Fin 32, xor5 a b = xor5 b a := by decide
    exact h

private instance : Std.Associative xor5 where
  assoc := by
    have h : ∀ a b c : Fin 32, xor5 (xor5 a b) c = xor5 a (xor5 b c) := by decide
    exact h

/-- Active weight `w_s = #{i : Fin m | s · labels(i) = 1}`. -/
def activeWeight5 {m : ℕ} (labels : Fin m → Fin 32) (s : Fin 32) : ℕ :=
  (Finset.univ.filter (fun i : Fin m => dot5 s (labels i) = true)).card

/-- Label multiplicity `n_c = #{i : Fin m | labels(i) = c}`. -/
def labelMultiplicity5 {m : ℕ} (labels : Fin m → Fin 32) (c : Fin 32) : ℕ :=
  (Finset.univ.filter (fun i : Fin m => labels i = c)).card

/-- XOR sum `t = ⨁_{i} labels(i)` of all `m` 5-bit labels. -/
def totalLabelXor {m : ℕ} (labels : Fin m → Fin 32) : Fin 32 :=
  Finset.univ.fold xor5 ⟨0, by decide⟩ labels

private lemma single_label_sum_le_16 :
    ∀ c : Fin 32, (∑ s ∈ (Finset.univ.filter (fun s : Fin 32 => s.val ≠ 0)),
      if dot5 s c = true then (1 : ℕ) else 0) ≤ 16 := by
  decide

private lemma single_nonzero_label_sum_eq_16 :
    ∀ c : Fin 32, c.val ≠ 0 →
      (∑ s ∈ (Finset.univ.filter (fun s : Fin 32 => s.val ≠ 0)),
        if dot5 s c = true then (1 : ℕ) else 0) = 16 := by
  decide

/-- Budget theorem: for any 28 labels in `F_2^5`, `∑_{s ≠ 0} w_s ≤ 28 * 16 = 448`
    (with equality `= 448` whenever all 28 labels are nonzero). -/
theorem sum_activeWeight5_le_448 (labels : Fin 28 → Fin 32) :
    (∑ s ∈ (Finset.univ.filter (fun s : Fin 32 => s.val ≠ 0)), activeWeight5 labels s) ≤ 448 := by
  have hrewrite : ∀ s : Fin 32, activeWeight5 labels s =
      ∑ i : Fin 28, (if dot5 s (labels i) = true then 1 else 0) := by
    intro s
    rw [activeWeight5, Finset.card_filter]
  simp_rw [hrewrite]
  rw [Finset.sum_comm]
  calc (∑ i : Fin 28, ∑ s ∈ Finset.univ.filter (fun s : Fin 32 => s.val ≠ 0),
          if dot5 s (labels i) = true then 1 else 0)
      ≤ ∑ _i : Fin 28, 16 := Finset.sum_le_sum (fun i _ => single_label_sum_le_16 (labels i))
    _ = 448 := by simp

theorem sum_activeWeight5_eq_448 (labels : Fin 28 → Fin 32)
    (hernz : ∀ i : Fin 28, (labels i).val ≠ 0) :
    (∑ s ∈ (Finset.univ.filter (fun s : Fin 32 => s.val ≠ 0)), activeWeight5 labels s) = 448 := by
  have hrewrite : ∀ s : Fin 32, activeWeight5 labels s =
      ∑ i : Fin 28, (if dot5 s (labels i) = true then 1 else 0) := by
    intro s
    rw [activeWeight5, Finset.card_filter]
  simp_rw [hrewrite]
  rw [Finset.sum_comm]
  calc (∑ i : Fin 28, ∑ s ∈ Finset.univ.filter (fun s : Fin 32 => s.val ≠ 0),
          if dot5 s (labels i) = true then 1 else 0)
      = ∑ _i : Fin 28, 16 := Finset.sum_congr rfl (fun i _ => single_nonzero_label_sum_eq_16 (labels i) (hernz i))
    _ = 448 := by simp

private lemma dot5_xor5 : ∀ s a b : Fin 32,
    dot5 s (xor5 a b) = xor (dot5 s a) (dot5 s b) := by
  decide

private lemma dot5_zero : ∀ s : Fin 32, dot5 s 0 = false := by
  decide

/-- Linear parity law: `w_s mod 2 = s · (⨁_i c_i)` for every `s ∈ F_2^5`. -/
theorem activeWeight5_mod_two {m : ℕ} (labels : Fin m → Fin 32) (s : Fin 32) :
    activeWeight5 labels s % 2 = (if dot5 s (totalLabelXor labels) then 1 else 0) := by
  have hrewrite : activeWeight5 labels s =
      ∑ i ∈ (Finset.univ : Finset (Fin m)), (if dot5 s (labels i) = true then 1 else 0) := by
    rw [activeWeight5, Finset.card_filter]
  rw [hrewrite]
  unfold totalLabelXor
  induction (Finset.univ : Finset (Fin m)) using Finset.cons_induction with
  | empty =>
    simp [dot5_zero]
  | cons a t ha ih =>
    rw [Finset.sum_cons, Finset.fold_cons, dot5_xor5]
    rw [Nat.add_mod, ih]
    cases dot5 s (labels a) <;> cases dot5 s (Finset.fold xor5 ⟨0, by decide⟩ labels t) <;> decide

private lemma single_walsh_identity :
    ∀ (c ci : Fin 32), c.val ≠ 0 →
      (∑ s : Fin 32, (if dot5 s c then (-1 : ℤ) else 1) *
        (if dot5 s ci then (1 : ℤ) else 0)) =
      (if ci = c then (-16 : ℤ) else 0) := by
  decide

/-- Exact 5-bit Walsh Integrality & Multiplicity Theorem:
    For any `m` labels in `F_2^5` and every nonzero `c ∈ F_2^5`,
    `∑_{s ∈ F_2^5} (-1)^{s · c} w_s = -16 * #{i | c_i = c}` (hence `≤ 0` and divisible by `16`). -/
theorem walsh_activeWeight5_eq {m : ℕ} (labels : Fin m → Fin 32) (c : Fin 32) (hc : c.val ≠ 0) :
    (∑ s : Fin 32, (if dot5 s c then (-1 : ℤ) else 1) * (activeWeight5 labels s : ℤ)) =
      -16 * (labelMultiplicity5 labels c : ℤ) := by
  have hrewrite : ∀ s : Fin 32, (activeWeight5 labels s : ℤ) =
      ∑ i : Fin m, (if dot5 s (labels i) = true then (1 : ℤ) else 0) := by
    intro s
    rw [activeWeight5, Finset.card_filter]
    push_cast
    rfl
  simp_rw [hrewrite, Finset.mul_sum]
  rw [Finset.sum_comm]
  calc (∑ i : Fin m, ∑ s : Fin 32,
          (if dot5 s c = true then (-1 : ℤ) else 1) *
            (if dot5 s (labels i) = true then (1 : ℤ) else 0))
      = ∑ i : Fin m, (if labels i = c then (-16 : ℤ) else 0) :=
        Finset.sum_congr rfl (fun i _ => single_walsh_identity c (labels i) hc)
    _ = -16 * (labelMultiplicity5 labels c : ℤ) := by
        rw [labelMultiplicity5, Finset.card_filter]
        push_cast
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun i _ => ?_
        split_ifs <;> ring

theorem walsh_activeWeight5_nonpos_and_dvd16 {m : ℕ} (labels : Fin m → Fin 32)
    (c : Fin 32) (hc : c.val ≠ 0) :
    (∑ s : Fin 32, (if dot5 s c then (-1 : ℤ) else 1) * (activeWeight5 labels s : ℤ)) ≤ 0 ∧
    (16 : ℤ) ∣ (∑ s : Fin 32, (if dot5 s c then (-1 : ℤ) else 1) * (activeWeight5 labels s : ℤ)) := by
  rw [walsh_activeWeight5_eq labels c hc]
  refine ⟨?_, ⟨-(labelMultiplicity5 labels c : ℤ), by ring⟩⟩
  have hnn : (0 : ℤ) ≤ (labelMultiplicity5 labels c : ℤ) := Nat.cast_nonneg _
  omega

#print axioms activeCount_add_inactiveCount
#print axioms activeVanishing_le_ker_pairMatrix
#print axioms activeVanishing_two_finrank_bound
#print axioms activeVanishing_dim_ge
#print axioms cubicSlope_vanishes_on_activeVanishing
#print axioms cubicSlope_vanishes_on_ker_when_eq_half_rank
#print axioms inactive_bordered_rank_le
#print axioms sum_activeWeight5_le_448
#print axioms sum_activeWeight5_eq_448
#print axioms activeWeight5_mod_two
#print axioms walsh_activeWeight5_eq
#print axioms walsh_activeWeight5_nonpos_and_dvd16

end Orbit9222Walsh
