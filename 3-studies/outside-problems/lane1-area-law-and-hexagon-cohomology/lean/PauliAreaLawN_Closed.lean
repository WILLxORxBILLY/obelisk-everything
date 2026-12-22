import Mathlib.Analysis.Complex.Basic
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Data.ZMod.Basic
import Mathlib.Algebra.Field.ZMod
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.Dimension.DivisionRing
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp

/-!
# End-to-End Pauli Stabiliser Reduction and Area Law for Every Number of Cells

Ports `ObeliskV6.Analysis.Information.AreaLawN` and `ObeliskV6.Analysis.Information.StabiliserReduction`
with targeted Mathlib imports (so compilation stays well under `-M 4096`) and closes the complete
`ObeliskV6.Analysis.Information.PauliAreaLawN` formalisation for **every** `n : ℕ` and **every**
isotropic subspace `L ≤ (Fin n → ZMod 2 × ZMod 2)`:

1. `pauliWord_trace_eq_zero`: every nonzero `n`-cell Pauli word `v : V n` (`v ≠ 0`) has matrix
   trace `0` on `Fin n → Bool`, while `pauliWord n 0 = 1` has trace `2 ^ n`.
2. `partialTrace_pauliWord_mem` and `partialTrace_pauliWord_not_mem`: for every cut `A ⊆ Fin n`,
   the partial trace over `Aᶜ` sends `pauliWord n v` to `(2 : ℂ) ^ (Aᶜ).card • pauliSubWord A v`
   when `v ∈ AreaLawN.U n A`, and to `0` when `v ∉ AreaLawN.U n A`.
3. `stabiliser_proj_idem_trace`, `stabiliser_reduced_proj`, and `stabiliser_cut_ranks_eq`:
   for any signed stabiliser representation of `L ≤ V n`, the group projector `P_L` is idempotent
   of trace `2 ^ n / |L| = 2 ^ (n − dim L)` (`= 1` when `L` is Lagrangian, `dim L = n`), and its
   partial trace onto `A` is `((2 : ℂ) ^ (Aᶜ).card * |L_A| / |L|) • P_{L_A}`, whose support
   projector `P_{L_A}` has trace `2 ^ (|A| − dim L_A)`, equal on `A` and `Aᶜ` whenever `L` is
   Lagrangian (`|A| − dim L_A = |Aᶜ| − dim L_{Aᶜ}`).
4. `isotropicSignedStabiliser` and `isotropic_nonempty_signedStabiliser`: every isotropic subspace
   `L ≤ V n` constructively admits an explicit signed stabiliser homomorphism
   `Multiplicative L →* Matrix (Fin n → Bool) (Fin n → Bool) ℂ`, built from a `ZMod 2`-basis of
   pairwise commuting Hermitian Pauli involutions.
-/

set_option autoImplicit false

/-! ## Part I. Symplectic Phase Space `V n` and Cut Dimension Area Law (`AreaLawN`) -/

namespace ObeliskV6.Analysis.Information.AreaLawN

open Module LinearMap LinearMap.BilinForm

variable (n : ℕ)

/-- The words on `n` cells, up to sign: `(aᵢ, bᵢ) ∈ ZMod 2 × ZMod 2` per cell `i : Fin n`. -/
abbrev V := Fin n → ZMod 2 × ZMod 2

/-- The binary symplectic form `ω(v, w) = ∑ i, (aᵢ b'ᵢ + bᵢ a'ᵢ)` on `V n`. -/
def omega : LinearMap.BilinForm (ZMod 2) (V n) :=
  LinearMap.mk₂ (ZMod 2) (fun v w => ∑ i, ((v i).1 * (w i).2 + (v i).2 * (w i).1))
    (fun _ _ _ => by
      simp only [Pi.add_apply, Prod.fst_add, Prod.snd_add, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun _ _ => by ring)
    (fun _ _ _ => by
      simp only [Pi.smul_apply, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Finset.mul_sum]
      exact Finset.sum_congr rfl fun _ _ => by ring)
    (fun _ _ _ => by
      simp only [Pi.add_apply, Prod.fst_add, Prod.snd_add, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun _ _ => by ring)
    (fun _ _ _ => by
      simp only [Pi.smul_apply, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Finset.mul_sum]
      exact Finset.sum_congr rfl fun _ _ => by ring)

theorem omega_apply (v w : V n) :
    omega n v w = ∑ i, ((v i).1 * (w i).2 + (v i).2 * (w i).1) := rfl

theorem omega_single_fst (v : V n) (i : Fin n) :
    omega n v (Pi.single i ((1, 0) : ZMod 2 × ZMod 2)) = (v i).2 := by
  rw [omega_apply, Finset.sum_eq_single i]
  · simp
  · intro j _ hj; simp [hj]
  · simp

theorem omega_single_snd (v : V n) (i : Fin n) :
    omega n v (Pi.single i ((0, 1) : ZMod 2 × ZMod 2)) = (v i).1 := by
  rw [omega_apply, Finset.sum_eq_single i]
  · simp
  · intro j _ hj; simp [hj]
  · simp

theorem omega_sepLeft (v : V n) (hv : ∀ w, omega n v w = 0) : v = 0 := by
  funext i
  have h1 := hv (Pi.single i ((1, 0) : ZMod 2 × ZMod 2))
  have h2 := hv (Pi.single i ((0, 1) : ZMod 2 × ZMod 2))
  rw [omega_single_fst] at h1
  rw [omega_single_snd] at h2
  exact Prod.ext h2 h1

theorem omega_refl : (omega n).IsRefl := by
  intro v w h
  rw [omega_apply] at h ⊢
  rw [← h]; exact Finset.sum_congr rfl fun _ _ => by ring

theorem omega_nondegenerate : (omega n).Nondegenerate :=
  ⟨fun v hv => omega_sepLeft n v hv,
    fun w hw => omega_sepLeft n w (fun v => omega_refl n _ _ (hw v))⟩

/-- Words supported on the cells of `S ⊆ Fin n`. -/
def U (S : Finset (Fin n)) : Submodule (ZMod 2) (V n) where
  carrier := {v | ∀ i, i ∉ S → v i = 0}
  add_mem' := fun ha hb i hi => by simp [ha i hi, hb i hi]
  zero_mem' := fun _ _ => rfl
  smul_mem' := fun _ _ hv i hi => by simp [hv i hi]

/-- Restriction to the cells outside `S`. -/
def restrictOut (S : Finset (Fin n)) :
    V n →ₗ[ZMod 2] ((↑(Sᶜ : Finset (Fin n)) : Set (Fin n)) → ZMod 2 × ZMod 2) :=
  LinearMap.funLeft (ZMod 2) (ZMod 2 × ZMod 2) Subtype.val

theorem U_eq_ker (S : Finset (Fin n)) : U n S = LinearMap.ker (restrictOut n S) := by
  ext v
  simp only [U, Submodule.mem_mk, AddSubmonoid.mem_mk, AddSubsemigroup.mem_mk, Set.mem_ofPred_eq,
    LinearMap.mem_ker, restrictOut]
  constructor
  · intro h; funext ⟨i, hi⟩
    simp only [LinearMap.funLeft_apply, Pi.zero_apply]
    exact h i (by simpa using hi)
  · intro h i hi
    have := congrFun h ⟨i, by simpa using hi⟩
    simpa using this

theorem finrank_V : finrank (ZMod 2) (V n) = 2 * n := by
  rw [Module.finrank_pi_fintype]
  simp [Module.finrank_prod, Module.finrank_self]; ring

theorem finrank_U (S : Finset (Fin n)) : finrank (ZMod 2) (U n S) = 2 * S.card := by
  have hsurj : Function.Surjective (restrictOut n S) :=
    LinearMap.funLeft_surjective_of_injective _ _ _ Subtype.val_injective
  have hrk := LinearMap.finrank_range_add_finrank_ker (restrictOut n S)
  rw [LinearMap.range_eq_top.mpr hsurj, finrank_top, ← U_eq_ker] at hrk
  have hout : finrank (ZMod 2) ((↑(Sᶜ : Finset (Fin n)) : Set (Fin n)) → ZMod 2 × ZMod 2) =
      2 * (Sᶜ).card := by
    rw [Module.finrank_pi_fintype]
    simp [Module.finrank_prod, Module.finrank_self]; ring
  rw [hout, finrank_V] at hrk
  have hc : (Sᶜ).card + S.card = n := by
    rw [Finset.card_compl, Fintype.card_fin]; have := Finset.card_le_univ S; simp at this; omega
  omega

/-- `U_{Sᶜ}^⊥ = U_S`. -/
theorem orth_U (S : Finset (Fin n)) : (omega n).orthogonal (U n Sᶜ) = U n S := by
  ext v
  rw [LinearMap.BilinForm.mem_orthogonal_iff]
  constructor
  · intro h i hi
    have h1 := h (Pi.single i ((1, 0) : ZMod 2 × ZMod 2)) (fun j hj => by
      by_cases e : j = i
      · subst e; simp at hj; exact absurd hj hi
      · simp [e])
    have h2 := h (Pi.single i ((0, 1) : ZMod 2 × ZMod 2)) (fun j hj => by
      by_cases e : j = i
      · subst e; simp at hj; exact absurd hj hi
      · simp [e])
    have h1' : omega n v (Pi.single i ((1, 0) : ZMod 2 × ZMod 2)) = 0 := omega_refl n _ _ h1
    have h2' : omega n v (Pi.single i ((0, 1) : ZMod 2 × ZMod 2)) = 0 := omega_refl n _ _ h2
    rw [omega_single_fst] at h1'
    rw [omega_single_snd] at h2'
    exact Prod.ext h2' h1'
  · intro hv w hw
    show omega n w v = 0
    rw [omega_apply]
    refine Finset.sum_eq_zero fun i _ => ?_
    by_cases hi : i ∈ S
    · have : w i = 0 := hw i (by simpa using hi)
      simp [this]
    · have : v i = 0 := hv i hi
      simp [this]

variable {n}

/-- An isotropic subspace of half dimension is its own orthogonal. -/
theorem lagrangian_orth {L : Submodule (ZMod 2) (V n)} (hiso : ∀ v ∈ L, ∀ w ∈ L, omega n v w = 0)
    (hdim : finrank (ZMod 2) L = n) : (omega n).orthogonal L = L := by
  have hle : L ≤ (omega n).orthogonal L := fun w hw v hv => hiso v hv w hw
  have hfin : finrank (ZMod 2) ((omega n).orthogonal L) = n := by
    rw [finrank_orthogonal (omega_nondegenerate n), finrank_V, hdim]; omega
  exact (Submodule.eq_of_le_of_finrank_eq hle (by rw [hdim, hfin])).symm

theorem orth_sup (P Q : Submodule (ZMod 2) (V n)) :
    (omega n).orthogonal (P ⊔ Q) = (omega n).orthogonal P ⊓ (omega n).orthogonal Q := by
  ext x
  simp only [Submodule.mem_inf, LinearMap.BilinForm.mem_orthogonal_iff]
  constructor
  · intro h
    exact ⟨fun y hy => h y (Submodule.mem_sup_left hy),
      fun y hy => h y (Submodule.mem_sup_right hy)⟩
  · rintro ⟨h1, h2⟩ y hy
    obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.mp hy
    show omega n (a + b) x = 0
    rw [map_add, LinearMap.add_apply]
    rw [show omega n a x = 0 from h1 a ha, show omega n b x = 0 from h2 b hb, add_zero]

/-- **The symplectic dimension area law:** `|A| − dim L_A = |Aᶜ| − dim L_{Aᶜ}`. -/
theorem area_law {L : Submodule (ZMod 2) (V n)} (hiso : ∀ v ∈ L, ∀ w ∈ L, omega n v w = 0)
    (hdim : finrank (ZMod 2) L = n) (A : Finset (Fin n)) :
    (A.card : ℤ) - finrank (ZMod 2) (L ⊓ U n A : Submodule (ZMod 2) (V n)) =
      ((Aᶜ).card : ℤ) - finrank (ZMod 2) (L ⊓ U n Aᶜ : Submodule (ZMod 2) (V n)) := by
  have horth : (omega n).orthogonal (L ⊔ U n Aᶜ) = L ⊓ U n A := by
    rw [orth_sup, lagrangian_orth hiso hdim, orth_U]
  have h1 := finrank_orthogonal (omega_nondegenerate n) (L ⊔ U n Aᶜ)
  rw [horth, finrank_V] at h1
  have h2 := Submodule.finrank_sup_add_finrank_inf_eq L (U n Aᶜ)
  rw [hdim, finrank_U] at h2
  have hle : finrank (ZMod 2) (L ⊔ U n Aᶜ : Submodule (ZMod 2) (V n)) ≤ 2 * n := by
    rw [← finrank_V n]; exact Submodule.finrank_le _
  have hc : (Aᶜ).card + A.card = n := by
    rw [Finset.card_compl, Fintype.card_fin]; have := Finset.card_le_univ A; simp at this; omega
  omega

/-- `2(|A| − dim L_A) = dim L − dim L_A − dim L_{Aᶜ}`: half the crossing words. -/
theorem area_law_half {L : Submodule (ZMod 2) (V n)} (hiso : ∀ v ∈ L, ∀ w ∈ L, omega n v w = 0)
    (hdim : finrank (ZMod 2) L = n) (A : Finset (Fin n)) :
    2 * ((A.card : ℤ) - finrank (ZMod 2) (L ⊓ U n A : Submodule (ZMod 2) (V n))) =
      (finrank (ZMod 2) L : ℤ) - finrank (ZMod 2) (L ⊓ U n A : Submodule (ZMod 2) (V n)) -
        finrank (ZMod 2) (L ⊓ U n Aᶜ : Submodule (ZMod 2) (V n)) := by
  have h := area_law hiso hdim A
  have hc : (Aᶜ).card + A.card = n := by
    rw [Finset.card_compl, Fintype.card_fin]; have := Finset.card_le_univ A; simp at this; omega
  rw [hdim]
  omega

end ObeliskV6.Analysis.Information.AreaLawN

/-! ## Part II. Finite Abelian Group Projector Reduction (`StabiliserReduction`) -/

namespace ObeliskV6.Analysis.Information.StabiliserReduction

open Matrix

/-- The group projector `|G|⁻¹ ∑ g, ρ(g)`. -/
noncomputable def proj {K : Type*} [Field K] {ι : Type*} [Fintype ι] [DecidableEq ι]
    {G : Type*} [CommGroup G] [Fintype G] (ρ : G →* Matrix ι ι K) : Matrix ι ι K :=
  ((Fintype.card G : K)⁻¹) • ∑ g, ρ g

theorem sum_mul_sum {K : Type*} [Field K] {ι : Type*} [Fintype ι] [DecidableEq ι]
    {G : Type*} [CommGroup G] [Fintype G] (ρ : G →* Matrix ι ι K) :
    (∑ g, ρ g) * (∑ h, ρ h) = (Fintype.card G : K) • ∑ k, ρ k := by
  rw [Finset.sum_mul]
  have : ∀ g, ρ g * ∑ h, ρ h = ∑ k, ρ k := by
    intro g
    rw [Finset.mul_sum]
    simp_rw [← map_mul]
    exact Fintype.sum_equiv (Equiv.mulLeft g) _ _ (fun _ => rfl)
  rw [Finset.sum_congr rfl (fun g _ => this g), Finset.sum_const, Finset.card_univ,
    ← Nat.cast_smul_eq_nsmul K]

/-- **The group projector is idempotent.** -/
theorem proj_idem {K : Type*} [Field K] [CharZero K] {ι : Type*} [Fintype ι] [DecidableEq ι]
    {G : Type*} [CommGroup G] [Fintype G] (ρ : G →* Matrix ι ι K) :
    proj ρ * proj ρ = proj ρ := by
  unfold proj
  rw [smul_mul_smul_comm, sum_mul_sum, smul_smul]
  have hG : (Fintype.card G : K) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  congr 1
  field_simp

/-- **Its trace is `dim / |G|`** when nontrivial elements are traceless. -/
theorem trace_proj {K : Type*} [Field K] {ι : Type*} [Fintype ι] [DecidableEq ι]
    {G : Type*} [CommGroup G] [Fintype G] (ρ : G →* Matrix ι ι K)
    (htr : ∀ g, g ≠ 1 → (ρ g).trace = 0) :
    (proj ρ).trace = (Fintype.card ι : K) / Fintype.card G := by
  unfold proj
  rw [trace_smul, trace_sum, Finset.sum_eq_single (1 : G) (fun g _ hg => htr g hg) (by simp),
    map_one, trace_one, smul_eq_mul]
  ring

/-- **The reduction:** a partial trace keeping subgroup `H` sends `P_G` to `(c |H| / |G|) P_H`. -/
theorem reduce_proj {K : Type*} [Field K] [CharZero K] {ι : Type*} [Fintype ι] [DecidableEq ι]
    {G : Type*} [CommGroup G] [Fintype G] {κ : Type*} [Fintype κ] [DecidableEq κ]
    (ρ : G →* Matrix ι ι K) (H : Subgroup G) [Fintype H]
    (σ : H →* Matrix κ κ K) (τ : Matrix ι ι K →ₗ[K] Matrix κ κ K) (c : K)
    (hin : ∀ h : H, τ (ρ h) = c • σ h) (hout : ∀ g, g ∉ H → τ (ρ g) = 0) :
    τ (proj ρ) = (c * Fintype.card H / Fintype.card G) • proj σ := by
  classical
  unfold proj
  rw [map_smul, map_sum]
  have hsplit : ∑ g, τ (ρ g) = ∑ h : H, τ (ρ h) := by
    rw [← Finset.sum_subset (Finset.subset_univ (Finset.univ.filter (· ∈ H)))
      (fun g _ hg => by
        simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hg
        exact hout g hg)]
    rw [Finset.sum_subtype (Finset.univ.filter (· ∈ H)) (p := (· ∈ H)) (fun _ => by simp)]
  rw [hsplit, Finset.sum_congr rfl (fun h _ => hin h), ← Finset.smul_sum, smul_smul, smul_smul]
  have hH : (Fintype.card H : K) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  congr 1
  field_simp

end ObeliskV6.Analysis.Information.StabiliserReduction

/-! ## Part III. Complete `n`-Cell Pauli Algebra, Constructive Basis Lift & End-to-End Area Law -/

namespace ObeliskV6.Analysis.Information.PauliAreaLawN

open Matrix Complex
open ObeliskV6.Analysis.Information.AreaLawN
open ObeliskV6.Analysis.Information.StabiliserReduction

noncomputable section

/-! ### 1. Single-cell and `n`-cell Pauli word matrices -/

lemma zmod2_cases (a : ZMod 2) : a = 0 ∨ a = 1 := by
  revert a; decide

@[simp] lemma zmod2_val_one : (1 : ZMod 2).val = 1 := rfl

@[simp] lemma zmod2_one_add_one : (1 : ZMod 2) + 1 = 0 := rfl

/-- Single-cell Hermitian Pauli matrix entries indexed by `(a, b) : ZMod 2 × ZMod 2`:
`(0, 0) ↦ I`, `(1, 0) ↦ X`, `(0, 1) ↦ Z`, `(1, 1) ↦ Y`. -/
def pauli1Entry (p : ZMod 2 × ZMod 2) (x y : Bool) : ℂ :=
  match p.1.val, p.2.val with
  | 0, 0 => if x = y then 1 else 0
  | 1, 0 => if (!x) = y then 1 else 0
  | 0, 1 => if x = y then (if x then -1 else 1) else 0
  | _, _ => if (!x) = y then (if x then Complex.I else -Complex.I) else 0

/-- Single-cell Hermitian Pauli matrix indexed by `(a, b) : ZMod 2 × ZMod 2`. -/
def pauli1 (p : ZMod 2 × ZMod 2) : Matrix Bool Bool ℂ :=
  Matrix.of (pauli1Entry p)

@[simp] theorem pauli1_apply (p : ZMod 2 × ZMod 2) (x y : Bool) :
    pauli1 p x y = pauli1Entry p x y := rfl

theorem pauli1_zero : pauli1 (0, 0) = (1 : Matrix Bool Bool ℂ) := by
  ext x y; cases x <;> cases y <;> rfl

theorem pauli1Entry_zero (x y : Bool) :
    pauli1Entry 0 x y = if x = y then 1 else 0 := rfl

theorem pauli1_trace_zero_iff (p : ZMod 2 × ZMod 2) :
    (pauli1 p).trace = if p = 0 then 2 else 0 := by
  rcases p with ⟨a, b⟩
  rcases zmod2_cases a with rfl | rfl <;> rcases zmod2_cases b with rfl | rfl
  · simp [Matrix.trace, pauli1Entry]
  · have hne : ((0, 1) : ZMod 2 × ZMod 2) ≠ 0 := by decide
    simp [Matrix.trace, pauli1Entry, hne]
  · have hne : ((1, 0) : ZMod 2 × ZMod 2) ≠ 0 := by decide
    simp [Matrix.trace, pauli1Entry, hne]
  · have hne : ((1, 1) : ZMod 2 × ZMod 2) ≠ 0 := by decide
    simp [Matrix.trace, pauli1Entry, hne]

theorem pauli1_sq (p : ZMod 2 × ZMod 2) : pauli1 p * pauli1 p = 1 := by
  rcases p with ⟨a, b⟩
  rcases zmod2_cases a with rfl | rfl <;> rcases zmod2_cases b with rfl | rfl <;>
    (ext x y; cases x <;> cases y <;>
      simp [Matrix.mul_apply, pauli1Entry])

/-- Single-cell phase `φ(p, q) ∈ {±1, ±i}` in `pauli1 p * pauli1 q = φ(p, q) • pauli1 (p + q)`. -/
def phase1 (p q : ZMod 2 × ZMod 2) : ℂ :=
  match p.1.val, p.2.val, q.1.val, q.2.val with
  | 0, 0, _, _ => 1
  | _, _, 0, 0 => 1
  | 1, 0, 1, 0 => 1
  | 0, 1, 0, 1 => 1
  | 1, 1, 1, 1 => 1
  | 1, 0, 0, 1 => -Complex.I
  | 0, 1, 1, 0 => Complex.I
  | 0, 1, 1, 1 => -Complex.I
  | 1, 1, 0, 1 => Complex.I
  | 1, 1, 1, 0 => -Complex.I
  | 1, 0, 1, 1 => Complex.I
  | _, _, _, _ => 1

theorem phase1_ne_zero (p q : ZMod 2 × ZMod 2) : phase1 p q ≠ 0 := by
  rcases p with ⟨a1, b1⟩
  rcases q with ⟨a2, b2⟩
  rcases zmod2_cases a1 with rfl | rfl <;>
    rcases zmod2_cases b1 with rfl | rfl <;>
    rcases zmod2_cases a2 with rfl | rfl <;>
    rcases zmod2_cases b2 with rfl | rfl <;>
    simp [phase1]

theorem phase1_zero_zero : phase1 0 0 = 1 := rfl

theorem pauli1_mul (p q : ZMod 2 × ZMod 2) :
    pauli1 p * pauli1 q = phase1 p q • pauli1 (p + q) := by
  rcases p with ⟨a1, b1⟩
  rcases q with ⟨a2, b2⟩
  rcases zmod2_cases a1 with rfl | rfl <;>
    rcases zmod2_cases b1 with rfl | rfl <;>
    rcases zmod2_cases a2 with rfl | rfl <;>
    rcases zmod2_cases b2 with rfl | rfl <;>
    (ext x y; cases x <;> cases y <;>
      simp [Matrix.mul_apply, pauli1Entry, phase1])

theorem phase1_comm (p q : ZMod 2 × ZMod 2) :
    phase1 p q = ((-1 : ℂ) ^ (p.1 * q.2 + p.2 * q.1).val) * phase1 q p := by
  rcases p with ⟨a1, b1⟩
  rcases q with ⟨a2, b2⟩
  rcases zmod2_cases a1 with rfl | rfl <;>
    rcases zmod2_cases b1 with rfl | rfl <;>
    rcases zmod2_cases a2 with rfl | rfl <;>
    rcases zmod2_cases b2 with rfl | rfl <;>
    simp [phase1]

/-- The `n`-cell Pauli word matrix on `Fin n → Bool`. -/
def pauliWord (n : ℕ) (v : V n) : Matrix (Fin n → Bool) (Fin n → Bool) ℂ :=
  Matrix.of fun x y => ∏ i : Fin n, pauli1Entry (v i) (x i) (y i)

@[simp] theorem pauliWord_apply (n : ℕ) (v : V n) (x y : Fin n → Bool) :
    pauliWord n v x y = ∏ i : Fin n, pauli1Entry (v i) (x i) (y i) := rfl

/-- The restricted Pauli word matrix on the cells of `A ⊆ Fin n`. -/
def pauliSubWord {n : ℕ} (A : Finset (Fin n)) (v : V n) :
    Matrix (A → Bool) (A → Bool) ℂ :=
  Matrix.of fun xA yA => ∏ i : A, pauli1Entry (v i.1) (xA i) (yA i)

@[simp] theorem pauliSubWord_apply {n : ℕ} (A : Finset (Fin n)) (v : V n) (xA yA : A → Bool) :
    pauliSubWord A v xA yA = ∏ i : A, pauli1Entry (v i.1) (xA i) (yA i) := rfl

theorem pauliWord_zero (n : ℕ) : pauliWord n 0 = 1 := by
  ext x y
  simp only [pauliWord_apply, Pi.zero_apply, pauli1Entry_zero, Matrix.one_apply]
  by_cases h : x = y
  · subst h; simp
  · obtain ⟨i, hi⟩ := Function.ne_iff.mp h
    simp only [h, ↓reduceIte]
    exact Finset.prod_eq_zero (Finset.mem_univ i) (by simp [hi])

theorem pauliSubWord_zero {n : ℕ} (A : Finset (Fin n)) : pauliSubWord A 0 = 1 := by
  ext xA yA
  simp only [pauliSubWord_apply, Pi.zero_apply, pauli1Entry_zero, Matrix.one_apply]
  by_cases h : xA = yA
  · subst h; simp
  · obtain ⟨i, hi⟩ := Function.ne_iff.mp h
    simp only [h, ↓reduceIte]
    exact Finset.prod_eq_zero (Finset.mem_univ i) (by simp [hi])

/-! ### 2. Trace and partial trace of `n`-cell Pauli words -/

theorem pauliWord_trace_prod (n : ℕ) (v : V n) :
    (pauliWord n v).trace = ∏ i : Fin n, (pauli1 (v i)).trace := by
  simp only [Matrix.trace, Matrix.diag_apply, pauliWord_apply, pauli1_apply]
  exact (Fintype.prod_sum (fun i b => pauli1Entry (v i) b b)).symm

/-- **Fact 1 (all `n`):** every nonzero `n`-cell Pauli word is traceless. -/
theorem pauliWord_trace_eq_zero {n : ℕ} {v : V n} (hv : v ≠ 0) :
    (pauliWord n v).trace = 0 := by
  rw [pauliWord_trace_prod]
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hv
  have hi0 : v i ≠ 0 := hi
  refine Finset.prod_eq_zero (Finset.mem_univ i) ?_
  rw [pauli1_trace_zero_iff]
  simp [hi0]

theorem pauliSubWord_trace_prod {n : ℕ} (A : Finset (Fin n)) (v : V n) :
    (pauliSubWord A v).trace = ∏ i : A, (pauli1 (v i.1)).trace := by
  simp only [Matrix.trace, Matrix.diag_apply, pauliSubWord_apply, pauli1_apply]
  exact (Fintype.prod_sum (fun (i : A) b => pauli1Entry (v i.1) b b)).symm

theorem pauliSubWord_trace_eq_zero {n : ℕ} (A : Finset (Fin n)) {v : V n}
    (hvA : v ∈ U n A) (hv : v ≠ 0) :
    (pauliSubWord A v).trace = 0 := by
  rw [pauliSubWord_trace_prod]
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hv
  have hi0 : v i ≠ 0 := hi
  have hiA : i ∈ A := by
    by_contra hnot
    exact hi0 (hvA i hnot)
  refine Finset.prod_eq_zero (Finset.mem_univ ⟨i, hiA⟩) ?_
  rw [pauli1_trace_zero_iff]
  simp [hi0]

/-- Merging configurations on `A` and `Aᶜ` into a configuration on `Fin n`. -/
def merge {n : ℕ} (A : Finset (Fin n)) (xA : A → Bool) (xB : (Aᶜ : Finset (Fin n)) → Bool) :
    Fin n → Bool :=
  fun i => if h : i ∈ A then xA ⟨i, h⟩ else xB ⟨i, Finset.mem_compl.mpr h⟩

/-- Partial trace over `Aᶜ`, as a `ℂ`-linear map onto matrices on `A → Bool`. -/
def partialTrace (n : ℕ) (A : Finset (Fin n)) :
    Matrix (Fin n → Bool) (Fin n → Bool) ℂ →ₗ[ℂ] Matrix (A → Bool) (A → Bool) ℂ where
  toFun M := Matrix.of fun xA yA =>
    ∑ xB : (Aᶜ : Finset (Fin n)) → Bool, M (merge A xA xB) (merge A yA xB)
  map_add' M N := by ext xA yA; simp [Finset.sum_add_distrib]
  map_smul' c M := by ext xA yA; simp [Finset.mul_sum]

@[simp] theorem partialTrace_apply (n : ℕ) (A : Finset (Fin n))
    (M : Matrix (Fin n → Bool) (Fin n → Bool) ℂ) (xA yA : A → Bool) :
    partialTrace n A M xA yA =
      ∑ xB : (Aᶜ : Finset (Fin n)) → Bool, M (merge A xA xB) (merge A yA xB) := rfl

theorem prod_fin_split {n : ℕ} (A : Finset (Fin n)) (f : Fin n → ℂ) :
    (∏ i : Fin n, f i) = (∏ i : A, f i.1) * (∏ j : (Aᶜ : Finset (Fin n)), f j.1) := by
  have hunion : (Finset.univ : Finset (Fin n)) = A ∪ Aᶜ := by ext i; simp
  rw [hunion, Finset.prod_union disjoint_compl_right,
    Finset.prod_coe_sort A, Finset.prod_coe_sort Aᶜ]

theorem partialTrace_pauliWord_factor (n : ℕ) (A : Finset (Fin n)) (v : V n) :
    partialTrace n A (pauliWord n v) =
      (∏ j : (Aᶜ : Finset (Fin n)), (pauli1 (v j.1)).trace) • pauliSubWord A v := by
  ext xA yA
  simp only [partialTrace_apply, pauliWord_apply, Matrix.smul_apply,
    smul_eq_mul, pauliSubWord_apply, Matrix.trace, Matrix.diag_apply, pauli1_apply]
  have hterm : ∀ xB : (Aᶜ : Finset (Fin n)) → Bool,
      (∏ i : Fin n, pauli1Entry (v i) (merge A xA xB i) (merge A yA xB i)) =
        (∏ i : A, pauli1Entry (v i.1) (xA i) (yA i)) *
          (∏ j : (Aᶜ : Finset (Fin n)), pauli1Entry (v j.1) (xB j) (xB j)) := by
    intro xB
    rw [prod_fin_split A]
    congr 1
    · refine Finset.prod_congr rfl fun ⟨i, hi⟩ _ => ?_; simp [merge, hi]
    · refine Finset.prod_congr rfl fun ⟨j, hj⟩ _ => ?_
      have hnot : j ∉ A := Finset.mem_compl.mp hj
      simp [merge, hnot]
  simp_rw [hterm, ← Finset.mul_sum]
  rw [← Fintype.prod_sum (fun (j : (Aᶜ : Finset (Fin n))) b => pauli1Entry (v j.1) b b)]
  ring

/-- **Fact 2a (all `n`):** for `v ∈ U n A`, the partial trace over `Aᶜ` scales `pauliSubWord A v`
by `2 ^ |Aᶜ|`. -/
theorem partialTrace_pauliWord_mem (n : ℕ) (A : Finset (Fin n)) {v : V n} (hv : v ∈ U n A) :
    partialTrace n A (pauliWord n v) = ((2 : ℂ) ^ (Aᶜ).card) • pauliSubWord A v := by
  rw [partialTrace_pauliWord_factor]
  congr 1
  have h2 : ∀ j : (Aᶜ : Finset (Fin n)), (pauli1 (v j.1)).trace = 2 := by
    intro ⟨j, hj⟩
    have hj0 : v j = 0 := hv j (Finset.mem_compl.mp hj)
    rw [hj0, pauli1_trace_zero_iff]
    simp
  simp [h2]

/-- **Fact 2b (all `n`):** for `v ∉ U n A`, the partial trace over `Aᶜ` vanishes. -/
theorem partialTrace_pauliWord_not_mem (n : ℕ) (A : Finset (Fin n)) {v : V n} (hv : v ∉ U n A) :
    partialTrace n A (pauliWord n v) = 0 := by
  rw [partialTrace_pauliWord_factor]
  have hex : ∃ j, j ∉ A ∧ v j ≠ 0 := by
    by_contra h
    apply hv
    intro j hjA
    by_contra hj0
    exact h ⟨j, hjA, hj0⟩
  obtain ⟨j, hjA, hj0⟩ := hex
  have hprod : (∏ k : (Aᶜ : Finset (Fin n)), (pauli1 (v k.1)).trace) = 0 := by
    refine Finset.prod_eq_zero (Finset.mem_univ ⟨j, Finset.mem_compl.mpr hjA⟩) ?_
    rw [pauli1_trace_zero_iff]
    simp [hj0]
  rw [hprod, zero_smul]

/-! ### 3. Multiplication, commutation, and end-to-end reduction on `Multiplicative L` -/

theorem pauliWord_mul (n : ℕ) (v w : V n) :
    pauliWord n v * pauliWord n w = (∏ i : Fin n, phase1 (v i) (w i)) • pauliWord n (v + w) := by
  ext x z
  simp only [Matrix.mul_apply, pauliWord_apply, Matrix.smul_apply, smul_eq_mul]
  calc ∑ y : Fin n → Bool,
        (∏ i : Fin n, pauli1Entry (v i) (x i) (y i)) *
          (∏ i : Fin n, pauli1Entry (w i) (y i) (z i))
      = ∑ y : Fin n → Bool, ∏ i : Fin n,
          (pauli1Entry (v i) (x i) (y i) * pauli1Entry (w i) (y i) (z i)) := by
          refine Finset.sum_congr rfl fun y _ => (Finset.prod_mul_distrib).symm
    _ = ∏ i : Fin n, ∑ b : Bool,
          pauli1Entry (v i) (x i) b * pauli1Entry (w i) b (z i) :=
          (Fintype.prod_sum (fun i b => pauli1Entry (v i) (x i) b * pauli1Entry (w i) b (z i))).symm
    _ = ∏ i : Fin n, (phase1 (v i) (w i) * pauli1Entry ((v + w) i) (x i) (z i)) := by
          refine Finset.prod_congr rfl fun i _ => ?_
          have hm := congr_arg (fun M => M (x i) (z i)) (pauli1_mul (v i) (w i))
          simpa [Matrix.mul_apply] using hm
    _ = (∏ i : Fin n, phase1 (v i) (w i)) *
          (∏ i : Fin n, pauli1Entry ((v + w) i) (x i) (z i)) :=
          Finset.prod_mul_distrib

theorem pauliSubWord_mul {n : ℕ} (A : Finset (Fin n)) (v w : V n) :
    pauliSubWord A v * pauliSubWord A w =
      (∏ i : A, phase1 (v i.1) (w i.1)) • pauliSubWord A (v + w) := by
  ext xA zA
  simp only [Matrix.mul_apply, pauliSubWord_apply, Matrix.smul_apply, smul_eq_mul]
  calc ∑ yA : A → Bool,
        (∏ i : A, pauli1Entry (v i.1) (xA i) (yA i)) *
          (∏ i : A, pauli1Entry (w i.1) (yA i) (zA i))
      = ∑ yA : A → Bool, ∏ i : A,
          (pauli1Entry (v i.1) (xA i) (yA i) * pauli1Entry (w i.1) (yA i) (zA i)) := by
          refine Finset.sum_congr rfl fun yA _ => (Finset.prod_mul_distrib).symm
    _ = ∏ i : A, ∑ b : Bool,
          pauli1Entry (v i.1) (xA i) b * pauli1Entry (w i.1) b (zA i) :=
          (Fintype.prod_sum
            (fun (i : A) b => pauli1Entry (v i.1) (xA i) b * pauli1Entry (w i.1) b (zA i))).symm
    _ = ∏ i : A, (phase1 (v i.1) (w i.1) * pauli1Entry ((v + w) i.1) (xA i) (zA i)) := by
          refine Finset.prod_congr rfl fun i _ => ?_
          have hm := congr_arg (fun M => M (xA i) (zA i)) (pauli1_mul (v i.1) (w i.1))
          simpa [Matrix.mul_apply] using hm
    _ = (∏ i : A, phase1 (v i.1) (w i.1)) *
          (∏ i : A, pauli1Entry ((v + w) i.1) (xA i) (zA i)) :=
          Finset.prod_mul_distrib

theorem pauliWord_sq (n : ℕ) (v : V n) : pauliWord n v * pauliWord n v = 1 := by
  ext x z
  simp only [Matrix.mul_apply, pauliWord_apply]
  calc ∑ y : Fin n → Bool,
        (∏ i : Fin n, pauli1Entry (v i) (x i) (y i)) *
          (∏ i : Fin n, pauli1Entry (v i) (y i) (z i))
      = ∑ y : Fin n → Bool, ∏ i : Fin n,
          (pauli1Entry (v i) (x i) (y i) * pauli1Entry (v i) (y i) (z i)) := by
          refine Finset.sum_congr rfl fun y _ => (Finset.prod_mul_distrib).symm
    _ = ∏ i : Fin n, ∑ b : Bool, pauli1Entry (v i) (x i) b * pauli1Entry (v i) b (z i) :=
          (Fintype.prod_sum
            (fun i b => pauli1Entry (v i) (x i) b * pauli1Entry (v i) b (z i))).symm
    _ = ∏ i : Fin n, pauli1Entry 0 (x i) (z i) := by
          refine Finset.prod_congr rfl fun i _ => ?_
          have hm := congr_arg (fun M => M (x i) (z i)) (pauli1_sq (v i))
          simpa [Matrix.mul_apply, Matrix.one_apply, pauli1Entry_zero] using hm
    _ = (1 : Matrix (Fin n → Bool) (Fin n → Bool) ℂ) x z := by
          have h0 := congr_arg (fun M => M x z) (pauliWord_zero n)
          simpa [pauliWord_apply] using h0

theorem pauliWord_ne_zero (n : ℕ) (v : V n) : pauliWord n v ≠ 0 := by
  intro h0
  have hsq := pauliWord_sq n v
  rw [h0, zero_mul] at hsq
  have h1 : (0 : Matrix (Fin n → Bool) (Fin n → Bool) ℂ) (fun _ => false) (fun _ => false) =
      (1 : Matrix (Fin n → Bool) (Fin n → Bool) ℂ) (fun _ => false) (fun _ => false) :=
    congr_arg (fun M => M (fun _ => false) (fun _ => false)) hsq
  simp at h1

theorem pauliWord_comm_of_omega_eq_zero {n : ℕ} {v w : V n} (hω : omega n v w = 0) :
    pauliWord n v * pauliWord n w = pauliWord n w * pauliWord n v := by
  rw [pauliWord_mul, pauliWord_mul, add_comm v w]
  congr 1
  have hph : (∏ i : Fin n, phase1 (v i) (w i)) =
      (∏ i : Fin n, (-1 : ℂ) ^ ((v i).1 * (w i).2 + (v i).2 * (w i).1).val) *
        (∏ i : Fin n, phase1 (w i) (v i)) := by
    rw [← Finset.prod_mul_distrib]
    exact Finset.prod_congr rfl fun i _ => phase1_comm (v i) (w i)
  rw [hph, Finset.prod_pow_eq_pow_sum]
  have hcast : ((∑ i : Fin n, ((v i).1 * (w i).2 + (v i).2 * (w i).1).val : ℕ) : ZMod 2) =
      omega n v w := by
    rw [omega_apply, Nat.cast_sum]
    exact Finset.sum_congr rfl fun i _ => by simp
  rw [hω] at hcast
  obtain ⟨k, hk⟩ := (ZMod.natCast_eq_zero_iff _ 2).mp hcast
  rw [hk, pow_mul, neg_one_sq, one_pow, one_mul]

/-- A signed stabiliser homomorphism on `Multiplicative L` (`L ≤ V n`): each `g` acts by a nonzero
scalar `sign g` times `pauliWord n (toAdd g)`. -/
structure SignedStabiliser (n : ℕ) (L : Submodule (ZMod 2) (V n)) where
  rep : Multiplicative L →* Matrix (Fin n → Bool) (Fin n → Bool) ℂ
  sign : L → ℂ
  sign_ne_zero : ∀ x : L, sign x ≠ 0
  rep_eq : ∀ g : Multiplicative L,
    rep g = sign (Multiplicative.toAdd g) • pauliWord n (Multiplicative.toAdd g).1

theorem SignedStabiliser.sign_zero {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    (S : SignedStabiliser n L) : S.sign 0 = 1 := by
  have h1 : S.rep 1 = 1 := map_one S.rep
  rw [S.rep_eq 1] at h1
  change S.sign 0 • pauliWord n 0 = 1 at h1
  rw [pauliWord_zero] at h1
  have hentry := congr_arg (fun M => M (fun _ => false) (fun _ => false)) h1
  simpa using hentry

theorem SignedStabiliser.sign_mul {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    (S : SignedStabiliser n L) (x y : L) :
    S.sign (x + y) = S.sign x * S.sign y * ∏ i : Fin n, phase1 (x.1 i) (y.1 i) := by
  have hm := map_mul S.rep (Multiplicative.ofAdd x) (Multiplicative.ofAdd y)
  rw [← ofAdd_add] at hm
  simp only [S.rep_eq, toAdd_ofAdd, Submodule.coe_add] at hm
  rw [smul_mul_smul_comm, pauliWord_mul, smul_smul] at hm
  have hdiff : (S.sign (x + y) - S.sign x * S.sign y * ∏ i : Fin n, phase1 (x.1 i) (y.1 i)) •
      pauliWord n (x.1 + y.1) = 0 := by
    rw [sub_smul, hm, sub_self]
  rcases smul_eq_zero.mp hdiff with hz | hmat
  · exact sub_eq_zero.mp hz
  · exact False.elim (pauliWord_ne_zero n _ hmat)

/-- The subgroup of `Multiplicative L` consisting of words supported on `A`. -/
def subGroupOn {n : ℕ} (L : Submodule (ZMod 2) (V n)) (A : Finset (Fin n)) :
    Subgroup (Multiplicative L) where
  carrier := {g | (Multiplicative.toAdd g).1 ∈ U n A}
  mul_mem' := fun {g h} hg hh => by
    change ((Multiplicative.toAdd g + Multiplicative.toAdd h : L) : V n) ∈ U n A
    exact (U n A).add_mem hg hh
  one_mem' := (U n A).zero_mem
  inv_mem' := fun {g} hg => by
    change (-(Multiplicative.toAdd g) : L).1 ∈ U n A
    exact (U n A).neg_mem hg

/-- Restricted signed stabiliser homomorphism on `A → Bool` for `subGroupOn L A`. -/
def subRepOn {n : ℕ} {L : Submodule (ZMod 2) (V n)} (S : SignedStabiliser n L)
    (A : Finset (Fin n)) :
    subGroupOn L A →* Matrix (A → Bool) (A → Bool) ℂ where
  toFun h := S.sign (Multiplicative.toAdd h.1) • pauliSubWord A (Multiplicative.toAdd h.1).1
  map_one' := by
    change S.sign 0 • pauliSubWord A 0 = 1
    rw [S.sign_zero, one_smul, pauliSubWord_zero]
  map_mul' h1 h2 := by
    have hA1 : (Multiplicative.toAdd h1.1).1 ∈ U n A := h1.2
    have hA2 : (Multiplicative.toAdd h2.1).1 ∈ U n A := h2.2
    change S.sign (Multiplicative.toAdd h1.1 + Multiplicative.toAdd h2.1) •
        pauliSubWord A ((Multiplicative.toAdd h1.1).1 + (Multiplicative.toAdd h2.1).1) =
      (S.sign (Multiplicative.toAdd h1.1) • pauliSubWord A (Multiplicative.toAdd h1.1).1) *
        (S.sign (Multiplicative.toAdd h2.1) • pauliSubWord A (Multiplicative.toAdd h2.1).1)
    rw [smul_mul_smul_comm, pauliSubWord_mul, smul_smul, S.sign_mul]
    congr 1
    rw [prod_fin_split A]
    have hcompl : (∏ j : (Aᶜ : Finset (Fin n)),
        phase1 ((Multiplicative.toAdd h1.1).1 j.1) ((Multiplicative.toAdd h2.1).1 j.1)) = 1 := by
      refine Finset.prod_eq_one fun ⟨j, hj⟩ _ => ?_
      have hnot : j ∉ A := Finset.mem_compl.mp hj
      rw [hA1 j hnot, hA2 j hnot, phase1_zero_zero]
    rw [hcompl, mul_one]

/-- **All-`n` global projector theorem:** `proj S.rep` is idempotent of trace `2^n / |L|`. -/
theorem stabiliser_proj_idem_trace {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    [Fintype L] (S : SignedStabiliser n L) :
    proj S.rep * proj S.rep = proj S.rep ∧
      (proj S.rep).trace = ((2 : ℂ) ^ n) / (Fintype.card L : ℂ) := by
  refine ⟨proj_idem S.rep, ?_⟩
  have htr : ∀ g : Multiplicative L, g ≠ 1 → (S.rep g).trace = 0 := by
    intro g hg
    rw [S.rep_eq, trace_smul]
    have hne : (Multiplicative.toAdd g).1 ≠ 0 := by
      intro h0
      apply hg
      exact Multiplicative.toAdd.injective (Subtype.ext h0)
    rw [pauliWord_trace_eq_zero hne, smul_zero]
  rw [trace_proj S.rep htr]
  have hcard : (Fintype.card (Fin n → Bool) : ℂ) = (2 : ℂ) ^ n := by
    simp [Fintype.card_pi]
  have hL : Fintype.card (Multiplicative L) = Fintype.card L :=
    Fintype.card_congr Multiplicative.toAdd
  rw [hcard, hL]

/-- **All-`n` end-to-end stabiliser reduction:** the partial trace of `proj S.rep` over `Aᶜ` is
`((2 : ℂ) ^ |Aᶜ| * |L_A| / |L|) • proj (subRepOn S A)`, with `proj (subRepOn S A)` idempotent of
trace `2 ^ |A| / |L_A|`. -/
theorem stabiliser_reduced_proj {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    [Fintype L] (S : SignedStabiliser n L) (A : Finset (Fin n))
    [Fintype (subGroupOn L A)] :
    partialTrace n A (proj S.rep) =
      (((2 : ℂ) ^ (Aᶜ).card) * (Fintype.card (subGroupOn L A) : ℂ) /
        (Fintype.card L : ℂ)) • proj (subRepOn S A) ∧
    proj (subRepOn S A) * proj (subRepOn S A) = proj (subRepOn S A) ∧
    (proj (subRepOn S A)).trace =
      ((2 : ℂ) ^ A.card) / (Fintype.card (subGroupOn L A) : ℂ) := by
  have hin : ∀ h : subGroupOn L A,
      partialTrace n A (S.rep h) = ((2 : ℂ) ^ (Aᶜ).card) • subRepOn S A h := by
    intro h
    rw [S.rep_eq, map_smul, partialTrace_pauliWord_mem n A h.2, smul_comm]
    rfl
  have hout : ∀ g : Multiplicative L, g ∉ subGroupOn L A → partialTrace n A (S.rep g) = 0 := by
    intro g hg
    rw [S.rep_eq, map_smul, partialTrace_pauliWord_not_mem n A hg, smul_zero]
  have hred := reduce_proj S.rep (subGroupOn L A) (subRepOn S A) (partialTrace n A)
    ((2 : ℂ) ^ (Aᶜ).card) hin hout
  have hL : Fintype.card (Multiplicative L) = Fintype.card L :=
    Fintype.card_congr Multiplicative.toAdd
  rw [hL] at hred
  have htrA : ∀ h : subGroupOn L A, h ≠ 1 → (subRepOn S A h).trace = 0 := by
    intro h hh
    change (S.sign (Multiplicative.toAdd h.1) • pauliSubWord A (Multiplicative.toAdd h.1).1).trace = 0
    rw [trace_smul]
    have hne : (Multiplicative.toAdd h.1).1 ≠ 0 := by
      intro h0
      apply hh
      apply Subtype.ext
      exact Multiplicative.toAdd.injective (Subtype.ext h0)
    rw [pauliSubWord_trace_eq_zero A h.2 hne, smul_zero]
  have htraceA := trace_proj (subRepOn S A) htrA
  have hcardA : (Fintype.card (A → Bool) : ℂ) = (2 : ℂ) ^ A.card := by
    simp [Fintype.card_pi]
  rw [hcardA] at htraceA
  exact ⟨hred, proj_idem (subRepOn S A), htraceA⟩

/-! ### 4. Constructive existence of `SignedStabiliser` for every isotropic subspace `L` -/

lemma zmod2_bit_mul {R : Type*} [Monoid R] {M : R} (hM : M * M = 1) (a b : ZMod 2) :
    (if a = 1 then M else 1) * (if b = 1 then M else 1) = (if a + b = 1 then M else 1) := by
  rcases zmod2_cases a with rfl | rfl <;> rcases zmod2_cases b with rfl | rfl
  · have h01 : ((0 : ZMod 2) = 1) = False := eq_false (by decide)
    simp [h01]
  · have h01 : ((0 : ZMod 2) = 1) = False := eq_false (by decide)
    simp [h01]
  · have h01 : ((0 : ZMod 2) = 1) = False := eq_false (by decide)
    simp [h01]
  · have h01 : ((0 : ZMod 2) = 1) = False := eq_false (by decide)
    simp [h01, hM]

/-- Ordered matrix product of a `ZMod 2`-basis of commuting Hermitian Pauli involutions. -/
def foldCommBasis {n : ℕ} : ∀ (d : ℕ), (Fin d → V n) → (Fin d → ZMod 2) →
    Matrix (Fin n → Bool) (Fin n → Bool) ℂ
  | 0, _, _ => 1
  | d + 1, f, c =>
      (if c 0 = 1 then pauliWord n (f 0) else 1) *
        foldCommBasis d (f ∘ Fin.succ) (c ∘ Fin.succ)

lemma commute_foldCommBasis {n : ℕ} (u : V n) :
    ∀ (d : ℕ) (f : Fin d → V n) (c : Fin d → ZMod 2),
      (∀ k : Fin d, omega n u (f k) = 0) →
      Commute (pauliWord n u) (foldCommBasis d f c)
  | 0, _, _, _ => Commute.one_right _
  | d + 1, f, c, hω => by
      unfold foldCommBasis
      apply Commute.mul_right
      · by_cases hc : c 0 = 1
        · simp only [hc, ↓reduceIte]; exact pauliWord_comm_of_omega_eq_zero (hω 0)
        · simp only [hc, ↓reduceIte]; exact Commute.one_right _
      · exact commute_foldCommBasis u d (f ∘ Fin.succ) (c ∘ Fin.succ) (fun k => hω k.succ)

lemma foldCommBasis_zero {n : ℕ} :
    ∀ (d : ℕ) (f : Fin d → V n), foldCommBasis d f 0 = 1
  | 0, _ => rfl
  | d + 1, f => by
      have h01 : ((0 : ZMod 2) = 1) = False := eq_false (by decide)
      simp [foldCommBasis, h01, foldCommBasis_zero d (f ∘ Fin.succ)]

lemma foldCommBasis_add {n : ℕ} :
    ∀ (d : ℕ) (f : Fin d → V n) (c1 c2 : Fin d → ZMod 2),
      (∀ j k : Fin d, omega n (f j) (f k) = 0) →
      foldCommBasis d f (c1 + c2) = foldCommBasis d f c1 * foldCommBasis d f c2
  | 0, _, _, _, _ => by simp [foldCommBasis]
  | d + 1, f, c1, c2, hω => by
      simp only [foldCommBasis, Pi.add_apply]
      have hcomp : ((c1 + c2) ∘ Fin.succ) = (c1 ∘ Fin.succ) + (c2 ∘ Fin.succ) := rfl
      rw [hcomp, foldCommBasis_add d (f ∘ Fin.succ) (c1 ∘ Fin.succ) (c2 ∘ Fin.succ)
        (fun j k => hω j.succ k.succ)]
      have hcomm : Commute (if c2 0 = 1 then pauliWord n (f 0) else 1)
          (foldCommBasis d (f ∘ Fin.succ) (c1 ∘ Fin.succ)) := by
        by_cases hc : c2 0 = 1
        · simp only [hc, ↓reduceIte]
          exact commute_foldCommBasis (f 0) d (f ∘ Fin.succ) (c1 ∘ Fin.succ) (fun k => hω 0 k.succ)
        · simp only [hc, ↓reduceIte]; exact Commute.one_left _
      calc (if c1 0 + c2 0 = 1 then pauliWord n (f 0) else 1) *
            (foldCommBasis d (f ∘ Fin.succ) (c1 ∘ Fin.succ) *
              foldCommBasis d (f ∘ Fin.succ) (c2 ∘ Fin.succ))
          = ((if c1 0 = 1 then pauliWord n (f 0) else 1) *
              (if c2 0 = 1 then pauliWord n (f 0) else 1)) *
            (foldCommBasis d (f ∘ Fin.succ) (c1 ∘ Fin.succ) *
              foldCommBasis d (f ∘ Fin.succ) (c2 ∘ Fin.succ)) := by
              rw [zmod2_bit_mul (pauliWord_sq n (f 0))]
        _ = (if c1 0 = 1 then pauliWord n (f 0) else 1) *
            ((if c2 0 = 1 then pauliWord n (f 0) else 1) *
              foldCommBasis d (f ∘ Fin.succ) (c1 ∘ Fin.succ)) *
            foldCommBasis d (f ∘ Fin.succ) (c2 ∘ Fin.succ) := by
              simp only [mul_assoc]
        _ = ((if c1 0 = 1 then pauliWord n (f 0) else 1) *
              foldCommBasis d (f ∘ Fin.succ) (c1 ∘ Fin.succ)) *
            ((if c2 0 = 1 then pauliWord n (f 0) else 1) *
              foldCommBasis d (f ∘ Fin.succ) (c2 ∘ Fin.succ)) := by
              rw [hcomm.eq]; simp only [mul_assoc]

/-- Accumulated complex phase in `{±1, ±i}` relating `foldCommBasis d f c` to
`pauliWord n (∑ k, c k • f k)`. -/
def foldCommSign {n : ℕ} : ∀ (d : ℕ), (Fin d → V n) → (Fin d → ZMod 2) → ℂ
  | 0, _, _ => 1
  | d + 1, f, c =>
      (if c 0 = 1 then
        ∏ i : Fin n, phase1 (f 0 i) ((∑ k : Fin d, c k.succ • f k.succ) i)
      else 1) *
        foldCommSign d (f ∘ Fin.succ) (c ∘ Fin.succ)

lemma foldCommSign_ne_zero {n : ℕ} :
    ∀ (d : ℕ) (f : Fin d → V n) (c : Fin d → ZMod 2),
      foldCommSign d f c ≠ 0
  | 0, _, _ => one_ne_zero
  | d + 1, f, c => by
      unfold foldCommSign
      apply mul_ne_zero
      · split_ifs
        · exact Finset.prod_ne_zero_iff.mpr fun i _ => phase1_ne_zero _ _
        · exact one_ne_zero
      · exact foldCommSign_ne_zero d (f ∘ Fin.succ) (c ∘ Fin.succ)

lemma foldCommBasis_eq_sign_smul {n : ℕ} :
    ∀ (d : ℕ) (f : Fin d → V n) (c : Fin d → ZMod 2),
      foldCommBasis d f c = foldCommSign d f c • pauliWord n (∑ k : Fin d, c k • f k)
  | 0, _, _ => by simp [foldCommBasis, foldCommSign, pauliWord_zero]
  | d + 1, f, c => by
      rw [Fin.sum_univ_succ]
      unfold foldCommBasis foldCommSign
      rw [foldCommBasis_eq_sign_smul d (f ∘ Fin.succ) (c ∘ Fin.succ)]
      change (if c 0 = 1 then pauliWord n (f 0) else 1) *
          (foldCommSign d (f ∘ Fin.succ) (c ∘ Fin.succ) •
            pauliWord n (∑ k : Fin d, c k.succ • f k.succ)) =
        ((if c 0 = 1 then
            ∏ i : Fin n, phase1 (f 0 i) ((∑ k : Fin d, c k.succ • f k.succ) i)
          else 1) * foldCommSign d (f ∘ Fin.succ) (c ∘ Fin.succ)) •
          pauliWord n (c 0 • f 0 + ∑ k : Fin d, c k.succ • f k.succ)
      set w : V n := ∑ k : Fin d, c k.succ • f k.succ
      set s : ℂ := foldCommSign d (f ∘ Fin.succ) (c ∘ Fin.succ)
      rcases zmod2_cases (c 0) with h0 | h1
      · have h01 : ((0 : ZMod 2) = 1) = False := eq_false (by decide)
        rw [h0]; simp [h01]
      · rw [h1]; simp only [↓reduceIte, one_smul]
        rw [Matrix.mul_smul, pauliWord_mul, smul_smul, mul_comm s]

lemma foldCommBasis_word {n : ℕ} (d : ℕ) (f : Fin d → V n) (c : Fin d → ZMod 2) :
    ∃ s : ℂ, s ≠ 0 ∧ foldCommBasis d f c = s • pauliWord n (∑ k : Fin d, c k • f k) :=
  ⟨foldCommSign d f c, foldCommSign_ne_zero d f c, foldCommBasis_eq_sign_smul d f c⟩

/-- Constructive `SignedStabiliser n L` built from `Module.finBasis (ZMod 2) L` for any isotropic
subspace `L ≤ V n`. -/
def isotropicSignedStabiliser {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    (hiso : ∀ v ∈ L, ∀ w ∈ L, omega n v w = 0) : SignedStabiliser n L :=
  let d := Module.finrank (ZMod 2) L
  let b := Module.finBasis (ZMod 2) L
  let f : Fin d → V n := fun k => (b k).1
  have hω : ∀ j k : Fin d, omega n (f j) (f k) = 0 :=
    fun j k => hiso (f j) (b j).2 (f k) (b k).2
  { rep :=
      { toFun := fun g => foldCommBasis d f (b.equivFun (Multiplicative.toAdd g))
        map_one' := by
          change foldCommBasis d f (b.equivFun 0) = 1
          rw [map_zero, foldCommBasis_zero]
        map_mul' := fun g1 g2 => by
          change foldCommBasis d f
            (b.equivFun (Multiplicative.toAdd g1 + Multiplicative.toAdd g2)) = _
          rw [map_add, foldCommBasis_add d f _ _ hω] }
    sign := fun x => foldCommSign d f (b.equivFun x)
    sign_ne_zero := fun x => foldCommSign_ne_zero d f (b.equivFun x)
    rep_eq := fun g => by
      change foldCommBasis d f (b.equivFun (Multiplicative.toAdd g)) =
        foldCommSign d f (b.equivFun (Multiplicative.toAdd g)) •
          pauliWord n (Multiplicative.toAdd g).1
      rw [foldCommBasis_eq_sign_smul]
      congr 2
      calc (∑ k : Fin d, (b.equivFun (Multiplicative.toAdd g) k) • f k)
          = (∑ k : Fin d, (b.equivFun (Multiplicative.toAdd g) k) • b k).1 := by
              rw [Submodule.coe_sum]; rfl
        _ = (Multiplicative.toAdd g).1 :=
              congr_arg Subtype.val (b.sum_equivFun (Multiplicative.toAdd g)) }

/-- **Fact 4 (all `n`, all isotropic `L ≤ V n`):** every isotropic subspace admits a signed
stabiliser homomorphism into `2^n × 2^n` complex matrices. -/
theorem isotropic_nonempty_signedStabiliser {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    (hiso : ∀ v ∈ L, ∀ w ∈ L, omega n v w = 0) :
    Nonempty (SignedStabiliser n L) :=
  ⟨isotropicSignedStabiliser hiso⟩

/-! ### 5. Cardinality-to-finrank bridges and end-to-end cut rank equality -/

lemma zmod2_card_pow_finrank {W : Type*} [AddCommGroup W] [Module (ZMod 2) W] [Fintype W] :
    Fintype.card W = 2 ^ Module.finrank (ZMod 2) W := by
  classical
  let b := Module.finBasis (ZMod 2) W
  rw [Fintype.card_congr b.equivFun.toEquiv]
  simp [Fintype.card_pi]

def subGroupOnEquivInf {n : ℕ} (L : Submodule (ZMod 2) (V n)) (A : Finset (Fin n)) :
    subGroupOn L A ≃ ↥(L ⊓ U n A : Submodule (ZMod 2) (V n)) where
  toFun h := ⟨(Multiplicative.toAdd h.1).1, ⟨(Multiplicative.toAdd h.1).2, h.2⟩⟩
  invFun x := ⟨Multiplicative.ofAdd ⟨x.1, x.2.1⟩, x.2.2⟩
  left_inv _ := rfl
  right_inv _ := rfl

lemma card_subGroupOn_eq {n : ℕ} (L : Submodule (ZMod 2) (V n)) (A : Finset (Fin n))
    [Fintype (subGroupOn L A)] [Fintype ↥(L ⊓ U n A : Submodule (ZMod 2) (V n))] :
    Fintype.card (subGroupOn L A) =
      2 ^ Module.finrank (ZMod 2) ↥(L ⊓ U n A : Submodule (ZMod 2) (V n)) := by
  rw [Fintype.card_congr (subGroupOnEquivInf L A), zmod2_card_pow_finrank]

/-- Every isotropic subspace `L ≤ V n` has `ZMod 2`-dimension at most `n`. -/
theorem isotropic_finrank_le {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    (hiso : ∀ v ∈ L, ∀ w ∈ L, omega n v w = 0) :
    Module.finrank (ZMod 2) L ≤ n := by
  have hle : L ≤ (omega n).orthogonal L := fun w hw v hv => hiso v hv w hw
  have hsub := Submodule.finrank_mono hle
  have horth := LinearMap.BilinForm.finrank_orthogonal (omega_nondegenerate n) L
  rw [finrank_V] at horth
  omega

/-- For every isotropic subspace `L ≤ V n` and cut `A ⊆ Fin n`, `dim L_A ≤ |A|`. -/
theorem isotropic_inf_U_finrank_le {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    (hiso : ∀ v ∈ L, ∀ w ∈ L, omega n v w = 0) (A : Finset (Fin n)) :
    Module.finrank (ZMod 2) ↥(L ⊓ U n A : Submodule (ZMod 2) (V n)) ≤ A.card := by
  set LA : Submodule (ZMod 2) (V n) := L ⊓ U n A
  have hLA_orth : LA ⊔ U n Aᶜ ≤ (omega n).orthogonal LA := by
    rw [sup_le_iff]
    refine ⟨fun w hw v hv => hiso v hv.1 w hw.1, ?_⟩
    intro w hw v hv
    have hvU : v ∈ (omega n).orthogonal (U n Aᶜ) := by
      rw [orth_U]; exact hv.2
    exact omega_refl n _ _ (hvU w hw)
  have hdisj : LA ⊓ U n Aᶜ = ⊥ := by
    rw [eq_bot_iff]
    intro v hv
    change v = 0
    funext i
    by_cases hi : i ∈ A
    · exact hv.2 i (fun hAc => (Finset.mem_compl.mp hAc) hi)
    · exact hv.1.2 i hi
  have hsup := Submodule.finrank_sup_add_finrank_inf_eq LA (U n Aᶜ)
  rw [hdisj, finrank_bot, add_zero, finrank_U] at hsup
  have hmono := Submodule.finrank_mono hLA_orth
  have horth := LinearMap.BilinForm.finrank_orthogonal (omega_nondegenerate n) LA
  rw [finrank_V] at horth
  have hc : (Aᶜ).card + A.card = n := by
    rw [Finset.card_compl, Fintype.card_fin]
    have := Finset.card_le_univ A; simp at this; omega
  omega

/-- General cut-orthogonality balance for arbitrary subspaces `L ≤ V n`:
`(|A| − dim (L^⊥ ∩ U_A)) + (n − dim L) = |Aᶜ| − dim (L ∩ U_{Aᶜ})`. -/
theorem isotropic_cut_orth_ranks {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    (A : Finset (Fin n)) :
    (A.card : ℤ) -
        Module.finrank (ZMod 2) ↥((omega n).orthogonal L ⊓ U n A : Submodule (ZMod 2) (V n)) +
      ((n : ℤ) - Module.finrank (ZMod 2) L) =
    ((Aᶜ).card : ℤ) -
      Module.finrank (ZMod 2) ↥(L ⊓ U n Aᶜ : Submodule (ZMod 2) (V n)) := by
  have horth : (omega n).orthogonal (L ⊔ U n Aᶜ) = (omega n).orthogonal L ⊓ U n A := by
    rw [orth_sup, orth_U]
  have h1 := LinearMap.BilinForm.finrank_orthogonal (omega_nondegenerate n) (L ⊔ U n Aᶜ)
  rw [horth, finrank_V] at h1
  have h2 := Submodule.finrank_sup_add_finrank_inf_eq L (U n Aᶜ)
  rw [finrank_U] at h2
  have hle : Module.finrank (ZMod 2) (L ⊔ U n Aᶜ : Submodule (ZMod 2) (V n)) ≤ 2 * n := by
    rw [← finrank_V n]; exact Submodule.finrank_le _
  have hc : (Aᶜ).card + A.card = n := by
    rw [Finset.card_compl, Fintype.card_fin]
    have := Finset.card_le_univ A; simp at this; omega
  omega

lemma two_pow_div_two_pow {a b : ℕ} (hba : b ≤ a) :
    ((2 : ℂ) ^ a) / ((2 : ℂ) ^ b) = (2 : ℂ) ^ (a - b) := by
  have ha : a = (a - b) + b := (Nat.sub_add_cancel hba).symm
  conv_lhs => rw [ha, pow_add]
  have hne : ((2 : ℂ) ^ b) ≠ 0 := pow_ne_zero b two_ne_zero
  exact mul_div_cancel_right₀ _ hne

/-- For any isotropic `L ≤ V n`, `tr(P_L) = 2 ^ (n − dim L)`. -/
theorem stabiliser_proj_trace_pow {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    [Fintype L] (hiso : ∀ v ∈ L, ∀ w ∈ L, omega n v w = 0)
    (S : SignedStabiliser n L) :
    (proj S.rep).trace = (2 : ℂ) ^ (n - Module.finrank (ZMod 2) L) := by
  rw [(stabiliser_proj_idem_trace S).2, zmod2_card_pow_finrank]
  push_cast
  exact two_pow_div_two_pow (isotropic_finrank_le hiso)

/-- For any isotropic `L ≤ V n` and cut `A ⊆ Fin n`, `tr(P_{L_A}) = 2 ^ (|A| − dim L_A)`. -/
theorem stabiliser_reduced_proj_trace_pow {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    [Fintype L] (hiso : ∀ v ∈ L, ∀ w ∈ L, omega n v w = 0)
    (S : SignedStabiliser n L) (A : Finset (Fin n))
    [Fintype (subGroupOn L A)] :
    (proj (subRepOn S A)).trace =
      (2 : ℂ) ^ (A.card - Module.finrank (ZMod 2) ↥(L ⊓ U n A : Submodule (ZMod 2) (V n))) := by
  classical
  rw [(stabiliser_reduced_proj S A).2.2, card_subGroupOn_eq L A]
  push_cast
  exact two_pow_div_two_pow (isotropic_inf_U_finrank_le hiso A)

/-- **All-`n` Stabiliser Cut Ranks & Symmetric Area Law (`stabiliser_cut_ranks_eq`):**
for any Lagrangian subspace `L ≤ V n` (`omega|_{L×L} = 0`, `dim L = n`) and cut `A ⊆ Fin n`,
`|A| − dim L_A = |Aᶜ| − dim L_{Aᶜ}` (in both `ℤ` and `ℕ`) and the reduced support projectors
`P_{L_A}` and `P_{L_{Aᶜ}}` have equal trace `2 ^ (|A| − dim L_A)`. -/
theorem stabiliser_cut_ranks_eq {n : ℕ} {L : Submodule (ZMod 2) (V n)}
    [Fintype L] (hiso : ∀ v ∈ L, ∀ w ∈ L, omega n v w = 0)
    (hdim : Module.finrank (ZMod 2) L = n)
    (S : SignedStabiliser n L) (A : Finset (Fin n))
    [Fintype (subGroupOn L A)] [Fintype (subGroupOn L Aᶜ)] :
    ((A.card : ℤ) - Module.finrank (ZMod 2) ↥(L ⊓ U n A : Submodule (ZMod 2) (V n)) =
      ((Aᶜ).card : ℤ) - Module.finrank (ZMod 2) ↥(L ⊓ U n Aᶜ : Submodule (ZMod 2) (V n))) ∧
    (A.card - Module.finrank (ZMod 2) ↥(L ⊓ U n A : Submodule (ZMod 2) (V n)) =
      (Aᶜ).card - Module.finrank (ZMod 2) ↥(L ⊓ U n Aᶜ : Submodule (ZMod 2) (V n))) ∧
    ((proj (subRepOn S A)).trace = (proj (subRepOn S Aᶜ)).trace) ∧
    ((proj (subRepOn S A)).trace =
      (2 : ℂ) ^ (A.card - Module.finrank (ZMod 2) ↥(L ⊓ U n A : Submodule (ZMod 2) (V n)))) := by
  have hZ := area_law hiso hdim A
  have hleA := isotropic_inf_U_finrank_le hiso A
  have hleAc := isotropic_inf_U_finrank_le hiso Aᶜ
  have hN : A.card - Module.finrank (ZMod 2) ↥(L ⊓ U n A : Submodule (ZMod 2) (V n)) =
      (Aᶜ).card - Module.finrank (ZMod 2) ↥(L ⊓ U n Aᶜ : Submodule (ZMod 2) (V n)) := by
    omega
  have htrA := stabiliser_reduced_proj_trace_pow hiso S A
  have htrAc := stabiliser_reduced_proj_trace_pow hiso S Aᶜ
  refine ⟨hZ, hN, ?_, htrA⟩
  rw [htrA, htrAc, hN]

end

end ObeliskV6.Analysis.Information.PauliAreaLawN

#print axioms ObeliskV6.Analysis.Information.PauliAreaLawN.pauliWord_trace_eq_zero
#print axioms ObeliskV6.Analysis.Information.PauliAreaLawN.partialTrace_pauliWord_mem
#print axioms ObeliskV6.Analysis.Information.PauliAreaLawN.partialTrace_pauliWord_not_mem
#print axioms ObeliskV6.Analysis.Information.PauliAreaLawN.stabiliser_proj_idem_trace
#print axioms ObeliskV6.Analysis.Information.PauliAreaLawN.stabiliser_reduced_proj
#print axioms ObeliskV6.Analysis.Information.PauliAreaLawN.stabiliser_cut_ranks_eq
#print axioms ObeliskV6.Analysis.Information.PauliAreaLawN.isotropic_nonempty_signedStabiliser
