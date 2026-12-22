import Mathlib
import ObeliskV6.Bridges.Games.MagicSquare
import ObeliskV6.Analysis.Games.MixedFluxMultiplicity

/-!
# Games — Operational Transgression Theorem for `Z(Vec_{(Z_2)^n}^ω)`

Mathlib. Universal all-`n` formalization of the elementary-operation transgression theorem
for twisted quantum doubles `Z(Vec_{(Z_2)^n}^ω)` of finite elementary abelian 2-groups
`ElemAb2 n := Fin n → ZMod 2`.
-/

namespace ObeliskV6.Analysis.Games.OperationalTransgression

noncomputable section

open Matrix BigOperators ObeliskV6.Analysis.Games.MixedFluxMultiplicity

variable {n : ℕ} (c : NormalizedCocycle3 n)

lemma NormalizedCocycle3.inv_unit_mod {n : ℕ} (c : NormalizedCocycle3 n) (a b d : ElemAb2 n) : (c.ω a b d)⁻¹ * star ((c.ω a b d)⁻¹) = 1 := by
  rw [← c.star_eq_inv, star_star, mul_comm, c.unit_mod]

section CocycleAlgebra

variable {n : ℕ} (c : NormalizedCocycle3 n)

def sQuad (g x : ElemAb2 n) : ℂ :=
  gamma c g g x * alpha c g x x

lemma B_unit_mod (g x y : ElemAb2 n) :
    B c g x y * star (B c g x y) = 1 := by
  unfold B
  simp only [star_mul, star_inv₀, alpha_star_eq_inv]
  have hz := alpha_ne_zero c g
  field_simp [hz]

@[simp]
lemma alpha_zero_flux (x y : ElemAb2 n) : alpha c 0 x y = 1 := by
  simp [alpha, c.norm_left, c.norm_mid, c.norm_right]

@[simp]
lemma alpha_zero_left (g y : ElemAb2 n) : alpha c g 0 y = 1 := by
  simp [alpha, c.norm_left, c.norm_mid, c.norm_right]

@[simp]
lemma alpha_zero_right (g x : ElemAb2 n) : alpha c g x 0 = 1 := by
  simp [alpha, c.norm_left, c.norm_mid, c.norm_right]

@[simp]
lemma gamma_zero_left (h x : ElemAb2 n) : gamma c 0 h x = 1 := by
  simp [gamma, c.norm_left, c.norm_mid, c.norm_right]

@[simp]
lemma gamma_zero_mid (g x : ElemAb2 n) : gamma c g 0 x = 1 := by
  simp [gamma, c.norm_left, c.norm_mid, c.norm_right]

lemma sQuad_sq_one (g x : ElemAb2 n) : (sQuad c g x) ^ 2 = 1 := by
  unfold sQuad
  have h := gamma_tensor_cocycle c g g x x
  rw [elemAb2_add_self, elemAb2_add_self, gamma_zero, alpha_zero_flux, mul_one] at h
  calc
    (gamma c g g x * alpha c g x x) ^ 2
      = gamma c g g x * gamma c g g x * alpha c g x x * alpha c g x x := by ring
    _ = 1 := h

lemma sQuad_ne_zero (g x : ElemAb2 n) : sQuad c g x ≠ 0 := by
  intro h
  have h1 := sQuad_sq_one c g x
  rw [h] at h1
  norm_num at h1

lemma sQuad_inv (g x : ElemAb2 n) : (sQuad c g x)⁻¹ = sQuad c g x := by
  have h := sQuad_sq_one c g x
  rw [sq] at h
  exact inv_eq_of_mul_eq_one_right h

/-- Fulcrum Lemma (part 2): `sQuad ω g` is a quadratic refinement of `B ω g`. -/
lemma sQuad_quadratic_refinement (g x y : ElemAb2 n) :
    sQuad c g x * sQuad c g y * sQuad c g (x + y) = B c g x y := by
  have h1 := gamma_tensor_cocycle c g g x y
  rw [elemAb2_add_self, alpha_zero_flux, mul_one] at h1
  have hxy_x : x + (x + y) = y := by rw [← add_assoc, elemAb2_add_self, zero_add]
  have ha1 : alpha c g x y * alpha c g x (x + y) = alpha c g x x := by
    have h := alpha_cocycle c g x x y
    rw [elemAb2_add_self, alpha_zero_left, one_mul] at h
    exact h
  have ha2 : alpha c g y x * alpha c g y (x + y) = alpha c g y y := by
    have h := alpha_cocycle c g y y x
    rw [elemAb2_add_self, alpha_zero_left, one_mul, add_comm y x] at h
    exact h
  have ha3' : alpha c g (x + y) (x + y) = alpha c g y (x + y) * alpha c g x (x + y) := by
    have h := alpha_cocycle c g x (x + y) (x + y)
    rw [elemAb2_add_self, alpha_zero_right, mul_one, hxy_x] at h
    exact h
  have hprod :
      (alpha c g x y * alpha c g x (x + y)) * (alpha c g y x * alpha c g y (x + y)) =
      alpha c g x x * alpha c g y y := by
    rw [ha1, ha2]
  have halpha_sq : alpha c g x y * alpha c g y x * alpha c g (x + y) (x + y) =
      alpha c g x x * alpha c g y y := by
    rw [ha3', ← hprod]
    ring
  have hsx : (gamma c g g x * alpha c g x x) ^ 2 = 1 := sQuad_sq_one c g x
  have hsy : (gamma c g g y * alpha c g y y) ^ 2 = 1 := sQuad_sq_one c g y
  unfold sQuad B
  rw [← h1]
  have hz2 := alpha_ne_zero c g y x
  rw [eq_mul_inv_iff_mul_eq₀ hz2]
  calc
    gamma c g g x * alpha c g x x * (gamma c g g y * alpha c g y y) *
      (gamma c g g x * gamma c g g y * alpha c g x y * alpha c g x y *
        alpha c g (x + y) (x + y)) * alpha c g y x
      = (gamma c g g x) ^ 2 * (gamma c g g y) ^ 2 * alpha c g x x * alpha c g y y *
          (alpha c g x y * alpha c g y x * alpha c g (x + y) (x + y)) * alpha c g x y := by
            ring
    _ = (gamma c g g x) ^ 2 * (gamma c g g y) ^ 2 * alpha c g x x * alpha c g y y *
          (alpha c g x x * alpha c g y y) * alpha c g x y := by
            rw [halpha_sq]
    _ = (gamma c g g x * alpha c g x x) ^ 2 * (gamma c g g y * alpha c g y y) ^ 2 *
          alpha c g x y := by ring
    _ = alpha c g x y := by rw [hsx, hsy]; ring

/-! ### Gauge invariance under 3-coboundaries `ω ↦ ω · dβ` -/

structure NormalizedCochain2 (n : ℕ) where
  β : ElemAb2 n → ElemAb2 n → ℂ
  unit_mod : ∀ x y, β x y * star (β x y) = 1
  norm_left : ∀ y, β 0 y = 1
  norm_right : ∀ x, β x 0 = 1

lemma NormalizedCochain2.β_ne_zero {n : ℕ} (b : NormalizedCochain2 n) (x y : ElemAb2 n) :
    b.β x y ≠ 0 := by
  intro h
  have h1 := b.unit_mod x y
  rw [h, zero_mul] at h1
  exact zero_ne_one h1

def coboundary3 {n : ℕ} (b : NormalizedCochain2 n) (x y z : ElemAb2 n) : ℂ :=
  b.β y z * b.β x (y + z) * (b.β (x + y) z)⁻¹ * (b.β x y)⁻¹

def mulCoboundary {n : ℕ} (c : NormalizedCocycle3 n) (b : NormalizedCochain2 n) :
    NormalizedCocycle3 n where
  ω x y z := c.ω x y z * coboundary3 b x y z
  unit_mod x y z := by
    have hb : ∀ u v, star (b.β u v) = (b.β u v)⁻¹ := fun u v =>
      (inv_eq_of_mul_eq_one_right (b.unit_mod u v)).symm
    have hbz := b.β_ne_zero
    have hcz := c.ω_ne_zero
    unfold coboundary3
    simp only [star_mul, star_inv₀, c.star_eq_inv, hb]
    field_simp [hbz, hcz]
  cocycle x y z w := by
    have hcc := c.cocycle x y z w
    have hcb : coboundary3 b y z w * coboundary3 b x (y + z) w * coboundary3 b x y z =
        coboundary3 b (x + y) z w * coboundary3 b x y (z + w) := by
      unfold coboundary3
      rw [add_assoc x y z]
      field_simp [b.β_ne_zero]
      ring
    calc
      c.ω y z w * coboundary3 b y z w * (c.ω x (y + z) w * coboundary3 b x (y + z) w) *
          (c.ω x y z * coboundary3 b x y z)
        = (c.ω y z w * c.ω x (y + z) w * c.ω x y z) *
            (coboundary3 b y z w * coboundary3 b x (y + z) w * coboundary3 b x y z) := by ring
      _ = (c.ω (x + y) z w * c.ω x y (z + w)) *
            (coboundary3 b (x + y) z w * coboundary3 b x y (z + w)) := by rw [hcc, hcb]
      _ = c.ω (x + y) z w * coboundary3 b (x + y) z w *
            (c.ω x y (z + w) * coboundary3 b x y (z + w)) := by ring
  norm_left y z := by
    simp [coboundary3, c.norm_left, b.norm_left, mul_inv_cancel₀ (b.β_ne_zero y z)]
  norm_mid x z := by
    simp [coboundary3, c.norm_mid, b.norm_left, b.norm_right, mul_inv_cancel₀ (b.β_ne_zero x z)]
  norm_right x y := by
    simp [coboundary3, c.norm_right, b.norm_right, mul_inv_cancel₀ (b.β_ne_zero x y)]

def gaugeEta {n : ℕ} (b : NormalizedCochain2 n) (g x : ElemAb2 n) : ℂ :=
  b.β x g * (b.β g x)⁻¹

lemma alpha_gauge (b : NormalizedCochain2 n) (g x y : ElemAb2 n) :
    alpha (mulCoboundary c b) g x y =
      alpha c g x y * gaugeEta b g x * gaugeEta b g y * (gaugeEta b g (x + y))⁻¹ := by
  unfold alpha mulCoboundary coboundary3 gaugeEta
  have hbz := b.β_ne_zero
  have hcz := c.ω_ne_zero
  simp only []
  rw [show x + g = g + x from add_comm x g, show y + g = g + y from add_comm y g]
  field_simp [hbz, hcz]

lemma B_gauge_invariant (b : NormalizedCochain2 n) (g x y : ElemAb2 n) :
    B (mulCoboundary c b) g x y = B c g x y := by
  unfold B
  rw [alpha_gauge, alpha_gauge, add_comm y x]
  have hbz := b.β_ne_zero
  have hcz := alpha_ne_zero c g
  have hez : ∀ u, gaugeEta b g u ≠ 0 := fun u => by simp [gaugeEta, hbz]
  field_simp [hez, hcz]

lemma theta_sq_gauge_invariant (b : NormalizedCochain2 n) (g : ElemAb2 n) :
    alpha (mulCoboundary c b) g g g = alpha c g g g := by
  rw [alpha_gauge, elemAb2_add_self]
  simp [gaugeEta, b.norm_left, b.norm_right, mul_inv_cancel₀ (b.β_ne_zero g g)]

lemma sQuad_gauge_invariant (b : NormalizedCochain2 n) (g x : ElemAb2 n) :
    sQuad (mulCoboundary c b) g x = sQuad c g x := by
  have hbz := b.β_ne_zero
  have hcz := c.ω_ne_zero
  have hxg : x + g = g + x := add_comm x g
  simp only [sQuad, alpha_gauge, gamma, mulCoboundary, coboundary3, gaugeEta, alpha,
    elemAb2_add_self, b.norm_left, b.norm_right, hxg]
  field_simp [hbz, hcz]

end CocycleAlgebra

/-! ## 2. Projective representations of `D^ω(G)`, fusion, duality, and constructive existence -/

section ProjReps

variable {n : ℕ} (c : NormalizedCocycle3 n)

lemma irred_ribbon_twist {g : ElemAb2 n} {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (ρ : ProjRep c g ι) (hIrr : IsIrreducible c ρ) :
    ∃ θ : ℂ, θ * star θ = 1 ∧ θ ^ 2 = alpha c g g g ∧ ρ.U g = θ • 1 := by
  rcases irred_central_scalar c ρ hIrr g ((mem_rad_iff c g g).mpr (B_self_flux c g)) with ⟨θ, hθu, hθ⟩
  refine ⟨θ, hθu, ?_, hθ⟩
  have hsq := ρ.mul_law g g
  rw [hθ, elemAb2_add_self, ρ.one_law, smul_mul_smul_comm, mul_one] at hsq
  have hi : ι := Classical.arbitrary ι
  have h0 := congrArg (fun M : Matrix ι ι ℂ => M hi hi) hsq
  simpa [sq] using h0

def dualRep {g : ElemAb2 n} {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (ρ : ProjRep c g ι) : ProjRep c g ι where
  U x := (gamma c g g x)⁻¹ • (ρ.U x).map star
  unitary x := by
    have hinv : (gamma c g g x)⁻¹ * star ((gamma c g g x)⁻¹) = 1 := by
      rw [← gamma_star_eq_inv, star_star, mul_comm, gamma_unit_mod]
    have hconj : ((ρ.U x).map star)ᴴ = (ρ.U x)ᵀ := by
      ext i j; simp
    have hu : (ρ.U x).map star * ((ρ.U x).map star)ᴴ = 1 := by
      rw [hconj]
      have h1 := congrArg Matrix.transpose (ρ.unitary_left x)
      rw [Matrix.transpose_mul, Matrix.transpose_one] at h1
      have hmap : ((ρ.U x)ᴴ)ᵀ = (ρ.U x).map star := by ext i j; simp
      rw [hmap] at h1
      exact mul_eq_one_comm.mp h1
    rw [Matrix.conjTranspose_smul, smul_mul_smul_comm, hinv, one_smul, hu]
  one_law := by
    simp only [gamma_zero, inv_one, one_smul, ρ.one_law]
    ext i j
    by_cases hij : i = j <;> simp [hij, Matrix.one_apply]
  mul_law x y := by
    show ((gamma c g g x)⁻¹ • (ρ.U x).map star) * ((gamma c g g y)⁻¹ • (ρ.U y).map star) =
      alpha c g x y • ((gamma c g g (x + y))⁻¹ • (ρ.U (x + y)).map star)
    rw [smul_mul_smul_comm]
    have hmul : (ρ.U x).map star * (ρ.U y).map star = (alpha c g x y)⁻¹ • (ρ.U (x + y)).map star := by
      ext i j
      simp only [Matrix.mul_apply, Matrix.map_apply, Matrix.smul_apply, smul_eq_mul]
      have hst : ∀ k, star (ρ.U x i k) * star (ρ.U y k j) = star (ρ.U x i k * ρ.U y k j) :=
        fun k => by rw [star_mul, mul_comm]
      simp_rw [hst]
      rw [← star_sum, ← Matrix.mul_apply, ρ.mul_law x y, Matrix.smul_apply, smul_eq_mul,
        star_mul, alpha_star_eq_inv, mul_comm]
    rw [hmul, smul_smul, smul_smul]
    congr 1
    have hgt := gamma_tensor_cocycle c g g x y
    rw [elemAb2_add_self, alpha_zero_flux, mul_one] at hgt
    have hz1 := gamma_ne_zero c g g x
    have hz2 := gamma_ne_zero c g g y
    have hz3 := gamma_ne_zero c g g (x + y)
    have hza := alpha_ne_zero c g x y
    field_simp [hz1, hz2, hz3, hza]
    linear_combination -hgt

lemma dualRep_isIrreducible {g : ElemAb2 n} {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (ρ : ProjRep c g ι) (hIrr : IsIrreducible c ρ) :
    IsIrreducible c (dualRep c ρ) := by
  intro M hM
  have hcomm : ∀ x, M.map star * ρ.U x = ρ.U x * M.map star := by
    intro x
    have hx := hM x
    simp only [dualRep, Matrix.mul_smul, Matrix.smul_mul] at hx
    have hinv : (gamma c g g x)⁻¹ ≠ 0 := inv_ne_zero (gamma_ne_zero c g g x)
    have hx' : M * (ρ.U x).map star = (ρ.U x).map star * M := by
      simpa using smul_right_injective (Matrix ι ι ℂ) hinv hx
    ext i j
    have hij := congrArg (fun A : Matrix ι ι ℂ => star (A i j)) hx'
    simpa [Matrix.mul_apply, star_sum] using hij
  rcases hIrr (M.map star) hcomm with ⟨lam, hlam⟩
  refine ⟨star lam, ?_⟩
  ext i j
  have hij := congrArg (fun A : Matrix ι ι ℂ => star (A i j)) hlam
  by_cases h : i = j <;> simpa [h] using hij

def vacVec (ι : Type) [Fintype ι] [DecidableEq ι] : ι × ι → ℂ :=
  fun p => if p.1 = p.2 then ((1 / Real.sqrt (Fintype.card ι : ℝ) : ℝ) : ℂ) else 0

lemma vacVec_norm_sq (ι : Type) [Fintype ι] [DecidableEq ι] [Nonempty ι] :
    (∑ p : ι × ι, vacVec ι p * star (vacVec ι p)) = 1 := by
  unfold vacVec
  rw [Fintype.sum_prod_type]
  have hdiag : ∀ i : ι, (∑ j : ι, (if i = j then ((1 / Real.sqrt (Fintype.card ι : ℝ) : ℝ) : ℂ) else 0) *
      star (if i = j then ((1 / Real.sqrt (Fintype.card ι : ℝ) : ℝ) : ℂ) else 0)) =
      ((1 / (Fintype.card ι : ℝ) : ℝ) : ℂ) := by
    intro i
    rw [Finset.sum_eq_single i]
    · simp only [↓reduceIte, Complex.star_def, Complex.conj_ofReal]
      norm_cast
      have hpos : (0 : ℝ) < Fintype.card ι := Nat.cast_pos.mpr Fintype.card_pos
      rw [one_div, one_div, ← mul_inv, ← sq, Real.sq_sqrt hpos.le]
    · intro j _ hj
      simp [hj.symm]
    · simp
  simp only [hdiag, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  have hne : (Fintype.card ι : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr Fintype.card_ne_zero
  push_cast
  field_simp [hne]

lemma vacVec_invariant {g : ElemAb2 n} {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (ρ : ProjRep c g ι) (x : ElemAb2 n) :
    (tensorRep c ρ (dualRep c ρ)).U x *ᵥ vacVec ι = vacVec ι := by
  ext ⟨i, j⟩
  simp only [Matrix.mulVec, dotProduct, tensorRep, dualRep, Matrix.smul_apply, smul_eq_mul,
    Matrix.kroneckerMap_apply, Matrix.map_apply, vacVec]
  rw [Fintype.sum_prod_type]
  have hinner : ∀ k : ι, (∑ l : ι,
      gamma c g g x * (ρ.U x i k * ((gamma c g g x)⁻¹ * star (ρ.U x j l))) *
        if k = l then ((1 / Real.sqrt (Fintype.card ι : ℝ) : ℝ) : ℂ) else 0) =
      ((1 / Real.sqrt (Fintype.card ι : ℝ) : ℝ) : ℂ) * (ρ.U x i k * star (ρ.U x j k)) := by
    intro k
    rw [Finset.sum_eq_single k]
    · simp only [↓reduceIte]
      have hz := gamma_ne_zero c g g x
      field_simp [hz]
    · intro l _ hl
      simp [hl.symm]
    · simp
  simp only [hinner, ← Finset.mul_sum]
  have hu : ∑ k : ι, ρ.U x i k * star (ρ.U x j k) = if i = j then 1 else 0 := by
    have h1 := congrArg (fun M : Matrix ι ι ℂ => M i j) (ρ.unitary x)
    simpa [Matrix.mul_apply, Matrix.one_apply] using h1
  rw [hu]
  split_ifs <;> simp

lemma vacVec_invariant_left {g : ElemAb2 n} {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (ρ : ProjRep c g ι) (x : ElemAb2 n) :
    (tensorRep c (dualRep c ρ) ρ).U x *ᵥ vacVec ι = vacVec ι := by
  ext ⟨i, j⟩
  simp only [Matrix.mulVec, dotProduct, tensorRep, dualRep, Matrix.smul_apply, smul_eq_mul,
    Matrix.kroneckerMap_apply, Matrix.map_apply, vacVec]
  rw [Fintype.sum_prod_type]
  have hinner : ∀ k : ι, (∑ l : ι,
      gamma c g g x * ((gamma c g g x)⁻¹ * star (ρ.U x i k) * ρ.U x j l) *
        if k = l then ((1 / Real.sqrt (Fintype.card ι : ℝ) : ℝ) : ℂ) else 0) =
      ((1 / Real.sqrt (Fintype.card ι : ℝ) : ℝ) : ℂ) * (star (ρ.U x i k) * ρ.U x j k) := by
    intro k
    rw [Finset.sum_eq_single k]
    · simp only [↓reduceIte]
      have hz := gamma_ne_zero c g g x
      field_simp [hz]
    · intro l _ hl
      simp [hl.symm]
    · simp
  simp only [hinner, ← Finset.mul_sum]
  have hu : ∑ k : ι, star (ρ.U x i k) * ρ.U x j k = if i = j then 1 else 0 := by
    have h1 := congrArg (fun M : Matrix ι ι ℂ => star (M i j)) (ρ.unitary x)
    simp only [Matrix.mul_apply, Matrix.conjTranspose_apply, Matrix.one_apply, star_sum, star_mul,
      star_star] at h1
    have hst : (∑ k : ι, star (ρ.U x i k) * ρ.U x j k) = ∑ k : ι, ρ.U x j k * star (ρ.U x i k) :=
      Finset.sum_congr rfl fun k _ => mul_comm _ _
    rw [hst]
    rw [h1]
    by_cases hij : i = j <;> simp [hij]
  rw [hu]
  split_ifs <;> simp

/-- `D^ω(G)` braiding operator `R : ι₁ × ι₂ → ι₂ × ι₁` mapping `u ⊗ v ↦ (ρ₂.U g₁ v) ⊗ u`. -/
def braidMatrix {g₁ g₂ : ElemAb2 n} {ι₁ ι₂ : Type} [Fintype ι₁] [DecidableEq ι₁] [Nonempty ι₁]
    [Fintype ι₂] [DecidableEq ι₂] [Nonempty ι₂] (ρ₂ : ProjRep c g₂ ι₂) :
    Matrix (ι₂ × ι₁) (ι₁ × ι₂) ℂ :=
  Matrix.of fun p q => if p.2 = q.1 then ρ₂.U g₁ p.1 q.2 else 0

def swapMatrix (ι₁ ι₂ : Type) [Fintype ι₁] [DecidableEq ι₁] [Fintype ι₂] [DecidableEq ι₂] :
    Matrix (ι₂ × ι₁) (ι₁ × ι₂) ℂ :=
  Matrix.of fun p q => if p.2 = q.1 ∧ p.1 = q.2 then 1 else 0

/-- Same-flux braiding is literally `θ₂ • SWAP` (a scalar phase times coordinate permutation). -/
lemma sameFlux_braid_eq_smul_swap {g : ElemAb2 n} {ι₁ ι₂ : Type} [Fintype ι₁] [DecidableEq ι₁] [Nonempty ι₁]
    [Fintype ι₂] [DecidableEq ι₂] [Nonempty ι₂] (ρ₂ : ProjRep c g ι₂) (hIrr₂ : IsIrreducible c ρ₂) :
    ∃ θ₂ : ℂ, θ₂ * star θ₂ = 1 ∧ braidMatrix c (g₁ := g) ρ₂ = θ₂ • swapMatrix ι₁ ι₂ := by
  rcases irred_ribbon_twist c ρ₂ hIrr₂ with ⟨θ₂, hθu, _, hθ⟩
  refine ⟨θ₂, hθu, ?_⟩
  ext p q
  simp only [braidMatrix, swapMatrix, Matrix.smul_apply, Matrix.of_apply, smul_eq_mul, hθ,
    Matrix.one_apply]
  split_ifs <;> simp_all

end ProjReps

/-! ## 3. Constructive symplectic existence of irreducible projective representations -/

section Existence

def bForm {n : ℕ} (c : NormalizedCocycle3 n) (g x y : ElemAb2 n) : ZMod 2 :=
  if B c g x y = 1 then 0 else 1

lemma B_eq_one_or_neg_one {n : ℕ} (c : NormalizedCocycle3 n) (g x y : ElemAb2 n) :
    B c g x y = 1 ∨ B c g x y = -1 :=
  sq_eq_one_iff.mp (B_sq_one c g x y)

lemma bForm_eq_zero_iff {n : ℕ} (c : NormalizedCocycle3 n) (g x y : ElemAb2 n) :
    bForm c g x y = 0 ↔ B c g x y = 1 := by
  unfold bForm
  split_ifs with h <;> simp [h]

lemma bForm_eq_one_iff {n : ℕ} (c : NormalizedCocycle3 n) (g x y : ElemAb2 n) :
    bForm c g x y = 1 ↔ B c g x y = -1 := by
  unfold bForm
  have hne : (-1 : ℂ) ≠ 1 := by norm_num
  rcases B_eq_one_or_neg_one c g x y with h | h <;> simp [h, hne]
  norm_num

lemma bForm_add_right {n : ℕ} (c : NormalizedCocycle3 n) (g x y z : ElemAb2 n) :
    bForm c g x (y + z) = bForm c g x y + bForm c g x z := by
  unfold bForm
  rw [B_bimult_right]
  have hne : (-1 : ℂ) ≠ 1 := by norm_num
  rcases B_eq_one_or_neg_one c g x y with hy | hy <;>
    rcases B_eq_one_or_neg_one c g x z with hz | hz <;>
    simp [hy, hz, hne] <;> decide

lemma bForm_add_left {n : ℕ} (c : NormalizedCocycle3 n) (g x y z : ElemAb2 n) :
    bForm c g (x + y) z = bForm c g x z + bForm c g y z := by
  unfold bForm
  rw [B_bimult_left]
  have hne : (-1 : ℂ) ≠ 1 := by norm_num
  rcases B_eq_one_or_neg_one c g x z with hx | hx <;>
    rcases B_eq_one_or_neg_one c g y z with hy | hy <;>
    simp [hx, hy, hne] <;> decide

lemma bForm_self {n : ℕ} (c : NormalizedCocycle3 n) (g x : ElemAb2 n) :
    bForm c g x x = 0 := by
  simp [bForm, B_alt_self]

lemma bForm_symm {n : ℕ} (c : NormalizedCocycle3 n) (g x y : ElemAb2 n) :
    bForm c g x y = bForm c g y x := by
  simp [bForm, B_symm]

@[simp]
lemma bForm_zero_right {n : ℕ} (c : NormalizedCocycle3 n) (g x : ElemAb2 n) :
    bForm c g x 0 = 0 := by
  rw [bForm_eq_zero_iff]; simp [B]

def unitSqrt (z : ℂ) : ℂ := Complex.exp ((Complex.arg z / 2 : ℝ) * Complex.I)

lemma unitSqrt_sq {z : ℂ} (hz : z * star z = 1) : unitSqrt z ^ 2 = z := by
  unfold unitSqrt
  rw [← Complex.exp_nat_mul]
  have h2 : (↑(2 : ℕ) : ℂ) * ((↑(Complex.arg z / 2) : ℂ) * Complex.I) = (Complex.arg z : ℂ) * Complex.I := by
    push_cast; ring
  rw [h2]
  have hnorm : ‖z‖ = 1 := by
    have hre : ‖z‖ ^ 2 = 1 := by
      have h1 : (‖z‖ ^ 2 : ℂ) = 1 := by
        rw [← Complex.ofReal_pow, ← Complex.normSq_eq_norm_sq, ← Complex.mul_conj,
          ← Complex.star_def, hz]
      exact Complex.ofReal_inj.mp (by simpa using h1)
    nlinarith [norm_nonneg z]
  have hpolar := Complex.norm_mul_exp_arg_mul_I z
  rw [hnorm, Complex.ofReal_one, one_mul] at hpolar
  exact hpolar

lemma unitSqrt_unit_mod (z : ℂ) : unitSqrt z * star (unitSqrt z) = 1 := by
  unfold unitSqrt
  rw [Complex.star_def, ← Complex.exp_conj]
  simp only [map_mul, Complex.conj_ofReal, Complex.conj_I, mul_neg]
  rw [← Complex.exp_add]
  simp

/-- Any normalized symmetric unit-modulus 2-cocycle on `(ZMod 2)^n` is a coboundary `f x * f y * (f (x+y))⁻¹`. -/
lemma exists_symm_coboundary :
    ∀ (n : ℕ) (ν : ElemAb2 n → ElemAb2 n → ℂ),
      (∀ x y, ν x y * star (ν x y) = 1) →
      (∀ x y, ν x y = ν y x) →
      (∀ x y z, ν y z * ν x (y + z) = ν (x + y) z * ν x y) →
      (∀ y, ν 0 y = 1) →
      (∀ x, ν x 0 = 1) →
      ∃ f : ElemAb2 n → ℂ, (∀ x, f x * star (f x) = 1) ∧ f 0 = 1 ∧
        ∀ x y, ν x y = f x * f y * (f (x + y))⁻¹ := by
  intro n
  induction n with
  | zero =>
    intro ν _ _ _ h0 _
    refine ⟨fun _ => 1, fun _ => by simp, rfl, fun x y => ?_⟩
    have hx : x = 0 := Subsingleton.elim _ _
    have hy : y = 0 := Subsingleton.elim _ _
    subst hx hy
    simpa using h0 0
  | succ m ih =>
    intro ν hunit hsym hcoc h0l h0r
    let emb : ElemAb2 m → ElemAb2 (m + 1) := fun x' => Fin.cases 0 x'
    let e0 : ElemAb2 (m + 1) := Fin.cases 1 (fun _ => 0)
    have emb_add : ∀ x' y', emb (x' + y') = emb x' + emb y' := by
      intro x' y'; ext i; refine Fin.cases (by simp [emb]) (fun j => by simp [emb]) i
    have emb_zero : emb 0 = 0 := by
      ext i; refine Fin.cases rfl (fun j => rfl) i
    have split_vec : ∀ x : ElemAb2 (m + 1),
        x = (if x 0 = 0 then emb (Fin.tail x) else e0 + emb (Fin.tail x)) := by
      intro x
      ext i
      refine Fin.cases ?_ (fun j => ?_) i
      · have h0 : x 0 = 0 ∨ x 0 = 1 := (by decide : ∀ t : ZMod 2, t = 0 ∨ t = 1) (x 0)
        rcases h0 with hx | hx <;> simp [hx, emb, e0]
      · split_ifs <;> simp [emb, e0, Fin.tail]
    have hν_ne : ∀ u v, ν u v ≠ 0 := fun u v h => by
      have hu := hunit u v; rw [h, zero_mul] at hu; exact zero_ne_one hu
    let ν' : ElemAb2 m → ElemAb2 m → ℂ := fun x' y' => ν (emb x') (emb y')
    have ih_res := ih ν'
      (fun x' y' => hunit _ _)
      (fun x' y' => hsym _ _)
      (fun x' y' z' => by simp only [ν', emb_add]; exact hcoc _ _ _)
      (fun y' => by simp only [ν', emb_zero]; exact h0l _)
      (fun x' => by simp only [ν', emb_zero]; exact h0r _)
    rcases ih_res with ⟨f', hf'u, hf'0, hf'eq⟩
    have hf'_ne : ∀ x', f' x' ≠ 0 := fun x' h => by
      have hu := hf'u x'; rw [h, zero_mul] at hu; exact zero_ne_one hu
    let c0 := unitSqrt (ν e0 e0)
    have hc0u : c0 * star c0 = 1 := unitSqrt_unit_mod (ν e0 e0)
    have hc0sq : c0 * c0 = ν e0 e0 := by
      simpa [sq] using unitSqrt_sq (hunit e0 e0)
    have hc0_ne : c0 ≠ 0 := fun h => by rw [h, zero_mul] at hc0u; exact zero_ne_one hc0u
    let f : ElemAb2 (m + 1) → ℂ := fun x =>
      if x 0 = 0 then f' (Fin.tail x) else c0 * f' (Fin.tail x) * (ν e0 (emb (Fin.tail x)))⁻¹
    refine ⟨f, ?_, ?_, ?_⟩
    · intro x
      dsimp only [f]
      split_ifs
      · exact hf'u _
      · have h1 : star (ν e0 (emb (Fin.tail x))) = (ν e0 (emb (Fin.tail x)))⁻¹ :=
          (inv_eq_of_mul_eq_one_right (hunit _ _)).symm
        simp only [star_mul, star_inv₀, h1]
        field_simp [hc0_ne, hf'_ne, hν_ne]
        calc c0 * f' (Fin.tail x) * star (f' (Fin.tail x)) * star c0
            = (c0 * star c0) * (f' (Fin.tail x) * star (f' (Fin.tail x))) := by ring
          _ = 1 * 1 := by rw [hc0u, hf'u (Fin.tail x)]
          _ = 1 := one_mul 1
    · have htail0 : Fin.tail (0 : ElemAb2 (m + 1)) = 0 := rfl
      simp [f, hf'0, htail0, emb_zero, h0r]
    · intro x y
      have htail_add : Fin.tail (x + y) = Fin.tail x + Fin.tail y := by ext i; simp [Fin.tail]
      have hz2 : ∀ t : ZMod 2, t = 0 ∨ t = 1 := by decide
      have hx0 : x 0 = 0 ∨ x 0 = 1 := hz2 (x 0)
      have hy0 : y 0 = 0 ∨ y 0 = 1 := hz2 (y 0)
      have he02 : e0 + e0 = 0 := elemAb2_add_self e0
      rcases hx0 with hx | hx <;> rcases hy0 with hy | hy
      · -- Case (0, 0):
        have hxy : (x + y) 0 = 0 := by simp [hx, hy]
        have hx_emb : x = emb (Fin.tail x) := by simpa [hx] using split_vec x
        have hy_emb : y = emb (Fin.tail y) := by simpa [hy] using split_vec y
        conv_lhs => rw [hx_emb, hy_emb]
        simpa [f, hx, hy, hxy, htail_add, ν'] using hf'eq (Fin.tail x) (Fin.tail y)
      · -- Case (0, 1):
        have hxy : (x + y) 0 = 1 := by simp [hx, hy]
        have hx_emb : x = emb (Fin.tail x) := by simpa [hx] using split_vec x
        have hy_emb : y = e0 + emb (Fin.tail y) := by simpa [hy] using split_vec y
        have hmain : ν e0 (emb (Fin.tail y)) * ν (emb (Fin.tail x)) (e0 + emb (Fin.tail y)) =
            ν (emb (Fin.tail x)) (emb (Fin.tail y)) * ν e0 (emb (Fin.tail x) + emb (Fin.tail y)) := by
          have h1 := hcoc (emb (Fin.tail x)) e0 (emb (Fin.tail y))
          have h2 := hcoc e0 (emb (Fin.tail x)) (emb (Fin.tail y))
          rw [add_comm (emb (Fin.tail x)) e0, hsym (emb (Fin.tail x)) e0] at h1
          exact h1.trans h2.symm
        have heq_f' : ν (emb (Fin.tail x)) (emb (Fin.tail y)) =
            f' (Fin.tail x) * f' (Fin.tail y) * (f' (Fin.tail x + Fin.tail y))⁻¹ := hf'eq _ _
        have hdiv : ν (emb (Fin.tail x)) (e0 + emb (Fin.tail y)) =
            ν (emb (Fin.tail x)) (emb (Fin.tail y)) * ν e0 (emb (Fin.tail x) + emb (Fin.tail y)) *
            (ν e0 (emb (Fin.tail y)))⁻¹ := by
          have := hν_ne e0 (emb (Fin.tail y))
          field_simp [this]; linear_combination hmain
        conv_lhs => rw [hx_emb, hy_emb]
        simp only [f, hx, hy, hxy, ↓reduceIte, one_ne_zero, htail_add, emb_add]
        rw [hdiv, heq_f']
        field_simp [hc0_ne, hf'_ne, hν_ne]
      · -- Case (1, 0):
        have hxy : (x + y) 0 = 1 := by simp [hx, hy]
        have hx_emb : x = e0 + emb (Fin.tail x) := by simpa [hx] using split_vec x
        have hy_emb : y = emb (Fin.tail y) := by simpa [hy] using split_vec y
        have hcoc1 := hcoc e0 (emb (Fin.tail x)) (emb (Fin.tail y))
        have heq_f' : ν (emb (Fin.tail x)) (emb (Fin.tail y)) =
            f' (Fin.tail x) * f' (Fin.tail y) * (f' (Fin.tail x + Fin.tail y))⁻¹ := hf'eq _ _
        have hdiv : ν (e0 + emb (Fin.tail x)) (emb (Fin.tail y)) =
            ν (emb (Fin.tail x)) (emb (Fin.tail y)) * ν e0 (emb (Fin.tail x) + emb (Fin.tail y)) *
            (ν e0 (emb (Fin.tail x)))⁻¹ := by
          have := hν_ne e0 (emb (Fin.tail x))
          field_simp [this]; linear_combination -hcoc1
        conv_lhs => rw [hx_emb, hy_emb]
        simp only [f, hx, hy, hxy, ↓reduceIte, one_ne_zero, htail_add, emb_add]
        rw [hdiv, heq_f']
        field_simp [hc0_ne, hf'_ne, hν_ne]
      · -- Case (1, 1):
        have hxy : (x + y) 0 = 0 := by simp [hx, hy]; decide
        have hx_emb : x = e0 + emb (Fin.tail x) := by simpa [hx] using split_vec x
        have hy_emb : y = e0 + emb (Fin.tail y) := by simpa [hy] using split_vec y
        have hc1 := hcoc e0 (emb (Fin.tail x)) (e0 + emb (Fin.tail y))
        have hc2 := hcoc (emb (Fin.tail x)) e0 (emb (Fin.tail y))
        have hc3 := hcoc e0 e0 (emb (Fin.tail x) + emb (Fin.tail y))
        have hc4 := hcoc e0 (emb (Fin.tail x)) (emb (Fin.tail y))
        have ha2 : emb (Fin.tail x) + (e0 + emb (Fin.tail y)) = e0 + (emb (Fin.tail x) + emb (Fin.tail y)) := by abel
        have ha3 : emb (Fin.tail x) + e0 = e0 + emb (Fin.tail x) := add_comm _ _
        rw [ha2] at hc1
        rw [ha3] at hc2
        rw [he02, h0l] at hc3
        have hsym_e : ν (emb (Fin.tail x)) e0 = ν e0 (emb (Fin.tail x)) := hsym _ _
        have hmain : ν (e0 + emb (Fin.tail x)) (e0 + emb (Fin.tail y)) *
            (ν e0 (emb (Fin.tail x)) * ν e0 (emb (Fin.tail y))) =
            ν e0 e0 * ν (emb (Fin.tail x)) (emb (Fin.tail y)) := by
          have hne_sum := hν_ne e0 (emb (Fin.tail x) + emb (Fin.tail y))
          apply mul_right_cancel₀ hne_sum
          calc ν (e0 + emb (Fin.tail x)) (e0 + emb (Fin.tail y)) *
                (ν e0 (emb (Fin.tail x)) * ν e0 (emb (Fin.tail y))) *
                ν e0 (emb (Fin.tail x) + emb (Fin.tail y))
              = (ν (e0 + emb (Fin.tail x)) (e0 + emb (Fin.tail y)) * ν e0 (emb (Fin.tail x))) *
                  ν e0 (emb (Fin.tail y)) * ν e0 (emb (Fin.tail x) + emb (Fin.tail y)) := by ring
            _ = (ν (emb (Fin.tail x)) (e0 + emb (Fin.tail y)) * ν e0 (e0 + (emb (Fin.tail x) + emb (Fin.tail y)))) *
                  ν e0 (emb (Fin.tail y)) * ν e0 (emb (Fin.tail x) + emb (Fin.tail y)) := by rw [hc1]
            _ = (ν (emb (Fin.tail x)) (e0 + emb (Fin.tail y)) * ν e0 (emb (Fin.tail y))) *
                  (ν e0 (emb (Fin.tail x) + emb (Fin.tail y)) * ν e0 (e0 + (emb (Fin.tail x) + emb (Fin.tail y)))) := by ring
            _ = (ν (e0 + emb (Fin.tail x)) (emb (Fin.tail y)) * ν (emb (Fin.tail x)) e0) *
                  (1 * ν e0 e0) := by
                  rw [mul_comm (ν (emb (Fin.tail x)) (e0 + emb (Fin.tail y))) (ν e0 (emb (Fin.tail y))),
                    hc2, hc3]
            _ = (ν (e0 + emb (Fin.tail x)) (emb (Fin.tail y)) * ν e0 (emb (Fin.tail x))) * ν e0 e0 := by
                  rw [hsym_e, one_mul]
            _ = (ν (emb (Fin.tail x)) (emb (Fin.tail y)) * ν e0 (emb (Fin.tail x) + emb (Fin.tail y))) * ν e0 e0 := by
                  rw [← hc4]
            _ = ν e0 e0 * ν (emb (Fin.tail x)) (emb (Fin.tail y)) * ν e0 (emb (Fin.tail x) + emb (Fin.tail y)) := by ring
        have heq_f' : ν (emb (Fin.tail x)) (emb (Fin.tail y)) =
            f' (Fin.tail x) * f' (Fin.tail y) * (f' (Fin.tail x + Fin.tail y))⁻¹ := hf'eq _ _
        have hdiv : ν (e0 + emb (Fin.tail x)) (e0 + emb (Fin.tail y)) =
            ν e0 e0 * ν (emb (Fin.tail x)) (emb (Fin.tail y)) *
            (ν e0 (emb (Fin.tail x)))⁻¹ * (ν e0 (emb (Fin.tail y)))⁻¹ := by
          field_simp [hν_ne]; linear_combination hmain
        conv_lhs => rw [hx_emb, hy_emb]
        simp only [f, hx, hy, hxy, ↓reduceIte, one_ne_zero, htail_add]
        rw [hdiv, ← hc0sq, heq_f']
        field_simp [hc0_ne, hf'_ne, hν_ne]

/-- Pauli X and Z matrices on `Bool`. -/
def pauliX : Matrix Bool Bool ℂ := Matrix.of fun i j => if i = j then 0 else 1
def pauliZ : Matrix Bool Bool ℂ := Matrix.of fun i j => if i = j then (if i then -1 else 1) else 0

lemma pauliX_unitary : pauliX * pauliXᴴ = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [pauliX, Matrix.mul_apply, Matrix.one_apply]

lemma pauliZ_unitary : pauliZ * pauliZᴴ = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [pauliZ, Matrix.mul_apply, Matrix.one_apply]

lemma pauliX_sq : pauliX * pauliX = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [pauliX, Matrix.mul_apply, Matrix.one_apply]

lemma pauliZ_sq : pauliZ * pauliZ = 1 := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [pauliZ, Matrix.mul_apply, Matrix.one_apply]

lemma pauliX_mul_pauliZ : pauliX * pauliZ = (-1 : ℂ) • (pauliZ * pauliX) := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [pauliX, pauliZ, Matrix.mul_apply]

lemma pauli_irred (M : Matrix Bool Bool ℂ)
    (hX : M * pauliX = pauliX * M) (hZ : M * pauliZ = pauliZ * M) :
    ∃ lam : ℂ, M = lam • 1 := by
  refine ⟨M false false, ?_⟩
  have h01 := congrArg (fun A : Matrix Bool Bool ℂ => A false true) hZ
  have h10 := congrArg (fun A : Matrix Bool Bool ℂ => A true false) hZ
  have hdiag := congrArg (fun A : Matrix Bool Bool ℂ => A false true) hX
  simp [pauliX, pauliZ, Matrix.mul_apply] at h01 h10 hdiag
  have hft : M false true = 0 := by linear_combination -(1 / 2 : ℂ) * h01
  have htf : M true false = 0 := by linear_combination (1 / 2 : ℂ) * h10
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.one_apply, hft, htf, hdiag]

set_option maxHeartbeats 400000 in
/-- Symplectic construction on any subspace `V : Submodule (ZMod 2) (ElemAb2 n)`:
    produces a finite nonempty index type `ι`, a unit-modulus 2-cocycle `μ` on `V` with
    `μ x y * (μ y x)⁻¹ = B c g x y`, and a unitary irreducible `μ`-projective rep of `V`. -/
lemma exists_irred_on_subspace {n : ℕ} (c : NormalizedCocycle3 n) (g : ElemAb2 n) :
    ∀ (d : ℕ) (V : Submodule (ZMod 2) (ElemAb2 n)),
      Module.finrank (ZMod 2) V = d →
      ∃ (ι : Type) (_ : Fintype ι) (_ : DecidableEq ι) (_ : Nonempty ι)
        (μ : ElemAb2 n → ElemAb2 n → ℂ) (U : ElemAb2 n → Matrix ι ι ℂ),
        (∀ x y, μ x y * star (μ x y) = 1) ∧
        (∀ y, μ 0 y = 1) ∧ (∀ x, μ x 0 = 1) ∧
        (∀ x ∈ V, ∀ y ∈ V, ∀ z ∈ V, μ y z * μ x (y + z) = μ (x + y) z * μ x y) ∧
        (∀ x ∈ V, ∀ y ∈ V, μ x y * (μ y x)⁻¹ = B c g x y) ∧
        (∀ x, U x * (U x)ᴴ = 1) ∧
        U 0 = 1 ∧
        (∀ x ∈ V, ∀ y ∈ V, U x * U y = μ x y • U (x + y)) ∧
        (∀ M : Matrix ι ι ℂ, (∀ x ∈ V, M * U x = U x * M) → ∃ lam : ℂ, M = lam • 1) := by
  intro d
  induction d using Nat.strong_induction_on with
  | ind d ih =>
    intro V hd
    by_cases hflat : ∀ u ∈ V, ∀ v ∈ V, B c g u v = 1
    · -- Base case: B is identically 1 on V -> 1-dimensional trivial rep on PUnit!
      refine ⟨PUnit, inferInstance, inferInstance, ⟨PUnit.unit⟩,
        (fun _ _ => 1), (fun _ => 1),
        (fun _ _ => by simp), (fun _ => rfl), (fun _ => rfl),
        (fun _ _ _ _ _ _ => by simp),
        (fun x hx y hy => by simp [hflat x hx y hy]),
        (fun _ => by simp), rfl,
        (fun _ _ _ _ => by simp),
        (fun M _ => ⟨M PUnit.unit PUnit.unit, by ext i j; simp [Subsingleton.elim i PUnit.unit, Subsingleton.elim j PUnit.unit]⟩)⟩
    · -- Symplectic step: pick u, v in V with B c g u v = -1!
      push Not at hflat
      rcases hflat with ⟨u, hu, v, hv, huv⟩
      have huv_neg : B c g u v = -1 := by
        rcases B_eq_one_or_neg_one c g u v with h | h
        · exact absurd h huv
        · exact h
      let W : Submodule (ZMod 2) (ElemAb2 n) :=
        { carrier := {w ∈ V | B c g u w = 1 ∧ B c g v w = 1}
          zero_mem' := ⟨V.zero_mem, by simp [B], by simp [B]⟩
          add_mem' := fun ha hb => ⟨V.add_mem ha.1 hb.1,
            by rw [B_bimult_right, ha.2.1, hb.2.1, mul_one],
            by rw [B_bimult_right, ha.2.2, hb.2.2, mul_one]⟩
          smul_mem' := fun r w hw => by
            rcases (by decide : ∀ t : ZMod 2, t = 0 ∨ t = 1) r with rfl | rfl
            · rw [zero_smul]
              exact ⟨V.zero_mem, by simp [B], by simp [B]⟩
            · rw [one_smul]
              exact hw }
      -- Linear map φ : V →ₗ[ZMod 2] (ZMod 2 × ZMod 2) sending w ↦ (bForm u w, bForm v w)
      -- is surjective with kernel W!
      let φ : V →ₗ[ZMod 2] (ZMod 2 × ZMod 2) :=
        { toFun := fun w => (bForm c g u w.1, bForm c g v w.1)
          map_add' := fun x y => by ext <;> simp [bForm_add_right]
          map_smul' := fun r x => by
            rcases (by decide : ∀ t : ZMod 2, t = 0 ∨ t = 1) r with rfl | rfl
            · simp [zero_smul, bForm, B]
            · simp [one_smul] }
      have hker : LinearMap.ker φ = W.comap V.subtype := by
        ext ⟨w, hw⟩
        simp only [LinearMap.mem_ker, Prod.ext_iff, Submodule.mem_comap, Submodule.coe_subtype,
          φ, LinearMap.coe_mk, AddHom.coe_mk]
        exact ⟨fun ⟨h1, h2⟩ => ⟨hw, (bForm_eq_zero_iff c g u w).mp h1, (bForm_eq_zero_iff c g v w).mp h2⟩,
          fun ⟨_, h1, h2⟩ => ⟨(bForm_eq_zero_iff c g u w).mpr h1, (bForm_eq_zero_iff c g v w).mpr h2⟩⟩
      have hsurj : Function.Surjective φ := by
        intro ⟨a, b⟩
        refine ⟨⟨a • v + b • u, V.add_mem (V.smul_mem a hv) (V.smul_mem b hu)⟩, ?_⟩
        ext
        · simp only [φ, LinearMap.coe_mk, AddHom.coe_mk, bForm_add_right]
          rcases (by decide : ∀ t : ZMod 2, t = 0 ∨ t = 1) a with rfl | rfl <;>
            rcases (by decide : ∀ t : ZMod 2, t = 0 ∨ t = 1) b with rfl | rfl <;>
            simp [bForm_self, (bForm_eq_one_iff c g u v).mpr huv_neg]
        · simp only [φ, LinearMap.coe_mk, AddHom.coe_mk, bForm_add_right]
          rcases (by decide : ∀ t : ZMod 2, t = 0 ∨ t = 1) a with rfl | rfl <;>
            rcases (by decide : ∀ t : ZMod 2, t = 0 ∨ t = 1) b with rfl | rfl <;>
            simp [bForm_self, bForm_symm c g v u, (bForm_eq_one_iff c g u v).mpr huv_neg]
      have hrank := LinearMap.finrank_range_add_finrank_ker φ
      rw [LinearMap.range_eq_top.mpr hsurj, finrank_top] at hrank
      have hfin_prod : Module.finrank (ZMod 2) (ZMod 2 × ZMod 2) = 2 := by simp
      have hW_le : W ≤ V := fun w hw => hw.1
      have hker_dim : Module.finrank (ZMod 2) (LinearMap.ker φ) = Module.finrank (ZMod 2) W := by
        rw [hker]
        exact LinearEquiv.finrank_eq (Submodule.comapSubtypeEquivOfLe hW_le)
      rw [hfin_prod, hker_dim, hd] at hrank
      have hWd : Module.finrank (ZMod 2) W < d := by omega
      rcases ih (Module.finrank (ZMod 2) W) hWd W rfl with
        ⟨ιW, _, _, _, μW, UW, hμWu, hμW0l, hμW0r, hμWcoc, hμWB, hUWu, hUW0, hUWmul, hUW_irr⟩
      -- Decompose any x ∈ ElemAb2 n relative to u, v:
      let ca : ElemAb2 n → ZMod 2 := fun x => bForm c g x v
      let cb : ElemAb2 n → ZMod 2 := fun x => bForm c g u x
      let projW : ElemAb2 n → ElemAb2 n := fun x => x + ca x • u + cb x • v
      have hprojW_mem : ∀ x ∈ V, projW x ∈ W := by
        intro x hx
        refine ⟨V.add_mem (V.add_mem hx (V.smul_mem _ hu)) (V.smul_mem _ hv), ?_, ?_⟩
        · have h1 : bForm c g u (projW x) =
              bForm c g u x + bForm c g u (ca x • u) + bForm c g u (cb x • v) := by
            dsimp only [projW]; rw [bForm_add_right, bForm_add_right]
          have hbu : bForm c g u (ca x • u) = 0 := by
            rcases (by decide : ∀ t : ZMod 2, t = 0 ∨ t = 1) (ca x) with hca | hca <;>
              simp [hca, bForm_self]
          have hbv : bForm c g u (cb x • v) = cb x := by
            rcases (by decide : ∀ t : ZMod 2, t = 0 ∨ t = 1) (cb x) with hcb | hcb <;>
              simp [hcb, bForm_self, (bForm_eq_one_iff c g u v).mpr huv_neg]
          have hbx : bForm c g u x = cb x := rfl
          have htot : bForm c g u (projW x) = 0 := by
            rw [h1, hbu, hbv, hbx]; simp [CharTwo.add_self_eq_zero]
          exact (bForm_eq_zero_iff c g u (projW x)).mp htot
        · have h1 : bForm c g v (projW x) =
              bForm c g v x + bForm c g v (ca x • u) + bForm c g v (cb x • v) := by
            dsimp only [projW]; rw [bForm_add_right, bForm_add_right]
          have hbv : bForm c g v (cb x • v) = 0 := by
            rcases (by decide : ∀ t : ZMod 2, t = 0 ∨ t = 1) (cb x) with hcb | hcb <;>
              simp [hcb, bForm_self]
          have hbu : bForm c g v (ca x • u) = ca x := by
            rcases (by decide : ∀ t : ZMod 2, t = 0 ∨ t = 1) (ca x) with hca | hca <;>
              simp [hca, bForm_self, bForm_symm c g v u, (bForm_eq_one_iff c g u v).mpr huv_neg]
          have hbx : bForm c g v x = ca x := bForm_symm c g v x
          have htot : bForm c g v (projW x) = 0 := by
            rw [h1, hbu, hbv, hbx]; simp [CharTwo.add_self_eq_zero]
          exact (bForm_eq_zero_iff c g v (projW x)).mp htot
      have hca_add : ∀ x y, ca (x + y) = ca x + ca y := fun x y => bForm_add_left c g x y v
      have hcb_add : ∀ x y, cb (x + y) = cb x + cb y := fun x y => bForm_add_right c g u x y
      have hprojW_add : ∀ x y, projW (x + y) = projW x + projW y := by
        intro x y
        dsimp only [projW]
        rw [hca_add, hcb_add, add_smul, add_smul]
        abel
      have hprojW_zero : projW 0 = 0 := by simp [projW, ca, cb, bForm, B]
      -- Define U_V(x) := (pauliX^{ca x} * pauliZ^{cb x}) ⊗ₖ UW(projW x) on Bool × ιW!
      let pxz : ZMod 2 → ZMod 2 → Matrix Bool Bool ℂ := fun a b =>
        (if a = 0 then 1 else pauliX) * (if b = 0 then 1 else pauliZ)
      let μxz : ZMod 2 → ZMod 2 → ZMod 2 → ZMod 2 → ℂ := fun a₁ b₁ a₂ b₂ =>
        if b₁ = 1 ∧ a₂ = 1 then -1 else 1
      have hpxz_mul : ∀ a₁ b₁ a₂ b₂, pxz a₁ b₁ * pxz a₂ b₂ = μxz a₁ b₁ a₂ b₂ • pxz (a₁ + a₂) (b₁ + b₂) := by
        intro a₁ b₁ a₂ b₂
        rcases (by decide : ∀ t : ZMod 2, t = 0 ∨ t = 1) a₁ with rfl | rfl <;>
          rcases (by decide : ∀ t : ZMod 2, t = 0 ∨ t = 1) b₁ with rfl | rfl <;>
          rcases (by decide : ∀ t : ZMod 2, t = 0 ∨ t = 1) a₂ with rfl | rfl <;>
          rcases (by decide : ∀ t : ZMod 2, t = 0 ∨ t = 1) b₂ with rfl | rfl <;>
          (ext i j; fin_cases i <;> fin_cases j <;> simp [pxz, μxz, pauliX, pauliZ, Matrix.mul_apply, (by decide : (1 : ZMod 2) + 1 = 0)])
      have hpxz_unit : ∀ a b, pxz a b * (pxz a b)ᴴ = 1 := by
        intro a b
        rcases (by decide : ∀ t : ZMod 2, t = 0 ∨ t = 1) a with rfl | rfl <;>
          rcases (by decide : ∀ t : ZMod 2, t = 0 ∨ t = 1) b with rfl | rfl <;>
          simp [pxz, pauliX_unitary, pauliZ_unitary]
        rw [Matrix.mul_assoc, ← Matrix.mul_assoc pauliZ,
          pauliZ_unitary, Matrix.one_mul, pauliX_unitary]
      let μV : ElemAb2 n → ElemAb2 n → ℂ := fun x y =>
        μxz (ca x) (cb x) (ca y) (cb y) * μW (projW x) (projW y)
      let UV : ElemAb2 n → Matrix (Bool × ιW) (Bool × ιW) ℂ := fun x =>
        Matrix.kroneckerMap (· * ·) (pxz (ca x) (cb x)) (UW (projW x))
      refine ⟨Bool × ιW, inferInstance, inferInstance, ⟨(false, Classical.arbitrary ιW)⟩, μV, UV,
        ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
      · -- μV unit_mod
        intro x y
        have h1 : μxz (ca x) (cb x) (ca y) (cb y) * star (μxz (ca x) (cb x) (ca y) (cb y)) = 1 := by
          dsimp only [μxz]; split_ifs <;> norm_num
        calc μV x y * star (μV x y)
            = (μxz (ca x) (cb x) (ca y) (cb y) * star (μxz (ca x) (cb x) (ca y) (cb y))) *
              (μW (projW x) (projW y) * star (μW (projW x) (projW y))) := by
                simp only [μV, star_mul]; ring
          _ = 1 * 1 := by rw [h1, hμWu]
          _ = 1 := one_mul 1
      · -- μV 0 y = 1
        intro y
        simp [μV, ca, cb, bForm, B, μxz, hprojW_zero, hμW0l]
      · -- μV x 0 = 1
        intro x
        simp [μV, ca, cb, bForm, B, μxz, hprojW_zero, hμW0r]
      · -- μV cocycle on V
        intro x hx y hy z hz
        have hcocW := hμWcoc _ (hprojW_mem x hx) _ (hprojW_mem y hy) _ (hprojW_mem z hz)
        have hcoc_xz : μxz (ca y) (cb y) (ca z) (cb z) * μxz (ca x) (cb x) (ca y + ca z) (cb y + cb z) =
            μxz (ca x + ca y) (cb x + cb y) (ca z) (cb z) * μxz (ca x) (cb x) (ca y) (cb y) := by
          have hz2 : ∀ t : ZMod 2, t = 0 ∨ t = 1 := by decide
          rcases hz2 (ca x) with hax | hax <;> rcases hz2 (cb x) with hbx | hbx <;>
            rcases hz2 (ca y) with hay | hay <;> rcases hz2 (cb y) with hby | hby <;>
            rcases hz2 (ca z) with haz | haz <;> rcases hz2 (cb z) with hbz | hbz <;>
            simp [μxz, hax, hbx, hay, hby, haz, hbz]
        simp only [μV, hprojW_add, hca_add, hcb_add]
        calc μxz (ca y) (cb y) (ca z) (cb z) * μW (projW y) (projW z) *
              (μxz (ca x) (cb x) (ca y + ca z) (cb y + cb z) * μW (projW x) (projW y + projW z))
            = (μxz (ca y) (cb y) (ca z) (cb z) * μxz (ca x) (cb x) (ca y + ca z) (cb y + cb z)) *
                (μW (projW y) (projW z) * μW (projW x) (projW y + projW z)) := by ring
          _ = (μxz (ca x + ca y) (cb x + cb y) (ca z) (cb z) * μxz (ca x) (cb x) (ca y) (cb y)) *
                (μW (projW x + projW y) (projW z) * μW (projW x) (projW y)) := by rw [hcoc_xz, hcocW]
          _ = μxz (ca x + ca y) (cb x + cb y) (ca z) (cb z) * μW (projW x + projW y) (projW z) *
                (μxz (ca x) (cb x) (ca y) (cb y) * μW (projW x) (projW y)) := by ring
      · -- μV x y * (μV y x)⁻¹ = B c g x y on V
        intro x hx y hy
        have hBW := hμWB _ (hprojW_mem x hx) _ (hprojW_mem y hy)
        -- Express B c g x y in terms of ca, cb, and B c g (projW x) (projW y)!
        have hx_decomp : x = ca x • u + cb x • v + projW x := by
          dsimp only [projW]; abel_nf; simp [two_smul, elemAb2_add_self]
        have hy_decomp : y = ca y • u + cb y • v + projW y := by
          dsimp only [projW]; abel_nf; simp [two_smul, elemAb2_add_self]
        have hW_orth_l : ∀ w ∈ W, B c g u w = 1 ∧ B c g v w = 1 := fun w hw => hw.2
        have hB_decomp : B c g x y = (if cb x = 1 ∧ ca y = 1 then -1 else 1) *
            (if ca x = 1 ∧ cb y = 1 then -1 else 1) * B c g (projW x) (projW y) := by
          have hz2 : ∀ t : ZMod 2, t = 0 ∨ t = 1 := by decide
          have hsmul_l : ∀ (r : ZMod 2) (a b : ElemAb2 n),
              B c g (r • a) b = if r = 1 then B c g a b else 1 := by
            intro r a b
            rcases hz2 r with rfl | rfl <;> simp [B, (by decide : (0 : ZMod 2) ≠ 1)]
          have hsmul_r : ∀ (r : ZMod 2) (a b : ElemAb2 n),
              B c g a (r • b) = if r = 1 then B c g a b else 1 := by
            intro r a b
            rcases hz2 r with rfl | rfl <;> simp [B, (by decide : (0 : ZMod 2) ≠ 1)]
          have h_uu : ∀ a b : ZMod 2, B c g (a • u) (b • u) = 1 := fun a b => by
            rw [hsmul_l, hsmul_r, B_alt_self]; split_ifs <;> rfl
          have h_vv : ∀ a b : ZMod 2, B c g (a • v) (b • v) = 1 := fun a b => by
            rw [hsmul_l, hsmul_r, B_alt_self]; split_ifs <;> rfl
          have h_uw : ∀ (a : ZMod 2) (w : ElemAb2 n), w ∈ W → B c g (a • u) w = 1 := fun a w hw => by
            rw [hsmul_l, (hW_orth_l w hw).1]; split_ifs <;> rfl
          have h_vw : ∀ (a : ZMod 2) (w : ElemAb2 n), w ∈ W → B c g (a • v) w = 1 := fun a w hw => by
            rw [hsmul_l, (hW_orth_l w hw).2]; split_ifs <;> rfl
          have h_wu : ∀ (a : ZMod 2) (w : ElemAb2 n), w ∈ W → B c g w (a • u) = 1 := fun a w hw => by
            rw [B_symm, h_uw a w hw]
          have h_wv : ∀ (a : ZMod 2) (w : ElemAb2 n), w ∈ W → B c g w (a • v) = 1 := fun a w hw => by
            rw [B_symm, h_vw a w hw]
          have h_uv : ∀ a b : ZMod 2, B c g (a • u) (b • v) = if a = 1 ∧ b = 1 then -1 else 1 := by
            intro a b; rw [hsmul_l, hsmul_r]
            rcases hz2 a with rfl | rfl <;> rcases hz2 b with rfl | rfl <;>
              simp [huv_neg, (by decide : (0 : ZMod 2) ≠ 1)]
          have h_vu : ∀ a b : ZMod 2, B c g (a • v) (b • u) = if a = 1 ∧ b = 1 then -1 else 1 :=
            fun a b => by rw [B_symm, h_uv]; by_cases ha : a = 1 <;> by_cases hb : b = 1 <;> simp [ha, hb]
          conv_lhs => rw [hx_decomp, hy_decomp]
          simp only [B_bimult_left, B_bimult_right]
          rw [h_uu, h_vv, h_uw _ _ (hprojW_mem y hy), h_vw _ _ (hprojW_mem y hy),
            h_wu _ _ (hprojW_mem x hx), h_wv _ _ (hprojW_mem x hx), h_uv, h_vu]
          ring
        rw [hB_decomp, ← hBW]
        have hxz_ratio : μxz (ca x) (cb x) (ca y) (cb y) * (μxz (ca y) (cb y) (ca x) (cb x))⁻¹ =
            (if cb x = 1 ∧ ca y = 1 then -1 else 1) * (if ca x = 1 ∧ cb y = 1 then -1 else 1) := by
          have hz2 : ∀ t : ZMod 2, t = 0 ∨ t = 1 := by decide
          rcases hz2 (ca x) with hax | hax <;> rcases hz2 (cb x) with hbx | hbx <;>
            rcases hz2 (ca y) with hay | hay <;> rcases hz2 (cb y) with hby | hby <;>
            simp [μxz, hax, hbx, hay, hby] <;> norm_num
        calc μV x y * (μV y x)⁻¹
            = (μxz (ca x) (cb x) (ca y) (cb y) * (μxz (ca y) (cb y) (ca x) (cb x))⁻¹) *
                (μW (projW x) (projW y) * (μW (projW y) (projW x))⁻¹) := by
              simp only [μV, mul_inv]; ring
          _ = (if cb x = 1 ∧ ca y = 1 then -1 else 1) * (if ca x = 1 ∧ cb y = 1 then -1 else 1) *
                (μW (projW x) (projW y) * (μW (projW y) (projW x))⁻¹) := by
              rw [hxz_ratio]
      · -- UV unitary
        intro x
        dsimp only [UV]
        rw [kron_conjTranspose, ← kron_mul_mul, hpxz_unit, hUWu, kron_one_one]
      · -- UV 0 = 1
        simp [UV, pxz, ca, cb, bForm, B, hprojW_zero, hUW0, kron_one_one]
      · -- UV mul_law on V
        intro x hx y hy
        dsimp only [UV, μV]
        rw [← kron_mul_mul, hpxz_mul, hUWmul _ (hprojW_mem x hx) _ (hprojW_mem y hy)]
        ext ⟨i₁, i₂⟩ ⟨j₁, j₂⟩
        simp [Matrix.kroneckerMap_apply, hca_add, hcb_add, hprojW_add]
        ring
      · -- UV irreducible on V
        intro M hM
        have hcu : ca u = 1 := (bForm_eq_one_iff c g u v).mpr huv_neg
        have hcb_u : cb u = 0 := bForm_self c g u
        have hpWu : projW u = 0 := by simp [projW, hcu, hcb_u, elemAb2_add_self]
        have hcv : ca v = 0 := bForm_self c g v
        have hcb_v : cb v = 1 := (bForm_eq_one_iff c g u v).mpr huv_neg
        have hpWv : projW v = 0 := by simp [projW, hcv, hcb_v, elemAb2_add_self]
        have hu_mat : UV u = Matrix.kroneckerMap (· * ·) pauliX (1 : Matrix ιW ιW ℂ) := by
          simp [UV, pxz, hcu, hcb_u, hpWu, hUW0]
        have hv_mat : UV v = Matrix.kroneckerMap (· * ·) pauliZ (1 : Matrix ιW ιW ℂ) := by
          simp [UV, pxz, hcv, hcb_v, hpWv, hUW0]
        have hM_X := hM u hu
        have hM_Z := hM v hv
        rw [hu_mat] at hM_X
        rw [hv_mat] at hM_Z
        have hblock : ∀ i₂ j₂ : ιW, ∃ c₀ : ℂ, ∀ b₁ b₂ : Bool,
            M (b₁, i₂) (b₂, j₂) = if b₁ = b₂ then c₀ else 0 := by
          intro i₂ j₂
          let M2 : Matrix Bool Bool ℂ := Matrix.of fun b₁ b₂ => M (b₁, i₂) (b₂, j₂)
          have hX2 : M2 * pauliX = pauliX * M2 := by
            ext b₁ b₂
            have h := congrArg (fun A : Matrix (Bool × ιW) (Bool × ιW) ℂ => A (b₁, i₂) (b₂, j₂)) hM_X
            simp only [Matrix.mul_apply, Fintype.sum_prod_type, Matrix.kroneckerMap_apply,
              Matrix.one_apply, mul_ite, mul_one, mul_zero, ite_mul, one_mul, zero_mul] at h
            simpa [M2, Matrix.mul_apply] using h
          have hZ2 : M2 * pauliZ = pauliZ * M2 := by
            ext b₁ b₂
            have h := congrArg (fun A : Matrix (Bool × ιW) (Bool × ιW) ℂ => A (b₁, i₂) (b₂, j₂)) hM_Z
            simp only [Matrix.mul_apply, Fintype.sum_prod_type, Matrix.kroneckerMap_apply,
              Matrix.one_apply, mul_ite, mul_one, mul_zero, ite_mul, one_mul, zero_mul] at h
            simpa [M2, Matrix.mul_apply] using h
          rcases pauli_irred M2 hX2 hZ2 with ⟨c₀, hc₀⟩
          refine ⟨c₀, fun b₁ b₂ => ?_⟩
          have := congrArg (fun A : Matrix Bool Bool ℂ => A b₁ b₂) hc₀
          simpa [M2, Matrix.one_apply] using this
        let M' : Matrix ιW ιW ℂ := Matrix.of fun i₂ j₂ => M (false, i₂) (false, j₂)
        have hM'_comm : ∀ w ∈ W, M' * UW w = UW w * M' := by
          intro w hw
          have hcw : ca w = 0 := (bForm_eq_zero_iff c g w v).mpr (by rw [B_symm]; exact hw.2.2)
          have hcb_w : cb w = 0 := (bForm_eq_zero_iff c g u w).mpr hw.2.1
          have hpWw : projW w = w := by simp [projW, hcw, hcb_w]
          have hw_mat : UV w = Matrix.kroneckerMap (· * ·) (1 : Matrix Bool Bool ℂ) (UW w) := by
            simp [UV, pxz, hcw, hcb_w, hpWw]
          have hMw := hM w (hW_le hw)
          rw [hw_mat] at hMw
          ext i₂ j₂
          have h := congrArg (fun A : Matrix (Bool × ιW) (Bool × ιW) ℂ => A (false, i₂) (false, j₂)) hMw
          simp only [Matrix.mul_apply, Fintype.sum_prod_type, Matrix.kroneckerMap_apply,
            Matrix.one_apply, Bool.false_eq_true, ↓reduceIte, one_mul, zero_mul,
            Fintype.sum_bool] at h
          simpa [M', Matrix.mul_apply] using h
        rcases hUW_irr M' hM'_comm with ⟨lam, hlam⟩
        refine ⟨lam, ?_⟩
        ext ⟨b₁, i₂⟩ ⟨b₂, j₂⟩
        rcases hblock i₂ j₂ with ⟨c₀, hc₀⟩
        have hc0_eq : c₀ = M' i₂ j₂ := by simpa [M'] using (hc₀ false false).symm
        have hM'ij := congrArg (fun A : Matrix ιW ιW ℂ => A i₂ j₂) hlam
        simp only [Matrix.smul_apply, smul_eq_mul, Matrix.one_apply] at hM'ij
        rw [hc₀ b₁ b₂, hc0_eq, hM'ij]
        by_cases hb : b₁ = b₂ <;> by_cases hi : i₂ = j₂ <;> simp [hb, hi, Matrix.one_apply]

/-- **Constructive existence of irreducible projective representations for ALL `n`, `ω`, `g`.** -/
theorem exists_irred_projRep {n : ℕ} (c : NormalizedCocycle3 n) (g : ElemAb2 n) :
    ∃ (ι : Type) (_ : Fintype ι) (_ : DecidableEq ι) (_ : Nonempty ι)
      (ρ : ProjRep c g ι), IsIrreducible c ρ := by
  rcases exists_irred_on_subspace c g (Module.finrank (ZMod 2) (⊤ : Submodule (ZMod 2) (ElemAb2 n)))
      ⊤ rfl with
    ⟨ι, _, _, _, μ, U, hμu, hμ0l, hμ0r, hμcoc, hμB, hUu, hU0, hUmul, hUirr⟩
  let ν : ElemAb2 n → ElemAb2 n → ℂ := fun x y => alpha c g x y * (μ x y)⁻¹
  have hμ_ne : ∀ x y, μ x y ≠ 0 := fun x y h => by
    have := hμu x y; rw [h, zero_mul] at this; exact zero_ne_one this
  have hνu : ∀ x y, ν x y * star (ν x y) = 1 := by
    intro x y
    have hμs : star (μ x y) = (μ x y)⁻¹ := (inv_eq_of_mul_eq_one_right (hμu x y)).symm
    simp only [ν, star_mul, star_inv₀, alpha_star_eq_inv, hμs]
    field_simp [alpha_ne_zero c g, hμ_ne]
  have hν_symm : ∀ x y, ν x y = ν y x := by
    intro x y
    have hB := hμB x Submodule.mem_top y Submodule.mem_top
    unfold B at hB
    simp only [ν]
    field_simp [alpha_ne_zero c g, hμ_ne] at hB ⊢
    linear_combination -hB
  have hν_coc : ∀ x y z, ν y z * ν x (y + z) = ν (x + y) z * ν x y := by
    intro x y z
    have hc1 := alpha_cocycle c g x y z
    have hc2 := hμcoc x Submodule.mem_top y Submodule.mem_top z Submodule.mem_top
    simp only [ν]
    field_simp [alpha_ne_zero c g, hμ_ne]
    linear_combination hc1 * (μ (x + y) z * μ x y) - hc2 * (alpha c g (x + y) z * alpha c g x y)
  rcases exists_symm_coboundary n ν hνu hν_symm hν_coc
      (fun y => by simp [ν, hμ0l]) (fun x => by simp [ν, hμ0r]) with
    ⟨f, hfu, hf0, hfeq⟩
  have hf_ne : ∀ x, f x ≠ 0 := fun x h => by
    have := hfu x; rw [h, zero_mul] at this; exact zero_ne_one this
  let ρ : ProjRep c g ι :=
    { U := fun x => f x • U x
      unitary := fun x => by
        rw [Matrix.conjTranspose_smul, smul_mul_smul_comm, hfu x, one_smul, hUu x]
      one_law := by simp [hf0, hU0]
      mul_law := fun x y => by
        rw [smul_mul_smul_comm, hUmul x Submodule.mem_top y Submodule.mem_top, smul_smul, smul_smul]
        congr 1
        have hxy := hfeq x y
        dsimp only [ν] at hxy
        have hxy' : alpha c g x y = (f x * f y * (f (x + y))⁻¹) * μ x y := by
          rw [← hxy]
          field_simp [hμ_ne]
        rw [hxy']
        field_simp [hf_ne] }
  refine ⟨ι, inferInstance, inferInstance, inferInstance, ρ, ?_⟩
  intro M hM
  refine hUirr M fun x _ => ?_
  have hx := hM x
  simp only [ρ, Matrix.mul_smul, Matrix.smul_mul] at hx
  exact smul_right_injective (Matrix ι ι ℂ) (hf_ne x) hx

end Existence

end

end ObeliskV6.Analysis.Games.OperationalTransgression
