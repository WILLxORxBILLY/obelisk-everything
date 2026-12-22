/-
Agent-written, 2026-11-14, Claude Code session 783014d6. Scratch only, not filed (Will's note of
2026-11-14: keep it in the scratch folder, nothing on `main`). Compiled with plain `lean` against the
main checkout's prebuilt Mathlib; nothing is written into any checkout.

The reversible second-moment test for a fold.
  * `F : Matrix m n ℝ` is the fold (for a partition of the cells into columns, `F z x = 1` when cell `x`
    lies in column `z`; `partition_gram` shows such an `F` satisfies the hypothesis `hF` below).
  * `L : Matrix n n ℝ` is a forward generator (`L y x` = rate of `x → y`); only detailed balance
    `L * diagonal w = diagonal w * Lᵀ` is used, never the sign or column-sum conditions.
  * `lift F w wb = diagonal w * Fᵀ * diagonal wb⁻¹` spreads each column's content by the weights `w`.
  * `hid F w wb = 1 - lift * F` projects onto the hidden directions.
Main result (`reversible_second_moment_iff`): under detailed balance with positive weights,
  `F L L R = (F L R)(F L R)`  ↔  `F L Q = 0`  ↔  `Q L R = 0`  ↔  `∃ Lb, F L = Lb F`.
-/
import Mathlib

open Matrix

namespace FoldMemory

variable {n m : Type*} [Fintype n] [Fintype m] [DecidableEq n] [DecidableEq m]

/-- The lift that spreads each column's content by the weights `w`: `R = D_w Fᵀ D_wb⁻¹`. -/
noncomputable def lift (F : Matrix m n ℝ) (w : n → ℝ) (wb : m → ℝ) : Matrix n m ℝ :=
  diagonal w * Fᵀ * diagonal (fun z => (wb z)⁻¹)

/-- `Q = 1 - R F`: the projection onto the hidden directions. -/
noncomputable def hid (F : Matrix m n ℝ) (w : n → ℝ) (wb : m → ℝ) : Matrix n n ℝ :=
  1 - lift F w wb * F

section algebra

variable (F : Matrix m n ℝ) (L : Matrix n n ℝ) (w : n → ℝ) (wb : m → ℝ)

theorem diag_inv_right {k : Type*} [Fintype k] [DecidableEq k] (v : k → ℝ) (hv : ∀ i, v i ≠ 0) :
    diagonal v * diagonal (fun i => (v i)⁻¹) = 1 := by
  rw [diagonal_mul_diagonal, ← diagonal_one]
  congr 1
  funext i
  exact mul_inv_cancel₀ (hv i)

theorem diag_inv_left {k : Type*} [Fintype k] [DecidableEq k] (v : k → ℝ) (hv : ∀ i, v i ≠ 0) :
    diagonal (fun i => (v i)⁻¹) * diagonal v = 1 := by
  rw [diagonal_mul_diagonal, ← diagonal_one]
  congr 1
  funext i
  exact inv_mul_cancel₀ (hv i)

/-- The fold undoes the lift. -/
theorem fold_lift (hwb : ∀ z, wb z ≠ 0) (hF : F * diagonal w * Fᵀ = diagonal wb) :
    F * lift F w wb = 1 := by
  unfold lift
  rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, hF, diag_inv_right wb hwb]

/-- The defect of the second moment is the product of the two couplings:
`F L L R - (F L R)² = (F L Q)(Q L R)`. -/
theorem second_moment (hFR : F * lift F w wb = 1) :
    F * L * L * lift F w wb - (F * L * lift F w wb) * (F * L * lift F w wb)
      = (F * L * hid F w wb) * (hid F w wb * L * lift F w wb) := by
  have key : ∀ X : Matrix m m ℝ, F * (lift F w wb * X) = X := fun X => by
    rw [← Matrix.mul_assoc, hFR, Matrix.one_mul]
  simp only [hid, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one, Matrix.one_mul, Matrix.mul_assoc, key]
  abel

/-- Under detailed balance the in-coupling is the weighted adjoint of the out-coupling:
`F L Q = D_wb (Q L R)ᵀ D_w⁻¹`. -/
theorem in_eq_adjoint_out (hw : ∀ x, w x ≠ 0) (hwb : ∀ z, wb z ≠ 0)
    (hDB : L * diagonal w = diagonal w * Lᵀ) :
    F * L * hid F w wb
      = diagonal wb * (hid F w wb * L * lift F w wb)ᵀ * diagonal (fun x => (w x)⁻¹) := by
  have hww : ∀ X : Matrix n n ℝ, diagonal w * (diagonal (fun x => (w x)⁻¹) * X) = X := fun X => by
    rw [← Matrix.mul_assoc, diag_inv_right w hw, Matrix.one_mul]
  have hbb : ∀ X : Matrix m n ℝ, diagonal wb * (diagonal (fun z => (wb z)⁻¹) * X) = X := fun X => by
    rw [← Matrix.mul_assoc, diag_inv_right wb hwb, Matrix.one_mul]
  have hDB' : ∀ X : Matrix n n ℝ, diagonal w * (Lᵀ * X) = L * (diagonal w * X) := fun X => by
    rw [← Matrix.mul_assoc, ← hDB, Matrix.mul_assoc]
  have hw1 : diagonal w * diagonal (fun x => (w x)⁻¹) = 1 := diag_inv_right w hw
  -- conjugating Qᵀ by the weights gives Q back
  have hQconj : diagonal w * ((hid F w wb)ᵀ * diagonal (fun x => (w x)⁻¹)) = hid F w wb := by
    simp only [hid, lift, transpose_sub, transpose_one, transpose_mul, transpose_transpose,
      diagonal_transpose, Matrix.mul_sub, Matrix.sub_mul, Matrix.mul_one, Matrix.one_mul,
      Matrix.mul_assoc, hw1]
  simp only [transpose_mul, lift, diagonal_transpose, transpose_transpose, Matrix.mul_assoc, hbb, hDB']
  rw [hQconj]

omit [Fintype m] [DecidableEq m] in
/-- A weighted Gram matrix vanishes only when the matrix does. -/
theorem gram_zero (hw : ∀ x, 0 < w x) (M : Matrix n m ℝ)
    (h : Mᵀ * diagonal (fun x => (w x)⁻¹) * M = 0) : M = 0 := by
  ext x z
  have hz := congrFun (congrFun h z) z
  rw [Matrix.mul_apply] at hz
  simp only [Matrix.mul_diagonal, transpose_apply, Matrix.zero_apply] at hz
  have hnn : ∀ y ∈ Finset.univ, 0 ≤ M y z * (w y)⁻¹ * M y z := fun y _ => by
    have hy := inv_pos.mpr (hw y)
    have : M y z * (w y)⁻¹ * M y z = (w y)⁻¹ * (M y z * M y z) := by ring
    rw [this]
    exact mul_nonneg hy.le (mul_self_nonneg _)
  have hx := (Finset.sum_eq_zero_iff_of_nonneg hnn).mp hz x (Finset.mem_univ x)
  have : M x z * (w x)⁻¹ * M x z = (w x)⁻¹ * (M x z * M x z) := by ring
  rw [this] at hx
  rcases mul_eq_zero.mp hx with h0 | h0
  · exact absurd h0 (inv_pos.mpr (hw x)).ne'
  · simpa using mul_self_eq_zero.mp h0

/-- Exact Markov closure of the fold (Dynkin's criterion) in its two usual forms. -/
theorem lumpable_iff_intertwines (hFR : F * lift F w wb = 1) :
    F * L * hid F w wb = 0 ↔ ∃ Lb : Matrix m m ℝ, F * L = Lb * F := by
  constructor
  · intro h
    refine ⟨F * L * lift F w wb, ?_⟩
    have h' : F * L - F * L * (lift F w wb * F) = 0 := by
      simpa [hid, Matrix.mul_sub] using h
    rw [← Matrix.mul_assoc] at h'
    exact sub_eq_zero.mp h'
  · rintro ⟨Lb, hL⟩
    have hFQ : F * hid F w wb = 0 := by
      rw [hid, Matrix.mul_sub, Matrix.mul_one, ← Matrix.mul_assoc, hFR, Matrix.one_mul, sub_self]
    rw [hL, Matrix.mul_assoc, hFQ, Matrix.mul_zero]

/-- **The reversible second-moment test.** With positive weights, a fold whose columns are
orthogonal in the weighted sense (`hF`) and a generator in detailed balance with the weights:
the second moment closes, `F L L R = (F L R)²`, exactly when the in-coupling vanishes. -/
theorem reversible_second_moment_iff (hw : ∀ x, 0 < w x) (hwb : ∀ z, 0 < wb z)
    (hF : F * diagonal w * Fᵀ = diagonal wb) (hDB : L * diagonal w = diagonal w * Lᵀ) :
    F * L * L * lift F w wb = (F * L * lift F w wb) * (F * L * lift F w wb) ↔
      F * L * hid F w wb = 0 := by
  have hw0 : ∀ x, w x ≠ 0 := fun x => (hw x).ne'
  have hwb0 : ∀ z, wb z ≠ 0 := fun z => (hwb z).ne'
  have hFR := fold_lift F w wb hwb0 hF
  have hadj := in_eq_adjoint_out F L w wb hw0 hwb0 hDB
  have h2 := second_moment F L w wb hFR
  constructor
  · intro h
    rw [h, sub_self] at h2
    set M := hid F w wb * L * lift F w wb
    have hNM : diagonal wb * (Mᵀ * diagonal (fun x => (w x)⁻¹) * M) = 0 := by
      rw [h2, hadj]
      simp only [Matrix.mul_assoc]
    have hG : Mᵀ * diagonal (fun x => (w x)⁻¹) * M = 0 := by
      have := congrArg (fun X => diagonal (fun z => (wb z)⁻¹) * X) hNM
      simp only [Matrix.mul_zero, ← Matrix.mul_assoc, diag_inv_left wb hwb0, Matrix.one_mul] at this
      simpa only [Matrix.mul_assoc] using this
    have hM := gram_zero w hw M hG
    rw [hadj, hM, transpose_zero, Matrix.mul_zero, Matrix.zero_mul]
  · intro h
    rw [h, Matrix.zero_mul] at h2
    exact sub_eq_zero.mp h2

/-- The same test stated with the out-coupling. -/
theorem reversible_second_moment_iff_out (hw : ∀ x, 0 < w x) (hwb : ∀ z, 0 < wb z)
    (hF : F * diagonal w * Fᵀ = diagonal wb) (hDB : L * diagonal w = diagonal w * Lᵀ) :
    F * L * L * lift F w wb = (F * L * lift F w wb) * (F * L * lift F w wb) ↔
      hid F w wb * L * lift F w wb = 0 := by
  rw [reversible_second_moment_iff F L w wb hw hwb hF hDB]
  have hadj := in_eq_adjoint_out F L w wb (fun x => (hw x).ne') (fun z => (hwb z).ne') hDB
  constructor
  · intro h
    have hG : (hid F w wb * L * lift F w wb)ᵀ * diagonal (fun x => (w x)⁻¹)
        * (hid F w wb * L * lift F w wb) = 0 := by
      have h0 : diagonal (fun z => (wb z)⁻¹) * (F * L * hid F w wb) = 0 := by
        rw [h, Matrix.mul_zero]
      rw [hadj] at h0
      simp only [← Matrix.mul_assoc, diag_inv_left wb (fun z => (hwb z).ne'), Matrix.one_mul] at h0
      rw [h0, Matrix.zero_mul]
    exact gram_zero w hw _ hG
  · intro h
    rw [hadj, h, transpose_zero, Matrix.mul_zero, Matrix.zero_mul]

end algebra

section partition

/-- The fold of a partition of the cells into columns `f : n → m`. -/
def foldOf (f : n → m) : Matrix m n ℝ := fun z x => if f x = z then 1 else 0

/-- Column weights: the total weight of each column. -/
def colWeight (f : n → m) (w : n → ℝ) : m → ℝ := fun z => ∑ x, if f x = z then w x else 0

omit [Fintype m] in
/-- A partition fold satisfies the orthogonality hypothesis `hF`. -/
theorem partition_gram (f : n → m) (w : n → ℝ) :
    foldOf f * diagonal w * (foldOf f)ᵀ = diagonal (colWeight f w) := by
  ext z z'
  simp only [foldOf, colWeight, mul_apply, transpose_apply, diagonal_apply]
  by_cases hzz : z = z'
  · subst hzz
    simp only [↓reduceIte]
    refine Finset.sum_congr rfl fun x _ => ?_
    by_cases hx : f x = z <;> simp [hx]
  · simp only [hzz, ↓reduceIte]
    refine Finset.sum_eq_zero fun x _ => ?_
    by_cases hx : f x = z
    · simp [hx, hzz]
    · simp [hx]

omit [Fintype m] [DecidableEq n] in
/-- Every nonempty column has positive weight. -/
theorem colWeight_pos (f : n → m) (w : n → ℝ) (hw : ∀ x, 0 < w x) (hf : ∀ z, ∃ x, f x = z) (z : m) :
    0 < colWeight f w z := by
  obtain ⟨x, hx⟩ := hf z
  refine Finset.sum_pos' (fun y _ => ?_) ⟨x, Finset.mem_univ x, by simp [hx, hw x]⟩
  by_cases hy : f y = z <;> simp [hy, (hw y).le]

/-- **Corollary, for a partition into columns.** A reversible chain (detailed balance with its positive
stationary weights) folded by columns: the folded law is exactly autonomous for every initial density
if and only if the second moment closes, `F L L R = (F L R)²`. -/
theorem partition_reversible_closure (f : n → m) (hf : ∀ z, ∃ x, f x = z) (L : Matrix n n ℝ)
    (w : n → ℝ) (hw : ∀ x, 0 < w x) (hDB : L * diagonal w = diagonal w * Lᵀ) :
    (foldOf f * L * L * lift (foldOf f) w (colWeight f w)
        = (foldOf f * L * lift (foldOf f) w (colWeight f w))
          * (foldOf f * L * lift (foldOf f) w (colWeight f w))) ↔
      ∃ Lb : Matrix m m ℝ, foldOf f * L = Lb * foldOf f := by
  have hwb := colWeight_pos f w hw hf
  have hF := partition_gram f w
  rw [reversible_second_moment_iff (foldOf f) L w (colWeight f w) hw hwb hF hDB]
  exact lumpable_iff_intertwines (foldOf f) L w (colWeight f w)
    (fold_lift (foldOf f) w (colWeight f w) (fun z => (hwb z).ne') hF)

end partition

end FoldMemory

#print axioms FoldMemory.second_moment
#print axioms FoldMemory.in_eq_adjoint_out
#print axioms FoldMemory.gram_zero
#print axioms FoldMemory.lumpable_iff_intertwines
#print axioms FoldMemory.reversible_second_moment_iff
#print axioms FoldMemory.reversible_second_moment_iff_out
#print axioms FoldMemory.partition_gram
#print axioms FoldMemory.partition_reversible_closure
