import FrameC
open Matrix
namespace Frame
/-! ## B. Between two places. Four ways to spend the four facts that four witnesses can hold. -/
theorem unit0 : L0ᵀ * L0 = 1 ∧ L1ᵀ * L1 = 1 := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;> (simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.transpose_apply]; simp [L0, L1, Matrix.one_apply])
theorem unit1 : R0ᵀ * R0 = 1 ∧ R1ᵀ * R1 = 1 := by
  constructor <;> ext i j <;> fin_cases i <;> fin_cases j <;> (simp only [Matrix.mul_apply, Fin.sum_univ_four, Matrix.transpose_apply]; simp [R0, R1, Matrix.one_apply])
theorem held_is_commuting (A F : M) (h : A * F * Aᵀ = F) (a : Aᵀ * A = 1) : F * A = A * F := by
  calc F * A = A * F * Aᵀ * A := by rw [h]
    _ = A * F := by rw [Matrix.mul_assoc, a, Matrix.mul_one]
/-- **4. All ties across: the whole frame, up to one number.** First with first, second with second. -/
theorem ties_across (F : M) (a0 : L0 * F * L0ᵀ = F) (a1 : L1 * F * L1ᵀ = F) (b0 : R0 * F * R0ᵀ = F) (b1 : R1 * F * R1ᵀ = F) :
    F = !![F 0 0,0,0,0; 0,F 0 0,0,0; 0,0,F 0 0,0; 0,0,0,F 0 0] :=
  kept_by_acts F (held_is_commuting _ _ a0 unit0.1) (held_is_commuting _ _ a1 unit0.2) (held_is_commuting _ _ b0 unit1.1) (held_is_commuting _ _ b1 unit1.2)
/-- **the frame for any translations:** if one frame G exists for the ties, every other is a multiple of it -/
theorem frame_is_unique (F G H : M) (gh : G * H = 1) (hg : H * G = 1) (L0' L1' R0' R1' : M)
    (g0 : G * L0 = L0' * G) (g1 : G * L1 = L1' * G) (g2 : G * R0 = R0' * G) (g3 : G * R1 = R1' * G)
    (f0 : F * L0 = L0' * F) (f1 : F * L1 = L1' * F) (f2 : F * R0 = R0' * F) (f3 : F * R1 = R1' * F) : ∃ c : ℝ, F = c • G := by
  have key : ∀ P P' : M, G * P = P' * G → F * P = P' * F → (H * F) * P = P * (H * F) := by
    intro P P' g f
    calc (H * F) * P = H * (F * P) := Matrix.mul_assoc _ _ _
      _ = H * (P' * (G * H) * F) := by rw [f, gh, Matrix.mul_one]
      _ = H * (P' * G) * (H * F) := by simp only [Matrix.mul_assoc]
      _ = (H * G) * P * (H * F) := by rw [← g]; simp only [Matrix.mul_assoc]
      _ = P * (H * F) := by rw [hg, Matrix.one_mul]
  have e := kept_by_acts (H * F) (key _ _ g0 f0) (key _ _ g1 f1) (key _ _ g2 f2) (key _ _ g3 f3)
  refine ⟨(H * F) 0 0, ?_⟩
  have e' : H * F = (H * F) 0 0 • (1 : M) := by
    conv_lhs => rw [e]
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.one_apply]
  calc F = (G * H) * F := by rw [gh, Matrix.one_mul]
    _ = G * (H * F) := Matrix.mul_assoc _ _ _
    _ = _ := by rw [e']; simp
/-- **a frame carries the held translation to the held translation:** time here goes to time there -/
theorem frame_carries_time (F : M) (LL RR : Fin 3 → M) (LL' RR' : Fin 3 → M) (v v' : V)
    (hv : ∀ k, LL k *ᵥ v = RR k *ᵥ v) (line : ∀ w, (∀ k, LL' k *ᵥ w = RR' k *ᵥ w) → ∃ c : ℝ, w = c • v')
    (fl : ∀ k, F * LL k = LL' k * F) (fr : ∀ k, F * RR k = RR' k * F) : ∃ c : ℝ, F *ᵥ v = c • v' := by
  refine line _ fun k => ?_
  rw [Matrix.mulVec_mulVec, Matrix.mulVec_mulVec, ← fl, ← fr, ← Matrix.mulVec_mulVec, ← Matrix.mulVec_mulVec, hv]
end Frame
