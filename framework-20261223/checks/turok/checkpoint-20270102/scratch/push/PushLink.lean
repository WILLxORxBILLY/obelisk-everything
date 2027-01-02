import GhostParity
/-! # A complex pair forces a negative probability

`H` is any process that is its own adjoint for the length `G` (an energy operator). If `H` has one
energy that is not a real number, then some process built from `H` alone (a polynomial in `H`) has
negative probability. So by the main theorem no ghost parity can serve such a system. -/
open Module Matrix
open scoped ComplexConjugate
namespace GhostParity
variable {n : Type*} [Fintype n] [DecidableEq n]

theorem complex_energy_forces_negative_probability {G : Matrix n n ℂ} (hG : G.IsHermitian) (hu : IsUnit G)
    {H : Matrix n n ℂ} (hH : dag G H = H) {z : ℂ} {v : n → ℂ} (hv : v ≠ 0) (hev : H *ᵥ v = z • v)
    (hz : z.im ≠ 0) : ∃ A ∈ Algebra.adjoin ℂ {H}, Prob G A < 0 := by
  classical
  by_contra hcon
  push Not at hcon
  set S := Algebra.adjoin ℂ {H} with hS
  have d1 : dag G 1 = 1 := by
    have h := (Matrix.isUnit_iff_isUnit_det _).1 hu
    simp [dag, Matrix.nonsing_inv_mul _ h]
  have closed : ∀ A ∈ S, dag G A ∈ S := by
    intro A hA
    induction hA using Algebra.adjoin_induction with
    | mem x hx => rw [Set.mem_singleton_iff.1 hx, hH]; exact Algebra.subset_adjoin rfl
    | algebraMap r => rw [Algebra.algebraMap_eq_smul_one, dag_smul, d1]; exact S.smul_mem S.one_mem _
    | add x y _ _ hx hy => rw [dag_add]; exact S.add_mem hx hy
    | mul x y _ _ hx hy => rw [dag_mul hu]; exact S.mul_mem hy hx
  -- every process built from H keeps the line through v
  have line : ∀ A ∈ S, ∃ c : ℂ, A *ᵥ v = c • v := by
    intro A hA
    induction hA using Algebra.adjoin_induction with
    | mem x hx => rw [Set.mem_singleton_iff.1 hx]; exact ⟨z, hev⟩
    | algebraMap r => exact ⟨r, by rw [Algebra.algebraMap_eq_smul_one, smul_mulVec, one_mulVec]⟩
    | add x y _ _ hx hy =>
      obtain ⟨a, ha⟩ := hx; obtain ⟨b, hb⟩ := hy
      exact ⟨a + b, by rw [add_mulVec, ha, hb, add_smul]⟩
    | mul x y _ _ hx hy =>
      obtain ⟨a, ha⟩ := hx; obtain ⟨b, hb⟩ := hy
      exact ⟨b * a, by rw [← mulVec_mulVec, hb, mulVec_smul, ha, smul_smul]⟩
  let _ : StarRing S :=
    { star := fun A => ⟨dag G A.1, closed _ A.2⟩
      star_involutive := fun A => Subtype.ext (dag_dag hG hu A.1)
      star_mul := fun A B => Subtype.ext (dag_mul hu A.1 B.1)
      star_add := fun A B => Subtype.ext (dag_add A.1 B.1) }
  have _ : StarModule ℂ S := ⟨fun c A => Subtype.ext (dag_smul c A.1)⟩
  let τ : S →ₗ[ℂ] ℂ := (Matrix.traceLinearMap n ℂ ℂ) ∘ₗ S.val.toLinearMap
  have hτ : PosTrace τ :=
    { star_eq := fun A => trace_dag hu A.1
      pos := fun A => hcon A.1 A.2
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
  have hmin : Minimal π (ℂ ∙ v) :=
    { ne := by simpa using hv
      inv := by
        intro a w hw
        obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 hw
        obtain ⟨d, hd⟩ := line a.1 a.2
        rw [πv, mulVec_smul, hd]
        exact Submodule.smul_mem _ _ (Submodule.smul_mem _ _ (Submodule.mem_span_singleton_self v))
      min := by
        intro U hU _ hne
        obtain ⟨u, hu', hu0⟩ := (Submodule.ne_bot_iff U).1 hne
        obtain ⟨c, rfl⟩ := Submodule.mem_span_singleton.1 (hU hu')
        have hc : c ≠ 0 := by rintro rfl; simp at hu0
        refine le_antisymm hU ((Submodule.span_singleton_le_iff_mem _ _).2 ?_)
        have := U.smul_mem c⁻¹ hu'
        rwa [smul_smul, inv_mul_cancel₀ hc, one_smul] at this }
  obtain ⟨h, _, hpos, hadj⟩ := exists_pos_form hτ π
    (by change Matrix.toLin' (1 : Matrix n n ℂ) = 1; exact Matrix.toLin'_one)
    (by intro A B; change Matrix.toLin' (A.1 * B.1) = _; exact Matrix.toLin'_mul _ _) hmin
  let vv : (ℂ ∙ v) := ⟨v, Submodule.mem_span_singleton_self v⟩
  let HS : S := ⟨H, Algebra.subset_adjoin rfl⟩
  have sH : star HS = HS := Subtype.ext hH
  have e1 : ∀ p, (⟨π HS vv, p⟩ : (ℂ ∙ v)) = z • vv := fun p => Subtype.ext hev
  have key := hadj HS vv vv
  simp only [sH, e1] at key
  rw [map_smulₛₗ, LinearMap.smul_apply, map_smul, smul_eq_mul, smul_eq_mul] at key
  have hne : h vv vv ≠ 0 := by
    intro h0
    have := hpos vv (fun h => hv (congrArg Subtype.val h))
    rw [h0] at this; simp at this
  have hzz : conj z = z := mul_right_cancel₀ hne key
  exact hz (Complex.conj_eq_iff_im.1 hzz)

/-- So no ghost parity serves a system with a complex energy. -/
theorem complex_energy_has_no_ghost_parity {G : Matrix n n ℂ} (hG : G.IsHermitian) (hu : IsUnit G)
    {H : Matrix n n ℂ} (hH : dag G H = H) {z : ℂ} {v : n → ℂ} (hv : v ≠ 0) (hev : H *ᵥ v = z • v)
    (hz : z.im ≠ 0) :
    ¬ ∃ κ, IsGhostParity G κ ∧ ∀ A ∈ Algebra.adjoin ℂ {H}, WeaklyGhostSymmetric G κ A := by
  rintro ⟨κ, hκ, hw⟩
  obtain ⟨A, hA, hn⟩ := complex_energy_forces_negative_probability hG hu hH hv hev hz
  exact absurd (prob_nonneg hG hu hκ (hw A hA)) (not_le.2 hn)

/-! ## One ghost level coupled to one normal level of the same mass: any coupling at all is enough -/

/-- A ghost level (length −1) and a normal level (length +1), both at energy `m`, with coupling `g`. -/
def meet (m g : ℝ) : Matrix (Fin 2) (Fin 2) ℂ := !![(m : ℂ), -g; g, m]

theorem meet_self_adjoint (m g : ℝ) : dag cell (meet m g) = meet m g := by
  have h : (meet m g)ᴴ = !![(m : ℂ), g; -g, m] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [meet, conjTranspose_apply]
  rw [dag, cell_inv, h, cell, meet, Matrix.mul_fin_two, Matrix.mul_fin_two]
  simp

theorem meet_energy (m g : ℝ) : meet m g *ᵥ ![1, -Complex.I] = ((m : ℂ) + g * Complex.I) • ![1, -Complex.I] := by
  ext i; fin_cases i
  · simp [meet, mulVec, dotProduct, Fin.sum_univ_two]
  · simp [meet, mulVec, dotProduct, Fin.sum_univ_two]
    linear_combination (g : ℂ) * Complex.I_mul_I

/-- **No coupling is too small.** For every `g ≠ 0` some process has negative probability. -/
theorem any_coupling_is_enough (m g : ℝ) (hg : g ≠ 0) :
    ∃ A ∈ Algebra.adjoin ℂ {meet m g}, Prob cell A < 0 :=
  complex_energy_forces_negative_probability cell_herm cell_unit (meet_self_adjoint m g)
    (fun h => by simpa using congrFun h 0) (meet_energy m g) (by simpa using hg)
end GhostParity
#print axioms GhostParity.complex_energy_forces_negative_probability
#print axioms GhostParity.complex_energy_has_no_ghost_parity
#print axioms GhostParity.any_coupling_is_enough
