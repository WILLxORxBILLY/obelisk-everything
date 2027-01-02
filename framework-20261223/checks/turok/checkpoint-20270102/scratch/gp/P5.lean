import P4
import Mathlib.Analysis.Matrix.Order
open scoped ComplexConjugate ComplexOrder
open Module Matrix
namespace GhostParity
universe u

variable {n : Type u} [Fintype n] [DecidableEq n]

/-- The adjoint for the length `G`. -/
noncomputable def dag (G A : Matrix n n ℂ) : Matrix n n ℂ := G⁻¹ * Aᴴ * G

/-- A ghost parity for `G`: an involution that turns `G` into a positive length. -/
def IsGhostParity (G κ : Matrix n n ℂ) : Prop := κ * κ = 1 ∧ (G * κ).PosDef

/-- Weak ghost symmetry (Bateman–Turok): `A = B + C`, where `B` commutes with ghost parity and
`C` is null and orthogonal to `B`. -/
def WeaklyGhostSymmetric (G κ A : Matrix n n ℂ) : Prop :=
  ∃ B C, A = B + C ∧ κ * B = B * κ ∧ trace (dag G C * C) = 0 ∧ trace (dag G B * C) = 0

/-- The generalised Born rule. -/
noncomputable def Prob (G A : Matrix n n ℂ) : ℝ := (trace (dag G A * A)).re

section basic
variable {G : Matrix n n ℂ}

theorem dag_mul (hu : IsUnit G) (A B : Matrix n n ℂ) : dag G (A * B) = dag G B * dag G A := by
  have h := (Matrix.isUnit_iff_isUnit_det _).1 hu
  simp only [dag, conjTranspose_mul, Matrix.mul_assoc, Matrix.mul_nonsing_inv_cancel_left _ _ h]

theorem dag_dag (hG : G.IsHermitian) (hu : IsUnit G) (A : Matrix n n ℂ) : dag G (dag G A) = A := by
  have h := (Matrix.isUnit_iff_isUnit_det _).1 hu
  simp only [dag, conjTranspose_mul, conjTranspose_conjTranspose, conjTranspose_nonsing_inv, hG.eq,
    Matrix.mul_assoc, Matrix.nonsing_inv_mul _ h, Matrix.mul_one, Matrix.nonsing_inv_mul_cancel_left _ _ h]

theorem dag_add (A B : Matrix n n ℂ) : dag G (A + B) = dag G A + dag G B := by
  simp only [dag, conjTranspose_add, Matrix.mul_add, Matrix.add_mul]

theorem dag_smul (c : ℂ) (A : Matrix n n ℂ) : dag G (c • A) = conj c • dag G A := by
  simp only [dag, conjTranspose_smul, Matrix.mul_smul, Matrix.smul_mul]; rfl

theorem trace_dag (hG : G.IsHermitian) (hu : IsUnit G) (A : Matrix n n ℂ) :
    trace (dag G A) = conj (trace A) := by
  have h := (Matrix.isUnit_iff_isUnit_det _).1 hu
  rw [dag, Matrix.mul_assoc, trace_mul_comm, Matrix.mul_assoc, Matrix.mul_nonsing_inv _ h, Matrix.mul_one,
    trace_conjTranspose]; rfl

/-- **Enough.** Weak ghost symmetry gives a probability that is not negative. -/
theorem prob_nonneg (hG : G.IsHermitian) (hu : IsUnit G) {κ A : Matrix n n ℂ} (hκ : IsGhostParity G κ)
    (h : WeaklyGhostSymmetric G κ A) : 0 ≤ Prob G A := by
  obtain ⟨B, C, rfl, hB, h1, h2⟩ := h
  obtain ⟨k2, hp⟩ := hκ
  have hdet := (Matrix.isUnit_iff_isUnit_det _).1 hu
  have h3 : trace (dag G C * B) = 0 := by
    have := trace_dag hG hu (dag G B * C)
    rwa [dag_mul hu, dag_dag hG hu, h2, map_zero] at this
  have e : trace (dag G (B + C) * (B + C)) = trace (dag G B * B) := by
    rw [dag_add, Matrix.add_mul, Matrix.mul_add, Matrix.mul_add, trace_add, trace_add, trace_add, h1, h2, h3]
    simp
  -- for the positive length H = Gκ the rule is an ordinary squared length
  set H := G * κ
  have Hu : IsUnit H := hp.isUnit
  have hHdet := (Matrix.isUnit_iff_isUnit_det _).1 Hu
  have hGH : G = H * κ := by rw [Matrix.mul_assoc, k2, Matrix.mul_one]
  have hinv : G⁻¹ = κ * H⁻¹ := by
    apply Matrix.inv_eq_left_inv
    rw [hGH, Matrix.mul_assoc, Matrix.nonsing_inv_mul_cancel_left _ _ hHdet, k2]
  have e2 : trace (dag G B * B) = trace (H⁻¹ * (Bᴴ * H * B)) := by
    rw [dag, hinv, hGH]
    calc trace (κ * H⁻¹ * Bᴴ * (H * κ) * B) = trace (κ * (H⁻¹ * Bᴴ * H * (κ * B))) := by
          simp only [Matrix.mul_assoc]
      _ = trace (H⁻¹ * Bᴴ * H * (κ * B) * κ) := trace_mul_comm _ _
      _ = trace (H⁻¹ * (Bᴴ * H * B)) := by
          rw [hB]; simp only [Matrix.mul_assoc, k2, Matrix.mul_one]
  have p1 : (H⁻¹).PosSemidef := hp.inv.posSemidef
  have p2 : (Bᴴ * H * B).PosSemidef := hp.posSemidef.conjTranspose_mul_mul_same B
  rw [Prob, e, e2]
  obtain ⟨R, hR⟩ : ∃ R : Matrix n n ℂ, H⁻¹ = Rᴴ * R := by
    open scoped MatrixOrder in
    exact CStarAlgebra.nonneg_iff_eq_star_mul_self.1 p1.nonneg
  have : trace (H⁻¹ * (Bᴴ * H * B)) = trace (R * (Bᴴ * H * B) * Rᴴ) := by
    rw [hR, Matrix.mul_assoc, trace_mul_comm]
  rw [this]
  exact (Complex.le_def.1 (p2.mul_mul_conjTranspose_same R).trace_nonneg).1
end basic

section transfer
variable {G : Matrix n n ℂ}

/-- The length `x† G y`. -/
noncomputable def gform (G : Matrix n n ℂ) : Form (n → ℂ) :=
  LinearMap.mk₂'ₛₗ (starRingEnd ℂ) (RingHom.id ℂ) (fun x y => star x ⬝ᵥ (G *ᵥ y))
    (by intro a b c; simp [add_dotProduct]) (by intro c a b; simp [star_smul, smul_dotProduct])
    (by intro a b c; simp [mulVec_add, dotProduct_add]) (by intro c a b; simp [mulVec_smul, dotProduct_smul])

omit [DecidableEq n] in
theorem gform_apply (x y : n → ℂ) : gform G x y = star x ⬝ᵥ (G *ᵥ y) := rfl

theorem gform_left (A : Matrix n n ℂ) (x y : n → ℂ) :
    gform G (A *ᵥ x) y = star x ⬝ᵥ ((Aᴴ * G) *ᵥ y) := by
  rw [gform_apply, star_mulVec, ← dotProduct_mulVec, mulVec_mulVec]

theorem gform_right (A : Matrix n n ℂ) (x y : n → ℂ) :
    gform G x (A *ᵥ y) = star x ⬝ᵥ ((G * A) *ᵥ y) := by
  rw [gform_apply, mulVec_mulVec]

theorem ext_form {P Q : Matrix n n ℂ} (h : ∀ x y : n → ℂ, star x ⬝ᵥ (P *ᵥ y) = star x ⬝ᵥ (Q *ᵥ y)) :
    P = Q := by
  ext i j
  have := h (Pi.single i 1) (Pi.single j 1)
  simpa [← Pi.single_star] using this

theorem gform_herm (hG : G.IsHermitian) : Herm (gform G) := by
  intro x y
  rw [gform_apply, gform_apply]
  change star (star x ⬝ᵥ (G *ᵥ y)) = _
  rw [star_dotProduct, star_star, star_mulVec, hG.eq, ← dotProduct_mulVec]

theorem gform_nondeg (hu : IsUnit G) : Nondeg (gform G) := by
  intro x hx
  have h := (Matrix.isUnit_iff_isUnit_det _).1 hu
  have := hx (G⁻¹ *ᵥ x)
  rw [gform_apply, mulVec_mulVec, Matrix.mul_nonsing_inv _ h, one_mulVec] at this
  exact dotProduct_star_self_eq_zero.1 this
end transfer

/-- **Necessary.** Take any family `S` of processes closed under sums, products and the adjoint of `G`.
If no process of the family has negative probability, then one ghost parity makes every process
weakly ghost symmetric. -/
theorem ghost_parity_necessary {G : Matrix n n ℂ} (hG : G.IsHermitian) (hu : IsUnit G)
    (S : Subalgebra ℂ (Matrix n n ℂ)) (closed : ∀ A ∈ S, dag G A ∈ S)
    (hpos : ∀ A ∈ S, 0 ≤ Prob G A) :
    ∃ κ, IsGhostParity G κ ∧ ∀ A ∈ S, WeaklyGhostSymmetric G κ A := by
  classical
  have hdet := (Matrix.isUnit_iff_isUnit_det _).1 hu
  let _ : StarRing S :=
    { star := fun A => ⟨dag G A.1, closed _ A.2⟩
      star_involutive := fun A => Subtype.ext (dag_dag hG hu A.1)
      star_mul := fun A B => Subtype.ext (dag_mul hu A.1 B.1)
      star_add := fun A B => Subtype.ext (dag_add A.1 B.1) }
  have sv : ∀ A : S, ((star A : S) : Matrix n n ℂ) = dag G A.1 := fun _ => rfl
  have _ : StarModule ℂ S := ⟨fun c A => Subtype.ext (dag_smul c A.1)⟩
  let τ : S →ₗ[ℂ] ℂ := (Matrix.traceLinearMap n ℂ ℂ) ∘ₗ S.val.toLinearMap
  have hτ : PosTrace τ :=
    { star_eq := fun A => trace_dag hG hu A.1
      pos := fun A => hpos A.1 A.2
      idem := by
        intro e he h0
        apply Subtype.ext
        have h1 : e.1 * e.1 = e.1 := congrArg Subtype.val he
        have he' : IsIdempotentElem (Matrix.toLin' e.1) := by
          rw [IsIdempotentElem, Module.End.mul_eq_comp, ← Matrix.toLin'_mul, h1]
        have h2 : LinearMap.trace ℂ (n → ℂ) (Matrix.toLin' e.1) = 0 := by
          rw [Matrix.trace_toLin'_eq]; exact h0
        have h3 := (LinearMap.IsIdempotentElem.trace_eq_zero_iff he').1 h2
        exact Matrix.toLin'.injective (by rw [h3]; exact (map_zero Matrix.toLin').symm) }
  let π : S →ₗ[ℂ] End ℂ (n → ℂ) := Matrix.toLin'.toLinearMap ∘ₗ S.val.toLinearMap
  have πv : ∀ (A : S) x, π A x = A.1 *ᵥ x := fun _ _ => rfl
  have πt : ∀ A : S, LinearMap.toMatrix' (π A) = A.1 := fun A => LinearMap.toMatrix'_toLin' A.1
  obtain ⟨k, β, k2, ksa, kpos, kcomm, badj, t1, t2⟩ := exists_good hτ _ π
    (by change Matrix.toLin' (1 : Matrix n n ℂ) = 1; exact Matrix.toLin'_one)
    (by intro A B; change Matrix.toLin' (A.1 * B.1) = _; exact Matrix.toLin'_mul _ _)
    (gform G) (gform_herm hG) (gform_nondeg hu)
    (by
      intro A x y
      rw [πv, πv, sv, gform_left, gform_right, dag, conjTranspose_mul, conjTranspose_mul,
        conjTranspose_conjTranspose, conjTranspose_nonsing_inv, hG.eq, Matrix.mul_assoc, Matrix.mul_assoc,
        Matrix.nonsing_inv_mul _ hdet, Matrix.mul_one]) rfl
  set κ := LinearMap.toMatrix' k with hκ
  let b : S → Matrix n n ℂ := fun A => LinearMap.toMatrix' (β A)
  have kv : ∀ x, k x = κ *ᵥ x := fun x => (LinearMap.toMatrix'_mulVec k x).symm
  have bv : ∀ A x, β A x = b A *ᵥ x := fun A x => (LinearMap.toMatrix'_mulVec (β A) x).symm
  have κ2 : κ * κ = 1 := by rw [hκ, ← LinearMap.toMatrix'_mul, k2, LinearMap.toMatrix'_one]
  have κG : κᴴ * G = G * κ := ext_form fun x y => by
    rw [← gform_left, ← gform_right, ← kv, ← kv, ksa]
  have κb : ∀ A, κ * b A = b A * κ := fun A => by
    rw [hκ, ← LinearMap.toMatrix'_mul, kcomm, LinearMap.toMatrix'_mul]
  have bdag : ∀ A : S, dag G (b A) = b (star A) := by
    intro A
    have e1 : (b (star A))ᴴ * G = G * b A := ext_form fun x y => by
      rw [← gform_left, ← gform_right, ← bv, ← bv, badj]
    have e2 := congrArg conjTranspose e1
    rw [conjTranspose_mul, conjTranspose_mul, conjTranspose_conjTranspose, hG.eq] at e2
    rw [dag, Matrix.mul_assoc, ← e2, Matrix.nonsing_inv_mul_cancel_left _ _ hdet]
  have T : ∀ f : End ℂ (n → ℂ), LinearMap.trace ℂ (n → ℂ) f = trace (LinearMap.toMatrix' f) := by
    intro f; rw [← Matrix.trace_toLin'_eq, Matrix.toLin'_toMatrix']
  have t1' : ∀ A B : S, trace (b A * B.1) = trace (A.1 * B.1) := by
    intro A B
    have := t1 A B
    rwa [T, T, LinearMap.toMatrix'_mul, LinearMap.toMatrix'_mul, πt, πt] at this
  have t2' : ∀ A B : S, trace (b A * b B) = trace (A.1 * B.1) := by
    intro A B
    have := t2 A B
    rwa [T, T, LinearMap.toMatrix'_mul, LinearMap.toMatrix'_mul, πt, πt] at this
  refine ⟨κ, ⟨κ2, ?_⟩, ?_⟩
  · refine Matrix.PosDef.of_dotProduct_mulVec_pos ?_ ?_
    · rw [IsHermitian, conjTranspose_mul, hG.eq, κG]
    · intro x hx
      have e1 : star x ⬝ᵥ ((G * κ) *ᵥ x) = gform G (k x) x := by rw [ksa, kv, gform_right]
      rw [e1, Complex.lt_def]
      refine ⟨kpos x hx, ?_⟩
      have := gform_herm hG (k x) x
      rw [← ksa] at this
      have := congrArg Complex.im this
      simp only [Complex.conj_im] at this
      simp only [Complex.zero_im]; linarith
  · intro A hA
    let a : S := ⟨A, hA⟩
    refine ⟨b a, A - b a, by abel, κb a, ?_, ?_⟩
    · have e1 : dag G (A - b a) = (star a : S).1 - b (star a) := by
        rw [sub_eq_add_neg, dag_add, ← neg_one_smul ℂ (b a), dag_smul, bdag, sv, map_neg, map_one, neg_one_smul,
          ← sub_eq_add_neg]
      rw [e1, Matrix.sub_mul, Matrix.mul_sub, Matrix.mul_sub, trace_sub, trace_sub, trace_sub, t2',
        trace_mul_comm _ (b a), t1' a, trace_mul_comm a.1, t1' (star a) a]
      simp [a]
    · rw [bdag, Matrix.mul_sub, trace_sub, t2', t1' (star a) a, sub_self]

/-- **The main theorem.** For any family of processes on a finite space that is closed under sums,
products and the adjoint: no process has negative probability exactly when one ghost parity makes
every process weakly ghost symmetric. -/
theorem no_negative_probability_iff_ghost_parity {G : Matrix n n ℂ} (hG : G.IsHermitian) (hu : IsUnit G)
    (S : Subalgebra ℂ (Matrix n n ℂ)) (closed : ∀ A ∈ S, dag G A ∈ S) :
    (∀ A ∈ S, 0 ≤ Prob G A) ↔ ∃ κ, IsGhostParity G κ ∧ ∀ A ∈ S, WeaklyGhostSymmetric G κ A :=
  ⟨ghost_parity_necessary hG hu S closed, fun ⟨_, hκ, h⟩ A hA => prob_nonneg hG hu hκ (h A hA)⟩
end GhostParity
#print axioms GhostParity.no_negative_probability_iff_ghost_parity
