import Mathlib.Analysis.Matrix.PosDef
import Mathlib.LinearAlgebra.Matrix.Rank
import Mathlib.LinearAlgebra.Matrix.SchurComplement
import Mathlib.Data.Matrix.ColumnRowPartitioned
import Mathlib.Tactic.Module
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith

open Matrix
open scoped Matrix ComplexOrder
noncomputable section

/-! The Gram matrix uses the nested sum n ⊕ (n ⊕ n). Eliminate the first identity and then (1-a²)I. All scalar multiples are real. -/
namespace SharedLoop

variable {n : Type*} [Fintype n] [DecidableEq n]
abbrev Sq (n : Type*) := Matrix n n ℂ

def threshold (a b c : ℝ) := (a^2+b^2+c^2-1)/(2*a*b*c)
def herm (H : Sq n) := (1/2 : ℝ) • (H + Hᴴ)
def residual (a b c : ℝ) (H : Sq n) :=
  herm H - threshold a b c • (1 : Sq n)

def link (a c : ℝ) (H : Sq n) := fromCols (a • (1 : Sq n)) (c • Hᴴ)
def lower (n : Type*) [DecidableEq n] (b : ℝ) :=
  fromBlocks (1 : Sq n) (b • (1 : Sq n)) (b • (1 : Sq n)) 1
def gram (a b c : ℝ) (H : Sq n) :=
  fromBlocks (1 : Sq n) (link a c H) (link a c H)ᴴ (lower n b)

def cross (a b c : ℝ) (H : Sq n) := b • (1 : Sq n) - (a*c) • Hᴴ
def first (a b c : ℝ) (H : Sq n) :=
  fromBlocks ((1-a^2) • (1 : Sq n)) (cross a b c H) (cross a b c H)ᴴ
    ((1-c^2) • (1 : Sq n))
def last (a b c : ℝ) (H : Sq n) :=
  (1-c^2) • (1 : Sq n) - (cross a b c H)ᴴ * ((1-a^2) • (1 : Sq n))⁻¹ *
    cross a b c H

omit [Fintype n] [DecidableEq n] in
theorem pos_scale (M : Sq n) {r : ℝ} (hr : 0 < r) :
    (r • M).PosSemidef ↔ M.PosSemidef := by
  constructor
  · intro h
    have h' := h.smul (inv_pos.mpr hr).le
    simpa [smul_smul, hr.ne'] using h'
  · exact fun h => h.smul hr.le

omit [Fintype n] in
theorem positive_identity {r : ℝ} (hr : 0 < r) : (r • (1 : Sq n)).PosDef :=
  Matrix.PosDef.one.smul hr

theorem inv_identity {r : ℝ} (hr : r ≠ 0) :
    (r • (1 : Sq n))⁻¹ = r⁻¹ • (1 : Sq n) := by
  apply Matrix.inv_eq_right_inv
  simp [smul_smul, hr]

omit [Fintype n] [DecidableEq n] in
theorem block_sub (A B C D W X Y Z : Sq n) :
    fromBlocks A B C D - fromBlocks W X Y Z =
    fromBlocks (A-W) (B-X) (C-Y) (D-Z) := by
  ext i j
  cases i <;> cases j <;> rfl

theorem first_formula (a b c : ℝ) (H : Sq n) (hu : H * Hᴴ = 1) :
    lower n b - (link a c H)ᴴ * (1 : Sq n)⁻¹ * link a c H = first a b c H := by
  rw [show (1 : Sq n)⁻¹ = 1 from Matrix.inv_eq_right_inv (one_mul 1)]
  simp only [lower,link,first,cross,
    conjTranspose_fromCols_eq_fromRows_conjTranspose,conjTranspose_smul,
    star_trivial,conjTranspose_one,conjTranspose_conjTranspose,
    fromRows_mul_fromCols,Matrix.smul_mul,Matrix.mul_smul,Matrix.one_mul,
    Matrix.mul_one,hu,block_sub,conjTranspose_sub,smul_smul]
  congr 1 <;> module

theorem last_formula (a b c : ℝ) (H : Sq n) (hu : H * Hᴴ = 1)
    (ha : 0 < 1-a^2) (hp : 0 < 2*a*b*c) :
    (1-a^2) • last a b c H = (2*a*b*c) • residual a b c H := by
  have hq : (2*a*b*c) * threshold a b c = a^2+b^2+c^2-1 := by
    unfold threshold
    exact mul_div_cancel₀ _ hp.ne'
  unfold last residual
  rw [inv_identity ha.ne', Matrix.mul_smul, Matrix.mul_one, Matrix.smul_mul, smul_sub,
      smul_smul, smul_smul, mul_inv_cancel₀ ha.ne', one_smul,
      smul_sub, smul_smul, hq]
  simp only [cross, herm, conjTranspose_sub, conjTranspose_smul, star_trivial,
    conjTranspose_one, conjTranspose_conjTranspose, Matrix.sub_mul, Matrix.mul_sub,
    Matrix.smul_mul, Matrix.mul_smul, Matrix.one_mul, Matrix.mul_one, hu]
  module

theorem gram_iff {a b c : ℝ} (H : Sq n) (hu : H * Hᴴ = 1)
    (ha : 0 < 1-a^2) (hp : 0 < 2*a*b*c) :
    (gram a b c H).PosSemidef ↔ (residual a b c H).PosSemidef := by
  have pd := positive_identity (n := n) ha
  let _ := pd.isUnit.invertible
  let _ : Invertible (1 : Sq n) := isUnit_one.invertible
  unfold gram
  rw [Matrix.PosDef.fromBlocks₁₁ _ _ Matrix.PosDef.one, first_formula _ _ _ _ hu, first,
    Matrix.PosDef.fromBlocks₁₁ _ _ pd]
  change (last a b c H).PosSemidef ↔ _
  rw [← pos_scale _ ha, last_formula a b c H hu ha hp, pos_scale _ hp]

theorem positive_iff {a b c : ℝ} (H : Sq n) (hu : H * Hᴴ = 1)
    (ha : 0 < a) (ha' : a < 1) (hb : 0 < b) (hc : 0 < c) :
    (gram a b c H).PosSemidef ↔
      (herm H - threshold a b c • (1 : Sq n)).PosSemidef :=
  gram_iff H hu (by nlinarith) (by positivity)

#print axioms pos_scale
#print axioms positive_identity
#print axioms inv_identity
#print axioms block_sub
#print axioms first_formula
#print axioms last_formula
#print axioms gram_iff
#print axioms positive_iff
end SharedLoop
