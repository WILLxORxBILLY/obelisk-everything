import Resolved
/-! # What no process can see, and what the vacuum records -/
open Matrix
open scoped ComplexConjugate ComplexOrder
namespace GhostParity
variable {n : Type*} [Fintype n] [DecidableEq n]

/-- **A null process that something can see gives a negative probability.** -/
theorem seen_null_is_negative {G : Matrix n n ℂ} (hG : G.IsHermitian) (hu : IsUnit G) (S : Subalgebra ℂ (Matrix n n ℂ))
    {X Y : Matrix n n ℂ} (hX : X ∈ S) (hY : Y ∈ S) (h0 : Prob G X = 0) (hs : trace (dag G X * Y) ≠ 0) :
    ∃ A ∈ S, Prob G A < 0 := by
  by_contra hcon
  push Not at hcon
  set c := trace (dag G X * Y) with hc
  have hc' : trace (dag G Y * X) = conj c := by
    have := trace_dag (G := G) hu (dag G X * Y)
    rwa [dag_mul hu, dag_dag hG hu] at this
  have key : ∀ r : ℝ, 0 ≤ Prob G Y - 2 * r * Complex.normSq c := by
    intro r
    have h := hcon (Y + (-(r : ℂ) * c) • X) (S.add_mem hY (S.smul_mem hX _))
    have e : dag G (Y + (-(r : ℂ) * c) • X) * (Y + (-(r : ℂ) * c) • X)
        = dag G Y * Y + (-(r : ℂ) * c) • (dag G Y * X) + (-(r : ℂ) * conj c) • (dag G X * Y)
          + ((r : ℂ) ^ 2 * (c * conj c)) • (dag G X * X) := by
      rw [dag_add, dag_smul, Matrix.add_mul, Matrix.mul_add, Matrix.mul_add]
      simp only [Matrix.smul_mul, Matrix.mul_smul, smul_smul, map_mul, map_neg, Complex.conj_ofReal]
      rw [show (-(r : ℂ) * c) * (-(r : ℂ) * conj c) = (r : ℂ) ^ 2 * (c * conj c) by ring]
      abel
    rw [Prob, e, trace_add, trace_add, trace_add, trace_smul, trace_smul, trace_smul, hc', ← hc, smul_eq_mul, smul_eq_mul,
      smul_eq_mul, Complex.mul_conj] at h
    have h1 : -(r : ℂ) * c * conj c = ((-(r * Complex.normSq c) : ℝ) : ℂ) := by
      rw [mul_assoc, Complex.mul_conj]; push_cast; ring
    have h2 : -(r : ℂ) * conj c * c = ((-(r * Complex.normSq c) : ℝ) : ℂ) := by
      rw [mul_assoc, mul_comm (conj c) c, Complex.mul_conj]; push_cast; ring
    have h3 : ((r : ℂ) ^ 2 * (Complex.normSq c : ℂ)) = ((r ^ 2 * Complex.normSq c : ℝ) : ℂ) := by push_cast; ring
    rw [h1, h2, h3] at h
    simp only [Complex.add_re, Complex.ofReal_re, Complex.re_ofReal_mul] at h
    have h0' : (trace (dag G X * X)).re = 0 := h0
    rw [h0'] at h
    have : Prob G Y = (trace (dag G Y * Y)).re := rfl
    linarith
  have hp : 0 < Complex.normSq c := Complex.normSq_pos.2 hs
  have := key ((Prob G Y + 1) / (2 * Complex.normSq c))
  have e : 2 * ((Prob G Y + 1) / (2 * Complex.normSq c)) * Complex.normSq c = Prob G Y + 1 := by field_simp
  rw [e] at this
  linarith

/-- **Null means unseen.** In a family with no negative probability, a process has probability zero exactly when
no process of the family overlaps with it. So the null part is the radical of the family's own comparison form. -/
theorem null_iff_unseen {G : Matrix n n ℂ} (hG : G.IsHermitian) (hu : IsUnit G) (S : Subalgebra ℂ (Matrix n n ℂ))
    (hpos : ∀ A ∈ S, 0 ≤ Prob G A) {X : Matrix n n ℂ} (hX : X ∈ S) :
    Prob G X = 0 ↔ ∀ Y ∈ S, trace (dag G X * Y) = 0 := by
  constructor
  · intro h0 Y hY
    by_contra hs
    obtain ⟨A, hA, hn⟩ := seen_null_is_negative hG hu S hX hY h0 hs
    exact absurd (hpos A hA) (not_le.2 hn)
  · intro h; rw [Prob, h X hX]; rfl

/-- A null process stays null whatever is done before or after it. -/
theorem null_ideal {G : Matrix n n ℂ} (hG : G.IsHermitian) (hu : IsUnit G) (S : Subalgebra ℂ (Matrix n n ℂ))
    (closed : ∀ A ∈ S, dag G A ∈ S) (hpos : ∀ A ∈ S, 0 ≤ Prob G A) {X : Matrix n n ℂ} (hX : X ∈ S)
    (h0 : Prob G X = 0) {L R : Matrix n n ℂ} (hL : L ∈ S) (hR : R ∈ S) : Prob G (L * X * R) = 0 := by
  have hN := (null_iff_unseen hG hu S hpos hX).1 h0
  have := hN (dag G L * (L * X * R) * dag G R)
    (S.mul_mem (S.mul_mem (closed _ hL) (S.mul_mem (S.mul_mem hL hX) hR)) (closed _ hR))
  rw [Prob, dag_mul hu, dag_mul hu]
  have e : trace (dag G R * (dag G X * dag G L) * (L * X * R)) = trace (dag G X * (dag G L * (L * X * R) * dag G R)) := by
    rw [Matrix.mul_assoc (dag G R), trace_mul_comm (dag G R)]; simp only [Matrix.mul_assoc]
  rw [e, this]; rfl

/-! ## The vacuum -/

/-- If a ghost parity leaves a state unchanged, that state has positive length. -/
theorem fixed_state_is_positive {G κ : Matrix n n ℂ} (hκ : IsGhostParity G κ) {v : n → ℂ} (hv : v ≠ 0)
    (hf : κ *ᵥ v = v) : 0 < (star v ⬝ᵥ (G *ᵥ v)).re := by
  have h := hκ.2.dotProduct_mulVec_pos hv
  rw [← mulVec_mulVec, hf] at h
  exact (Complex.lt_def.1 h).1

/-- **The vacuum decides.** With kinetic strength `k` and vacuum `(φ₀, ψ₀)`, some ghost parity of the two fields
leaves the vacuum unchanged exactly when `k φ₀ ψ₀ > 0`. -/
theorem vacuum_parity_iff {k p q : ℝ} :
    (∃ κ, IsGhostParity (nullG k) κ ∧ κ *ᵥ ![(p : ℂ), (q : ℂ)] = ![(p : ℂ), (q : ℂ)]) ∧ (p ≠ 0 ∨ q ≠ 0) ↔
      0 < k * p * q := by
  constructor
  · rintro ⟨⟨κ, hκ, hf⟩, hne⟩
    have hv : ![(p : ℂ), (q : ℂ)] ≠ 0 := by
      intro h
      have h0 := congrFun h 0; have h1 := congrFun h 1
      simp at h0 h1
      rcases hne with h | h
      · exact h h0
      · exact h h1
    have := fixed_state_is_positive hκ hv hf
    have e : (star ![(p : ℂ), (q : ℂ)] ⬝ᵥ (nullG k *ᵥ ![(p : ℂ), (q : ℂ)])).re = 2 * (k * p * q) := by
      simp [nullG, mulVec, dotProduct, Fin.sum_univ_two]; ring
    rw [e] at this; linarith
  · intro h
    have hp : p ≠ 0 := by rintro rfl; simp at h
    have hq : q ≠ 0 := by rintro rfl; simp at h
    refine ⟨⟨swap (q / p), (swap_is_ghost_parity_iff (div_ne_zero hq hp)).2 ?_, ?_⟩, Or.inl hp⟩
    · have : k * (q / p) = k * p * q * (p⁻¹) ^ 2 := by field_simp
      rw [this]; positivity
    · have hp' : (p : ℂ) ≠ 0 := by exact_mod_cast hp
      have hq' : (q : ℂ) ≠ 0 := by exact_mod_cast hq
      ext i; fin_cases i
      · simp [swap, mulVec, dotProduct, Fin.sum_univ_two]; field_simp
      · simp [swap, mulVec, dotProduct, Fin.sum_univ_two]; field_simp

/-- **Attractive gravity excludes it.** `M² = -(k/3) ψ₀/φ₀` is the total Einstein coefficient (derived in
`identity.py`). If it is positive, no ghost parity of the two fields leaves the vacuum unchanged. -/
theorem attractive_gravity_has_no_vacuum_parity {k p q : ℝ} (hp : p ≠ 0) (hM : 0 < -(k / 3) * (q / p)) :
    ¬ ∃ κ, IsGhostParity (nullG k) κ ∧ κ *ᵥ ![(p : ℂ), (q : ℂ)] = ![(p : ℂ), (q : ℂ)] := by
  intro h
  have h1 := vacuum_parity_iff.1 ⟨h, Or.inl hp⟩
  have e : -(k / 3) * (q / p) = -(k * p * q) * (p⁻¹) ^ 2 / 3 := by field_simp
  have h2 : 0 < (p⁻¹) ^ 2 := by positivity
  rw [e] at hM
  nlinarith [mul_pos h1 h2]

/-- The same for any number of fields. `v` is the vacuum, `G` the kinetic length, and the total Einstein coefficient
is `M² = -(v†Gv)/(6φ₀²)` (derived in `identity.py`). Attractive gravity means `v†Gv < 0`. -/
theorem attractive_gravity_has_no_vacuum_parity_general {G : Matrix n n ℂ} {v : n → ℂ} {φ₀ : ℝ} (hφ : φ₀ ≠ 0)
    (hM : 0 < -(star v ⬝ᵥ (G *ᵥ v)).re / (6 * φ₀ ^ 2)) : ¬ ∃ κ, IsGhostParity G κ ∧ κ *ᵥ v = v := by
  rintro ⟨κ, hκ, hf⟩
  have hd : 0 < 6 * φ₀ ^ 2 := by positivity
  have h1 := (div_pos_iff_of_pos_right hd).1 hM
  have hv : v ≠ 0 := by rintro rfl; simp at h1
  have := fixed_state_is_positive hκ hv hf
  linarith
end GhostParity
#print axioms GhostParity.attractive_gravity_has_no_vacuum_parity_general
#print axioms GhostParity.null_iff_unseen
#print axioms GhostParity.null_ideal
#print axioms GhostParity.vacuum_parity_iff
#print axioms GhostParity.attractive_gravity_has_no_vacuum_parity
