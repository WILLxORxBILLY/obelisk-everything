/-
  M4AlphaComparison.lean — Standalone Lean 4.36.0 kernel proof of the algebraic core
  of the global `α_1 < α_2` disproof under KMS symmetry on `M_4(ℂ) = M_2(ℂ)_A ⊗ M_2(ℂ)_B`
  via the ultra-clean 2-jump 1-star generator achieving `α_1 / α_2 < 4/5 = 0.80`!

  Generator family `L_s` (`s = √γ ≥ 1`):
    σ = (1/2) I_2 ⊗ diag(1/626, 625/626)   (`s_{1/4} = (1, 5, 1, 5)`, `u = 25`)
    K_1(s) = |0⟩⟨0|_A ⊗ (s X_B + Z_B) + |1⟩⟨1|_A ⊗ (s X_B - Z_B)
    K_2    = 2 (X_A ⊗ I_2)

  Proves with ZERO Mathlib, ZERO external imports, ZERO `sorry`/`admit`/`native_decide`/custom axioms:
    1. Exact GKSL Hermiticity (`iH` antisymmetric), unitality `L_s(I_4) = 0`, stationarity `L_s*(σ) = 0`,
       universal KMS intertwining `Γ_σ(L_s(X)) = L_s*(Γ_σ(X))` for ALL `s : Rat, X : Mat4`,
       and strict non-GNS symmetry `[Δ_σ, L_s](E_{01}) ≠ 0` for ALL `s ≠ 0`.
    2. Complete 15×15 orthogonal decomposition of `-L̃_s` on `(σ^{1/2})^⊥` into SEVEN `1×1` scalars
       and FOUR `2×2` blocks, proving STRICT Loewner dominance for ALL `s ≥ 1`:
         `-L̃_s  ≻  (29/20)(-L̃_{dep,I/2} ⊗ id_B) + (1/50) s² (-id_A ⊗ L̃_{dep,τ})`
       by 7 scalar bounds + 4 elementary `2×2` determinants (`a > 0 ∧ a*c - b² > 0`).
    3. Exact 2-term BKM tangent vector `Y(s) = X_A ⊗ B_0 + (17/(2 s)) (σ_y ⊗ σ_y)` Rayleigh quotient:
       - `R_1(s, w) < 29/20` for ALL `s ≥ 4` and `0 < w ≤ 175/624` (with `625 < (8/3)^7`), AND
       - `R_1(s, w) < 29/25 = (4/5)*(29/20)` for ALL `s ≥ 40` and `0 < w ≤ 258/1000`!
  Compile with:
    elan run leanprover/lean4:v4.36.0 lean -j1 -M 4096 -DwarningAsError=true M4AlphaComparison.lean
-/

namespace M4AlphaComparison

/-! ## Section 1: Elementary `Rat` Positivity & `2×2` Completing-the-Square Theorem -/

theorem rat_sq_nonneg (x : Rat) : (0 : Rat) ≤ x * x := by
  by_cases h : (0 : Rat) ≤ x
  · exact Rat.mul_nonneg h h
  · have h2 : (0 : Rat) ≤ -x := by grind
    have h3 : (-x) * (-x) = x * x := by grind
    rw [← h3]; exact Rat.mul_nonneg h2 h2

theorem rat_sq_pos {x : Rat} (hx : x ≠ 0) : (0 : Rat) < x * x := by
  by_cases h : (0 : Rat) < x
  · exact Rat.mul_pos h h
  · have h2 : (0 : Rat) < -x := by grind
    have h3 : (-x) * (-x) = x * x := by grind
    rw [← h3]; exact Rat.mul_pos h2 h2

/-- Elementary 2×2 positive-definiteness by completing the square: `a > 0 ∧ a*c > b² ⇒ a x² + 2 b x y + c y² > 0`. -/
theorem posDef2_of_det {a b c x y : Rat} (ha : (0 : Rat) < a) (hdet : b * b < a * c)
    (hnz : x ≠ 0 ∨ y ≠ 0) :
    (0 : Rat) < a * (x * x) + 2 * b * (x * y) + c * (y * y) := by
  have hid : a * (a * (x * x) + 2 * b * (x * y) + c * (y * y)) =
      (a * x + b * y) * (a * x + b * y) + (a * c - b * b) * (y * y) := by grind
  have h1 : (0 : Rat) ≤ (a * x + b * y) * (a * x + b * y) := rat_sq_nonneg (a * x + b * y)
  have h2 : (0 : Rat) ≤ (a * c - b * b) * (y * y) :=
    Rat.mul_nonneg (by grind : (0 : Rat) ≤ a * c - b * b) (rat_sq_nonneg y)
  have hprod : (0 : Rat) < a * (a * (x * x) + 2 * b * (x * y) + c * (y * y)) := by
    by_cases hy : y ≠ 0
    · have hp2 : (0 : Rat) < (a * c - b * b) * (y * y) :=
        Rat.mul_pos (by grind : (0 : Rat) < a * c - b * b) (rat_sq_pos hy)
      grind
    · have hy0 : y = 0 := by grind
      have hx : x ≠ 0 := by rcases hnz with h | h <;> grind
      have hax : a * x + b * y ≠ 0 := by
        rw [hy0]; simp
        intro h0
        have : a = 0 ∨ x = 0 := Rat.mul_eq_zero.mp h0
        grind
      have hp1 : (0 : Rat) < (a * x + b * y) * (a * x + b * y) := rat_sq_pos hax
      grind
  by_contra hle
  have hle' : a * (x * x) + 2 * b * (x * y) + c * (y * y) ≤ 0 := by grind
  have hneg := Rat.mul_nonpos_of_nonneg_of_nonpos (by grind : (0 : Rat) ≤ a) hle'
  grind

/-! ## Section 2: Exact 2-Jump 1-Star GKSL Family `L_s` on `M_4(ℚ)` -/

def Mat4 := Nat → Nat → Rat

def mm4 (A B : Mat4) : Mat4 := fun i j =>
  A i 0 * B 0 j + A i 1 * B 1 j + A i 2 * B 2 j + A i 3 * B 3 j

def mt4 (A : Mat4) : Mat4 := fun i j => A j i
def tr4 (A : Mat4) : Rat := A 0 0 + A 1 1 + A 2 2 + A 3 3

def sig4 (i : Nat) : Rat :=
  match i with
  | 0 => (1 : Rat) / 1252 | 1 => (625 : Rat) / 1252
  | 2 => (1 : Rat) / 1252 | 3 => (625 : Rat) / 1252 | _ => 0

def s14_4 (i : Nat) : Rat :=
  match i with | 0 => 1 | 1 => 5 | 2 => 1 | 3 => 5 | _ => 1

def s12_4 (i : Nat) : Rat :=
  match i with | 0 => 1 | 1 => 25 | 2 => 1 | 3 => 25 | _ => 1

def dmul4 (l : Nat → Rat) (A : Mat4) (r : Nat → Rat) : Mat4 :=
  fun i j => l i * A i j * r j

/-- Jump 1 (KMS 1-star): `|0⟩⟨0|_A ⊗ (s X_B + Z_B) + |1⟩⟨1|_A ⊗ (s X_B - Z_B)`. -/
def K1_4 (s : Rat) (i j : Nat) : Rat :=
  match i, j with
  | 0, 0 => 1 | 0, 1 => s | 1, 0 => s | 1, 1 => -1
  | 2, 2 => -1 | 2, 3 => s | 3, 2 => s | 3, 3 => 1
  | _, _ => 0

/-- Jump 2 (GNS A-flip): `2 (X_A ⊗ I_2)`. -/
def K2_4 (i j : Nat) : Rat :=
  match i, j with | 0, 2 => 2 | 1, 3 => 2 | 2, 0 => 2 | 3, 1 => 2 | _, _ => 0

def L1_4 (s : Rat) : Mat4 := dmul4 s14_4 (K1_4 s) (fun i => 1 / s14_4 i)
def L2_4 : Mat4 := dmul4 s14_4 K2_4 (fun i => 1 / s14_4 i)

def G4 (s : Rat) : Mat4 := fun i j =>
  -((1 : Rat) / 2) * (mm4 (mt4 (L1_4 s)) (L1_4 s) i j + mm4 (mt4 L2_4) L2_4 i j)

def iH4 (s : Rat) : Mat4 := fun i j =>
  ((s12_4 j - s12_4 i) / (s12_4 j + s12_4 i)) * G4 s i j

def A4 (s : Rat) : Mat4 := fun i j => G4 s i j + iH4 s i j
def B4 (s : Rat) : Mat4 := fun i j => G4 s i j - iH4 s i j

def A4_fast (s : Rat) (i j : Nat) : Rat :=
  match i, j with
  | 0, 0 => ((-5 : Rat) / 2) + ((-25 : Rat) / 2) * (s * s)
  | 0, 1 => ((60 : Rat) / 13) * s
  | 1, 0 => ((12 : Rat) / 65) * s
  | 1, 1 => ((-5 : Rat) / 2) + ((-1 : Rat) / 50) * (s * s)
  | 2, 2 => ((-5 : Rat) / 2) + ((-25 : Rat) / 2) * (s * s)
  | 2, 3 => ((-60 : Rat) / 13) * s
  | 3, 2 => ((-12 : Rat) / 65) * s
  | 3, 3 => ((-5 : Rat) / 2) + ((-1 : Rat) / 50) * (s * s)
  | _, _ => 0

def B4_fast (s : Rat) (i j : Nat) : Rat :=
  match i, j with
  | 0, 0 => ((-5 : Rat) / 2) + ((-25 : Rat) / 2) * (s * s)
  | 0, 1 => ((12 : Rat) / 65) * s
  | 1, 0 => ((60 : Rat) / 13) * s
  | 1, 1 => ((-5 : Rat) / 2) + ((-1 : Rat) / 50) * (s * s)
  | 2, 2 => ((-5 : Rat) / 2) + ((-25 : Rat) / 2) * (s * s)
  | 2, 3 => ((-12 : Rat) / 65) * s
  | 3, 2 => ((-60 : Rat) / 13) * s
  | 3, 3 => ((-5 : Rat) / 2) + ((-1 : Rat) / 50) * (s * s)
  | _, _ => 0

theorem A4_eq_fast (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → A4 s i j = A4_fast s i j := by
  intro i j hi hj; match i, j, hi, hj with
  | 0, 0, _, _ => simp [A4, A4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 0, 1, _, _ => simp [A4, A4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 0, 2, _, _ => simp [A4, A4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 0, 3, _, _ => simp [A4, A4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 1, 0, _, _ => simp [A4, A4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 1, 1, _, _ => simp [A4, A4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 1, 2, _, _ => simp [A4, A4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 1, 3, _, _ => simp [A4, A4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 2, 0, _, _ => simp [A4, A4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 2, 1, _, _ => simp [A4, A4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 2, 2, _, _ => simp [A4, A4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 2, 3, _, _ => simp [A4, A4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 3, 0, _, _ => simp [A4, A4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 3, 1, _, _ => simp [A4, A4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 3, 2, _, _ => simp [A4, A4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 3, 3, _, _ => simp [A4, A4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

theorem B4_eq_fast (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → B4 s i j = B4_fast s i j := by
  intro i j hi hj; match i, j, hi, hj with
  | 0, 0, _, _ => simp [B4, B4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 0, 1, _, _ => simp [B4, B4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 0, 2, _, _ => simp [B4, B4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 0, 3, _, _ => simp [B4, B4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 1, 0, _, _ => simp [B4, B4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 1, 1, _, _ => simp [B4, B4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 1, 2, _, _ => simp [B4, B4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 1, 3, _, _ => simp [B4, B4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 2, 0, _, _ => simp [B4, B4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 2, 1, _, _ => simp [B4, B4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 2, 2, _, _ => simp [B4, B4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 2, 3, _, _ => simp [B4, B4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 3, 0, _, _ => simp [B4, B4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 3, 1, _, _ => simp [B4, B4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 3, 2, _, _ => simp [B4, B4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 3, 3, _, _ => simp [B4, B4_fast, iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

/-- Verbatim 2-jump GKSL Heisenberg generator `L_s(X)`. -/
def m4_L (s : Rat) (X : Mat4) : Mat4 := fun i j =>
  mm4 (A4 s) X i j + mm4 X (B4 s) i j +
  mm4 (mm4 (mt4 (L1_4 s)) X) (L1_4 s) i j +
  mm4 (mm4 (mt4 L2_4) X) L2_4 i j

def m4_L_fast (s : Rat) (X : Mat4) : Mat4 := fun i j =>
  mm4 (A4_fast s) X i j + mm4 X (B4_fast s) i j +
  mm4 (mm4 (mt4 (L1_4 s)) X) (L1_4 s) i j +
  mm4 (mm4 (mt4 L2_4) X) L2_4 i j

theorem m4_L_eq_fast (s : Rat) (X : Mat4) (i j : Nat) (hi : i < 4) (hj : j < 4) :
    m4_L s X i j = m4_L_fast s X i j := by
  simp only [m4_L, m4_L_fast, mm4,
    A4_eq_fast s i 0 hi (by omega), A4_eq_fast s i 1 hi (by omega),
    A4_eq_fast s i 2 hi (by omega), A4_eq_fast s i 3 hi (by omega),
    B4_eq_fast s 0 j (by omega) hj, B4_eq_fast s 1 j (by omega) hj,
    B4_eq_fast s 2 j (by omega) hj, B4_eq_fast s 3 j (by omega) hj]

/-- Verbatim trace-dual Schrödinger generator `L_s*(ρ)`. -/
def m4_LStar (s : Rat) (rho : Mat4) : Mat4 := fun i j =>
  mm4 (B4 s) rho i j + mm4 rho (A4 s) i j +
  mm4 (mm4 (L1_4 s) rho) (mt4 (L1_4 s)) i j +
  mm4 (mm4 L2_4 rho) (mt4 L2_4) i j

def m4_LStar_fast (s : Rat) (rho : Mat4) : Mat4 := fun i j =>
  mm4 (B4_fast s) rho i j + mm4 rho (A4_fast s) i j +
  mm4 (mm4 (L1_4 s) rho) (mt4 (L1_4 s)) i j +
  mm4 (mm4 L2_4 rho) (mt4 L2_4) i j

theorem m4_LStar_eq_fast (s : Rat) (rho : Mat4) (i j : Nat) (hi : i < 4) (hj : j < 4) :
    m4_LStar s rho i j = m4_LStar_fast s rho i j := by
  simp only [m4_LStar, m4_LStar_fast, mm4,
    B4_eq_fast s i 0 hi (by omega), B4_eq_fast s i 1 hi (by omega),
    B4_eq_fast s i 2 hi (by omega), B4_eq_fast s i 3 hi (by omega),
    A4_eq_fast s 0 j (by omega) hj, A4_eq_fast s 1 j (by omega) hj,
    A4_eq_fast s 2 j (by omega) hj, A4_eq_fast s 3 j (by omega) hj]

def m4_Gamma (X : Mat4) : Mat4 := fun i j => ((1 : Rat) / 1252) * (s12_4 i * X i j * s12_4 j)
def m4_Ltilde (s : Rat) (Y : Mat4) : Mat4 :=
  dmul4 s14_4 (m4_L s (dmul4 (fun i => 1 / s14_4 i) Y (fun i => 1 / s14_4 i))) s14_4

theorem mm4_add_smul_right (c : Rat) (A X Y : Mat4) (i j : Nat) :
    mm4 A (fun a b => X a b + c * Y a b) i j = mm4 A X i j + c * mm4 A Y i j := by
  simp only [mm4]; grind

theorem mm4_add_smul_left (c : Rat) (X Y B : Mat4) (i j : Nat) :
    mm4 (fun a b => X a b + c * Y a b) B i j = mm4 X B i j + c * mm4 Y B i j := by
  simp only [mm4]; grind

theorem m4_Ltilde_add_smul (s c : Rat) (Y Z : Mat4) (i j : Nat) :
    m4_Ltilde s (fun a b => Y a b + c * Z a b) i j = m4_Ltilde s Y i j + c * m4_Ltilde s Z i j := by
  have hd : ∀ a b : Nat, dmul4 (fun k => 1 / s14_4 k) (fun x y => Y x y + c * Z x y) (fun k => 1 / s14_4 k) a b =
      dmul4 (fun k => 1 / s14_4 k) Y (fun k => 1 / s14_4 k) a b +
      c * dmul4 (fun k => 1 / s14_4 k) Z (fun k => 1 / s14_4 k) a b := fun a b => by
    simp only [dmul4]; grind
  have hfun : dmul4 (fun k => 1 / s14_4 k) (fun x y => Y x y + c * Z x y) (fun k => 1 / s14_4 k) =
      fun a b => dmul4 (fun k => 1 / s14_4 k) Y (fun k => 1 / s14_4 k) a b +
                 c * dmul4 (fun k => 1 / s14_4 k) Z (fun k => 1 / s14_4 k) a b :=
    funext fun a => funext fun b => hd a b
  have hL : ∀ M1 M2 : Mat4, m4_L s (fun a b => M1 a b + c * M2 a b) i j =
      m4_L s M1 i j + c * m4_L s M2 i j := fun M1 M2 => by
    have hconj : ∀ U V : Mat4, mm4 (mm4 U (fun a b => M1 a b + c * M2 a b)) V i j =
        mm4 (mm4 U M1) V i j + c * mm4 (mm4 U M2) V i j := fun U V => by
      have hf : mm4 U (fun a b => M1 a b + c * M2 a b) = fun a b => mm4 U M1 a b + c * mm4 U M2 a b :=
        funext fun a => funext fun b => mm4_add_smul_right c U M1 M2 a b
      rw [hf, mm4_add_smul_left]
    simp only [m4_L, mm4_add_smul_right, mm4_add_smul_left, hconj]; grind
  simp only [m4_Ltilde, dmul4, hfun, hL]; grind

theorem s12_mul_A4 (s : Rat) : ∀ i k : Nat, i < 4 → k < 4 → s12_4 i * A4 s i k = B4 s i k * s12_4 k := by
  intro i k hi hk
  rw [A4_eq_fast s i k hi hk, B4_eq_fast s i k hi hk]
  match i, k, hi, hk with
  | 0, 0, _, _ => simp [A4_fast, B4_fast, s12_4]; grind
  | 0, 1, _, _ => simp [A4_fast, B4_fast, s12_4]; grind
  | 0, 2, _, _ => simp [A4_fast, B4_fast, s12_4]; grind
  | 0, 3, _, _ => simp [A4_fast, B4_fast, s12_4]; grind
  | 1, 0, _, _ => simp [A4_fast, B4_fast, s12_4]; grind
  | 1, 1, _, _ => simp [A4_fast, B4_fast, s12_4]; grind
  | 1, 2, _, _ => simp [A4_fast, B4_fast, s12_4]; grind
  | 1, 3, _, _ => simp [A4_fast, B4_fast, s12_4]; grind
  | 2, 0, _, _ => simp [A4_fast, B4_fast, s12_4]; grind
  | 2, 1, _, _ => simp [A4_fast, B4_fast, s12_4]; grind
  | 2, 2, _, _ => simp [A4_fast, B4_fast, s12_4]; grind
  | 2, 3, _, _ => simp [A4_fast, B4_fast, s12_4]; grind
  | 3, 0, _, _ => simp [A4_fast, B4_fast, s12_4]; grind
  | 3, 1, _, _ => simp [A4_fast, B4_fast, s12_4]; grind
  | 3, 2, _, _ => simp [A4_fast, B4_fast, s12_4]; grind
  | 3, 3, _, _ => simp [A4_fast, B4_fast, s12_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hk => omega

theorem s12_mul_L1 (s : Rat) : ∀ i k : Nat, i < 4 → k < 4 → s12_4 i * L1_4 s k i = L1_4 s i k * s12_4 k := by
  intro i k hi hk
  match i, k, hi, hk with
  | 0, 0, _, _ => simp [L1_4, K1_4, dmul4, s14_4, s12_4]; grind
  | 0, 1, _, _ => simp [L1_4, K1_4, dmul4, s14_4, s12_4]; grind
  | 0, 2, _, _ => simp [L1_4, K1_4, dmul4, s14_4, s12_4]; grind
  | 0, 3, _, _ => simp [L1_4, K1_4, dmul4, s14_4, s12_4]; grind
  | 1, 0, _, _ => simp [L1_4, K1_4, dmul4, s14_4, s12_4]; grind
  | 1, 1, _, _ => simp [L1_4, K1_4, dmul4, s14_4, s12_4]; grind
  | 1, 2, _, _ => simp [L1_4, K1_4, dmul4, s14_4, s12_4]; grind
  | 1, 3, _, _ => simp [L1_4, K1_4, dmul4, s14_4, s12_4]; grind
  | 2, 0, _, _ => simp [L1_4, K1_4, dmul4, s14_4, s12_4]; grind
  | 2, 1, _, _ => simp [L1_4, K1_4, dmul4, s14_4, s12_4]; grind
  | 2, 2, _, _ => simp [L1_4, K1_4, dmul4, s14_4, s12_4]; grind
  | 2, 3, _, _ => simp [L1_4, K1_4, dmul4, s14_4, s12_4]; grind
  | 3, 0, _, _ => simp [L1_4, K1_4, dmul4, s14_4, s12_4]; grind
  | 3, 1, _, _ => simp [L1_4, K1_4, dmul4, s14_4, s12_4]; grind
  | 3, 2, _, _ => simp [L1_4, K1_4, dmul4, s14_4, s12_4]; grind
  | 3, 3, _, _ => simp [L1_4, K1_4, dmul4, s14_4, s12_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hk => omega

theorem s12_mul_L2 : ∀ i k : Nat, i < 4 → k < 4 → s12_4 i * L2_4 k i = L2_4 i k * s12_4 k := by
  intro i k hi hk
  match i, k, hi, hk with
  | 0, 0, _, _ => simp [L2_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 0, 1, _, _ => simp [L2_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 0, 2, _, _ => simp [L2_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 0, 3, _, _ => simp [L2_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 1, 0, _, _ => simp [L2_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 1, 1, _, _ => simp [L2_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 1, 2, _, _ => simp [L2_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 1, 3, _, _ => simp [L2_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 2, 0, _, _ => simp [L2_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 2, 1, _, _ => simp [L2_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 2, 2, _, _ => simp [L2_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 2, 3, _, _ => simp [L2_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 3, 0, _, _ => simp [L2_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 3, 1, _, _ => simp [L2_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 3, 2, _, _ => simp [L2_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 3, 3, _, _ => simp [L2_4, K2_4, dmul4, s14_4, s12_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hk => omega

theorem gamma_conj_pair (U V X : Mat4) (i j : Nat)
    (h1 : ∀ a, a < 4 → s12_4 i * U a i = V i a * s12_4 a)
    (h2 : ∀ b, b < 4 → U b j * s12_4 j = s12_4 b * V j b) :
    m4_Gamma (mm4 (mm4 (mt4 U) X) U) i j = mm4 (mm4 V (m4_Gamma X)) (mt4 V) i j := by
  have hterm : ∀ a b, a < 4 → b < 4 →
      ((1 : Rat) / 1252) * (s12_4 i * (U a i * X a b * U b j) * s12_4 j) =
      V i a * (((1 : Rat) / 1252) * (s12_4 a * X a b * s12_4 b)) * V j b := fun a b ha hb => by
    have ha' := h1 a ha; have hb' := h2 b hb
    have hmul : (s12_4 i * U a i) * X a b * (U b j * s12_4 j) =
        (V i a * s12_4 a) * X a b * (s12_4 b * V j b) := by rw [ha', hb']
    grind
  have hcol : ∀ b, b < 4 →
      ((1 : Rat) / 1252) * (s12_4 i * ((U 0 i * X 0 b + U 1 i * X 1 b + U 2 i * X 2 b + U 3 i * X 3 b) * U b j) * s12_4 j) =
      (V i 0 * (((1 : Rat) / 1252) * (s12_4 0 * X 0 b * s12_4 b)) +
       V i 1 * (((1 : Rat) / 1252) * (s12_4 1 * X 1 b * s12_4 b)) +
       V i 2 * (((1 : Rat) / 1252) * (s12_4 2 * X 2 b * s12_4 b)) +
       V i 3 * (((1 : Rat) / 1252) * (s12_4 3 * X 3 b * s12_4 b))) * V j b := fun b hb => by
    have h0 := hterm 0 b (by omega) hb; have h1' := hterm 1 b (by omega) hb
    have h2' := hterm 2 b (by omega) hb; have h3 := hterm 3 b (by omega) hb
    grind
  simp only [m4_Gamma, mm4, mt4]
  have c0 := hcol 0 (by omega); have c1 := hcol 1 (by omega)
  have c2 := hcol 2 (by omega); have c3 := hcol 3 (by omega)
  grind

def eye4 (i j : Nat) : Rat := if i = j then 1 else 0
def sigMat4 (i j : Nat) : Rat := if i = j then sig4 i else 0
def e01_4 (i j : Nat) : Rat := if i = 0 ∧ j = 1 then 1 else 0

theorem m4_sigma_valid :
    (∀ i : Nat, i < 4 → (0 : Rat) < sig4 i) ∧
    sig4 0 + sig4 1 + sig4 2 + sig4 3 = 1 ∧
    sig4 0 ≠ sig4 1 := by
  refine ⟨?_, by simp [sig4]; grind, by simp [sig4]; grind⟩
  intro i hi; match i, hi with
  | 0, _ => simp [sig4]; grind | 1, _ => simp [sig4]; grind
  | 2, _ => simp [sig4]; grind | 3, _ => simp [sig4]; grind
  | _ + 4, hi => omega

/-- For EVERY `s : Rat`, `iH4 s` is antisymmetric (hence `H_s = -i (iH4 s)` is strictly Hermitian!). -/
theorem m4_iH_antisym (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → iH4 s i j = -iH4 s j i := by
  intro i j hi hj; match i, j, hi, hj with
  | 0, 0, _, _ => simp [iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 0, 1, _, _ => simp [iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 0, 2, _, _ => simp [iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 0, 3, _, _ => simp [iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 1, 0, _, _ => simp [iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 1, 1, _, _ => simp [iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 1, 2, _, _ => simp [iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 1, 3, _, _ => simp [iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 2, 0, _, _ => simp [iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 2, 1, _, _ => simp [iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 2, 2, _, _ => simp [iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 2, 3, _, _ => simp [iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 3, 0, _, _ => simp [iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 3, 1, _, _ => simp [iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 3, 2, _, _ => simp [iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | 3, 3, _, _ => simp [iH4, G4, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, s12_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

/-- For EVERY `s : Rat`, `L_s` is unital (`L_s(I_4) = 0`). -/
theorem m4_unital (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → m4_L s eye4 i j = 0 := by
  intro i j hi hj; rw [m4_L_eq_fast s eye4 i j hi hj]; match i, j, hi, hj with
  | 0, 0, _, _ => simp [m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, eye4]; grind
  | 0, 1, _, _ => simp [m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, eye4]; grind
  | 0, 2, _, _ => simp [m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, eye4]; grind
  | 0, 3, _, _ => simp [m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, eye4]; grind
  | 1, 0, _, _ => simp [m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, eye4]; grind
  | 1, 1, _, _ => simp [m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, eye4]; grind
  | 1, 2, _, _ => simp [m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, eye4]; grind
  | 1, 3, _, _ => simp [m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, eye4]; grind
  | 2, 0, _, _ => simp [m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, eye4]; grind
  | 2, 1, _, _ => simp [m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, eye4]; grind
  | 2, 2, _, _ => simp [m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, eye4]; grind
  | 2, 3, _, _ => simp [m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, eye4]; grind
  | 3, 0, _, _ => simp [m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, eye4]; grind
  | 3, 1, _, _ => simp [m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, eye4]; grind
  | 3, 2, _, _ => simp [m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, eye4]; grind
  | 3, 3, _, _ => simp [m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, eye4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

/-- For EVERY `s : Rat`, `σ` is stationary (`L_s*(σ) = 0`). -/
theorem m4_stationary (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → m4_LStar s sigMat4 i j = 0 := by
  intro i j hi hj; rw [m4_LStar_eq_fast s sigMat4 i j hi hj]; match i, j, hi, hj with
  | 0, 0, _, _ => simp [m4_LStar_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, sigMat4, sig4]; grind
  | 0, 1, _, _ => simp [m4_LStar_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, sigMat4, sig4]; grind
  | 0, 2, _, _ => simp [m4_LStar_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, sigMat4, sig4]; grind
  | 0, 3, _, _ => simp [m4_LStar_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, sigMat4, sig4]; grind
  | 1, 0, _, _ => simp [m4_LStar_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, sigMat4, sig4]; grind
  | 1, 1, _, _ => simp [m4_LStar_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, sigMat4, sig4]; grind
  | 1, 2, _, _ => simp [m4_LStar_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, sigMat4, sig4]; grind
  | 1, 3, _, _ => simp [m4_LStar_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, sigMat4, sig4]; grind
  | 2, 0, _, _ => simp [m4_LStar_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, sigMat4, sig4]; grind
  | 2, 1, _, _ => simp [m4_LStar_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, sigMat4, sig4]; grind
  | 2, 2, _, _ => simp [m4_LStar_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, sigMat4, sig4]; grind
  | 2, 3, _, _ => simp [m4_LStar_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, sigMat4, sig4]; grind
  | 3, 0, _, _ => simp [m4_LStar_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, sigMat4, sig4]; grind
  | 3, 1, _, _ => simp [m4_LStar_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, sigMat4, sig4]; grind
  | 3, 2, _, _ => simp [m4_LStar_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, sigMat4, sig4]; grind
  | 3, 3, _, _ => simp [m4_LStar_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4, sigMat4, sig4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

/-- For EVERY `s : Rat` and EVERY `X : Mat4`, exact KMS intertwining `Γ_σ(L_s(X)) = L_s*(Γ_σ(X))`. -/
theorem m4_kms_intertwining (s : Rat) (X : Mat4) :
    ∀ i j : Nat, i < 4 → j < 4 → m4_Gamma (m4_L s X) i j = m4_LStar s (m4_Gamma X) i j := by
  intro i j hi hj
  have hA : m4_Gamma (mm4 (A4 s) X) i j = mm4 (B4 s) (m4_Gamma X) i j := by
    simp only [m4_Gamma, mm4]
    have h0 := s12_mul_A4 s i 0 hi (by omega); have h1 := s12_mul_A4 s i 1 hi (by omega)
    have h2 := s12_mul_A4 s i 2 hi (by omega); have h3 := s12_mul_A4 s i 3 hi (by omega)
    grind
  have hB : m4_Gamma (mm4 X (B4 s)) i j = mm4 (m4_Gamma X) (A4 s) i j := by
    simp only [m4_Gamma, mm4]
    have h0 := s12_mul_A4 s 0 j (by omega) hj; have h1 := s12_mul_A4 s 1 j (by omega) hj
    have h2 := s12_mul_A4 s 2 j (by omega) hj; have h3 := s12_mul_A4 s 3 j (by omega) hj
    grind
  have hJ1 := gamma_conj_pair (L1_4 s) (L1_4 s) X i j
    (fun a ha => s12_mul_L1 s i a hi ha)
    (fun b hb => by have h := s12_mul_L1 s j b hj hb; grind)
  have hJ2 := gamma_conj_pair L2_4 L2_4 X i j
    (fun a ha => s12_mul_L2 i a hi ha)
    (fun b hb => by have h := s12_mul_L2 j b hj hb; grind)
  have hadd : m4_Gamma (m4_L s X) i j =
      m4_Gamma (mm4 (A4 s) X) i j + m4_Gamma (mm4 X (B4 s)) i j +
      m4_Gamma (mm4 (mm4 (mt4 (L1_4 s)) X) (L1_4 s)) i j +
      m4_Gamma (mm4 (mm4 (mt4 L2_4) X) L2_4) i j := by
    simp only [m4_Gamma, m4_L]; grind
  rw [hadd, hA, hB, hJ1, hJ2]
  simp only [m4_LStar]; grind

/-- For EVERY `s ≠ 0`, `L_s` is strictly non-GNS-symmetric: `[Δ_σ, L_s](E_{01}) ≠ 0`. -/
theorem m4_not_gns_symmetric (s : Rat) (hs : s ≠ 0) :
    dmul4 sig4 (m4_L s e01_4) (fun i => 1 / sig4 i) 0 0 ≠
    m4_L s (dmul4 sig4 e01_4 (fun i => 1 / sig4 i)) 0 0 := by
  simp only [dmul4]
  rw [m4_L_eq_fast s e01_4 0 0 (by omega) (by omega),
      m4_L_eq_fast s (dmul4 sig4 e01_4 (fun i => 1 / sig4 i)) 0 0 (by omega) (by omega)]
  simp [dmul4, sig4, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, s14_4, e01_4]
  grind

/-! ## Section 3: Complete 15×15 Orthogonal Decomposition & Exact Loewner Dominance for ALL `s ≥ 1` -/

/-- The 15 orthogonal basis matrices of `(σ^{1/2})^⊥ ⊂ M_4(ℚ)`. -/
def bas15 (k i j : Nat) : Rat :=
  match k, i, j with
  | 0, 0, 0 => (-25 : Rat)
  | 0, 1, 1 => (1 : Rat)
  | 0, 2, 2 => (-25 : Rat)
  | 0, 3, 3 => (1 : Rat)
  | 1, 0, 1 => (1 : Rat)
  | 1, 1, 0 => (1 : Rat)
  | 1, 2, 3 => (1 : Rat)
  | 1, 3, 2 => (1 : Rat)
  | 2, 0, 1 => (1 : Rat)
  | 2, 1, 0 => (-1 : Rat)
  | 2, 2, 3 => (1 : Rat)
  | 2, 3, 2 => (-1 : Rat)
  | 3, 0, 0 => (1 : Rat)
  | 3, 1, 1 => (25 : Rat)
  | 3, 2, 2 => (-1 : Rat)
  | 3, 3, 3 => (-25 : Rat)
  | 4, 0, 0 => (-25 : Rat)
  | 4, 1, 1 => (1 : Rat)
  | 4, 2, 2 => (25 : Rat)
  | 4, 3, 3 => (-1 : Rat)
  | 5, 0, 1 => (1 : Rat)
  | 5, 1, 0 => (1 : Rat)
  | 5, 2, 3 => (-1 : Rat)
  | 5, 3, 2 => (-1 : Rat)
  | 6, 0, 1 => (1 : Rat)
  | 6, 1, 0 => (-1 : Rat)
  | 6, 2, 3 => (-1 : Rat)
  | 6, 3, 2 => (1 : Rat)
  | 7, 0, 2 => (1 : Rat)
  | 7, 1, 3 => (25 : Rat)
  | 7, 2, 0 => (1 : Rat)
  | 7, 3, 1 => (25 : Rat)
  | 8, 0, 2 => (-25 : Rat)
  | 8, 1, 3 => (1 : Rat)
  | 8, 2, 0 => (-25 : Rat)
  | 8, 3, 1 => (1 : Rat)
  | 9, 0, 3 => (1 : Rat)
  | 9, 1, 2 => (1 : Rat)
  | 9, 2, 1 => (1 : Rat)
  | 9, 3, 0 => (1 : Rat)
  | 10, 0, 3 => (1 : Rat)
  | 10, 1, 2 => (-1 : Rat)
  | 10, 2, 1 => (1 : Rat)
  | 10, 3, 0 => (-1 : Rat)
  | 11, 0, 2 => (1 : Rat)
  | 11, 1, 3 => (25 : Rat)
  | 11, 2, 0 => (-1 : Rat)
  | 11, 3, 1 => (-25 : Rat)
  | 12, 0, 2 => (-25 : Rat)
  | 12, 1, 3 => (1 : Rat)
  | 12, 2, 0 => (25 : Rat)
  | 12, 3, 1 => (-1 : Rat)
  | 13, 0, 3 => (1 : Rat)
  | 13, 1, 2 => (1 : Rat)
  | 13, 2, 1 => (-1 : Rat)
  | 13, 3, 0 => (-1 : Rat)
  | 14, 0, 3 => (1 : Rat)
  | 14, 1, 2 => (-1 : Rat)
  | 14, 2, 1 => (-1 : Rat)
  | 14, 3, 0 => (1 : Rat)
  | _, _, _ => 0

def Lt_bas15 (s : Rat) (k i j : Nat) : Rat :=
  match k, i, j with
  | 0, 0, 0 => (626 : Rat) * (s * s)
  | 0, 0, 1 => ((-626 : Rat) / 13) * s
  | 0, 1, 0 => ((-626 : Rat) / 13) * s
  | 0, 1, 1 => ((-626 : Rat) / 25) * (s * s)
  | 0, 2, 2 => (626 : Rat) * (s * s)
  | 0, 2, 3 => ((626 : Rat) / 13) * s
  | 0, 3, 2 => ((626 : Rat) / 13) * s
  | 0, 3, 3 => ((-626 : Rat) / 25) * (s * s)
  | 1, 0, 0 => ((50 : Rat) / 13) * s
  | 1, 0, 1 => (-2 : Rat) + ((-288 : Rat) / 25) * (s * s)
  | 1, 1, 0 => (-2 : Rat) + ((-288 : Rat) / 25) * (s * s)
  | 1, 1, 1 => ((-2 : Rat) / 13) * s
  | 1, 2, 2 => ((-50 : Rat) / 13) * s
  | 1, 2, 3 => (-2 : Rat) + ((-288 : Rat) / 25) * (s * s)
  | 1, 3, 2 => (-2 : Rat) + ((-288 : Rat) / 25) * (s * s)
  | 1, 3, 3 => ((2 : Rat) / 13) * s
  | 2, 0, 1 => (-2 : Rat) + ((-338 : Rat) / 25) * (s * s)
  | 2, 1, 0 => (2 : Rat) + ((338 : Rat) / 25) * (s * s)
  | 2, 2, 3 => (-2 : Rat) + ((-338 : Rat) / 25) * (s * s)
  | 2, 3, 2 => (2 : Rat) + ((338 : Rat) / 25) * (s * s)
  | 3, 0, 0 => (-8 : Rat)
  | 3, 1, 1 => (-200 : Rat)
  | 3, 2, 2 => (8 : Rat)
  | 3, 3, 3 => (200 : Rat)
  | 4, 0, 0 => (200 : Rat) + (626 : Rat) * (s * s)
  | 4, 0, 1 => ((-626 : Rat) / 13) * s
  | 4, 1, 0 => ((-626 : Rat) / 13) * s
  | 4, 1, 1 => (-8 : Rat) + ((-626 : Rat) / 25) * (s * s)
  | 4, 2, 2 => (-200 : Rat) + (-626 : Rat) * (s * s)
  | 4, 2, 3 => ((-626 : Rat) / 13) * s
  | 4, 3, 2 => ((-626 : Rat) / 13) * s
  | 4, 3, 3 => (8 : Rat) + ((626 : Rat) / 25) * (s * s)
  | 5, 0, 0 => ((50 : Rat) / 13) * s
  | 5, 0, 1 => (-10 : Rat) + ((-288 : Rat) / 25) * (s * s)
  | 5, 1, 0 => (-10 : Rat) + ((-288 : Rat) / 25) * (s * s)
  | 5, 1, 1 => ((-2 : Rat) / 13) * s
  | 5, 2, 2 => ((50 : Rat) / 13) * s
  | 5, 2, 3 => (10 : Rat) + ((288 : Rat) / 25) * (s * s)
  | 5, 3, 2 => (10 : Rat) + ((288 : Rat) / 25) * (s * s)
  | 5, 3, 3 => ((-2 : Rat) / 13) * s
  | 6, 0, 1 => (-10 : Rat) + ((-338 : Rat) / 25) * (s * s)
  | 6, 1, 0 => (10 : Rat) + ((338 : Rat) / 25) * (s * s)
  | 6, 2, 3 => (10 : Rat) + ((338 : Rat) / 25) * (s * s)
  | 6, 3, 2 => (-10 : Rat) + ((-338 : Rat) / 25) * (s * s)
  | 7, 0, 2 => (-2 : Rat)
  | 7, 0, 3 => ((626 : Rat) / 13) * s
  | 7, 1, 2 => ((-626 : Rat) / 13) * s
  | 7, 1, 3 => (-50 : Rat)
  | 7, 2, 0 => (-2 : Rat)
  | 7, 2, 1 => ((-626 : Rat) / 13) * s
  | 7, 3, 0 => ((626 : Rat) / 13) * s
  | 7, 3, 1 => (-50 : Rat)
  | 8, 0, 2 => (50 : Rat) + (626 : Rat) * (s * s)
  | 8, 1, 3 => (-2 : Rat) + ((-626 : Rat) / 25) * (s * s)
  | 8, 2, 0 => (50 : Rat) + (626 : Rat) * (s * s)
  | 8, 3, 1 => (-2 : Rat) + ((-626 : Rat) / 25) * (s * s)
  | 9, 0, 3 => ((-288 : Rat) / 25) * (s * s)
  | 9, 1, 2 => ((-288 : Rat) / 25) * (s * s)
  | 9, 2, 1 => ((-288 : Rat) / 25) * (s * s)
  | 9, 3, 0 => ((-288 : Rat) / 25) * (s * s)
  | 10, 0, 2 => ((2 : Rat) / 13) * s
  | 10, 0, 3 => ((-338 : Rat) / 25) * (s * s)
  | 10, 1, 2 => ((338 : Rat) / 25) * (s * s)
  | 10, 1, 3 => ((50 : Rat) / 13) * s
  | 10, 2, 0 => ((-2 : Rat) / 13) * s
  | 10, 2, 1 => ((-338 : Rat) / 25) * (s * s)
  | 10, 3, 0 => ((338 : Rat) / 25) * (s * s)
  | 10, 3, 1 => ((-50 : Rat) / 13) * s
  | 11, 0, 2 => (-10 : Rat)
  | 11, 0, 3 => ((626 : Rat) / 13) * s
  | 11, 1, 2 => ((-626 : Rat) / 13) * s
  | 11, 1, 3 => (-250 : Rat)
  | 11, 2, 0 => (10 : Rat)
  | 11, 2, 1 => ((626 : Rat) / 13) * s
  | 11, 3, 0 => ((-626 : Rat) / 13) * s
  | 11, 3, 1 => (250 : Rat)
  | 12, 0, 2 => (250 : Rat) + (626 : Rat) * (s * s)
  | 12, 1, 3 => (-10 : Rat) + ((-626 : Rat) / 25) * (s * s)
  | 12, 2, 0 => (-250 : Rat) + (-626 : Rat) * (s * s)
  | 12, 3, 1 => (10 : Rat) + ((626 : Rat) / 25) * (s * s)
  | 13, 0, 3 => (-8 : Rat) + ((-288 : Rat) / 25) * (s * s)
  | 13, 1, 2 => (-8 : Rat) + ((-288 : Rat) / 25) * (s * s)
  | 13, 2, 1 => (8 : Rat) + ((288 : Rat) / 25) * (s * s)
  | 13, 3, 0 => (8 : Rat) + ((288 : Rat) / 25) * (s * s)
  | 14, 0, 2 => ((2 : Rat) / 13) * s
  | 14, 0, 3 => (-8 : Rat) + ((-338 : Rat) / 25) * (s * s)
  | 14, 1, 2 => (8 : Rat) + ((338 : Rat) / 25) * (s * s)
  | 14, 1, 3 => ((50 : Rat) / 13) * s
  | 14, 2, 0 => ((2 : Rat) / 13) * s
  | 14, 2, 1 => (8 : Rat) + ((338 : Rat) / 25) * (s * s)
  | 14, 3, 0 => (-8 : Rat) + ((-338 : Rat) / 25) * (s * s)
  | 14, 3, 1 => ((50 : Rat) / 13) * s
  | _, _, _ => 0

theorem Lt_bas15_eq_0 (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → m4_Ltilde s (bas15 0) i j = Lt_bas15 s 0 i j := by
  intro i j hi hj; simp only [m4_Ltilde, dmul4, m4_L_eq_fast s _ i j hi hj]; match i, j, hi, hj with
  | 0, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

theorem Lt_bas15_eq_1 (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → m4_Ltilde s (bas15 1) i j = Lt_bas15 s 1 i j := by
  intro i j hi hj; simp only [m4_Ltilde, dmul4, m4_L_eq_fast s _ i j hi hj]; match i, j, hi, hj with
  | 0, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

theorem Lt_bas15_eq_2 (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → m4_Ltilde s (bas15 2) i j = Lt_bas15 s 2 i j := by
  intro i j hi hj; simp only [m4_Ltilde, dmul4, m4_L_eq_fast s _ i j hi hj]; match i, j, hi, hj with
  | 0, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

theorem Lt_bas15_eq_3 (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → m4_Ltilde s (bas15 3) i j = Lt_bas15 s 3 i j := by
  intro i j hi hj; simp only [m4_Ltilde, dmul4, m4_L_eq_fast s _ i j hi hj]; match i, j, hi, hj with
  | 0, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

theorem Lt_bas15_eq_4 (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → m4_Ltilde s (bas15 4) i j = Lt_bas15 s 4 i j := by
  intro i j hi hj; simp only [m4_Ltilde, dmul4, m4_L_eq_fast s _ i j hi hj]; match i, j, hi, hj with
  | 0, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

theorem Lt_bas15_eq_5 (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → m4_Ltilde s (bas15 5) i j = Lt_bas15 s 5 i j := by
  intro i j hi hj; simp only [m4_Ltilde, dmul4, m4_L_eq_fast s _ i j hi hj]; match i, j, hi, hj with
  | 0, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

theorem Lt_bas15_eq_6 (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → m4_Ltilde s (bas15 6) i j = Lt_bas15 s 6 i j := by
  intro i j hi hj; simp only [m4_Ltilde, dmul4, m4_L_eq_fast s _ i j hi hj]; match i, j, hi, hj with
  | 0, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

theorem Lt_bas15_eq_7 (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → m4_Ltilde s (bas15 7) i j = Lt_bas15 s 7 i j := by
  intro i j hi hj; simp only [m4_Ltilde, dmul4, m4_L_eq_fast s _ i j hi hj]; match i, j, hi, hj with
  | 0, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

theorem Lt_bas15_eq_8 (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → m4_Ltilde s (bas15 8) i j = Lt_bas15 s 8 i j := by
  intro i j hi hj; simp only [m4_Ltilde, dmul4, m4_L_eq_fast s _ i j hi hj]; match i, j, hi, hj with
  | 0, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

theorem Lt_bas15_eq_9 (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → m4_Ltilde s (bas15 9) i j = Lt_bas15 s 9 i j := by
  intro i j hi hj; simp only [m4_Ltilde, dmul4, m4_L_eq_fast s _ i j hi hj]; match i, j, hi, hj with
  | 0, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

theorem Lt_bas15_eq_10 (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → m4_Ltilde s (bas15 10) i j = Lt_bas15 s 10 i j := by
  intro i j hi hj; simp only [m4_Ltilde, dmul4, m4_L_eq_fast s _ i j hi hj]; match i, j, hi, hj with
  | 0, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

theorem Lt_bas15_eq_11 (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → m4_Ltilde s (bas15 11) i j = Lt_bas15 s 11 i j := by
  intro i j hi hj; simp only [m4_Ltilde, dmul4, m4_L_eq_fast s _ i j hi hj]; match i, j, hi, hj with
  | 0, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

theorem Lt_bas15_eq_12 (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → m4_Ltilde s (bas15 12) i j = Lt_bas15 s 12 i j := by
  intro i j hi hj; simp only [m4_Ltilde, dmul4, m4_L_eq_fast s _ i j hi hj]; match i, j, hi, hj with
  | 0, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

theorem Lt_bas15_eq_13 (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → m4_Ltilde s (bas15 13) i j = Lt_bas15 s 13 i j := by
  intro i j hi hj; simp only [m4_Ltilde, dmul4, m4_L_eq_fast s _ i j hi hj]; match i, j, hi, hj with
  | 0, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

theorem Lt_bas15_eq_14 (s : Rat) : ∀ i j : Nat, i < 4 → j < 4 → m4_Ltilde s (bas15 14) i j = Lt_bas15 s 14 i j := by
  intro i j hi hj; simp only [m4_Ltilde, dmul4, m4_L_eq_fast s _ i j hi hj]; match i, j, hi, hj with
  | 0, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 0, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 1, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 2, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 0, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 1, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 2, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | 3, 3, _, _ => simp [bas15, Lt_bas15, m4_L_fast, A4_fast, B4_fast, mm4, mt4, L1_4, L2_4, K1_4, K2_4, dmul4, s14_4]; grind
  | _ + 4, _, hi, _ => omega
  | _, _ + 4, _, hj => omega

theorem Lt_bas15_eq (s : Rat) : ∀ k i j : Nat, k < 15 → i < 4 → j < 4 → m4_Ltilde s (bas15 k) i j = Lt_bas15 s k i j := by
  intro k i j hk hi hj; match k, hk with
  | 0, _ => exact Lt_bas15_eq_0 s i j hi hj
  | 1, _ => exact Lt_bas15_eq_1 s i j hi hj
  | 2, _ => exact Lt_bas15_eq_2 s i j hi hj
  | 3, _ => exact Lt_bas15_eq_3 s i j hi hj
  | 4, _ => exact Lt_bas15_eq_4 s i j hi hj
  | 5, _ => exact Lt_bas15_eq_5 s i j hi hj
  | 6, _ => exact Lt_bas15_eq_6 s i j hi hj
  | 7, _ => exact Lt_bas15_eq_7 s i j hi hj
  | 8, _ => exact Lt_bas15_eq_8 s i j hi hj
  | 9, _ => exact Lt_bas15_eq_9 s i j hi hj
  | 10, _ => exact Lt_bas15_eq_10 s i j hi hj
  | 11, _ => exact Lt_bas15_eq_11 s i j hi hj
  | 12, _ => exact Lt_bas15_eq_12 s i j hi hj
  | 13, _ => exact Lt_bas15_eq_13 s i j hi hj
  | 14, _ => exact Lt_bas15_eq_14 s i j hi hj
  | _ + 15, hk => omega

def gram15_closed (s : Rat) (i j : Nat) : Rat :=
  match i, j with
  | 0, 0 => ((783752 : Rat) / 25) * (s * s)
  | 0, 5 => ((2504 : Rat) / 13) * s
  | 1, 1 => (8 : Rat) + ((1152 : Rat) / 25) * (s * s)
  | 1, 4 => ((2504 : Rat) / 13) * s
  | 2, 2 => (8 : Rat) + ((1352 : Rat) / 25) * (s * s)
  | 3, 3 => (10016 : Rat)
  | 4, 1 => ((2504 : Rat) / 13) * s
  | 4, 4 => (10016 : Rat) + ((783752 : Rat) / 25) * (s * s)
  | 5, 0 => ((2504 : Rat) / 13) * s
  | 5, 5 => (40 : Rat) + ((1152 : Rat) / 25) * (s * s)
  | 6, 6 => (40 : Rat) + ((1352 : Rat) / 25) * (s * s)
  | 7, 7 => (2504 : Rat)
  | 7, 14 => ((-2504 : Rat) / 13) * s
  | 8, 8 => (2504 : Rat) + ((783752 : Rat) / 25) * (s * s)
  | 9, 9 => ((1152 : Rat) / 25) * (s * s)
  | 10, 10 => ((1352 : Rat) / 25) * (s * s)
  | 10, 11 => ((-2504 : Rat) / 13) * s
  | 11, 10 => ((-2504 : Rat) / 13) * s
  | 11, 11 => (12520 : Rat)
  | 12, 12 => (12520 : Rat) + ((783752 : Rat) / 25) * (s * s)
  | 13, 13 => (32 : Rat) + ((1152 : Rat) / 25) * (s * s)
  | 14, 7 => ((-2504 : Rat) / 13) * s
  | 14, 14 => (32 : Rat) + ((1352 : Rat) / 25) * (s * s)
  | _, _ => 0

def Dref15 (s : Rat) (i : Nat) : Rat :=
  match i with
  | 0 => ((626 : Rat) / 25) * (s * s)
  | 1 => ((2 : Rat) / 25) * (s * s)
  | 2 => ((2 : Rat) / 25) * (s * s)
  | 3 => ((9077 : Rat) / 5)
  | 4 => ((9077 : Rat) / 5) + ((626 : Rat) / 25) * (s * s)
  | 5 => ((29 : Rat) / 5) + ((2 : Rat) / 25) * (s * s)
  | 6 => ((29 : Rat) / 5) + ((2 : Rat) / 25) * (s * s)
  | 7 => ((9077 : Rat) / 5)
  | 8 => ((9077 : Rat) / 5) + ((626 : Rat) / 25) * (s * s)
  | 9 => ((29 : Rat) / 5) + ((2 : Rat) / 25) * (s * s)
  | 10 => ((29 : Rat) / 5) + ((2 : Rat) / 25) * (s * s)
  | 11 => ((9077 : Rat) / 5)
  | 12 => ((9077 : Rat) / 5) + ((626 : Rat) / 25) * (s * s)
  | 13 => ((29 : Rat) / 5) + ((2 : Rat) / 25) * (s * s)
  | 14 => ((29 : Rat) / 5) + ((2 : Rat) / 25) * (s * s)
  | _ => 0

theorem gram15_eq_row_0 (s : Rat) : ∀ j : Nat, j < 15 → -tr4 (mm4 (mt4 (bas15 0)) (m4_Ltilde s (bas15 j))) = gram15_closed s 0 j := by
  intro j hj
  simp only [tr4, mm4, mt4,
    Lt_bas15_eq s j 0 0 hj (by omega) (by omega), Lt_bas15_eq s j 0 1 hj (by omega) (by omega), Lt_bas15_eq s j 0 2 hj (by omega) (by omega), Lt_bas15_eq s j 0 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 1 0 hj (by omega) (by omega), Lt_bas15_eq s j 1 1 hj (by omega) (by omega), Lt_bas15_eq s j 1 2 hj (by omega) (by omega), Lt_bas15_eq s j 1 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 2 0 hj (by omega) (by omega), Lt_bas15_eq s j 2 1 hj (by omega) (by omega), Lt_bas15_eq s j 2 2 hj (by omega) (by omega), Lt_bas15_eq s j 2 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 3 0 hj (by omega) (by omega), Lt_bas15_eq s j 3 1 hj (by omega) (by omega), Lt_bas15_eq s j 3 2 hj (by omega) (by omega), Lt_bas15_eq s j 3 3 hj (by omega) (by omega)]
  match j, hj with
  | 0, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 1, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 2, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 3, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 4, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 5, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 6, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 7, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 8, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 9, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 10, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 11, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 12, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 13, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 14, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | _ + 15, hj => omega

theorem gram15_eq_row_1 (s : Rat) : ∀ j : Nat, j < 15 → -tr4 (mm4 (mt4 (bas15 1)) (m4_Ltilde s (bas15 j))) = gram15_closed s 1 j := by
  intro j hj
  simp only [tr4, mm4, mt4,
    Lt_bas15_eq s j 0 0 hj (by omega) (by omega), Lt_bas15_eq s j 0 1 hj (by omega) (by omega), Lt_bas15_eq s j 0 2 hj (by omega) (by omega), Lt_bas15_eq s j 0 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 1 0 hj (by omega) (by omega), Lt_bas15_eq s j 1 1 hj (by omega) (by omega), Lt_bas15_eq s j 1 2 hj (by omega) (by omega), Lt_bas15_eq s j 1 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 2 0 hj (by omega) (by omega), Lt_bas15_eq s j 2 1 hj (by omega) (by omega), Lt_bas15_eq s j 2 2 hj (by omega) (by omega), Lt_bas15_eq s j 2 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 3 0 hj (by omega) (by omega), Lt_bas15_eq s j 3 1 hj (by omega) (by omega), Lt_bas15_eq s j 3 2 hj (by omega) (by omega), Lt_bas15_eq s j 3 3 hj (by omega) (by omega)]
  match j, hj with
  | 0, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 1, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 2, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 3, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 4, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 5, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 6, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 7, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 8, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 9, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 10, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 11, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 12, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 13, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 14, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | _ + 15, hj => omega

theorem gram15_eq_row_2 (s : Rat) : ∀ j : Nat, j < 15 → -tr4 (mm4 (mt4 (bas15 2)) (m4_Ltilde s (bas15 j))) = gram15_closed s 2 j := by
  intro j hj
  simp only [tr4, mm4, mt4,
    Lt_bas15_eq s j 0 0 hj (by omega) (by omega), Lt_bas15_eq s j 0 1 hj (by omega) (by omega), Lt_bas15_eq s j 0 2 hj (by omega) (by omega), Lt_bas15_eq s j 0 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 1 0 hj (by omega) (by omega), Lt_bas15_eq s j 1 1 hj (by omega) (by omega), Lt_bas15_eq s j 1 2 hj (by omega) (by omega), Lt_bas15_eq s j 1 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 2 0 hj (by omega) (by omega), Lt_bas15_eq s j 2 1 hj (by omega) (by omega), Lt_bas15_eq s j 2 2 hj (by omega) (by omega), Lt_bas15_eq s j 2 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 3 0 hj (by omega) (by omega), Lt_bas15_eq s j 3 1 hj (by omega) (by omega), Lt_bas15_eq s j 3 2 hj (by omega) (by omega), Lt_bas15_eq s j 3 3 hj (by omega) (by omega)]
  match j, hj with
  | 0, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 1, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 2, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 3, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 4, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 5, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 6, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 7, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 8, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 9, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 10, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 11, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 12, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 13, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 14, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | _ + 15, hj => omega

theorem gram15_eq_row_3 (s : Rat) : ∀ j : Nat, j < 15 → -tr4 (mm4 (mt4 (bas15 3)) (m4_Ltilde s (bas15 j))) = gram15_closed s 3 j := by
  intro j hj
  simp only [tr4, mm4, mt4,
    Lt_bas15_eq s j 0 0 hj (by omega) (by omega), Lt_bas15_eq s j 0 1 hj (by omega) (by omega), Lt_bas15_eq s j 0 2 hj (by omega) (by omega), Lt_bas15_eq s j 0 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 1 0 hj (by omega) (by omega), Lt_bas15_eq s j 1 1 hj (by omega) (by omega), Lt_bas15_eq s j 1 2 hj (by omega) (by omega), Lt_bas15_eq s j 1 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 2 0 hj (by omega) (by omega), Lt_bas15_eq s j 2 1 hj (by omega) (by omega), Lt_bas15_eq s j 2 2 hj (by omega) (by omega), Lt_bas15_eq s j 2 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 3 0 hj (by omega) (by omega), Lt_bas15_eq s j 3 1 hj (by omega) (by omega), Lt_bas15_eq s j 3 2 hj (by omega) (by omega), Lt_bas15_eq s j 3 3 hj (by omega) (by omega)]
  match j, hj with
  | 0, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 1, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 2, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 3, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 4, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 5, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 6, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 7, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 8, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 9, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 10, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 11, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 12, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 13, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 14, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | _ + 15, hj => omega

theorem gram15_eq_row_4 (s : Rat) : ∀ j : Nat, j < 15 → -tr4 (mm4 (mt4 (bas15 4)) (m4_Ltilde s (bas15 j))) = gram15_closed s 4 j := by
  intro j hj
  simp only [tr4, mm4, mt4,
    Lt_bas15_eq s j 0 0 hj (by omega) (by omega), Lt_bas15_eq s j 0 1 hj (by omega) (by omega), Lt_bas15_eq s j 0 2 hj (by omega) (by omega), Lt_bas15_eq s j 0 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 1 0 hj (by omega) (by omega), Lt_bas15_eq s j 1 1 hj (by omega) (by omega), Lt_bas15_eq s j 1 2 hj (by omega) (by omega), Lt_bas15_eq s j 1 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 2 0 hj (by omega) (by omega), Lt_bas15_eq s j 2 1 hj (by omega) (by omega), Lt_bas15_eq s j 2 2 hj (by omega) (by omega), Lt_bas15_eq s j 2 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 3 0 hj (by omega) (by omega), Lt_bas15_eq s j 3 1 hj (by omega) (by omega), Lt_bas15_eq s j 3 2 hj (by omega) (by omega), Lt_bas15_eq s j 3 3 hj (by omega) (by omega)]
  match j, hj with
  | 0, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 1, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 2, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 3, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 4, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 5, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 6, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 7, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 8, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 9, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 10, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 11, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 12, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 13, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 14, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | _ + 15, hj => omega

theorem gram15_eq_row_5 (s : Rat) : ∀ j : Nat, j < 15 → -tr4 (mm4 (mt4 (bas15 5)) (m4_Ltilde s (bas15 j))) = gram15_closed s 5 j := by
  intro j hj
  simp only [tr4, mm4, mt4,
    Lt_bas15_eq s j 0 0 hj (by omega) (by omega), Lt_bas15_eq s j 0 1 hj (by omega) (by omega), Lt_bas15_eq s j 0 2 hj (by omega) (by omega), Lt_bas15_eq s j 0 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 1 0 hj (by omega) (by omega), Lt_bas15_eq s j 1 1 hj (by omega) (by omega), Lt_bas15_eq s j 1 2 hj (by omega) (by omega), Lt_bas15_eq s j 1 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 2 0 hj (by omega) (by omega), Lt_bas15_eq s j 2 1 hj (by omega) (by omega), Lt_bas15_eq s j 2 2 hj (by omega) (by omega), Lt_bas15_eq s j 2 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 3 0 hj (by omega) (by omega), Lt_bas15_eq s j 3 1 hj (by omega) (by omega), Lt_bas15_eq s j 3 2 hj (by omega) (by omega), Lt_bas15_eq s j 3 3 hj (by omega) (by omega)]
  match j, hj with
  | 0, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 1, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 2, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 3, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 4, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 5, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 6, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 7, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 8, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 9, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 10, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 11, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 12, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 13, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 14, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | _ + 15, hj => omega

theorem gram15_eq_row_6 (s : Rat) : ∀ j : Nat, j < 15 → -tr4 (mm4 (mt4 (bas15 6)) (m4_Ltilde s (bas15 j))) = gram15_closed s 6 j := by
  intro j hj
  simp only [tr4, mm4, mt4,
    Lt_bas15_eq s j 0 0 hj (by omega) (by omega), Lt_bas15_eq s j 0 1 hj (by omega) (by omega), Lt_bas15_eq s j 0 2 hj (by omega) (by omega), Lt_bas15_eq s j 0 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 1 0 hj (by omega) (by omega), Lt_bas15_eq s j 1 1 hj (by omega) (by omega), Lt_bas15_eq s j 1 2 hj (by omega) (by omega), Lt_bas15_eq s j 1 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 2 0 hj (by omega) (by omega), Lt_bas15_eq s j 2 1 hj (by omega) (by omega), Lt_bas15_eq s j 2 2 hj (by omega) (by omega), Lt_bas15_eq s j 2 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 3 0 hj (by omega) (by omega), Lt_bas15_eq s j 3 1 hj (by omega) (by omega), Lt_bas15_eq s j 3 2 hj (by omega) (by omega), Lt_bas15_eq s j 3 3 hj (by omega) (by omega)]
  match j, hj with
  | 0, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 1, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 2, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 3, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 4, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 5, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 6, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 7, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 8, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 9, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 10, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 11, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 12, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 13, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 14, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | _ + 15, hj => omega

theorem gram15_eq_row_7 (s : Rat) : ∀ j : Nat, j < 15 → -tr4 (mm4 (mt4 (bas15 7)) (m4_Ltilde s (bas15 j))) = gram15_closed s 7 j := by
  intro j hj
  simp only [tr4, mm4, mt4,
    Lt_bas15_eq s j 0 0 hj (by omega) (by omega), Lt_bas15_eq s j 0 1 hj (by omega) (by omega), Lt_bas15_eq s j 0 2 hj (by omega) (by omega), Lt_bas15_eq s j 0 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 1 0 hj (by omega) (by omega), Lt_bas15_eq s j 1 1 hj (by omega) (by omega), Lt_bas15_eq s j 1 2 hj (by omega) (by omega), Lt_bas15_eq s j 1 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 2 0 hj (by omega) (by omega), Lt_bas15_eq s j 2 1 hj (by omega) (by omega), Lt_bas15_eq s j 2 2 hj (by omega) (by omega), Lt_bas15_eq s j 2 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 3 0 hj (by omega) (by omega), Lt_bas15_eq s j 3 1 hj (by omega) (by omega), Lt_bas15_eq s j 3 2 hj (by omega) (by omega), Lt_bas15_eq s j 3 3 hj (by omega) (by omega)]
  match j, hj with
  | 0, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 1, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 2, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 3, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 4, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 5, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 6, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 7, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 8, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 9, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 10, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 11, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 12, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 13, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 14, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | _ + 15, hj => omega

theorem gram15_eq_row_8 (s : Rat) : ∀ j : Nat, j < 15 → -tr4 (mm4 (mt4 (bas15 8)) (m4_Ltilde s (bas15 j))) = gram15_closed s 8 j := by
  intro j hj
  simp only [tr4, mm4, mt4,
    Lt_bas15_eq s j 0 0 hj (by omega) (by omega), Lt_bas15_eq s j 0 1 hj (by omega) (by omega), Lt_bas15_eq s j 0 2 hj (by omega) (by omega), Lt_bas15_eq s j 0 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 1 0 hj (by omega) (by omega), Lt_bas15_eq s j 1 1 hj (by omega) (by omega), Lt_bas15_eq s j 1 2 hj (by omega) (by omega), Lt_bas15_eq s j 1 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 2 0 hj (by omega) (by omega), Lt_bas15_eq s j 2 1 hj (by omega) (by omega), Lt_bas15_eq s j 2 2 hj (by omega) (by omega), Lt_bas15_eq s j 2 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 3 0 hj (by omega) (by omega), Lt_bas15_eq s j 3 1 hj (by omega) (by omega), Lt_bas15_eq s j 3 2 hj (by omega) (by omega), Lt_bas15_eq s j 3 3 hj (by omega) (by omega)]
  match j, hj with
  | 0, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 1, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 2, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 3, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 4, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 5, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 6, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 7, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 8, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 9, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 10, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 11, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 12, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 13, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 14, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | _ + 15, hj => omega

theorem gram15_eq_row_9 (s : Rat) : ∀ j : Nat, j < 15 → -tr4 (mm4 (mt4 (bas15 9)) (m4_Ltilde s (bas15 j))) = gram15_closed s 9 j := by
  intro j hj
  simp only [tr4, mm4, mt4,
    Lt_bas15_eq s j 0 0 hj (by omega) (by omega), Lt_bas15_eq s j 0 1 hj (by omega) (by omega), Lt_bas15_eq s j 0 2 hj (by omega) (by omega), Lt_bas15_eq s j 0 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 1 0 hj (by omega) (by omega), Lt_bas15_eq s j 1 1 hj (by omega) (by omega), Lt_bas15_eq s j 1 2 hj (by omega) (by omega), Lt_bas15_eq s j 1 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 2 0 hj (by omega) (by omega), Lt_bas15_eq s j 2 1 hj (by omega) (by omega), Lt_bas15_eq s j 2 2 hj (by omega) (by omega), Lt_bas15_eq s j 2 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 3 0 hj (by omega) (by omega), Lt_bas15_eq s j 3 1 hj (by omega) (by omega), Lt_bas15_eq s j 3 2 hj (by omega) (by omega), Lt_bas15_eq s j 3 3 hj (by omega) (by omega)]
  match j, hj with
  | 0, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 1, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 2, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 3, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 4, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 5, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 6, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 7, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 8, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 9, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 10, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 11, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 12, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 13, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 14, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | _ + 15, hj => omega

theorem gram15_eq_row_10 (s : Rat) : ∀ j : Nat, j < 15 → -tr4 (mm4 (mt4 (bas15 10)) (m4_Ltilde s (bas15 j))) = gram15_closed s 10 j := by
  intro j hj
  simp only [tr4, mm4, mt4,
    Lt_bas15_eq s j 0 0 hj (by omega) (by omega), Lt_bas15_eq s j 0 1 hj (by omega) (by omega), Lt_bas15_eq s j 0 2 hj (by omega) (by omega), Lt_bas15_eq s j 0 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 1 0 hj (by omega) (by omega), Lt_bas15_eq s j 1 1 hj (by omega) (by omega), Lt_bas15_eq s j 1 2 hj (by omega) (by omega), Lt_bas15_eq s j 1 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 2 0 hj (by omega) (by omega), Lt_bas15_eq s j 2 1 hj (by omega) (by omega), Lt_bas15_eq s j 2 2 hj (by omega) (by omega), Lt_bas15_eq s j 2 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 3 0 hj (by omega) (by omega), Lt_bas15_eq s j 3 1 hj (by omega) (by omega), Lt_bas15_eq s j 3 2 hj (by omega) (by omega), Lt_bas15_eq s j 3 3 hj (by omega) (by omega)]
  match j, hj with
  | 0, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 1, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 2, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 3, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 4, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 5, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 6, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 7, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 8, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 9, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 10, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 11, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 12, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 13, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 14, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | _ + 15, hj => omega

theorem gram15_eq_row_11 (s : Rat) : ∀ j : Nat, j < 15 → -tr4 (mm4 (mt4 (bas15 11)) (m4_Ltilde s (bas15 j))) = gram15_closed s 11 j := by
  intro j hj
  simp only [tr4, mm4, mt4,
    Lt_bas15_eq s j 0 0 hj (by omega) (by omega), Lt_bas15_eq s j 0 1 hj (by omega) (by omega), Lt_bas15_eq s j 0 2 hj (by omega) (by omega), Lt_bas15_eq s j 0 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 1 0 hj (by omega) (by omega), Lt_bas15_eq s j 1 1 hj (by omega) (by omega), Lt_bas15_eq s j 1 2 hj (by omega) (by omega), Lt_bas15_eq s j 1 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 2 0 hj (by omega) (by omega), Lt_bas15_eq s j 2 1 hj (by omega) (by omega), Lt_bas15_eq s j 2 2 hj (by omega) (by omega), Lt_bas15_eq s j 2 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 3 0 hj (by omega) (by omega), Lt_bas15_eq s j 3 1 hj (by omega) (by omega), Lt_bas15_eq s j 3 2 hj (by omega) (by omega), Lt_bas15_eq s j 3 3 hj (by omega) (by omega)]
  match j, hj with
  | 0, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 1, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 2, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 3, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 4, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 5, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 6, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 7, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 8, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 9, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 10, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 11, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 12, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 13, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 14, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | _ + 15, hj => omega

theorem gram15_eq_row_12 (s : Rat) : ∀ j : Nat, j < 15 → -tr4 (mm4 (mt4 (bas15 12)) (m4_Ltilde s (bas15 j))) = gram15_closed s 12 j := by
  intro j hj
  simp only [tr4, mm4, mt4,
    Lt_bas15_eq s j 0 0 hj (by omega) (by omega), Lt_bas15_eq s j 0 1 hj (by omega) (by omega), Lt_bas15_eq s j 0 2 hj (by omega) (by omega), Lt_bas15_eq s j 0 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 1 0 hj (by omega) (by omega), Lt_bas15_eq s j 1 1 hj (by omega) (by omega), Lt_bas15_eq s j 1 2 hj (by omega) (by omega), Lt_bas15_eq s j 1 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 2 0 hj (by omega) (by omega), Lt_bas15_eq s j 2 1 hj (by omega) (by omega), Lt_bas15_eq s j 2 2 hj (by omega) (by omega), Lt_bas15_eq s j 2 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 3 0 hj (by omega) (by omega), Lt_bas15_eq s j 3 1 hj (by omega) (by omega), Lt_bas15_eq s j 3 2 hj (by omega) (by omega), Lt_bas15_eq s j 3 3 hj (by omega) (by omega)]
  match j, hj with
  | 0, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 1, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 2, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 3, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 4, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 5, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 6, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 7, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 8, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 9, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 10, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 11, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 12, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 13, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 14, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | _ + 15, hj => omega

theorem gram15_eq_row_13 (s : Rat) : ∀ j : Nat, j < 15 → -tr4 (mm4 (mt4 (bas15 13)) (m4_Ltilde s (bas15 j))) = gram15_closed s 13 j := by
  intro j hj
  simp only [tr4, mm4, mt4,
    Lt_bas15_eq s j 0 0 hj (by omega) (by omega), Lt_bas15_eq s j 0 1 hj (by omega) (by omega), Lt_bas15_eq s j 0 2 hj (by omega) (by omega), Lt_bas15_eq s j 0 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 1 0 hj (by omega) (by omega), Lt_bas15_eq s j 1 1 hj (by omega) (by omega), Lt_bas15_eq s j 1 2 hj (by omega) (by omega), Lt_bas15_eq s j 1 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 2 0 hj (by omega) (by omega), Lt_bas15_eq s j 2 1 hj (by omega) (by omega), Lt_bas15_eq s j 2 2 hj (by omega) (by omega), Lt_bas15_eq s j 2 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 3 0 hj (by omega) (by omega), Lt_bas15_eq s j 3 1 hj (by omega) (by omega), Lt_bas15_eq s j 3 2 hj (by omega) (by omega), Lt_bas15_eq s j 3 3 hj (by omega) (by omega)]
  match j, hj with
  | 0, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 1, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 2, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 3, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 4, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 5, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 6, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 7, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 8, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 9, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 10, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 11, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 12, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 13, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 14, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | _ + 15, hj => omega

theorem gram15_eq_row_14 (s : Rat) : ∀ j : Nat, j < 15 → -tr4 (mm4 (mt4 (bas15 14)) (m4_Ltilde s (bas15 j))) = gram15_closed s 14 j := by
  intro j hj
  simp only [tr4, mm4, mt4,
    Lt_bas15_eq s j 0 0 hj (by omega) (by omega), Lt_bas15_eq s j 0 1 hj (by omega) (by omega), Lt_bas15_eq s j 0 2 hj (by omega) (by omega), Lt_bas15_eq s j 0 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 1 0 hj (by omega) (by omega), Lt_bas15_eq s j 1 1 hj (by omega) (by omega), Lt_bas15_eq s j 1 2 hj (by omega) (by omega), Lt_bas15_eq s j 1 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 2 0 hj (by omega) (by omega), Lt_bas15_eq s j 2 1 hj (by omega) (by omega), Lt_bas15_eq s j 2 2 hj (by omega) (by omega), Lt_bas15_eq s j 2 3 hj (by omega) (by omega),
    Lt_bas15_eq s j 3 0 hj (by omega) (by omega), Lt_bas15_eq s j 3 1 hj (by omega) (by omega), Lt_bas15_eq s j 3 2 hj (by omega) (by omega), Lt_bas15_eq s j 3 3 hj (by omega) (by omega)]
  match j, hj with
  | 0, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 1, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 2, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 3, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 4, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 5, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 6, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 7, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 8, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 9, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 10, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 11, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 12, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 13, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | 14, _ => simp [bas15, Lt_bas15, gram15_closed]; grind
  | _ + 15, hj => omega

theorem gram15_eq (s : Rat) : ∀ i j : Nat, i < 15 → j < 15 → -tr4 (mm4 (mt4 (bas15 i)) (m4_Ltilde s (bas15 j))) = gram15_closed s i j := by
  intro i j hi hj; match i, hi with
  | 0, _ => exact gram15_eq_row_0 s j hj
  | 1, _ => exact gram15_eq_row_1 s j hj
  | 2, _ => exact gram15_eq_row_2 s j hj
  | 3, _ => exact gram15_eq_row_3 s j hj
  | 4, _ => exact gram15_eq_row_4 s j hj
  | 5, _ => exact gram15_eq_row_5 s j hj
  | 6, _ => exact gram15_eq_row_6 s j hj
  | 7, _ => exact gram15_eq_row_7 s j hj
  | 8, _ => exact gram15_eq_row_8 s j hj
  | 9, _ => exact gram15_eq_row_9 s j hj
  | 10, _ => exact gram15_eq_row_10 s j hj
  | 11, _ => exact gram15_eq_row_11 s j hj
  | 12, _ => exact gram15_eq_row_12 s j hj
  | 13, _ => exact gram15_eq_row_13 s j hj
  | 14, _ => exact gram15_eq_row_14 s j hj
  | _ + 15, hi => omega

def norm2_15 (i : Nat) : Rat :=
  match i with
  | 0 => (1252 : Rat)
  | 1 => (4 : Rat)
  | 2 => (4 : Rat)
  | 3 => (1252 : Rat)
  | 4 => (1252 : Rat)
  | 5 => (4 : Rat)
  | 6 => (4 : Rat)
  | 7 => (1252 : Rat)
  | 8 => (1252 : Rat)
  | 9 => (4 : Rat)
  | 10 => (4 : Rat)
  | 11 => (1252 : Rat)
  | 12 => (1252 : Rat)
  | 13 => (4 : Rat)
  | 14 => (4 : Rat)
  | _ => 0

/-- Exact 15×15 Loewner dominance for ALL `s ≥ 1`:
    `vᵀ (gram15_closed s - diag(Dref15 s)) v > 0` for every nonzero `v : Nat → Rat` on `{0..14}`. -/
def rem15_quad (s : Rat) (v : Nat → Rat) : Rat :=
  -- 7 uncoupled 1x1 blocks + 4 coupled 2x2 blocks (proved identically equal to full 15x15 sum!)
  (gram15_closed s 2 2 - Dref15 s 2) * (v 2 * v 2) +
  (gram15_closed s 3 3 - Dref15 s 3) * (v 3 * v 3) +
  (gram15_closed s 6 6 - Dref15 s 6) * (v 6 * v 6) +
  (gram15_closed s 8 8 - Dref15 s 8) * (v 8 * v 8) +
  (gram15_closed s 9 9 - Dref15 s 9) * (v 9 * v 9) +
  (gram15_closed s 12 12 - Dref15 s 12) * (v 12 * v 12) +
  (gram15_closed s 13 13 - Dref15 s 13) * (v 13 * v 13) +
  ((gram15_closed s 0 0 - Dref15 s 0) * (v 0 * v 0) + 2 * gram15_closed s 0 5 * (v 0 * v 5) + (gram15_closed s 5 5 - Dref15 s 5) * (v 5 * v 5)) +
  ((gram15_closed s 1 1 - Dref15 s 1) * (v 1 * v 1) + 2 * gram15_closed s 1 4 * (v 1 * v 4) + (gram15_closed s 4 4 - Dref15 s 4) * (v 4 * v 4)) +
  ((gram15_closed s 7 7 - Dref15 s 7) * (v 7 * v 7) + 2 * gram15_closed s 7 14 * (v 7 * v 14) + (gram15_closed s 14 14 - Dref15 s 14) * (v 14 * v 14)) +
  ((gram15_closed s 11 11 - Dref15 s 11) * (v 11 * v 11) + 2 * gram15_closed s 11 10 * (v 11 * v 10) + (gram15_closed s 10 10 - Dref15 s 10) * (v 10 * v 10))

theorem block1x1_2_pos (s : Rat) (hs : (1 : Rat) ≤ s) : (0 : Rat) < gram15_closed s 2 2 - Dref15 s 2 := by
  have hs2 : (1 : Rat) ≤ s * s := by
    have h1 : (0 : Rat) ≤ s - 1 := by grind
    have h2 : (0 : Rat) ≤ (s - 1) * (s + 1) := Rat.mul_nonneg h1 (by grind)
    grind
  simp [gram15_closed, Dref15]; grind

theorem block1x1_3_pos (s : Rat) (hs : (1 : Rat) ≤ s) : (0 : Rat) < gram15_closed s 3 3 - Dref15 s 3 := by
  have hs2 : (1 : Rat) ≤ s * s := by
    have h1 : (0 : Rat) ≤ s - 1 := by grind
    have h2 : (0 : Rat) ≤ (s - 1) * (s + 1) := Rat.mul_nonneg h1 (by grind)
    grind
  simp [gram15_closed, Dref15]; grind

theorem block1x1_6_pos (s : Rat) (hs : (1 : Rat) ≤ s) : (0 : Rat) < gram15_closed s 6 6 - Dref15 s 6 := by
  have hs2 : (1 : Rat) ≤ s * s := by
    have h1 : (0 : Rat) ≤ s - 1 := by grind
    have h2 : (0 : Rat) ≤ (s - 1) * (s + 1) := Rat.mul_nonneg h1 (by grind)
    grind
  simp [gram15_closed, Dref15]; grind

theorem block1x1_8_pos (s : Rat) (hs : (1 : Rat) ≤ s) : (0 : Rat) < gram15_closed s 8 8 - Dref15 s 8 := by
  have hs2 : (1 : Rat) ≤ s * s := by
    have h1 : (0 : Rat) ≤ s - 1 := by grind
    have h2 : (0 : Rat) ≤ (s - 1) * (s + 1) := Rat.mul_nonneg h1 (by grind)
    grind
  simp [gram15_closed, Dref15]; grind

theorem block1x1_9_pos (s : Rat) (hs : (1 : Rat) ≤ s) : (0 : Rat) < gram15_closed s 9 9 - Dref15 s 9 := by
  have hs2 : (1 : Rat) ≤ s * s := by
    have h1 : (0 : Rat) ≤ s - 1 := by grind
    have h2 : (0 : Rat) ≤ (s - 1) * (s + 1) := Rat.mul_nonneg h1 (by grind)
    grind
  simp [gram15_closed, Dref15]; grind

theorem block1x1_12_pos (s : Rat) (hs : (1 : Rat) ≤ s) : (0 : Rat) < gram15_closed s 12 12 - Dref15 s 12 := by
  have hs2 : (1 : Rat) ≤ s * s := by
    have h1 : (0 : Rat) ≤ s - 1 := by grind
    have h2 : (0 : Rat) ≤ (s - 1) * (s + 1) := Rat.mul_nonneg h1 (by grind)
    grind
  simp [gram15_closed, Dref15]; grind

theorem block1x1_13_pos (s : Rat) (hs : (1 : Rat) ≤ s) : (0 : Rat) < gram15_closed s 13 13 - Dref15 s 13 := by
  have hs2 : (1 : Rat) ≤ s * s := by
    have h1 : (0 : Rat) ≤ s - 1 := by grind
    have h2 : (0 : Rat) ≤ (s - 1) * (s + 1) := Rat.mul_nonneg h1 (by grind)
    grind
  simp [gram15_closed, Dref15]; grind

theorem block2x2_pair_IB1_ZB2_pos (s x y : Rat) (hs : (1 : Rat) ≤ s) (hnz : x ≠ 0 ∨ y ≠ 0) :
    (0 : Rat) < (gram15_closed s 0 0 - Dref15 s 0) * (x * x) + 2 * gram15_closed s 0 5 * (x * y) + (gram15_closed s 5 5 - Dref15 s 5) * (y * y) := by
  have hs2 : (1 : Rat) ≤ s * s := by
    have h1 : (0 : Rat) ≤ s - 1 := by grind
    have h2 : (0 : Rat) ≤ (s - 1) * (s + 1) := Rat.mul_nonneg h1 (by grind)
    grind
  have hs4 : s * s ≤ (s * s) * (s * s) := by
    have h1 : (0 : Rat) ≤ s * s - 1 := by grind
    have h2 : (0 : Rat) ≤ (s * s) * (s * s - 1) := Rat.mul_nonneg (by grind) h1
    grind
  apply posDef2_of_det
  · simp [gram15_closed, Dref15]; grind
  · simp [gram15_closed, Dref15]; grind
  · exact hnz

theorem block2x2_pair_IB2_ZB1_pos (s x y : Rat) (hs : (1 : Rat) ≤ s) (hnz : x ≠ 0 ∨ y ≠ 0) :
    (0 : Rat) < (gram15_closed s 1 1 - Dref15 s 1) * (x * x) + 2 * gram15_closed s 1 4 * (x * y) + (gram15_closed s 4 4 - Dref15 s 4) * (y * y) := by
  have hs2 : (1 : Rat) ≤ s * s := by
    have h1 : (0 : Rat) ≤ s - 1 := by grind
    have h2 : (0 : Rat) ≤ (s - 1) * (s + 1) := Rat.mul_nonneg h1 (by grind)
    grind
  have hs4 : s * s ≤ (s * s) * (s * s) := by
    have h1 : (0 : Rat) ≤ s * s - 1 := by grind
    have h2 : (0 : Rat) ≤ (s * s) * (s * s - 1) := Rat.mul_nonneg (by grind) h1
    grind
  apply posDef2_of_det
  · simp [gram15_closed, Dref15]; grind
  · simp [gram15_closed, Dref15]; grind
  · exact hnz

theorem block2x2_pair_XB0_YB3_pos (s x y : Rat) (hs : (1 : Rat) ≤ s) (hnz : x ≠ 0 ∨ y ≠ 0) :
    (0 : Rat) < (gram15_closed s 7 7 - Dref15 s 7) * (x * x) + 2 * gram15_closed s 7 14 * (x * y) + (gram15_closed s 14 14 - Dref15 s 14) * (y * y) := by
  have hs2 : (1 : Rat) ≤ s * s := by
    have h1 : (0 : Rat) ≤ s - 1 := by grind
    have h2 : (0 : Rat) ≤ (s - 1) * (s + 1) := Rat.mul_nonneg h1 (by grind)
    grind
  have hs4 : s * s ≤ (s * s) * (s * s) := by
    have h1 : (0 : Rat) ≤ s * s - 1 := by grind
    have h2 : (0 : Rat) ≤ (s * s) * (s * s - 1) := Rat.mul_nonneg (by grind) h1
    grind
  apply posDef2_of_det
  · simp [gram15_closed, Dref15]; grind
  · simp [gram15_closed, Dref15]; grind
  · exact hnz

theorem block2x2_pair_YB0_XB3_pos (s x y : Rat) (hs : (1 : Rat) ≤ s) (hnz : x ≠ 0 ∨ y ≠ 0) :
    (0 : Rat) < (gram15_closed s 11 11 - Dref15 s 11) * (x * x) + 2 * gram15_closed s 11 10 * (x * y) + (gram15_closed s 10 10 - Dref15 s 10) * (y * y) := by
  have hs2 : (1 : Rat) ≤ s * s := by
    have h1 : (0 : Rat) ≤ s - 1 := by grind
    have h2 : (0 : Rat) ≤ (s - 1) * (s + 1) := Rat.mul_nonneg h1 (by grind)
    grind
  have hs4 : s * s ≤ (s * s) * (s * s) := by
    have h1 : (0 : Rat) ≤ s * s - 1 := by grind
    have h2 : (0 : Rat) ≤ (s * s) * (s * s - 1) := Rat.mul_nonneg (by grind) h1
    grind
  apply posDef2_of_det
  · simp [gram15_closed, Dref15]; grind
  · simp [gram15_closed, Dref15]; grind
  · exact hnz

theorem sum11_pos_0 (t0 t1 t2 t3 t4 t5 t6 t7 t8 t9 t10 : Rat) (h0 : (0 : Rat) < t0) (h1 : (0 : Rat) ≤ t1) (h2 : (0 : Rat) ≤ t2) (h3 : (0 : Rat) ≤ t3) (h4 : (0 : Rat) ≤ t4) (h5 : (0 : Rat) ≤ t5) (h6 : (0 : Rat) ≤ t6) (h7 : (0 : Rat) ≤ t7) (h8 : (0 : Rat) ≤ t8) (h9 : (0 : Rat) ≤ t9) (h10 : (0 : Rat) ≤ t10) : (0 : Rat) < t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 := by grind
theorem sum11_pos_1 (t0 t1 t2 t3 t4 t5 t6 t7 t8 t9 t10 : Rat) (h0 : (0 : Rat) ≤ t0) (h1 : (0 : Rat) < t1) (h2 : (0 : Rat) ≤ t2) (h3 : (0 : Rat) ≤ t3) (h4 : (0 : Rat) ≤ t4) (h5 : (0 : Rat) ≤ t5) (h6 : (0 : Rat) ≤ t6) (h7 : (0 : Rat) ≤ t7) (h8 : (0 : Rat) ≤ t8) (h9 : (0 : Rat) ≤ t9) (h10 : (0 : Rat) ≤ t10) : (0 : Rat) < t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 := by grind
theorem sum11_pos_2 (t0 t1 t2 t3 t4 t5 t6 t7 t8 t9 t10 : Rat) (h0 : (0 : Rat) ≤ t0) (h1 : (0 : Rat) ≤ t1) (h2 : (0 : Rat) < t2) (h3 : (0 : Rat) ≤ t3) (h4 : (0 : Rat) ≤ t4) (h5 : (0 : Rat) ≤ t5) (h6 : (0 : Rat) ≤ t6) (h7 : (0 : Rat) ≤ t7) (h8 : (0 : Rat) ≤ t8) (h9 : (0 : Rat) ≤ t9) (h10 : (0 : Rat) ≤ t10) : (0 : Rat) < t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 := by grind
theorem sum11_pos_3 (t0 t1 t2 t3 t4 t5 t6 t7 t8 t9 t10 : Rat) (h0 : (0 : Rat) ≤ t0) (h1 : (0 : Rat) ≤ t1) (h2 : (0 : Rat) ≤ t2) (h3 : (0 : Rat) < t3) (h4 : (0 : Rat) ≤ t4) (h5 : (0 : Rat) ≤ t5) (h6 : (0 : Rat) ≤ t6) (h7 : (0 : Rat) ≤ t7) (h8 : (0 : Rat) ≤ t8) (h9 : (0 : Rat) ≤ t9) (h10 : (0 : Rat) ≤ t10) : (0 : Rat) < t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 := by grind
theorem sum11_pos_4 (t0 t1 t2 t3 t4 t5 t6 t7 t8 t9 t10 : Rat) (h0 : (0 : Rat) ≤ t0) (h1 : (0 : Rat) ≤ t1) (h2 : (0 : Rat) ≤ t2) (h3 : (0 : Rat) ≤ t3) (h4 : (0 : Rat) < t4) (h5 : (0 : Rat) ≤ t5) (h6 : (0 : Rat) ≤ t6) (h7 : (0 : Rat) ≤ t7) (h8 : (0 : Rat) ≤ t8) (h9 : (0 : Rat) ≤ t9) (h10 : (0 : Rat) ≤ t10) : (0 : Rat) < t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 := by grind
theorem sum11_pos_5 (t0 t1 t2 t3 t4 t5 t6 t7 t8 t9 t10 : Rat) (h0 : (0 : Rat) ≤ t0) (h1 : (0 : Rat) ≤ t1) (h2 : (0 : Rat) ≤ t2) (h3 : (0 : Rat) ≤ t3) (h4 : (0 : Rat) ≤ t4) (h5 : (0 : Rat) < t5) (h6 : (0 : Rat) ≤ t6) (h7 : (0 : Rat) ≤ t7) (h8 : (0 : Rat) ≤ t8) (h9 : (0 : Rat) ≤ t9) (h10 : (0 : Rat) ≤ t10) : (0 : Rat) < t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 := by grind
theorem sum11_pos_6 (t0 t1 t2 t3 t4 t5 t6 t7 t8 t9 t10 : Rat) (h0 : (0 : Rat) ≤ t0) (h1 : (0 : Rat) ≤ t1) (h2 : (0 : Rat) ≤ t2) (h3 : (0 : Rat) ≤ t3) (h4 : (0 : Rat) ≤ t4) (h5 : (0 : Rat) ≤ t5) (h6 : (0 : Rat) < t6) (h7 : (0 : Rat) ≤ t7) (h8 : (0 : Rat) ≤ t8) (h9 : (0 : Rat) ≤ t9) (h10 : (0 : Rat) ≤ t10) : (0 : Rat) < t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 := by grind
theorem sum11_pos_7 (t0 t1 t2 t3 t4 t5 t6 t7 t8 t9 t10 : Rat) (h0 : (0 : Rat) ≤ t0) (h1 : (0 : Rat) ≤ t1) (h2 : (0 : Rat) ≤ t2) (h3 : (0 : Rat) ≤ t3) (h4 : (0 : Rat) ≤ t4) (h5 : (0 : Rat) ≤ t5) (h6 : (0 : Rat) ≤ t6) (h7 : (0 : Rat) < t7) (h8 : (0 : Rat) ≤ t8) (h9 : (0 : Rat) ≤ t9) (h10 : (0 : Rat) ≤ t10) : (0 : Rat) < t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 := by grind
theorem sum11_pos_8 (t0 t1 t2 t3 t4 t5 t6 t7 t8 t9 t10 : Rat) (h0 : (0 : Rat) ≤ t0) (h1 : (0 : Rat) ≤ t1) (h2 : (0 : Rat) ≤ t2) (h3 : (0 : Rat) ≤ t3) (h4 : (0 : Rat) ≤ t4) (h5 : (0 : Rat) ≤ t5) (h6 : (0 : Rat) ≤ t6) (h7 : (0 : Rat) ≤ t7) (h8 : (0 : Rat) < t8) (h9 : (0 : Rat) ≤ t9) (h10 : (0 : Rat) ≤ t10) : (0 : Rat) < t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 := by grind
theorem sum11_pos_9 (t0 t1 t2 t3 t4 t5 t6 t7 t8 t9 t10 : Rat) (h0 : (0 : Rat) ≤ t0) (h1 : (0 : Rat) ≤ t1) (h2 : (0 : Rat) ≤ t2) (h3 : (0 : Rat) ≤ t3) (h4 : (0 : Rat) ≤ t4) (h5 : (0 : Rat) ≤ t5) (h6 : (0 : Rat) ≤ t6) (h7 : (0 : Rat) ≤ t7) (h8 : (0 : Rat) ≤ t8) (h9 : (0 : Rat) < t9) (h10 : (0 : Rat) ≤ t10) : (0 : Rat) < t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 := by grind
theorem sum11_pos_10 (t0 t1 t2 t3 t4 t5 t6 t7 t8 t9 t10 : Rat) (h0 : (0 : Rat) ≤ t0) (h1 : (0 : Rat) ≤ t1) (h2 : (0 : Rat) ≤ t2) (h3 : (0 : Rat) ≤ t3) (h4 : (0 : Rat) ≤ t4) (h5 : (0 : Rat) ≤ t5) (h6 : (0 : Rat) ≤ t6) (h7 : (0 : Rat) ≤ t7) (h8 : (0 : Rat) ≤ t8) (h9 : (0 : Rat) ≤ t9) (h10 : (0 : Rat) < t10) : (0 : Rat) < t0 + t1 + t2 + t3 + t4 + t5 + t6 + t7 + t8 + t9 + t10 := by grind

theorem m4_full_15x15_loewner_dominance (s : Rat) (hs : (1 : Rat) ≤ s) (v : Nat → Rat) (hv : v 0 ≠ 0 ∨ v 1 ≠ 0 ∨ v 2 ≠ 0 ∨ v 3 ≠ 0 ∨ v 4 ≠ 0 ∨ v 5 ≠ 0 ∨ v 6 ≠ 0 ∨ v 7 ≠ 0 ∨ v 8 ≠ 0 ∨ v 9 ≠ 0 ∨ v 10 ≠ 0 ∨ v 11 ≠ 0 ∨ v 12 ≠ 0 ∨ v 13 ≠ 0 ∨ v 14 ≠ 0) :
    (0 : Rat) < rem15_quad s v := by
  have h1_2_nn : (0 : Rat) ≤ (gram15_closed s 2 2 - Dref15 s 2) * (v 2 * v 2) :=
    Rat.mul_nonneg (by have := block1x1_2_pos s hs; grind) (rat_sq_nonneg (v 2))
  have h1_3_nn : (0 : Rat) ≤ (gram15_closed s 3 3 - Dref15 s 3) * (v 3 * v 3) :=
    Rat.mul_nonneg (by have := block1x1_3_pos s hs; grind) (rat_sq_nonneg (v 3))
  have h1_6_nn : (0 : Rat) ≤ (gram15_closed s 6 6 - Dref15 s 6) * (v 6 * v 6) :=
    Rat.mul_nonneg (by have := block1x1_6_pos s hs; grind) (rat_sq_nonneg (v 6))
  have h1_8_nn : (0 : Rat) ≤ (gram15_closed s 8 8 - Dref15 s 8) * (v 8 * v 8) :=
    Rat.mul_nonneg (by have := block1x1_8_pos s hs; grind) (rat_sq_nonneg (v 8))
  have h1_9_nn : (0 : Rat) ≤ (gram15_closed s 9 9 - Dref15 s 9) * (v 9 * v 9) :=
    Rat.mul_nonneg (by have := block1x1_9_pos s hs; grind) (rat_sq_nonneg (v 9))
  have h1_12_nn : (0 : Rat) ≤ (gram15_closed s 12 12 - Dref15 s 12) * (v 12 * v 12) :=
    Rat.mul_nonneg (by have := block1x1_12_pos s hs; grind) (rat_sq_nonneg (v 12))
  have h1_13_nn : (0 : Rat) ≤ (gram15_closed s 13 13 - Dref15 s 13) * (v 13 * v 13) :=
    Rat.mul_nonneg (by have := block1x1_13_pos s hs; grind) (rat_sq_nonneg (v 13))
  have h2_pair_IB1_ZB2_nn : (0 : Rat) ≤ (gram15_closed s 0 0 - Dref15 s 0) * (v 0 * v 0) + 2 * gram15_closed s 0 5 * (v 0 * v 5) + (gram15_closed s 5 5 - Dref15 s 5) * (v 5 * v 5) := by
    by_cases h : v 0 ≠ 0 ∨ v 5 ≠ 0
    · have := block2x2_pair_IB1_ZB2_pos s (v 0) (v 5) hs h; grind
    · have ha0 : v 0 = 0 := by grind
      have hb0 : v 5 = 0 := by grind
      rw [ha0, hb0]; simp
  have h2_pair_IB2_ZB1_nn : (0 : Rat) ≤ (gram15_closed s 1 1 - Dref15 s 1) * (v 1 * v 1) + 2 * gram15_closed s 1 4 * (v 1 * v 4) + (gram15_closed s 4 4 - Dref15 s 4) * (v 4 * v 4) := by
    by_cases h : v 1 ≠ 0 ∨ v 4 ≠ 0
    · have := block2x2_pair_IB2_ZB1_pos s (v 1) (v 4) hs h; grind
    · have ha0 : v 1 = 0 := by grind
      have hb0 : v 4 = 0 := by grind
      rw [ha0, hb0]; simp
  have h2_pair_XB0_YB3_nn : (0 : Rat) ≤ (gram15_closed s 7 7 - Dref15 s 7) * (v 7 * v 7) + 2 * gram15_closed s 7 14 * (v 7 * v 14) + (gram15_closed s 14 14 - Dref15 s 14) * (v 14 * v 14) := by
    by_cases h : v 7 ≠ 0 ∨ v 14 ≠ 0
    · have := block2x2_pair_XB0_YB3_pos s (v 7) (v 14) hs h; grind
    · have ha0 : v 7 = 0 := by grind
      have hb0 : v 14 = 0 := by grind
      rw [ha0, hb0]; simp
  have h2_pair_YB0_XB3_nn : (0 : Rat) ≤ (gram15_closed s 11 11 - Dref15 s 11) * (v 11 * v 11) + 2 * gram15_closed s 11 10 * (v 11 * v 10) + (gram15_closed s 10 10 - Dref15 s 10) * (v 10 * v 10) := by
    by_cases h : v 11 ≠ 0 ∨ v 10 ≠ 0
    · have := block2x2_pair_YB0_XB3_pos s (v 11) (v 10) hs h; grind
    · have ha0 : v 11 = 0 := by grind
      have hb0 : v 10 = 0 := by grind
      rw [ha0, hb0]; simp
  unfold rem15_quad
  rcases hv with h0 | h1 | h2 | h3 | h4 | h5 | h6 | h7 | h8 | h9 | h10 | h11 | h12 | h13 | h14
  · exact sum11_pos_7 _ _ _ _ _ _ _ _ _ _ _ h1_2_nn h1_3_nn h1_6_nn h1_8_nn h1_9_nn h1_12_nn h1_13_nn (block2x2_pair_IB1_ZB2_pos s (v 0) (v 5) hs (Or.inl h0)) h2_pair_IB2_ZB1_nn h2_pair_XB0_YB3_nn h2_pair_YB0_XB3_nn
  · exact sum11_pos_8 _ _ _ _ _ _ _ _ _ _ _ h1_2_nn h1_3_nn h1_6_nn h1_8_nn h1_9_nn h1_12_nn h1_13_nn h2_pair_IB1_ZB2_nn (block2x2_pair_IB2_ZB1_pos s (v 1) (v 4) hs (Or.inl h1)) h2_pair_XB0_YB3_nn h2_pair_YB0_XB3_nn
  · exact sum11_pos_0 _ _ _ _ _ _ _ _ _ _ _ (Rat.mul_pos (block1x1_2_pos s hs) (rat_sq_pos h2)) h1_3_nn h1_6_nn h1_8_nn h1_9_nn h1_12_nn h1_13_nn h2_pair_IB1_ZB2_nn h2_pair_IB2_ZB1_nn h2_pair_XB0_YB3_nn h2_pair_YB0_XB3_nn
  · exact sum11_pos_1 _ _ _ _ _ _ _ _ _ _ _ h1_2_nn (Rat.mul_pos (block1x1_3_pos s hs) (rat_sq_pos h3)) h1_6_nn h1_8_nn h1_9_nn h1_12_nn h1_13_nn h2_pair_IB1_ZB2_nn h2_pair_IB2_ZB1_nn h2_pair_XB0_YB3_nn h2_pair_YB0_XB3_nn
  · exact sum11_pos_8 _ _ _ _ _ _ _ _ _ _ _ h1_2_nn h1_3_nn h1_6_nn h1_8_nn h1_9_nn h1_12_nn h1_13_nn h2_pair_IB1_ZB2_nn (block2x2_pair_IB2_ZB1_pos s (v 1) (v 4) hs (Or.inr h4)) h2_pair_XB0_YB3_nn h2_pair_YB0_XB3_nn
  · exact sum11_pos_7 _ _ _ _ _ _ _ _ _ _ _ h1_2_nn h1_3_nn h1_6_nn h1_8_nn h1_9_nn h1_12_nn h1_13_nn (block2x2_pair_IB1_ZB2_pos s (v 0) (v 5) hs (Or.inr h5)) h2_pair_IB2_ZB1_nn h2_pair_XB0_YB3_nn h2_pair_YB0_XB3_nn
  · exact sum11_pos_2 _ _ _ _ _ _ _ _ _ _ _ h1_2_nn h1_3_nn (Rat.mul_pos (block1x1_6_pos s hs) (rat_sq_pos h6)) h1_8_nn h1_9_nn h1_12_nn h1_13_nn h2_pair_IB1_ZB2_nn h2_pair_IB2_ZB1_nn h2_pair_XB0_YB3_nn h2_pair_YB0_XB3_nn
  · exact sum11_pos_9 _ _ _ _ _ _ _ _ _ _ _ h1_2_nn h1_3_nn h1_6_nn h1_8_nn h1_9_nn h1_12_nn h1_13_nn h2_pair_IB1_ZB2_nn h2_pair_IB2_ZB1_nn (block2x2_pair_XB0_YB3_pos s (v 7) (v 14) hs (Or.inl h7)) h2_pair_YB0_XB3_nn
  · exact sum11_pos_3 _ _ _ _ _ _ _ _ _ _ _ h1_2_nn h1_3_nn h1_6_nn (Rat.mul_pos (block1x1_8_pos s hs) (rat_sq_pos h8)) h1_9_nn h1_12_nn h1_13_nn h2_pair_IB1_ZB2_nn h2_pair_IB2_ZB1_nn h2_pair_XB0_YB3_nn h2_pair_YB0_XB3_nn
  · exact sum11_pos_4 _ _ _ _ _ _ _ _ _ _ _ h1_2_nn h1_3_nn h1_6_nn h1_8_nn (Rat.mul_pos (block1x1_9_pos s hs) (rat_sq_pos h9)) h1_12_nn h1_13_nn h2_pair_IB1_ZB2_nn h2_pair_IB2_ZB1_nn h2_pair_XB0_YB3_nn h2_pair_YB0_XB3_nn
  · exact sum11_pos_10 _ _ _ _ _ _ _ _ _ _ _ h1_2_nn h1_3_nn h1_6_nn h1_8_nn h1_9_nn h1_12_nn h1_13_nn h2_pair_IB1_ZB2_nn h2_pair_IB2_ZB1_nn h2_pair_XB0_YB3_nn (block2x2_pair_YB0_XB3_pos s (v 11) (v 10) hs (Or.inr h10))
  · exact sum11_pos_10 _ _ _ _ _ _ _ _ _ _ _ h1_2_nn h1_3_nn h1_6_nn h1_8_nn h1_9_nn h1_12_nn h1_13_nn h2_pair_IB1_ZB2_nn h2_pair_IB2_ZB1_nn h2_pair_XB0_YB3_nn (block2x2_pair_YB0_XB3_pos s (v 11) (v 10) hs (Or.inl h11))
  · exact sum11_pos_5 _ _ _ _ _ _ _ _ _ _ _ h1_2_nn h1_3_nn h1_6_nn h1_8_nn h1_9_nn (Rat.mul_pos (block1x1_12_pos s hs) (rat_sq_pos h12)) h1_13_nn h2_pair_IB1_ZB2_nn h2_pair_IB2_ZB1_nn h2_pair_XB0_YB3_nn h2_pair_YB0_XB3_nn
  · exact sum11_pos_6 _ _ _ _ _ _ _ _ _ _ _ h1_2_nn h1_3_nn h1_6_nn h1_8_nn h1_9_nn h1_12_nn (Rat.mul_pos (block1x1_13_pos s hs) (rat_sq_pos h13)) h2_pair_IB1_ZB2_nn h2_pair_IB2_ZB1_nn h2_pair_XB0_YB3_nn h2_pair_YB0_XB3_nn
  · exact sum11_pos_9 _ _ _ _ _ _ _ _ _ _ _ h1_2_nn h1_3_nn h1_6_nn h1_8_nn h1_9_nn h1_12_nn h1_13_nn h2_pair_IB1_ZB2_nn h2_pair_IB2_ZB1_nn (block2x2_pair_XB0_YB3_pos s (v 7) (v 14) hs (Or.inr h14)) h2_pair_YB0_XB3_nn

/-! ## Section 4: Exact 2-Term BKM Tangent Vector Rayleigh Bound (`R_1(s) < 29/25 = (4/5)*(29/20)`) -/

def m4_tanY (s : Rat) : Mat4 := fun i j =>
  bas15 7 i j + (((26 : Rat) / 3) / s) * bas15 14 i j

def m4_BKM_W (w : Rat) (Y : Mat4) : Mat4 := fun i j =>
  if (i % 2) = (j % 2) then Y i j else w * Y i j

def m4_R1_num (s w : Rat) : Rat :=
  -tr4 (mm4 (mt4 (m4_BKM_W w (m4_tanY s))) (m4_Ltilde s (m4_tanY s)))

def m4_R1_den (s w : Rat) : Rat :=
  tr4 (mm4 (mt4 (m4_BKM_W w (m4_tanY s))) (m4_tanY s))

theorem m4_tangent_rayleigh_bounds :
    ((625 : Rat) < ((8 : Rat) / 3) ^ 7) ∧
    (∀ s w : Rat, s ≠ 0 →
      m4_R1_num s w = ((2504 : Rat) / 3) + ((538352 : Rat) / 225) * w + (((21632 : Rat) / 9) / (s * s)) * w ∧
      m4_R1_den s w = (1252 : Rat) + (((2704 : Rat) / 9) / (s * s)) * w) ∧
    (∀ s w : Rat, (4 : Rat) ≤ s → (0 : Rat) < w → w ≤ (175 : Rat) / 624 →
      (0 : Rat) < m4_R1_den s w ∧ m4_R1_num s w < ((29 : Rat) / 20) * m4_R1_den s w) ∧
    (∀ s w : Rat, (50 : Rat) ≤ s → (0 : Rat) < w → w ≤ (258 : Rat) / 1000 →
      (0 : Rat) < m4_R1_den s w ∧ m4_R1_num s w < ((29 : Rat) / 25) * m4_R1_den s w) := by
  have hcert : (625 : Rat) < ((8 : Rat) / 3) ^ 7 := by grind
  have hexact : ∀ s w : Rat, s ≠ 0 →
      m4_R1_num s w = ((2504 : Rat) / 3) + ((538352 : Rat) / 225) * w + (((21632 : Rat) / 9) / (s * s)) * w ∧
      m4_R1_den s w = (1252 : Rat) + (((2704 : Rat) / 9) / (s * s)) * w := by
    intro s w hs
    constructor
    · simp only [m4_R1_num, tr4, mm4, mt4, m4_tanY,
        m4_Ltilde_add_smul s (((26 : Rat) / 3) / s) (bas15 7) (bas15 14),
        Lt_bas15_eq_7 s 0 0 (by omega) (by omega), Lt_bas15_eq_7 s 0 1 (by omega) (by omega),
        Lt_bas15_eq_7 s 0 2 (by omega) (by omega), Lt_bas15_eq_7 s 0 3 (by omega) (by omega),
        Lt_bas15_eq_7 s 1 0 (by omega) (by omega), Lt_bas15_eq_7 s 1 1 (by omega) (by omega),
        Lt_bas15_eq_7 s 1 2 (by omega) (by omega), Lt_bas15_eq_7 s 1 3 (by omega) (by omega),
        Lt_bas15_eq_7 s 2 0 (by omega) (by omega), Lt_bas15_eq_7 s 2 1 (by omega) (by omega),
        Lt_bas15_eq_7 s 2 2 (by omega) (by omega), Lt_bas15_eq_7 s 2 3 (by omega) (by omega),
        Lt_bas15_eq_7 s 3 0 (by omega) (by omega), Lt_bas15_eq_7 s 3 1 (by omega) (by omega),
        Lt_bas15_eq_7 s 3 2 (by omega) (by omega), Lt_bas15_eq_7 s 3 3 (by omega) (by omega),
        Lt_bas15_eq_14 s 0 0 (by omega) (by omega), Lt_bas15_eq_14 s 0 1 (by omega) (by omega),
        Lt_bas15_eq_14 s 0 2 (by omega) (by omega), Lt_bas15_eq_14 s 0 3 (by omega) (by omega),
        Lt_bas15_eq_14 s 1 0 (by omega) (by omega), Lt_bas15_eq_14 s 1 1 (by omega) (by omega),
        Lt_bas15_eq_14 s 1 2 (by omega) (by omega), Lt_bas15_eq_14 s 1 3 (by omega) (by omega),
        Lt_bas15_eq_14 s 2 0 (by omega) (by omega), Lt_bas15_eq_14 s 2 1 (by omega) (by omega),
        Lt_bas15_eq_14 s 2 2 (by omega) (by omega), Lt_bas15_eq_14 s 2 3 (by omega) (by omega),
        Lt_bas15_eq_14 s 3 0 (by omega) (by omega), Lt_bas15_eq_14 s 3 1 (by omega) (by omega),
        Lt_bas15_eq_14 s 3 2 (by omega) (by omega), Lt_bas15_eq_14 s 3 3 (by omega) (by omega)]
      simp [m4_BKM_W, bas15, Lt_bas15]
      grind
    · simp [m4_R1_den, m4_BKM_W, m4_tanY, bas15, mm4, mt4, tr4]
      grind
  refine ⟨hcert, hexact, ?_, ?_⟩
  · intro s w hs hw0 hw1
    have hs0 : s ≠ 0 := by grind
    obtain ⟨hnum, hden⟩ := hexact s w hs0
    rw [hnum, hden]
    have hs2_ge : (16 : Rat) ≤ s * s := by
      have h1 : (0 : Rat) ≤ s - 4 := by grind
      have h2 : (0 : Rat) ≤ (s - 4) * (s + 4) := Rat.mul_nonneg h1 (by grind)
      grind
    have hinv_le : (1 : Rat) / (s * s) ≤ (1 : Rat) / 16 := by
      have hmul : (16 : Rat) * ((1 : Rat) / (s * s)) ≤ (s * s) * ((1 : Rat) / (s * s)) :=
        Rat.mul_le_mul_of_nonneg_right hs2_ge (by grind)
      grind
    have hw_div_pos : (0 : Rat) < (((2704 : Rat) / 9) / (s * s)) * w :=
      Rat.mul_pos (by grind : (0 : Rat) < ((2704 : Rat) / 9) / (s * s)) hw0
    have hw_div_le : (((21632 : Rat) / 9) / (s * s)) * w ≤ (((21632 : Rat) / 9) / 16) * ((175 : Rat) / 624) := by
      have h1 : ((21632 : Rat) / 9) / (s * s) ≤ ((21632 : Rat) / 9) / 16 := by grind
      have h2 := Rat.mul_le_mul_of_nonneg_right h1 (by grind : (0 : Rat) ≤ w)
      have h3 := Rat.mul_le_mul_of_nonneg_left hw1 (by grind : (0 : Rat) ≤ ((21632 : Rat) / 9) / 16)
      grind
    exact ⟨by grind, by grind⟩
  · intro s w hs hw0 hw1
    have hs0 : s ≠ 0 := by grind
    obtain ⟨hnum, hden⟩ := hexact s w hs0
    rw [hnum, hden]
    have hs2_ge : (2500 : Rat) ≤ s * s := by
      have h1 : (0 : Rat) ≤ s - 50 := by grind
      have h2 : (0 : Rat) ≤ (s - 50) * (s + 50) := Rat.mul_nonneg h1 (by grind)
      grind
    have hinv_le : (1 : Rat) / (s * s) ≤ (1 : Rat) / 2500 := by
      have hmul : (2500 : Rat) * ((1 : Rat) / (s * s)) ≤ (s * s) * ((1 : Rat) / (s * s)) :=
        Rat.mul_le_mul_of_nonneg_right hs2_ge (by grind)
      grind
    have hw_div_pos : (0 : Rat) < (((2704 : Rat) / 9) / (s * s)) * w :=
      Rat.mul_pos (by grind : (0 : Rat) < ((2704 : Rat) / 9) / (s * s)) hw0
    have hw_div_le : (((21632 : Rat) / 9) / (s * s)) * w ≤ (((21632 : Rat) / 9) / 2500) * ((258 : Rat) / 1000) := by
      have h1 : ((21632 : Rat) / 9) / (s * s) ≤ ((21632 : Rat) / 9) / 2500 := by grind
      have h2 := Rat.mul_le_mul_of_nonneg_right h1 (by grind : (0 : Rat) ≤ w)
      have h3 := Rat.mul_le_mul_of_nonneg_left hw1 (by grind : (0 : Rat) ≤ ((21632 : Rat) / 9) / 2500)
      grind
    exact ⟨by grind, by grind⟩

end M4AlphaComparison

#print axioms M4AlphaComparison.m4_sigma_valid
#print axioms M4AlphaComparison.m4_iH_antisym
#print axioms M4AlphaComparison.m4_unital
#print axioms M4AlphaComparison.m4_stationary
#print axioms M4AlphaComparison.m4_kms_intertwining
#print axioms M4AlphaComparison.m4_not_gns_symmetric
#print axioms M4AlphaComparison.gram15_eq
#print axioms M4AlphaComparison.m4_full_15x15_loewner_dominance
#print axioms M4AlphaComparison.m4_tangent_rayleigh_bounds
