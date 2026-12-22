import Obelisk
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic

/-!
# Obelisk Fibre-Obstruction & `n = 3` Sign-Indefiniteness Theorems for Fermionic Gaussian Multi-Entropy

Instantiates `Obelisk.recovery_iff_constant_on_fibres` on exact rational `(1, 1, 1)` pure fermionic
Gaussian states to establish two structural obstructions:

1. **`gm2_cannot_recover_gm3_on_111`**:
   Both the biseparable Bell state `(1/2, 1/2, 0, 0)` and the equal-weight Majorana triangle dimer
   state `(1/4, 1/4, 1/4, 1/4)` have identical `n = 2` genuine multi-entropy ratio `R_2 = 1`
   (`GM_2^{(3)} = 0`), yet distinct `n = 3` genuine multi-entropy ratios `R_3^2 = 1` (`GM_3^{(3)} = 0`)
   versus `R_3^2 = 4` (`GM_3^{(3)} = -(1/6) log 2 < 0`). By `Obelisk.recovery_iff_constant_on_fibres`,
   no decoder can recover `GM_3^{(3)}` from `GM_2^{(3)}` on pure fermionic Gaussian states.

2. **`gm3_indefinite_sign_on_fermionic_gaussian`**:
   Unlike `GM_2^{(3)} ≥ 0` (which is strictly non-negative on all `(1, 1, M_C)` pure fermionic
   Gaussian states), the `n = 3` genuine multi-entropy `GM_3^{(3)}` changes sign on `(1, 1, 1)`
   pure fermionic Gaussian states: strictly negative `-(1/6) log 2 < 0` on the Majorana triangle
   dimer `(1/4, 1/4, 1/4, 1/4)`, and strictly positive `(1/12) log(2187/196) > 0` on the Bogoliubov
   witness `(1/3, 1/3, 1/3, 0)`.
-/

#print axioms Obelisk.recovery_iff_constant_on_fibres

namespace FermionicObeliskObstructions

open scoped BigOperators

structure RationalGaussian111 where
  p0 : ℚ
  p1 : ℚ
  p2 : ℚ
  p3 : ℚ
  s03 : ℚ
  s12 : ℚ
  h0 : 0 ≤ p0
  h1 : 0 ≤ p1
  h2 : 0 ≤ p2
  h3 : 0 ≤ p3
  hsum : p0 + p1 + p2 + p3 = 1
  hs03 : s03 ^ 2 = p0 * p3
  hs12 : s12 ^ 2 = p1 * p2

/-- Exact `n = 2` replica ratio `Z_2^{(3)} / (E_A E_B E_C)` over `ℚ`. -/
def ratio2 (x : RationalGaussian111) : ℚ :=
  let eA := (x.p0 + x.p1) ^ 2 + (x.p2 + x.p3) ^ 2
  let eB := (x.p0 + x.p2) ^ 2 + (x.p1 + x.p3) ^ 2
  let eC := (x.p0 + x.p3) ^ 2 + (x.p1 + x.p2) ^ 2
  let z2 := (x.p0 ^ 2 + x.p1 ^ 2 + x.p2 ^ 2 + x.p3 ^ 2) ^ 2 + 16 * x.p0 * x.p1 * x.p2 * x.p3
  z2 / (eA * eB * eC)

/-- Exact `2 × 2 × 2 × 2` reduced density matrix `ρ_AB` on `(1, 1, 1)` over `ℚ`. -/
def rhoAB (x : RationalGaussian111) (a1 b1 a2 b2 : Fin 2) : ℚ :=
  match a1.val, b1.val, a2.val, b2.val with
  | 0, 0, 0, 0 => x.p0
  | 0, 0, 1, 1 => x.s03
  | 1, 1, 0, 0 => x.s03
  | 1, 1, 1, 1 => x.p3
  | 0, 1, 0, 1 => x.p1
  | 0, 1, 1, 0 => x.s12
  | 1, 0, 0, 1 => x.s12
  | 1, 0, 1, 0 => x.p2
  | _, _, _, _ => 0

/-- Exact `8 × 8` row transfer matrix for the `n = 3, q = 3` 9-replica torus contraction. -/
def rowTransfer3 (x : RationalGaussian111) (i j : Fin 8) : ℚ :=
  let b0 : Fin 2 := ⟨i.val / 4, by omega⟩
  let b1 : Fin 2 := ⟨(i.val / 2) % 2, by omega⟩
  let b2 : Fin 2 := ⟨i.val % 2, by omega⟩
  let bp0 : Fin 2 := ⟨j.val / 4, by omega⟩
  let bp1 : Fin 2 := ⟨(j.val / 2) % 2, by omega⟩
  let bp2 : Fin 2 := ⟨j.val % 2, by omega⟩
  ∑ a0 : Fin 2, ∑ a1 : Fin 2, ∑ a2 : Fin 2,
    rhoAB x a0 b0 a1 bp0 * rhoAB x a1 b1 a2 bp1 * rhoAB x a2 b2 a0 bp2

/-- Exact `n = 3, q = 3` replica partition function `Z_3^{(3)} = Tr(T^3)` over `ℚ`. -/
def z3_3 (x : RationalGaussian111) : ℚ :=
  ∑ i : Fin 8, ∑ j : Fin 8, ∑ k : Fin 8,
    rowTransfer3 x i j * rowTransfer3 x j k * rowTransfer3 x k i

/-- Exact squared `n = 3` genuine multi-entropy ratio `(Z_3^{(3)})^2 / (Tr(ρ_A^3) Tr(ρ_B^3) Tr(ρ_C^3))^3`. -/
def ratio3Sq (x : RationalGaussian111) : ℚ :=
  let tA := (x.p0 + x.p1) ^ 3 + (x.p2 + x.p3) ^ 3
  let tB := (x.p0 + x.p2) ^ 3 + (x.p1 + x.p3) ^ 3
  let tC := (x.p0 + x.p3) ^ 3 + (x.p1 + x.p2) ^ 3
  (z3_3 x) ^ 2 / (tA * tB * tC) ^ 3

def bell111 : RationalGaussian111 where
  p0 := 1 / 2
  p1 := 1 / 2
  p2 := 0
  p3 := 0
  s03 := 0
  s12 := 0
  h0 := by norm_num
  h1 := by norm_num
  h2 := by norm_num
  h3 := by norm_num
  hsum := by norm_num
  hs03 := by norm_num
  hs12 := by norm_num

def dimer111 : RationalGaussian111 where
  p0 := 1 / 4
  p1 := 1 / 4
  p2 := 1 / 4
  p3 := 1 / 4
  s03 := 1 / 4
  s12 := 1 / 4
  h0 := by norm_num
  h1 := by norm_num
  h2 := by norm_num
  h3 := by norm_num
  hsum := by norm_num
  hs03 := by norm_num
  hs12 := by norm_num

def bog111 : RationalGaussian111 where
  p0 := 1 / 3
  p1 := 1 / 3
  p2 := 1 / 3
  p3 := 0
  s03 := 0
  s12 := 1 / 3
  h0 := by norm_num
  h1 := by norm_num
  h2 := by norm_num
  h3 := by norm_num
  hsum := by norm_num
  hs03 := by norm_num
  hs12 := by norm_num

/-- Integer-scaled `Z_3^{(3)}` evaluator for fast kernel `decide` (scales `ρ_AB` by `s`). -/
def rhoAB_Z (p0 p1 p2 p3 s03 s12 : ℤ) (a1 b1 a2 b2 : Fin 2) : ℤ :=
  match a1.val, b1.val, a2.val, b2.val with
  | 0, 0, 0, 0 => p0
  | 0, 0, 1, 1 => s03
  | 1, 1, 0, 0 => s03
  | 1, 1, 1, 1 => p3
  | 0, 1, 0, 1 => p1
  | 0, 1, 1, 0 => s12
  | 1, 0, 0, 1 => s12
  | 1, 0, 1, 0 => p2
  | _, _, _, _ => 0

def rowTransfer3_Z (p0 p1 p2 p3 s03 s12 : ℤ) (i j : Fin 8) : ℤ :=
  let b0 : Fin 2 := ⟨i.val / 4, by omega⟩
  let b1 : Fin 2 := ⟨(i.val / 2) % 2, by omega⟩
  let b2 : Fin 2 := ⟨i.val % 2, by omega⟩
  let bp0 : Fin 2 := ⟨j.val / 4, by omega⟩
  let bp1 : Fin 2 := ⟨(j.val / 2) % 2, by omega⟩
  let bp2 : Fin 2 := ⟨j.val % 2, by omega⟩
  ∑ a0 : Fin 2, ∑ a1 : Fin 2, ∑ a2 : Fin 2,
    rhoAB_Z p0 p1 p2 p3 s03 s12 a0 b0 a1 bp0 *
    rhoAB_Z p0 p1 p2 p3 s03 s12 a1 b1 a2 bp1 *
    rhoAB_Z p0 p1 p2 p3 s03 s12 a2 b2 a0 bp2

def z3_3_Z (p0 p1 p2 p3 s03 s12 : ℤ) : ℤ :=
  ∑ i : Fin 8, ∑ j : Fin 8, ∑ k : Fin 8,
    rowTransfer3_Z p0 p1 p2 p3 s03 s12 i j *
    rowTransfer3_Z p0 p1 p2 p3 s03 s12 j k *
    rowTransfer3_Z p0 p1 p2 p3 s03 s12 k i

private theorem rhoAB_scale (x : RationalGaussian111) (s : ℚ) (p0 p1 p2 p3 s03 s12 : ℤ)
    (hp0 : x.p0 = s⁻¹ * p0) (hp1 : x.p1 = s⁻¹ * p1) (hp2 : x.p2 = s⁻¹ * p2) (hp3 : x.p3 = s⁻¹ * p3)
    (hs03 : x.s03 = s⁻¹ * s03) (hs12 : x.s12 = s⁻¹ * s12) (a1 b1 a2 b2 : Fin 2) :
    rhoAB x a1 b1 a2 b2 = s⁻¹ * (rhoAB_Z p0 p1 p2 p3 s03 s12 a1 b1 a2 b2 : ℚ) := by
  fin_cases a1 <;> fin_cases b1 <;> fin_cases a2 <;> fin_cases b2 <;>
    simp [rhoAB, rhoAB_Z, hp0, hp1, hp2, hp3, hs03, hs12]

private theorem rowTransfer3_scale (x : RationalGaussian111) (s : ℚ) (p0 p1 p2 p3 s03 s12 : ℤ)
    (hp0 : x.p0 = s⁻¹ * p0) (hp1 : x.p1 = s⁻¹ * p1) (hp2 : x.p2 = s⁻¹ * p2) (hp3 : x.p3 = s⁻¹ * p3)
    (hs03 : x.s03 = s⁻¹ * s03) (hs12 : x.s12 = s⁻¹ * s12) (i j : Fin 8) :
    rowTransfer3 x i j = (s⁻¹) ^ 3 * (rowTransfer3_Z p0 p1 p2 p3 s03 s12 i j : ℚ) := by
  unfold rowTransfer3 rowTransfer3_Z
  simp only [rhoAB_scale x s p0 p1 p2 p3 s03 s12 hp0 hp1 hp2 hp3 hs03 hs12,
    Int.cast_sum, Int.cast_mul, Finset.mul_sum]
  apply Finset.sum_congr rfl; intro a0 _
  apply Finset.sum_congr rfl; intro a1 _
  apply Finset.sum_congr rfl; intro a2 _
  ring

private theorem z3_3_scale (x : RationalGaussian111) (s : ℚ) (p0 p1 p2 p3 s03 s12 : ℤ)
    (hp0 : x.p0 = s⁻¹ * p0) (hp1 : x.p1 = s⁻¹ * p1) (hp2 : x.p2 = s⁻¹ * p2) (hp3 : x.p3 = s⁻¹ * p3)
    (hs03 : x.s03 = s⁻¹ * s03) (hs12 : x.s12 = s⁻¹ * s12) :
    z3_3 x = (s⁻¹) ^ 9 * (z3_3_Z p0 p1 p2 p3 s03 s12 : ℚ) := by
  unfold z3_3 z3_3_Z
  simp only [rowTransfer3_scale x s p0 p1 p2 p3 s03 s12 hp0 hp1 hp2 hp3 hs03 hs12,
    Int.cast_sum, Int.cast_mul, Finset.mul_sum]
  apply Finset.sum_congr rfl; intro i _
  apply Finset.sum_congr rfl; intro j _
  apply Finset.sum_congr rfl; intro k _
  ring

theorem bell111_n3 : ratio2 bell111 = 1 ∧ z3_3 bell111 = 1 / 64 ∧ ratio3Sq bell111 = 1 := by
  have hz : z3_3 bell111 = 1 / 64 := by
    rw [z3_3_scale bell111 2 1 1 0 0 0 0
      (by norm_num [bell111]) (by norm_num [bell111]) (by norm_num [bell111])
      (by norm_num [bell111]) (by norm_num [bell111]) (by norm_num [bell111])]
    have hZ : z3_3_Z 1 1 0 0 0 0 = 8 := by decide
    rw [hZ]; norm_num
  refine ⟨by norm_num [ratio2, bell111], hz, ?_⟩
  unfold ratio3Sq; rw [hz]; norm_num [bell111]

theorem dimer111_n3 : ratio2 dimer111 = 1 ∧ z3_3 dimer111 = 1 / 256 ∧ ratio3Sq dimer111 = 4 := by
  have hz : z3_3 dimer111 = 1 / 256 := by
    rw [z3_3_scale dimer111 4 1 1 1 1 1 1
      (by norm_num [dimer111]) (by norm_num [dimer111]) (by norm_num [dimer111])
      (by norm_num [dimer111]) (by norm_num [dimer111]) (by norm_num [dimer111])]
    have hZ : z3_3_Z 1 1 1 1 1 1 = 1024 := by decide
    rw [hZ]; norm_num
  refine ⟨by norm_num [ratio2, dimer111], hz, ?_⟩
  unfold ratio3Sq; rw [hz]; norm_num [dimer111]

theorem bog111_n3 :
    ratio2 bog111 = 81 / 125 ∧ z3_3 bog111 = 14 / 6561 ∧ ratio3Sq bog111 = 196 / 2187 := by
  have hz : z3_3 bog111 = 14 / 6561 := by
    rw [z3_3_scale bog111 3 1 1 1 0 0 1
      (by norm_num [bog111]) (by norm_num [bog111]) (by norm_num [bog111])
      (by norm_num [bog111]) (by norm_num [bog111]) (by norm_num [bog111])]
    have hZ : z3_3_Z 1 1 1 0 0 1 = 42 := by decide
    rw [hZ]; norm_num
  refine ⟨by norm_num [ratio2, bog111], hz, ?_⟩
  unfold ratio3Sq; rw [hz]; norm_num [bog111]

/-- **Obelisk Fibre-Obstruction Theorem**: `GM_2^{(3)}` cannot recover `GM_3^{(3)}` on `(1,1,1)`
pure fermionic Gaussian states. -/
theorem gm2_cannot_recover_gm3_on_111 :
    ratio2 bell111 = ratio2 dimer111 ∧
    ratio3Sq bell111 ≠ ratio3Sq dimer111 ∧
    ¬ (∃ decode : {y // ∃ x : RationalGaussian111, ratio2 x = y} → ℚ,
        ∀ x, decode ⟨ratio2 x, x, rfl⟩ = ratio3Sq x) := by
  have h1 := bell111_n3
  have h2 := dimer111_n3
  have hread : ratio2 bell111 = ratio2 dimer111 := by rw [h1.1, h2.1]
  have hdiff : ratio3Sq bell111 ≠ ratio3Sq dimer111 := by rw [h1.2.2, h2.2.2]; norm_num
  refine ⟨hread, hdiff, ?_⟩
  rw [Obelisk.recovery_iff_constant_on_fibres]
  intro hconst
  exact hdiff (hconst bell111 dimer111 hread)

/-- **`n = 3` Sign-Indefiniteness Theorem**: Unlike `GM_2^{(3)} ≥ 0`, `GM_3^{(3)}` takes both
strictly negative (`-(1/6) log 2 < 0` on `dimer111`) and strictly positive (`(1/12) log(2187/196) > 0`
on `bog111`) values on `(1, 1, 1)` pure fermionic Gaussian states. -/
theorem gm3_indefinite_sign_on_fermionic_gaussian :
    -(1 / 12 : ℝ) * Real.log (ratio3Sq dimer111 : ℝ) < 0 ∧
    0 < -(1 / 12 : ℝ) * Real.log (ratio3Sq bog111 : ℝ) := by
  have hdim := dimer111_n3.2.2
  have hbog := bog111_n3.2.2
  rw [hdim, hbog]
  constructor
  · have hlog : 0 < Real.log (4 : ℝ) := Real.log_pos (by norm_num)
    push_cast; linarith
  · have hinv : ((196 : ℝ) / 2187) = ((2187 : ℝ) / 196)⁻¹ := by norm_num
    push_cast
    rw [hinv, Real.log_inv]
    have hlog : 0 < Real.log ((2187 : ℝ) / 196) := Real.log_pos (by norm_num)
    linarith

end FermionicObeliskObstructions

#print axioms FermionicObeliskObstructions.bell111_n3
#print axioms FermionicObeliskObstructions.dimer111_n3
#print axioms FermionicObeliskObstructions.bog111_n3
#print axioms FermionicObeliskObstructions.gm2_cannot_recover_gm3_on_111
#print axioms FermionicObeliskObstructions.gm3_indefinite_sign_on_fermionic_gaussian
