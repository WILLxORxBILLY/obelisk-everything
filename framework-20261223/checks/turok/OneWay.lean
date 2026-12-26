import PushLink
/-! # One-way breaking is safe

`Q` is the generator of the boost that stretches one null field and shrinks the other. It satisfies
`dag G Q = -Q`. A process has charge `k` if `Q X - X Q = k X`. Ghost parity `κ` need not commute with a
process that carries charge. If every charge that occurs is `≥ 0`, and the charge-zero part commutes with
`κ`, the process is still weakly ghost symmetric, and so is everything built from such processes. -/
open Module Matrix
open scoped ComplexConjugate ComplexOrder
namespace GhostParity
variable {n : Type*} [Fintype n] [DecidableEq n]

/-- Processes of charge `k`. -/
def charge (Q : Matrix n n ℂ) (k : ℕ) : Submodule ℂ (Matrix n n ℂ) where
  carrier := {X | Q * X - X * Q = (k : ℂ) • X}
  add_mem' := by
    intro X Y hX hY
    change _ = _ at hX hY ⊢
    rw [Matrix.mul_add, Matrix.add_mul, smul_add, ← hX, ← hY]; abel
  zero_mem' := by simp
  smul_mem' := by
    intro c X hX
    change _ = _ at hX ⊢
    rw [Matrix.mul_smul, Matrix.smul_mul, ← smul_sub, hX, smul_comm]

theorem mem_charge {Q X : Matrix n n ℂ} {k : ℕ} : X ∈ charge Q k ↔ Q * X - X * Q = (k : ℂ) • X := Iff.rfl

/-- Sums of processes of charge 1, 2, 3, … -/
def up (Q : Matrix n n ℂ) : Submodule ℂ (Matrix n n ℂ) := ⨆ k : ℕ, charge Q (k + 1)

theorem charge_mul {Q X Y : Matrix n n ℂ} {j k : ℕ} (hX : X ∈ charge Q j) (hY : Y ∈ charge Q k) :
    X * Y ∈ charge Q (j + k) := by
  rw [mem_charge] at *
  have e : Q * (X * Y) - X * Y * Q = (Q * X - X * Q) * Y + X * (Q * Y - Y * Q) := by noncomm_ring
  rw [e, hX, hY, Matrix.smul_mul, Matrix.mul_smul, ← add_smul]; push_cast; rfl

theorem charge_dag {G Q X : Matrix n n ℂ} (hu : IsUnit G) (hQ : dag G Q = -Q) {k : ℕ}
    (hX : X ∈ charge Q k) : dag G X ∈ charge Q k := by
  rw [mem_charge] at *
  have h := congrArg (dag G) hX
  have e : dag G (Q * X - X * Q) = dag G X * dag G Q - dag G Q * dag G X := by
    rw [sub_eq_add_neg, dag_add, ← neg_one_smul ℂ, dag_smul, dag_mul hu, dag_mul hu]
    simp [sub_eq_add_neg]
  rw [e, hQ, dag_smul] at h
  simp only [Matrix.mul_neg, Matrix.neg_mul, map_natCast] at h
  rw [← h]; abel

theorem charge_le_up {Q : Matrix n n ℂ} {k : ℕ} (hk : 0 < k) : charge Q k ≤ up Q := by
  obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hk.ne'
  exact le_iSup (fun k : ℕ => charge Q (k + 1)) j

theorem trace_up {Q X : Matrix n n ℂ} (hX : X ∈ up Q) : trace X = 0 := by
  refine Submodule.iSup_induction _ (motive := fun X => trace X = 0) hX ?_ (by simp) (by intro a b ha hb; simp [ha, hb])
  intro k X h
  have h1 := congrArg trace (mem_charge.1 h)
  rw [trace_sub, trace_mul_comm Q X, sub_self, trace_smul, smul_eq_mul] at h1
  have h2 : ((k + 1 : ℕ) : ℂ) ≠ 0 := by exact_mod_cast Nat.succ_ne_zero k
  exact (mul_eq_zero.1 h1.symm).resolve_left h2

theorem up_mul_left {Q X Y : Matrix n n ℂ} {j : ℕ} (hX : X ∈ charge Q j) (hY : Y ∈ up Q) : X * Y ∈ up Q := by
  refine Submodule.iSup_induction _ (motive := fun Y => X * Y ∈ up Q) hY ?_ (by simp)
    (by intro a b ha hb; rw [Matrix.mul_add]; exact (up Q).add_mem ha hb)
  intro k Y h
  exact charge_le_up (by omega) (charge_mul hX h)

theorem up_mul_right {Q X Y : Matrix n n ℂ} {j : ℕ} (hX : X ∈ up Q) (hY : Y ∈ charge Q j) : X * Y ∈ up Q := by
  refine Submodule.iSup_induction _ (motive := fun X => X * Y ∈ up Q) hX ?_ (by simp)
    (by intro a b ha hb; rw [Matrix.add_mul]; exact (up Q).add_mem ha hb)
  intro k X h
  exact charge_le_up (by omega) (charge_mul h hY)

theorem up_mul_up {Q X Y : Matrix n n ℂ} (hX : X ∈ up Q) (hY : Y ∈ up Q) : X * Y ∈ up Q := by
  refine Submodule.iSup_induction _ (motive := fun X => X * Y ∈ up Q) hX ?_ (by simp)
    (by intro a b ha hb; rw [Matrix.add_mul]; exact (up Q).add_mem ha hb)
  intro k X h
  exact up_mul_left h hY

theorem up_dag {G Q X : Matrix n n ℂ} (hu : IsUnit G) (hQ : dag G Q = -Q) (hX : X ∈ up Q) : dag G X ∈ up Q := by
  refine Submodule.iSup_induction _ (motive := fun X => dag G X ∈ up Q) hX ?_ (by simp [dag])
    (by intro a b ha hb; rw [dag_add]; exact (up Q).add_mem ha hb)
  intro k X h
  exact charge_le_up (by omega) (charge_dag hu hQ h)

/-- A one-way process: a charge-zero part that respects ghost parity, plus parts of positive charge. -/
def OneWay (Q κ A : Matrix n n ℂ) : Prop :=
  ∃ B C, A = B + C ∧ B ∈ charge Q 0 ∧ κ * B = B * κ ∧ C ∈ up Q

variable {G Q κ : Matrix n n ℂ}

theorem OneWay.weak (hu : IsUnit G) (hQ : dag G Q = -Q) {A : Matrix n n ℂ} (h : OneWay Q κ A) :
    WeaklyGhostSymmetric G κ A := by
  obtain ⟨B, C, rfl, hB, hk, hC⟩ := h
  exact ⟨B, C, rfl, hk, trace_up (up_mul_up (up_dag hu hQ hC) hC),
    trace_up (up_mul_left (charge_dag hu hQ hB) hC)⟩

theorem oneWay_smul_one (c : ℂ) : OneWay Q κ (c • (1 : Matrix n n ℂ)) :=
  ⟨c • 1, 0, by simp, (charge Q 0).smul_mem c (by rw [mem_charge]; simp), by simp, (up Q).zero_mem⟩

theorem OneWay.add {A A' : Matrix n n ℂ} (h : OneWay Q κ A) (h' : OneWay Q κ A') : OneWay Q κ (A + A') := by
  obtain ⟨B, C, rfl, hB, hk, hC⟩ := h
  obtain ⟨B', C', rfl, hB', hk', hC'⟩ := h'
  exact ⟨B + B', C + C', by abel, (charge Q 0).add_mem hB hB', by rw [Matrix.mul_add, Matrix.add_mul, hk, hk'],
    (up Q).add_mem hC hC'⟩

theorem OneWay.mul {A A' : Matrix n n ℂ} (h : OneWay Q κ A) (h' : OneWay Q κ A') : OneWay Q κ (A * A') := by
  obtain ⟨B, C, e, hB, hk, hC⟩ := h
  obtain ⟨B', C', e', hB', hk', hC'⟩ := h'
  have h1 : B * C' ∈ up Q := up_mul_left hB hC'
  have h2 : C * B' ∈ up Q := up_mul_right hC hB'
  have h3 : C * C' ∈ up Q := up_mul_up hC hC'
  have h0 : B * B' ∈ charge Q 0 := by simpa using charge_mul hB hB'
  have hs : κ * (B * B') = B * B' * κ := by
    rw [← Matrix.mul_assoc, hk, Matrix.mul_assoc, hk', Matrix.mul_assoc]
  have ha : A * A' = B * B' + (B * C' + (C * B' + C * C')) := by
    rw [e, e', Matrix.add_mul, Matrix.mul_add, Matrix.mul_add]; abel
  exact ⟨B * B', B * C' + (C * B' + C * C'), ha, h0, hs, (up Q).add_mem h1 ((up Q).add_mem h2 h3)⟩

/-- **One-way breaking is safe.** If every basic process in `X` is one-way, nothing built from them by
sums, products and complex multiples has negative probability. -/
theorem one_way_breaking_is_safe (hG : G.IsHermitian) (hu : IsUnit G) (hκ : IsGhostParity G κ)
    (hQ : dag G Q = -Q) {X : Set (Matrix n n ℂ)} (hX : ∀ A ∈ X, OneWay Q κ A) :
    ∀ A ∈ Algebra.adjoin ℂ X, 0 ≤ Prob G A := by
  intro A hA
  refine prob_nonneg hG hu hκ (OneWay.weak hu hQ ?_)
  induction hA using Algebra.adjoin_induction with
  | mem x hx => exact hX x hx
  | algebraMap r => rw [Algebra.algebraMap_eq_smul_one]; exact oneWay_smul_one r
  | add x y _ _ hx hy => exact hx.add hy
  | mul x y _ _ hx hy => exact hx.mul hy

/-! ## The gravity potential: which swaps of the two null fields leave it unchanged? -/

/-- `V = ½ φ² (ψ − bφ/2)² + ℓ φ⁴`: curvature squared, the Einstein term `b`, the cosmological term `ℓ`. -/
noncomputable def pot (b l p q : ℝ) : ℝ := p ^ 2 * (q - b * p / 2) ^ 2 / 2 + l * p ^ 4

/-- **No exact swap survives.** If some swap `φ → cψ, ψ → φ/c` leaves `V` unchanged, then the Einstein
term and the cosmological term are both zero. -/
theorem swap_forces_no_einstein {b l c : ℝ} (hc : c ≠ 0)
    (h : ∀ p q, pot b l (c * q) (p / c) = pot b l p q) : b = 0 ∧ l = 0 := by
  have h1 := h 1 0
  have h2 := h 1 1
  have h3 := h 1 (-1)
  have h4 := h 1 2
  simp only [pot] at h1 h2 h3 h4
  field_simp at h1 h2 h3 h4
  have hb : b = 0 := by nlinarith
  subst hb
  exact ⟨rfl, by nlinarith⟩
theorem square_has_swap {c : ℝ} (hc : c ≠ 0) (p q : ℝ) : pot 0 0 (c * q) (p / c) = pot 0 0 p q := by
  have e : c * q * (p / c) = p * q := by field_simp
  simp only [pot]
  linear_combination (c * q * (p / c) + p * q) / 2 * e

/-- **De Sitter keeps ghost parity.** If the partner field is `ρ` times the metric field in the
background, the swap with `c = 1/ρ` leaves the potential unchanged and fixes that background. -/
theorem constant_curvature_has_swap {ρ : ℝ} (hρ : ρ ≠ 0) :
    (∀ p q, pot 0 0 (ρ⁻¹ * q) (p / ρ⁻¹) = pot 0 0 p q) ∧
      ∀ p, ρ⁻¹ * (ρ * p) = p ∧ p / ρ⁻¹ = ρ * p :=
  ⟨fun p q => square_has_swap (inv_ne_zero hρ) p q, fun p => ⟨by field_simp, by field_simp⟩⟩

/-- The kinetic length of the two null fields, with overall strength `k` (`k = 1/λ²`), and the swap. -/
def nullG (k : ℝ) : Matrix (Fin 2) (Fin 2) ℂ := !![0, (k : ℂ); (k : ℂ), 0]
noncomputable def swap (ρ : ℝ) : Matrix (Fin 2) (Fin 2) ℂ := !![0, ((ρ⁻¹ : ℝ) : ℂ); (ρ : ℂ), 0]

/-- **The sign is forced.** The swap is a ghost parity (it makes all lengths positive) exactly when
`k ρ > 0`. The Einstein term that curvature makes is `k ρ (∂φ)²`, so its sign is fixed too. -/
theorem swap_is_ghost_parity_iff {k ρ : ℝ} (hρ : ρ ≠ 0) : IsGhostParity (nullG k) (swap ρ) ↔ 0 < k * ρ := by
  have hsq : swap ρ * swap ρ = 1 := by
    rw [swap, Matrix.mul_fin_two, Matrix.one_fin_two]
    have : ((ρ⁻¹ : ℝ) : ℂ) * (ρ : ℂ) = 1 := by rw [← Complex.ofReal_mul, inv_mul_cancel₀ hρ, Complex.ofReal_one]
    simp only [zero_mul, mul_zero, zero_add, add_zero, this, mul_comm (ρ : ℂ)]
  have hd : nullG k * swap ρ = Matrix.diagonal ![((k * ρ : ℝ) : ℂ), ((k * ρ⁻¹ : ℝ) : ℂ)] := by
    rw [nullG, swap, Matrix.mul_fin_two]
    ext i j; fin_cases i <;> fin_cases j <;> simp
  have hk : k * ρ⁻¹ = k * ρ * (ρ⁻¹) ^ 2 := by field_simp
  have h2 : 0 < (ρ⁻¹) ^ 2 := by positivity
  rw [IsGhostParity, hd, Matrix.posDef_diagonal_iff]
  constructor
  · rintro ⟨_, h⟩
    have := h 0
    simpa using (Complex.lt_def.1 this).1
  · intro h
    refine ⟨hsq, fun i => ?_⟩
    fin_cases i
    · exact Complex.lt_def.2 ⟨by simpa using h, by simp⟩
    · exact Complex.lt_def.2 ⟨by
        have : 0 < k * ρ⁻¹ := by rw [hk]; exact mul_pos h h2
        simpa using this, by simp⟩
end GhostParity
#print axioms GhostParity.one_way_breaking_is_safe
#print axioms GhostParity.swap_forces_no_einstein
#print axioms GhostParity.swap_is_ghost_parity_iff
#print axioms GhostParity.constant_curvature_has_swap
