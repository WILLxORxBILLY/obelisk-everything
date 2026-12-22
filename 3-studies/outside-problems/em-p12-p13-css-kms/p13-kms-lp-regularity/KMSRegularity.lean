/-
  KMSRegularity.lean — Standalone Lean 4.36.0 formal refutation of strong L_p-regularity
  from KMS symmetry alone for primitive finite-dimensional quantum Markov semigroups
  (Emergent Mind open problem `strong-lp-regularity-from-kms-symmetry`, arXiv:2609.20753
   Sec. 3.1 / Kastoryano-Temme arXiv:1207.3261 Definitions 5-8 & Propositions 8, 13).

  Zero Mathlib, zero external imports, zero `sorry`, zero `admit`, zero `native_decide`,
  zero custom axioms. Compile with:
    elan run leanprover/lean4:v4.36.0 lean -j1 -M 4096 -DwarningAsError=true KMSRegularity.lean
-/

namespace KMSRegularity

/-! ## Section 1: Exact Rational Positivity Helpers & Complex Rationals `Qi` -/

theorem rat_sq_nonneg (x : Rat) : (0 : Rat) ≤ x * x := by
  by_cases h : (0 : Rat) ≤ x
  · exact Rat.mul_nonneg h h
  · have h2 : (0 : Rat) ≤ -x := by grind
    have h3 : (-x) * (-x) = x * x := by grind
    rw [← h3]
    exact Rat.mul_nonneg h2 h2

theorem rat_sq_pos {x : Rat} (hx : x ≠ 0) : (0 : Rat) < x * x := by
  by_cases h : (0 : Rat) < x
  · exact Rat.mul_pos h h
  · have h2 : (0 : Rat) < -x := by grind
    have h3 : (-x) * (-x) = x * x := by grind
    rw [← h3]
    exact Rat.mul_pos h2 h2

theorem rat_mul_sq_nonneg {c : Rat} (hc : (0 : Rat) ≤ c) (x : Rat) :
    (0 : Rat) ≤ c * (x * x) :=
  Rat.mul_nonneg hc (rat_sq_nonneg x)

theorem rat_mul_sq_pos {c x : Rat} (hc : (0 : Rat) < c) (hx : x ≠ 0) :
    (0 : Rat) < c * (x * x) :=
  Rat.mul_pos hc (rat_sq_pos hx)

structure Qi where
  re : Rat
  im : Rat
deriving DecidableEq

namespace Qi

def zero : Qi := ⟨0, 0⟩
def one : Qi := ⟨1, 0⟩
def I : Qi := ⟨0, 1⟩
def ofRat (q : Rat) : Qi := ⟨q, 0⟩
def add (a b : Qi) : Qi := ⟨a.re + b.re, a.im + b.im⟩
def sub (a b : Qi) : Qi := ⟨a.re - b.re, a.im - b.im⟩
def neg (a : Qi) : Qi := ⟨-a.re, -a.im⟩
def mul (a b : Qi) : Qi := ⟨a.re * b.re - a.im * b.im, a.re * b.im + a.im * b.re⟩
def conj (a : Qi) : Qi := ⟨a.re, -a.im⟩

instance : Zero Qi := ⟨zero⟩
instance : One Qi := ⟨one⟩
instance : Add Qi := ⟨add⟩
instance : Sub Qi := ⟨sub⟩
instance : Neg Qi := ⟨neg⟩
instance : Mul Qi := ⟨mul⟩

@[simp] theorem zero_re : (0 : Qi).re = 0 := rfl
@[simp] theorem zero_im : (0 : Qi).im = 0 := rfl
@[simp] theorem one_re : (1 : Qi).re = 1 := rfl
@[simp] theorem one_im : (1 : Qi).im = 0 := rfl
@[simp] theorem I_re : Qi.I.re = 0 := rfl
@[simp] theorem I_im : Qi.I.im = 1 := rfl
@[simp] theorem ofRat_re (q : Rat) : (ofRat q).re = q := rfl
@[simp] theorem ofRat_im (q : Rat) : (ofRat q).im = 0 := rfl
@[simp] theorem add_re (a b : Qi) : (a + b).re = a.re + b.re := rfl
@[simp] theorem add_im (a b : Qi) : (a + b).im = a.im + b.im := rfl
@[simp] theorem sub_re (a b : Qi) : (a - b).re = a.re - b.re := rfl
@[simp] theorem sub_im (a b : Qi) : (a - b).im = a.im - b.im := rfl
@[simp] theorem neg_re (a : Qi) : (-a).re = -a.re := rfl
@[simp] theorem neg_im (a : Qi) : (-a).im = -a.im := rfl
@[simp] theorem mul_re (a b : Qi) : (a * b).re = a.re * b.re - a.im * b.im := rfl
@[simp] theorem mul_im (a b : Qi) : (a * b).im = a.re * b.im + a.im * b.re := rfl
@[simp] theorem conj_re (a : Qi) : a.conj.re = a.re := rfl
@[simp] theorem conj_im (a : Qi) : a.conj.im = -a.im := rfl

@[ext] theorem ext {a b : Qi} (hr : a.re = b.re) (hi : a.im = b.im) : a = b := by
  cases a; cases b; cases hr; cases hi; rfl

end Qi

/-! ## Section 2: `M_2(ℚ(i))` Matrix Algebra, GKSL Generators, KMS/GNS Forms, Primitivity -/

structure Mat2 where
  a00 : Qi
  a01 : Qi
  a10 : Qi
  a11 : Qi
deriving DecidableEq

namespace Mat2

@[ext] theorem ext {A B : Mat2}
    (h00 : A.a00 = B.a00) (h01 : A.a01 = B.a01)
    (h10 : A.a10 = B.a10) (h11 : A.a11 = B.a11) : A = B := by
  cases A; cases B; cases h00; cases h01; cases h10; cases h11; rfl

def zero : Mat2 := ⟨0, 0, 0, 0⟩
def eye : Mat2 := ⟨1, 0, 0, 1⟩
def e00 : Mat2 := ⟨1, 0, 0, 0⟩
def e01 : Mat2 := ⟨0, 1, 0, 0⟩
def e10 : Mat2 := ⟨0, 0, 1, 0⟩
def e11 : Mat2 := ⟨0, 0, 0, 1⟩

def ofReal (r00 r01 r10 r11 : Rat) : Mat2 :=
  ⟨Qi.ofRat r00, Qi.ofRat r01, Qi.ofRat r10, Qi.ofRat r11⟩

def diag (d0 d1 : Rat) : Mat2 :=
  ⟨Qi.ofRat d0, 0, 0, Qi.ofRat d1⟩

def add (A B : Mat2) : Mat2 :=
  ⟨A.a00 + B.a00, A.a01 + B.a01, A.a10 + B.a10, A.a11 + B.a11⟩

def sub (A B : Mat2) : Mat2 :=
  ⟨A.a00 - B.a00, A.a01 - B.a01, A.a10 - B.a10, A.a11 - B.a11⟩

def neg (A : Mat2) : Mat2 :=
  ⟨-A.a00, -A.a01, -A.a10, -A.a11⟩

def smul (c : Qi) (A : Mat2) : Mat2 :=
  ⟨c * A.a00, c * A.a01, c * A.a10, c * A.a11⟩

def mul (A B : Mat2) : Mat2 :=
  ⟨A.a00 * B.a00 + A.a01 * B.a10, A.a00 * B.a01 + A.a01 * B.a11,
   A.a10 * B.a00 + A.a11 * B.a10, A.a10 * B.a01 + A.a11 * B.a11⟩

def adj (A : Mat2) : Mat2 :=
  ⟨A.a00.conj, A.a10.conj, A.a01.conj, A.a11.conj⟩

def tr (A : Mat2) : Qi := A.a00 + A.a11

instance : Zero Mat2 := ⟨zero⟩
instance : Add Mat2 := ⟨add⟩
instance : Sub Mat2 := ⟨sub⟩
instance : Neg Mat2 := ⟨neg⟩
instance : Mul Mat2 := ⟨mul⟩

@[simp] theorem zero_a00 : (0 : Mat2).a00 = 0 := rfl
@[simp] theorem zero_a01 : (0 : Mat2).a01 = 0 := rfl
@[simp] theorem zero_a10 : (0 : Mat2).a10 = 0 := rfl
@[simp] theorem zero_a11 : (0 : Mat2).a11 = 0 := rfl
@[simp] theorem add_a00 (A B : Mat2) : (A + B).a00 = A.a00 + B.a00 := rfl
@[simp] theorem add_a01 (A B : Mat2) : (A + B).a01 = A.a01 + B.a01 := rfl
@[simp] theorem add_a10 (A B : Mat2) : (A + B).a10 = A.a10 + B.a10 := rfl
@[simp] theorem add_a11 (A B : Mat2) : (A + B).a11 = A.a11 + B.a11 := rfl
@[simp] theorem sub_a00 (A B : Mat2) : (A - B).a00 = A.a00 - B.a00 := rfl
@[simp] theorem sub_a01 (A B : Mat2) : (A - B).a01 = A.a01 - B.a01 := rfl
@[simp] theorem sub_a10 (A B : Mat2) : (A - B).a10 = A.a10 - B.a10 := rfl
@[simp] theorem sub_a11 (A B : Mat2) : (A - B).a11 = A.a11 - B.a11 := rfl
@[simp] theorem neg_a00 (A : Mat2) : (-A).a00 = -A.a00 := rfl
@[simp] theorem neg_a01 (A : Mat2) : (-A).a01 = -A.a01 := rfl
@[simp] theorem neg_a10 (A : Mat2) : (-A).a10 = -A.a10 := rfl
@[simp] theorem neg_a11 (A : Mat2) : (-A).a11 = -A.a11 := rfl
@[simp] theorem mul_a00 (A B : Mat2) : (A * B).a00 = A.a00 * B.a00 + A.a01 * B.a10 := rfl
@[simp] theorem mul_a01 (A B : Mat2) : (A * B).a01 = A.a00 * B.a01 + A.a01 * B.a11 := rfl
@[simp] theorem mul_a10 (A B : Mat2) : (A * B).a10 = A.a10 * B.a00 + A.a11 * B.a10 := rfl
@[simp] theorem mul_a11 (A B : Mat2) : (A * B).a11 = A.a10 * B.a01 + A.a11 * B.a11 := rfl

def comm (A B : Mat2) : Mat2 := A * B - B * A
def acomm (A B : Mat2) : Mat2 := A * B + B * A

def diagSandwich (d0 d1 : Rat) (X : Mat2) : Mat2 :=
  diag d0 d1 * X * diag d0 d1

def isHermitian (A : Mat2) : Prop := adj A = A

/-- Complex quadratic form `v† A v` for `v = (v0, v1) ∈ ℚ(i)²`. -/
def quadForm (A : Mat2) (v0 v1 : Qi) : Qi :=
  v0.conj * (A.a00 * v0 + A.a01 * v1) + v1.conj * (A.a10 * v0 + A.a11 * v1)

/-- Strict positive definiteness of `A ∈ M_2(ℚ(i))` over all nonzero `v ∈ ℚ(i)²`. -/
def isPosDef (A : Mat2) : Prop :=
  isHermitian A ∧
  ∀ v0 v1 : Qi, (v0 ≠ 0 ∨ v1 ≠ 0) →
    (0 : Rat) < (quadForm A v0 v1).re ∧ (quadForm A v0 v1).im = 0

/--
  Verbatim GKSL Heisenberg-picture generator (Kastoryano-Temme arXiv:1207.3261 Eq. (4)):
    L(X) = i [H, X] + L† X L - (1/2) {L† L, X}.
-/
def gkslL (H L X : Mat2) : Mat2 :=
  smul Qi.I (comm H X) + adj L * X * L - smul (Qi.ofRat ((1 : Rat) / 2)) (acomm (adj L * L) X)

/--
  Verbatim trace-dual Schrödinger-picture generator:
    L*(ρ) = -i [H, ρ] + L ρ L† - (1/2) {L† L, ρ}.
-/
def gkslLStar (H L rho : Mat2) : Mat2 :=
  smul (-Qi.I) (comm H rho) + L * rho * adj L - smul (Qi.ofRat ((1 : Rat) / 2)) (acomm (adj L * L) rho)

/--
  Exact normalized KMS weighting map `Γ_σ(X) = σ^{1/2} X σ^{1/2}` for a diagonal state
  `σ = diag(r0^2, r1^2) / z`. Since `(z^{-1/2})^2 = 1/z ∈ ℚ`, `Γ_σ` is exact over `ℚ(i)`!
-/
def gammaSig (z r0 r1 : Rat) (X : Mat2) : Mat2 :=
  smul (Qi.ofRat ((1 : Rat) / z)) (diagSandwich r0 r1 X)

def gammaSigInv (z r0 r1 : Rat) (X : Mat2) : Mat2 :=
  smul (Qi.ofRat z) (diagSandwich ((1 : Rat) / r0) ((1 : Rat) / r1) X)

/-- Exact normalized KMS inner product `⟨X, Y⟩_σ = Tr(X† Γ_σ(Y))`. -/
def kmsIP (z r0 r1 : Rat) (X Y : Mat2) : Qi :=
  tr (adj X * gammaSig z r0 r1 Y)

/-- Exact normalized GNS inner product `⟨X, Y⟩_{GNS} = Tr(σ X† Y)`. -/
def gnsIP (s0 s1 : Rat) (X Y : Mat2) : Qi :=
  tr (diag s0 s1 * (adj X * Y))

/-- Exact modular operator `Δ_σ(X) = σ X σ^{-1}`. -/
def modularOp (s0 s1 : Rat) (X : Mat2) : Mat2 :=
  diag s0 s1 * X * diag ((1 : Rat) / s0) ((1 : Rat) / s1)

/-! ### General Structural Lemmas for Any GKSL Generator on `M_2(ℚ(i))` -/

/-- Exact trace duality `Tr(A† L(B)) = Tr(L*(A)† B)` for any Hermitian `H` and any `L, A, B`. -/
theorem gksl_trace_duality (H L A B : Mat2) (hH : isHermitian H) :
    tr (adj A * gkslL H L B) = tr (adj (gkslLStar H L A) * B) := by
  have hH00 : H.a00.im = 0 := by
    have := congrArg (fun M => M.a00.im) hH
    simp [adj] at this
    grind
  have hH11 : H.a11.im = 0 := by
    have := congrArg (fun M => M.a11.im) hH
    simp [adj] at this
    grind
  have hH01r : H.a10.re = H.a01.re := congrArg (fun M => M.a01.re) hH
  have hH01i : H.a10.im = -H.a01.im := by
    have := congrArg (fun M => M.a01.im) hH
    simp [adj] at this
    grind
  ext <;> simp [gkslL, gkslLStar, comm, acomm, smul, adj, tr] <;> grind

/--
  Exact scale invariance of `D L(D^{-1} X D^{-1}) D` under `D ↦ c D` (`c ≠ 0`):
  Replacing the normalized root `σ^{1/(2p)} = Z^{-1/(2p)} D` by the rational root `D`
  leaves both `E_p(f)` and `E_2(I_{2,p}(f))` entrywise identical!
-/
theorem gksl_diag_scale_inv (H L X : Mat2) (c d0 d1 : Rat)
    (hc : c ≠ 0) (hd0 : d0 ≠ 0) (hd1 : d1 ≠ 0) :
    diagSandwich (c * d0) (c * d1)
      (gkslL H L (diagSandwich ((1 : Rat) / (c * d0)) ((1 : Rat) / (c * d1)) X)) =
    diagSandwich d0 d1
      (gkslL H L (diagSandwich ((1 : Rat) / d0) ((1 : Rat) / d1) X)) := by
  have hcd0 : c * d0 ≠ 0 := by grind
  have hcd1 : c * d1 ≠ 0 := by grind
  ext <;> simp [gkslL, comm, acomm, smul, adj, diagSandwich, diag] <;> grind

/--
  Linearity of `gkslL`: subtracting `c • I` from `X` does not change `L(X)` when `L(I) = 0`.
-/
theorem gkslL_sub_scalar_eye (H L X : Mat2) (c : Qi) (hunital : gkslL H L eye = 0) :
    gkslL H L (X - smul c eye) = gkslL H L X := by
  have h00r := congrArg (fun M => M.a00.re) hunital
  have h00i := congrArg (fun M => M.a00.im) hunital
  have h01r := congrArg (fun M => M.a01.re) hunital
  have h01i := congrArg (fun M => M.a01.im) hunital
  have h10r := congrArg (fun M => M.a10.re) hunital
  have h10i := congrArg (fun M => M.a10.im) hunital
  have h11r := congrArg (fun M => M.a11.re) hunital
  have h11i := congrArg (fun M => M.a11.im) hunital
  simp [gkslL, comm, acomm, smul, adj, eye] at h00r h00i h01r h01i h10r h10i h11r h11i
  ext <;> simp [gkslL, comm, acomm, smul, adj, eye] <;> grind

/--
  Primitivity Criterion (Kernel Triviality):
  If `L(I) = 0`, `σ` is a trace-1 diagonal state, and `⟨Y, -L(Y)⟩_σ.re > 0` for every nonzero
  `Y` with `Tr(σ Y) = 0`, then `ker(L) = ℚ(i) · I`.
-/
theorem ker_trivial_of_coercive (H L : Mat2) (z r0 r1 : Rat)
    (hsum : (r0 * r0) / z + (r1 * r1) / z = 1)
    (hunital : gkslL H L eye = 0)
    (hcoerc : ∀ Y : Mat2,
      tr (diag ((r0 * r0) / z) ((r1 * r1) / z) * Y) = 0 → Y ≠ 0 →
      (0 : Rat) < (kmsIP z r0 r1 Y (-gkslL H L Y)).re) :
    ∀ X : Mat2, gkslL H L X = 0 → ∃ c : Qi, X = smul c eye := by
  intro X hLX
  let c : Qi := tr (diag ((r0 * r0) / z) ((r1 * r1) / z) * X)
  let Y : Mat2 := X - smul c eye
  have hTrY : tr (diag ((r0 * r0) / z) ((r1 * r1) / z) * Y) = 0 := by
    ext <;> simp [Y, c, tr, diag, smul, eye] <;> grind
  have hLY : gkslL H L Y = 0 := by
    have h1 := gkslL_sub_scalar_eye H L X c hunital
    rw [h1, hLX]
  have hY0 : Y = 0 := by
    by_cases hne : Y = 0
    · exact hne
    · have hpos := hcoerc Y hTrY hne
      have hzero : (kmsIP z r0 r1 Y (-gkslL H L Y)).re = 0 := by
        rw [hLY]
        simp [kmsIP, gammaSig, diagSandwich, diag, smul, adj, tr]
        grind
      grind
  refine ⟨c, ?_⟩
  have h00r := congrArg (fun M => M.a00.re) hY0
  have h00i := congrArg (fun M => M.a00.im) hY0
  have h01r := congrArg (fun M => M.a01.re) hY0
  have h01i := congrArg (fun M => M.a01.im) hY0
  have h10r := congrArg (fun M => M.a10.re) hY0
  have h10i := congrArg (fun M => M.a10.im) hY0
  have h11r := congrArg (fun M => M.a11.re) hY0
  have h11i := congrArg (fun M => M.a11.im) hY0
  simp [Y, smul, eye] at h00r h00i h01r h01i h10r h10i h11r h11i
  ext <;> simp [smul, eye] <;> grind

/--
  Primitivity Criterion (Unique Stationary State):
  From `ker(L) = ℚ(i) · I` and KMS intertwining `Γ_σ ∘ L = L* ∘ Γ_σ`, `σ` is the unique
  trace-1 fixed point of `L*` across all of `M_2(ℚ(i))`.
-/
theorem unique_stationary_of_ker_trivial (H L : Mat2) (z r0 r1 : Rat)
    (hz : z ≠ 0) (hr0 : r0 ≠ 0) (hr1 : r1 ≠ 0)
    (hsum : (r0 * r0) / z + (r1 * r1) / z = 1)
    (hinter : ∀ X : Mat2, gammaSig z r0 r1 (gkslL H L X) = gkslLStar H L (gammaSig z r0 r1 X))
    (hker : ∀ X : Mat2, gkslL H L X = 0 → ∃ c : Qi, X = smul c eye) :
    ∀ rho : Mat2, gkslLStar H L rho = 0 → tr rho = 1 →
      rho = diag ((r0 * r0) / z) ((r1 * r1) / z) := by
  intro rho hLrho hTr
  let X : Mat2 := gammaSigInv z r0 r1 rho
  have hGX : gammaSig z r0 r1 X = rho := by
    ext <;> simp [X, gammaSig, gammaSigInv, diagSandwich, diag, smul] <;> grind
  have hGLX : gammaSig z r0 r1 (gkslL H L X) = 0 := by
    rw [hinter X, hGX, hLrho]
  have hLX : gkslL H L X = 0 := by
    have h00r := congrArg (fun M => M.a00.re) hGLX
    have h00i := congrArg (fun M => M.a00.im) hGLX
    have h01r := congrArg (fun M => M.a01.re) hGLX
    have h01i := congrArg (fun M => M.a01.im) hGLX
    have h10r := congrArg (fun M => M.a10.re) hGLX
    have h10i := congrArg (fun M => M.a10.im) hGLX
    have h11r := congrArg (fun M => M.a11.re) hGLX
    have h11i := congrArg (fun M => M.a11.im) hGLX
    simp [gammaSig, diagSandwich, diag, smul] at h00r h00i h01r h01i h10r h10i h11r h11i
    ext <;> simp <;> grind
  obtain ⟨c, hc⟩ := hker X hLX
  have hrho_c : rho = smul c (diag ((r0 * r0) / z) ((r1 * r1) / z)) := by
    rw [← hGX, hc]
    ext <;> simp [gammaSig, diagSandwich, diag, smul, eye] <;> grind
  have hc1 : c = 1 := by
    clear hinter hker
    rw [hrho_c] at hTr
    have htr_r := congrArg Qi.re hTr
    have htr_i := congrArg Qi.im hTr
    simp [tr, smul, diag] at htr_r htr_i
    ext <;> simp <;> grind
  rw [hrho_c, hc1]
  ext <;> simp [smul, diag] <;> grind

end Mat2

/-! ## Section 3: Witness 1 (`M_2(ℂ)` — Simultaneous Refutation at `p = 4` and `p = 1`) -/

section Witness1

open Mat2

def w1_z : Rat := 456161
def w1_r0 : Rat := 256       -- 4^4
def w1_r1 : Rat := 625       -- 5^4
def w1_s0 : Rat := 65536 / 456161   -- 4^8 / (4^8 + 5^8)
def w1_s1 : Rat := 390625 / 456161  -- 5^8 / (4^8 + 5^8)
def w1_sigma : Mat2 := diag w1_s0 w1_s1

/-- Single jump operator `L_1 = σ^{1/4} K σ^{-1/4}` for `K = [[-1, 1], [1, 0]]`. -/
def w1_L : Mat2 := ofReal (-1) (16 / 25) (25 / 16) 0

/-- KMS-compensating Hermitian Hamiltonian `H_1 = (2952 / 22025) σ_y`. -/
def w1_H : Mat2 :=
  ⟨0, ⟨0, -((2952 : Rat) / 22025)⟩, ⟨0, (2952 : Rat) / 22025⟩, 0⟩

def w1_L_op (X : Mat2) : Mat2 := gkslL w1_H w1_L X
def w1_LStar_op (rho : Mat2) : Mat2 := gkslLStar w1_H w1_L rho
def w1_Gamma (X : Mat2) : Mat2 := gammaSig w1_z w1_r0 w1_r1 X
def w1_kms (X Y : Mat2) : Qi := kmsIP w1_z w1_r0 w1_r1 X Y
def w1_gns (X Y : Mat2) : Qi := gnsIP w1_s0 w1_s1 X Y

theorem w1_sigma_valid :
    (0 : Rat) < w1_s0 ∧ (0 : Rat) < w1_s1 ∧ w1_s0 + w1_s1 = 1 ∧ w1_s0 ≠ w1_s1 := by
  simp [w1_s0, w1_s1]; grind

theorem w1_H_hermitian : isHermitian w1_H := by
  ext <;> simp [adj, w1_H]

theorem w1_trace_duality (A B : Mat2) :
    tr (adj A * w1_L_op B) = tr (adj (w1_LStar_op A) * B) :=
  gksl_trace_duality w1_H w1_L A B w1_H_hermitian

theorem w1_unital : w1_L_op eye = 0 := by
  ext <;> simp [w1_L_op, gkslL, comm, acomm, smul, adj, w1_H, w1_L, ofReal, eye] <;> grind

theorem w1_stationary : w1_LStar_op w1_sigma = 0 := by
  ext <;> simp [w1_LStar_op, gkslLStar, comm, acomm, smul, adj,
    w1_H, w1_L, w1_sigma, w1_s0, w1_s1, ofReal, diag] <;> grind

theorem w1_kms_intertwining (X : Mat2) :
    w1_Gamma (w1_L_op X) = w1_LStar_op (w1_Gamma X) := by
  ext <;> simp [w1_Gamma, gammaSig, diagSandwich, diag, w1_z, w1_r0, w1_r1,
    w1_L_op, w1_LStar_op, gkslL, gkslLStar, comm, acomm, smul, adj, w1_H, w1_L, ofReal] <;> grind

theorem w1_kms_symmetric (X Y : Mat2) :
    w1_kms X (w1_L_op Y) = w1_kms (w1_L_op X) Y := by
  ext <;> simp [w1_kms, kmsIP, gammaSig, diagSandwich, diag, w1_z, w1_r0, w1_r1,
    w1_L_op, gkslL, comm, acomm, smul, adj, tr, w1_H, w1_L, ofReal] <;> grind

theorem w1_not_gns_symmetric :
    modularOp w1_s0 w1_s1 (w1_L_op e01) ≠ w1_L_op (modularOp w1_s0 w1_s1 e01) ∧
    w1_gns e01 (w1_L_op e00) ≠ w1_gns (w1_L_op e01) e00 := by
  constructor
  · intro h
    have h00 := congrArg (fun M => M.a00.re) h
    simp [modularOp, diag, w1_s0, w1_s1, w1_L_op, gkslL, comm, acomm, smul, adj,
      w1_H, w1_L, ofReal, e01] at h00
    grind
  · intro h
    have hr := congrArg Qi.re h
    simp [w1_gns, gnsIP, diag, w1_s0, w1_s1, w1_L_op, gkslL, comm, acomm, smul, adj, tr,
      w1_H, w1_L, ofReal, e01, e00] at hr
    grind

/--
  Exact 6-square Dirichlet coercivity of `-L_1` on `ker(Tr(σ_1 ·)) ⊂ M_2(ℚ(i))`:
  Every nonzero `X ∈ M_2(ℚ(i))` with `Tr(σ_1 X) = 0` has strictly positive real KMS Dirichlet form.
-/
theorem w1_strict_coercivity (X : Mat2)
    (hTr : tr (w1_sigma * X) = 0) (hne : X ≠ 0) :
    (0 : Rat) < (w1_kms X (-w1_L_op X)).re ∧ (w1_kms X (-w1_L_op X)).im = 0 := by
  have hTrR : ((65536 : Rat) / 456161) * X.a00.re + ((390625 : Rat) / 456161) * X.a11.re = 0 := by
    have := congrArg Qi.re hTr
    simp [w1_sigma, w1_s0, w1_s1, diag, tr] at this
    grind
  have hTrI : ((65536 : Rat) / 456161) * X.a00.im + ((390625 : Rat) / 456161) * X.a11.im = 0 := by
    have := congrArg Qi.im hTr
    simp [w1_sigma, w1_s0, w1_s1, diag, tr] at this
    grind
  let tR : Rat := X.a11.re / 65536
  let sR : Rat := (X.a01.re + X.a10.re) / 2
  let aR : Rat := (X.a01.re - X.a10.re) / 2
  let tI : Rat := X.a11.im / 65536
  let sI : Rat := (X.a01.im + X.a10.im) / 2
  let aI : Rat := (X.a01.im - X.a10.im) / 2
  let q00 : Rat := 72985760000
  let q01 : Rat := -((128000000 : Rat) / 881)
  let det : Rat := (20394978867360000 : Rat) / 776161
  let caa : Rat := (936161 : Rat) / 456161
  have him : (w1_kms X (-w1_L_op X)).im = 0 := by
    simp [w1_kms, kmsIP, gammaSig, diagSandwich, diag, w1_z, w1_r0, w1_r1,
      w1_L_op, gkslL, comm, acomm, smul, adj, tr, w1_H, w1_L, ofReal]
    grind
  have hsos : q00 * (w1_kms X (-w1_L_op X)).re =
      (q00 * tR + q01 * sR) * (q00 * tR + q01 * sR) + det * (sR * sR) + (q00 * caa) * (aR * aR) +
      (q00 * tI + q01 * sI) * (q00 * tI + q01 * sI) + det * (sI * sI) + (q00 * caa) * (aI * aI) := by
    simp [w1_kms, kmsIP, gammaSig, diagSandwich, diag, w1_z, w1_r0, w1_r1,
      w1_L_op, gkslL, comm, acomm, smul, adj, tr, w1_H, w1_L, ofReal,
      tR, sR, aR, tI, sI, aI, q00, q01, det, caa]
    grind
  have hq00_pos : (0 : Rat) < q00 := by simp [q00]; grind
  have hdet_pos : (0 : Rat) < det := by simp [det]; grind
  have hqcaa_pos : (0 : Rat) < q00 * caa := by simp [q00, caa]; grind
  have h1 := rat_sq_nonneg (q00 * tR + q01 * sR)
  have h2 := rat_mul_sq_nonneg (by grind : (0 : Rat) ≤ det) sR
  have h3 := rat_mul_sq_nonneg (by grind : (0 : Rat) ≤ q00 * caa) aR
  have h4 := rat_sq_nonneg (q00 * tI + q01 * sI)
  have h5 := rat_mul_sq_nonneg (by grind : (0 : Rat) ≤ det) sI
  have h6 := rat_mul_sq_nonneg (by grind : (0 : Rat) ≤ q00 * caa) aI
  have hnonneg : (0 : Rat) ≤ q00 * (w1_kms X (-w1_L_op X)).re := by grind
  have hpos_scaled : (0 : Rat) < q00 * (w1_kms X (-w1_L_op X)).re := by
    by_cases hz : q00 * (w1_kms X (-w1_L_op X)).re = 0
    · exfalso
      have hsR0 : sR = 0 := by
        by_cases h : sR = 0
        · exact h
        · have := rat_mul_sq_pos hdet_pos h; grind
      have haR0 : aR = 0 := by
        by_cases h : aR = 0
        · exact h
        · have := rat_mul_sq_pos hqcaa_pos h; grind
      have hsI0 : sI = 0 := by
        by_cases h : sI = 0
        · exact h
        · have := rat_mul_sq_pos hdet_pos h; grind
      have haI0 : aI = 0 := by
        by_cases h : aI = 0
        · exact h
        · have := rat_mul_sq_pos hqcaa_pos h; grind
      have htR0 : tR = 0 := by
        by_cases h : q00 * tR + q01 * sR = 0
        · grind
        · have := rat_sq_pos h; grind
      have htI0 : tI = 0 := by
        by_cases h : q00 * tI + q01 * sI = 0
        · grind
        · have := rat_sq_pos h; grind
      apply hne
      ext <;> simp [tR, sR, aR, tI, sI, aI] at htR0 hsR0 haR0 htI0 hsI0 haI0 ⊢ <;> grind
    · grind
  exact ⟨by grind, him⟩

/-- Complete primitivity of Witness 1 across `M_2(ℚ(i))`: `ker(L_1) = ℚ(i) · I` and unique stationary state `σ_1`. -/
theorem w1_primitive :
    (∀ X : Mat2, w1_L_op X = 0 → ∃ c : Qi, X = smul c eye) ∧
    (∀ rho : Mat2, w1_LStar_op rho = 0 → tr rho = 1 → rho = w1_sigma) := by
  have hsum : (w1_r0 * w1_r0) / w1_z + (w1_r1 * w1_r1) / w1_z = 1 := by
    simp [w1_r0, w1_r1, w1_z]; grind
  have hcoerc : ∀ Y : Mat2,
      tr (diag ((w1_r0 * w1_r0) / w1_z) ((w1_r1 * w1_r1) / w1_z) * Y) = 0 → Y ≠ 0 →
      (0 : Rat) < (kmsIP w1_z w1_r0 w1_r1 Y (-gkslL w1_H w1_L Y)).re := by
    intro Y hTr hne
    have hTr' : tr (w1_sigma * Y) = 0 := by
      have hr := congrArg Qi.re hTr
      have hi := congrArg Qi.im hTr
      simp [w1_r0, w1_r1, w1_z, diag, tr] at hr hi
      ext <;> simp [w1_sigma, w1_s0, w1_s1, diag, tr] <;> grind
    exact (w1_strict_coercivity Y hTr' hne).1
  have hker := ker_trivial_of_coercive w1_H w1_L w1_z w1_r0 w1_r1 hsum w1_unital hcoerc
  have huniq := unique_stationary_of_ker_trivial w1_H w1_L w1_z w1_r0 w1_r1
    (by simp [w1_z]) (by simp [w1_r0]) (by simp [w1_r1]) hsum w1_kms_intertwining hker
  refine ⟨hker, ?_⟩
  intro rho hLrho hTr
  have h := huniq rho hLrho hTr
  rw [h]
  ext <;> simp [w1_sigma, w1_s0, w1_s1, w1_r0, w1_r1, w1_z, diag] <;> grind

/-! ### Witness 1, Test A (`p = 4`): Exact Rational Violation of `E_4(f) ≥ (2/4) E_2(I_{2,4}(f))` -/

def test_h : Mat2 := ofReal 2 (-1) (-1) 2
def test_g : Mat2 := test_h * test_h

theorem test_h_posdef : isPosDef test_h := by
  refine ⟨by ext <;> simp [adj, test_h, ofReal], ?_⟩
  intro v0 v1 hv
  have him : (quadForm test_h v0 v1).im = 0 := by
    simp [quadForm, test_h, ofReal]; grind
  have hsos : 2 * (quadForm test_h v0 v1).re =
      (2 * v0.re - v1.re) * (2 * v0.re - v1.re) + 3 * (v1.re * v1.re) +
      (2 * v0.im - v1.im) * (2 * v0.im - v1.im) + 3 * (v1.im * v1.im) := by
    simp [quadForm, test_h, ofReal]; grind
  have h1 := rat_sq_nonneg (2 * v0.re - v1.re)
  have h2 := rat_mul_sq_nonneg (by grind : (0 : Rat) ≤ 3) v1.re
  have h3 := rat_sq_nonneg (2 * v0.im - v1.im)
  have h4 := rat_mul_sq_nonneg (by grind : (0 : Rat) ≤ 3) v1.im
  have hpos : (0 : Rat) < 2 * (quadForm test_h v0 v1).re := by
    by_cases hz : 2 * (quadForm test_h v0 v1).re = 0
    · exfalso
      have hv1r : v1.re = 0 := by
        by_cases h : v1.re = 0
        · exact h
        · have := rat_mul_sq_pos (by grind : (0 : Rat) < 3) h; grind
      have hv1i : v1.im = 0 := by
        by_cases h : v1.im = 0
        · exact h
        · have := rat_mul_sq_pos (by grind : (0 : Rat) < 3) h; grind
      have hv0r : v0.re = 0 := by
        by_cases h : 2 * v0.re - v1.re = 0
        · grind
        · have := rat_sq_pos h; grind
      have hv0i : v0.im = 0 := by
        by_cases h : 2 * v0.im - v1.im = 0
        · grind
        · have := rat_sq_pos h; grind
      rcases hv with h0 | h1'
      · exact h0 (by ext <;> simp <;> grind)
      · exact h1' (by ext <;> simp <;> grind)
    · grind
  exact ⟨by grind, him⟩

theorem test_g_posdef : isPosDef test_g := by
  refine ⟨by ext <;> simp [adj, test_g, test_h, ofReal] <;> grind, ?_⟩
  intro v0 v1 hv
  have him : (quadForm test_g v0 v1).im = 0 := by
    simp [quadForm, test_g, test_h, ofReal]; grind
  -- `v† h^2 v = ‖h v‖^2`
  let w0 : Qi := (Qi.ofRat 2) * v0 + (Qi.ofRat (-1)) * v1
  let w1 : Qi := (Qi.ofRat (-1)) * v0 + (Qi.ofRat 2) * v1
  have hnorm : (quadForm test_g v0 v1).re =
      w0.re * w0.re + w0.im * w0.im + w1.re * w1.re + w1.im * w1.im := by
    simp [quadForm, test_g, test_h, ofReal, w0, w1]; grind
  have h1 := rat_sq_nonneg w0.re
  have h2 := rat_sq_nonneg w0.im
  have h3 := rat_sq_nonneg w1.re
  have h4 := rat_sq_nonneg w1.im
  have hpos : (0 : Rat) < (quadForm test_g v0 v1).re := by
    by_cases hz : (quadForm test_g v0 v1).re = 0
    · exfalso
      have hw0r : w0.re = 0 := by
        by_cases h : w0.re = 0; · exact h
        · have := rat_sq_pos h; grind
      have hw0i : w0.im = 0 := by
        by_cases h : w0.im = 0; · exact h
        · have := rat_sq_pos h; grind
      have hw1r : w1.re = 0 := by
        by_cases h : w1.re = 0; · exact h
        · have := rat_sq_pos h; grind
      have hw1i : w1.im = 0 := by
        by_cases h : w1.im = 0; · exact h
        · have := rat_sq_pos h; grind
      simp [w0, w1] at hw0r hw0i hw1r hw1i
      rcases hv with h0 | h1'
      · exact h0 (by ext <;> simp <;> grind)
      · exact h1' (by ext <;> simp <;> grind)
    · grind
  exact ⟨hpos, him⟩

/--
  Exact `E_4(f)` and `E_2(I_{2,4}(f))` for `f = σ^{-1/8} g σ^{-1/8}` with `g = h^2` (`g^2 = h^4, g^3 = h^6`).
  By `gksl_diag_scale_inv`, replacing `σ^{1/8} = Z_1^{-1/8} diag(4, 5)` by `diag(4, 5)` and
  `σ^{1/4} = Z_1^{-1/4} diag(16, 25)` by `diag(16, 25)` is an exact identity!
-/
def w1_E4_q : Qi :=
  Qi.ofRat (-((2 : Rat) / 3)) *
    tr ((test_g * test_g * test_g) *
      diagSandwich 4 5 (w1_L_op (diagSandwich ((1 : Rat) / 4) ((1 : Rat) / 5) test_g)))

def w1_E2_p4_q : Qi :=
  Qi.ofRat (-1) *
    tr ((test_g * test_g) *
      diagSandwich 16 25 (w1_L_op (diagSandwich ((1 : Rat) / 16) ((1 : Rat) / 25) (test_g * test_g))))

theorem test_g_eq : test_g = ofReal 5 (-4) (-4) 5 := by
  ext <;> simp [test_g, test_h, ofReal] <;> grind

theorem test_g2_eq : test_g * test_g = ofReal 41 (-40) (-40) 41 := by
  rw [test_g_eq]; ext <;> simp [ofReal] <;> grind

theorem test_g3_eq : test_g * test_g * test_g = ofReal 365 (-364) (-364) 365 := by
  rw [test_g2_eq, test_g_eq]; ext <;> simp [ofReal] <;> grind

theorem test_gh_eq : test_g * test_h = ofReal 14 (-13) (-13) 14 := by
  rw [test_g_eq]; ext <;> simp [test_h, ofReal] <;> grind

/--
  MAIN THEOREM 1 (Qubit `M_2(ℂ)`, `p = 4`):
  Strict refutation of Kastoryano-Temme strong `L_4`-regularity `E_4(f) ≥ (2/4) E_2(I_{2,4}(f))`.
-/
theorem w1_violates_strong_L4 :
    w1_E4_q = Qi.ofRat ((172576466321 : Rat) / 211440000) ∧
    w1_E2_p4_q = Qi.ofRat ((231815276321 : Rat) / 140960000) ∧
    (0 : Rat) < w1_E4_q.re ∧
    (0 : Rat) < w1_E2_p4_q.re ∧
    w1_E4_q.re < ((2 : Rat) / 4) * w1_E2_p4_q.re := by
  have hE4 : w1_E4_q = Qi.ofRat ((172576466321 : Rat) / 211440000) := by
    unfold w1_E4_q
    rw [test_g3_eq, test_g_eq]
    ext <;> simp [w1_L_op, gkslL, comm, acomm, smul, adj,
      diagSandwich, diag, tr, w1_H, w1_L, ofReal] <;> grind
  have hE2 : w1_E2_p4_q = Qi.ofRat ((231815276321 : Rat) / 140960000) := by
    unfold w1_E2_p4_q
    rw [test_g2_eq]
    ext <;> simp [w1_L_op, gkslL, comm, acomm, smul, adj,
      diagSandwich, diag, tr, w1_H, w1_L, ofReal] <;> grind
  rw [hE4, hE2]
  simp
  grind

/-! ### Witness 1, Test B (`p = 1` on SAME generator `L_1`): Exact Refutation of `E_1(f) ≥ 2 E_2(I_{2,1}(f))` -/

def w1_U : Mat2 := ofReal (4 / 5) (-3 / 5) (3 / 5) (4 / 5)
def w1_P0 : Mat2 := w1_U * e00 * adj w1_U
def w1_P1 : Mat2 := w1_U * e11 * adj w1_U
def w1_g1 : Mat2 := w1_P0 + smul (Qi.ofRat 121) w1_P1
def w1_g1_sqrt : Mat2 := w1_P0 + smul (Qi.ofRat 11) w1_P1

theorem w1_P0_eq : w1_P0 = ofReal (16 / 25) (12 / 25) (12 / 25) (9 / 25) := by
  ext <;> simp [w1_P0, w1_U, ofReal, adj, e00] <;> grind

theorem w1_P1_eq : w1_P1 = ofReal (9 / 25) (-12 / 25) (-12 / 25) (16 / 25) := by
  ext <;> simp [w1_P1, w1_U, ofReal, adj, e11] <;> grind

theorem w1_g1_eq : w1_g1 = ofReal (221 / 5) (-288 / 5) (-288 / 5) (389 / 5) := by
  unfold w1_g1; rw [w1_P0_eq, w1_P1_eq]
  ext <;> simp [ofReal, smul] <;> grind

theorem w1_g1_sqrt_eq : w1_g1_sqrt = ofReal (23 / 5) (-24 / 5) (-24 / 5) (37 / 5) := by
  unfold w1_g1_sqrt; rw [w1_P0_eq, w1_P1_eq]
  ext <;> simp [ofReal, smul] <;> grind

theorem w1_p1_input_valid :
    adj w1_U * w1_U = eye ∧
    w1_P0 + w1_P1 = eye ∧
    w1_P0 * w1_P0 = w1_P0 ∧
    w1_P1 * w1_P1 = w1_P1 ∧
    w1_P0 * w1_P1 = 0 ∧
    w1_g1_sqrt * w1_g1_sqrt = w1_g1 ∧
    isPosDef w1_g1 ∧
    tr (w1_LStar_op w1_g1) = 0 := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · ext <;> simp [w1_U, ofReal, adj, eye] <;> grind
  · rw [w1_P0_eq, w1_P1_eq]; ext <;> simp [ofReal, eye] <;> grind
  · rw [w1_P0_eq]; ext <;> simp [ofReal] <;> grind
  · rw [w1_P1_eq]; ext <;> simp [ofReal] <;> grind
  · rw [w1_P0_eq, w1_P1_eq]; ext <;> simp [ofReal] <;> grind
  · rw [w1_g1_sqrt_eq, w1_g1_eq]; ext <;> simp [ofReal] <;> grind
  · refine ⟨by rw [w1_g1_eq]; ext <;> simp [adj, ofReal], ?_⟩
    intro v0 v1 hv
    have him : (quadForm w1_g1 v0 v1).im = 0 := by
      rw [w1_g1_eq]; simp [quadForm, ofReal]; grind
    -- `v† g_1 v = |u_0|^2 + 121 |u_1|^2` where `u = U† v`
    let u0 : Qi := (Qi.ofRat (4 / 5)) * v0 + (Qi.ofRat (3 / 5)) * v1
    let u1 : Qi := (Qi.ofRat (-3 / 5)) * v0 + (Qi.ofRat (4 / 5)) * v1
    have hspec : (quadForm w1_g1 v0 v1).re =
        u0.re * u0.re + u0.im * u0.im + 121 * (u1.re * u1.re) + 121 * (u1.im * u1.im) := by
      rw [w1_g1_eq]; simp [quadForm, ofReal, u0, u1]; grind
    have h1 := rat_sq_nonneg u0.re
    have h2 := rat_sq_nonneg u0.im
    have h3 := rat_mul_sq_nonneg (by grind : (0 : Rat) ≤ 121) u1.re
    have h4 := rat_mul_sq_nonneg (by grind : (0 : Rat) ≤ 121) u1.im
    have hpos : (0 : Rat) < (quadForm w1_g1 v0 v1).re := by
      by_cases hz : (quadForm w1_g1 v0 v1).re = 0
      · exfalso
        have hu0r : u0.re = 0 := by
          by_cases h : u0.re = 0; · exact h
          · have := rat_sq_pos h; grind
        have hu0i : u0.im = 0 := by
          by_cases h : u0.im = 0; · exact h
          · have := rat_sq_pos h; grind
        have hu1r : u1.re = 0 := by
          by_cases h : u1.re = 0; · exact h
          · have := rat_mul_sq_pos (by grind : (0 : Rat) < 121) h; grind
        have hu1i : u1.im = 0 := by
          by_cases h : u1.im = 0; · exact h
          · have := rat_mul_sq_pos (by grind : (0 : Rat) < 121) h; grind
        simp [u0, u1] at hu0r hu0i hu1r hu1i
        rcases hv with h0 | h1'
        · exact h0 (by ext <;> simp <;> grind)
        · exact h1' (by ext <;> simp <;> grind)
      · grind
    exact ⟨hpos, him⟩
  · rw [w1_g1_eq]
    ext <;> simp [w1_LStar_op, gkslLStar, comm, acomm, smul, adj, tr,
      w1_H, w1_L, ofReal] <;> grind

/--
  Exact `E_1(f_1)` trace formula in terms of `ln11 = ln(11)` and `ln54 = ln(5/4)`:
  Since `g_1 = P_0 + 11^2 P_1` (`ln g_1 = (2 ln 11) P_1`), `ln σ_1 = (8 ln 4 - ln Z_1) I + (8 ln(5/4)) E_{11}`,
  and `Tr(L_1*(g_1)) = 0` kills every scalar multiple of `I`,
    `E_1(f_1) = -(1/2) Tr(L_1*(g_1) * ((2 ln 11) P_1 - (8 ln(5/4)) E_{11}))`.
-/
def w1_E1_of_logs (ln11 ln54 : Rat) : Qi :=
  Qi.ofRat (-((1 : Rat) / 2)) *
    tr (w1_LStar_op w1_g1 * (smul (Qi.ofRat (2 * ln11)) w1_P1 - smul (Qi.ofRat (8 * ln54)) e11))

def w1_E2_p1_q : Qi :=
  Qi.ofRat (-1) *
    tr (w1_g1_sqrt *
      diagSandwich 16 25 (w1_L_op (diagSandwich ((1 : Rat) / 16) ((1 : Rat) / 25) w1_g1_sqrt)))

/--
  MAIN THEOREM 2 (Qubit `M_2(ℂ)`, `p = 1` on the SAME generator `L_1`):
  1. Exact trace expansion `E_1(f_1) = (227696469/20000000) ln(11) + (16731301101/176200000) ln(5/4)`
  2. Exact `2 E_2(I_{2,1}(f_1)) = 19231463149 / 352400000`
  3. Elementary certificate `(8/3)^5 > 121` (since `e > 1 + 1 + 1/2 + 1/6 = 8/3 ⇒ ln 11 < 5/2`, and `e^{1/4} > 5/4 ⇒ ln(5/4) < 1/4`)
  4. For ALL `ln11 < 5/2` and `ln54 < 1/4`, `E_1(f_1) < 2 E_2(I_{2,1}(f_1))` strictly!
-/
theorem w1_violates_strong_L1 :
    (∀ ln11 ln54 : Rat,
      w1_E1_of_logs ln11 ln54 =
        Qi.ofRat (((227696469 : Rat) / 20000000) * ln11 + ((16731301101 : Rat) / 176200000) * ln54)) ∧
    w1_E2_p1_q = Qi.ofRat ((19231463149 : Rat) / 704800000) ∧
    (121 : Rat) < ((8 : Rat) / 3) ^ 5 ∧
    (∀ ln11 ln54 : Rat, ln11 < (5 : Rat) / 2 → ln54 < (1 : Rat) / 4 →
      (w1_E1_of_logs ln11 ln54).re < 2 * w1_E2_p1_q.re) := by
  have hE1 : ∀ ln11 ln54 : Rat,
      w1_E1_of_logs ln11 ln54 =
        Qi.ofRat (((227696469 : Rat) / 20000000) * ln11 + ((16731301101 : Rat) / 176200000) * ln54) := by
    intro ln11 ln54
    unfold w1_E1_of_logs
    rw [w1_g1_eq, w1_P1_eq]
    ext <;> simp [w1_LStar_op, gkslLStar, comm, acomm, smul, adj, tr,
      w1_H, w1_L, ofReal, e11] <;> grind
  have hE2 : w1_E2_p1_q = Qi.ofRat ((19231463149 : Rat) / 704800000) := by
    unfold w1_E2_p1_q
    rw [w1_g1_sqrt_eq]
    ext <;> simp [w1_L_op, gkslL, comm, acomm,
      smul, adj, diagSandwich, diag, tr, w1_H, w1_L, ofReal] <;> grind
  refine ⟨hE1, hE2, by grind, ?_⟩
  intro ln11 ln54 h11 h54
  rw [hE1 ln11 ln54, hE2]
  simp
  grind

end Witness1

/-! ## Section 4: Witness 2 (`M_2(ℂ)` — Exact Rational Refutation at `p = 3`) -/

section Witness2

open Mat2

def w2_z : Rat := 260917841          -- 4^12 + 5^12
def w2_r0 : Rat := 4096              -- 4^6
def w2_r1 : Rat := 15625             -- 5^6
def w2_s0 : Rat := 16777216 / 260917841
def w2_s1 : Rat := 244140625 / 260917841
def w2_sigma : Mat2 := diag w2_s0 w2_s1

/-- Single jump operator `L_2 = σ^{1/4} K σ^{-1/4}` for `K = [[-2, 1], [1, 0]]`. -/
def w2_L : Mat2 := ofReal (-2) (64 / 125) (125 / 64) 0

/-- KMS-compensating Hermitian Hamiltonian `H_2 = (737856 / 2465125) σ_y`. -/
def w2_H : Mat2 :=
  ⟨0, ⟨0, -((737856 : Rat) / 2465125)⟩, ⟨0, (737856 : Rat) / 2465125⟩, 0⟩

def w2_L_op (X : Mat2) : Mat2 := gkslL w2_H w2_L X
def w2_LStar_op (rho : Mat2) : Mat2 := gkslLStar w2_H w2_L rho
def w2_Gamma (X : Mat2) : Mat2 := gammaSig w2_z w2_r0 w2_r1 X
def w2_kms (X Y : Mat2) : Qi := kmsIP w2_z w2_r0 w2_r1 X Y
def w2_gns (X Y : Mat2) : Qi := gnsIP w2_s0 w2_s1 X Y

theorem w2_sigma_valid :
    (0 : Rat) < w2_s0 ∧ (0 : Rat) < w2_s1 ∧ w2_s0 + w2_s1 = 1 ∧ w2_s0 ≠ w2_s1 := by
  simp [w2_s0, w2_s1]; grind

theorem w2_H_hermitian : isHermitian w2_H := by
  ext <;> simp [adj, w2_H]

theorem w2_trace_duality (A B : Mat2) :
    tr (adj A * w2_L_op B) = tr (adj (w2_LStar_op A) * B) :=
  gksl_trace_duality w2_H w2_L A B w2_H_hermitian

theorem w2_unital : w2_L_op eye = 0 := by
  ext <;> simp [w2_L_op, gkslL, comm, acomm, smul, adj, w2_H, w2_L, ofReal, eye] <;> grind

theorem w2_stationary : w2_LStar_op w2_sigma = 0 := by
  ext <;> simp [w2_LStar_op, gkslLStar, comm, acomm, smul, adj,
    w2_H, w2_L, w2_sigma, w2_s0, w2_s1, ofReal, diag] <;> grind

theorem w2_kms_intertwining (X : Mat2) :
    w2_Gamma (w2_L_op X) = w2_LStar_op (w2_Gamma X) := by
  ext <;> simp [w2_Gamma, gammaSig, diagSandwich, diag, w2_z, w2_r0, w2_r1,
    w2_L_op, w2_LStar_op, gkslL, gkslLStar, comm, acomm, smul, adj, w2_H, w2_L, ofReal] <;> grind

theorem w2_kms_symmetric (X Y : Mat2) :
    w2_kms X (w2_L_op Y) = w2_kms (w2_L_op X) Y := by
  ext <;> simp [w2_kms, kmsIP, gammaSig, diagSandwich, diag, w2_z, w2_r0, w2_r1,
    w2_L_op, gkslL, comm, acomm, smul, adj, tr, w2_H, w2_L, ofReal] <;> grind

theorem w2_not_gns_symmetric :
    modularOp w2_s0 w2_s1 (w2_L_op e01) ≠ w2_L_op (modularOp w2_s0 w2_s1 e01) ∧
    w2_gns e01 (w2_L_op e00) ≠ w2_gns (w2_L_op e01) e00 := by
  constructor
  · intro h
    have h00 := congrArg (fun M => M.a00.re) h
    simp [modularOp, diag, w2_s0, w2_s1, w2_L_op, gkslL, comm, acomm, smul, adj,
      w2_H, w2_L, ofReal, e01] at h00
    grind
  · intro h
    have hr := congrArg Qi.re h
    simp [w2_gns, gnsIP, diag, w2_s0, w2_s1, w2_L_op, gkslL, comm, acomm, smul, adj, tr,
      w2_H, w2_L, ofReal, e01, e00] at hr
    grind

theorem w2_strict_coercivity (X : Mat2)
    (hTr : tr (w2_sigma * X) = 0) (hne : X ≠ 0) :
    (0 : Rat) < (w2_kms X (-w2_L_op X)).re ∧ (w2_kms X (-w2_L_op X)).im = 0 := by
  have hTrR : ((16777216 : Rat) / 260917841) * X.a00.re + ((244140625 : Rat) / 260917841) * X.a11.re = 0 := by
    have := congrArg Qi.re hTr
    simp [w2_sigma, w2_s0, w2_s1, diag, tr] at this
    grind
  have hTrI : ((16777216 : Rat) / 260917841) * X.a00.im + ((244140625 : Rat) / 260917841) * X.a11.im = 0 := by
    have := congrArg Qi.im hTr
    simp [w2_sigma, w2_s0, w2_s1, diag, tr] at this
    grind
  let tR : Rat := X.a11.re / 16777216
  let sR : Rat := (X.a01.re + X.a10.re) / 2
  let aR : Rat := (X.a01.re - X.a10.re) / 2
  let tI : Rat := X.a11.im / 16777216
  let sI : Rat := (X.a01.im + X.a10.im) / 2
  let aI : Rat := (X.a01.im - X.a10.im) / 2
  let q00 : Rat := 16698741824000000
  let q01 : Rat := -((2048000000000 : Rat) / 19721)
  let det : Rat := (5486149571078481984000000 : Rat) / 388917841
  let caa : Rat := (644917841 : Rat) / 260917841
  have him : (w2_kms X (-w2_L_op X)).im = 0 := by
    simp [w2_kms, kmsIP, gammaSig, diagSandwich, diag, w2_z, w2_r0, w2_r1,
      w2_L_op, gkslL, comm, acomm, smul, adj, tr, w2_H, w2_L, ofReal]
    grind
  have hsos : q00 * (w2_kms X (-w2_L_op X)).re =
      (q00 * tR + q01 * sR) * (q00 * tR + q01 * sR) + det * (sR * sR) + (q00 * caa) * (aR * aR) +
      (q00 * tI + q01 * sI) * (q00 * tI + q01 * sI) + det * (sI * sI) + (q00 * caa) * (aI * aI) := by
    simp [w2_kms, kmsIP, gammaSig, diagSandwich, diag, w2_z, w2_r0, w2_r1,
      w2_L_op, gkslL, comm, acomm, smul, adj, tr, w2_H, w2_L, ofReal,
      tR, sR, aR, tI, sI, aI, q00, q01, det, caa]
    grind
  have hq00_pos : (0 : Rat) < q00 := by simp [q00]; grind
  have hdet_pos : (0 : Rat) < det := by simp [det]; grind
  have hqcaa_pos : (0 : Rat) < q00 * caa := by simp [q00, caa]; grind
  have h1 := rat_sq_nonneg (q00 * tR + q01 * sR)
  have h2 := rat_mul_sq_nonneg (by grind : (0 : Rat) ≤ det) sR
  have h3 := rat_mul_sq_nonneg (by grind : (0 : Rat) ≤ q00 * caa) aR
  have h4 := rat_sq_nonneg (q00 * tI + q01 * sI)
  have h5 := rat_mul_sq_nonneg (by grind : (0 : Rat) ≤ det) sI
  have h6 := rat_mul_sq_nonneg (by grind : (0 : Rat) ≤ q00 * caa) aI
  have hnonneg : (0 : Rat) ≤ q00 * (w2_kms X (-w2_L_op X)).re := by grind
  have hpos_scaled : (0 : Rat) < q00 * (w2_kms X (-w2_L_op X)).re := by
    by_cases hz : q00 * (w2_kms X (-w2_L_op X)).re = 0
    · exfalso
      have hsR0 : sR = 0 := by
        by_cases h : sR = 0; · exact h
        · have := rat_mul_sq_pos hdet_pos h; grind
      have haR0 : aR = 0 := by
        by_cases h : aR = 0; · exact h
        · have := rat_mul_sq_pos hqcaa_pos h; grind
      have hsI0 : sI = 0 := by
        by_cases h : sI = 0; · exact h
        · have := rat_mul_sq_pos hdet_pos h; grind
      have haI0 : aI = 0 := by
        by_cases h : aI = 0; · exact h
        · have := rat_mul_sq_pos hqcaa_pos h; grind
      have htR0 : tR = 0 := by
        by_cases h : q00 * tR + q01 * sR = 0; · grind
        · have := rat_sq_pos h; grind
      have htI0 : tI = 0 := by
        by_cases h : q00 * tI + q01 * sI = 0; · grind
        · have := rat_sq_pos h; grind
      apply hne
      ext <;> simp [tR, sR, aR, tI, sI, aI] at htR0 hsR0 haR0 htI0 hsI0 haI0 ⊢ <;> grind
    · grind
  exact ⟨by grind, him⟩

theorem w2_primitive :
    (∀ X : Mat2, w2_L_op X = 0 → ∃ c : Qi, X = smul c eye) ∧
    (∀ rho : Mat2, w2_LStar_op rho = 0 → tr rho = 1 → rho = w2_sigma) := by
  have hsum : (w2_r0 * w2_r0) / w2_z + (w2_r1 * w2_r1) / w2_z = 1 := by
    simp [w2_r0, w2_r1, w2_z]; grind
  have hcoerc : ∀ Y : Mat2,
      tr (diag ((w2_r0 * w2_r0) / w2_z) ((w2_r1 * w2_r1) / w2_z) * Y) = 0 → Y ≠ 0 →
      (0 : Rat) < (kmsIP w2_z w2_r0 w2_r1 Y (-gkslL w2_H w2_L Y)).re := by
    intro Y hTr hne
    have hTr' : tr (w2_sigma * Y) = 0 := by
      have hr := congrArg Qi.re hTr
      have hi := congrArg Qi.im hTr
      simp [w2_r0, w2_r1, w2_z, diag, tr] at hr hi
      ext <;> simp [w2_sigma, w2_s0, w2_s1, diag, tr] <;> grind
    exact (w2_strict_coercivity Y hTr' hne).1
  have hker := ker_trivial_of_coercive w2_H w2_L w2_z w2_r0 w2_r1 hsum w2_unital hcoerc
  have huniq := unique_stationary_of_ker_trivial w2_H w2_L w2_z w2_r0 w2_r1
    (by simp [w2_z]) (by simp [w2_r0]) (by simp [w2_r1]) hsum w2_kms_intertwining hker
  refine ⟨hker, ?_⟩
  intro rho hLrho hTr
  have h := huniq rho hLrho hTr
  rw [h]
  ext <;> simp [w2_sigma, w2_s0, w2_s1, w2_r0, w2_r1, w2_z, diag] <;> grind

/--
  Exact `E_3(f)` and `E_2(I_{2,3}(f))` for `f = σ^{-1/6} g σ^{-1/6}` with `g = h^2` (`g^{3/2} = h^3, g^2 = h^4`).
  By `gksl_diag_scale_inv`, `σ^{1/6} = Z_2^{-1/6} diag(16, 25)` and `σ^{1/4} = Z_2^{-1/4} diag(64, 125)`
  yield exact scale-invariant rational traces.
-/
def w2_E3_q : Qi :=
  Qi.ofRat (-((3 : Rat) / 4)) *
    tr ((test_g * test_g) *
      diagSandwich 16 25 (w2_L_op (diagSandwich ((1 : Rat) / 16) ((1 : Rat) / 25) test_g)))

def w2_E2_p3_q : Qi :=
  Qi.ofRat (-1) *
    tr ((test_g * test_h) *
      diagSandwich 64 125 (w2_L_op (diagSandwich ((1 : Rat) / 64) ((1 : Rat) / 125) (test_g * test_h))))

/--
  MAIN THEOREM 3 (Qubit `M_2(ℂ)`, `p = 3`):
  Strict refutation of Kastoryano-Temme strong `L_3`-regularity `E_3(f) ≥ (2/3) E_2(I_{2,3}(f))`.
-/
theorem w2_violates_strong_L3 :
    w2_E3_q = Qi.ofRat ((733800145623 : Rat) / 1894400000) ∧
    w2_E2_p3_q = Qi.ofRat ((11317777830181 : Rat) / 19417600000) ∧
    (0 : Rat) < w2_E3_q.re ∧
    (0 : Rat) < w2_E2_p3_q.re ∧
    w2_E3_q.re < ((2 : Rat) / 3) * w2_E2_p3_q.re := by
  have hE3 : w2_E3_q = Qi.ofRat ((733800145623 : Rat) / 1894400000) := by
    unfold w2_E3_q
    rw [test_g2_eq, test_g_eq]
    ext <;> simp [w2_L_op, gkslL, comm, acomm, smul, adj,
      diagSandwich, diag, tr, w2_H, w2_L, ofReal] <;> grind
  have hE2 : w2_E2_p3_q = Qi.ofRat ((11317777830181 : Rat) / 19417600000) := by
    unfold w2_E2_p3_q
    rw [test_gh_eq]
    ext <;> simp [w2_L_op, gkslL, comm, acomm, smul, adj,
      diagSandwich, diag, tr, w2_H, w2_L, ofReal] <;> grind
  rw [hE3, hE2]
  simp
  grind

end Witness2

end KMSRegularity

#print axioms KMSRegularity.Mat2.gksl_trace_duality
#print axioms KMSRegularity.Mat2.gksl_diag_scale_inv
#print axioms KMSRegularity.w1_sigma_valid
#print axioms KMSRegularity.w1_H_hermitian
#print axioms KMSRegularity.w1_unital
#print axioms KMSRegularity.w1_stationary
#print axioms KMSRegularity.w1_kms_intertwining
#print axioms KMSRegularity.w1_kms_symmetric
#print axioms KMSRegularity.w1_not_gns_symmetric
#print axioms KMSRegularity.w1_strict_coercivity
#print axioms KMSRegularity.w1_primitive
#print axioms KMSRegularity.test_h_posdef
#print axioms KMSRegularity.test_g_posdef
#print axioms KMSRegularity.w1_violates_strong_L4
#print axioms KMSRegularity.w1_p1_input_valid
#print axioms KMSRegularity.w1_violates_strong_L1
#print axioms KMSRegularity.w2_sigma_valid
#print axioms KMSRegularity.w2_H_hermitian
#print axioms KMSRegularity.w2_unital
#print axioms KMSRegularity.w2_stationary
#print axioms KMSRegularity.w2_kms_intertwining
#print axioms KMSRegularity.w2_kms_symmetric
#print axioms KMSRegularity.w2_not_gns_symmetric
#print axioms KMSRegularity.w2_strict_coercivity
#print axioms KMSRegularity.w2_primitive
#print axioms KMSRegularity.w2_violates_strong_L3
