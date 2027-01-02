import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.SimpleModule.IsAlgClosed
import Mathlib.RepresentationTheory.Maschke
import Mathlib.RepresentationTheory.FinGroupCharZero
import Mathlib.Data.Matrix.Mul
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Matrix.ConjTranspose
import Mathlib.LinearAlgebra.Trace
import Mathlib.GroupTheory.ClassEquation
import Mathlib.Data.ZMod.Basic
import Mathlib.Analysis.Real.Sqrt

/-!
# Character-Weighted Projector Identity Under Twisted Finite-Group Gauging

Complete formal proof in Lean 4.36.0 for arbitrary finite groups `G` and arbitrary
chain lengths `L = m + 1 ≥ 1`.

* **Part A**: Wedderburn–Artin decomposition of `ℂ[G]`, Weyl's unitarian conjugation law
  `χᵢ(g⁻¹) = star (χᵢ(g))`, Schur's first orthogonality relation, and Schur's second
  orthogonality relation `∑ i, χᵢ(g) * star (χᵢ(h)) = if IsConj g h then |C_G(g)| else 0`.
* **Part B**: Complete microscopic lattice gauging theorem on the regular `G`-spin chain
  `ℂ[G]^{⊗ (m+1)}`: intertwining `D^(g) H^g = H̃ D^(g)`, original-side projector
  `(D^(g))ᴴ D^(g) = ∑_{k ∈ C_G(g)} O_k`, exact dual-side character-weighted projector
  identities under both forward (`star (χᵢ(g))`) and backward (`χᵢ(g)`) Wilson-loop
  orientations, exact iff obstruction `IsConj g g⁻¹` for the unconjugated forward formula,
  conjugacy covariance, and completeness sum `∑_{g ∈ G} D^(g) (D^(g))ᴴ = |G| • I`.
* **Part C**: General minimal-coupling Gauss-law gauging theorem for arbitrary on-site
  unitary representations of the local gauge group `G^{m+1}` on any finite-dimensional
  matter Hilbert space.
* **Part D**: Axiomatic equivalence theorem (`D Dᴴ = |C_G(g)| P₁ ↔ tr(P₀) = tr(P₁)`)
  and concrete counterexample witnesses for `G = ℤ₃` and `G = ℤ₄` under forward orientation.
-/

noncomputable section

open scoped Matrix BigOperators

namespace TwistedGauging

/-! ## Part A: Wedderburn–Artin Decomposition and Schur Orthogonality -/

/-- A complete Wedderburn–Artin matrix decomposition of the complex group algebra `ℂ[G]`. -/
structure WedderburnSystem (G : Type*) [Group G] [Fintype G] where
  r : ℕ
  d : Fin r → ℕ
  hd : ∀ i, NeZero (d i)
  equiv : MonoidAlgebra ℂ G ≃ₐ[ℂ] (i : Fin r) → Matrix (Fin (d i)) (Fin (d i)) ℂ

/-- Every finite group admits a Wedderburn–Artin decomposition of `ℂ[G]` into matrix algebras. -/
theorem exists_wedderburnSystem (G : Type*) [Group G] [Fintype G] :
    Nonempty (WedderburnSystem G) := by
  classical
  have : NeZero (Nat.card G : ℂ) := by
    rw [Nat.card_eq_fintype_card]
    exact ⟨Nat.cast_ne_zero.mpr Fintype.card_ne_zero⟩
  have : FiniteDimensional ℂ (MonoidAlgebra ℂ G) :=
    Module.Finite.of_basis (MonoidAlgebra.basis G ℂ)
  obtain ⟨r, d, hd, ⟨e⟩⟩ :=
    IsSemisimpleRing.exists_algEquiv_pi_matrix_of_isAlgClosed ℂ (MonoidAlgebra ℂ G)
  exact ⟨⟨r, d, hd, e⟩⟩

/-- Centralizer finset of `g` in `G`. -/
def centralizerFinset {G : Type*} [Group G] [Fintype G] [DecidableEq G] (g : G) : Finset G :=
  Finset.univ.filter fun k => k * g = g * k

lemma mem_centralizerFinset {G : Type*} [Group G] [Fintype G] [DecidableEq G] {g k : G} :
    k ∈ centralizerFinset g ↔ k * g = g * k := by
  simp [centralizerFinset]

lemma centralizerFinset_card_pos {G : Type*} [Group G] [Fintype G] [DecidableEq G] (g : G) :
    0 < (centralizerFinset g).card :=
  Finset.card_pos.mpr ⟨1, mem_centralizerFinset.mpr (by simp)⟩

/-- Cardinality of `{x : G | x * g * x⁻¹ = h}` equals `|C_G(g)|` if `IsConj g h`, else `0`. -/
lemma card_conj_fiber {G : Type*} [Group G] [Fintype G] [DecidableEq G] (g h : G) :
    ((Finset.univ.filter fun x : G => x * g * x⁻¹ = h).card : ℂ) =
      if IsConj g h then ((centralizerFinset g).card : ℂ) else 0 := by
  classical
  by_cases hconj : IsConj g h
  · simp only [hconj, ite_true]
    obtain ⟨u, hu⟩ := isConj_iff.mp hconj
    have hcard : (Finset.univ.filter fun x : G => x * g * x⁻¹ = h).card =
        (centralizerFinset g).card := by
      refine Finset.card_bij (fun x _ => u⁻¹ * x) ?_ ?_ ?_
      · intro x hx
        simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx
        rw [mem_centralizerFinset]
        have h1 : u⁻¹ * x * g * (u⁻¹ * x)⁻¹ = g := by
          calc u⁻¹ * x * g * (u⁻¹ * x)⁻¹ = u⁻¹ * (x * g * x⁻¹) * u := by group
            _ = u⁻¹ * (u * g * u⁻¹) * u := by rw [hx, hu]
            _ = g := by group
        calc u⁻¹ * x * g = (u⁻¹ * x * g * (u⁻¹ * x)⁻¹) * (u⁻¹ * x) := by group
          _ = g * (u⁻¹ * x) := by rw [h1]
      · intro x₁ _ x₂ _ heq
        exact mul_left_cancel heq
      · intro k hk
        rw [mem_centralizerFinset] at hk
        refine ⟨u * k, ?_, by group⟩
        simp only [Finset.mem_filter, Finset.mem_univ, true_and]
        calc u * k * g * (u * k)⁻¹ = u * (k * g * k⁻¹) * u⁻¹ := by group
          _ = u * (g * k * k⁻¹) * u⁻¹ := by rw [hk]
          _ = u * g * u⁻¹ := by group
          _ = h := hu
    exact_mod_cast hcard
  · simp only [hconj, ite_false]
    have hempty : (Finset.univ.filter fun x : G => x * g * x⁻¹ = h) = ∅ := by
      rw [Finset.filter_eq_empty_iff]
      intro x _ hx
      exact hconj (isConj_iff.mpr ⟨x, hx⟩)
    simp [hempty]

namespace WedderburnSystem

variable {G : Type*} [Group G] [Fintype G] (W : WedderburnSystem G)

/-- The `i`-th irreducible matrix representation of `G` extracted from `W`. -/
def irrepMat (i : Fin W.r) (g : G) : Matrix (Fin (W.d i)) (Fin (W.d i)) ℂ :=
  W.equiv (MonoidAlgebra.single g 1) i

/-- The character of the `i`-th irreducible representation of `G`. -/
def irrepChar (i : Fin W.r) (g : G) : ℂ :=
  (W.irrepMat i g).trace

lemma irrepMat_one (i : Fin W.r) : W.irrepMat i 1 = 1 := by
  simp only [irrepMat, ← MonoidAlgebra.one_def, map_one, Pi.one_apply]

lemma irrepMat_mul (i : Fin W.r) (g h : G) :
    W.irrepMat i (g * h) = W.irrepMat i g * W.irrepMat i h := by
  have hmul : MonoidAlgebra.single (g * h) (1 : ℂ) =
      MonoidAlgebra.single g 1 * MonoidAlgebra.single h 1 := by
    simp [MonoidAlgebra.single_mul_single]
  simp only [irrepMat, hmul, map_mul, Pi.mul_apply]

lemma irrepMat_inv_mul (i : Fin W.r) (g : G) :
    W.irrepMat i g⁻¹ * W.irrepMat i g = 1 := by
  rw [← irrepMat_mul, inv_mul_cancel, irrepMat_one]

lemma irrepMat_mul_inv (i : Fin W.r) (g : G) :
    W.irrepMat i g * W.irrepMat i g⁻¹ = 1 := by
  rw [← irrepMat_mul, mul_inv_cancel, irrepMat_one]

lemma irrepChar_one (i : Fin W.r) : W.irrepChar i 1 = (W.d i : ℂ) := by
  simp [irrepChar, irrepMat_one, Matrix.trace_one]

lemma irrepChar_conj (i : Fin W.r) (x g : G) :
    W.irrepChar i (x * g * x⁻¹) = W.irrepChar i g := by
  simp only [irrepChar, irrepMat_mul]
  rw [Matrix.trace_mul_cycle, irrepMat_inv_mul, Matrix.one_mul]

/-- Weyl's unitarian trick gives `χᵢ(g⁻¹) = star (χᵢ(g))` over `ℂ`. -/
theorem irrepChar_inv_eq_star (i : Fin W.r) (g : G) :
    W.irrepChar i g⁻¹ = star (W.irrepChar i g) := by
  let m := W.d i
  let ρ : G → Matrix (Fin m) (Fin m) ℂ := W.irrepMat i
  let P : Matrix (Fin m) (Fin m) ℂ := ∑ x : G, (ρ x)ᴴ * ρ x
  have hP_inj : Function.Injective P.mulVecLin := by
    rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff]
    intro v hv
    have hv0 : P.mulVec v = 0 := hv
    have hdot0 : star v ⬝ᵥ P.mulVec v = 0 := by rw [hv0, dotProduct_zero]
    have hdot_expand : star v ⬝ᵥ P.mulVec v =
        ∑ x : G, ∑ a : Fin m, star ((ρ x).mulVec v a) * ((ρ x).mulVec v a) := by
      simp only [P, Matrix.sum_mulVec, dotProduct_sum]
      refine Finset.sum_congr rfl fun x _ => ?_
      rw [← Matrix.mulVec_mulVec, Matrix.dotProduct_mulVec, Matrix.vecMul_conjTranspose]
      simp [dotProduct, star_star]
    have hre0 : ∑ x : G, ∑ a : Fin m,
        (((ρ x).mulVec v a).re ^ 2 + ((ρ x).mulVec v a).im ^ 2) = 0 := by
      have h := congrArg Complex.re (hdot_expand.symm.trans hdot0)
      simpa [Complex.mul_re, Complex.star_def, sq] using h
    have hterm_nonneg : ∀ x : G,
        0 ≤ ∑ a : Fin m, (((ρ x).mulVec v a).re ^ 2 + ((ρ x).mulVec v a).im ^ 2) := fun x =>
      Finset.sum_nonneg fun a _ => by positivity
    have h1_zero : ∑ a : Fin m, (((ρ 1).mulVec v a).re ^ 2 + ((ρ 1).mulVec v a).im ^ 2) = 0 :=
      (Finset.sum_eq_zero_iff_of_nonneg (fun x _ => hterm_nonneg x)).mp hre0 1 (Finset.mem_univ 1)
    have hρ1 : ρ 1 = 1 := W.irrepMat_one i
    rw [hρ1, Matrix.one_mulVec] at h1_zero
    funext a
    have ha : (v a).re ^ 2 + (v a).im ^ 2 = 0 :=
      (Finset.sum_eq_zero_iff_of_nonneg (fun b _ => by positivity)).mp h1_zero a (Finset.mem_univ a)
    have hre : (v a).re = 0 := by nlinarith
    have him : (v a).im = 0 := by nlinarith
    exact Complex.ext hre him
  let eP : (Fin m → ℂ) ≃ₗ[ℂ] (Fin m → ℂ) := LinearEquiv.ofInjectiveEndo P.mulVecLin hP_inj
  let Pinv : Matrix (Fin m) (Fin m) ℂ := LinearMap.toMatrix' (eP.symm.toLinearMap)
  have hP_mul_Pinv : P * Pinv = 1 := by
    apply Matrix.toLin'.injective
    rw [Matrix.toLin'_mul, Matrix.toLin'_one]
    apply LinearMap.ext
    intro v
    simp only [LinearMap.comp_apply, LinearMap.id_apply, Pinv, Matrix.toLin'_toMatrix',
      Matrix.toLin'_apply]
    exact eP.apply_symm_apply v
  have hPinv_mul_P : Pinv * P = 1 := by
    apply Matrix.toLin'.injective
    rw [Matrix.toLin'_mul, Matrix.toLin'_one]
    apply LinearMap.ext
    intro v
    simp only [LinearMap.comp_apply, LinearMap.id_apply, Pinv, Matrix.toLin'_toMatrix',
      Matrix.toLin'_apply]
    exact eP.symm_apply_apply v
  have hP_inv : (ρ g)ᴴ * P * ρ g = P := by
    simp only [P, Matrix.mul_sum, Matrix.sum_mul]
    have hterm : ∀ x : G, (ρ g)ᴴ * ((ρ x)ᴴ * ρ x) * ρ g = (ρ (x * g))ᴴ * ρ (x * g) := by
      intro x
      dsimp only [ρ]
      rw [W.irrepMat_mul i x g, Matrix.conjTranspose_mul]
      simp only [Matrix.mul_assoc]
    simp_rw [hterm]
    exact Fintype.sum_equiv (Equiv.mulRight g) _ _ (fun _ => rfl)
  have hconj : ρ g⁻¹ = Pinv * (ρ g)ᴴ * P := by
    have h1 : (ρ g)ᴴ * P = P * ρ g⁻¹ := by
      calc (ρ g)ᴴ * P = ((ρ g)ᴴ * P * ρ g) * ρ g⁻¹ := by
            rw [Matrix.mul_assoc, Matrix.mul_assoc, W.irrepMat_mul_inv i g, Matrix.mul_one]
        _ = P * ρ g⁻¹ := by rw [hP_inv]
    calc ρ g⁻¹ = 1 * ρ g⁻¹ := (Matrix.one_mul _).symm
      _ = (Pinv * P) * ρ g⁻¹ := by rw [hPinv_mul_P]
      _ = Pinv * (P * ρ g⁻¹) := by rw [Matrix.mul_assoc]
      _ = Pinv * ((ρ g)ᴴ * P) := by rw [← h1]
      _ = Pinv * (ρ g)ᴴ * P := by rw [Matrix.mul_assoc]
  change (ρ g⁻¹).trace = star (ρ g).trace
  rw [hconj, Matrix.trace_mul_cycle, hP_mul_Pinv, Matrix.one_mul, Matrix.trace_conjTranspose]

/-- Any matrix over `ℂ` commuting with all matrices is a scalar multiple of the identity. -/
private lemma matrix_eq_smul_one_of_comm {m : ℕ} [NeZero m] (M : Matrix (Fin m) (Fin m) ℂ)
    (hcomm : ∀ A : Matrix (Fin m) (Fin m) ℂ, A * M = M * A) :
    ∃ c : ℂ, M = c • (1 : Matrix (Fin m) (Fin m) ℂ) := by
  let i0 : Fin m := ⟨0, NeZero.pos m⟩
  refine ⟨M i0 i0, ?_⟩
  ext p q
  by_cases hpq : p = q
  · subst hpq
    have h := congrFun (congrFun (hcomm (Matrix.single p i0 (1 : ℂ))) p) i0
    simp [Matrix.mul_apply, Matrix.single] at h
    simpa [Matrix.one_apply] using h.symm
  · have h := congrFun (congrFun (hcomm (Matrix.single p p (1 : ℂ))) p) q
    simp [Matrix.mul_apply, Matrix.single, hpq] at h
    simpa [Matrix.one_apply, hpq] using h

private lemma coeff_mul_fintype [DecidableEq G] (a b : MonoidAlgebra ℂ G) (h : G) :
    (a * b).coeff h = ∑ x : G, a.coeff x * b.coeff (x⁻¹ * h) := by
  rw [MonoidAlgebra.coeff_mul]
  rw [Finsupp.sum_fintype _ _ (fun _ => by simp)]
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [Finsupp.sum_fintype _ _ (fun _ => by simp)]
  have ht : ∀ y : G, (if x * y = h then a.coeff x * b.coeff y else 0) =
      if y = x⁻¹ * h then a.coeff x * b.coeff (x⁻¹ * h) else 0 := by
    intro y
    by_cases hy : y = x⁻¹ * h
    · subst hy; simp
    · have hne : x * y ≠ h := fun heq => hy (by
        calc y = x⁻¹ * (x * y) := by group
          _ = x⁻¹ * h := by rw [heq])
      simp [hy, hne]
  simp_rw [ht]
  simp

private lemma coeff_mul_single_one [DecidableEq G] (a : MonoidAlgebra ℂ G) (g h : G) :
    (a * MonoidAlgebra.single g (1 : ℂ)).coeff h = a.coeff (h * g⁻¹) := by
  rw [coeff_mul_fintype]
  have ht : ∀ x : G,
      a.coeff x * (MonoidAlgebra.single g (1 : ℂ)).coeff (x⁻¹ * h) =
      if x = h * g⁻¹ then a.coeff (h * g⁻¹) else 0 := by
    intro x
    rw [MonoidAlgebra.coeff_single, Finsupp.single_apply]
    by_cases hx : x = h * g⁻¹
    · subst hx
      simp
    · have hne : g ≠ x⁻¹ * h := fun heq => hx (by
        calc x = h * (x⁻¹ * h)⁻¹ := by group
          _ = h * g⁻¹ := by rw [← heq])
      simp [hx, hne]
  simp_rw [ht]
  simp

/-- Trace of left multiplication on `ℂ[G]` in the group basis equals `|G| * a.coeff 1`. -/
private lemma trace_mulLeft_monoidAlgebra [DecidableEq G] (a : MonoidAlgebra ℂ G) :
    LinearMap.trace ℂ (MonoidAlgebra ℂ G) (LinearMap.mulLeft ℂ a) =
      (Fintype.card G : ℂ) * a.coeff 1 := by
  let b := MonoidAlgebra.basis G ℂ
  rw [LinearMap.trace_eq_matrix_trace ℂ b (LinearMap.mulLeft ℂ a), Matrix.trace]
  have hdiag : ∀ h : G,
      LinearMap.toMatrix b b (LinearMap.mulLeft ℂ a) h h = a.coeff 1 := by
    intro h
    rw [LinearMap.toMatrix_apply]
    change (a * MonoidAlgebra.single h (1 : ℂ)).coeff h = a.coeff 1
    rw [coeff_mul_single_one, mul_inv_cancel]
  simp [Matrix.diag, hdiag]

/-- Trace of left multiplication on `∏ i, M_{d_i}(ℂ)` equals `∑ i, d_i * tr(M i)`. -/
private lemma trace_mulLeft_pi_matrix (M : (i : Fin W.r) → Matrix (Fin (W.d i)) (Fin (W.d i)) ℂ) :
    LinearMap.trace ℂ ((i : Fin W.r) → Matrix (Fin (W.d i)) (Fin (W.d i)) ℂ)
      (LinearMap.mulLeft ℂ M) = ∑ i : Fin W.r, (W.d i : ℂ) * (M i).trace := by
  let Idx := Σ i : Fin W.r, Fin (W.d i) × Fin (W.d i)
  let eIdx : ((i : Fin W.r) → Matrix (Fin (W.d i)) (Fin (W.d i)) ℂ) ≃ₗ[ℂ] (Idx → ℂ) :=
    { toFun := fun f ⟨i, p, q⟩ => f i p q
      invFun := fun g i p q => g ⟨i, p, q⟩
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  let b : Module.Basis Idx ℂ ((i : Fin W.r) → Matrix (Fin (W.d i)) (Fin (W.d i)) ℂ) :=
    (Pi.basisFun ℂ Idx).map eIdx.symm
  rw [LinearMap.trace_eq_matrix_trace ℂ b (LinearMap.mulLeft ℂ M), Matrix.trace]
  have hdiag : ∀ k : Idx,
      LinearMap.toMatrix b b (LinearMap.mulLeft ℂ M) k k = M k.1 k.2.1 k.2.1 := by
    intro ⟨i, p, q⟩
    rw [LinearMap.toMatrix_apply]
    simp only [b, Module.Basis.map_apply, Module.Basis.map_repr, LinearEquiv.symm_symm,
      LinearEquiv.trans_apply, Pi.basisFun_repr, Pi.basisFun_apply, LinearMap.mulLeft_apply]
    change (M i * eIdx.symm (Pi.single (M := fun _ : Idx => ℂ) ⟨i, (p, q)⟩ 1) i) p q = M i p p
    rw [Matrix.mul_apply]
    have hterm : ∀ t : Fin (W.d i),
        M i p t * eIdx.symm (Pi.single (M := fun _ : Idx => ℂ) ⟨i, (p, q)⟩ 1) i t q =
        if t = p then M i p p else 0 := by
      intro t
      change M i p t * Pi.single (M := fun _ : Idx => ℂ) ⟨i, (p, q)⟩ (1 : ℂ) ⟨i, (t, q)⟩ = _
      rw [Pi.single_apply]
      by_cases ht : t = p
      · subst ht; simp
      · have hne : (⟨i, (t, q)⟩ : Idx) ≠ ⟨i, (p, q)⟩ := by
          intro h; exact ht (by simpa using h)
        simp [ht, hne]
    simp_rw [hterm]
    simp
  simp only [Matrix.diag, hdiag]
  rw [Fintype.sum_sigma]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Fintype.sum_prod_type, Matrix.trace]
  simp [Matrix.diag, Finset.sum_const, nsmul_eq_mul, mul_comm, Finset.mul_sum]

/-- Master trace identity for the regular representation under Wedderburn–Artin. -/
theorem master_trace_identity [DecidableEq G] (a : MonoidAlgebra ℂ G) :
    (Fintype.card G : ℂ) * a.coeff 1 = ∑ i : Fin W.r, (W.d i : ℂ) * (W.equiv a i).trace := by
  have hconj : LinearMap.mulLeft ℂ (W.equiv a) =
      W.equiv.toLinearEquiv.conj (LinearMap.mulLeft ℂ a) := by
    ext M
    simp [LinearEquiv.conj_apply]
  have htr : LinearMap.trace ℂ (MonoidAlgebra ℂ G) (LinearMap.mulLeft ℂ a) =
      LinearMap.trace ℂ _ (LinearMap.mulLeft ℂ (W.equiv a)) := by
    rw [hconj, LinearMap.trace_conj']
  rw [trace_mulLeft_monoidAlgebra, trace_mulLeft_pi_matrix] at htr
  exact htr

/-- Sum of squares of irreducible dimensions equals `|G|`. -/
theorem sum_dim_sq [DecidableEq G] :
    ∑ i : Fin W.r, (W.d i : ℂ) ^ 2 = (Fintype.card G : ℂ) := by
  have h := W.master_trace_identity (1 : MonoidAlgebra ℂ G)
  have h1 : (1 : MonoidAlgebra ℂ G).coeff 1 = 1 := by
    simp [MonoidAlgebra.one_def, MonoidAlgebra.coeff_single]
  rw [h1, mul_one] at h
  rw [h]
  refine Finset.sum_congr rfl fun i _ => ?_
  simp [Matrix.trace_one, sq]

/-- **Schur's Second Orthogonality Relation (algebraic form)** for arbitrary finite groups `G`. -/
theorem schur_second_orthogonality_inv [DecidableEq G] (g h : G) :
    ∑ i : Fin W.r, W.irrepChar i g * W.irrepChar i h⁻¹ =
      if IsConj g h then ((centralizerFinset g).card : ℂ) else 0 := by
  classical
  let z : MonoidAlgebra ℂ G := ∑ x : G, MonoidAlgebra.single (x * g * x⁻¹) 1
  have hz_center : ∀ a : MonoidAlgebra ℂ G, a * z = z * a := by
    have hz_g : ∀ y : G, MonoidAlgebra.single y (1 : ℂ) * z = z * MonoidAlgebra.single y 1 := by
      intro y
      simp only [z, Finset.mul_sum, Finset.sum_mul, MonoidAlgebra.single_mul_single, mul_one]
      have h1 : ∀ x : G, y * (x * g * x⁻¹) = (y * x) * g * (y * x)⁻¹ * y := by
        intro x; group
      simp_rw [h1]
      exact Fintype.sum_equiv (Equiv.mulLeft y) _ _ (fun _ => rfl)
    intro a
    induction a using MonoidAlgebra.induction_linear with
    | zero => simp
    | add a b ha hb => rw [add_mul, mul_add, ha, hb]
    | single y c =>
      have hc : MonoidAlgebra.single y c = c • MonoidAlgebra.single y (1 : ℂ) := by
        simp [MonoidAlgebra.smul_single]
      rw [hc, smul_mul_assoc, mul_smul_comm, hz_g y]
  have hscalar : ∀ i : Fin W.r,
      ∃ c : ℂ, W.equiv z i = c • 1 ∧ (W.d i : ℂ) * c = (Fintype.card G : ℂ) * W.irrepChar i g := by
    intro i
    have : NeZero (W.d i) := W.hd i
    have hcomm : ∀ A : Matrix (Fin (W.d i)) (Fin (W.d i)) ℂ,
        A * W.equiv z i = W.equiv z i * A := by
      intro A
      let M : (j : Fin W.r) → Matrix (Fin (W.d j)) (Fin (W.d j)) ℂ :=
        fun j => if hj : j = i then hj ▸ A else 0
      have hM := congrFun (congrArg W.equiv (hz_center (W.equiv.symm M))) i
      simp only [map_mul, AlgEquiv.apply_symm_apply, Pi.mul_apply] at hM
      simpa [M] using hM
    obtain ⟨c, hc⟩ := matrix_eq_smul_one_of_comm (W.equiv z i) hcomm
    refine ⟨c, hc, ?_⟩
    have htr1 : (W.equiv z i).trace = (W.d i : ℂ) * c := by
      rw [hc, Matrix.trace_smul, Matrix.trace_one, Fintype.card_fin, smul_eq_mul, mul_comm]
    have htr2 : (W.equiv z i).trace = (Fintype.card G : ℂ) * W.irrepChar i g := by
      simp only [z, map_sum, Finset.sum_apply, Matrix.trace_sum]
      have hterm : ∀ x : G, (W.equiv (MonoidAlgebra.single (x * g * x⁻¹) 1) i).trace =
          W.irrepChar i g := fun x => W.irrepChar_conj i x g
      simp_rw [hterm]
      simp [Finset.sum_const, nsmul_eq_mul]
    exact htr1.symm.trans htr2
  have hmaster := W.master_trace_identity (z * MonoidAlgebra.single h⁻¹ 1)
  have hlhs : (z * MonoidAlgebra.single h⁻¹ (1 : ℂ)).coeff 1 =
      ((Finset.univ.filter fun x : G => x * g * x⁻¹ = h).card : ℂ) := by
    rw [coeff_mul_single_one, one_mul, inv_inv]
    simp only [z, MonoidAlgebra.coeff_sum]
    change (Finsupp.applyAddHom h : (G →₀ ℂ) →+ ℂ)
      (∑ x : G, (MonoidAlgebra.single (x * g * x⁻¹) (1 : ℂ)).coeff) = _
    rw [map_sum]
    simp only [Finsupp.applyAddHom_apply, MonoidAlgebra.coeff_single, Finsupp.single_apply,
      Finset.sum_boole]
  have hrhs : ∑ i : Fin W.r, (W.d i : ℂ) * (W.equiv (z * MonoidAlgebra.single h⁻¹ 1) i).trace =
      (Fintype.card G : ℂ) * ∑ i : Fin W.r, W.irrepChar i g * W.irrepChar i h⁻¹ := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    obtain ⟨c, hc, hdc⟩ := hscalar i
    rw [map_mul, Pi.mul_apply, hc, Matrix.smul_mul, Matrix.one_mul, Matrix.trace_smul, smul_eq_mul]
    change (W.d i : ℂ) * (c * W.irrepChar i h⁻¹) =
      (Fintype.card G : ℂ) * (W.irrepChar i g * W.irrepChar i h⁻¹)
    rw [← mul_assoc, hdc, mul_assoc]
  rw [hlhs, hrhs, card_conj_fiber] at hmaster
  have hGne : (Fintype.card G : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  exact mul_left_cancel₀ hGne hmaster.symm

/-- **Schur's Second Orthogonality Relation (Hermitian form)**:
`∑ i, χᵢ(g) * star (χᵢ(h)) = |C_G(g)| · 1_{IsConj g h}`. -/
theorem schur_second_orthogonality [DecidableEq G] (g h : G) :
    ∑ i : Fin W.r, W.irrepChar i g * star (W.irrepChar i h) =
      if IsConj g h then ((centralizerFinset g).card : ℂ) else 0 := by
  simp_rw [← W.irrepChar_inv_eq_star]
  exact W.schur_second_orthogonality_inv g h

/-- **Conjugated form of Schur's Second Orthogonality**:
`∑ i, star (χᵢ(g)) * χᵢ(h) = |C_G(g)| · 1_{IsConj g h}`. -/
theorem schur_second_orthogonality_conj [DecidableEq G] (g h : G) :
    ∑ i : Fin W.r, star (W.irrepChar i g) * W.irrepChar i h =
      if IsConj g h then ((centralizerFinset g).card : ℂ) else 0 := by
  have hstar := congrArg star (W.schur_second_orthogonality g h)
  simp only [star_sum, star_mul, star_star] at hstar
  have hcomm : (∑ i : Fin W.r, star (W.irrepChar i g) * W.irrepChar i h) =
      ∑ i : Fin W.r, W.irrepChar i h * star (W.irrepChar i g) :=
    Finset.sum_congr rfl fun i _ => mul_comm _ _
  rw [hcomm, hstar]
  split_ifs <;> simp

/-- **Unconjugated character sum**:
`∑ i, χᵢ(g) * χᵢ(h) = |C_G(g)| · 1_{IsConj g⁻¹ h}`. -/
theorem schur_second_orthogonality_unconj [DecidableEq G] (g h : G) :
    ∑ i : Fin W.r, W.irrepChar i g * W.irrepChar i h =
      if IsConj g⁻¹ h then ((centralizerFinset g).card : ℂ) else 0 := by
  have h := W.schur_second_orthogonality_conj g⁻¹ h
  have hinv : ∀ i, star (W.irrepChar i g⁻¹) = W.irrepChar i g := by
    intro i; rw [W.irrepChar_inv_eq_star, star_star]
  simp_rw [hinv] at h
  have hcard : (centralizerFinset g⁻¹).card = (centralizerFinset g).card := by
    congr 1
    ext k
    simp only [mem_centralizerFinset]
    constructor
    · intro hk
      calc k * g = g * (g⁻¹ * k * g) := by group
        _ = g * (k * g⁻¹ * g) := by rw [← hk]
        _ = g * k := by group
    · intro hk
      calc k * g⁻¹ = g⁻¹ * (g * k * g⁻¹) := by group
        _ = g⁻¹ * (k * g * g⁻¹) := by rw [← hk]
        _ = g⁻¹ * k := by group
  simpa [hcard] using h

/-- **Schur's First Orthogonality Relation**:
`∑ g, star (χᵢ(g)) * χⱼ(g) = if i = j then |G| else 0`, certifying that `W.irrepChar` is a
pairwise-orthonormal complete system of irreducible characters. -/
theorem schur_first_orthogonality [DecidableEq G] (i j : Fin W.r) :
    ∑ g : G, star (W.irrepChar i g) * W.irrepChar j g =
      if i = j then (Fintype.card G : ℂ) else 0 := by
  let E : Fin W.r → (k : Fin W.r) → Matrix (Fin (W.d k)) (Fin (W.d k)) ℂ :=
    fun idx k => if hk : k = idx then hk ▸ (1 : Matrix (Fin (W.d idx)) (Fin (W.d idx)) ℂ) else 0
  let e : Fin W.r → MonoidAlgebra ℂ G := fun idx => W.equiv.symm (E idx)
  have he_coeff : ∀ idx : Fin W.r, ∀ g : G,
      (Fintype.card G : ℂ) * (e idx).coeff g = (W.d idx : ℂ) * star (W.irrepChar idx g) := by
    intro idx g
    have hm := W.master_trace_identity (e idx * MonoidAlgebra.single g⁻¹ 1)
    rw [coeff_mul_single_one, one_mul, inv_inv] at hm
    rw [hm]
    have hsum : ∀ k : Fin W.r,
        (W.d k : ℂ) * (W.equiv (e idx * MonoidAlgebra.single g⁻¹ 1) k).trace =
        if k = idx then (W.d idx : ℂ) * W.irrepChar idx g⁻¹ else 0 := by
      intro k
      by_cases hk : k = idx
      · subst hk
        simp [e, E, irrepChar, irrepMat]
      · simp [e, E, hk]
    simp_rw [hsum]
    simp [W.irrepChar_inv_eq_star]
  have he_mul : e i * e j = if i = j then e i else 0 := by
    apply W.equiv.injective
    ext k p q
    by_cases hij : i = j
    · subst hij
      by_cases hk : k = i
      · subst hk; simp [e, E]
      · simp [e, E, hk]
    · simp only [map_mul, e, AlgEquiv.apply_symm_apply, Pi.mul_apply, hij, ite_false, map_zero,
        Pi.zero_apply]
      by_cases hki : k = i
      · subst hki
        have hkj : k ≠ j := hij
        simp [E, hkj]
      · simp [E, hki]
  have he_mul_1 : ((e i * e j).coeff 1) = ∑ g : G, (e i).coeff g * (e j).coeff g⁻¹ := by
    rw [coeff_mul_fintype]
    simp
  have hprod : (Fintype.card G : ℂ) ^ 2 * ((e i * e j).coeff 1) =
      (W.d i : ℂ) * (W.d j : ℂ) * ∑ g : G, star (W.irrepChar i g) * W.irrepChar j g := by
    rw [he_mul_1, Finset.mul_sum, Finset.mul_sum]
    refine Finset.sum_congr rfl fun g _ => ?_
    have hi := he_coeff i g
    have hj := he_coeff j g⁻¹
    rw [W.irrepChar_inv_eq_star, star_star] at hj
    calc (Fintype.card G : ℂ) ^ 2 * ((e i).coeff g * (e j).coeff g⁻¹)
        = ((Fintype.card G : ℂ) * (e i).coeff g) * ((Fintype.card G : ℂ) * (e j).coeff g⁻¹) := by ring
      _ = ((W.d i : ℂ) * star (W.irrepChar i g)) * ((W.d j : ℂ) * W.irrepChar j g) := by
          rw [hi, hj]
      _ = (W.d i : ℂ) * (W.d j : ℂ) * (star (W.irrepChar i g) * W.irrepChar j g) := by ring
  have hdi : (W.d i : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (W.hd i).out
  have hdj : (W.d j : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (W.hd j).out
  have hdij : (W.d i : ℂ) * (W.d j : ℂ) ≠ 0 := mul_ne_zero hdi hdj
  rw [he_mul] at hprod
  by_cases hij : i = j
  · subst hij
    simp only [ite_true] at hprod ⊢
    have h1 := he_coeff i 1
    rw [W.irrepChar_one, star_natCast] at h1
    have hEq : (W.d i : ℂ) * (W.d i : ℂ) * ∑ g : G, star (W.irrepChar i g) * W.irrepChar i g =
        (W.d i : ℂ) * (W.d i : ℂ) * (Fintype.card G : ℂ) := by
      calc (W.d i : ℂ) * (W.d i : ℂ) * ∑ g : G, star (W.irrepChar i g) * W.irrepChar i g
          = (Fintype.card G : ℂ) ^ 2 * (e i).coeff 1 := hprod.symm
        _ = (Fintype.card G : ℂ) * ((Fintype.card G : ℂ) * (e i).coeff 1) := by ring
        _ = (Fintype.card G : ℂ) * ((W.d i : ℂ) * (W.d i : ℂ)) := by rw [h1]
        _ = (W.d i : ℂ) * (W.d i : ℂ) * (Fintype.card G : ℂ) := by ring
    exact mul_left_cancel₀ hdij hEq
  · simp only [hij, ite_false, MonoidAlgebra.coeff_zero, Finsupp.coe_zero, Pi.zero_apply,
      mul_zero] at hprod ⊢
    exact (mul_eq_zero.mp hprod.symm).resolve_left hdij

end WedderburnSystem

/-! ## Part B: Microscopic Lattice Gauging on the Regular `G`-Spin Chain (`L = m + 1 ≥ 1`) -/

section RegularChain

variable {G : Type*} [Group G] [Fintype G] [DecidableEq G] {m : ℕ}

/-- Configurations of an `(m + 1)`-site `G`-spin chain (or dual link chain). -/
abbrev Cfg (G : Type*) (m : ℕ) := Fin (m + 1) → G

/-- Ordered prefix product `h 0 * h 1 * ... * h (k - 1)`. -/
def prefixProd (h : Cfg G m) : (k : ℕ) → k ≤ m + 1 → G
  | 0, _ => 1
  | k + 1, hk => prefixProd h k (by omega) * h ⟨k, hk⟩

/-- Ordered holonomy around the periodic ring: `h 0 * h 1 * ... * h m`. -/
def holonomy (h : Cfg G m) : G :=
  prefixProd h (m + 1) le_rfl

/-- Microscopic twisted domain-wall map `|a₀,...,aₘ⟩ ↦ |a₀⁻¹ a₁, ..., aₘ⁻¹ g a₀⟩`. -/
def gaugeMap (g : G) (a : Cfg G m) : Cfg G m :=
  fun j => if hj : j.val < m then (a j)⁻¹ * a ⟨j.val + 1, by omega⟩ else (a j)⁻¹ * g * a 0

omit [Fintype G] [DecidableEq G] in
lemma prefixProd_gaugeMap (g : G) (a : Cfg G m) :
    ∀ (k : ℕ) (hk : k ≤ m), prefixProd (gaugeMap g a) k (by omega) = (a 0)⁻¹ * a ⟨k, by omega⟩
  | 0, _ => by simp [prefixProd]
  | k + 1, hk => by
    have ih := prefixProd_gaugeMap g a k (by omega)
    simp only [prefixProd, ih, gaugeMap, show k < m by omega, dite_true]
    group

omit [Fintype G] [DecidableEq G] in
lemma holonomy_gaugeMap (g : G) (a : Cfg G m) :
    holonomy (gaugeMap g a) = (a 0)⁻¹ * g * a 0 := by
  unfold holonomy
  simp only [prefixProd, prefixProd_gaugeMap g a m le_rfl, gaugeMap, lt_irrefl, dite_false]
  group

lemma gaugeMap_eq_iff (g : G) (a b : Cfg G m) :
    gaugeMap g a = gaugeMap g b ↔ ∃ k ∈ centralizerFinset g, ∀ j, a j = k * b j := by
  constructor
  · intro heq
    let k := a 0 * (b 0)⁻¹
    have hall : ∀ (j : ℕ) (hj : j ≤ m), a ⟨j, by omega⟩ = k * b ⟨j, by omega⟩ := by
      intro j
      induction j with
      | zero => intro _; simp [k]
      | succ j ih =>
        intro hj
        have hstep := congrFun heq ⟨j, by omega⟩
        simp only [gaugeMap, show j < m by omega, dite_true] at hstep
        have hij := ih (by omega)
        calc a ⟨j + 1, by omega⟩
            = a ⟨j, by omega⟩ * ((a ⟨j, by omega⟩)⁻¹ * a ⟨j + 1, by omega⟩) := by group
          _ = a ⟨j, by omega⟩ * ((b ⟨j, by omega⟩)⁻¹ * b ⟨j + 1, by omega⟩) := by rw [hstep]
          _ = (k * b ⟨j, by omega⟩) * ((b ⟨j, by omega⟩)⁻¹ * b ⟨j + 1, by omega⟩) := by rw [hij]
          _ = k * b ⟨j + 1, by omega⟩ := by group
    have hlast := congrFun heq ⟨m, by omega⟩
    simp only [gaugeMap, lt_irrefl, dite_false] at hlast
    have ham : a ⟨m, by omega⟩ = k * b ⟨m, by omega⟩ := hall m le_rfl
    have ha0 : a 0 = k * b 0 := hall 0 (Nat.zero_le m)
    have hcomm : k * g = g * k := by
      have hconj : k⁻¹ * g * k = g := by
        calc k⁻¹ * g * k
            = b ⟨m, by omega⟩ * ((k * b ⟨m, by omega⟩)⁻¹ * g * (k * b 0)) * (b 0)⁻¹ := by group
          _ = b ⟨m, by omega⟩ * ((a ⟨m, by omega⟩)⁻¹ * g * a 0) * (b 0)⁻¹ := by rw [← ham, ← ha0]
          _ = b ⟨m, by omega⟩ * ((b ⟨m, by omega⟩)⁻¹ * g * b 0) * (b 0)⁻¹ := by rw [hlast]
          _ = g := by group
      calc k * g = k * (k⁻¹ * g * k) := by rw [hconj]
        _ = g * k := by group
    exact ⟨k, mem_centralizerFinset.mpr hcomm, fun j => hall j.val (by omega)⟩
  · rintro ⟨k, hk, hall⟩
    rw [mem_centralizerFinset] at hk
    funext j
    simp only [gaugeMap]
    split_ifs with hj
    · rw [hall j, hall ⟨j.val + 1, by omega⟩]; group
    · rw [hall j, hall 0]
      calc (k * b j)⁻¹ * g * (k * b 0) = (b j)⁻¹ * (k⁻¹ * (g * k)) * b 0 := by group
        _ = (b j)⁻¹ * (k⁻¹ * (k * g)) * b 0 := by rw [← hk]
        _ = (b j)⁻¹ * g * b 0 := by group

lemma gaugeMap_fiber_card (g : G) (h : Cfg G m) :
    ((Finset.univ.filter fun a : Cfg G m => gaugeMap g a = h).card : ℂ) =
      if IsConj g (holonomy h) then ((centralizerFinset g).card : ℂ) else 0 := by
  rw [← card_conj_fiber g (holonomy h)]
  congr 1
  refine Finset.card_bij (fun a _ => (a 0)⁻¹) ?_ ?_ ?_
  · intro a ha
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at ha ⊢
    rw [← ha, holonomy_gaugeMap, inv_inv]
  · intro a₁ ha₁ a₂ ha₂ heq
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at ha₁ ha₂
    have h0 : a₁ 0 = a₂ 0 := inv_injective heq
    have hge : gaugeMap g a₁ = gaugeMap g a₂ := ha₁.trans ha₂.symm
    obtain ⟨k, _, hall⟩ := (gaugeMap_eq_iff g a₁ a₂).mp hge
    have hk1 : k = 1 := by
      have := hall 0
      rw [h0] at this
      exact (mul_right_cancel (this.symm.trans (one_mul (a₂ 0)).symm))
    funext j
    rw [hall j, hk1, one_mul]
  · intro x hx
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx
    let a : Cfg G m := fun j => x⁻¹ * prefixProd h j.val (by omega)
    refine ⟨a, ?_, ?_⟩
    · simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      funext j
      simp only [gaugeMap]
      split_ifs with hj
      · dsimp only [a, prefixProd]
        group
      · have hjlt := j.isLt
        have hjm : j = ⟨m, Nat.lt_succ_self m⟩ := Fin.ext (by dsimp; omega)
        rw [hjm]
        dsimp only [a]
        have hhol : holonomy h = prefixProd h m (by omega) * h ⟨m, Nat.lt_succ_self m⟩ := rfl
        calc (x⁻¹ * prefixProd h m (by omega))⁻¹ * g * (x⁻¹ * prefixProd h 0 (by omega))
            = (prefixProd h m (by omega))⁻¹ * (x * g * x⁻¹) := by simp [prefixProd]; group
          _ = (prefixProd h m (by omega))⁻¹ * holonomy h := by rw [hx]
          _ = h ⟨m, Nat.lt_succ_self m⟩ := by rw [hhol]; group
    · simp [a, prefixProd]

/-- Original global `G`-symmetry operator `O_k |a⟩ = |k · a⟩`. -/
def origSym (k : G) : Matrix (Cfg G m) (Cfg G m) ℂ :=
  Matrix.of fun a b => if a = (fun j => k * b j) then 1 else 0

/-- Twisted duality operator `D^(g) |a⟩ = |gaugeMap g a⟩`. -/
def dualityOp (g : G) : Matrix (Cfg G m) (Cfg G m) ℂ :=
  Matrix.of fun h a => if gaugeMap g a = h then 1 else 0

/-- Orthogonal projector onto the conjugacy-class holonomy sector `[g]`. -/
def classProj (g : G) : Matrix (Cfg G m) (Cfg G m) ℂ :=
  Matrix.diagonal fun h => if IsConj g (holonomy h) then 1 else 0

/-- Forward-oriented `Rep(G)` Wilson loop `Õ_i^(+) |h⟩ = χᵢ(W(h)) |h⟩`. -/
def wilsonFwd (W : WedderburnSystem G) (i : Fin W.r) : Matrix (Cfg G m) (Cfg G m) ℂ :=
  Matrix.diagonal fun h => W.irrepChar i (holonomy h)

/-- Backward / contragredient `Rep(G)` Wilson loop `Õ_i^(-) |h⟩ = star (χᵢ(W(h))) |h⟩`. -/
def wilsonBwd (W : WedderburnSystem G) (i : Fin W.r) : Matrix (Cfg G m) (Cfg G m) ℂ :=
  Matrix.diagonal fun h => star (W.irrepChar i (holonomy h))

lemma wilsonBwd_eq_conjTranspose (W : WedderburnSystem G) (i : Fin W.r) :
    (wilsonBwd W i : Matrix (Cfg G m) (Cfg G m) ℂ) = (wilsonFwd W i)ᴴ := by
  ext h₁ h₂
  by_cases h : h₁ = h₂
  · subst h; simp [wilsonBwd, wilsonFwd, Matrix.conjTranspose_apply]
  · simp [wilsonBwd, wilsonFwd, Matrix.conjTranspose_apply, h, Ne.symm h]

/-- **Original-side projector identity (Eq. `eq:DdaggerD`)**:
`(D^(g))ᴴ * D^(g) = ∑_{k ∈ C_G(g)} O_k`. -/
theorem dualityOp_conjTranspose_mul_self (g : G) :
    (dualityOp (m := m) g)ᴴ * dualityOp g = ∑ k ∈ centralizerFinset g, origSym k := by
  ext a b
  rw [Matrix.mul_apply, Matrix.sum_apply]
  simp only [Matrix.conjTranspose_apply, dualityOp, Matrix.of_apply]
  have hlhs : ∑ h : Cfg G m,
      star (if gaugeMap g a = h then (1 : ℂ) else 0) * (if gaugeMap g b = h then 1 else 0) =
      if gaugeMap g a = gaugeMap g b then (1 : ℂ) else 0 := by
    have ht : ∀ h : Cfg G m,
        star (if gaugeMap g a = h then (1 : ℂ) else 0) * (if gaugeMap g b = h then 1 else 0) =
        if h = gaugeMap g a then (if gaugeMap g a = gaugeMap g b then (1 : ℂ) else 0) else 0 := by
      intro h
      by_cases h1 : h = gaugeMap g a
      · subst h1
        by_cases h2 : gaugeMap g a = gaugeMap g b
        · simp [h2]
        · simp [h2, Ne.symm h2]
      · simp [h1, Ne.symm h1]
    simp_rw [ht]
    simp
  rw [hlhs]
  by_cases heq : gaugeMap g a = gaugeMap g b
  · simp only [heq, ite_true]
    obtain ⟨k₀, hk₀, hall⟩ := (gaugeMap_eq_iff g a b).mp heq
    have huniq : ∀ k ∈ centralizerFinset g,
        origSym (m := m) k a b = if k = k₀ then (1 : ℂ) else 0 := by
      intro k _
      simp only [origSym, Matrix.of_apply]
      by_cases hk : k = k₀
      · subst hk
        have : a = fun j => k * b j := funext hall
        simp [this]
      · have hne : a ≠ fun j => k * b j := by
          intro hab
          have h0 := congrFun hab 0
          rw [hall 0] at h0
          exact hk (mul_right_cancel h0).symm
        simp [hk, hne]
    rw [Finset.sum_congr rfl huniq, Finset.sum_ite_eq' _ _ (fun _ => 1)]
    simp [hk₀]
  · simp only [heq, ite_false]
    symm
    refine Finset.sum_eq_zero fun k hk => ?_
    simp only [origSym, Matrix.of_apply]
    have hne : a ≠ fun j => k * b j := fun hab =>
      heq ((gaugeMap_eq_iff g a b).mpr ⟨k, hk, fun j => congrFun hab j⟩)
    simp [hne]

/-- **Dual-side projector identity in sector form**:
`D^(g) * (D^(g))ᴴ = |C_G(g)| • Π_{[g]}`. -/
theorem dualityOp_mul_conjTranspose_eq_classProj (g : G) :
    dualityOp (m := m) g * (dualityOp g)ᴴ =
      ((centralizerFinset g).card : ℂ) • classProj g := by
  ext h₁ h₂
  rw [Matrix.mul_apply]
  simp only [Matrix.conjTranspose_apply, dualityOp, Matrix.of_apply, Matrix.smul_apply,
    classProj, Matrix.diagonal_apply, smul_eq_mul]
  by_cases heq : h₁ = h₂
  · subst heq
    simp only [ite_true, mul_ite, mul_one, mul_zero]
    have ht : ∀ a : Cfg G m,
        (if gaugeMap g a = h₁ then (1 : ℂ) else 0) * star (if gaugeMap g a = h₁ then 1 else 0) =
        if gaugeMap g a = h₁ then (1 : ℂ) else 0 := by
      intro a; split_ifs <;> simp
    simp_rw [ht]
    rw [Finset.sum_boole, gaugeMap_fiber_card]
  · simp only [heq, ite_false, mul_zero]
    refine Finset.sum_eq_zero fun a _ => ?_
    by_cases h1 : gaugeMap g a = h₁
    · simp [h1, heq]
    · simp [h1]

/-- Action of forward Wilson loops on `D^(g)`: `Õ_i^(+) * D^(g) = χᵢ(g) • D^(g)`. -/
theorem wilsonFwd_mul_dualityOp (W : WedderburnSystem G) (i : Fin W.r) (g : G) :
    wilsonFwd (m := m) W i * dualityOp g = W.irrepChar i g • dualityOp g := by
  ext h a
  rw [Matrix.mul_apply]
  simp only [wilsonFwd, Matrix.diagonal_apply, dualityOp, Matrix.of_apply, Matrix.smul_apply,
    smul_eq_mul, ite_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, ite_true]
  by_cases ha : gaugeMap g a = h
  · subst ha
    rw [holonomy_gaugeMap]
    have hconj : W.irrepChar i ((a 0)⁻¹ * g * a 0) = W.irrepChar i g := by
      simpa using W.irrepChar_conj i (a 0)⁻¹ g
    simp [hconj]
  · simp [ha]

/-- Action of backward Wilson loops on `D^(g)`: `Õ_i^(-) * D^(g) = star(χᵢ(g)) • D^(g)`. -/
theorem wilsonBwd_mul_dualityOp (W : WedderburnSystem G) (i : Fin W.r) (g : G) :
    wilsonBwd (m := m) W i * dualityOp g = star (W.irrepChar i g) • dualityOp g := by
  ext h a
  rw [Matrix.mul_apply]
  simp only [wilsonBwd, Matrix.diagonal_apply, dualityOp, Matrix.of_apply, Matrix.smul_apply,
    smul_eq_mul, ite_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, ite_true]
  by_cases ha : gaugeMap g a = h
  · subst ha
    rw [holonomy_gaugeMap]
    have hconj : W.irrepChar i ((a 0)⁻¹ * g * a 0) = W.irrepChar i g := by
      simpa using W.irrepChar_conj i (a 0)⁻¹ g
    simp [hconj]
  · simp [ha]

/-- **MAIN THEOREM (Forward Wilson-Loop Orientation)**:
`D^(g) * (D^(g))ᴴ = ∑_i star (χᵢ(g)) • Õ_i^(+)` for every finite group `G` and chain length `m + 1`. -/
theorem dualityOp_mul_conjTranspose_eq_sum_wilsonFwd (W : WedderburnSystem G) (g : G) :
    dualityOp (m := m) g * (dualityOp g)ᴴ =
      ∑ i : Fin W.r, star (W.irrepChar i g) • wilsonFwd W i := by
  rw [dualityOp_mul_conjTranspose_eq_classProj]
  ext h₁ h₂
  simp only [Matrix.sum_apply, Matrix.smul_apply, classProj, wilsonFwd, Matrix.diagonal_apply,
    smul_eq_mul]
  by_cases heq : h₁ = h₂
  · subst heq
    simp only [ite_true, mul_ite, mul_one, mul_zero]
    exact (W.schur_second_orthogonality_conj g (holonomy h₁)).symm
  · simp [heq]

/-- **MAIN THEOREM (Backward / Contragredient Wilson-Loop Orientation, literal Eq. `eq:DDdagger`)**:
`D^(g) * (D^(g))ᴴ = ∑_i χᵢ(g) • Õ_i^(-)` for every finite group `G` and chain length `m + 1`. -/
theorem dualityOp_mul_conjTranspose_eq_sum_wilsonBwd (W : WedderburnSystem G) (g : G) :
    dualityOp (m := m) g * (dualityOp g)ᴴ =
      ∑ i : Fin W.r, W.irrepChar i g • wilsonBwd W i := by
  rw [dualityOp_mul_conjTranspose_eq_classProj]
  ext h₁ h₂
  simp only [Matrix.sum_apply, Matrix.smul_apply, classProj, wilsonBwd, Matrix.diagonal_apply,
    smul_eq_mul]
  by_cases heq : h₁ = h₂
  · subst heq
    simp only [ite_true, mul_ite, mul_one, mul_zero]
    exact (W.schur_second_orthogonality g (holonomy h₁)).symm
  · simp [heq]

/-- Under forward Wilson loops, the unconjugated sum `∑_i χᵢ(g) • Õ_i^(+)` projects onto the
**inverse** conjugacy class `[g⁻¹]`, i.e., equals `D^(g⁻¹) * (D^(g⁻¹))ᴴ`. -/
theorem unconjugated_fwd_eq_inverse_sector (W : WedderburnSystem G) (g : G) :
    ∑ i : Fin W.r, W.irrepChar i g • wilsonFwd (m := m) W i =
      dualityOp g⁻¹ * (dualityOp g⁻¹)ᴴ := by
  rw [dualityOp_mul_conjTranspose_eq_sum_wilsonFwd W g⁻¹]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [W.irrepChar_inv_eq_star, star_star]

/-- **Exact Orientation Obstruction Theorem**:
Under the forward Wilson-loop convention (`Õ_i^(+) D^(g) = χᵢ(g) D^(g)`), the literal
unconjugated identity `∑_i χᵢ(g) • Õ_i^(+) = D^(g) (D^(g))ᴴ` holds if and only if
`g` is conjugate to `g⁻¹` (a real element). -/
theorem unconjugated_fwd_eq_iff_isConj_inv (W : WedderburnSystem G) (g : G) :
    (∑ i : Fin W.r, W.irrepChar i g • wilsonFwd (m := m) W i =
      dualityOp g * (dualityOp g)ᴴ) ↔ IsConj g g⁻¹ := by
  constructor
  · intro heq
    let h0 : Cfg G m := gaugeMap g (fun _ => 1)
    have hhol : holonomy h0 = g := by
      simp [h0, holonomy_gaugeMap]
    have hentry := congrFun (congrFun heq h0) h0
    rw [dualityOp_mul_conjTranspose_eq_classProj] at hentry
    simp only [Matrix.sum_apply, Matrix.smul_apply, wilsonFwd, classProj, Matrix.diagonal_apply,
      ite_true, smul_eq_mul, mul_one, hhol, IsConj.refl] at hentry
    rw [W.schur_second_orthogonality_unconj g g] at hentry
    by_contra hnot
    have hnot' : ¬ IsConj g⁻¹ g := fun h => hnot h.symm
    simp only [hnot', ite_false] at hentry
    have hpos : ((centralizerFinset g).card : ℂ) ≠ 0 :=
      Nat.cast_ne_zero.mpr (Nat.ne_of_gt (centralizerFinset_card_pos g))
    exact hpos hentry.symm
  · intro hreal
    rw [unconjugated_fwd_eq_inverse_sector, dualityOp_mul_conjTranspose_eq_classProj,
      dualityOp_mul_conjTranspose_eq_classProj]
    have hcard : (centralizerFinset g⁻¹).card = (centralizerFinset g).card := by
      congr 1; ext k; simp only [mem_centralizerFinset]
      constructor
      · intro hk; calc k * g = g * (g⁻¹ * k * g) := by group
          _ = g * (k * g⁻¹ * g) := by rw [← hk]
          _ = g * k := by group
      · intro hk; calc k * g⁻¹ = g⁻¹ * (g * k * g⁻¹) := by group
          _ = g⁻¹ * (k * g * g⁻¹) := by rw [← hk]
          _ = g⁻¹ * k := by group
    rw [hcard]
    congr 1
    ext h₁ h₂
    simp only [classProj, Matrix.diagonal_apply]
    by_cases heq : h₁ = h₂
    · subst heq
      simp only [ite_true]
      have hiff : IsConj g⁻¹ (holonomy h₁) ↔ IsConj g (holonomy h₁) :=
        ⟨fun h => hreal.trans h, fun h => hreal.symm.trans h⟩
      simp only [hiff]
    · simp only [heq, ite_false]

/-- Whenever `¬ IsConj g g⁻¹`, the unconjugated forward sum and `D^(g) (D^(g))ᴴ` are
**mutually orthogonal** (their operator product vanishes identically). -/
theorem unconjugated_fwd_orthogonal_of_not_real (W : WedderburnSystem G) (g : G)
    (hnot : ¬ IsConj g g⁻¹) :
    (dualityOp (m := m) g * (dualityOp g)ᴴ) *
      (∑ i : Fin W.r, W.irrepChar i g • wilsonFwd W i) = 0 := by
  rw [dualityOp_mul_conjTranspose_eq_classProj, unconjugated_fwd_eq_inverse_sector,
    dualityOp_mul_conjTranspose_eq_classProj]
  ext h₁ h₂
  rw [Matrix.mul_apply]
  simp only [Matrix.smul_apply, classProj, Matrix.diagonal_apply, smul_eq_mul, Matrix.zero_apply]
  refine Finset.sum_eq_zero fun h _ => ?_
  by_cases h1 : h₁ = h
  · subst h1
    by_cases h2 : h₁ = h₂
    · subst h2
      by_cases hc : IsConj g (holonomy h₁)
      · have hc' : ¬ IsConj g⁻¹ (holonomy h₁) := fun h' => hnot (hc.trans h'.symm)
        simp only [ite_true, hc, hc', ite_false, mul_zero]
      · simp only [ite_true, hc, ite_false, mul_zero, zero_mul]
    · simp only [h2, ite_false, mul_zero]
  · simp only [h1, ite_false, mul_zero, zero_mul]

/-- Conjugacy covariance: `D^(x g x⁻¹) = D^(g) * O_{x⁻¹}`. -/
theorem dualityOp_conj_covariant (x g : G) :
    dualityOp (m := m) (x * g * x⁻¹) = dualityOp g * origSym x⁻¹ := by
  ext h b
  rw [Matrix.mul_apply]
  simp only [dualityOp, origSym, Matrix.of_apply]
  have hterm : ∀ a : Cfg G m,
      (if gaugeMap g a = h then (1 : ℂ) else 0) * (if a = (fun j => x⁻¹ * b j) then 1 else 0) =
      if a = (fun j => x⁻¹ * b j) then (if gaugeMap g (fun j => x⁻¹ * b j) = h then 1 else 0)
      else 0 := by
    intro a
    by_cases ha : a = fun j => x⁻¹ * b j
    · subst ha; simp
    · simp [ha]
  simp_rw [hterm]
  simp only [Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  have hgm : gaugeMap (x * g * x⁻¹) b = gaugeMap g (fun j => x⁻¹ * b j) := by
    funext j
    simp only [gaugeMap]
    split_ifs <;> group
  rw [hgm]

/-- `D^(g) (D^(g))ᴴ` depends only on the conjugacy class `[g]`. -/
theorem dualityOp_mul_conjTranspose_conj (x g : G) :
    dualityOp (m := m) (x * g * x⁻¹) * (dualityOp (x * g * x⁻¹))ᴴ =
      dualityOp g * (dualityOp g)ᴴ := by
  rw [dualityOp_conj_covariant, Matrix.conjTranspose_mul, Matrix.mul_assoc]
  have hunit : origSym (m := m) x⁻¹ * (origSym x⁻¹)ᴴ = 1 := by
    ext a b
    rw [Matrix.mul_apply]
    simp only [origSym, Matrix.conjTranspose_apply, Matrix.of_apply, Matrix.one_apply]
    have ht : ∀ c : Cfg G m,
        (if a = (fun j => x⁻¹ * c j) then (1 : ℂ) else 0) *
          star (if b = (fun j => x⁻¹ * c j) then (1 : ℂ) else 0) =
        if c = (fun j => x * a j) then (if a = b then 1 else 0) else 0 := by
      intro c
      have hiff : (a = fun j => x⁻¹ * c j) ↔ (c = fun j => x * a j) := by
        constructor
        · intro h; funext j; rw [congrFun h j]; group
        · intro h; funext j; rw [congrFun h j]; group
      simp only [hiff]
      by_cases hc : c = fun j => x * a j
      · subst hc
        have hb : (b = fun j => x⁻¹ * (x * a j)) ↔ a = b := by
          constructor
          · intro h; funext j; rw [congrFun h j]; group
          · intro h; subst h; funext j; group
        simp only [hb, ite_true, one_mul]
        split_ifs <;> simp
      · simp only [hc, ite_false, zero_mul]
    simp_rw [ht]
    simp
  rw [← Matrix.mul_assoc (origSym x⁻¹), hunit, Matrix.one_mul]

/-- **Completeness sum**: `∑_{g ∈ G} D^(g) (D^(g))ᴴ = |G| • I`. -/
theorem sum_dualityOp_mul_conjTranspose :
    ∑ g : G, dualityOp (m := m) g * (dualityOp g)ᴴ =
      (Fintype.card G : ℂ) • (1 : Matrix (Cfg G m) (Cfg G m) ℂ) := by
  simp_rw [dualityOp_mul_conjTranspose_eq_classProj]
  ext h₁ h₂
  simp only [Matrix.sum_apply, Matrix.smul_apply, classProj, Matrix.diagonal_apply,
    Matrix.one_apply, smul_eq_mul]
  by_cases heq : h₁ = h₂
  · subst heq
    simp only [ite_true, mul_ite, mul_one, mul_zero]
    have hsum : ∑ g : G, (if IsConj g (holonomy h₁) then ((centralizerFinset g).card : ℂ) else 0) =
        ∑ g : G, ((Finset.univ.filter fun x : G => x * g * x⁻¹ = holonomy h₁).card : ℂ) :=
      Finset.sum_congr rfl fun g _ => (card_conj_fiber g (holonomy h₁)).symm
    rw [hsum]
    norm_cast
    calc ∑ g : G, (Finset.univ.filter fun x : G => x * g * x⁻¹ = holonomy h₁).card
        = ∑ g : G, ∑ x : G, if x * g * x⁻¹ = holonomy h₁ then 1 else 0 := by
            refine Finset.sum_congr rfl fun g _ => ?_; simp [Finset.sum_boole]
      _ = ∑ x : G, ∑ g : G, if x * g * x⁻¹ = holonomy h₁ then 1 else 0 := Finset.sum_comm
      _ = ∑ x : G, 1 := by
            refine Finset.sum_congr rfl fun x _ => ?_
            have ht : ∀ g : G, (if x * g * x⁻¹ = holonomy h₁ then (1 : ℕ) else 0) =
                if g = x⁻¹ * holonomy h₁ * x then 1 else 0 := by
              intro g
              have hiff : x * g * x⁻¹ = holonomy h₁ ↔ g = x⁻¹ * holonomy h₁ * x := by
                constructor
                · intro h; rw [← h]; group
                · intro h; rw [h]; group
              simp [hiff]
            simp_rw [ht]; simp
      _ = Fintype.card G := by simp
  · simp [heq]

/-- Generic `G`-symmetric twisted Hamiltonian `H^g` on `ℂ[G]^{⊗ (m+1)}` with arbitrary bond
couplings `f` and right-multiplication site couplings `t`. -/
def twistedHam (f t : Fin (m + 1) → G → ℂ) (g : G) : Matrix (Cfg G m) (Cfg G m) ℂ :=
  Matrix.diagonal (fun a => ∑ j : Fin (m + 1), f j (gaugeMap g a j)) +
  ∑ j : Fin (m + 1), ∑ r : G, t j r •
    Matrix.of fun b a => if b = Function.update a j (a j * r) then 1 else 0

/-- Dual link shift induced by right-multiplying site `j` by `r`. -/
def dualSiteShift (h : Cfg G m) (j : Fin (m + 1)) (r : G) : Cfg G m :=
  fun e =>
    let leftFactor := if e = j then r⁻¹ else 1
    let rightFactor := if (e.val + 1) % (m + 1) = j.val then r else 1
    leftFactor * h e * rightFactor

omit [Fintype G] [DecidableEq G] in
lemma gaugeMap_update (g : G) (a : Cfg G m) (j : Fin (m + 1)) (r : G) :
    gaugeMap g (Function.update a j (a j * r)) = dualSiteShift (gaugeMap g a) j r := by
  funext e
  have he_lt : e.val < m + 1 := e.isLt
  have hj_lt : j.val < m + 1 := j.isLt
  have h0val : (0 : Fin (m + 1)).val = 0 := rfl
  dsimp only [gaugeMap, dualSiteShift]
  by_cases he : e.val < m
  · have hmod : (e.val + 1) % (m + 1) = e.val + 1 := Nat.mod_eq_of_lt (by omega)
    simp only [he, dite_true, hmod]
    by_cases h1 : e = j
    · subst h1
      have hne_val : ¬ e.val + 1 = e.val := by omega
      have hne_fin : (⟨e.val + 1, by omega⟩ : Fin (m + 1)) ≠ e := by
        intro h; exact hne_val (congrArg Fin.val h)
      simp only [ite_true, hne_val, ite_false, Function.update_self, Function.update_of_ne hne_fin,
        mul_one]
      group
    · by_cases h2 : e.val + 1 = j.val
      · have heq : (⟨e.val + 1, by omega⟩ : Fin (m + 1)) = j := Fin.ext h2
        rw [heq]
        simp only [h1, h2, ite_false, ite_true, Function.update_of_ne h1, Function.update_self,
          one_mul]
        group
      · have hne_fin : (⟨e.val + 1, by omega⟩ : Fin (m + 1)) ≠ j := by
          intro h; exact h2 (congrArg Fin.val h)
        simp only [h1, h2, ite_false, Function.update_of_ne h1, Function.update_of_ne hne_fin,
          one_mul, mul_one]
  · have he_eq_m : e.val = m := by omega
    have hmod : (e.val + 1) % (m + 1) = 0 := by rw [he_eq_m, Nat.mod_self]
    simp only [he, dite_false, hmod]
    by_cases h1 : e = j
    · subst h1
      by_cases h2 : 0 = e.val
      · have he0 : e = 0 := Fin.ext h2.symm
        simp only [ite_true, h2, he0, Function.update_self]
        group
      · have hne0 : (0 : Fin (m + 1)) ≠ e := by
          intro h; exact h2 (congrArg Fin.val h)
        simp only [ite_true, h2, ite_false, Function.update_self, Function.update_of_ne hne0,
          mul_one]
        group
    · by_cases h2 : 0 = j.val
      · have hj0 : (0 : Fin (m + 1)) = j := Fin.ext h2
        simp only [h1, h2, ite_false, ite_true, hj0, Function.update_of_ne h1, Function.update_self,
          one_mul]
        group
      · have hne0 : (0 : Fin (m + 1)) ≠ j := by
          intro h; exact h2 (congrArg Fin.val h)
        simp only [h1, h2, ite_false, Function.update_of_ne h1, Function.update_of_ne hne0,
          one_mul, mul_one]

/-- Untwisted dual Hamiltonian `H̃` (strictly independent of the twist `g`). -/
def dualHam (f t : Fin (m + 1) → G → ℂ) : Matrix (Cfg G m) (Cfg G m) ℂ :=
  Matrix.diagonal (fun h => ∑ j : Fin (m + 1), f j (h j)) +
  ∑ j : Fin (m + 1), ∑ r : G, t j r •
    Matrix.of fun h' h => if h' = dualSiteShift h j r then 1 else 0

/-- **Exact Intertwining Theorem**: `D^(g) * H^g = H̃ * D^(g)` for EVERY twist `g ∈ G` and
EVERY `G`-symmetric coupling profile `(f, t)`. -/
theorem dualityOp_intertwines (f t : Fin (m + 1) → G → ℂ) (g : G) :
    dualityOp (m := m) g * twistedHam f t g = dualHam f t * dualityOp g := by
  simp only [twistedHam, dualHam, Matrix.mul_add, Matrix.add_mul]
  congr 1
  · ext h a
    rw [Matrix.mul_apply, Matrix.mul_apply]
    simp only [dualityOp, Matrix.of_apply, Matrix.diagonal_apply, mul_ite, mul_zero, ite_mul,
      zero_mul, Finset.sum_ite_eq, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
    by_cases ha : gaugeMap g a = h
    · subst ha; simp
    · simp [ha, Ne.symm ha]
  · simp only [Matrix.mul_sum, Matrix.sum_mul, Matrix.mul_smul, Matrix.smul_mul]
    refine Finset.sum_congr rfl fun j _ => Finset.sum_congr rfl fun r _ => ?_
    congr 1
    ext h' a
    rw [Matrix.mul_apply, Matrix.mul_apply]
    simp only [dualityOp, Matrix.of_apply]
    have hlhs : ∑ b : Cfg G m,
        (if gaugeMap g b = h' then (1 : ℂ) else 0) *
          (if b = Function.update a j (a j * r) then 1 else 0) =
        if gaugeMap g (Function.update a j (a j * r)) = h' then 1 else 0 := by
      have ht : ∀ b : Cfg G m,
          (if gaugeMap g b = h' then (1 : ℂ) else 0) *
            (if b = Function.update a j (a j * r) then 1 else 0) =
          if b = Function.update a j (a j * r) then
            (if gaugeMap g (Function.update a j (a j * r)) = h' then 1 else 0)
          else 0 := by
        intro b
        by_cases hb : b = Function.update a j (a j * r)
        · subst hb; simp
        · simp [hb]
      simp_rw [ht]; simp
    have hrhs : ∑ h : Cfg G m,
        (if h' = dualSiteShift h j r then (1 : ℂ) else 0) *
          (if gaugeMap g a = h then 1 else 0) =
        if h' = dualSiteShift (gaugeMap g a) j r then 1 else 0 := by
      have ht : ∀ h : Cfg G m,
          (if h' = dualSiteShift h j r then (1 : ℂ) else 0) *
            (if gaugeMap g a = h then 1 else 0) =
          if h = gaugeMap g a then
            (if h' = dualSiteShift (gaugeMap g a) j r then 1 else 0)
          else 0 := by
        intro h
        by_cases hh : h = gaugeMap g a
        · subst hh; simp
        · simp [hh, Ne.symm hh]
      simp_rw [ht]; simp
    rw [hlhs, hrhs, gaugeMap_update]
    by_cases heq : dualSiteShift (gaugeMap g a) j r = h'
    · simp [heq]
    · simp [heq, Ne.symm heq]

end RegularChain

/-! ## Part C: General Minimal-Coupling Gauss-Law Gauging (Arbitrary On-Site Unitary Reps) -/

section GeneralGaussLaw

variable {G α : Type*} [Group G] [Fintype G] [DecidableEq G]
  [Fintype α] [DecidableEq α] {m : ℕ}

/-- Local gauge transformation `h_j ↦ k_j h_j k_{j+1}⁻¹` on links. -/
def linkAct (k h : Cfg G m) : Cfg G m :=
  fun j => k j * h j * (k ⟨(j.val + 1) % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩)⁻¹

/-- Reference flat `g`-holonomy link configuration `(1, ..., 1, g)`. -/
def refLink (g : G) : Cfg G m :=
  fun j => if j.val < m then 1 else g

omit [Fintype G] [DecidableEq G] in
lemma linkAct_one (h : Cfg G m) : linkAct (fun _ => (1 : G)) h = h := by
  funext j; simp [linkAct]

omit [Fintype G] [DecidableEq G] in
lemma linkAct_mul (k₁ k₂ h : Cfg G m) :
    linkAct (fun j => k₁ j * k₂ j) h = linkAct k₁ (linkAct k₂ h) := by
  funext j; simp only [linkAct]; group

omit [Fintype G] [DecidableEq G] in
lemma linkAct_inv_left (k h : Cfg G m) :
    linkAct (fun j => (k j)⁻¹) (linkAct k h) = h := by
  rw [← linkAct_mul]
  have : (fun j => (k j)⁻¹ * k j) = fun _ => (1 : G) := by funext j; simp
  rw [this, linkAct_one]

omit [Fintype G] [DecidableEq G] in
lemma linkAct_eq_iff (k h₁ h₂ : Cfg G m) :
    linkAct k h₁ = h₂ ↔ linkAct (fun j => (k j)⁻¹) h₂ = h₁ := by
  constructor
  · intro h; rw [← h, linkAct_inv_left]
  · intro h
    rw [← h, ← linkAct_mul]
    have : (fun j => k j * (k j)⁻¹) = fun _ => (1 : G) := by funext j; simp
    rw [this, linkAct_one]

omit [Fintype G] [DecidableEq G] in
lemma prefixProd_linkAct (k h : Cfg G m) :
    ∀ (t : ℕ) (ht : t ≤ m),
      prefixProd (linkAct k h) t (by omega) = k 0 * prefixProd h t (by omega) * (k ⟨t, by omega⟩)⁻¹
  | 0, _ => by simp [prefixProd]
  | t + 1, ht => by
    have ih := prefixProd_linkAct k h t (by omega)
    have hmod : (t + 1) % (m + 1) = t + 1 := Nat.mod_eq_of_lt (by omega)
    simp only [prefixProd, ih, linkAct, hmod]
    group

omit [Fintype G] [DecidableEq G] in
lemma holonomy_linkAct (k h : Cfg G m) :
    holonomy (linkAct k h) = k 0 * holonomy h * (k 0)⁻¹ := by
  unfold holonomy
  have hmod : (⟨(m + 1) % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩ : Fin (m + 1)) = 0 :=
    Fin.ext (Nat.mod_self (m + 1))
  simp only [prefixProd, prefixProd_linkAct k h m le_rfl, linkAct, hmod]
  group

lemma linkAct_refLink_eq_self_iff (k : Cfg G m) (g : G) :
    linkAct k (refLink g) = refLink g ↔ ∃ c ∈ centralizerFinset g, k = fun _ => c := by
  constructor
  · intro heq
    have hall : ∀ (j : ℕ) (hj : j ≤ m), k ⟨j, by omega⟩ = k 0 := by
      intro j
      induction j with
      | zero => intro _; rfl
      | succ j ih =>
        intro hj
        have hstep := congrFun heq ⟨j, by omega⟩
        have hmod : (j + 1) % (m + 1) = j + 1 := Nat.mod_eq_of_lt (by omega)
        simp only [linkAct, refLink, show j < m by omega, ite_true, mul_one, hmod] at hstep
        have hij := ih (by omega)
        calc k ⟨j + 1, by omega⟩ = (k ⟨j, by omega⟩ * (k ⟨j + 1, by omega⟩)⁻¹)⁻¹ * k ⟨j, by omega⟩ := by group
          _ = k ⟨j, by omega⟩ := by rw [hstep]; group
          _ = k 0 := hij
    have hlast := congrFun heq ⟨m, by omega⟩
    have hmod : (⟨(m + 1) % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩ : Fin (m + 1)) = 0 :=
      Fin.ext (Nat.mod_self (m + 1))
    simp only [linkAct, refLink, lt_irrefl, ite_false, hmod] at hlast
    have hkm := hall m le_rfl
    rw [hkm] at hlast
    have hcomm : k 0 * g = g * k 0 := by
      calc k 0 * g = (k 0 * g * (k 0)⁻¹) * k 0 := by group
        _ = g * k 0 := by rw [hlast]
    exact ⟨k 0, mem_centralizerFinset.mpr hcomm, funext fun j => hall j.val (by omega)⟩
  · rintro ⟨c, hc, rfl⟩
    rw [mem_centralizerFinset] at hc
    funext j
    simp only [linkAct, refLink]
    split_ifs
    · group
    · calc c * g * c⁻¹ = g * c * c⁻¹ := by rw [hc]
        _ = g := by group

lemma linkAct_refLink_fiber_card (g : G) (h : Cfg G m) :
    ((Finset.univ.filter fun k : Cfg G m => linkAct k (refLink g) = h).card : ℂ) =
      if IsConj g (holonomy h) then ((centralizerFinset g).card : ℂ) else 0 := by
  rw [← card_conj_fiber g (holonomy h)]
  congr 1
  refine Finset.card_bij (fun k _ => k 0) ?_ ?_ ?_
  · intro k hk
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk ⊢
    have hhol_ref : holonomy (refLink (m := m) g) = g := by
      have hp : ∀ (t : ℕ) (ht : t ≤ m), prefixProd (refLink (m := m) g) t (by omega) = 1 := by
        intro t
        induction t with
        | zero => intro _; rfl
        | succ t ih =>
          intro ht
          simp [prefixProd, ih (by omega), refLink, show t < m by omega]
      unfold holonomy
      simp [prefixProd, hp m le_rfl, refLink]
    rw [← hk, holonomy_linkAct, hhol_ref]
  · intro k₁ hk₁ k₂ hk₂ h0
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk₁ hk₂
    have hdiff : linkAct (fun j => (k₂ j)⁻¹ * k₁ j) (refLink g) = refLink g := by
      rw [linkAct_mul, hk₁, ← hk₂, linkAct_inv_left]
    obtain ⟨c, _, hc⟩ := (linkAct_refLink_eq_self_iff _ g).mp hdiff
    have hc1 : c = 1 := by
      have := congrFun hc 0
      rw [h0, inv_mul_cancel] at this
      exact this.symm
    funext j
    have hj := congrFun hc j
    rw [hc1] at hj
    calc k₁ j = k₂ j * ((k₂ j)⁻¹ * k₁ j) := by group
      _ = k₂ j := by rw [hj, mul_one]
  · intro x hx
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx
    let k : Cfg G m := fun j => (prefixProd h j.val (by omega))⁻¹ * x
    refine ⟨k, ?_, ?_⟩
    · simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      funext j
      simp only [linkAct, refLink]
      split_ifs with hj
      · have hmod : (j.val + 1) % (m + 1) = j.val + 1 := Nat.mod_eq_of_lt (by omega)
        simp only [k, hmod, prefixProd]
        group
      · have hjlt := j.isLt
        have hjm : j = ⟨m, Nat.lt_succ_self m⟩ := Fin.ext (by dsimp; omega)
        rw [hjm]
        have hmod : (⟨(m + 1) % (m + 1), Nat.mod_lt _ (Nat.succ_pos m)⟩ : Fin (m + 1)) = 0 :=
          Fin.ext (Nat.mod_self (m + 1))
        simp only [k, hmod]
        have hhol : holonomy h = prefixProd h m (by omega) * h ⟨m, Nat.lt_succ_self m⟩ := rfl
        calc (prefixProd h m (by omega))⁻¹ * x * g * ((prefixProd h 0 (by omega))⁻¹ * x)⁻¹
            = (prefixProd h m (by omega))⁻¹ * (x * g * x⁻¹) := by simp [prefixProd]; group
          _ = (prefixProd h m (by omega))⁻¹ * holonomy h := by rw [hx]
          _ = h ⟨m, Nat.lt_succ_self m⟩ := by rw [hhol]; group
    · simp [k, prefixProd]

/-- A unitary representation of the local gauge group `G^{m+1}` on matter space `ℂ^α`. -/
structure LocalUnitaryRep (G α : Type*) [Group G] [Fintype G] [Fintype α] [DecidableEq α] (m : ℕ) where
  U : Cfg G m → Matrix α α ℂ
  map_one : U (fun _ => 1) = 1
  map_mul : ∀ k₁ k₂, U (fun j => k₁ j * k₂ j) = U k₁ * U k₂
  conjTranspose_eq_inv : ∀ k, (U k)ᴴ = U (fun j => (k j)⁻¹)

/-- Gauss-law operator `G(k)` on `ℋ_matter ⊗ ℂ[G]^{⊗ (m+1)}`. -/
def gaussOp (R : LocalUnitaryRep G α m) (k : Cfg G m) :
    Matrix (α × Cfg G m) (α × Cfg G m) ℂ :=
  Matrix.of fun x y => R.U k x.1 y.1 * (if linkAct k y.2 = x.2 then 1 else 0)

lemma gaussOp_mul (R : LocalUnitaryRep G α m) (k₁ k₂ : Cfg G m) :
    gaussOp R k₁ * gaussOp R k₂ = gaussOp R (fun j => k₁ j * k₂ j) := by
  ext ⟨a₁, h₁⟩ ⟨a₂, h₂⟩
  rw [Matrix.mul_apply, Fintype.sum_prod_type]
  simp only [gaussOp, Matrix.of_apply]
  have hinner : ∀ a : α,
      ∑ h : Cfg G m, (R.U k₁ a₁ a * (if linkAct k₁ h = h₁ then 1 else 0)) *
          (R.U k₂ a a₂ * (if linkAct k₂ h₂ = h then 1 else 0)) =
      R.U k₁ a₁ a * R.U k₂ a a₂ * (if linkAct k₁ (linkAct k₂ h₂) = h₁ then 1 else 0) := by
    intro a
    have ht : ∀ h : Cfg G m,
        (R.U k₁ a₁ a * (if linkAct k₁ h = h₁ then 1 else 0)) *
          (R.U k₂ a a₂ * (if linkAct k₂ h₂ = h then 1 else 0)) =
        if h = linkAct k₂ h₂ then
          R.U k₁ a₁ a * R.U k₂ a a₂ * (if linkAct k₁ (linkAct k₂ h₂) = h₁ then 1 else 0)
        else 0 := by
      intro h
      by_cases hh : h = linkAct k₂ h₂
      · subst hh
        by_cases hact : linkAct k₁ (linkAct k₂ h₂) = h₁
        · simp [hact]
        · simp [hact]
      · simp [hh, Ne.symm hh]
    simp_rw [ht]; simp
  simp_rw [hinner, ← Finset.sum_mul, ← Matrix.mul_apply, ← R.map_mul, ← linkAct_mul]

lemma gaussOp_conjTranspose (R : LocalUnitaryRep G α m) (k : Cfg G m) :
    (gaussOp R k)ᴴ = gaussOp R (fun j => (k j)⁻¹) := by
  ext ⟨a₁, h₁⟩ ⟨a₂, h₂⟩
  simp only [Matrix.conjTranspose_apply, gaussOp, Matrix.of_apply, star_mul]
  rw [mul_comm (star (if linkAct k h₁ = h₂ then (1 : ℂ) else 0))]
  refine congrArg₂ (· * ·) ?_ ?_
  · calc star (R.U k a₂ a₁) = (R.U k)ᴴ a₁ a₂ := rfl
      _ = R.U (fun j => (k j)⁻¹) a₁ a₂ := by rw [R.conjTranspose_eq_inv]
  · by_cases h : linkAct k h₁ = h₂
    · have h' := (linkAct_eq_iff k h₁ h₂).mp h
      simp [h, h']
    · have h' : linkAct (fun j => (k j)⁻¹) h₂ ≠ h₁ :=
        fun hh => h ((linkAct_eq_iff k h₁ h₂).mpr hh)
      simp [h, h']

/-- Orthogonal Gauss-law projector `P_Gauss = |G|^{-(m+1)} ∑_k G(k)`. -/
def PGauss (R : LocalUnitaryRep G α m) : Matrix (α × Cfg G m) (α × Cfg G m) ℂ :=
  ((Fintype.card G : ℂ) ^ (m + 1))⁻¹ • ∑ k : Cfg G m, gaussOp R k

lemma PGauss_conjTranspose (R : LocalUnitaryRep G α m) : (PGauss R)ᴴ = PGauss R := by
  simp only [PGauss, Matrix.conjTranspose_smul, Matrix.conjTranspose_sum, gaussOp_conjTranspose,
    star_inv₀, star_pow, star_natCast]
  congr 1
  let invCfg : Cfg G m ≃ Cfg G m :=
    { toFun := fun k j => (k j)⁻¹
      invFun := fun k j => (k j)⁻¹
      left_inv := fun k => by funext j; simp
      right_inv := fun k => by funext j; simp }
  exact Fintype.sum_equiv invCfg _ _ (fun _ => rfl)

lemma PGauss_mul_gaussOp (R : LocalUnitaryRep G α m) (k₀ : Cfg G m) :
    PGauss R * gaussOp R k₀ = PGauss R := by
  simp only [PGauss, Matrix.smul_mul, Matrix.sum_mul, gaussOp_mul]
  congr 1
  let mulR : Cfg G m ≃ Cfg G m :=
    { toFun := fun k j => k j * k₀ j
      invFun := fun k j => k j * (k₀ j)⁻¹
      left_inv := fun k => by funext j; group
      right_inv := fun k => by funext j; group }
  exact Fintype.sum_equiv mulR _ _ (fun _ => rfl)

lemma gaussOp_mul_PGauss (R : LocalUnitaryRep G α m) (k₀ : Cfg G m) :
    gaussOp R k₀ * PGauss R = PGauss R := by
  have h := congrArg Matrix.conjTranspose (PGauss_mul_gaussOp R (fun j => (k₀ j)⁻¹))
  rw [Matrix.conjTranspose_mul, PGauss_conjTranspose, gaussOp_conjTranspose] at h
  have hinv : (fun j => ((k₀ j)⁻¹)⁻¹) = k₀ := by funext j; simp
  rwa [hinv] at h

lemma PGauss_mul_self (R : LocalUnitaryRep G α m) : PGauss R * PGauss R = PGauss R := by
  calc PGauss R * PGauss R
      = ((Fintype.card G : ℂ) ^ (m + 1))⁻¹ • ∑ k : Cfg G m, PGauss R * gaussOp R k := by
          simp only [PGauss, Matrix.mul_smul, Matrix.mul_sum]
    _ = ((Fintype.card G : ℂ) ^ (m + 1))⁻¹ • ∑ _k : Cfg G m, PGauss R := by
          simp_rw [PGauss_mul_gaussOp]
    _ = PGauss R := by
          have hcard : (Fintype.card (Cfg G m) : ℂ) = (Fintype.card G : ℂ) ^ (m + 1) := by
            simp [Cfg]
          have hne : ((Fintype.card G : ℂ) ^ (m + 1)) ≠ 0 :=
            pow_ne_zero _ (Nat.cast_ne_zero.mpr Fintype.card_ne_zero)
          rw [Finset.sum_const, Finset.card_univ, ← Nat.cast_smul_eq_nsmul ℂ, hcard, smul_smul,
            inv_mul_cancel₀ hne, one_smul]

/-- Embedding `ι_g : |ψ⟩ ↦ |ψ⟩ ⊗ |1, ..., 1, g⟩`. -/
def iotaRef (g : G) : Matrix (α × Cfg G m) α ℂ :=
  Matrix.of fun x a => if x.1 = a ∧ x.2 = refLink g then 1 else 0

/-- General microscopic twisted duality operator `D_ext^(g) = |G|^{(m+1)/2} P_Gauss ι_g`. -/
def dualityExt (R : LocalUnitaryRep G α m) (g : G) : Matrix (α × Cfg G m) α ℂ :=
  ((Real.sqrt ((Fintype.card G : ℝ) ^ (m + 1)) : ℝ) : ℂ) • (PGauss R * iotaRef g)

/-- Extended diagonal class projector `I_matter ⊗ Π_{[g]}`. -/
def classProjExt (g : G) : Matrix (α × Cfg G m) (α × Cfg G m) ℂ :=
  Matrix.diagonal fun x => if IsConj g (holonomy x.2) then 1 else 0

/-- Extended forward Wilson loop `I_matter ⊗ Õ_i^(+)`. -/
def wilsonExtFwd (W : WedderburnSystem G) (i : Fin W.r) :
    Matrix (α × Cfg G m) (α × Cfg G m) ℂ :=
  Matrix.diagonal fun x => W.irrepChar i (holonomy x.2)

/-- Extended backward Wilson loop `I_matter ⊗ Õ_i^(-)`. -/
def wilsonExtBwd (W : WedderburnSystem G) (i : Fin W.r) :
    Matrix (α × Cfg G m) (α × Cfg G m) ℂ :=
  Matrix.diagonal fun x => star (W.irrepChar i (holonomy x.2))

omit [DecidableEq G] in
private lemma sqrt_card_mul_self :
    ((Real.sqrt ((Fintype.card G : ℝ) ^ (m + 1)) : ℝ) : ℂ) *
      ((Real.sqrt ((Fintype.card G : ℝ) ^ (m + 1)) : ℝ) : ℂ) =
      (Fintype.card G : ℂ) ^ (m + 1) := by
  rw [← Complex.ofReal_mul, Real.mul_self_sqrt (by positivity)]
  push_cast
  rfl

/-- **General Original-Side Projector Identity (Arbitrary On-Site Unitary Rep)**:
`(D_ext^(g))ᴴ * D_ext^(g) = ∑_{c ∈ C_G(g)} U(const c)`. -/
theorem dualityExt_conjTranspose_mul_self (R : LocalUnitaryRep G α m) (g : G) :
    (dualityExt R g)ᴴ * dualityExt R g = ∑ c ∈ centralizerFinset g, R.U (fun _ => c) := by
  have h1 : (dualityExt R g)ᴴ * dualityExt R g =
      ((Fintype.card G : ℂ) ^ (m + 1)) • ((iotaRef g)ᴴ * PGauss R * iotaRef g) := by
    simp only [dualityExt, Matrix.conjTranspose_smul, Matrix.conjTranspose_mul, PGauss_conjTranspose,
      Matrix.smul_mul, Matrix.mul_smul, smul_smul, Complex.star_def, Complex.conj_ofReal]
    rw [sqrt_card_mul_self]
    congr 1
    calc (iotaRef g)ᴴ * PGauss R * (PGauss R * iotaRef g)
        = (iotaRef g)ᴴ * (PGauss R * PGauss R) * iotaRef g := by simp only [Matrix.mul_assoc]
      _ = (iotaRef g)ᴴ * PGauss R * iotaRef g := by rw [PGauss_mul_self]
  rw [h1]
  have hne : ((Fintype.card G : ℂ) ^ (m + 1)) ≠ 0 :=
    pow_ne_zero _ (Nat.cast_ne_zero.mpr Fintype.card_ne_zero)
  simp only [PGauss, Matrix.mul_smul, Matrix.smul_mul, smul_smul, mul_inv_cancel₀ hne, one_smul]
  ext a b
  rw [Matrix.mul_apply, Matrix.sum_apply]
  simp only [Matrix.mul_apply, Matrix.sum_apply, Matrix.conjTranspose_apply, iotaRef, gaussOp,
    Matrix.of_apply]
  have hright : ∀ x : α × Cfg G m,
      (∑ y : α × Cfg G m,
        (if y.1 = a ∧ y.2 = refLink g then (1 : ℂ) else 0) *
          (∑ k : Cfg G m, R.U k y.1 x.1 * (if linkAct k x.2 = y.2 then 1 else 0))) =
      ∑ k : Cfg G m, R.U k a x.1 * (if linkAct k x.2 = refLink g then 1 else 0) := by
    intro x
    have ht : ∀ y : α × Cfg G m,
        (if y.1 = a ∧ y.2 = refLink g then (1 : ℂ) else 0) *
          (∑ k : Cfg G m, R.U k y.1 x.1 * (if linkAct k x.2 = y.2 then 1 else 0)) =
        if y = (a, refLink g) then
          ∑ k : Cfg G m, R.U k a x.1 * (if linkAct k x.2 = refLink g then 1 else 0)
        else 0 := by
      intro ⟨y1, y2⟩
      by_cases hy : (y1, y2) = (a, refLink g)
      · cases hy; simp
      · have hnot : ¬ (y1 = a ∧ y2 = refLink g) := fun ⟨h1, h2⟩ => hy (Prod.ext h1 h2)
        simp [hy, hnot]
    simp_rw [ht]; simp
  have hstar_iota : ∀ y : α × Cfg G m,
      star (if y.1 = a ∧ y.2 = refLink g then (1 : ℂ) else 0) =
      if y.1 = a ∧ y.2 = refLink g then (1 : ℂ) else 0 := by
    intro y; split_ifs <;> simp
  simp_rw [hstar_iota, hright]
  have ht2 : ∀ x : α × Cfg G m,
      (∑ k : Cfg G m, R.U k a x.1 * (if linkAct k x.2 = refLink g then 1 else 0)) *
        (if x.1 = b ∧ x.2 = refLink g then (1 : ℂ) else 0) =
      if x = (b, refLink g) then
        ∑ k : Cfg G m, R.U k a b * (if linkAct k (refLink g) = refLink g then 1 else 0)
      else 0 := by
    intro ⟨x1, x2⟩
    by_cases hx : (x1, x2) = (b, refLink g)
    · cases hx; simp
    · have hnot : ¬ (x1 = b ∧ x2 = refLink g) := fun ⟨h1, h2⟩ => hx (Prod.ext h1 h2)
      simp [hx, hnot]
  simp_rw [ht2]
  simp only [Finset.sum_ite_eq', Finset.mem_univ, ite_true, mul_ite, mul_one, mul_zero]
  rw [← Finset.sum_filter]
  refine (Finset.sum_bij (fun c _ => (fun _ : Fin (m + 1) => c)) ?_ ?_ ?_ ?_).symm
  · intro c hc
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    exact (linkAct_refLink_eq_self_iff _ g).mpr ⟨c, hc, rfl⟩
  · intro c₁ _ c₂ _ heq
    exact congrFun heq 0
  · intro k hk
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk
    obtain ⟨c, hc, rfl⟩ := (linkAct_refLink_eq_self_iff k g).mp hk
    exact ⟨c, hc, rfl⟩
  · intro c _; rfl

omit [Fintype G] in
private lemma iotaRef_mul_conjTranspose (g : G) :
    iotaRef (α := α) (m := m) g * (iotaRef g)ᴴ =
      Matrix.diagonal fun x => if x.2 = refLink g then (1 : ℂ) else 0 := by
  ext ⟨a₁, h₁⟩ ⟨a₂, h₂⟩
  rw [Matrix.mul_apply]
  simp only [iotaRef, Matrix.conjTranspose_apply, Matrix.of_apply, Matrix.diagonal_apply]
  have ht : ∀ a : α,
      (if a₁ = a ∧ h₁ = refLink g then (1 : ℂ) else 0) *
        star (if a₂ = a ∧ h₂ = refLink g then (1 : ℂ) else 0) =
      if a = a₁ then (if a₁ = a₂ ∧ h₁ = refLink g ∧ h₂ = refLink g then 1 else 0) else 0 := by
    intro a
    by_cases ha : a = a₁
    · rw [ha]
      by_cases h1 : h₁ = refLink g
      · by_cases h2 : h₂ = refLink g
        · by_cases ha2 : a₁ = a₂
          · subst ha2; simp [h1, h2]
          · simp [h1, h2, ha2, Ne.symm ha2]
        · simp [h1, h2]
      · simp [h1]
    · simp [ha, Ne.symm ha]
  simp_rw [ht]
  simp only [Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  by_cases hp : (a₁, h₁) = (a₂, h₂)
  · cases hp; simp
  · have hnot : ¬ (a₁ = a₂ ∧ h₁ = refLink g ∧ h₂ = refLink g) := by
      rintro ⟨rfl, rfl, h2⟩; exact hp (Prod.ext rfl h2.symm)
    simp [hp, hnot]

private lemma gaussOp_conj_iotaRef (R : LocalUnitaryRep G α m) (g : G) (k : Cfg G m) :
    gaussOp R k * (iotaRef g * (iotaRef g)ᴴ) * (gaussOp R k)ᴴ =
      Matrix.diagonal fun x => if linkAct k (refLink g) = x.2 then (1 : ℂ) else 0 := by
  rw [iotaRef_mul_conjTranspose, gaussOp_conjTranspose]
  ext ⟨a₁, h₁⟩ ⟨a₂, h₂⟩
  rw [Matrix.mul_apply]
  simp only [Matrix.mul_apply, gaussOp, Matrix.diagonal_apply, Matrix.of_apply]
  have hmid_sum : ∀ y : α × Cfg G m,
      (∑ z : α × Cfg G m,
        (R.U k a₁ z.1 * (if linkAct k z.2 = h₁ then 1 else 0)) *
          (if z = y then (if z.2 = refLink g then (1 : ℂ) else 0) else 0)) =
      R.U k a₁ y.1 * (if linkAct k (refLink g) = h₁ ∧ y.2 = refLink g then 1 else 0) := by
    intro ⟨y1, y2⟩
    have ht : ∀ z : α × Cfg G m,
        (R.U k a₁ z.1 * (if linkAct k z.2 = h₁ then 1 else 0)) *
          (if z = (y1, y2) then (if z.2 = refLink g then (1 : ℂ) else 0) else 0) =
        if z = (y1, y2) then
          R.U k a₁ y1 * (if linkAct k (refLink g) = h₁ ∧ y2 = refLink g then 1 else 0)
        else 0 := by
      intro z
      by_cases hz : z = (y1, y2)
      · subst hz
        by_cases hy2 : y2 = refLink g
        · subst hy2; simp
        · simp [hy2]
      · simp [hz]
    simp_rw [ht]; simp
  simp_rw [hmid_sum]
  rw [Fintype.sum_prod_type]
  have hinner : ∀ a : α,
      ∑ h : Cfg G m,
        (R.U k a₁ a * (if linkAct k (refLink g) = h₁ ∧ h = refLink g then 1 else 0)) *
          (R.U (fun j => (k j)⁻¹) a a₂ * (if linkAct (fun j => (k j)⁻¹) h₂ = h then 1 else 0)) =
      R.U k a₁ a * R.U (fun j => (k j)⁻¹) a a₂ *
        (if linkAct k (refLink g) = h₁ ∧ linkAct k (refLink g) = h₂ then 1 else 0) := by
    intro a
    have ht : ∀ h : Cfg G m,
        (R.U k a₁ a * (if linkAct k (refLink g) = h₁ ∧ h = refLink g then 1 else 0)) *
          (R.U (fun j => (k j)⁻¹) a a₂ * (if linkAct (fun j => (k j)⁻¹) h₂ = h then 1 else 0)) =
        if h = refLink g then
          R.U k a₁ a * R.U (fun j => (k j)⁻¹) a a₂ *
            (if linkAct k (refLink g) = h₁ ∧ linkAct k (refLink g) = h₂ then 1 else 0)
        else 0 := by
      intro h
      by_cases hh : h = refLink g
      · subst hh
        simp only [← linkAct_eq_iff, and_true, ite_true]
        by_cases h1' : linkAct k (refLink g) = h₁
        · simp [h1']
        · simp [h1']
      · simp [hh]
    simp_rw [ht]; simp
  simp_rw [hinner, ← Finset.sum_mul, ← Matrix.mul_apply, ← R.map_mul]
  have hk1 : (fun j => k j * (k j)⁻¹) = fun _ => (1 : G) := by funext j; simp
  rw [hk1, R.map_one, Matrix.one_apply]
  by_cases hp : (a₁, h₁) = (a₂, h₂)
  · cases hp; simp
  · have hnot : ¬ (a₁ = a₂ ∧ linkAct k (refLink g) = h₁ ∧ linkAct k (refLink g) = h₂) := by
      rintro ⟨rfl, h1', h2'⟩; exact hp (Prod.ext rfl (h1'.symm.trans h2'))
    by_cases ha : a₁ = a₂
    · subst ha
      have hne : ¬ (linkAct k (refLink g) = h₁ ∧ linkAct k (refLink g) = h₂) :=
        fun h => hnot ⟨rfl, h⟩
      simp [hp, hne]
    · simp [hp, ha]

private lemma PGauss_comm_classProjExt (R : LocalUnitaryRep G α m) (g : G) :
    PGauss R * classProjExt g = classProjExt g * PGauss R := by
  simp only [PGauss, Matrix.smul_mul, Matrix.mul_smul, Matrix.sum_mul, Matrix.mul_sum]
  congr 1
  refine Finset.sum_congr rfl fun k _ => ?_
  ext ⟨a₁, h₁⟩ ⟨a₂, h₂⟩
  simp only [classProjExt, Matrix.mul_diagonal, Matrix.diagonal_mul, gaussOp, Matrix.of_apply]
  by_cases hact : linkAct k h₂ = h₁
  · subst hact
    have hconj : IsConj g (holonomy (linkAct k h₂)) ↔ IsConj g (holonomy h₂) := by
      rw [holonomy_linkAct]
      have hself : IsConj (holonomy h₂) (k 0 * holonomy h₂ * (k 0)⁻¹) :=
        isConj_iff.mpr ⟨k 0, rfl⟩
      exact ⟨fun h => h.trans hself.symm, fun h => h.trans hself⟩
    simp only [ite_true, mul_one, hconj]
    split_ifs <;> ring
  · simp only [hact, ite_false, mul_zero, zero_mul]

/-- **General Dual-Side Projector Identity in Sector Form (Arbitrary On-Site Unitary Rep)**:
`D_ext^(g) * (D_ext^(g))ᴴ = |C_G(g)| • (P_Gauss * (I_matter ⊗ Π_{[g]}) * P_Gauss)`. -/
theorem dualityExt_mul_conjTranspose_eq_classProj (R : LocalUnitaryRep G α m) (g : G) :
    dualityExt R g * (dualityExt R g)ᴴ =
      ((centralizerFinset g).card : ℂ) • (PGauss R * classProjExt g * PGauss R) := by
  have h1 : dualityExt R g * (dualityExt R g)ᴴ =
      ((Fintype.card G : ℂ) ^ (m + 1)) • (PGauss R * (iotaRef g * (iotaRef g)ᴴ) * PGauss R) := by
    simp only [dualityExt, Matrix.conjTranspose_smul, Matrix.conjTranspose_mul, PGauss_conjTranspose,
      Matrix.smul_mul, Matrix.mul_smul, smul_smul, Complex.star_def, Complex.conj_ofReal]
    rw [sqrt_card_mul_self]
    congr 1
    simp only [Matrix.mul_assoc]
  rw [h1]
  have hmid : ((Fintype.card G : ℂ) ^ (m + 1)) • (PGauss R * (iotaRef g * (iotaRef g)ᴴ) * PGauss R) =
      (∑ k : Cfg G m, gaussOp R k * (iotaRef g * (iotaRef g)ᴴ) * (gaussOp R k)ᴴ) * PGauss R := by
    have hPG : ((Fintype.card G : ℂ) ^ (m + 1)) • PGauss R = ∑ k : Cfg G m, gaussOp R k := by
      have hne : ((Fintype.card G : ℂ) ^ (m + 1)) ≠ 0 :=
        pow_ne_zero _ (Nat.cast_ne_zero.mpr Fintype.card_ne_zero)
      simp only [PGauss, smul_smul, mul_inv_cancel₀ hne, one_smul]
    calc ((Fintype.card G : ℂ) ^ (m + 1)) • (PGauss R * (iotaRef g * (iotaRef g)ᴴ) * PGauss R)
        = (((Fintype.card G : ℂ) ^ (m + 1)) • PGauss R) * (iotaRef g * (iotaRef g)ᴴ) * PGauss R := by
            simp only [Matrix.smul_mul]
      _ = (∑ k : Cfg G m, gaussOp R k) * (iotaRef g * (iotaRef g)ᴴ) * PGauss R := by rw [hPG]
      _ = ∑ k : Cfg G m, gaussOp R k * (iotaRef g * (iotaRef g)ᴴ) * PGauss R := by
            simp only [Matrix.sum_mul]
      _ = ∑ k : Cfg G m, gaussOp R k * (iotaRef g * (iotaRef g)ᴴ) * ((gaussOp R k)ᴴ * PGauss R) := by
            refine Finset.sum_congr rfl fun k _ => ?_
            rw [gaussOp_conjTranspose, gaussOp_mul_PGauss]
      _ = (∑ k : Cfg G m, gaussOp R k * (iotaRef g * (iotaRef g)ᴴ) * (gaussOp R k)ᴴ) * PGauss R := by
            simp only [Matrix.sum_mul, Matrix.mul_assoc]
  rw [hmid]
  have hsum_eq : ∑ k : Cfg G m, gaussOp R k * (iotaRef g * (iotaRef g)ᴴ) * (gaussOp R k)ᴴ =
      ((centralizerFinset g).card : ℂ) • classProjExt g := by
    simp_rw [gaussOp_conj_iotaRef]
    ext ⟨a₁, h₁⟩ ⟨a₂, h₂⟩
    simp only [Matrix.sum_apply, Matrix.smul_apply, classProjExt, Matrix.diagonal_apply, smul_eq_mul]
    by_cases hp : (a₁, h₁) = (a₂, h₂)
    · cases hp
      simp only [ite_true, mul_ite, mul_one, mul_zero]
      rw [Finset.sum_boole, linkAct_refLink_fiber_card]
    · simp [hp]
  rw [hsum_eq, Matrix.smul_mul]
  have hcomm := PGauss_comm_classProjExt R g
  calc ((centralizerFinset g).card : ℂ) • (classProjExt g * PGauss R)
      = ((centralizerFinset g).card : ℂ) • (classProjExt g * (PGauss R * PGauss R)) := by
          rw [PGauss_mul_self]
    _ = ((centralizerFinset g).card : ℂ) • ((classProjExt g * PGauss R) * PGauss R) := by
          rw [Matrix.mul_assoc]
    _ = ((centralizerFinset g).card : ℂ) • (PGauss R * classProjExt g * PGauss R) := by
          rw [← hcomm]

/-- **GENERAL MAIN THEOREM (Arbitrary Finite Group, Arbitrary Length `m+1`, Arbitrary Unitary Rep — Forward Orientation)**:
`D_ext^(g) * (D_ext^(g))ᴴ = ∑_i star (χᵢ(g)) • (P_Gauss * Õ_ext,i^(+) * P_Gauss)`. -/
theorem dualityExt_mul_conjTranspose_eq_sum_wilsonFwd (W : WedderburnSystem G)
    (R : LocalUnitaryRep G α m) (g : G) :
    dualityExt R g * (dualityExt R g)ᴴ =
      ∑ i : Fin W.r, star (W.irrepChar i g) • (PGauss R * wilsonExtFwd W i * PGauss R) := by
  rw [dualityExt_mul_conjTranspose_eq_classProj]
  have hdiag : ((centralizerFinset g).card : ℂ) • classProjExt (α := α) (m := m) g =
      ∑ i : Fin W.r, star (W.irrepChar i g) • wilsonExtFwd W i := by
    ext x y
    simp only [Matrix.sum_apply, Matrix.smul_apply, classProjExt, wilsonExtFwd,
      Matrix.diagonal_apply, smul_eq_mul]
    by_cases hxy : x = y
    · subst hxy
      simp only [ite_true, mul_ite, mul_one, mul_zero]
      exact (W.schur_second_orthogonality_conj g (holonomy x.2)).symm
    · simp [hxy]
  calc ((centralizerFinset g).card : ℂ) • (PGauss R * classProjExt g * PGauss R)
      = PGauss R * (((centralizerFinset g).card : ℂ) • classProjExt g) * PGauss R := by
          simp only [Matrix.mul_smul, Matrix.smul_mul]
    _ = PGauss R * (∑ i : Fin W.r, star (W.irrepChar i g) • wilsonExtFwd W i) * PGauss R := by
          rw [hdiag]
    _ = ∑ i : Fin W.r, star (W.irrepChar i g) • (PGauss R * wilsonExtFwd W i * PGauss R) := by
          simp only [Matrix.mul_sum, Matrix.sum_mul, Matrix.mul_smul, Matrix.smul_mul]

/-- **GENERAL MAIN THEOREM (Arbitrary Finite Group, Arbitrary Length `m+1`, Arbitrary Unitary Rep — Backward Orientation)**:
`D_ext^(g) * (D_ext^(g))ᴴ = ∑_i χᵢ(g) • (P_Gauss * Õ_ext,i^(-) * P_Gauss)`. -/
theorem dualityExt_mul_conjTranspose_eq_sum_wilsonBwd (W : WedderburnSystem G)
    (R : LocalUnitaryRep G α m) (g : G) :
    dualityExt R g * (dualityExt R g)ᴴ =
      ∑ i : Fin W.r, W.irrepChar i g • (PGauss R * wilsonExtBwd W i * PGauss R) := by
  rw [dualityExt_mul_conjTranspose_eq_classProj]
  have hdiag : ((centralizerFinset g).card : ℂ) • classProjExt (α := α) (m := m) g =
      ∑ i : Fin W.r, W.irrepChar i g • wilsonExtBwd W i := by
    ext x y
    simp only [Matrix.sum_apply, Matrix.smul_apply, classProjExt, wilsonExtBwd,
      Matrix.diagonal_apply, smul_eq_mul]
    by_cases hxy : x = y
    · subst hxy
      simp only [ite_true, mul_ite, mul_one, mul_zero]
      exact (W.schur_second_orthogonality g (holonomy x.2)).symm
    · simp [hxy]
  calc ((centralizerFinset g).card : ℂ) • (PGauss R * classProjExt g * PGauss R)
      = PGauss R * (((centralizerFinset g).card : ℂ) • classProjExt g) * PGauss R := by
          simp only [Matrix.mul_smul, Matrix.smul_mul]
    _ = PGauss R * (∑ i : Fin W.r, W.irrepChar i g • wilsonExtBwd W i) * PGauss R := by
          rw [hdiag]
    _ = ∑ i : Fin W.r, W.irrepChar i g • (PGauss R * wilsonExtBwd W i * PGauss R) := by
          simp only [Matrix.mul_sum, Matrix.sum_mul, Matrix.mul_smul, Matrix.smul_mul]

end GeneralGaussLaw

/-! ## Part D: Axiomatic Equivalence Theorem (Conjecture 1 ↔ Conjecture 2) & Concrete Witnesses -/

section AxiomaticEquivalence

variable {ι₁ ι₂ : Type*} [Fintype ι₁] [DecidableEq ι₁] [Fintype ι₂] [DecidableEq ι₂]

omit [DecidableEq ι₁] [DecidableEq ι₂] in
private lemma matrix_eq_zero_of_conjTranspose_mul_self_trace_zero
    (A : Matrix ι₂ ι₁ ℂ) (htr : (Aᴴ * A).trace = 0) : A = 0 := by
  have hre : ∑ j : ι₁, ∑ i : ι₂, ((A i j).re ^ 2 + (A i j).im ^ 2) = 0 := by
    have h := congrArg Complex.re htr
    simp only [Matrix.trace, Matrix.diag, Matrix.mul_apply, Matrix.conjTranspose_apply,
      Complex.re_sum, Complex.mul_re, Complex.star_def, Complex.conj_re, Complex.conj_im,
      neg_mul, sub_neg_eq_add, Complex.zero_re] at h
    simpa [sq] using h
  ext i j
  have hj : ∑ i' : ι₂, ((A i' j).re ^ 2 + (A i' j).im ^ 2) = 0 :=
    (Finset.sum_eq_zero_iff_of_nonneg (fun j' _ =>
      Finset.sum_nonneg fun i' _ => by positivity)).mp hre j (Finset.mem_univ j)
  have hij : (A i j).re ^ 2 + (A i j).im ^ 2 = 0 :=
    (Finset.sum_eq_zero_iff_of_nonneg (fun i' _ => by positivity)).mp hj i (Finset.mem_univ i)
  have h1 : (A i j).re = 0 := by nlinarith
  have h2 : (A i j).im = 0 := by nlinarith
  exact Complex.ext h1 h2

omit [DecidableEq ι₂] in
/-- **Axiomatic Equivalence Theorem (Conjecture 1 ↔ Conjecture 2)**:
Given any operator `D : ℂ^{ι₁} → ℂ^{ι₂}`, a positive integer `k > 0` (e.g. `k = |C_G(g)|`),
and orthogonal projectors `P₀` on `ℂ^{ι₁}` and `P₁` on `ℂ^{ι₂}` such that `Dᴴ * D = k • P₀`
and `P₁ * D = D` (twisted strong symmetry), we have:
`D * Dᴴ = k • P₁ ↔ P₀.trace = P₁.trace` (i.e., `dim ℋ_g^{1} = dim ℋ̃^{[g]}`). -/
theorem projector_eq_iff_trace_eq (D : Matrix ι₂ ι₁ ℂ) (k : ℕ) (hk : 0 < k)
    (P₀ : Matrix ι₁ ι₁ ℂ) (hP₀_herm : P₀ᴴ = P₀) (hP₀_idem : P₀ * P₀ = P₀)
    (P₁ : Matrix ι₂ ι₂ ℂ) (hP₁_herm : P₁ᴴ = P₁) (hP₁_idem : P₁ * P₁ = P₁)
    (hDdagD : Dᴴ * D = (k : ℂ) • P₀) (hsym : P₁ * D = D) :
    D * Dᴴ = (k : ℂ) • P₁ ↔ P₀.trace = P₁.trace := by
  have hk_ne : (k : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr (Nat.ne_of_gt hk)
  constructor
  · intro hDDdag
    have htr : (D * Dᴴ).trace = (Dᴴ * D).trace := Matrix.trace_mul_comm D Dᴴ
    rw [hDDdag, hDdagD, Matrix.trace_smul, Matrix.trace_smul, smul_eq_mul, smul_eq_mul] at htr
    exact (mul_left_cancel₀ hk_ne htr).symm
  · intro htr_eq
    have hDP₀ : D * P₀ = D := by
      have hzero : ((D * (1 - P₀))ᴴ * (D * (1 - P₀))).trace = 0 := by
        have hprod : (D * (1 - P₀))ᴴ * (D * (1 - P₀)) = 0 := by
          rw [Matrix.conjTranspose_mul, Matrix.conjTranspose_sub, Matrix.conjTranspose_one, hP₀_herm]
          calc (1 - P₀) * Dᴴ * (D * (1 - P₀))
              = (1 - P₀) * (Dᴴ * D) * (1 - P₀) := by simp only [Matrix.mul_assoc]
            _ = (1 - P₀) * ((k : ℂ) • P₀) * (1 - P₀) := by rw [hDdagD]
            _ = (k : ℂ) • ((1 - P₀) * P₀ * (1 - P₀)) := by simp only [Matrix.mul_smul, Matrix.smul_mul]
            _ = 0 := by rw [Matrix.sub_mul, Matrix.one_mul, hP₀_idem, sub_self, Matrix.zero_mul, smul_zero]
        rw [hprod, Matrix.trace_zero]
      have hsub := matrix_eq_zero_of_conjTranspose_mul_self_trace_zero (D * (1 - P₀)) hzero
      rw [Matrix.mul_sub, Matrix.mul_one, sub_eq_zero] at hsub
      exact hsub.symm
    let Q : Matrix ι₂ ι₂ ℂ := (k : ℂ)⁻¹ • (D * Dᴴ)
    have hQ_herm : Qᴴ = Q := by
      simp [Q, Matrix.conjTranspose_smul, Matrix.conjTranspose_mul]
    have hQ_idem : Q * Q = Q := by
      simp only [Q, Matrix.smul_mul, Matrix.mul_smul, smul_smul]
      calc ((k : ℂ)⁻¹ * (k : ℂ)⁻¹) • (D * Dᴴ * (D * Dᴴ))
          = ((k : ℂ)⁻¹ * (k : ℂ)⁻¹) • (D * (Dᴴ * D) * Dᴴ) := by simp only [Matrix.mul_assoc]
        _ = ((k : ℂ)⁻¹ * (k : ℂ)⁻¹) • (D * ((k : ℂ) • P₀) * Dᴴ) := by rw [hDdagD]
        _ = ((k : ℂ)⁻¹ * (k : ℂ)⁻¹ * (k : ℂ)) • ((D * P₀) * Dᴴ) := by
            simp only [Matrix.mul_smul, Matrix.smul_mul, smul_smul]
        _ = (k : ℂ)⁻¹ • (D * Dᴴ) := by
            rw [hDP₀, mul_assoc, inv_mul_cancel₀ hk_ne, mul_one]
    have hP₁Q : P₁ * Q = Q := by
      simp only [Q, Matrix.mul_smul, ← Matrix.mul_assoc, hsym]
    have hQP₁ : Q * P₁ = Q := by
      have h := congrArg Matrix.conjTranspose hP₁Q
      rw [Matrix.conjTranspose_mul, hQ_herm, hP₁_herm] at h
      exact h
    let R : Matrix ι₂ ι₂ ℂ := P₁ - Q
    have hR_herm : Rᴴ = R := by simp [R, Matrix.conjTranspose_sub, hP₁_herm, hQ_herm]
    have hR_idem : R * R = R := by
      simp only [R, Matrix.sub_mul, Matrix.mul_sub, hP₁_idem, hP₁Q, hQP₁, hQ_idem]
      abel
    have hQ_tr : Q.trace = P₀.trace := by
      simp only [Q, Matrix.trace_smul, smul_eq_mul]
      rw [Matrix.trace_mul_comm, hDdagD, Matrix.trace_smul, smul_eq_mul, ← mul_assoc,
        inv_mul_cancel₀ hk_ne, one_mul]
    have hR_tr0 : (Rᴴ * R).trace = 0 := by
      rw [hR_herm, hR_idem]
      simp [R, Matrix.trace_sub, hQ_tr, htr_eq]
    have hR0 : R = 0 := matrix_eq_zero_of_conjTranspose_mul_self_trace_zero R hR_tr0
    have hQeq : Q = P₁ := (sub_eq_zero.mp hR0).symm
    calc D * Dᴴ = (k : ℂ) • Q := by simp [Q, smul_smul, mul_inv_cancel₀ hk_ne]
      _ = (k : ℂ) • P₁ := by rw [hQeq]

end AxiomaticEquivalence

/-! ## Explicit Complex-Character Obstruction Witnesses (`G = ℤ₃, ℤ₄`) -/

theorem zmod3_generator_not_real :
    ¬ IsConj (Multiplicative.ofAdd (1 : ZMod 3)) (Multiplicative.ofAdd (1 : ZMod 3))⁻¹ := by
  intro h
  obtain ⟨u, hu⟩ := isConj_iff.mp h
  have : Multiplicative.ofAdd (1 : ZMod 3) = (Multiplicative.ofAdd (1 : ZMod 3))⁻¹ := by
    simpa [mul_comm, mul_assoc] using hu
  exact (by decide : (1 : ZMod 3) ≠ -1) (by simpa using congrArg Multiplicative.toAdd this)

theorem zmod4_generator_not_real :
    ¬ IsConj (Multiplicative.ofAdd (1 : ZMod 4)) (Multiplicative.ofAdd (1 : ZMod 4))⁻¹ := by
  intro h
  obtain ⟨u, hu⟩ := isConj_iff.mp h
  have : Multiplicative.ofAdd (1 : ZMod 4) = (Multiplicative.ofAdd (1 : ZMod 4))⁻¹ := by
    simpa [mul_comm, mul_assoc] using hu
  exact (by decide : (1 : ZMod 4) ≠ -1) (by simpa using congrArg Multiplicative.toAdd this)

/-- For `G = ℤ₃` and ANY chain length `L = m + 1 ≥ 1`, the literal unconjugated forward
formula fails at the generator `g = 1`. -/
theorem zmod3_unconjugated_fwd_ne (W : WedderburnSystem (Multiplicative (ZMod 3))) (m : ℕ) :
    ∑ i : Fin W.r,
      W.irrepChar i (Multiplicative.ofAdd (1 : ZMod 3)) • wilsonFwd (m := m) W i ≠
      dualityOp (Multiplicative.ofAdd (1 : ZMod 3)) *
        (dualityOp (Multiplicative.ofAdd (1 : ZMod 3)))ᴴ := by
  intro h
  exact zmod3_generator_not_real ((unconjugated_fwd_eq_iff_isConj_inv W _).mp h)

/-- For `G = ℤ₄` and ANY chain length `L = m + 1 ≥ 1`, the literal unconjugated forward
formula fails at the generator `g = 1`. -/
theorem zmod4_unconjugated_fwd_ne (W : WedderburnSystem (Multiplicative (ZMod 4))) (m : ℕ) :
    ∑ i : Fin W.r,
      W.irrepChar i (Multiplicative.ofAdd (1 : ZMod 4)) • wilsonFwd (m := m) W i ≠
      dualityOp (Multiplicative.ofAdd (1 : ZMod 4)) *
        (dualityOp (Multiplicative.ofAdd (1 : ZMod 4)))ᴴ := by
  intro h
  exact zmod4_generator_not_real ((unconjugated_fwd_eq_iff_isConj_inv W _).mp h)

end TwistedGauging

#print axioms TwistedGauging.exists_wedderburnSystem
#print axioms TwistedGauging.WedderburnSystem.schur_first_orthogonality
#print axioms TwistedGauging.WedderburnSystem.schur_second_orthogonality
#print axioms TwistedGauging.dualityOp_intertwines
#print axioms TwistedGauging.dualityOp_conjTranspose_mul_self
#print axioms TwistedGauging.dualityOp_mul_conjTranspose_eq_sum_wilsonFwd
#print axioms TwistedGauging.dualityOp_mul_conjTranspose_eq_sum_wilsonBwd
#print axioms TwistedGauging.unconjugated_fwd_eq_iff_isConj_inv
#print axioms TwistedGauging.unconjugated_fwd_orthogonal_of_not_real
#print axioms TwistedGauging.sum_dualityOp_mul_conjTranspose
#print axioms TwistedGauging.dualityExt_conjTranspose_mul_self
#print axioms TwistedGauging.dualityExt_mul_conjTranspose_eq_sum_wilsonFwd
#print axioms TwistedGauging.dualityExt_mul_conjTranspose_eq_sum_wilsonBwd
#print axioms TwistedGauging.projector_eq_iff_trace_eq
#print axioms TwistedGauging.zmod3_unconjugated_fwd_ne
#print axioms TwistedGauging.zmod4_unconjugated_fwd_ne
