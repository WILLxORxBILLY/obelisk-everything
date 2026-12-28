import Predict
import Attain
import Singular

/-! One scalar signal with two possible operations. No dimension, coordinates,
metric, preparations or stochastic gate representation are assumed of the signal.
The contrast is chosen once for the entire record. -/
namespace FourPoint
open Matrix Finset
noncomputable section

def BinaryContrast (f : Word → ℝ) : Prop :=
  ∃ (c : ℝ) (T : Table) (p h : State), 0 < c ∧ (∀ i, ColStoch (T i)) ∧
    p ∈ Simplex4 ∧ (∀ j, |h j| ≤ 1) ∧
    ∀ w, h ⬝ᵥ (matWord T w *ᵥ p) = c * f w

theorem contrast_iff (f : Word → ℝ) : BinaryContrast f ↔ FitsFour f := by
  constructor
  · rintro ⟨c,T,p,h,hc,ht,hp,_,he⟩
    refine ⟨T,p,c⁻¹ • h,ht,hp,?_⟩
    intro w
    rw [smul_dotProduct,smul_eq_mul,he,inv_mul_cancel_left₀ hc.ne']
  · rintro ⟨T,p,h,ht,hp,he⟩
    let b := 1 + ∑ j, |h j|
    have hb : 0 < b := by unfold b; positivity
    refine ⟨b⁻¹,T,p,b⁻¹ • h,inv_pos.mpr hb,ht,hp,?_,?_⟩
    · intro j
      change |b⁻¹ * h j| ≤ 1
      rw [abs_mul, abs_of_pos (inv_pos.mpr hb), inv_mul_le_iff₀ hb,mul_one]
      have hh : |h j| ≤ ∑ k, |h k| :=
        Finset.single_le_sum (fun k _ => abs_nonneg (h k)) (mem_univ _)
      unfold b
      linarith
    · intro w
      rw [smul_dotProduct,smul_eq_mul,he]

theorem scalar_iff {a : ℝ} {f : Word → ℝ} (ha : 0 < a) (hf : Law a f) (hne : f ≠ 0) :
    FitsFour f ↔ 3*a^2 ≤ 2 ∧ disc (f []) (f [0]/a) (f [1]/a) (f [0,1]/a^2) = 0 :=
  ⟨fun h => ⟨scalar_bound ha hf hne h,scalar_singular ha hf h⟩,
   fun h => scalar_sufficient ha hf h.2 h.1⟩

def Q (x y : ℝ) : ℝ := x^2 - x*y + y^2

def DraftRules (t : ℝ) (f : Word → ℝ) : Prop :=
  ∀ u v, f (u ++ [0,0] ++ v) = t * f (u ++ v) ∧
    f (u ++ [1,1] ++ v) = t * f (u ++ v) ∧
    f (u ++ [0,1] ++ v) + f (u ++ [1,0] ++ v) = t * f (u ++ v)

theorem recover_t {t : ℝ} {f : Word → ℝ} (hf : DraftRules t f) {w : Word} (hw : f w ≠ 0) :
    f ([0,0] ++ w) / f w = t := by
  have he : f ([0,0] ++ w) = t * f w := by simpa using (hf [] w).1
  rw [he, mul_div_cancel_right₀ _ hw]

/-- A sharp four-state criterion, written only in terms of the signal. -/
theorem kernel {t : ℝ} {f : Word → ℝ} (ht : 0 < t) (hne : f ≠ 0) (hf : DraftRules t f) :
    BinaryContrast f ↔ 3*t ≤ 2 ∧ Q (t*f []) (f [0,1]) = t * Q (f [0]) (f [1]) := by
  let a := Real.sqrt t
  have ha : 0 < a := Real.sqrt_pos.mpr ht
  have hat : a^2 = t := Real.sq_sqrt ht.le
  have hl : Law a f := by unfold Law; rw [hat]; exact hf
  rw [contrast_iff, scalar_iff ha hl hne]
  have ident : Q (t*f []) (f [0,1]) - t*Q (f [0]) (f [1]) =
      t^2 * disc (f []) (f [0]/a) (f [1]/a) (f [0,1]/a^2) := by
    unfold Q disc
    rw [← hat]
    field_simp
    ring
  refine and_congr (by rw [hat]) ?_
  rw [← sub_eq_zero (a := Q _ _), ident, mul_eq_zero, or_iff_right (pow_ne_zero 2 ht.ne')]

end
end FourPoint
