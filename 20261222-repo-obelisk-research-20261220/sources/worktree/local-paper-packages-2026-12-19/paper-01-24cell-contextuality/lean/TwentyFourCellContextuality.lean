import Mathlib

/-!
# Exact Contextuality Threshold and Measurement Noncontextuality of the 24-Cell Subtheory

Complete formal resolution (over `ℚ`) of both open problems posed in J. R. Hance,
*"Why three? A two-level system with four mutually unbiased questions"* (`arXiv:2609.10078v1`):

1. **Exact preparation-contextuality and universal (simplex-embedding) threshold `λ_* = 1/2 < 2/3`:**
   - `pairwise_prep_noncontextual_le_half` & `prep_noncontextual_le_half`: Any preparation-noncontextual
     ontological model (even assuming *only* 2-state equal-weight preparation operational equivalences,
     and *zero* measurement noncontextuality) for the depolarized 24-cell subtheory at strength `λ`
     satisfies the tight 12-axis discrimination bound, forcing `λ ≤ 1/2`.
   - `strictly_lowers_hexagon_threshold`: At `λ = 2/3` (where a single regular hexagon in isolation
     admits a preparation- and measurement-noncontextual 3-state model), no preparation-noncontextual
     model exists for the 24-cell subtheory.
   - `universal_noncontextual_of_le_half`: For every `0 ≤ λ ≤ 1/2`, an explicit 8-ontic-state
     rational model on a dual 16-cell `dual16 ⊂ dualVertex24` is *simultaneously* preparation-noncontextual
     and measurement-noncontextual (simplex-embeddable in the sense of Schmid et al. 2021 / Selby et al. 2024).
   - `prep_noncontextual_iff` & `universal_noncontextual_iff`: For `0 ≤ λ`, both preparation
     noncontextuality alone and universal (preparation + measurement) noncontextuality hold if and only
     if `λ ≤ 1/2`.
   - `selby_cone_lp_iff`: Exact equivalence `λ ≤ 1/2` for the Selby–Wolfe–Schmid–Sainz–Rossi (2024)
     `24 × 24` cone-factorization linear program `H₂₄ᵀ σ H₂₄ = diag(1, λ, λ, λ, λ)`, `σ ≥ 0`, proved
     via the explicit `5 × 5` Farkas dual certificate `Y₅ = diag(2, -1, -1, -1, -1)`.

2. **Measurement noncontextuality of the 24-cell subtheory (`λ = 1`):**
   - `meas_noncontextual_at_one` (`meas_noncontextual_of_bounds`): At full purity `λ = 1` (and every
     `0 ≤ λ ≤ 1`), the 24-cell subtheory *is* generalized measurement noncontextual (not measurement
     contextual) via an explicit 8-ontic-state rational model with sharp-effect responses in `{0, 1/2, 1}`.
   - `no_outcome_det_meas_noncontextual`: If sharp-measurement outcome determinism (`ξ ∈ {0, 1}`) is
     additionally imposed alongside measurement noncontextuality, no model exists for any `K : ℕ`.
   - `antipodal_plus_meas_nc_le_half`: In the Mazurek et al. (2016) experimental regime (assuming
     only the 12 pairwise antipodal preparation equivalences plus measurement noncontextuality of the
     24-cell effect space), the threshold is again `λ ≤ 1/2`.

3. **Exact minimum ontic state cardinality `|Λ| = 8`:**
   - `universal_at_half_min_states`: Every universally noncontextual model at `λ = 1/2` uses `K ≥ 8`
     ontic states.
   - `meas_nc_at_one_min_states`: Every generalized measurement-noncontextual model at `λ = 1` uses
     `K ≥ 8` ontic states.
-/

namespace TwentyFourCellContextuality

open Finset Matrix

/-! ## 1. Geometry of `ℚ⁴`, the 12 axes, the 24-cell `vertex24`, and the dual 24-cell `dualVertex24` -/

abbrev Vec4 := Fin 4 → ℚ

/-- Explicit 4-vector constructor on `Fin 4 → ℚ` with instant definitional projections. -/
def v4 (x0 x1 x2 x3 : ℚ) : Vec4
  | 0 => x0
  | 1 => x1
  | 2 => x2
  | 3 => x3

@[simp] theorem v4_0 (a b c d : ℚ) : v4 a b c d 0 = a := rfl
@[simp] theorem v4_1 (a b c d : ℚ) : v4 a b c d 1 = b := rfl
@[simp] theorem v4_2 (a b c d : ℚ) : v4 a b c d 2 = c := rfl
@[simp] theorem v4_3 (a b c d : ℚ) : v4 a b c d 3 = d := rfl

/-- Standard Euclidean inner product on `ℚ⁴`. -/
def dot4 (u v : Vec4) : ℚ := u 0 * v 0 + u 1 * v 1 + u 2 * v 2 + u 3 * v 3

theorem dot4_eq_sum (u v : Vec4) : dot4 u v = ∑ i : Fin 4, u i * v i := by
  simp [dot4, Fin.sum_univ_four]

@[simp] theorem dot4_v4 (a0 a1 a2 a3 b0 b1 b2 b3 : ℚ) :
    dot4 (v4 a0 a1 a2 a3) (v4 b0 b1 b2 b3) = a0 * b0 + a1 * b1 + a2 * b2 + a3 * b3 := rfl

theorem dot4_comm (u v : Vec4) : dot4 u v = dot4 v u := by
  unfold dot4; ring

@[simp] theorem dot4_neg_left (u v : Vec4) : dot4 (-u) v = -dot4 u v := by
  unfold dot4; simp; ring

@[simp] theorem dot4_neg_right (u v : Vec4) : dot4 u (-v) = -dot4 u v := by
  unfold dot4; simp; ring

theorem dot4_add_left (u₁ u₂ v : Vec4) : dot4 (u₁ + u₂) v = dot4 u₁ v + dot4 u₂ v := by
  unfold dot4; simp; ring

theorem dot4_smul_left (c : ℚ) (u v : Vec4) : dot4 (c • u) v = c * dot4 u v := by
  unfold dot4; simp; ring

theorem dot4_sum_left {ι : Type*} (s : Finset ι) (f : ι → Vec4) (v : Vec4) :
    dot4 (∑ a ∈ s, f a) v = ∑ a ∈ s, dot4 (f a) v := by
  simp only [dot4_eq_sum, Finset.sum_apply, Finset.sum_mul]
  exact Finset.sum_comm

private theorem sum_fin12 (f : Fin 12 → ℚ) :
    ∑ j : Fin 12, f j =
      f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7 + f 8 + f 9 + f 10 + f 11 := by
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero]
  change f 0 + (f 1 + (f 2 + (f 3 + (f 4 + (f 5 + (f 6 + (f 7 + (f 8 + (f 9 + (f 10 + (f 11 + 0))))))))))) = _
  ring

private theorem sum_fin24 {M : Type*} [AddCommMonoid M] (f : Fin 24 → M) :
    ∑ a : Fin 24, f a =
      (f 0 + f 1 + f 2 + f 3) + (f 4 + f 5 + f 6 + f 7) +
      (f 8 + f 9 + f 10 + f 11) + (f 12 + f 13 + f 14 + f 15) +
      (f 16 + f 17 + f 18 + f 19) + (f 20 + f 21 + f 22 + f 23) := by
  simp only [Fin.sum_univ_succ, Fin.sum_univ_zero, add_zero]
  change f 0 + (f 1 + (f 2 + (f 3 + (f 4 + (f 5 + (f 6 + (f 7 + (f 8 + (f 9 + (f 10 + (f 11 +
    (f 12 + (f 13 + (f 14 + (f 15 + (f 16 + (f 17 + (f 18 + (f 19 + (f 20 + (f 21 + (f 22 + f 23)))))))))))))))))))))) = _
  abel

/-- The 12 canonical unit axis directions of the three mutually unbiased frames `𝒜, ℬ, 𝒞`:
`0..3` are frame `𝒜`, `4..7` are frame `ℬ` (even parity), `8..11` are frame `𝒞` (odd parity). -/
def axis12 : Fin 12 → Vec4
  | 0  => v4 1 0 0 0
  | 1  => v4 0 1 0 0
  | 2  => v4 0 0 1 0
  | 3  => v4 0 0 0 1
  | 4  => v4 (1/2) (1/2) (1/2) (1/2)
  | 5  => v4 (1/2) (1/2) (-1/2) (-1/2)
  | 6  => v4 (1/2) (-1/2) (1/2) (-1/2)
  | 7  => v4 (1/2) (-1/2) (-1/2) (1/2)
  | 8  => v4 (1/2) (1/2) (1/2) (-1/2)
  | 9  => v4 (1/2) (1/2) (-1/2) (1/2)
  | 10 => v4 (1/2) (-1/2) (1/2) (1/2)
  | 11 => v4 (1/2) (-1/2) (-1/2) (-1/2)

/-- Positive (`0..11`) and negative (`12..23`) pure states of the 24-cell `𝒜 ∪ ℬ ∪ 𝒞`. -/
def posIdx (j : Fin 12) : Fin 24 := ⟨j.1, by omega⟩
def negIdx (j : Fin 12) : Fin 24 := ⟨j.1 + 12, by omega⟩

def vertex24 (a : Fin 24) : Vec4 :=
  if h : a.1 < 12 then axis12 ⟨a.1, h⟩ else -axis12 ⟨a.1 - 12, by omega⟩

@[simp] theorem vertex24_pos (j : Fin 12) : vertex24 (posIdx j) = axis12 j := by
  simp [vertex24, posIdx, j.2]

@[simp] theorem vertex24_neg (j : Fin 12) : vertex24 (negIdx j) = -axis12 j := by
  have h : ¬ (j.1 + 12 < 12) := by omega
  simp [vertex24, negIdx, h]

theorem axis12_norm_sq (j : Fin 12) : dot4 (axis12 j) (axis12 j) = 1 := by
  fin_cases j <;> norm_num [axis12, dot4]

theorem vertex24_norm_sq (a : Fin 24) : dot4 (vertex24 a) (vertex24 a) = 1 := by
  unfold vertex24
  split_ifs with h
  · exact axis12_norm_sq ⟨a.1, h⟩
  · rw [dot4_neg_left, dot4_neg_right, neg_neg]
    exact axis12_norm_sq ⟨a.1 - 12, by omega⟩

private theorem axis12_injective : Function.Injective axis12 := by
  intro j k h
  have ht : (axis12 j 0, axis12 j 1, axis12 j 2, axis12 j 3) =
            (axis12 k 0, axis12 k 1, axis12 k 2, axis12 k 3) := by rw [h]
  fin_cases j <;> fin_cases k <;> first | rfl | (norm_num [axis12] at ht)

private theorem axis12_ne_neg (j k : Fin 12) : axis12 j ≠ -axis12 k := by
  intro h
  have ht : (axis12 j 0, axis12 j 1, axis12 j 2, axis12 j 3) =
            ((-axis12 k) 0, (-axis12 k) 1, (-axis12 k) 2, (-axis12 k) 3) := by rw [h]
  fin_cases j <;> fin_cases k <;> norm_num [axis12] at ht

theorem vertex24_injective : Function.Injective vertex24 := by
  intro a b h
  by_cases ha : a.1 < 12 <;> by_cases hb : b.1 < 12
  · simp only [vertex24, ha, hb, ↓reduceDIte] at h
    have hij := axis12_injective h
    have hv : a.1 = b.1 := congrArg (fun x : Fin 12 => x.1) hij
    exact Fin.ext hv
  · simp only [vertex24, ha, hb, ↓reduceDIte] at h
    exact False.elim (axis12_ne_neg ⟨a.1, ha⟩ ⟨b.1 - 12, by omega⟩ h)
  · simp only [vertex24, ha, hb, ↓reduceDIte] at h
    exact False.elim (axis12_ne_neg ⟨b.1, hb⟩ ⟨a.1 - 12, by omega⟩ h.symm)
  · simp only [vertex24, ha, hb, ↓reduceDIte, neg_inj] at h
    have hij := axis12_injective h
    have hv : a.1 - 12 = b.1 - 12 := congrArg Fin.val hij
    ext; omega

theorem vertex24_dot_lt_one {a b : Fin 24} (hab : a ≠ b) :
    dot4 (vertex24 a) (vertex24 b) < 1 := by
  have hna := vertex24_norm_sq a
  have hnb := vertex24_norm_sq b
  have hne : vertex24 a ≠ vertex24 b := fun h => hab (vertex24_injective h)
  have hsq : 0 ≤ ∑ i : Fin 4, (vertex24 a i - vertex24 b i) ^ 2 :=
    Finset.sum_nonneg fun i _ => sq_nonneg _
  have hpos : 0 < ∑ i : Fin 4, (vertex24 a i - vertex24 b i) ^ 2 := by
    by_contra hle
    have hzero : ∑ i : Fin 4, (vertex24 a i - vertex24 b i) ^ 2 = 0 :=
      le_antisymm (not_lt.mp hle) hsq
    have hall := (Finset.sum_eq_zero_iff_of_nonneg (fun i _ => sq_nonneg _)).mp hzero
    apply hne
    ext i
    have hi := sq_eq_zero_iff.mp (hall i (Finset.mem_univ i))
    linarith
  have hid : ∑ i : Fin 4, (vertex24 a i - vertex24 b i) ^ 2 =
      dot4 (vertex24 a) (vertex24 a) + dot4 (vertex24 b) (vertex24 b) -
        2 * dot4 (vertex24 a) (vertex24 b) := by
    simp only [Fin.sum_univ_four, dot4]
    ring
  linarith

/-- First 12 vertices (`0..11`) of the polar dual 24-cell `P°` (squares `S_{01}, S_{23}, S_{02}`). -/
def dualHalf0 : Fin 12 → Vec4
  | 0  => v4 1 1 0 0
  | 1  => v4 1 (-1) 0 0
  | 2  => v4 (-1) 1 0 0
  | 3  => v4 (-1) (-1) 0 0
  | 4  => v4 0 0 1 1
  | 5  => v4 0 0 1 (-1)
  | 6  => v4 0 0 (-1) 1
  | 7  => v4 0 0 (-1) (-1)
  | 8  => v4 1 0 1 0
  | 9  => v4 1 0 (-1) 0
  | 10 => v4 (-1) 0 1 0
  | 11 => v4 (-1) 0 (-1) 0

/-- Remaining 12 vertices (`12..23`) of the polar dual 24-cell `P°` (squares `S_{13}, S_{03}, S_{12}`). -/
def dualHalf1 : Fin 12 → Vec4
  | 0  => v4 0 1 0 1
  | 1  => v4 0 1 0 (-1)
  | 2  => v4 0 (-1) 0 1
  | 3  => v4 0 (-1) 0 (-1)
  | 4  => v4 1 0 0 1
  | 5  => v4 1 0 0 (-1)
  | 6  => v4 (-1) 0 0 1
  | 7  => v4 (-1) 0 0 (-1)
  | 8  => v4 0 1 1 0
  | 9  => v4 0 1 (-1) 0
  | 10 => v4 0 (-1) 1 0
  | 11 => v4 0 (-1) (-1) 0

/-- The 24 vertices of the polar dual 24-cell `P°`, grouped into the 6 coordinate-plane squares
`S_{01}, S_{23}, S_{02}, S_{13}, S_{03}, S_{12}` (so `0..7` form the dual 16-cell `dual16`). -/
def dualVertex24 (a : Fin 24) : Vec4 :=
  if h : a.1 < 12 then dualHalf0 ⟨a.1, h⟩ else dualHalf1 ⟨a.1 - 12, by omega⟩

@[simp] theorem dualVertex24_pos (j : Fin 12) : dualVertex24 (posIdx j) = dualHalf0 j := by
  simp [dualVertex24, posIdx, j.2]

@[simp] theorem dualVertex24_neg (j : Fin 12) : dualVertex24 (negIdx j) = dualHalf1 j := by
  have h : ¬ (j.1 + 12 < 12) := by omega
  simp [dualVertex24, negIdx, h]

/-- The 8-state dual 16-cell `Λ₈ = {(±1, ±1, 0, 0)} ∪ {(0, 0, ±1, ±1)}`. -/
def dual16 : Fin 8 → Vec4
  | 0 => v4 1 1 0 0
  | 1 => v4 1 (-1) 0 0
  | 2 => v4 (-1) 1 0 0
  | 3 => v4 (-1) (-1) 0 0
  | 4 => v4 0 0 1 1
  | 5 => v4 0 0 1 (-1)
  | 6 => v4 0 0 (-1) 1
  | 7 => v4 0 0 (-1) (-1)

theorem dual16_eq_dualVertex24 (k : Fin 8) : dual16 k = dualVertex24 ⟨k.1, by omega⟩ := by
  fin_cases k <;> rfl

private theorem dualHalf0_bounds (j : Fin 12) :
    (∀ i : Fin 4, |dualHalf0 j i| ≤ 1) ∧
      |dualHalf0 j 0| + |dualHalf0 j 1| + |dualHalf0 j 2| + |dualHalf0 j 3| = 2 := by
  refine ⟨fun i => ?_, ?_⟩
  · fin_cases j <;> fin_cases i <;> norm_num [dualHalf0]
  · fin_cases j <;> norm_num [dualHalf0]

private theorem dualHalf1_bounds (j : Fin 12) :
    (∀ i : Fin 4, |dualHalf1 j i| ≤ 1) ∧
      |dualHalf1 j 0| + |dualHalf1 j 1| + |dualHalf1 j 2| + |dualHalf1 j 3| = 2 := by
  refine ⟨fun i => ?_, ?_⟩
  · fin_cases j <;> fin_cases i <;> norm_num [dualHalf1]
  · fin_cases j <;> norm_num [dualHalf1]

theorem dualVertex24_bounds (a : Fin 24) :
    (∀ i : Fin 4, |dualVertex24 a i| ≤ 1) ∧
      |dualVertex24 a 0| + |dualVertex24 a 1| + |dualVertex24 a 2| + |dualVertex24 a 3| = 2 := by
  unfold dualVertex24
  split_ifs with h
  · exact dualHalf0_bounds ⟨a.1, h⟩
  · exact dualHalf1_bounds ⟨a.1 - 12, by omega⟩

private theorem dualHalf0_norm_sq (j : Fin 12) : dot4 (dualHalf0 j) (dualHalf0 j) = 2 := by
  fin_cases j <;> norm_num [dualHalf0, dot4]

private theorem dualHalf1_norm_sq (j : Fin 12) : dot4 (dualHalf1 j) (dualHalf1 j) = 2 := by
  fin_cases j <;> norm_num [dualHalf1, dot4]

theorem dualVertex24_norm_sq (a : Fin 24) : dot4 (dualVertex24 a) (dualVertex24 a) = 2 := by
  unfold dualVertex24
  split_ifs with h
  · exact dualHalf0_norm_sq ⟨a.1, h⟩
  · exact dualHalf1_norm_sq ⟨a.1 - 12, by omega⟩

theorem dualVertex24_dot_le_two (a b : Fin 24) : dot4 (dualVertex24 a) (dualVertex24 b) ≤ 2 := by
  obtain ⟨ha, _⟩ := dualVertex24_bounds a
  obtain ⟨_, hb⟩ := dualVertex24_bounds b
  have hterm : ∀ i : Fin 4, dualVertex24 a i * dualVertex24 b i ≤ |dualVertex24 b i| := fun i => by
    calc dualVertex24 a i * dualVertex24 b i
        ≤ |dualVertex24 a i * dualVertex24 b i| := le_abs_self _
      _ = |dualVertex24 a i| * |dualVertex24 b i| := abs_mul _ _
      _ ≤ 1 * |dualVertex24 b i| := mul_le_mul_of_nonneg_right (ha i) (abs_nonneg _)
      _ = |dualVertex24 b i| := one_mul _
  unfold dot4
  linarith [hterm 0, hterm 1, hterm 2, hterm 3]

private theorem dualHalf0_injective : Function.Injective dualHalf0 := by
  intro j k h
  have ht : (dualHalf0 j 0, dualHalf0 j 1, dualHalf0 j 2, dualHalf0 j 3) =
            (dualHalf0 k 0, dualHalf0 k 1, dualHalf0 k 2, dualHalf0 k 3) := by rw [h]
  fin_cases j <;> fin_cases k <;> first | rfl | (norm_num [dualHalf0] at ht)

private theorem dualHalf1_injective : Function.Injective dualHalf1 := by
  intro j k h
  have ht : (dualHalf1 j 0, dualHalf1 j 1, dualHalf1 j 2, dualHalf1 j 3) =
            (dualHalf1 k 0, dualHalf1 k 1, dualHalf1 k 2, dualHalf1 k 3) := by rw [h]
  fin_cases j <;> fin_cases k <;> first | rfl | (norm_num [dualHalf1] at ht)

private theorem dualHalf0_ne_dualHalf1 (j k : Fin 12) : dualHalf0 j ≠ dualHalf1 k := by
  intro h
  have ht : (dualHalf0 j 0, dualHalf0 j 1, dualHalf0 j 2, dualHalf0 j 3) =
            (dualHalf1 k 0, dualHalf1 k 1, dualHalf1 k 2, dualHalf1 k 3) := by rw [h]
  fin_cases j <;> fin_cases k <;> norm_num [dualHalf0, dualHalf1] at ht

theorem dualVertex24_injective : Function.Injective dualVertex24 := by
  intro a b h
  by_cases ha : a.1 < 12 <;> by_cases hb : b.1 < 12
  · simp only [dualVertex24, ha, hb, ↓reduceDIte] at h
    have hij := dualHalf0_injective h
    exact Fin.ext (congrArg (fun x : Fin 12 => x.1) hij)
  · simp only [dualVertex24, ha, hb, ↓reduceDIte] at h
    exact False.elim (dualHalf0_ne_dualHalf1 ⟨a.1, ha⟩ ⟨b.1 - 12, by omega⟩ h)
  · simp only [dualVertex24, ha, hb, ↓reduceDIte] at h
    exact False.elim (dualHalf0_ne_dualHalf1 ⟨b.1, hb⟩ ⟨a.1 - 12, by omega⟩ h.symm)
  · simp only [dualVertex24, ha, hb, ↓reduceDIte] at h
    have hij := dualHalf1_injective h
    have hv : a.1 - 12 = b.1 - 12 := congrArg (fun x : Fin 12 => x.1) hij
    ext; omega

theorem abs_dot_axis12_le_of_dual_bounds (z : Vec4)
    (hz : ∀ i : Fin 4, |z i| ≤ 1)
    (hsum : |z 0| + |z 1| + |z 2| + |z 3| ≤ 2) (j : Fin 12) :
    |dot4 (axis12 j) z| ≤ 1 := by
  have b0 := abs_le.mp (hz 0); have b1 := abs_le.mp (hz 1)
  have b2 := abs_le.mp (hz 2); have b3 := abs_le.mp (hz 3)
  have l0 := le_abs_self (z 0); have n0 := neg_le_abs (z 0)
  have l1 := le_abs_self (z 1); have n1 := neg_le_abs (z 1)
  have l2 := le_abs_self (z 2); have n2 := neg_le_abs (z 2)
  have l3 := le_abs_self (z 3); have n3 := neg_le_abs (z 3)
  fin_cases j <;> dsimp only [axis12, dot4, v4_0, v4_1, v4_2, v4_3] <;>
    exact abs_le.mpr ⟨by linarith, by linarith⟩

theorem dualVertex24_abs_dot_vertex24 (a b : Fin 24) :
    |dot4 (dualVertex24 a) (vertex24 b)| ≤ 1 := by
  obtain ⟨h1, h2⟩ := dualVertex24_bounds a
  rw [dot4_comm]
  unfold vertex24
  split_ifs with hb
  · exact abs_dot_axis12_le_of_dual_bounds (dualVertex24 a) h1 h2.le ⟨b.1, hb⟩
  · rw [dot4_neg_left, abs_neg]
    exact abs_dot_axis12_le_of_dual_bounds (dualVertex24 a) h1 h2.le ⟨b.1 - 12, by omega⟩

theorem dual16_abs_dot_vertex24 (k : Fin 8) (a : Fin 24) :
    |dot4 (vertex24 a) (dual16 k)| ≤ 1 := by
  rw [dual16_eq_dualVertex24, dot4_comm]
  exact dualVertex24_abs_dot_vertex24 ⟨k.1, by omega⟩ a

theorem dual16_abs_dot_axis12 (k : Fin 8) (j : Fin 12) :
    |dot4 (axis12 j) (dual16 k)| ≤ 1 := by
  simpa using dual16_abs_dot_vertex24 k (posIdx j)

theorem dual16_sharp_values (k : Fin 8) (a : Fin 24) :
    (1 + dot4 (vertex24 a) (dual16 k)) / 2 = 0 ∨
    (1 + dot4 (vertex24 a) (dual16 k)) / 2 = 1 / 2 ∨
    (1 + dot4 (vertex24 a) (dual16 k)) / 2 = 1 := by
  have hax : ∀ j : Fin 12, dot4 (axis12 j) (dual16 k) = -1 ∨
      dot4 (axis12 j) (dual16 k) = 0 ∨ dot4 (axis12 j) (dual16 k) = 1 := by
    intro j
    fin_cases k <;> fin_cases j <;> norm_num [dual16, axis12, dot4]
  unfold vertex24
  split_ifs with ha
  · rcases hax ⟨a.1, ha⟩ with h | h | h <;> rw [h] <;> norm_num
  · rw [dot4_neg_left]
    rcases hax ⟨a.1 - 12, by omega⟩ with h | h | h <;> rw [h] <;> norm_num

/-! ## 2. Operational Models of the Depolarized 24-Cell Subtheory -/

/-- A probability distribution on `Fin N`. -/
def IsProbDist {N : ℕ} (p : Fin N → ℚ) : Prop :=
  (∀ i, 0 ≤ p i) ∧ ∑ i, p i = 1

/-- **Generalized Preparation-Noncontextual Ontological Model** (Spekkens 2005) of the 24-cell
subtheory at depolarizing strength `lam` on `K` ontic states. Assumes *no* measurement
noncontextuality across distinct questions or mixtures of questions. -/
structure PrepNoncontextualModel (K : ℕ) (lam : ℚ) : Prop where
  exists_model :
    ∃ (mu : Fin 24 → Fin K → ℚ) (xi : Fin 12 → Fin K → ℚ),
      (∀ a, IsProbDist (mu a)) ∧
      (∀ j ω, 0 ≤ xi j ω ∧ xi j ω ≤ 1) ∧
      (∀ (c c' : Fin 24 → ℚ), IsProbDist c → IsProbDist c' →
        (∑ a, c a • vertex24 a = ∑ a, c' a • vertex24 a) →
        ∀ ω, ∑ a, c a * mu a ω = ∑ a, c' a * mu a ω) ∧
      (∀ a j, ∑ ω, xi j ω * mu a ω = (1 + lam * dot4 (axis12 j) (vertex24 a)) / 2)

/-- **Pairwise-Equivalence Preparation-Noncontextual Model**: assumes preparation noncontextuality
*only* on equal-weight 2-state mixtures `1/2 P_a + 1/2 P_b ≃ 1/2 P_c + 1/2 P_d` (still with zero
measurement noncontextuality). -/
structure PairwisePrepNCModel (K : ℕ) (lam : ℚ) : Prop where
  exists_model :
    ∃ (mu : Fin 24 → Fin K → ℚ) (xi : Fin 12 → Fin K → ℚ),
      (∀ a, IsProbDist (mu a)) ∧
      (∀ j ω, 0 ≤ xi j ω ∧ xi j ω ≤ 1) ∧
      (∀ a b c d : Fin 24, vertex24 a + vertex24 b = vertex24 c + vertex24 d →
        ∀ ω, mu a ω + mu b ω = mu c ω + mu d ω) ∧
      (∀ a j, ∑ ω, xi j ω * mu a ω = (1 + lam * dot4 (axis12 j) (vertex24 a)) / 2)

/-- **Generalized Measurement-Noncontextual Ontological Model** (Spekkens 2005) of the 24-cell
subtheory at depolarizing strength `lam` on `K` ontic states. Assumes *no* preparation
noncontextuality across equivalent mixtures of preparations. -/
structure MeasNoncontextualModel (K : ℕ) (lam : ℚ) : Prop where
  exists_model :
    ∃ (mu : Fin 24 → Fin K → ℚ) (xi_pos xi_neg : Fin 12 → Fin K → ℚ),
      (∀ a, IsProbDist (mu a)) ∧
      (∀ j ω, 0 ≤ xi_pos j ω ∧ 0 ≤ xi_neg j ω ∧ xi_pos j ω + xi_neg j ω = 1) ∧
      (∀ (cp cn cp' cn' : Fin 12 → ℚ),
        (∀ j, 0 ≤ cp j ∧ 0 ≤ cn j ∧ 0 ≤ cp' j ∧ 0 ≤ cn' j) →
        ∑ j, (cp j + cn j) = ∑ j, (cp' j + cn' j) →
        ∑ j, (cp j - cn j) • axis12 j = ∑ j, (cp' j - cn' j) • axis12 j →
        ∀ ω, ∑ j, (cp j * xi_pos j ω + cn j * xi_neg j ω) =
             ∑ j, (cp' j * xi_pos j ω + cn' j * xi_neg j ω)) ∧
      (∀ a j, ∑ ω, xi_pos j ω * mu a ω = (1 + lam * dot4 (axis12 j) (vertex24 a)) / 2)

/-- **Universal (Preparation + Measurement) Noncontextual Ontological Model**
(Schmid–Spekkens 2021 / Selby et al. 2024 simplex-embeddable model). -/
structure UniversalNoncontextualModel (K : ℕ) (lam : ℚ) : Prop where
  exists_model :
    ∃ (mu : Fin 24 → Fin K → ℚ) (xi_pos xi_neg : Fin 12 → Fin K → ℚ),
      (∀ a, IsProbDist (mu a)) ∧
      (∀ j ω, 0 ≤ xi_pos j ω ∧ 0 ≤ xi_neg j ω ∧ xi_pos j ω + xi_neg j ω = 1) ∧
      (∀ (c c' : Fin 24 → ℚ), IsProbDist c → IsProbDist c' →
        (∑ a, c a • vertex24 a = ∑ a, c' a • vertex24 a) →
        ∀ ω, ∑ a, c a * mu a ω = ∑ a, c' a * mu a ω) ∧
      (∀ (cp cn cp' cn' : Fin 12 → ℚ),
        (∀ j, 0 ≤ cp j ∧ 0 ≤ cn j ∧ 0 ≤ cp' j ∧ 0 ≤ cn' j) →
        ∑ j, (cp j + cn j) = ∑ j, (cp' j + cn' j) →
        ∑ j, (cp j - cn j) • axis12 j = ∑ j, (cp' j - cn' j) • axis12 j →
        ∀ ω, ∑ j, (cp j * xi_pos j ω + cn j * xi_neg j ω) =
             ∑ j, (cp' j * xi_pos j ω + cn' j * xi_neg j ω)) ∧
      (∀ a j, ∑ ω, xi_pos j ω * mu a ω = (1 + lam * dot4 (axis12 j) (vertex24 a)) / 2)

/-- **Outcome-Deterministic Measurement-Noncontextual Model** (`ξ ∈ {0, 1}` on the 12 sharp questions). -/
structure OutcomeDetMeasNoncontextual (K : ℕ) : Prop where
  exists_model :
    ∃ (mu : Fin 24 → Fin K → ℚ) (xi_pos xi_neg : Fin 12 → Fin K → ℚ),
      (∀ a, IsProbDist (mu a)) ∧
      (∀ j ω, (xi_pos j ω = 0 ∨ xi_pos j ω = 1) ∧ xi_pos j ω + xi_neg j ω = 1) ∧
      (∀ (cp cn cp' cn' : Fin 12 → ℚ),
        (∀ j, 0 ≤ cp j ∧ 0 ≤ cn j ∧ 0 ≤ cp' j ∧ 0 ≤ cn' j) →
        ∑ j, (cp j + cn j) = ∑ j, (cp' j + cn' j) →
        ∑ j, (cp j - cn j) • axis12 j = ∑ j, (cp' j - cn' j) • axis12 j →
        ∀ ω, ∑ j, (cp j * xi_pos j ω + cn j * xi_neg j ω) =
             ∑ j, (cp' j * xi_pos j ω + cn' j * xi_neg j ω))

/-- **Mazurek-et-al. Regime**: ONLY the 12 pairwise antipodal preparation equivalences
`1/2 P_{+n_j} + 1/2 P_{-n_j} ≃ 1/2 P_{+e_1} + 1/2 P_{-e_1}` together with full measurement
noncontextuality of the 24-cell effect space. -/
structure AntipodalPlusMeasNCModel (K : ℕ) (lam : ℚ) : Prop where
  exists_model :
    ∃ (mu : Fin 24 → Fin K → ℚ) (xi_pos xi_neg : Fin 12 → Fin K → ℚ),
      (∀ a, IsProbDist (mu a)) ∧
      (∀ j ω, 0 ≤ xi_pos j ω ∧ 0 ≤ xi_neg j ω ∧ xi_pos j ω + xi_neg j ω = 1) ∧
      (∀ j : Fin 12, ∀ ω, mu (posIdx j) ω + mu (negIdx j) ω = mu (posIdx 0) ω + mu (negIdx 0) ω) ∧
      (∀ (cp cn cp' cn' : Fin 12 → ℚ),
        (∀ j, 0 ≤ cp j ∧ 0 ≤ cn j ∧ 0 ≤ cp' j ∧ 0 ≤ cn' j) →
        ∑ j, (cp j + cn j) = ∑ j, (cp' j + cn' j) →
        ∑ j, (cp j - cn j) • axis12 j = ∑ j, (cp' j - cn' j) • axis12 j →
        ∀ ω, ∑ j, (cp j * xi_pos j ω + cn j * xi_neg j ω) =
             ∑ j, (cp' j * xi_pos j ω + cn' j * xi_neg j ω)) ∧
      (∀ a j, ∑ ω, xi_pos j ω * mu a ω = (1 + lam * dot4 (axis12 j) (vertex24 a)) / 2)

theorem UniversalNoncontextualModel.toPrep {K : ℕ} {lam : ℚ}
    (h : UniversalNoncontextualModel K lam) : PrepNoncontextualModel K lam := by
  obtain ⟨mu, xp, xn, hmu, hxi, hpnc, _, hrep⟩ := h.exists_model
  refine ⟨⟨mu, xp, hmu, fun j ω => ⟨(hxi j ω).1, ?_⟩, hpnc, hrep⟩⟩
  linarith [(hxi j ω).2.1, (hxi j ω).2.2]

theorem UniversalNoncontextualModel.toMeas {K : ℕ} {lam : ℚ}
    (h : UniversalNoncontextualModel K lam) : MeasNoncontextualModel K lam := by
  obtain ⟨mu, xp, xn, hmu, hxi, _, hmnc, hrep⟩ := h.exists_model
  exact ⟨⟨mu, xp, xn, hmu, hxi, hmnc, hrep⟩⟩

theorem PrepNoncontextualModel.toPairwise {K : ℕ} {lam : ℚ}
    (h : PrepNoncontextualModel K lam) : PairwisePrepNCModel K lam := by
  obtain ⟨mu, xi, hmu, hxi, hpnc, hrep⟩ := h.exists_model
  refine ⟨⟨mu, xi, hmu, hxi, fun a b c d habcd ω => ?_, hrep⟩⟩
  let wL : Fin 24 → ℚ := fun x => (if x = a then 1/2 else 0) + (if x = b then 1/2 else 0)
  let wR : Fin 24 → ℚ := fun x => (if x = c then 1/2 else 0) + (if x = d then 1/2 else 0)
  have hwL : IsProbDist wL := by
    refine ⟨fun x => by dsimp [wL]; split_ifs <;> norm_num, ?_⟩
    simp [wL, Finset.sum_add_distrib]
    norm_num
  have hwR : IsProbDist wR := by
    refine ⟨fun x => by dsimp [wR]; split_ifs <;> norm_num, ?_⟩
    simp [wR, Finset.sum_add_distrib]
    norm_num
  have hvec : ∑ x, wL x • vertex24 x = ∑ x, wR x • vertex24 x := by
    ext i
    simp only [wL, wR, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, add_mul,
      Finset.sum_add_distrib, ite_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]
    have hi := congrFun habcd i
    simp only [Pi.add_apply] at hi
    linarith
  have heq := hpnc wL wR hwL hwR hvec ω
  simp only [wL, wR, add_mul, Finset.sum_add_distrib, ite_mul, zero_mul,
    Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte] at heq
  linarith

/-! ## 3. Core 12-Axis Dual-Norm Inequality `∑_{j=1}^{12} |n_j · m| ≤ 6 ν` -/

/-- Sum of `|n_j · m|` over the 12 canonical axes of the 24-cell. -/
def l1Axes (m0 m1 m2 m3 : ℚ) : ℚ :=
  |m0| + |m1| + |m2| + |m3| +
    (|m0 + m1 + m2 + m3| + |m0 + m1 + m2 - m3| +
     |m0 + m1 - m2 + m3| + |m0 + m1 - m2 - m3| +
     |m0 - m1 + m2 + m3| + |m0 - m1 + m2 - m3| +
     |m0 - m1 - m2 + m3| + |m0 - m1 - m2 - m3|) / 2

theorem sum_abs_axis12_eq_l1Axes (m : Vec4) :
    ∑ j : Fin 12, |dot4 (axis12 j) m| = l1Axes (m 0) (m 1) (m 2) (m 3) := by
  rw [sum_fin12]
  simp only [axis12, dot4, v4_0, v4_1, v4_2, v4_3, l1Axes, one_mul, zero_mul, add_zero, zero_add]
  have hhalf : ∀ x : ℚ, |(1 / 2 : ℚ) * x| = |x| / 2 := fun x => by
    rw [abs_mul, show |(1 / 2 : ℚ)| = 1 / 2 by norm_num]; ring
  have e4 : (1/2) * m 0 + (1/2) * m 1 + (1/2) * m 2 + (1/2) * m 3 = (1/2) * (m 0 + m 1 + m 2 + m 3) := by ring
  have e5 : (1/2) * m 0 + (1/2) * m 1 + (-1/2) * m 2 + (-1/2) * m 3 = (1/2) * (m 0 + m 1 - m 2 - m 3) := by ring
  have e6 : (1/2) * m 0 + (-1/2) * m 1 + (1/2) * m 2 + (-1/2) * m 3 = (1/2) * (m 0 - m 1 + m 2 - m 3) := by ring
  have e7 : (1/2) * m 0 + (-1/2) * m 1 + (-1/2) * m 2 + (1/2) * m 3 = (1/2) * (m 0 - m 1 - m 2 + m 3) := by ring
  have e8 : (1/2) * m 0 + (1/2) * m 1 + (1/2) * m 2 + (-1/2) * m 3 = (1/2) * (m 0 + m 1 + m 2 - m 3) := by ring
  have e9 : (1/2) * m 0 + (1/2) * m 1 + (-1/2) * m 2 + (1/2) * m 3 = (1/2) * (m 0 + m 1 - m 2 + m 3) := by ring
  have e10 : (1/2) * m 0 + (-1/2) * m 1 + (1/2) * m 2 + (1/2) * m 3 = (1/2) * (m 0 - m 1 + m 2 + m 3) := by ring
  have e11 : (1/2) * m 0 + (-1/2) * m 1 + (-1/2) * m 2 + (-1/2) * m 3 = (1/2) * (m 0 - m 1 - m 2 - m 3) := by ring
  rw [e4, e5, e6, e7, e8, e9, e10, e11, hhalf, hhalf, hhalf, hhalf, hhalf, hhalf, hhalf, hhalf]
  ring

private theorem l1Axes_neg0 (a b c d : ℚ) : l1Axes (-a) b c d = l1Axes a b c d := by
  unfold l1Axes
  rw [abs_neg,
    show |-a + b + c + d| = |a - b - c - d| by rw [← abs_neg]; ring_nf,
    show |-a + b + c - d| = |a - b - c + d| by rw [← abs_neg]; ring_nf,
    show |-a + b - c + d| = |a - b + c - d| by rw [← abs_neg]; ring_nf,
    show |-a + b - c - d| = |a - b + c + d| by rw [← abs_neg]; ring_nf,
    show |-a - b + c + d| = |a + b - c - d| by rw [← abs_neg]; ring_nf,
    show |-a - b + c - d| = |a + b - c + d| by rw [← abs_neg]; ring_nf,
    show |-a - b - c + d| = |a + b + c - d| by rw [← abs_neg]; ring_nf,
    show |-a - b - c - d| = |a + b + c + d| by rw [← abs_neg]; ring_nf]
  ring

private theorem l1Axes_neg1 (a b c d : ℚ) : l1Axes a (-b) c d = l1Axes a b c d := by
  unfold l1Axes
  rw [abs_neg,
    show |a + -b + c + d| = |a - b + c + d| by ring_nf,
    show |a + -b + c - d| = |a - b + c - d| by ring_nf,
    show |a + -b - c + d| = |a - b - c + d| by ring_nf,
    show |a + -b - c - d| = |a - b - c - d| by ring_nf,
    show |a - -b + c + d| = |a + b + c + d| by ring_nf,
    show |a - -b + c - d| = |a + b + c - d| by ring_nf,
    show |a - -b - c + d| = |a + b - c + d| by ring_nf,
    show |a - -b - c - d| = |a + b - c - d| by ring_nf]
  ring

private theorem l1Axes_neg2 (a b c d : ℚ) : l1Axes a b (-c) d = l1Axes a b c d := by
  unfold l1Axes
  rw [abs_neg,
    show |a + b + -c + d| = |a + b - c + d| by ring_nf,
    show |a + b + -c - d| = |a + b - c - d| by ring_nf,
    show |a + b - -c + d| = |a + b + c + d| by ring_nf,
    show |a + b - -c - d| = |a + b + c - d| by ring_nf,
    show |a - b + -c + d| = |a - b - c + d| by ring_nf,
    show |a - b + -c - d| = |a - b - c - d| by ring_nf,
    show |a - b - -c + d| = |a - b + c + d| by ring_nf,
    show |a - b - -c - d| = |a - b + c - d| by ring_nf]
  ring

private theorem l1Axes_neg3 (a b c d : ℚ) : l1Axes a b c (-d) = l1Axes a b c d := by
  unfold l1Axes
  rw [abs_neg,
    show |a + b + c + -d| = |a + b + c - d| by ring_nf,
    show |a + b + c - -d| = |a + b + c + d| by ring_nf,
    show |a + b - c + -d| = |a + b - c - d| by ring_nf,
    show |a + b - c - -d| = |a + b - c + d| by ring_nf,
    show |a - b + c + -d| = |a - b + c - d| by ring_nf,
    show |a - b + c - -d| = |a - b + c + d| by ring_nf,
    show |a - b - c + -d| = |a - b - c - d| by ring_nf,
    show |a - b - c - -d| = |a - b - c + d| by ring_nf]
  ring

private theorem l1Axes_abs (a b c d : ℚ) : l1Axes |a| |b| |c| |d| = l1Axes a b c d := by
  rcases abs_choice a with ha | ha <;> rw [ha] <;>
  rcases abs_choice b with hb | hb <;> rw [hb] <;>
  rcases abs_choice c with hc | hc <;> rw [hc] <;>
  rcases abs_choice d with hd | hd <;> rw [hd] <;>
  simp only [l1Axes_neg0, l1Axes_neg1, l1Axes_neg2, l1Axes_neg3]

private theorem l1Axes_swap01 (a b c d : ℚ) : l1Axes b a c d = l1Axes a b c d := by
  unfold l1Axes
  rw [show |b + a + c + d| = |a + b + c + d| by ring_nf,
      show |b + a + c - d| = |a + b + c - d| by ring_nf,
      show |b + a - c + d| = |a + b - c + d| by ring_nf,
      show |b + a - c - d| = |a + b - c - d| by ring_nf,
      show |b - a + c + d| = |a - b - c - d| by rw [← abs_neg]; ring_nf,
      show |b - a + c - d| = |a - b - c + d| by rw [← abs_neg]; ring_nf,
      show |b - a - c + d| = |a - b + c - d| by rw [← abs_neg]; ring_nf,
      show |b - a - c - d| = |a - b + c + d| by rw [← abs_neg]; ring_nf]
  ring

private theorem l1Axes_swap12 (a b c d : ℚ) : l1Axes a c b d = l1Axes a b c d := by
  unfold l1Axes
  rw [show |a + c + b + d| = |a + b + c + d| by ring_nf,
      show |a + c + b - d| = |a + b + c - d| by ring_nf,
      show |a + c - b + d| = |a - b + c + d| by ring_nf,
      show |a + c - b - d| = |a - b + c - d| by ring_nf,
      show |a - c + b + d| = |a + b - c + d| by ring_nf,
      show |a - c + b - d| = |a + b - c - d| by ring_nf,
      show |a - c - b + d| = |a - b - c + d| by ring_nf,
      show |a - c - b - d| = |a - b - c - d| by ring_nf]
  ring

private theorem l1Axes_swap23 (a b c d : ℚ) : l1Axes a b d c = l1Axes a b c d := by
  unfold l1Axes
  rw [show |a + b + d + c| = |a + b + c + d| by ring_nf,
      show |a + b + d - c| = |a + b - c + d| by ring_nf,
      show |a + b - d + c| = |a + b + c - d| by ring_nf,
      show |a + b - d - c| = |a + b - c - d| by ring_nf,
      show |a - b + d + c| = |a - b + c + d| by ring_nf,
      show |a - b + d - c| = |a - b - c + d| by ring_nf,
      show |a - b - d + c| = |a - b + c - d| by ring_nf,
      show |a - b - d - c| = |a - b - c - d| by ring_nf]
  ring

private theorem l1Axes_swap02 (a b c d : ℚ) : l1Axes c b a d = l1Axes a b c d := by
  calc l1Axes c b a d = l1Axes b c a d := l1Axes_swap01 b c a d
    _ = l1Axes b a c d := l1Axes_swap12 b a c d
    _ = l1Axes a b c d := l1Axes_swap01 a b c d

private theorem l1Axes_swap13 (a b c d : ℚ) : l1Axes a d c b = l1Axes a b c d := by
  calc l1Axes a d c b = l1Axes a c d b := l1Axes_swap12 a c d b
    _ = l1Axes a c b d := l1Axes_swap23 a c b d
    _ = l1Axes a b c d := l1Axes_swap12 a b c d

private theorem l1Axes_sorted_le (a b c d ν : ℚ)
    (hd : 0 ≤ d) (hdc : d ≤ c) (hcb : c ≤ b) (hba : b ≤ a)
    (ha : a ≤ ν) (hsum : a + b + c + d ≤ 2 * ν) :
    l1Axes a b c d ≤ 6 * ν := by
  unfold l1Axes
  rw [abs_of_nonneg (by linarith), abs_of_nonneg (by linarith),
      abs_of_nonneg (by linarith), abs_of_nonneg (by linarith),
      abs_of_nonneg (by linarith : 0 ≤ a + b + c + d),
      abs_of_nonneg (by linarith : 0 ≤ a + b + c - d),
      abs_of_nonneg (by linarith : 0 ≤ a + b - c + d),
      abs_of_nonneg (by linarith : 0 ≤ a + b - c - d),
      abs_of_nonneg (by linarith : 0 ≤ a - b + c + d),
      abs_of_nonneg (by linarith : 0 ≤ a - b + c - d)]
  rcases le_or_gt 0 (a - b - c + d) with h1 | h1 <;>
    rcases le_or_gt 0 (a - b - c - d) with h2 | h2
  · rw [abs_of_nonneg h1, abs_of_nonneg h2]; linarith
  · rw [abs_of_nonneg h1, abs_of_neg h2]; linarith
  · rw [abs_of_neg h1, abs_of_nonneg h2]; linarith
  · rw [abs_of_neg h1, abs_of_neg h2]; linarith

private theorem l1Axes_step5 (a b c d ν : ℚ)
    (hd0 : 0 ≤ d) (hdc : d ≤ c) (hca : c ≤ a) (hdb : d ≤ b) (hba : b ≤ a)
    (ha : a ≤ ν) (hsum : a + b + c + d ≤ 2 * ν) :
    l1Axes a b c d ≤ 6 * ν := by
  rcases le_total c b with hcb | hbc
  · exact l1Axes_sorted_le a b c d ν hd0 hdc hcb hba ha hsum
  · rw [← l1Axes_swap12]
    exact l1Axes_sorted_le a c b d ν hd0 hdb hbc hca ha (by linarith)

private theorem l1Axes_step4 (a b c d ν : ℚ)
    (hb0 : 0 ≤ b) (hd0 : 0 ≤ d) (hba : b ≤ a) (hdc : d ≤ c) (hca : c ≤ a)
    (ha : a ≤ ν) (hsum : a + b + c + d ≤ 2 * ν) :
    l1Axes a b c d ≤ 6 * ν := by
  rcases le_total d b with hdb | hbd
  · exact l1Axes_step5 a b c d ν hd0 hdc hca hdb hba ha hsum
  · rw [← l1Axes_swap13]
    exact l1Axes_step5 a d c b ν hb0 (le_trans hbd hdc) hca hbd (le_trans hdc hca) ha (by linarith)

private theorem l1Axes_step3 (a b c d ν : ℚ)
    (hb0 : 0 ≤ b) (hd0 : 0 ≤ d) (hba : b ≤ a) (hdc : d ≤ c)
    (ha : a ≤ ν) (hc : c ≤ ν) (hsum : a + b + c + d ≤ 2 * ν) :
    l1Axes a b c d ≤ 6 * ν := by
  rcases le_total c a with hca | hac
  · exact l1Axes_step4 a b c d ν hb0 hd0 hba hdc hca ha hsum
  · rw [← l1Axes_swap02 a b c d, ← l1Axes_swap13 c b a d]
    exact l1Axes_step4 c d a b ν hd0 hb0 hdc hba hac hc (by linarith)

private theorem l1Axes_step2 (a b c d ν : ℚ)
    (hb0 : 0 ≤ b) (hc0 : 0 ≤ c) (hd0 : 0 ≤ d) (hba : b ≤ a)
    (ha : a ≤ ν) (hc : c ≤ ν) (hd : d ≤ ν) (hsum : a + b + c + d ≤ 2 * ν) :
    l1Axes a b c d ≤ 6 * ν := by
  rcases le_total d c with hdc | hcd
  · exact l1Axes_step3 a b c d ν hb0 hd0 hba hdc ha hc hsum
  · rw [← l1Axes_swap23]
    exact l1Axes_step3 a b d c ν hb0 hc0 hba hcd ha hd (by linarith)

private theorem l1Axes_nonneg_le (a b c d ν : ℚ)
    (ha0 : 0 ≤ a) (hb0 : 0 ≤ b) (hc0 : 0 ≤ c) (hd0 : 0 ≤ d)
    (ha : a ≤ ν) (hb : b ≤ ν) (hc : c ≤ ν) (hd : d ≤ ν)
    (hsum : a + b + c + d ≤ 2 * ν) :
    l1Axes a b c d ≤ 6 * ν := by
  rcases le_total b a with hba | hab
  · exact l1Axes_step2 a b c d ν hb0 hc0 hd0 hba ha hc hd hsum
  · rw [← l1Axes_swap01]
    exact l1Axes_step2 b a c d ν ha0 hc0 hd0 hab hb hc hd (by linarith)

/-- **12-Axis Polar Dual Bound**: Any `m ∈ ℚ⁴` satisfying `|m_i| ≤ ν` and `∑_i |m_i| ≤ 2ν`
satisfies `∑_{j=0}^{11} |axis12 j · m| ≤ 6ν`. -/
theorem sum_abs_axis12_le_six (m : Vec4) (ν : ℚ)
    (h0 : |m 0| ≤ ν) (h1 : |m 1| ≤ ν) (h2 : |m 2| ≤ ν) (h3 : |m 3| ≤ ν)
    (hsum : |m 0| + |m 1| + |m 2| + |m 3| ≤ 2 * ν) :
    ∑ j : Fin 12, |dot4 (axis12 j) m| ≤ 6 * ν := by
  rw [sum_abs_axis12_eq_l1Axes, ← l1Axes_abs]
  exact l1Axes_nonneg_le |m 0| |m 1| |m 2| |m 3| ν
    (abs_nonneg _) (abs_nonneg _) (abs_nonneg _) (abs_nonneg _) h0 h1 h2 h3 hsum

/-! ## 4. Necessity: Pairwise Preparation Noncontextuality Alone Forces `λ ≤ 1/2` -/

private theorem mu_linear_of_pairwise {K : ℕ} {mu : Fin 24 → Fin K → ℚ}
    (hpw : ∀ a b c d : Fin 24, vertex24 a + vertex24 b = vertex24 c + vertex24 d →
      ∀ ω, mu a ω + mu b ω = mu c ω + mu d ω)
    (ω : Fin K) (j : Fin 12) :
    let p := (mu (posIdx 0) ω + mu (negIdx 0) ω) / 2
    let m : Vec4 := fun i =>
      (mu (posIdx ⟨i.1, by omega⟩) ω - mu (negIdx ⟨i.1, by omega⟩) ω) / 2
    mu (posIdx j) ω = p + dot4 (axis12 j) m ∧
    mu (negIdx j) ω = p - dot4 (axis12 j) m := by
  set p : ℚ := (mu (posIdx 0) ω + mu (negIdx 0) ω) / 2
  set m : Vec4 := fun i =>
    (mu (posIdx ⟨i.1, by omega⟩) ω - mu (negIdx ⟨i.1, by omega⟩) ω) / 2
  have hant : ∀ k : Fin 12, mu (posIdx k) ω + mu (negIdx k) ω = 2 * p := fun k => by
    have h := hpw (posIdx k) (negIdx k) (posIdx 0) (negIdx 0) (by
      ext i; simp [vertex24_pos, vertex24_neg]) ω
    dsimp [p]; linarith
  have eqv (a b c d : Fin 24)
      (h : ∀ i : Fin 4, vertex24 a i + vertex24 b i = vertex24 c i + vertex24 d i) :
      mu a ω + mu b ω = mu c ω + mu d ω :=
    hpw a b c d (funext h) ω
  have hA0 : mu (posIdx 0) ω = p + m 0 ∧ mu (negIdx 0) ω = p - m 0 := by
    have := hant 0; have : m 0 = (mu (posIdx 0) ω - mu (negIdx 0) ω) / 2 := rfl
    constructor <;> linarith
  have hA1 : mu (posIdx 1) ω = p + m 1 ∧ mu (negIdx 1) ω = p - m 1 := by
    have := hant 1; have : m 1 = (mu (posIdx 1) ω - mu (negIdx 1) ω) / 2 := rfl
    constructor <;> linarith
  have hA2 : mu (posIdx 2) ω = p + m 2 ∧ mu (negIdx 2) ω = p - m 2 := by
    have := hant 2; have : m 2 = (mu (posIdx 2) ω - mu (negIdx 2) ω) / 2 := rfl
    constructor <;> linarith
  have hA3 : mu (posIdx 3) ω = p + m 3 ∧ mu (negIdx 3) ω = p - m 3 := by
    have := hant 3; have : m 3 = (mu (posIdx 3) ω - mu (negIdx 3) ω) / 2 := rfl
    constructor <;> linarith
  fin_cases j
  · change mu (posIdx 0) ω = p + dot4 (axis12 0) m ∧ mu (negIdx 0) ω = p - dot4 (axis12 0) m
    have hd : dot4 (axis12 0) m = m 0 := by simp [axis12, dot4]
    rw [hd]; exact hA0
  · change mu (posIdx 1) ω = p + dot4 (axis12 1) m ∧ mu (negIdx 1) ω = p - dot4 (axis12 1) m
    have hd : dot4 (axis12 1) m = m 1 := by simp [axis12, dot4]
    rw [hd]; exact hA1
  · change mu (posIdx 2) ω = p + dot4 (axis12 2) m ∧ mu (negIdx 2) ω = p - dot4 (axis12 2) m
    have hd : dot4 (axis12 2) m = m 2 := by simp [axis12, dot4]
    rw [hd]; exact hA2
  · change mu (posIdx 3) ω = p + dot4 (axis12 3) m ∧ mu (negIdx 3) ω = p - dot4 (axis12 3) m
    have hd : dot4 (axis12 3) m = m 3 := by simp [axis12, dot4]
    rw [hd]; exact hA3
  · change mu (posIdx 4) ω = p + dot4 (axis12 4) m ∧ mu (negIdx 4) ω = p - dot4 (axis12 4) m
    have e1 := eqv (posIdx 4) (posIdx 5) (posIdx 0) (posIdx 1) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have e2 := eqv (posIdx 4) (posIdx 6) (posIdx 0) (posIdx 2) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have e3 := eqv (posIdx 5) (posIdx 6) (posIdx 0) (negIdx 3) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have hd : dot4 (axis12 4) m = (m 0 + m 1 + m 2 + m 3) / 2 := by simp [axis12, dot4]; ring
    rw [hd]; have := hant 4; constructor <;> linarith
  · change mu (posIdx 5) ω = p + dot4 (axis12 5) m ∧ mu (negIdx 5) ω = p - dot4 (axis12 5) m
    have e1 := eqv (posIdx 5) (posIdx 4) (posIdx 0) (posIdx 1) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have e2 := eqv (posIdx 5) (posIdx 7) (posIdx 0) (negIdx 2) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have e3 := eqv (posIdx 4) (posIdx 7) (posIdx 0) (posIdx 3) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have hd : dot4 (axis12 5) m = (m 0 + m 1 - m 2 - m 3) / 2 := by simp [axis12, dot4]; ring
    rw [hd]; have := hant 5; constructor <;> linarith
  · change mu (posIdx 6) ω = p + dot4 (axis12 6) m ∧ mu (negIdx 6) ω = p - dot4 (axis12 6) m
    have e1 := eqv (posIdx 6) (posIdx 7) (posIdx 0) (negIdx 1) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have e2 := eqv (posIdx 6) (posIdx 4) (posIdx 0) (posIdx 2) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have e3 := eqv (posIdx 7) (posIdx 4) (posIdx 0) (posIdx 3) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have hd : dot4 (axis12 6) m = (m 0 - m 1 + m 2 - m 3) / 2 := by simp [axis12, dot4]; ring
    rw [hd]; have := hant 6; constructor <;> linarith
  · change mu (posIdx 7) ω = p + dot4 (axis12 7) m ∧ mu (negIdx 7) ω = p - dot4 (axis12 7) m
    have e1 := eqv (posIdx 7) (posIdx 6) (posIdx 0) (negIdx 1) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have e2 := eqv (posIdx 7) (posIdx 5) (posIdx 0) (negIdx 2) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have e3 := eqv (posIdx 6) (posIdx 5) (posIdx 0) (negIdx 3) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have hd : dot4 (axis12 7) m = (m 0 - m 1 - m 2 + m 3) / 2 := by simp [axis12, dot4]; ring
    rw [hd]; have := hant 7; constructor <;> linarith
  · change mu (posIdx 8) ω = p + dot4 (axis12 8) m ∧ mu (negIdx 8) ω = p - dot4 (axis12 8) m
    have e1 := eqv (posIdx 8) (posIdx 9) (posIdx 0) (posIdx 1) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have e2 := eqv (posIdx 8) (posIdx 10) (posIdx 0) (posIdx 2) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have e3 := eqv (posIdx 9) (posIdx 10) (posIdx 0) (posIdx 3) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have hd : dot4 (axis12 8) m = (m 0 + m 1 + m 2 - m 3) / 2 := by simp [axis12, dot4]; ring
    rw [hd]; have := hant 8; constructor <;> linarith
  · change mu (posIdx 9) ω = p + dot4 (axis12 9) m ∧ mu (negIdx 9) ω = p - dot4 (axis12 9) m
    have e1 := eqv (posIdx 9) (posIdx 8) (posIdx 0) (posIdx 1) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have e2 := eqv (posIdx 9) (posIdx 11) (posIdx 0) (negIdx 2) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have e3 := eqv (posIdx 8) (posIdx 11) (posIdx 0) (negIdx 3) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have hd : dot4 (axis12 9) m = (m 0 + m 1 - m 2 + m 3) / 2 := by simp [axis12, dot4]; ring
    rw [hd]; have := hant 9; constructor <;> linarith
  · change mu (posIdx 10) ω = p + dot4 (axis12 10) m ∧ mu (negIdx 10) ω = p - dot4 (axis12 10) m
    have e1 := eqv (posIdx 10) (posIdx 11) (posIdx 0) (negIdx 1) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have e2 := eqv (posIdx 10) (posIdx 8) (posIdx 0) (posIdx 2) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have e3 := eqv (posIdx 11) (posIdx 8) (posIdx 0) (negIdx 3) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have hd : dot4 (axis12 10) m = (m 0 - m 1 + m 2 + m 3) / 2 := by simp [axis12, dot4]; ring
    rw [hd]; have := hant 10; constructor <;> linarith
  · change mu (posIdx 11) ω = p + dot4 (axis12 11) m ∧ mu (negIdx 11) ω = p - dot4 (axis12 11) m
    have e1 := eqv (posIdx 11) (posIdx 10) (posIdx 0) (negIdx 1) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have e2 := eqv (posIdx 11) (posIdx 9) (posIdx 0) (negIdx 2) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have e3 := eqv (posIdx 10) (posIdx 9) (posIdx 0) (posIdx 3) (fun i => by fin_cases i <;> norm_num [posIdx, negIdx, vertex24, axis12])
    have hd : dot4 (axis12 11) m = (m 0 - m 1 - m 2 - m 3) / 2 := by simp [axis12, dot4]; ring
    rw [hd]; have := hant 11; constructor <;> linarith

private theorem dual_polytope_bounds_of_axis12 (m : Vec4) (ν : ℚ)
    (h : ∀ j : Fin 12, |dot4 (axis12 j) m| ≤ ν) :
    |m 0| ≤ ν ∧ |m 1| ≤ ν ∧ |m 2| ≤ ν ∧ |m 3| ≤ ν ∧
      |m 0| + |m 1| + |m 2| + |m 3| ≤ 2 * ν := by
  have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3
  have h4 := h 4; have h5 := h 5; have h6 := h 6; have h7 := h 7
  have h8 := h 8; have h9 := h 9; have h10 := h 10; have h11 := h 11
  simp only [axis12, dot4, v4_0, v4_1, v4_2, v4_3, one_mul, zero_mul, add_zero, zero_add] at h0 h1 h2 h3 h4 h5 h6 h7 h8 h9 h10 h11
  refine ⟨h0, h1, h2, h3, ?_⟩
  rcases abs_choice (m 0) with s0 | s0 <;>
  rcases abs_choice (m 1) with s1 | s1 <;>
  rcases abs_choice (m 2) with s2 | s2 <;>
  rcases abs_choice (m 3) with s3 | s3 <;>
  rw [s0, s1, s2, s3]
  · linarith [(abs_le.mp h4).2]
  · linarith [(abs_le.mp h8).2]
  · linarith [(abs_le.mp h9).2]
  · linarith [(abs_le.mp h5).2]
  · linarith [(abs_le.mp h10).2]
  · linarith [(abs_le.mp h6).2]
  · linarith [(abs_le.mp h7).2]
  · linarith [(abs_le.mp h11).2]
  · linarith [(abs_le.mp h11).1]
  · linarith [(abs_le.mp h7).1]
  · linarith [(abs_le.mp h6).1]
  · linarith [(abs_le.mp h10).1]
  · linarith [(abs_le.mp h5).1]
  · linarith [(abs_le.mp h9).1]
  · linarith [(abs_le.mp h8).1]
  · linarith [(abs_le.mp h4).1]

/-- **Main Necessity Theorem (Pairwise Preparation Equivalences Only)**:
Even if preparation noncontextuality is imposed *only* on 2-state equal-weight operational
equivalences (and with *zero* measurement noncontextuality), any ontological model of the
depolarized 24-cell subtheory satisfies `λ ≤ 1/2`. -/
theorem pairwise_prep_noncontextual_le_half (K : ℕ) (lam : ℚ)
    (h : PairwisePrepNCModel K lam) : lam ≤ 1 / 2 := by
  obtain ⟨mu, xi, hmu, hxi, hpw, hrep⟩ := h.exists_model
  let p : Fin K → ℚ := fun ω => (mu (posIdx 0) ω + mu (negIdx 0) ω) / 2
  let m : Fin K → Vec4 := fun ω i =>
    (mu (posIdx ⟨i.1, by omega⟩) ω - mu (negIdx ⟨i.1, by omega⟩) ω) / 2
  have hlin : ∀ ω (j : Fin 12), mu (posIdx j) ω = p ω + dot4 (axis12 j) (m ω) ∧
      mu (negIdx j) ω = p ω - dot4 (axis12 j) (m ω) := fun ω j => mu_linear_of_pairwise hpw ω j
  have hp_sum : ∑ ω, p ω = 1 := by
    dsimp [p]
    rw [← Finset.sum_div, Finset.sum_add_distrib, (hmu (posIdx 0)).2, (hmu (negIdx 0)).2]
    norm_num
  have haxis_le_p : ∀ ω (j : Fin 12), |dot4 (axis12 j) (m ω)| ≤ p ω := by
    intro ω j
    have hp0 := (hmu (posIdx j)).1 ω
    have hn0 := (hmu (negIdx j)).1 ω
    rw [(hlin ω j).1] at hp0
    rw [(hlin ω j).2] at hn0
    exact abs_le.mpr ⟨by linarith, by linarith⟩
  have hl1_ω : ∀ ω, ∑ j : Fin 12, |dot4 (axis12 j) (m ω)| ≤ 6 * p ω := by
    intro ω
    obtain ⟨b0, b1, b2, b3, bsum⟩ := dual_polytope_bounds_of_axis12 (m ω) (p ω) (haxis_le_p ω)
    exact sum_abs_axis12_le_six (m ω) (p ω) b0 b1 b2 b3 bsum
  have hcorr_j : ∀ j : Fin 12, ∑ ω, (2 * xi j ω - 1) * dot4 (axis12 j) (m ω) = lam := by
    intro j
    have hpj := hrep (posIdx j) j
    have hnj := hrep (negIdx j) j
    rw [vertex24_pos, axis12_norm_sq] at hpj
    rw [vertex24_neg, dot4_neg_right, axis12_norm_sq] at hnj
    have hdiff_zero : ∑ ω, dot4 (axis12 j) (m ω) = 0 := by
      have : ∀ ω, dot4 (axis12 j) (m ω) = (mu (posIdx j) ω - mu (negIdx j) ω) / 2 := fun ω => by
        linarith [(hlin ω j).1, (hlin ω j).2]
      simp_rw [this, ← Finset.sum_div, Finset.sum_sub_distrib, (hmu (posIdx j)).2, (hmu (negIdx j)).2]
      norm_num
    have hterm : ∀ ω, (2 * xi j ω - 1) * dot4 (axis12 j) (m ω) =
        xi j ω * mu (posIdx j) ω - xi j ω * mu (negIdx j) ω - dot4 (axis12 j) (m ω) := fun ω => by
      rw [(hlin ω j).1, (hlin ω j).2]; ring
    simp_rw [hterm, Finset.sum_sub_distrib, hpj, hnj, hdiff_zero]
    ring
  have h12 : 12 * lam ≤ 6 := by
    have hsum12 : ∑ _j : Fin 12, lam = 12 * lam := by
      rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; ring
    rw [← hsum12]
    have hrew : (∑ j : Fin 12, lam) =
        ∑ j : Fin 12, ∑ ω, (2 * xi j ω - 1) * dot4 (axis12 j) (m ω) :=
      Finset.sum_congr rfl fun j _ => (hcorr_j j).symm
    rw [hrew, Finset.sum_comm]
    calc ∑ ω, ∑ j : Fin 12, (2 * xi j ω - 1) * dot4 (axis12 j) (m ω)
        ≤ ∑ ω, ∑ j : Fin 12, |dot4 (axis12 j) (m ω)| := by
          refine Finset.sum_le_sum fun ω _ => Finset.sum_le_sum fun j _ => ?_
          have hq : |2 * xi j ω - 1| ≤ 1 :=
            abs_le.mpr ⟨by linarith [(hxi j ω).1], by linarith [(hxi j ω).2]⟩
          calc (2 * xi j ω - 1) * dot4 (axis12 j) (m ω)
              ≤ |(2 * xi j ω - 1) * dot4 (axis12 j) (m ω)| := le_abs_self _
            _ = |2 * xi j ω - 1| * |dot4 (axis12 j) (m ω)| := abs_mul _ _
            _ ≤ 1 * |dot4 (axis12 j) (m ω)| :=
                mul_le_mul_of_nonneg_right hq (abs_nonneg _)
            _ = |dot4 (axis12 j) (m ω)| := one_mul _
      _ ≤ ∑ ω, 6 * p ω := Finset.sum_le_sum fun ω _ => hl1_ω ω
      _ = 6 * ∑ ω, p ω := (Finset.mul_sum _ _ _).symm
      _ = 6 := by rw [hp_sum]; ring
  linarith

/-- **Preparation Noncontextuality Threshold Upper Bound (`λ ≤ 1/2`)**:
Any preparation-noncontextual ontological model of the depolarized 24-cell subtheory has `λ ≤ 1/2`. -/
theorem prep_noncontextual_le_half (K : ℕ) (lam : ℚ)
    (h : PrepNoncontextualModel K lam) : lam ≤ 1 / 2 :=
  pairwise_prep_noncontextual_le_half K lam h.toPairwise

/-- **Strict Reduction Below the Isolated Hexagon Threshold `2/3`**:
At `λ = 2/3` (where the isolated regular hexagon is noncontextual), the 24-cell subtheory is
strictly preparation contextual. -/
theorem strictly_lowers_hexagon_threshold :
    (1 / 2 : ℚ) < 2 / 3 ∧ ¬ ∃ K, PrepNoncontextualModel K (2 / 3) := by
  refine ⟨by norm_num, ?_⟩
  rintro ⟨K, hK⟩
  have hle := prep_noncontextual_le_half K (2 / 3) hK
  norm_num at hle

/-! ## 5. Linear Effect Representation for Measurement Noncontextuality -/

private theorem xi_linear_of_meas_nc {K : ℕ} {xi_pos xi_neg : Fin 12 → Fin K → ℚ}
    (hxi : ∀ j ω, 0 ≤ xi_pos j ω ∧ 0 ≤ xi_neg j ω ∧ xi_pos j ω + xi_neg j ω = 1)
    (hmnc : ∀ (cp cn cp' cn' : Fin 12 → ℚ),
      (∀ j, 0 ≤ cp j ∧ 0 ≤ cn j ∧ 0 ≤ cp' j ∧ 0 ≤ cn' j) →
      ∑ j, (cp j + cn j) = ∑ j, (cp' j + cn' j) →
      ∑ j, (cp j - cn j) • axis12 j = ∑ j, (cp' j - cn' j) • axis12 j →
      ∀ ω, ∑ j, (cp j * xi_pos j ω + cn j * xi_neg j ω) =
           ∑ j, (cp' j * xi_pos j ω + cn' j * xi_neg j ω))
    (ω : Fin K) (j : Fin 12) :
    let z : Vec4 := fun i => xi_pos ⟨i.1, by omega⟩ ω - xi_neg ⟨i.1, by omega⟩ ω
    xi_pos j ω = (1 + dot4 (axis12 j) z) / 2 ∧
    xi_neg j ω = (1 - dot4 (axis12 j) z) / 2 := by
  set z : Vec4 := fun i => xi_pos ⟨i.1, by omega⟩ ω - xi_neg ⟨i.1, by omega⟩ ω
  have hsum1 : ∀ k : Fin 12, xi_neg k ω = 1 - xi_pos k ω := fun k => by linarith [(hxi k ω).2.2]
  have hz_coord : ∀ i : Fin 4, z i = 2 * xi_pos ⟨i.1, by omega⟩ ω - 1 := fun i => by
    show xi_pos ⟨i.1, by omega⟩ ω - xi_neg ⟨i.1, by omega⟩ ω = _
    rw [hsum1]; ring
  have pm_nonneg {s : ℚ} (hs : s = 1 ∨ s = -1) : 0 ≤ (1 + s) / 2 ∧ 0 ≤ (1 - s) / 2 := by
    rcases hs with rfl | rfl <;> norm_num
  have check_hadamard (k : Fin 12) (s1 s2 s3 : ℚ)
      (hs1 : s1 = 1 ∨ s1 = -1) (hs2 : s2 = 1 ∨ s2 = -1) (hs3 : s3 = 1 ∨ s3 = -1)
      (hax : axis12 k = v4 (1/2) (s1/2) (s2/2) (s3/2)) :
      xi_pos k ω = (1 + dot4 (axis12 k) z) / 2 := by
    let cp : Fin 12 → ℚ := fun r =>
      if r = 0 then 1 else if r = 1 then (1 + s1) / 2 else
      if r = 2 then (1 + s2) / 2 else if r = 3 then (1 + s3) / 2 else 0
    let cn : Fin 12 → ℚ := fun r =>
      if r = 1 then (1 - s1) / 2 else if r = 2 then (1 - s2) / 2 else
      if r = 3 then (1 - s3) / 2 else 0
    let cp' : Fin 12 → ℚ := fun r => if r = k then 3 else 0
    let cn' : Fin 12 → ℚ := fun r => if r = k then 1 else 0
    have hnn : ∀ r, 0 ≤ cp r ∧ 0 ≤ cn r ∧ 0 ≤ cp' r ∧ 0 ≤ cn' r := by
      intro r
      have p1 := pm_nonneg hs1; have p2 := pm_nonneg hs2; have p3 := pm_nonneg hs3
      dsimp [cp, cn, cp', cn']
      refine ⟨?_, ?_, ?_, ?_⟩ <;> split_ifs <;> linarith
    have hwt : ∑ r, (cp r + cn r) = ∑ r, (cp' r + cn' r) := by
      have hL : ∑ r, (cp r + cn r) = 4 := by
        rw [sum_fin12]; dsimp [cp, cn]; norm_num; ring
      have hR : ∑ r, (cp' r + cn' r) = 4 := by
        simp [cp', cn', Finset.sum_add_distrib]
        norm_num
      rw [hL, hR]
    have hbloch : ∑ r, (cp r - cn r) • axis12 r = ∑ r, (cp' r - cn' r) • axis12 r := by
      ext i
      have hR : (∑ r, (cp' r - cn' r) • axis12 r) i = 2 * axis12 k i := by
        simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul, cp', cn', sub_mul,
          Finset.sum_sub_distrib, ite_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]
        ring
      rw [hR, hax]
      simp only [Finset.sum_apply, Pi.smul_apply, smul_eq_mul]
      rw [sum_fin12]
      fin_cases i <;> dsimp [cp, cn, axis12] <;> norm_num <;> ring
    have heq := hmnc cp cn cp' cn' hnn hwt hbloch ω
    have hRHS : ∑ r, (cp' r * xi_pos r ω + cn' r * xi_neg r ω) = 1 + 2 * xi_pos k ω := by
      simp [cp', cn', Finset.sum_add_distrib, hsum1 k]; ring
    have hLHS : ∑ r, (cp r * xi_pos r ω + cn r * xi_neg r ω) =
        2 + (z 0 + s1 * z 1 + s2 * z 2 + s3 * z 3) / 2 := by
      rw [sum_fin12]
      dsimp [cp, cn]
      norm_num [hsum1 1, hsum1 2, hsum1 3, hz_coord 0, hz_coord 1, hz_coord 2, hz_coord 3]
      ring
    rw [hLHS, hRHS] at heq
    rw [hax]
    dsimp [dot4]
    linarith
  suffices hp : xi_pos j ω = (1 + dot4 (axis12 j) z) / 2 by
    exact ⟨hp, by rw [hsum1, hp]; ring⟩
  fin_cases j
  · change xi_pos 0 ω = (1 + dot4 (axis12 0) z) / 2
    have h0 : z 0 = 2 * xi_pos 0 ω - 1 := hz_coord 0
    simp [axis12, dot4]; linarith
  · change xi_pos 1 ω = (1 + dot4 (axis12 1) z) / 2
    have h1 : z 1 = 2 * xi_pos 1 ω - 1 := hz_coord 1
    simp [axis12, dot4]; linarith
  · change xi_pos 2 ω = (1 + dot4 (axis12 2) z) / 2
    have h2 : z 2 = 2 * xi_pos 2 ω - 1 := hz_coord 2
    simp [axis12, dot4]; linarith
  · change xi_pos 3 ω = (1 + dot4 (axis12 3) z) / 2
    have h3 : z 3 = 2 * xi_pos 3 ω - 1 := hz_coord 3
    simp [axis12, dot4]; linarith
  · exact check_hadamard 4 1 1 1 (Or.inl rfl) (Or.inl rfl) (Or.inl rfl) (by ext i; fin_cases i <;> norm_num [axis12])
  · exact check_hadamard 5 1 (-1) (-1) (Or.inl rfl) (Or.inr rfl) (Or.inr rfl) (by ext i; fin_cases i <;> norm_num [axis12])
  · exact check_hadamard 6 (-1) 1 (-1) (Or.inr rfl) (Or.inl rfl) (Or.inr rfl) (by ext i; fin_cases i <;> norm_num [axis12])
  · exact check_hadamard 7 (-1) (-1) 1 (Or.inr rfl) (Or.inr rfl) (Or.inl rfl) (by ext i; fin_cases i <;> norm_num [axis12])
  · exact check_hadamard 8 1 1 (-1) (Or.inl rfl) (Or.inl rfl) (Or.inr rfl) (by ext i; fin_cases i <;> norm_num [axis12])
  · exact check_hadamard 9 1 (-1) 1 (Or.inl rfl) (Or.inr rfl) (Or.inl rfl) (by ext i; fin_cases i <;> norm_num [axis12])
  · exact check_hadamard 10 (-1) 1 1 (Or.inr rfl) (Or.inl rfl) (Or.inl rfl) (by ext i; fin_cases i <;> norm_num [axis12])
  · exact check_hadamard 11 (-1) (-1) (-1) (Or.inr rfl) (Or.inr rfl) (Or.inr rfl) (by ext i; fin_cases i <;> norm_num [axis12])

/-- **Outcome-Deterministic Measurement Contextuality**:
No measurement-noncontextual model of the 24-cell subtheory can assign `{0, 1}`-valued deterministic
outcomes to the 12 sharp axis questions. -/
theorem no_outcome_det_meas_noncontextual (K : ℕ) : ¬ OutcomeDetMeasNoncontextual K := by
  intro h
  obtain ⟨mu, xp, xn, hmu, hdet, hmnc⟩ := h.exists_model
  rcases Nat.eq_zero_or_pos K with rfl | hKpos
  · have h1 := (hmu 0).2
    simp at h1
  let ω₀ : Fin K := ⟨0, hKpos⟩
  have hxi : ∀ j ω, 0 ≤ xp j ω ∧ 0 ≤ xn j ω ∧ xp j ω + xn j ω = 1 := by
    intro j ω
    rcases (hdet j ω).1 with h0 | h1
    · exact ⟨by linarith, by linarith [(hdet j ω).2], (hdet j ω).2⟩
    · exact ⟨by linarith, by linarith [(hdet j ω).2], (hdet j ω).2⟩
  have h0 := (xi_linear_of_meas_nc hxi hmnc ω₀ 0).1
  have h4 := (xi_linear_of_meas_nc hxi hmnc ω₀ 4).1
  have h11 := (xi_linear_of_meas_nc hxi hmnc ω₀ 11).1
  have hhex : dot4 (axis12 4) (fun i => xp ⟨i.1, by omega⟩ ω₀ - xn ⟨i.1, by omega⟩ ω₀) +
              dot4 (axis12 11) (fun i => xp ⟨i.1, by omega⟩ ω₀ - xn ⟨i.1, by omega⟩ ω₀) =
              dot4 (axis12 0) (fun i => xp ⟨i.1, by omega⟩ ω₀ - xn ⟨i.1, by omega⟩ ω₀) := by
    simp [axis12, dot4]; ring
  have half_eq : xp 4 ω₀ + xp 11 ω₀ - xp 0 ω₀ = 1 / 2 := by linarith
  rcases (hdet 4 ω₀).1 with d4 | d4 <;>
  rcases (hdet 11 ω₀).1 with d11 | d11 <;>
  rcases (hdet 0 ω₀).1 with d0 | d0 <;>
  rw [d4, d11, d0] at half_eq <;> norm_num at half_eq

/-- **Mazurek-et-al. Regime Upper Bound (`λ ≤ 1/2`)**:
Even if only the 12 pairwise antipodal preparation equivalences are assumed, adding full measurement
noncontextuality of the 24-cell effect space forces `λ ≤ 1/2`. -/
theorem antipodal_plus_meas_nc_le_half (K : ℕ) (lam : ℚ)
    (h : AntipodalPlusMeasNCModel K lam) : lam ≤ 1 / 2 := by
  obtain ⟨mu, xp, xn, hmu, hxi, hant, hmnc, hrep⟩ := h.exists_model
  let p : Fin K → ℚ := fun ω => (mu (posIdx 0) ω + mu (negIdx 0) ω) / 2
  let q : Fin 12 → Fin K → ℚ := fun j ω => (mu (posIdx j) ω - mu (negIdx j) ω) / 2
  let z : Fin K → Vec4 := fun ω i => xp ⟨i.1, by omega⟩ ω - xn ⟨i.1, by omega⟩ ω
  have hlin : ∀ ω (j : Fin 12), xp j ω = (1 + dot4 (axis12 j) (z ω)) / 2 :=
    fun ω j => (xi_linear_of_meas_nc hxi hmnc ω j).1
  have hp_nonneg : ∀ ω, 0 ≤ p ω := fun ω => by
    dsimp [p]; linarith [(hmu (posIdx 0)).1 ω, (hmu (negIdx 0)).1 ω]
  have hp_sum : ∑ ω, p ω = 1 := by
    dsimp [p]; rw [← Finset.sum_div, Finset.sum_add_distrib, (hmu (posIdx 0)).2, (hmu (negIdx 0)).2]
    norm_num
  have hq_abs : ∀ j ω, |q j ω| ≤ p ω := by
    intro j ω
    have hpj := (hmu (posIdx j)).1 ω
    have hnj := (hmu (negIdx j)).1 ω
    have haj := hant j ω
    dsimp [p, q]
    exact abs_le.mpr ⟨by linarith, by linarith⟩
  have hz_abs : ∀ ω (j : Fin 12), |dot4 (axis12 j) (z ω)| ≤ 1 := by
    intro ω j
    have h1 := (hxi j ω).1
    have h2 : xp j ω ≤ 1 := by linarith [(hxi j ω).2.1, (hxi j ω).2.2]
    rw [hlin ω j] at h1 h2
    exact abs_le.mpr ⟨by linarith, by linarith⟩
  have hl1_z : ∀ ω, ∑ j : Fin 12, |dot4 (axis12 j) (z ω)| ≤ 6 := by
    intro ω
    obtain ⟨b0, b1, b2, b3, bsum⟩ := dual_polytope_bounds_of_axis12 (z ω) 1 (hz_abs ω)
    simpa using sum_abs_axis12_le_six (z ω) 1 b0 b1 b2 b3 bsum
  have hcorr_j : ∀ j : Fin 12, ∑ ω, dot4 (axis12 j) (z ω) * q j ω = lam := by
    intro j
    have hpj := hrep (posIdx j) j
    have hnj := hrep (negIdx j) j
    rw [vertex24_pos, axis12_norm_sq] at hpj
    rw [vertex24_neg, dot4_neg_right, axis12_norm_sq] at hnj
    have hq_zero : ∑ ω, q j ω = 0 := by
      dsimp [q]; rw [← Finset.sum_div, Finset.sum_sub_distrib, (hmu (posIdx j)).2, (hmu (negIdx j)).2]
      norm_num
    have hterm : ∀ ω, dot4 (axis12 j) (z ω) * q j ω =
        xp j ω * mu (posIdx j) ω - xp j ω * mu (negIdx j) ω - q j ω := fun ω => by
      rw [hlin ω j]; dsimp [q]; ring
    simp_rw [hterm, Finset.sum_sub_distrib, hpj, hnj, hq_zero]
    ring
  have h12 : 12 * lam ≤ 6 := by
    have hsum12 : ∑ _j : Fin 12, lam = 12 * lam := by
      rw [Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]; ring
    rw [← hsum12]
    have hrew : (∑ j : Fin 12, lam) = ∑ j : Fin 12, ∑ ω, dot4 (axis12 j) (z ω) * q j ω :=
      Finset.sum_congr rfl fun j _ => (hcorr_j j).symm
    rw [hrew, Finset.sum_comm]
    calc ∑ ω, ∑ j : Fin 12, dot4 (axis12 j) (z ω) * q j ω
        ≤ ∑ ω, ∑ j : Fin 12, |dot4 (axis12 j) (z ω)| * p ω := by
          refine Finset.sum_le_sum fun ω _ => Finset.sum_le_sum fun j _ => ?_
          calc dot4 (axis12 j) (z ω) * q j ω
              ≤ |dot4 (axis12 j) (z ω) * q j ω| := le_abs_self _
            _ = |dot4 (axis12 j) (z ω)| * |q j ω| := abs_mul _ _
            _ ≤ |dot4 (axis12 j) (z ω)| * p ω :=
                mul_le_mul_of_nonneg_left (hq_abs j ω) (abs_nonneg _)
      _ = ∑ ω, p ω * (∑ j : Fin 12, |dot4 (axis12 j) (z ω)|) := by
          refine Finset.sum_congr rfl fun ω _ => ?_
          rw [Finset.mul_sum]
          exact Finset.sum_congr rfl fun j _ => mul_comm _ _
      _ ≤ ∑ ω, p ω * 6 :=
          Finset.sum_le_sum fun ω _ => mul_le_mul_of_nonneg_left (hl1_z ω) (hp_nonneg ω)
      _ = (∑ ω, p ω) * 6 := (Finset.sum_mul _ _ _).symm
      _ = 6 := by rw [hp_sum]; ring
  linarith

/-! ## 6. Explicit 8-State Constructions: Sufficiency & Measurement Noncontextuality at `λ = 1` -/

private theorem dual16_mean_zero (u : Vec4) :
    ∑ k : Fin 8, dot4 u (dual16 k) = 0 := by
  rw [Fin.sum_univ_eight]
  dsimp only [dual16, dot4, v4_0, v4_1, v4_2, v4_3]
  ring

private theorem dual16_second_moment (u v : Vec4) :
    ∑ k : Fin 8, dot4 u (dual16 k) * dot4 v (dual16 k) = 4 * dot4 u v := by
  rw [Fin.sum_univ_eight]
  dsimp only [dual16, dot4, v4_0, v4_1, v4_2, v4_3]
  ring

/-- **Sufficiency (`0 ≤ λ ≤ 1/2`): Explicit 8-Ontic-State Universally Noncontextual Model**
on the dual 16-cell `dual16 ⊂ dualVertex24`. -/
theorem universal_noncontextual_of_le_half (lam : ℚ) (h0 : 0 ≤ lam) (h1 : lam ≤ 1 / 2) :
    UniversalNoncontextualModel 8 lam := by
  let mu : Fin 24 → Fin 8 → ℚ := fun a k => (1 + 2 * lam * dot4 (vertex24 a) (dual16 k)) / 8
  let xp : Fin 12 → Fin 8 → ℚ := fun j k => (1 + dot4 (axis12 j) (dual16 k)) / 2
  let xn : Fin 12 → Fin 8 → ℚ := fun j k => (1 - dot4 (axis12 j) (dual16 k)) / 2
  refine ⟨⟨mu, xp, xn, ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro a
    refine ⟨fun k => ?_, ?_⟩
    · have habs := dual16_abs_dot_vertex24 k a
      have hmul : |2 * lam * dot4 (vertex24 a) (dual16 k)| ≤ 1 := by
        rw [abs_mul, abs_mul, show |(2 : ℚ)| = 2 by norm_num, abs_of_nonneg h0]
        nlinarith [abs_nonneg (dot4 (vertex24 a) (dual16 k))]
      dsimp [mu]
      linarith [(abs_le.mp hmul).1]
    · dsimp [mu]
      rw [← Finset.sum_div, Finset.sum_add_distrib, ← Finset.mul_sum, dual16_mean_zero]
      simp
  · intro j k
    have habs := abs_le.mp (dual16_abs_dot_axis12 k j)
    dsimp [xp, xn]
    exact ⟨by linarith, by linarith, by ring⟩
  · intro c c' hc hc' hvec k
    have expand : ∀ w : Fin 24 → ℚ, ∑ a, w a * mu a k =
        ((∑ a, w a) + 2 * lam * dot4 (∑ a, w a • vertex24 a) (dual16 k)) / 8 := fun w => by
      dsimp [mu]
      rw [dot4_sum_left]
      simp_rw [dot4_smul_left]
      have hterm : ∀ a, w a * ((1 + 2 * lam * dot4 (vertex24 a) (dual16 k)) / 8) =
          (w a + 2 * lam * (w a * dot4 (vertex24 a) (dual16 k))) / 8 := fun a => by ring
      simp_rw [hterm, ← Finset.sum_div, Finset.sum_add_distrib, ← Finset.mul_sum]
    rw [expand c, expand c', hc.2, hc'.2, hvec]
  · intro cp cn cp' cn' _ hwt hbloch k
    have expand : ∀ u v : Fin 12 → ℚ, ∑ j, (u j * xp j k + v j * xn j k) =
        ((∑ j, (u j + v j)) + dot4 (∑ j, (u j - v j) • axis12 j) (dual16 k)) / 2 := fun u v => by
      dsimp [xp, xn]
      rw [dot4_sum_left]
      simp_rw [dot4_smul_left]
      have hterm : ∀ j, u j * ((1 + dot4 (axis12 j) (dual16 k)) / 2) +
          v j * ((1 - dot4 (axis12 j) (dual16 k)) / 2) =
          ((u j + v j) + (u j - v j) * dot4 (axis12 j) (dual16 k)) / 2 := fun j => by ring
      simp_rw [hterm, ← Finset.sum_div, Finset.sum_add_distrib]
    rw [expand cp cn, expand cp' cn', hwt, hbloch]
  · intro a j
    dsimp [mu, xp]
    have hterm : ∀ k : Fin 8,
        (1 + dot4 (axis12 j) (dual16 k)) / 2 * ((1 + 2 * lam * dot4 (vertex24 a) (dual16 k)) / 8) =
        (1 + dot4 (axis12 j) (dual16 k) + 2 * lam * dot4 (vertex24 a) (dual16 k) +
          2 * lam * (dot4 (axis12 j) (dual16 k) * dot4 (vertex24 a) (dual16 k))) / 16 :=
      fun k => by ring
    simp_rw [hterm, ← Finset.sum_div, Finset.sum_add_distrib, ← Finset.mul_sum,
      dual16_mean_zero, dual16_second_moment]
    simp; ring

/-- **Complete Preparation-Noncontextuality Equivalence (`0 ≤ λ`)**:
The depolarized 24-cell subtheory admits a preparation-noncontextual ontological model
if and only if `λ ≤ 1/2`. -/
theorem prep_noncontextual_iff (lam : ℚ) (h0 : 0 ≤ lam) :
    (∃ K, PrepNoncontextualModel K lam) ↔ lam ≤ 1 / 2 :=
  ⟨fun ⟨K, hK⟩ => prep_noncontextual_le_half K lam hK,
   fun h1 => ⟨8, (universal_noncontextual_of_le_half lam h0 h1).toPrep⟩⟩

/-- **Complete Universal (Simplex-Embeddability) Equivalence (`0 ≤ λ`)**:
The depolarized 24-cell subtheory admits a preparation- and measurement-noncontextual
ontological model if and only if `λ ≤ 1/2`. -/
theorem universal_noncontextual_iff (lam : ℚ) (h0 : 0 ≤ lam) :
    (∃ K, UniversalNoncontextualModel K lam) ↔ lam ≤ 1 / 2 :=
  ⟨fun ⟨K, hK⟩ => prep_noncontextual_le_half K lam hK.toPrep,
   fun h1 => ⟨8, universal_noncontextual_of_le_half lam h0 h1⟩⟩

private def mid1 : Fin 24 → Fin 8
  | 0  => 0 | 1  => 0 | 2  => 4 | 3  => 4
  | 4  => 0 | 5  => 0 | 6  => 1 | 7  => 1
  | 8  => 0 | 9  => 0 | 10 => 1 | 11 => 1
  | 12 => 2 | 13 => 1 | 14 => 6 | 15 => 5
  | 16 => 3 | 17 => 3 | 18 => 2 | 19 => 2
  | 20 => 3 | 21 => 3 | 22 => 2 | _  => 2

private def mid2 : Fin 24 → Fin 8
  | 0  => 1 | 1  => 2 | 2  => 5 | 3  => 6
  | 4  => 4 | 5  => 7 | 6  => 5 | 7  => 6
  | 8  => 5 | 9  => 6 | 10 => 4 | 11 => 7
  | 12 => 3 | 13 => 3 | 14 => 7 | 15 => 7
  | 16 => 7 | 17 => 4 | 18 => 6 | 19 => 5
  | 20 => 6 | 21 => 5 | 22 => 7 | _  => 4

private theorem dual16_midpoint (a : Fin 24) :
    (1 / 2 : ℚ) • dual16 (mid1 a) + (1 / 2 : ℚ) • dual16 (mid2 a) = vertex24 a := by
  ext i
  fin_cases a <;> fin_cases i <;>
    norm_num [mid1, mid2, dual16, vertex24, axis12]

/-- **Measurement Noncontextuality for All `0 ≤ λ ≤ 1` (Including Full Purity `λ = 1`)**:
The 24-cell subtheory admits an explicit 8-ontic-state generalized measurement-noncontextual
ontological model on `dual16` (with sharp-effect responses in `{0, 1/2, 1}`). -/
theorem meas_noncontextual_of_bounds (lam : ℚ) (h0 : 0 ≤ lam) (h1 : lam ≤ 1) :
    MeasNoncontextualModel 8 lam := by
  let mu : Fin 24 → Fin 8 → ℚ := fun a k =>
    lam * ((if k = mid1 a then 1/2 else 0) + (if k = mid2 a then 1/2 else 0)) + (1 - lam) / 8
  let xp : Fin 12 → Fin 8 → ℚ := fun j k => (1 + dot4 (axis12 j) (dual16 k)) / 2
  let xn : Fin 12 → Fin 8 → ℚ := fun j k => (1 - dot4 (axis12 j) (dual16 k)) / 2
  have hsum_mu : ∀ a, ∑ k : Fin 8, mu a k = 1 := fun a => by
    dsimp [mu]
    simp only [Finset.sum_add_distrib, ← Finset.mul_sum, Finset.sum_ite_eq', Finset.mem_univ,
      ↓reduceIte, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
    ring
  refine ⟨⟨mu, xp, xn, ?_, ?_, ?_, ?_⟩⟩
  · intro a
    refine ⟨fun k => ?_, hsum_mu a⟩
    dsimp [mu]
    have hmid : 0 ≤ (if k = mid1 a then (1/2 : ℚ) else 0) + (if k = mid2 a then 1/2 else 0) := by
      split_ifs <;> norm_num
    nlinarith
  · intro j k
    have habs := abs_le.mp (dual16_abs_dot_axis12 k j)
    dsimp [xp, xn]
    exact ⟨by linarith, by linarith, by ring⟩
  · intro cp cn cp' cn' _ hwt hbloch k
    have expand : ∀ u v : Fin 12 → ℚ, ∑ j, (u j * xp j k + v j * xn j k) =
        ((∑ j, (u j + v j)) + dot4 (∑ j, (u j - v j) • axis12 j) (dual16 k)) / 2 := fun u v => by
      dsimp [xp, xn]
      rw [dot4_sum_left]
      simp_rw [dot4_smul_left]
      have hterm : ∀ j, u j * ((1 + dot4 (axis12 j) (dual16 k)) / 2) +
          v j * ((1 - dot4 (axis12 j) (dual16 k)) / 2) =
          ((u j + v j) + (u j - v j) * dot4 (axis12 j) (dual16 k)) / 2 := fun j => by ring
      simp_rw [hterm, ← Finset.sum_div, Finset.sum_add_distrib]
    rw [expand cp cn, expand cp' cn', hwt, hbloch]
  · intro a j
    have hmom_mu : ∑ k : Fin 8, mu a k * dot4 (axis12 j) (dual16 k) =
        lam * dot4 (axis12 j) (vertex24 a) := by
      dsimp [mu]
      have hterm : ∀ k : Fin 8,
          (lam * ((if k = mid1 a then (1/2 : ℚ) else 0) + (if k = mid2 a then 1/2 else 0)) +
            (1 - lam) / 8) * dot4 (axis12 j) (dual16 k) =
          lam * ((if k = mid1 a then 1/2 else 0) * dot4 (axis12 j) (dual16 k) +
                 (if k = mid2 a then 1/2 else 0) * dot4 (axis12 j) (dual16 k)) +
          ((1 - lam) / 8) * dot4 (axis12 j) (dual16 k) := fun k => by ring
      simp_rw [hterm, Finset.sum_add_distrib, ← Finset.mul_sum, dual16_mean_zero, mul_zero, add_zero]
      congr 1
      simp only [ite_mul, zero_mul, Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]
      have hmp := congrArg (fun v => dot4 v (axis12 j)) (dual16_midpoint a)
      rw [dot4_add_left, dot4_smul_left, dot4_smul_left,
          dot4_comm (dual16 (mid1 a)), dot4_comm (dual16 (mid2 a)),
          dot4_comm (vertex24 a)] at hmp
      exact hmp
    dsimp [xp]
    have hsplit : ∀ k : Fin 8, (1 + dot4 (axis12 j) (dual16 k)) / 2 * mu a k =
        (mu a k + mu a k * dot4 (axis12 j) (dual16 k)) / 2 := fun k => by ring
    simp_rw [hsplit, ← Finset.sum_div, Finset.sum_add_distrib, hsum_mu a, hmom_mu]

/-- **Resolution of the Second Open Question (`λ = 1`)**:
The noiseless 24-cell subtheory is generalized measurement noncontextual (not measurement contextual). -/
theorem meas_noncontextual_at_one : MeasNoncontextualModel 8 1 :=
  meas_noncontextual_of_bounds 1 (by norm_num) (by norm_num)

/-! ## 7. Selby–Wolfe–Schmid–Sainz–Rossi (2024) `24 × 24` Cone-Factorization Linear Program -/

/-- `24 × 5` facet matrix `H₂₄` of `Cone(Ω₂₄) = Cone(ℰ₂₄)`: row `a` is `(1, dualVertex24 a)`. -/
def H24 : Matrix (Fin 24) (Fin 5) ℚ
  | _, 0 => 1
  | a, 1 => dualVertex24 a 0
  | a, 2 => dualVertex24 a 1
  | a, 3 => dualVertex24 a 2
  | a, 4 => dualVertex24 a 3

/-- `5 × 5` depolarizing operator `diag(1, λ, λ, λ, λ)` in GPT space `ℚ⁵`. -/
def D5 (lam : ℚ) : Matrix (Fin 5) (Fin 5) ℚ :=
  Matrix.diagonal ![1, lam, lam, lam, lam]

private def sigmaHalf : Matrix (Fin 24) (Fin 24) ℚ :=
  Matrix.of fun a b => if a = b then (1 / 24 : ℚ) else 0

private def sigmaZero : Matrix (Fin 24) (Fin 24) ℚ :=
  Matrix.of fun _ _ => (1 / 576 : ℚ)

private theorem sum_fin24_halves (f : Fin 24 → ℚ) :
    ∑ a : Fin 24, f a = (∑ j : Fin 12, f (posIdx j)) + (∑ j : Fin 12, f (negIdx j)) := by
  rw [sum_fin24, sum_fin12, sum_fin12]
  change (f 0 + f 1 + f 2 + f 3) + (f 4 + f 5 + f 6 + f 7) +
      (f 8 + f 9 + f 10 + f 11) + (f 12 + f 13 + f 14 + f 15) +
      (f 16 + f 17 + f 18 + f 19) + (f 20 + f 21 + f 22 + f 23) =
    (f 0 + f 1 + f 2 + f 3 + f 4 + f 5 + f 6 + f 7 + f 8 + f 9 + f 10 + f 11) +
    (f 12 + f 13 + f 14 + f 15 + f 16 + f 17 + f 18 + f 19 + f 20 + f 21 + f 22 + f 23)
  ring

private theorem dualHalf0_sum_zero (i : Fin 4) : ∑ j : Fin 12, dualHalf0 j i = 0 := by
  rw [sum_fin12]; fin_cases i <;> norm_num [dualHalf0]

private theorem dualHalf1_sum_zero (i : Fin 4) : ∑ j : Fin 12, dualHalf1 j i = 0 := by
  rw [sum_fin12]; fin_cases i <;> norm_num [dualHalf1]

private theorem dualVertex24_sum_zero (i : Fin 4) :
    ∑ a : Fin 24, dualVertex24 a i = 0 := by
  rw [sum_fin24_halves]
  simp only [dualVertex24_pos, dualVertex24_neg, dualHalf0_sum_zero, dualHalf1_sum_zero, add_zero]

private theorem dualHalf0_cov (i k : Fin 4) :
    ∑ j : Fin 12, dualHalf0 j i * dualHalf0 j k =
      if i = k then (if i = 0 ∨ i = 2 then 8 else 4) else 0 := by
  rw [sum_fin12]; fin_cases i <;> fin_cases k <;> norm_num [dualHalf0]

private theorem dualHalf1_cov (i k : Fin 4) :
    ∑ j : Fin 12, dualHalf1 j i * dualHalf1 j k =
      if i = k then (if i = 0 ∨ i = 2 then 4 else 8) else 0 := by
  rw [sum_fin12]; fin_cases i <;> fin_cases k <;> norm_num [dualHalf1]

private theorem dualVertex24_cov (i j : Fin 4) :
    ∑ a : Fin 24, dualVertex24 a i * dualVertex24 a j = if i = j then 12 else 0 := by
  rw [sum_fin24_halves]
  simp only [dualVertex24_pos, dualVertex24_neg, dualHalf0_cov, dualHalf1_cov]
  fin_cases i <;> fin_cases j <;> norm_num

private theorem H24_col_sum (r : Fin 5) :
    ∑ a : Fin 24, H24 a r = if r = 0 then 24 else 0 := by
  fin_cases r <;> dsimp only [H24]
  · simp
  · simpa using dualVertex24_sum_zero 0
  · simpa using dualVertex24_sum_zero 1
  · simpa using dualVertex24_sum_zero 2
  · simpa using dualVertex24_sum_zero 3

private theorem H24_sigma_half : H24ᵀ * sigmaHalf * H24 = D5 (1 / 2) := by
  ext r s
  have hstep : (H24ᵀ * sigmaHalf * H24) r s = (1 / 24 : ℚ) * ∑ a : Fin 24, H24 a r * H24 a s := by
    simp only [sigmaHalf, Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply, mul_ite,
      mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte, Finset.mul_sum]
    refine Finset.sum_congr rfl fun a _ => by ring
  rw [hstep]
  fin_cases r <;> fin_cases s <;> dsimp [H24, D5, Matrix.diagonal]
  · simp
  · simp [dualVertex24_sum_zero 0]
  · simp [dualVertex24_sum_zero 1]
  · simp [dualVertex24_sum_zero 2]
  · simp [dualVertex24_sum_zero 3]
  · simp [dualVertex24_sum_zero 0]
  · rw [dualVertex24_cov 0 0]; norm_num
  · rw [dualVertex24_cov 0 1]; norm_num
  · rw [dualVertex24_cov 0 2]; norm_num
  · rw [dualVertex24_cov 0 3]; norm_num
  · simp [dualVertex24_sum_zero 1]
  · rw [dualVertex24_cov 1 0]; norm_num
  · rw [dualVertex24_cov 1 1]; norm_num
  · rw [dualVertex24_cov 1 2]; norm_num
  · rw [dualVertex24_cov 1 3]; norm_num
  · simp [dualVertex24_sum_zero 2]
  · rw [dualVertex24_cov 2 0]; norm_num
  · rw [dualVertex24_cov 2 1]; norm_num
  · rw [dualVertex24_cov 2 2]; norm_num
  · rw [dualVertex24_cov 2 3]; norm_num
  · simp [dualVertex24_sum_zero 3]
  · rw [dualVertex24_cov 3 0]; norm_num
  · rw [dualVertex24_cov 3 1]; norm_num
  · rw [dualVertex24_cov 3 2]; norm_num
  · rw [dualVertex24_cov 3 3]; norm_num

private theorem H24_sigma_zero : H24ᵀ * sigmaZero * H24 = D5 0 := by
  ext r s
  have hstep : (H24ᵀ * sigmaZero * H24) r s =
      (1 / 576 : ℚ) * (∑ a : Fin 24, H24 a r) * (∑ b : Fin 24, H24 b s) := by
    simp only [sigmaZero, Matrix.mul_apply, Matrix.transpose_apply, Matrix.of_apply]
    simp_rw [← Finset.sum_mul, ← Finset.mul_sum]
    ring
  rw [hstep, H24_col_sum r, H24_col_sum s]
  fin_cases r <;> fin_cases s <;> norm_num [D5, Matrix.diagonal]

/-- **Exact Selby et al. (2024) Linear Program Threshold Theorem**:
For `0 ≤ λ`, there exists an entrywise nonnegative `24 × 24` matrix `σ ≥ 0` satisfying
`H₂₄ᵀ σ H₂₄ = diag(1, λ, λ, λ, λ)` if and only if `λ ≤ 1/2`. -/
theorem selby_cone_lp_iff (lam : ℚ) (h0 : 0 ≤ lam) :
    (∃ σ : Matrix (Fin 24) (Fin 24) ℚ, (∀ a b, 0 ≤ σ a b) ∧ H24ᵀ * σ * H24 = D5 lam) ↔
      lam ≤ 1 / 2 := by
  constructor
  · rintro ⟨σ, hσ, heq⟩
    have entry : ∀ r : Fin 5, ∑ b : Fin 24, ∑ a : Fin 24, H24 a r * σ a b * H24 b r = D5 lam r r := by
      intro r
      have hr := congrFun (congrFun heq r) r
      simpa only [Matrix.mul_apply, Matrix.transpose_apply, Finset.sum_mul] using hr
    have h00 := entry 0; have h11 := entry 1; have h22 := entry 2
    have h33 := entry 3; have h44 := entry 4
    dsimp [H24, D5, Matrix.diagonal] at h00 h11 h22 h33 h44
    have hfarkas : ∑ b : Fin 24, ∑ a : Fin 24,
        σ a b * (2 - dot4 (dualVertex24 a) (dualVertex24 b)) = 2 - 4 * lam := by
      have hcomb : ∀ b a : Fin 24,
          σ a b * (2 - dot4 (dualVertex24 a) (dualVertex24 b)) =
          2 * (1 * σ a b * 1) -
            (dualVertex24 a 0 * σ a b * dualVertex24 b 0 +
             dualVertex24 a 1 * σ a b * dualVertex24 b 1 +
             dualVertex24 a 2 * σ a b * dualVertex24 b 2 +
             dualVertex24 a 3 * σ a b * dualVertex24 b 3) := fun b a => by
        unfold dot4; ring
      simp_rw [hcomb, Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_add_distrib,
        h00, h11, h22, h33, h44]
      ring
    have hnn : 0 ≤ ∑ b : Fin 24, ∑ a : Fin 24,
        σ a b * (2 - dot4 (dualVertex24 a) (dualVertex24 b)) :=
      Finset.sum_nonneg fun b _ => Finset.sum_nonneg fun a _ =>
        mul_nonneg (hσ a b) (sub_nonneg.mpr (dualVertex24_dot_le_two a b))
    linarith
  · intro h1
    refine ⟨(2 * lam) • sigmaHalf + (1 - 2 * lam) • sigmaZero, fun a b => ?_, ?_⟩
    · simp only [sigmaHalf, sigmaZero, Matrix.add_apply, Matrix.smul_apply, Matrix.of_apply,
        smul_eq_mul]
      split_ifs <;> nlinarith
    · calc H24ᵀ * ((2 * lam) • sigmaHalf + (1 - 2 * lam) • sigmaZero) * H24
          = (2 * lam) • (H24ᵀ * sigmaHalf * H24) + (1 - 2 * lam) • (H24ᵀ * sigmaZero * H24) := by
            rw [Matrix.mul_add, Matrix.add_mul, Matrix.mul_smul, Matrix.smul_mul,
                Matrix.mul_smul, Matrix.smul_mul]
        _ = (2 * lam) • D5 (1 / 2) + (1 - 2 * lam) • D5 0 := by
            rw [H24_sigma_half, H24_sigma_zero]
        _ = D5 lam := by
            ext r s
            fin_cases r <;> fin_cases s <;> simp [D5, Matrix.diagonal] <;> ring

/-! ## 8. Exact Minimum Ontic State Cardinality `|Λ| = 8` -/

private theorem vec4_eq_and_smul {z m v : Vec4} {p : ℚ}
    (h0 : z 0 = v 0) (h1 : z 1 = v 1) (h2 : z 2 = v 2) (h3 : z 3 = v 3)
    (m0 : m 0 = p * z 0) (m1 : m 1 = p * z 1) (m2 : m 2 = p * z 2) (m3 : m 3 = p * z 3) :
    z = v ∧ m = p • v := by
  refine ⟨?_, ?_⟩
  · ext r; fin_cases r
    · exact h0
    · exact h1
    · exact h2
    · exact h3
  · ext r; fin_cases r <;> simp only [Pi.smul_apply, smul_eq_mul]
    · change m 0 = p * v 0; rw [m0, h0]
    · change m 1 = p * v 1; rw [m1, h1]
    · change m 2 = p * v 2; rw [m2, h2]
    · change m 3 = p * v 3; rw [m3, h3]

/-- Tight Cauchy–Schwarz / polar-dual characterization at `λ = 1/2`: if `z ∈ P°`, `m ∈ p P°` (`p > 0`),
and `z · m = 2p`, then `z = dualVertex24 a` and `m = p • dualVertex24 a` for a unique `a : Fin 24`. -/
private theorem eq_dualVertex24_of_tight (z m : Vec4) (p : ℚ) (hp : 0 < p)
    (hz : ∀ i : Fin 4, |z i| ≤ 1)
    (hzsum : |z 0| + |z 1| + |z 2| + |z 3| ≤ 2)
    (hm : ∀ i : Fin 4, |m i| ≤ p)
    (hmsum : |m 0| + |m 1| + |m 2| + |m 3| ≤ 2 * p)
    (hdot : dot4 z m = 2 * p) :
    ∃ a : Fin 24, z = dualVertex24 a ∧ m = p • dualVertex24 a := by
  have hle1 : ∀ i : Fin 4, z i * m i ≤ |z i| * |m i| := fun i => by
    rw [← abs_mul]; exact le_abs_self _
  have hle2 : ∀ i : Fin 4, |z i| * |m i| ≤ |m i| := fun i => by
    simpa using mul_le_mul_of_nonneg_right (hz i) (abs_nonneg (m i))
  unfold dot4 at hdot
  have l01 := hle1 0; have l11 := hle1 1; have l21 := hle1 2; have l31 := hle1 3
  have l02 := hle2 0; have l12 := hle2 1; have l22 := hle2 2; have l32 := hle2 3
  have hm0 := hm 0; have hm1 := hm 1; have hm2 := hm 2; have hm3 := hm 3
  have hz0 := abs_nonneg (z 0); have hz1 := abs_nonneg (z 1)
  have hz2 := abs_nonneg (z 2); have hz3 := abs_nonneg (z 3)
  have am0 := abs_nonneg (m 0); have am1 := abs_nonneg (m 1)
  have am2 := abs_nonneg (m 2); have am3 := abs_nonneg (m 3)
  have z1_of_m_pos : ∀ i : Fin 4, 0 < |m i| → |z i| = 1 := fun i _hpos => by
    have heq : |z i| * |m i| = |m i| := by
      fin_cases i
      · change |z 0| * |m 0| = |m 0|; linarith
      · change |z 1| * |m 1| = |m 1|; linarith
      · change |z 2| * |m 2| = |m 2|; linarith
      · change |z 3| * |m 3| = |m 3|; linarith
    have hmul : (1 - |z i|) * |m i| = 0 := by linarith
    rcases mul_eq_zero.mp hmul with h1 | h2
    · linarith
    · linarith
  have match_pair (i₀ i₁ k₀ k₁ : Fin 4)
      (hzi0 : |z i₀| = 1) (hzi1 : |z i₁| = 1) (hzk0 : z k₀ = 0) (hzk1 : z k₁ = 0)
      (hmi0 : z i₀ * m i₀ = p) (hmi1 : z i₁ * m i₁ = p) (hmk0 : m k₀ = 0) (hmk1 : m k₁ = 0) :
      (z i₀ = 1 ∨ z i₀ = -1) ∧ (z i₁ = 1 ∨ z i₁ = -1) ∧
      m i₀ = p * z i₀ ∧ m i₁ = p * z i₁ ∧ z k₀ = 0 ∧ z k₁ = 0 ∧
      m k₀ = p * z k₀ ∧ m k₁ = p * z k₁ := by
    have s0 : z i₀ = 1 ∨ z i₀ = -1 := (abs_eq (by norm_num : (0 : ℚ) ≤ 1)).mp hzi0
    have s1 : z i₁ = 1 ∨ z i₁ = -1 := (abs_eq (by norm_num : (0 : ℚ) ≤ 1)).mp hzi1
    refine ⟨s0, s1, ?_, ?_, hzk0, hzk1, by rw [hmk0, hzk0, mul_zero], by rw [hmk1, hzk1, mul_zero]⟩
    · rcases s0 with h | h <;> rw [h] at hmi0 ⊢ <;> linarith
    · rcases s1 with h | h <;> rw [h] at hmi1 ⊢ <;> linarith
  rcases eq_or_lt_of_le am0 with e0 | p0 <;>
  rcases eq_or_lt_of_le am1 with e1 | p1 <;>
  rcases eq_or_lt_of_le am2 with e2 | p2 <;>
  rcases eq_or_lt_of_le am3 with e3 | p3
  · linarith
  · linarith
  · linarith
  · -- active {2, 3} (posIdx 4..7)
    have z21 := z1_of_m_pos 2 p2; have z31 := z1_of_m_pos 3 p3
    obtain ⟨s2, s3, hm2e, hm3e, hz0e, hz1e, hm0e, hm1e⟩ :=
      match_pair 2 3 0 1 z21 z31 (abs_eq_zero.mp (by linarith)) (abs_eq_zero.mp (by linarith))
        (by linarith) (by linarith) (abs_eq_zero.mp e0.symm) (abs_eq_zero.mp e1.symm)
    rcases s2 with s2 | s2 <;> rcases s3 with s3 | s3
    · refine ⟨posIdx 4, ?_⟩; rw [dualVertex24_pos]; exact vec4_eq_and_smul hz0e hz1e s2 s3 hm0e hm1e hm2e hm3e
    · refine ⟨posIdx 5, ?_⟩; rw [dualVertex24_pos]; exact vec4_eq_and_smul hz0e hz1e s2 s3 hm0e hm1e hm2e hm3e
    · refine ⟨posIdx 6, ?_⟩; rw [dualVertex24_pos]; exact vec4_eq_and_smul hz0e hz1e s2 s3 hm0e hm1e hm2e hm3e
    · refine ⟨posIdx 7, ?_⟩; rw [dualVertex24_pos]; exact vec4_eq_and_smul hz0e hz1e s2 s3 hm0e hm1e hm2e hm3e
  · linarith
  · -- active {1, 3} (negIdx 0..3)
    have z11 := z1_of_m_pos 1 p1; have z31 := z1_of_m_pos 3 p3
    obtain ⟨s1, s3, hm1e, hm3e, hz0e, hz2e, hm0e, hm2e⟩ :=
      match_pair 1 3 0 2 z11 z31 (abs_eq_zero.mp (by linarith)) (abs_eq_zero.mp (by linarith))
        (by linarith) (by linarith) (abs_eq_zero.mp e0.symm) (abs_eq_zero.mp e2.symm)
    rcases s1 with s1 | s1 <;> rcases s3 with s3 | s3
    · refine ⟨negIdx 0, ?_⟩; rw [dualVertex24_neg]; exact vec4_eq_and_smul hz0e s1 hz2e s3 hm0e hm1e hm2e hm3e
    · refine ⟨negIdx 1, ?_⟩; rw [dualVertex24_neg]; exact vec4_eq_and_smul hz0e s1 hz2e s3 hm0e hm1e hm2e hm3e
    · refine ⟨negIdx 2, ?_⟩; rw [dualVertex24_neg]; exact vec4_eq_and_smul hz0e s1 hz2e s3 hm0e hm1e hm2e hm3e
    · refine ⟨negIdx 3, ?_⟩; rw [dualVertex24_neg]; exact vec4_eq_and_smul hz0e s1 hz2e s3 hm0e hm1e hm2e hm3e
  · -- active {1, 2} (negIdx 8..11)
    have z11 := z1_of_m_pos 1 p1; have z21 := z1_of_m_pos 2 p2
    obtain ⟨s1, s2, hm1e, hm2e, hz0e, hz3e, hm0e, hm3e⟩ :=
      match_pair 1 2 0 3 z11 z21 (abs_eq_zero.mp (by linarith)) (abs_eq_zero.mp (by linarith))
        (by linarith) (by linarith) (abs_eq_zero.mp e0.symm) (abs_eq_zero.mp e3.symm)
    rcases s1 with s1 | s1 <;> rcases s2 with s2 | s2
    · refine ⟨negIdx 8, ?_⟩; rw [dualVertex24_neg]; exact vec4_eq_and_smul hz0e s1 s2 hz3e hm0e hm1e hm2e hm3e
    · refine ⟨negIdx 9, ?_⟩; rw [dualVertex24_neg]; exact vec4_eq_and_smul hz0e s1 s2 hz3e hm0e hm1e hm2e hm3e
    · refine ⟨negIdx 10, ?_⟩; rw [dualVertex24_neg]; exact vec4_eq_and_smul hz0e s1 s2 hz3e hm0e hm1e hm2e hm3e
    · refine ⟨negIdx 11, ?_⟩; rw [dualVertex24_neg]; exact vec4_eq_and_smul hz0e s1 s2 hz3e hm0e hm1e hm2e hm3e
  · have := z1_of_m_pos 1 p1; have := z1_of_m_pos 2 p2; have := z1_of_m_pos 3 p3; linarith
  · linarith
  · -- active {0, 3} (negIdx 4..7)
    have z01 := z1_of_m_pos 0 p0; have z31 := z1_of_m_pos 3 p3
    obtain ⟨s0, s3, hm0e, hm3e, hz1e, hz2e, hm1e, hm2e⟩ :=
      match_pair 0 3 1 2 z01 z31 (abs_eq_zero.mp (by linarith)) (abs_eq_zero.mp (by linarith))
        (by linarith) (by linarith) (abs_eq_zero.mp e1.symm) (abs_eq_zero.mp e2.symm)
    rcases s0 with s0 | s0 <;> rcases s3 with s3 | s3
    · refine ⟨negIdx 4, ?_⟩; rw [dualVertex24_neg]; exact vec4_eq_and_smul s0 hz1e hz2e s3 hm0e hm1e hm2e hm3e
    · refine ⟨negIdx 5, ?_⟩; rw [dualVertex24_neg]; exact vec4_eq_and_smul s0 hz1e hz2e s3 hm0e hm1e hm2e hm3e
    · refine ⟨negIdx 6, ?_⟩; rw [dualVertex24_neg]; exact vec4_eq_and_smul s0 hz1e hz2e s3 hm0e hm1e hm2e hm3e
    · refine ⟨negIdx 7, ?_⟩; rw [dualVertex24_neg]; exact vec4_eq_and_smul s0 hz1e hz2e s3 hm0e hm1e hm2e hm3e
  · -- active {0, 2} (posIdx 8..11)
    have z01 := z1_of_m_pos 0 p0; have z21 := z1_of_m_pos 2 p2
    obtain ⟨s0, s2, hm0e, hm2e, hz1e, hz3e, hm1e, hm3e⟩ :=
      match_pair 0 2 1 3 z01 z21 (abs_eq_zero.mp (by linarith)) (abs_eq_zero.mp (by linarith))
        (by linarith) (by linarith) (abs_eq_zero.mp e1.symm) (abs_eq_zero.mp e3.symm)
    rcases s0 with s0 | s0 <;> rcases s2 with s2 | s2
    · refine ⟨posIdx 8, ?_⟩; rw [dualVertex24_pos]; exact vec4_eq_and_smul s0 hz1e s2 hz3e hm0e hm1e hm2e hm3e
    · refine ⟨posIdx 9, ?_⟩; rw [dualVertex24_pos]; exact vec4_eq_and_smul s0 hz1e s2 hz3e hm0e hm1e hm2e hm3e
    · refine ⟨posIdx 10, ?_⟩; rw [dualVertex24_pos]; exact vec4_eq_and_smul s0 hz1e s2 hz3e hm0e hm1e hm2e hm3e
    · refine ⟨posIdx 11, ?_⟩; rw [dualVertex24_pos]; exact vec4_eq_and_smul s0 hz1e s2 hz3e hm0e hm1e hm2e hm3e
  · have := z1_of_m_pos 0 p0; have := z1_of_m_pos 2 p2; have := z1_of_m_pos 3 p3; linarith
  · -- active {0, 1} (posIdx 0..3)
    have z01 := z1_of_m_pos 0 p0; have z11 := z1_of_m_pos 1 p1
    obtain ⟨s0, s1, hm0e, hm1e, hz2e, hz3e, hm2e, hm3e⟩ :=
      match_pair 0 1 2 3 z01 z11 (abs_eq_zero.mp (by linarith)) (abs_eq_zero.mp (by linarith))
        (by linarith) (by linarith) (abs_eq_zero.mp e2.symm) (abs_eq_zero.mp e3.symm)
    rcases s0 with s0 | s0 <;> rcases s1 with s1 | s1
    · refine ⟨posIdx 0, ?_⟩; rw [dualVertex24_pos]; exact vec4_eq_and_smul s0 s1 hz2e hz3e hm0e hm1e hm2e hm3e
    · refine ⟨posIdx 1, ?_⟩; rw [dualVertex24_pos]; exact vec4_eq_and_smul s0 s1 hz2e hz3e hm0e hm1e hm2e hm3e
    · refine ⟨posIdx 2, ?_⟩; rw [dualVertex24_pos]; exact vec4_eq_and_smul s0 s1 hz2e hz3e hm0e hm1e hm2e hm3e
    · refine ⟨posIdx 3, ?_⟩; rw [dualVertex24_pos]; exact vec4_eq_and_smul s0 s1 hz2e hz3e hm0e hm1e hm2e hm3e
  · have := z1_of_m_pos 0 p0; have := z1_of_m_pos 1 p1; have := z1_of_m_pos 3 p3; linarith
  · have := z1_of_m_pos 0 p0; have := z1_of_m_pos 1 p1; have := z1_of_m_pos 2 p2; linarith
  · have := z1_of_m_pos 0 p0; have := z1_of_m_pos 1 p1; have := z1_of_m_pos 2 p2; linarith

private def nz (x : ℚ) : ℕ := if 0 < x then 1 else 0

private theorem block4_ge_two {w0 w1 w2 w3 : ℚ}
    (_h0 : 0 ≤ w0) (_h1 : 0 ≤ w1) (_h2 : 0 ≤ w2) (_h3 : 0 ≤ w3)
    (hoff : w0 + w3 = w1 + w2) (hpos : 0 < w0 + w1 + w2 + w3) :
    2 ≤ nz w0 + nz w1 + nz w2 + nz w3 := by
  have hd : 0 < w0 + w3 := by linarith
  have hc : 0 < w1 + w2 := by linarith
  have hL : 1 ≤ nz w0 + nz w3 := by
    dsimp [nz]; split_ifs <;> first | omega | linarith
  have hR : 1 ≤ nz w1 + nz w2 := by
    dsimp [nz]; split_ifs <;> first | omega | linarith
  omega

private theorem block4_eq_four {w0 w1 w2 w3 : ℚ}
    (hoff : w0 + w3 = w1 + w2)
    (hm1 : (w0 + w1) - (w2 + w3) = 0)
    (hm2 : (w0 + w2) - (w1 + w3) = 0)
    (hpos : 0 < w0 + w1 + w2 + w3) :
    nz w0 + nz w1 + nz w2 + nz w3 = 4 := by
  have p0 : 0 < w0 := by linarith
  have p1 : 0 < w1 := by linarith
  have p2 : 0 < w2 := by linarith
  have p3 : 0 < w3 := by linarith
  simp [nz, p0, p1, p2, p3]

private theorem expand_dual24_sum (W : Fin 24 → ℚ) (g : Vec4 → ℚ) :
    ∑ a : Fin 24, W a * g (dualVertex24 a) =
      (W 0 * g (v4 1 1 0 0) + W 1 * g (v4 1 (-1) 0 0) + W 2 * g (v4 (-1) 1 0 0) + W 3 * g (v4 (-1) (-1) 0 0)) +
      (W 4 * g (v4 0 0 1 1) + W 5 * g (v4 0 0 1 (-1)) + W 6 * g (v4 0 0 (-1) 1) + W 7 * g (v4 0 0 (-1) (-1))) +
      (W 8 * g (v4 1 0 1 0) + W 9 * g (v4 1 0 (-1) 0) + W 10 * g (v4 (-1) 0 1 0) + W 11 * g (v4 (-1) 0 (-1) 0)) +
      (W 12 * g (v4 0 1 0 1) + W 13 * g (v4 0 1 0 (-1)) + W 14 * g (v4 0 (-1) 0 1) + W 15 * g (v4 0 (-1) 0 (-1))) +
      (W 16 * g (v4 1 0 0 1) + W 17 * g (v4 1 0 0 (-1)) + W 18 * g (v4 (-1) 0 0 1) + W 19 * g (v4 (-1) 0 0 (-1))) +
      (W 20 * g (v4 0 1 1 0) + W 21 * g (v4 0 1 (-1) 0) + W 22 * g (v4 0 (-1) 1 0) + W 23 * g (v4 0 (-1) (-1) 0)) := by
  rw [sum_fin24_halves, sum_fin12, sum_fin12]
  simp only [dualVertex24_pos, dualVertex24_neg, dualHalf0, dualHalf1]
  change (W 0 * _ + W 1 * _ + W 2 * _ + W 3 * _ + W 4 * _ + W 5 * _ +
          W 6 * _ + W 7 * _ + W 8 * _ + W 9 * _ + W 10 * _ + W 11 * _) +
         (W 12 * _ + W 13 * _ + W 14 * _ + W 15 * _ + W 16 * _ + W 17 * _ +
          W 18 * _ + W 19 * _ + W 20 * _ + W 21 * _ + W 22 * _ + W 23 * _) = _
  ring

private theorem dual24_blocks_ge_eight (W : Fin 24 → ℚ)
    (hW_nonneg : ∀ a, 0 ≤ W a)
    (hBtot : (W 0 + W 1 + W 2 + W 3) + (W 4 + W 5 + W 6 + W 7) +
             (W 8 + W 9 + W 10 + W 11) + (W 12 + W 13 + W 14 + W 15) +
             (W 16 + W 17 + W 18 + W 19) + (W 20 + W 21 + W 22 + W 23) = 1)
    (hB01 : W 0 + W 1 + W 2 + W 3 = W 4 + W 5 + W 6 + W 7)
    (hB23 : W 8 + W 9 + W 10 + W 11 = W 12 + W 13 + W 14 + W 15)
    (hB45 : W 16 + W 17 + W 18 + W 19 = W 20 + W 21 + W 22 + W 23)
    (hoff0 : W 0 + W 3 = W 1 + W 2)
    (hoff1 : W 4 + W 7 = W 5 + W 6)
    (hoff2 : W 8 + W 11 = W 9 + W 10)
    (hoff3 : W 12 + W 15 = W 13 + W 14)
    (hoff4 : W 16 + W 19 = W 17 + W 18)
    (hoff5 : W 20 + W 23 = W 21 + W 22)
    (hM0 : (W 0 + W 1 - (W 2 + W 3)) + (W 8 + W 9 - (W 10 + W 11)) + (W 16 + W 17 - (W 18 + W 19)) = 0)
    (hM1 : (W 0 + W 2 - (W 1 + W 3)) + (W 12 + W 13 - (W 14 + W 15)) + (W 20 + W 21 - (W 22 + W 23)) = 0)
    (hM2 : (W 4 + W 5 - (W 6 + W 7)) + (W 8 + W 10 - (W 9 + W 11)) + (W 20 + W 22 - (W 21 + W 23)) = 0)
    (hM3 : (W 4 + W 6 - (W 5 + W 7)) + (W 12 + W 14 - (W 13 + W 15)) + (W 16 + W 18 - (W 17 + W 19)) = 0) :
    8 ≤ ∑ a : Fin 24, nz (W a) := by
  set B0 := W 0 + W 1 + W 2 + W 3
  set B1 := W 4 + W 5 + W 6 + W 7
  set B2 := W 8 + W 9 + W 10 + W 11
  set B3 := W 12 + W 13 + W 14 + W 15
  set B4 := W 16 + W 17 + W 18 + W 19
  set B5 := W 20 + W 21 + W 22 + W 23
  have hB0_nn : 0 ≤ B0 := by linarith [hW_nonneg 0, hW_nonneg 1, hW_nonneg 2, hW_nonneg 3]
  have hB2_nn : 0 ≤ B2 := by linarith [hW_nonneg 8, hW_nonneg 9, hW_nonneg 10, hW_nonneg 11]
  have hB4_nn : 0 ≤ B4 := by linarith [hW_nonneg 16, hW_nonneg 17, hW_nonneg 18, hW_nonneg 19]
  rw [sum_fin24]
  rcases eq_or_lt_of_le hB0_nn with z0 | pB0 <;>
  rcases eq_or_lt_of_le hB2_nn with z2 | pB2 <;>
  rcases eq_or_lt_of_le hB4_nn with z4 | pB4
  · linarith
  · have w8 := hW_nonneg 8; have w9 := hW_nonneg 9; have w10 := hW_nonneg 10; have w11 := hW_nonneg 11
    have w12 := hW_nonneg 12; have w13 := hW_nonneg 13; have w14 := hW_nonneg 14; have w15 := hW_nonneg 15
    have w0 := hW_nonneg 0; have w1 := hW_nonneg 1; have w2 := hW_nonneg 2; have w3 := hW_nonneg 3
    have w4 := hW_nonneg 4; have w5 := hW_nonneg 5; have w6 := hW_nonneg 6; have w7 := hW_nonneg 7
    have c4 := block4_eq_four hoff4 (by linarith) (by linarith) pB4
    have c5 := block4_eq_four hoff5 (by linarith) (by linarith) (by linarith : 0 < B5)
    omega
  · have w16 := hW_nonneg 16; have w17 := hW_nonneg 17; have w18 := hW_nonneg 18; have w19 := hW_nonneg 19
    have w20 := hW_nonneg 20; have w21 := hW_nonneg 21; have w22 := hW_nonneg 22; have w23 := hW_nonneg 23
    have w0 := hW_nonneg 0; have w1 := hW_nonneg 1; have w2 := hW_nonneg 2; have w3 := hW_nonneg 3
    have w4 := hW_nonneg 4; have w5 := hW_nonneg 5; have w6 := hW_nonneg 6; have w7 := hW_nonneg 7
    have c2 := block4_eq_four hoff2 (by linarith) (by linarith) pB2
    have c3 := block4_eq_four hoff3 (by linarith) (by linarith) (by linarith : 0 < B3)
    omega
  · have c2 := block4_ge_two (hW_nonneg 8) (hW_nonneg 9) (hW_nonneg 10) (hW_nonneg 11) hoff2 pB2
    have c3 := block4_ge_two (hW_nonneg 12) (hW_nonneg 13) (hW_nonneg 14) (hW_nonneg 15) hoff3 (by linarith)
    have c4 := block4_ge_two (hW_nonneg 16) (hW_nonneg 17) (hW_nonneg 18) (hW_nonneg 19) hoff4 pB4
    have c5 := block4_ge_two (hW_nonneg 20) (hW_nonneg 21) (hW_nonneg 22) (hW_nonneg 23) hoff5 (by linarith)
    omega
  · have w8 := hW_nonneg 8; have w9 := hW_nonneg 9; have w10 := hW_nonneg 10; have w11 := hW_nonneg 11
    have w12 := hW_nonneg 12; have w13 := hW_nonneg 13; have w14 := hW_nonneg 14; have w15 := hW_nonneg 15
    have w16 := hW_nonneg 16; have w17 := hW_nonneg 17; have w18 := hW_nonneg 18; have w19 := hW_nonneg 19
    have w20 := hW_nonneg 20; have w21 := hW_nonneg 21; have w22 := hW_nonneg 22; have w23 := hW_nonneg 23
    have c0 := block4_eq_four hoff0 (by linarith) (by linarith) pB0
    have c1 := block4_eq_four hoff1 (by linarith) (by linarith) (by linarith : 0 < B1)
    omega
  · have c0 := block4_ge_two (hW_nonneg 0) (hW_nonneg 1) (hW_nonneg 2) (hW_nonneg 3) hoff0 pB0
    have c1 := block4_ge_two (hW_nonneg 4) (hW_nonneg 5) (hW_nonneg 6) (hW_nonneg 7) hoff1 (by linarith)
    have c4 := block4_ge_two (hW_nonneg 16) (hW_nonneg 17) (hW_nonneg 18) (hW_nonneg 19) hoff4 pB4
    have c5 := block4_ge_two (hW_nonneg 20) (hW_nonneg 21) (hW_nonneg 22) (hW_nonneg 23) hoff5 (by linarith)
    omega
  · have c0 := block4_ge_two (hW_nonneg 0) (hW_nonneg 1) (hW_nonneg 2) (hW_nonneg 3) hoff0 pB0
    have c1 := block4_ge_two (hW_nonneg 4) (hW_nonneg 5) (hW_nonneg 6) (hW_nonneg 7) hoff1 (by linarith)
    have c2 := block4_ge_two (hW_nonneg 8) (hW_nonneg 9) (hW_nonneg 10) (hW_nonneg 11) hoff2 pB2
    have c3 := block4_ge_two (hW_nonneg 12) (hW_nonneg 13) (hW_nonneg 14) (hW_nonneg 15) hoff3 (by linarith)
    omega
  · have c0 := block4_ge_two (hW_nonneg 0) (hW_nonneg 1) (hW_nonneg 2) (hW_nonneg 3) hoff0 pB0
    have c1 := block4_ge_two (hW_nonneg 4) (hW_nonneg 5) (hW_nonneg 6) (hW_nonneg 7) hoff1 (by linarith)
    have c2 := block4_ge_two (hW_nonneg 8) (hW_nonneg 9) (hW_nonneg 10) (hW_nonneg 11) hoff2 pB2
    have c3 := block4_ge_two (hW_nonneg 12) (hW_nonneg 13) (hW_nonneg 14) (hW_nonneg 15) hoff3 (by linarith)
    omega

private theorem dual24_weights_support_ge_eight (W : Fin 24 → ℚ)
    (hW_nonneg : ∀ a, 0 ≤ W a)
    (hW_sum : ∑ a : Fin 24, W a = 1)
    (hW_mean : ∀ i : Fin 4, ∑ a : Fin 24, W a * dualVertex24 a i = 0)
    (hW_mom : ∀ i i' : Fin 4,
      ∑ a : Fin 24, W a * (dualVertex24 a i * dualVertex24 a i') =
        if i = i' then 1 / 2 else 0) :
    8 ≤ ∑ a : Fin 24, nz (W a) := by
  set B0 := W 0 + W 1 + W 2 + W 3
  set B1 := W 4 + W 5 + W 6 + W 7
  set B2 := W 8 + W 9 + W 10 + W 11
  set B3 := W 12 + W 13 + W 14 + W 15
  set B4 := W 16 + W 17 + W 18 + W 19
  set B5 := W 20 + W 21 + W 22 + W 23
  have hBtot : B0 + B1 + B2 + B3 + B4 + B5 = 1 := by
    have := hW_sum; rw [sum_fin24] at this; linarith
  have hD0 : B0 + B2 + B4 = 1 / 2 := by
    have := (expand_dual24_sum W (fun v => v 0 * v 0)).symm.trans (hW_mom 0 0)
    dsimp only [v4_0, v4_1, v4_2, v4_3] at this; change _ = (1 / 2 : ℚ) at this; linarith
  have hD1 : B0 + B3 + B5 = 1 / 2 := by
    have := (expand_dual24_sum W (fun v => v 1 * v 1)).symm.trans (hW_mom 1 1)
    dsimp only [v4_0, v4_1, v4_2, v4_3] at this; change _ = (1 / 2 : ℚ) at this; linarith
  have hD2 : B1 + B2 + B5 = 1 / 2 := by
    have := (expand_dual24_sum W (fun v => v 2 * v 2)).symm.trans (hW_mom 2 2)
    dsimp only [v4_0, v4_1, v4_2, v4_3] at this; change _ = (1 / 2 : ℚ) at this; linarith
  have hD3 : B1 + B3 + B4 = 1 / 2 := by
    have := (expand_dual24_sum W (fun v => v 3 * v 3)).symm.trans (hW_mom 3 3)
    dsimp only [v4_0, v4_1, v4_2, v4_3] at this; change _ = (1 / 2 : ℚ) at this; linarith
  have hoff0 : W 0 + W 3 = W 1 + W 2 := by
    have := (expand_dual24_sum W (fun v => v 0 * v 1)).symm.trans (hW_mom 0 1)
    dsimp only [v4_0, v4_1, v4_2, v4_3] at this; change _ = (0 : ℚ) at this; linarith
  have hoff1 : W 4 + W 7 = W 5 + W 6 := by
    have := (expand_dual24_sum W (fun v => v 2 * v 3)).symm.trans (hW_mom 2 3)
    dsimp only [v4_0, v4_1, v4_2, v4_3] at this; change _ = (0 : ℚ) at this; linarith
  have hoff2 : W 8 + W 11 = W 9 + W 10 := by
    have := (expand_dual24_sum W (fun v => v 0 * v 2)).symm.trans (hW_mom 0 2)
    dsimp only [v4_0, v4_1, v4_2, v4_3] at this; change _ = (0 : ℚ) at this; linarith
  have hoff3 : W 12 + W 15 = W 13 + W 14 := by
    have := (expand_dual24_sum W (fun v => v 1 * v 3)).symm.trans (hW_mom 1 3)
    dsimp only [v4_0, v4_1, v4_2, v4_3] at this; change _ = (0 : ℚ) at this; linarith
  have hoff4 : W 16 + W 19 = W 17 + W 18 := by
    have := (expand_dual24_sum W (fun v => v 0 * v 3)).symm.trans (hW_mom 0 3)
    dsimp only [v4_0, v4_1, v4_2, v4_3] at this; change _ = (0 : ℚ) at this; linarith
  have hoff5 : W 20 + W 23 = W 21 + W 22 := by
    have := (expand_dual24_sum W (fun v => v 1 * v 2)).symm.trans (hW_mom 1 2)
    dsimp only [v4_0, v4_1, v4_2, v4_3] at this; change _ = (0 : ℚ) at this; linarith
  have hM0 : (W 0 + W 1 - (W 2 + W 3)) + (W 8 + W 9 - (W 10 + W 11)) + (W 16 + W 17 - (W 18 + W 19)) = 0 := by
    have := (expand_dual24_sum W (fun v => v 0)).symm.trans (hW_mean 0)
    dsimp only [v4_0, v4_1, v4_2, v4_3] at this; linarith
  have hM1 : (W 0 + W 2 - (W 1 + W 3)) + (W 12 + W 13 - (W 14 + W 15)) + (W 20 + W 21 - (W 22 + W 23)) = 0 := by
    have := (expand_dual24_sum W (fun v => v 1)).symm.trans (hW_mean 1)
    dsimp only [v4_0, v4_1, v4_2, v4_3] at this; linarith
  have hM2 : (W 4 + W 5 - (W 6 + W 7)) + (W 8 + W 10 - (W 9 + W 11)) + (W 20 + W 22 - (W 21 + W 23)) = 0 := by
    have := (expand_dual24_sum W (fun v => v 2)).symm.trans (hW_mean 2)
    dsimp only [v4_0, v4_1, v4_2, v4_3] at this; linarith
  have hM3 : (W 4 + W 6 - (W 5 + W 7)) + (W 12 + W 14 - (W 13 + W 15)) + (W 16 + W 18 - (W 17 + W 19)) = 0 := by
    have := (expand_dual24_sum W (fun v => v 3)).symm.trans (hW_mean 3)
    dsimp only [v4_0, v4_1, v4_2, v4_3] at this; linarith
  exact dual24_blocks_ge_eight W hW_nonneg hBtot (by linarith) (by linarith) (by linarith)
    hoff0 hoff1 hoff2 hoff3 hoff4 hoff5 hM0 hM1 hM2 hM3

/-- **Minimum Ontic Cardinality (`K ≥ 8`) for Universal Noncontextuality at `λ = 1/2`**:
Every universally noncontextual (simplex-embedding) model of the 24-cell subtheory at the threshold
`λ = 1/2` requires at least `8` ontic states (matching our 8-state model `dual16`). -/
theorem universal_at_half_min_states (K : ℕ)
    (h : UniversalNoncontextualModel K (1 / 2)) : 8 ≤ K := by
  obtain ⟨mu, xp, xn, hmu, hxi, hpnc, hmnc, hrep⟩ := h.exists_model
  have hpw := (UniversalNoncontextualModel.mk ⟨mu, xp, xn, hmu, hxi, hpnc, hmnc, hrep⟩).toPrep.toPairwise
  obtain ⟨_, _, _, _, hpw_eq, _⟩ := hpw.exists_model
  -- Note: extract pairwise property directly on `mu`:
  have hmu_pw : ∀ a b c d : Fin 24, vertex24 a + vertex24 b = vertex24 c + vertex24 d →
      ∀ ω, mu a ω + mu b ω = mu c ω + mu d ω := by
    intro a b c d habcd ω
    let wL : Fin 24 → ℚ := fun x => (if x = a then 1/2 else 0) + (if x = b then 1/2 else 0)
    let wR : Fin 24 → ℚ := fun x => (if x = c then 1/2 else 0) + (if x = d then 1/2 else 0)
    have hwL : IsProbDist wL := ⟨fun x => by dsimp [wL]; split_ifs <;> norm_num,
      by simp [wL, Finset.sum_add_distrib]; norm_num⟩
    have hwR : IsProbDist wR := ⟨fun x => by dsimp [wR]; split_ifs <;> norm_num,
      by simp [wR, Finset.sum_add_distrib]; norm_num⟩
    have hvec : ∑ x, wL x • vertex24 x = ∑ x, wR x • vertex24 x := by
      ext i
      simp only [wL, wR, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, add_mul,
        Finset.sum_add_distrib, ite_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]
      have hi := congrFun habcd i; simp only [Pi.add_apply] at hi; linarith
    have heq := hpnc wL wR hwL hwR hvec ω
    simp only [wL, wR, add_mul, Finset.sum_add_distrib, ite_mul, zero_mul,
      Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte] at heq
    linarith
  clear hpw_eq
  let p : Fin K → ℚ := fun ω => (mu (posIdx 0) ω + mu (negIdx 0) ω) / 2
  let m : Fin K → Vec4 := fun ω i =>
    (mu (posIdx ⟨i.1, by omega⟩) ω - mu (negIdx ⟨i.1, by omega⟩) ω) / 2
  let z : Fin K → Vec4 := fun ω i => xp ⟨i.1, by omega⟩ ω - xn ⟨i.1, by omega⟩ ω
  have hlin_mu : ∀ ω (j : Fin 12), mu (posIdx j) ω = p ω + dot4 (axis12 j) (m ω) ∧
      mu (negIdx j) ω = p ω - dot4 (axis12 j) (m ω) := fun ω j => mu_linear_of_pairwise hmu_pw ω j
  have hlin_xi : ∀ ω (j : Fin 12), xp j ω = (1 + dot4 (axis12 j) (z ω)) / 2 :=
    fun ω j => (xi_linear_of_meas_nc hxi hmnc ω j).1
  have hp_nonneg : ∀ ω, 0 ≤ p ω := fun ω => by
    dsimp [p]; linarith [(hmu (posIdx 0)).1 ω, (hmu (negIdx 0)).1 ω]
  have hp_sum : ∑ ω, p ω = 1 := by
    dsimp [p]; rw [← Finset.sum_div, Finset.sum_add_distrib, (hmu (posIdx 0)).2, (hmu (negIdx 0)).2]
    norm_num
  have hm_bounds : ∀ ω, (∀ i : Fin 4, |m ω i| ≤ p ω) ∧
      |m ω 0| + |m ω 1| + |m ω 2| + |m ω 3| ≤ 2 * p ω := by
    intro ω
    have hax : ∀ j : Fin 12, |dot4 (axis12 j) (m ω)| ≤ p ω := fun j => by
      have hp0 := (hmu (posIdx j)).1 ω; have hn0 := (hmu (negIdx j)).1 ω
      rw [(hlin_mu ω j).1] at hp0; rw [(hlin_mu ω j).2] at hn0
      exact abs_le.mpr ⟨by linarith, by linarith⟩
    obtain ⟨b0, b1, b2, b3, bs⟩ := dual_polytope_bounds_of_axis12 (m ω) (p ω) hax
    exact ⟨fun i => by fin_cases i <;> assumption, bs⟩
  have hz_bounds : ∀ ω, (∀ i : Fin 4, |z ω i| ≤ 1) ∧
      |z ω 0| + |z ω 1| + |z ω 2| + |z ω 3| ≤ 2 := by
    intro ω
    have hax : ∀ j : Fin 12, |dot4 (axis12 j) (z ω)| ≤ 1 := fun j => by
      have h1 := (hxi j ω).1
      have h2 : xp j ω ≤ 1 := by linarith [(hxi j ω).2.1, (hxi j ω).2.2]
      rw [hlin_xi ω j] at h1 h2
      exact abs_le.mpr ⟨by linarith, by linarith⟩
    obtain ⟨b0, b1, b2, b3, bs⟩ := dual_polytope_bounds_of_axis12 (z ω) 1 hax
    exact ⟨fun i => by fin_cases i <;> assumption, by simpa using bs⟩
  have hm_zero : ∀ i : Fin 4, ∑ ω, m ω i = 0 := fun i => by
    dsimp [m]
    rw [← Finset.sum_div, Finset.sum_sub_distrib,
        (hmu (posIdx ⟨i.1, by omega⟩)).2, (hmu (negIdx ⟨i.1, by omega⟩)).2]
    norm_num
  have hmom : ∀ i i' : Fin 4, ∑ ω, z ω i * m ω i' = if i = i' then 1 / 2 else 0 := by
    intro i i'
    let ji : Fin 12 := ⟨i.1, by omega⟩
    let ji' : Fin 12 := ⟨i'.1, by omega⟩
    have hpj := hrep (posIdx ji') ji
    have hnj := hrep (negIdx ji') ji
    rw [vertex24_pos] at hpj
    rw [vertex24_neg, dot4_neg_right] at hnj
    have hxp_i : ∀ ω, xp ji ω = (1 + z ω i) / 2 := fun ω => by
      dsimp [z, ji]; linarith [(hxi ⟨i.1, by omega⟩ ω).2.2]
    have hmu_i' : ∀ ω, mu (posIdx ji') ω - mu (negIdx ji') ω = 2 * m ω i' := fun ω => by
      dsimp [m, ji']; ring
    have hterm : ∀ ω, z ω i * m ω i' =
        xp ji ω * mu (posIdx ji') ω - xp ji ω * mu (negIdx ji') ω - m ω i' := fun ω => by
      have hz' : z ω i = 2 * xp ji ω - 1 := by linarith [hxp_i ω]
      have hm' : m ω i' = (mu (posIdx ji') ω - mu (negIdx ji') ω) / 2 := by linarith [hmu_i' ω]
      rw [hz', hm']; ring
    simp_rw [hterm, Finset.sum_sub_distrib, hpj, hnj, hm_zero i']
    have hdelta : dot4 (axis12 ji) (axis12 ji') = if i = i' then 1 else 0 := by
      dsimp [ji, ji']; fin_cases i <;> fin_cases i' <;> norm_num [axis12, dot4]
    rw [hdelta]; split_ifs <;> ring
  have hdot_le : ∀ ω, dot4 (z ω) (m ω) ≤ 2 * p ω := by
    intro ω
    obtain ⟨hzi, _⟩ := hz_bounds ω
    obtain ⟨_, hms⟩ := hm_bounds ω
    have ht : ∀ i : Fin 4, z ω i * m ω i ≤ |m ω i| := fun i => by
      calc z ω i * m ω i ≤ |z ω i * m ω i| := le_abs_self _
        _ = |z ω i| * |m ω i| := abs_mul _ _
        _ ≤ 1 * |m ω i| := mul_le_mul_of_nonneg_right (hzi i) (abs_nonneg _)
        _ = |m ω i| := one_mul _
    unfold dot4; linarith [ht 0, ht 1, ht 2, ht 3]
  have hdot_eq : ∀ ω, dot4 (z ω) (m ω) = 2 * p ω := by
    have hsum_eq : ∑ ω, (2 * p ω - dot4 (z ω) (m ω)) = 0 := by
      have htr : ∑ ω, dot4 (z ω) (m ω) = 2 := by
        unfold dot4
        simp only [Finset.sum_add_distrib, hmom]
        norm_num
      rw [Finset.sum_sub_distrib, ← Finset.mul_sum, hp_sum, htr]; ring
    intro ω
    have h0 := (Finset.sum_eq_zero_iff_of_nonneg
      (fun ω' _ => sub_nonneg.mpr (hdot_le ω'))).mp hsum_eq ω (Finset.mem_univ ω)
    linarith
  have htight : ∀ ω, 0 < p ω → ∃ a : Fin 24, z ω = dualVertex24 a ∧ m ω = p ω • dualVertex24 a :=
    fun ω hpω => eq_dualVertex24_of_tight (z ω) (m ω) (p ω) hpω
      (hz_bounds ω).1 (hz_bounds ω).2 (hm_bounds ω).1 (hm_bounds ω).2 (hdot_eq ω)
  -- Group weights by the 24 dual vertices
  let F : Fin 24 → Finset (Fin K) := fun a =>
    Finset.univ.filter (fun ω => 0 < p ω ∧ z ω = dualVertex24 a)
  let W : Fin 24 → ℚ := fun a => ∑ ω ∈ F a, p ω
  have hF_disj : ∀ a b : Fin 24, a ≠ b → Disjoint (F a) (F b) := by
    intro a b hab
    rw [Finset.disjoint_filter]
    intro ω _ ha hb
    exact hab (dualVertex24_injective (ha.2.symm.trans hb.2))
  have hW_nonneg : ∀ a, 0 ≤ W a := fun a =>
    Finset.sum_nonneg fun ω _ => hp_nonneg ω
  have hnz_le_card : ∀ a, nz (W a) ≤ (F a).card := by
    intro a
    dsimp [nz]
    split_ifs with hpos
    · by_contra hlt
      have hempty : F a = ∅ := Finset.card_eq_zero.mp (by omega)
      simp [W, hempty] at hpos
    · exact Nat.zero_le _
  have hsum_nz_le_K : ∑ a : Fin 24, nz (W a) ≤ K := by
    calc ∑ a : Fin 24, nz (W a)
        ≤ ∑ a : Fin 24, (F a).card := Finset.sum_le_sum fun a _ => hnz_le_card a
      _ = (Finset.univ.biUnion F).card :=
          (Finset.card_biUnion (fun a _ b _ hab => hF_disj a b hab)).symm
      _ ≤ (Finset.univ : Finset (Fin K)).card := Finset.card_le_card (Finset.subset_univ _)
      _ = K := by simp
  -- Transfer expectations from `Fin K` to `W : Fin 24 → ℚ`
  have hbiU : Finset.univ.biUnion F = Finset.univ.filter (fun ω => 0 < p ω) := by
    ext ω
    simp only [F, Finset.mem_biUnion, Finset.mem_univ, true_and, Finset.mem_filter]
    exact ⟨fun ⟨a, hpω, _⟩ => hpω, fun hpω => let ⟨a, hza, _⟩ := htight ω hpω; ⟨a, hpω, hza⟩⟩
  have transfer : ∀ g : Vec4 → ℚ,
      ∑ ω : Fin K, p ω * g (z ω) = ∑ a : Fin 24, W a * g (dualVertex24 a) := by
    intro g
    have hfilter : ∑ ω : Fin K, p ω * g (z ω) =
        ∑ ω ∈ Finset.univ.filter (fun ω => 0 < p ω), p ω * g (z ω) := by
      symm
      refine Finset.sum_subset (Finset.filter_subset _ _) fun ω _ hnot => ?_
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hnot
      have hp0 : p ω = 0 := le_antisymm (not_lt.mp hnot) (hp_nonneg ω)
      rw [hp0, zero_mul]
    rw [hfilter, ← hbiU, Finset.sum_biUnion (fun a _ b _ hab => hF_disj a b hab)]
    refine Finset.sum_congr rfl fun a _ => ?_
    dsimp [W]
    rw [Finset.sum_mul]
    refine Finset.sum_congr rfl fun ω hω => ?_
    simp only [F, Finset.mem_filter] at hω
    rw [hω.2.2]
  have hm_eq_pz : ∀ ω (i : Fin 4), m ω i = p ω * z ω i := by
    intro ω i
    rcases eq_or_lt_of_le (hp_nonneg ω) with hp0 | hpω
    · have hmi := (hm_bounds ω).1 i
      rw [← hp0] at hmi
      have : m ω i = 0 := abs_eq_zero.mp (le_antisymm hmi (abs_nonneg _))
      rw [this, ← hp0, zero_mul]
    · obtain ⟨a, hza, hma⟩ := htight ω hpω
      rw [hma, hza]; rfl
  have hW_sum : ∑ a : Fin 24, W a = 1 := by
    have := transfer (fun _ => 1)
    simp only [mul_one] at this
    rw [← this, hp_sum]
  have hW_mean : ∀ i : Fin 4, ∑ a : Fin 24, W a * dualVertex24 a i = 0 := by
    intro i
    rw [← transfer (fun v => v i)]
    simp_rw [← hm_eq_pz, hm_zero i]
  have hW_mom : ∀ i i' : Fin 4,
      ∑ a : Fin 24, W a * (dualVertex24 a i * dualVertex24 a i') =
        if i = i' then 1 / 2 else 0 := by
    intro i i'
    rw [← transfer (fun v => v i * v i')]
    have : ∀ ω, p ω * (z ω i * z ω i') = z ω i * m ω i' := fun ω => by
      rw [hm_eq_pz ω i']; ring
    simp_rw [this, hmom i i']
  exact le_trans (dual24_weights_support_ge_eight W hW_nonneg hW_sum hW_mean hW_mom) hsum_nz_le_K

/-- Triality bound: for any `z ∈ P°`, at most `6` of the `24` pure states satisfy `v · z = 1`
(at most `2` in each of the three orthonormal frames `𝒜, ℬ, 𝒞`). -/
private theorem tight_vertices_le_six (z : Vec4)
    (hz : ∀ j : Fin 12, |dot4 (axis12 j) z| ≤ 1) :
    (Finset.univ.filter (fun a : Fin 24 => dot4 (vertex24 a) z = 1)).card ≤ 6 := by
  have ind_le_abs : ∀ x : ℚ,
      ((if x = 1 then (1 : ℕ) else 0) + (if -x = 1 then 1 else 0) : ℕ) ≤ |x| := by
    intro x
    by_cases h1 : x = 1
    · subst h1; norm_num
    · by_cases h2 : -x = 1
      · have hx : x = -1 := by linarith
        subst hx; norm_num
      · simp [h1, h2, abs_nonneg]
  have frame4_le_two : ∀ x0 x1 x2 x3 : ℚ, |x0| + |x1| + |x2| + |x3| ≤ 2 →
      (if x0 = 1 then 1 else 0) + (if -x0 = 1 then 1 else 0) +
      (if x1 = 1 then 1 else 0) + (if -x1 = 1 then 1 else 0) +
      (if x2 = 1 then 1 else 0) + (if -x2 = 1 then 1 else 0) +
      (if x3 = 1 then 1 else 0) + (if -x3 = 1 then 1 else 0) ≤ 2 := by
    intro x0 x1 x2 x3 hsum
    have q0 := ind_le_abs x0; have q1 := ind_le_abs x1
    have q2 := ind_le_abs x2; have q3 := ind_le_abs x3
    have hq : (((if x0 = 1 then 1 else 0) + (if -x0 = 1 then 1 else 0) +
        (if x1 = 1 then 1 else 0) + (if -x1 = 1 then 1 else 0) +
        (if x2 = 1 then 1 else 0) + (if -x2 = 1 then 1 else 0) +
        (if x3 = 1 then 1 else 0) + (if -x3 = 1 then 1 else 0) : ℕ) : ℚ) ≤ 2 := by
      push_cast at q0 q1 q2 q3 ⊢
      linarith
    exact_mod_cast hq
  -- Frame A coordinates
  obtain ⟨_, _, _, _, hsumA⟩ := dual_polytope_bounds_of_axis12 z 1 hz
  -- Frame B coordinates: b_k = dot4 (axis12 (4+k)) z; note (b0 ± b1 ± b2 ± b3)/2 are in Frame A ∪ C!
  set b0 := dot4 (axis12 4) z; set b1 := dot4 (axis12 5) z
  set b2 := dot4 (axis12 6) z; set b3 := dot4 (axis12 7) z
  have hB_vec : ∀ j : Fin 12, |dot4 (axis12 j) (v4 b0 b1 b2 b3)| ≤ 1 := by
    intro j
    fin_cases j <;> dsimp only [axis12, dot4, v4_0, v4_1, v4_2, v4_3]
    · simpa [b0] using hz 4
    · simpa [b1] using hz 5
    · simpa [b2] using hz 6
    · simpa [b3] using hz 7
    · convert hz 0 using 2; simp [b0, b1, b2, b3, axis12, dot4]; ring
    · convert hz 1 using 2; simp [b0, b1, b2, b3, axis12, dot4]; ring
    · convert hz 2 using 2; simp [b0, b1, b2, b3, axis12, dot4]; ring
    · convert hz 3 using 2; simp [b0, b1, b2, b3, axis12, dot4]; ring
    · convert hz 8 using 2; simp [b0, b1, b2, b3, axis12, dot4]; ring
    · convert hz 9 using 2; simp [b0, b1, b2, b3, axis12, dot4]; ring
    · convert hz 10 using 2; simp [b0, b1, b2, b3, axis12, dot4]; ring
    · rw [← abs_neg]; convert hz 11 using 2; simp [b0, b1, b2, b3, axis12, dot4]; ring
  obtain ⟨_, _, _, _, hsumB⟩ := dual_polytope_bounds_of_axis12 (v4 b0 b1 b2 b3) 1 hB_vec
  -- Frame C coordinates: c_k = dot4 (axis12 (8+k)) z
  set c0 := dot4 (axis12 8) z; set c1 := dot4 (axis12 9) z
  set c2 := dot4 (axis12 10) z; set c3 := dot4 (axis12 11) z
  have hC_vec : ∀ j : Fin 12, |dot4 (axis12 j) (v4 c0 c1 c2 c3)| ≤ 1 := by
    intro j
    fin_cases j <;> dsimp only [axis12, dot4, v4_0, v4_1, v4_2, v4_3]
    · simpa [c0] using hz 8
    · simpa [c1] using hz 9
    · simpa [c2] using hz 10
    · simpa [c3] using hz 11
    · convert hz 0 using 2; simp [c0, c1, c2, c3, axis12, dot4]; ring
    · convert hz 1 using 2; simp [c0, c1, c2, c3, axis12, dot4]; ring
    · convert hz 2 using 2; simp [c0, c1, c2, c3, axis12, dot4]; ring
    · rw [← abs_neg]; convert hz 3 using 2; simp [c0, c1, c2, c3, axis12, dot4]; ring
    · convert hz 4 using 2; simp [c0, c1, c2, c3, axis12, dot4]; ring
    · convert hz 5 using 2; simp [c0, c1, c2, c3, axis12, dot4]; ring
    · convert hz 6 using 2; simp [c0, c1, c2, c3, axis12, dot4]; ring
    · rw [← abs_neg]; convert hz 7 using 2; simp [c0, c1, c2, c3, axis12, dot4]; ring
  obtain ⟨_, _, _, _, hsumC⟩ := dual_polytope_bounds_of_axis12 (v4 c0 c1 c2 c3) 1 hC_vec
  have fA := frame4_le_two (dot4 (axis12 0) z) (dot4 (axis12 1) z) (dot4 (axis12 2) z) (dot4 (axis12 3) z)
    (by simpa [axis12, dot4] using hsumA)
  have fB := frame4_le_two b0 b1 b2 b3 (by simpa using hsumB)
  have fC := frame4_le_two c0 c1 c2 c3 (by simpa using hsumC)
  rw [Finset.card_filter, sum_fin24]
  have vneg : ∀ k : Fin 12, dot4 (vertex24 (negIdx k)) z = -dot4 (axis12 k) z := fun k => by
    rw [vertex24_neg, dot4_neg_left]
  have vpos : ∀ k : Fin 12, dot4 (vertex24 (posIdx k)) z = dot4 (axis12 k) z := fun k => by
    rw [vertex24_pos]
  change ((if dot4 (vertex24 (posIdx 0)) z = 1 then 1 else 0) +
          (if dot4 (vertex24 (posIdx 1)) z = 1 then 1 else 0) +
          (if dot4 (vertex24 (posIdx 2)) z = 1 then 1 else 0) +
          (if dot4 (vertex24 (posIdx 3)) z = 1 then 1 else 0)) +
         ((if dot4 (vertex24 (posIdx 4)) z = 1 then 1 else 0) +
          (if dot4 (vertex24 (posIdx 5)) z = 1 then 1 else 0) +
          (if dot4 (vertex24 (posIdx 6)) z = 1 then 1 else 0) +
          (if dot4 (vertex24 (posIdx 7)) z = 1 then 1 else 0)) +
         ((if dot4 (vertex24 (posIdx 8)) z = 1 then 1 else 0) +
          (if dot4 (vertex24 (posIdx 9)) z = 1 then 1 else 0) +
          (if dot4 (vertex24 (posIdx 10)) z = 1 then 1 else 0) +
          (if dot4 (vertex24 (posIdx 11)) z = 1 then 1 else 0)) +
         ((if dot4 (vertex24 (negIdx 0)) z = 1 then 1 else 0) +
          (if dot4 (vertex24 (negIdx 1)) z = 1 then 1 else 0) +
          (if dot4 (vertex24 (negIdx 2)) z = 1 then 1 else 0) +
          (if dot4 (vertex24 (negIdx 3)) z = 1 then 1 else 0)) +
         ((if dot4 (vertex24 (negIdx 4)) z = 1 then 1 else 0) +
          (if dot4 (vertex24 (negIdx 5)) z = 1 then 1 else 0) +
          (if dot4 (vertex24 (negIdx 6)) z = 1 then 1 else 0) +
          (if dot4 (vertex24 (negIdx 7)) z = 1 then 1 else 0)) +
         ((if dot4 (vertex24 (negIdx 8)) z = 1 then 1 else 0) +
          (if dot4 (vertex24 (negIdx 9)) z = 1 then 1 else 0) +
          (if dot4 (vertex24 (negIdx 10)) z = 1 then 1 else 0) +
          (if dot4 (vertex24 (negIdx 11)) z = 1 then 1 else 0)) ≤ 6
  simp only [vpos, vneg]
  dsimp only [b0, b1, b2, b3, c0, c1, c2, c3] at fB fC
  omega

/-- **Minimum Ontic Cardinality (`K ≥ 8`) for Generalized Measurement Noncontextuality at `λ = 1`**:
Every generalized measurement-noncontextual ontological model of the noiseless (`λ = 1`) 24-cell
subtheory requires at least `8` ontic states (matching our 8-state model `dual16`). -/
theorem meas_nc_at_one_min_states (K : ℕ)
    (h : MeasNoncontextualModel K 1) : 8 ≤ K := by
  obtain ⟨mu, xp, xn, hmu, hxi, hmnc, hrep⟩ := h.exists_model
  let z : Fin K → Vec4 := fun ω i => xp ⟨i.1, by omega⟩ ω - xn ⟨i.1, by omega⟩ ω
  have hlin : ∀ ω (j : Fin 12), xp j ω = (1 + dot4 (axis12 j) (z ω)) / 2 :=
    fun ω j => (xi_linear_of_meas_nc hxi hmnc ω j).1
  have hz_abs : ∀ ω (j : Fin 12), |dot4 (axis12 j) (z ω)| ≤ 1 := by
    intro ω j
    have h1 := (hxi j ω).1
    have h2 : xp j ω ≤ 1 := by linarith [(hxi j ω).2.1, (hxi j ω).2.2]
    rw [hlin ω j] at h1 h2
    exact abs_le.mpr ⟨by linarith, by linarith⟩
  have hzv_le : ∀ ω (a : Fin 24), dot4 (vertex24 a) (z ω) ≤ 1 := by
    intro ω a
    unfold vertex24; split_ifs with ha
    · exact (abs_le.mp (hz_abs ω ⟨a.1, ha⟩)).2
    · rw [dot4_neg_left]; linarith [(abs_le.mp (hz_abs ω ⟨a.1 - 12, by omega⟩)).1]
  have hmean : ∀ (a : Fin 24) (i : Fin 4), ∑ ω, mu a ω * z ω i = vertex24 a i := by
    intro a i
    let ji : Fin 12 := ⟨i.1, by omega⟩
    have hr := hrep a ji
    have hxp_i : ∀ ω, xp ji ω = (1 + z ω i) / 2 := fun ω => by
      dsimp [z, ji]; linarith [(hxi ⟨i.1, by omega⟩ ω).2.2]
    have hax_i : dot4 (axis12 ji) (vertex24 a) = vertex24 a i := by
      dsimp [ji]; fin_cases i <;> simp [axis12, dot4]
    rw [hax_i] at hr
    have hsplit : ∀ ω, xp ji ω * mu a ω = (mu a ω + mu a ω * z ω i) / 2 := fun ω => by
      rw [hxp_i ω]; ring
    simp_rw [hsplit, ← Finset.sum_div, Finset.sum_add_distrib, (hmu a).2] at hr
    linarith
  have hsupp_tight : ∀ (a : Fin 24) (ω : Fin K), 0 < mu a ω → dot4 (vertex24 a) (z ω) = 1 := by
    intro a ω hpos
    have hdot_sum : ∑ ω', mu a ω' * dot4 (vertex24 a) (z ω') = 1 := by
      have hlin4 : ∀ ω', mu a ω' * dot4 (vertex24 a) (z ω') =
          vertex24 a 0 * (mu a ω' * z ω' 0) + vertex24 a 1 * (mu a ω' * z ω' 1) +
          vertex24 a 2 * (mu a ω' * z ω' 2) + vertex24 a 3 * (mu a ω' * z ω' 3) := fun _ => by
        unfold dot4; ring
      simp_rw [hlin4, Finset.sum_add_distrib, ← Finset.mul_sum, hmean]
      exact vertex24_norm_sq a
    have hdiff_zero : ∑ ω', mu a ω' * (1 - dot4 (vertex24 a) (z ω')) = 0 := by
      have : ∀ ω', mu a ω' * (1 - dot4 (vertex24 a) (z ω')) =
          mu a ω' - mu a ω' * dot4 (vertex24 a) (z ω') := fun _ => by ring
      simp_rw [this, Finset.sum_sub_distrib, (hmu a).2, hdot_sum, sub_self]
    have hterm_zero := (Finset.sum_eq_zero_iff_of_nonneg
      (fun ω' _ => mul_nonneg ((hmu a).1 ω') (sub_nonneg.mpr (hzv_le ω' a)))).mp
      hdiff_zero ω (Finset.mem_univ ω)
    rcases mul_eq_zero.mp hterm_zero with h0 | h1
    · linarith
    · linarith
  -- Incidence double-count on {(a, ω) | dot4 (vertex24 a) (z ω) = 1}
  let T : Fin K → Finset (Fin 24) := fun ω =>
    Finset.univ.filter (fun a => dot4 (vertex24 a) (z ω) = 1)
  let S : Fin 24 → Finset (Fin K) := fun a =>
    Finset.univ.filter (fun ω => dot4 (vertex24 a) (z ω) = 1)
  have hdouble : ∑ ω : Fin K, (T ω).card = ∑ a : Fin 24, (S a).card := by
    simp only [T, S, Finset.card_filter]
    exact Finset.sum_comm
  -- Upper bound on ∑ ω, (T ω).card via A₁ = {ω | ∃ a, z ω = vertex24 a}
  let A1 : Finset (Fin K) := Finset.univ.filter (fun ω => ∃ a : Fin 24, z ω = vertex24 a)
  have hT_le : ∀ ω : Fin K, (T ω).card ≤ if ω ∈ A1 then 1 else 6 := by
    intro ω
    split_ifs with hω
    · simp only [A1, Finset.mem_filter, Finset.mem_univ, true_and] at hω
      obtain ⟨a₀, ha₀⟩ := hω
      have hsub : T ω ⊆ {a₀} := by
        intro a ha
        simp only [T, Finset.mem_filter, Finset.mem_univ, true_and, ha₀] at ha
        rw [Finset.mem_singleton]
        by_contra hne
        have := vertex24_dot_lt_one hne
        linarith
      exact le_trans (Finset.card_le_card hsub) (by simp)
    · exact tight_vertices_le_six (z ω) (hz_abs ω)
  have hupper : ∑ ω : Fin K, (T ω).card + 5 * A1.card ≤ 6 * K := by
    have h1 : ∑ ω : Fin K, (T ω).card ≤ ∑ ω : Fin K, (if ω ∈ A1 then 1 else 6) :=
      Finset.sum_le_sum fun ω _ => hT_le ω
    have h2 : ∑ ω : Fin K, ((if ω ∈ A1 then 1 else 6) + (if ω ∈ A1 then 5 else 0)) = 6 * K := by
      have : ∀ ω : Fin K, (if ω ∈ A1 then 1 else 6) + (if ω ∈ A1 then 5 else 0) = 6 := fun ω => by
        split_ifs <;> rfl
      simp [this, mul_comm]
    have h3 : ∑ ω : Fin K, (if ω ∈ A1 then 5 else 0) = 5 * A1.card := by
      simp [mul_comm]
    rw [Finset.sum_add_distrib, h3] at h2
    omega
  -- Lower bound on ∑ a, (S a).card via C₁ = {a | ∃ ω, z ω = vertex24 a}
  let C1 : Finset (Fin 24) := Finset.univ.filter (fun a => ∃ ω : Fin K, z ω = vertex24 a)
  have hC1_le_A1 : C1.card ≤ A1.card := by
    -- Injection from C1 to A1 picking a witness ω with z ω = vertex24 a
    have hex : ∀ a ∈ C1, ∃ ω ∈ A1, z ω = vertex24 a := by
      intro a ha
      simp only [C1, Finset.mem_filter, Finset.mem_univ, true_and] at ha
      obtain ⟨ω, hω⟩ := ha
      exact ⟨ω, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ⟨a, hω⟩⟩, hω⟩
    choose f hf_mem hf_eq using fun (a : {x // x ∈ C1}) => hex a.1 a.2
    have hinj : Function.Injective f := by
      intro a b hab
      have heq : vertex24 a.1 = vertex24 b.1 := by
        rw [← hf_eq a, ← hf_eq b, hab]
      exact Subtype.ext (vertex24_injective heq)
    calc C1.card = Fintype.card {x // x ∈ C1} := (Fintype.card_coe C1).symm
      _ ≤ Fintype.card {y // y ∈ A1} :=
          Fintype.card_le_of_injective (fun a => ⟨f a, hf_mem a⟩) (fun a b h => hinj (congrArg Subtype.val h))
      _ = A1.card := Fintype.card_coe A1
  have hS_ge : ∀ a : Fin 24, (if a ∈ C1 then 1 else 2) ≤ (S a).card := by
    intro a
    -- Positive support P_a = {ω | 0 < mu a ω} ⊆ S a
    let Pa : Finset (Fin K) := Finset.univ.filter (fun ω => 0 < mu a ω)
    have hPa_sub : Pa ⊆ S a := by
      intro ω hω
      simp only [Pa, S, Finset.mem_filter, Finset.mem_univ, true_and] at hω ⊢
      exact hsupp_tight a ω hω
    have hsum_Pa : ∑ ω ∈ Pa, mu a ω = 1 := by
      rw [← (hmu a).2]
      refine Finset.sum_subset (Finset.filter_subset _ _) fun ω _ hnot => ?_
      simp only [Pa, Finset.mem_filter, Finset.mem_univ, true_and] at hnot
      exact le_antisymm (not_lt.mp hnot) ((hmu a).1 ω)
    have hPa_pos : 1 ≤ Pa.card := by
      by_contra h0
      have hempty : Pa = ∅ := Finset.card_eq_zero.mp (by omega)
      simp [hempty] at hsum_Pa
    split_ifs with ha
    · exact le_trans hPa_pos (Finset.card_le_card hPa_sub)
    · suffices h2 : 2 ≤ Pa.card from le_trans h2 (Finset.card_le_card hPa_sub)
      by_contra hlt
      have hcard1 : Pa.card = 1 := by omega
      obtain ⟨ω₀, hω₀⟩ := Finset.card_eq_one.mp hcard1
      have hmu1 : mu a ω₀ = 1 := by simpa [hω₀] using hsum_Pa
      have hz_eq : z ω₀ = vertex24 a := by
        ext i
        rw [← hmean a i]
        have hsub : ∑ ω : Fin K, mu a ω * z ω i = ∑ ω ∈ Pa, mu a ω * z ω i := by
          symm
          refine Finset.sum_subset (Finset.filter_subset _ _) fun ω _ hnot => ?_
          simp only [Pa, Finset.mem_filter, Finset.mem_univ, true_and] at hnot
          have hm0 : mu a ω = 0 := le_antisymm (not_lt.mp hnot) ((hmu a).1 ω)
          rw [hm0, zero_mul]
        rw [hsub, hω₀, Finset.sum_singleton, hmu1, one_mul]
      apply ha
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, ⟨ω₀, hz_eq⟩⟩
  have hlower : 48 ≤ ∑ a : Fin 24, (S a).card + C1.card := by
    have h1 : ∑ a : Fin 24, (if a ∈ C1 then 1 else 2) ≤ ∑ a : Fin 24, (S a).card :=
      Finset.sum_le_sum fun a _ => hS_ge a
    have h2 : ∑ a : Fin 24, ((if a ∈ C1 then 1 else 2) + (if a ∈ C1 then 1 else 0)) = 48 := by
      have : ∀ a : Fin 24, (if a ∈ C1 then 1 else 2) + (if a ∈ C1 then 1 else 0) = 2 := fun a => by
        split_ifs <;> rfl
      simp [this]
    have h3 : ∑ a : Fin 24, (if a ∈ C1 then 1 else 0) = C1.card := by simp
    rw [Finset.sum_add_distrib, h3] at h2
    omega
  omega

end TwentyFourCellContextuality

/-! ## 9. Axiom Verification for Every Main Theorem -/

#print axioms TwentyFourCellContextuality.sum_abs_axis12_le_six
#print axioms TwentyFourCellContextuality.pairwise_prep_noncontextual_le_half
#print axioms TwentyFourCellContextuality.prep_noncontextual_le_half
#print axioms TwentyFourCellContextuality.strictly_lowers_hexagon_threshold
#print axioms TwentyFourCellContextuality.universal_noncontextual_of_le_half
#print axioms TwentyFourCellContextuality.prep_noncontextual_iff
#print axioms TwentyFourCellContextuality.universal_noncontextual_iff
#print axioms TwentyFourCellContextuality.selby_cone_lp_iff
#print axioms TwentyFourCellContextuality.meas_noncontextual_of_bounds
#print axioms TwentyFourCellContextuality.meas_noncontextual_at_one
#print axioms TwentyFourCellContextuality.no_outcome_det_meas_noncontextual
#print axioms TwentyFourCellContextuality.antipodal_plus_meas_nc_le_half
#print axioms TwentyFourCellContextuality.universal_at_half_min_states
#print axioms TwentyFourCellContextuality.meas_nc_at_one_min_states
