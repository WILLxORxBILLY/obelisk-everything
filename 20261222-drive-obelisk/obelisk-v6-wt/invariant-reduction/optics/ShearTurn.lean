import ObeliskV6.Analysis.Substrate.PairingSpace

/-!
# The signed area of a two-dimensional shear sweep
A standalone companion to ../../gravity-recovery/screens.md and ../../fusion-turn/Turn.lean.
This uses the existing Spin3 and pairingOp definitions. X and Y are arbitrary real matrices.
The interpretation as Jacobi histories requires extra hypotheses, discussed in README.md.
-/
set_option autoImplicit false
namespace ShearTurn
open Matrix Obelisk.Substrate
noncomputable section

/-- Same angular coordinates as ObeliskTurn.reading. -/
def reading (p : Spin3) (c s : ℝ) := p.1 + p.2.1*c + p.2.2*s
def admissible (p : Spin3) : Prop := 0 ≤ p.1 ∧ 0 ≤ spin3Law.norm p

theorem nonnegative (p : Spin3) (hp : admissible p) (c s : ℝ) (h : c^2+s^2=1) :
    0 ≤ reading p c s := by
  have hd : 0 ≤ p.1^2-(p.2.1^2+p.2.2^2) := hp.2
  have ht : (p.2.1*c + p.2.2*s)^2 + (p.2.1*s - p.2.2*c)^2 =
      p.2.1^2 + p.2.2^2 := by
    linear_combination (p.2.1^2 + p.2.2^2)*h
  have hab : |p.2.1*c + p.2.2*s| ≤ p.1 :=
    abs_le_of_sq_le_sq (by linarith [sq_nonneg (p.2.1*s - p.2.2*c)]) hp.1
  unfold reading
  linarith [(abs_le.mp hab).1]

abbrev M := Matrix (Fin 2) (Fin 2) ℝ

/-- A fixed amplitude traceless symmetric shear when c²+s²=1. -/
def B (b c s : ℝ) : M := !![b*c,b*s;b*s,-b*c]
def area (X Y : M) (b c s : ℝ) := (X + Y * B b c s).det

/-- Three coefficients of the area response, valid even when X is singular. -/
def pt (X Y : M) (b : ℝ) : Spin3 :=
  let Z := !![X 1 1,-X 0 1;-X 1 0,X 0 0] * Y
  (X.det - b^2*Y.det, b*(Z 0 0 - Z 1 1), b*(Z 0 1 + Z 1 0))

theorem sweep (X Y : M) (b c s : ℝ) (h : c^2+s^2=1) :
    area X Y b c s = reading (pt X Y b) c s := by
  simp [area, pt, reading, B, Matrix.det_fin_two, Matrix.mul_apply, Fin.sum_univ_two]
  linear_combination -b^2*(Y 0 0 * Y 1 1 - Y 0 1 * Y 1 0) * h

theorem gap (X Y : M) (b : ℝ) :
    4 * area X Y b 1 0 * area X Y b (-1) 0 -
     (area X Y b 0 1 - area X Y b 0 (-1))^2 = 4 * (pairingOp (pt X Y b)).det := by
  rw [sweep _ _ _ _ _ (by norm_num), sweep _ _ _ _ _ (by norm_num),
    sweep _ _ _ _ _ (by norm_num), sweep _ _ _ _ _ (by norm_num)]
  rw [← pairingOp_det]
  simp only [spin3Law, reading]
  ring

/-- Factor the pairing determinant when S = sI+uE₁+vE₂ and r² = u²+v². -/
theorem factored (A b s u v r : ℝ) (h : r^2=u^2+v^2) :
    (pairingOp (A*(1-b^2*(s^2-u^2-v^2)),2*b*A*u,2*b*A*v)).det =
    A^2*(1-b^2*(s+r)^2)*(1-b^2*(s-r)^2) := by
  rw [← pairingOp_det]
  simp [spin3Law]
  linear_combination A^2*b^2*(2+2*b^2*s^2-b^2*(r^2+u^2+v^2)) * h

/-- Every harmonic response has an affine determinant realization at unit shear.
This is a fixed-time identity. The matrices need not be Jacobi solutions. -/
theorem realizes (p : Spin3) :
    ∃ X Y : M, ∀ c s : ℝ, area X Y 1 c s = reading p c s := by
  refine ⟨!![p.1,0;0,1], !![p.2.1,p.2.2;0,0], ?_⟩
  intro c s
  simp [area, reading, B, Matrix.det_fin_two]
  ring

theorem cone (p : Spin3) :
    admissible p ↔ ∀ c s : ℝ, c^2+s^2=1 → 0 ≤ reading p c s := by
  refine ⟨fun h => nonnegative p h, ?_⟩
  intro h
  have h₁ := h 1 0 (by norm_num)
  have h₂ := h (-1) 0 (by norm_num)
  simp [reading] at h₁ h₂
  have ha : 0 ≤ p.1 := by linarith
  refine ⟨ha, ?_⟩
  change 0 ≤ p.1^2 - (p.2.1^2+p.2.2^2)
  let r := Real.sqrt (p.2.1^2+p.2.2^2)
  have hr : r^2 = p.2.1^2+p.2.2^2 := Real.sq_sqrt (by positivity)
  by_cases hzero : r = 0
  · rw [← hr, hzero]
    nlinarith [sq_nonneg p.1]
  have hp : 0 < r := lt_of_le_of_ne (Real.sqrt_nonneg _) (Ne.symm hzero)
  have hv := h (-p.2.1/r) (-p.2.2/r) (by
    field_simp
    nlinarith)
  unfold reading at hv
  have ht := mul_nonneg hv hp.le
  field_simp at ht
  have hl : r ≤ p.1 := by
    by_contra! hlt
    nlinarith [mul_lt_mul_of_pos_right hlt hp]
  nlinarith [sq_le_sq' (show -p.1 ≤ r by linarith) hl]

theorem positive_areas (X Y : M) (b : ℝ) :
    admissible (pt X Y b) ↔ ∀ c s : ℝ, c^2+s^2=1 → 0 ≤ area X Y b c s := by
  rw [cone]
  constructor
  · intro h c s hcs
    rw [sweep _ _ _ _ _ hcs]
    exact h c s hcs
  · intro h c s hcs
    rw [← sweep X Y b c s hcs]
    exact h c s hcs

/-- In a frame rotated by 45 degrees the mode weights α,β give this matrix.
The sign σ = ±1 chooses which diagonal in the screen carries the first mode. -/
def modes (σ α β : ℝ) : M := !![(α+β)/2,σ*(α-β)/2;σ*(α-β)/2,(α+β)/2]

/-- The two histories are identical in the reference and diagonal shear settings,
but have opposite cross-shear coefficients. The four mode amplitudes are free. -/
theorem mirror (σ C H S T : ℝ) (e : σ^2=1) :
    (modes σ C H).det = C*H ∧
    pt (modes σ C H) (modes σ S T) 1 = (C*H-S*T,0,σ*(S*H-C*T)) := by
  constructor
  · simp [modes, Matrix.det_fin_two]
    linear_combination -((C-H)/2)^2 * e
  · apply Prod.ext
    · simp [pt, modes, Matrix.det_fin_two]
      linear_combination (((S-T)/2)^2-((C-H)/2)^2) * e
    · apply Prod.ext <;> simp [pt, modes] <;> ring

/-- At S=C, both signs have the same first pair of areas and the same
vanishing determinant. The second pair separates them if C*(H-T) ≠ 0. -/
theorem first_zero (σ C H T : ℝ) (e : σ^2=1) :
    let p := pt (modes σ C H) (modes σ C T) 1
    let d := C*(H-T)
    (pairingOp p).det = 0 ∧
    (reading p 1 0, reading p (-1) 0) = (d,d) ∧
    (reading p 0 1, reading p 0 (-1)) = ((1+σ)*d,(1-σ)*d) := by
  dsimp only
  rw [(mirror σ C H C T e).2, ← pairingOp_det]
  constructor
  · simp only [spin3Law]
    linear_combination -(C*H - C*T)^2 * e
  · simp only [reading, Prod.mk.injEq]
    constructor <;> constructor <;> ring
end
#print axioms nonnegative
#print axioms sweep
#print axioms gap
#print axioms factored
#print axioms realizes
#print axioms cone
#print axioms positive_areas
#print axioms mirror
#print axioms first_zero
end ShearTurn
